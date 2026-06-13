//
// File-system system calls.
// Mostly argument checking, since we don't trust
// user code, and calls into file.c and fs.c.
//


#include "include/types.h"
#include "include/riscv.h"
#include "include/param.h"
#include "include/stat.h"
#include "include/spinlock.h"
#include "include/proc.h"
#include "include/sleeplock.h"
#include "include/file.h"
#include "include/pipe.h"
#include "include/fcntl.h"
#include "include/fat32.h"
#include "include/syscall.h"
#include "include/string.h"
#include "include/printf.h"
#include "include/vm.h"
#include "include/sbi.h"

#define LINUX_O_CREAT 64

struct mount mounts[NMOUNT];

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    return -1;
  if(pfd)
    *pfd = fd;
  if(pf)
    *pf = f;
  return 0;
}

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
  int fd;
  struct proc *p = myproc();

  for(fd = 0; fd < NOFILE; fd++){
    if(p->ofile[fd] == 0){
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
}

uint64
sys_dup(void)
{
  struct file *f;
  int fd;

  if(argfd(0, 0, &f) < 0)
    return -1;
  if((fd=fdalloc(f)) < 0)
    return -1;
  filedup(f);
  return fd;
}


uint64
sys_dup2(void)
{
  int oldfd, newfd;
  struct file *f;
  struct proc *p = myproc();

  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    return -1;
  if(newfd < 0 || newfd >= NOFILE)
    return -1;
  if(oldfd == newfd)
    return newfd;

  if(p->ofile[newfd]){
    struct file *old = p->ofile[newfd];
    p->ofile[newfd] = 0;
    fileclose(old);
  }
  p->ofile[newfd] = f;
  filedup(f);
  return newfd;
}

uint64
sys_dup3(void)
{
  int oldfd, newfd;
  struct file *f;
  struct proc *p = myproc();

  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    return -1;
  if(newfd < 0 || newfd >= NOFILE)
    return -1;
  if(oldfd == newfd)
    return newfd;

  if(p->ofile[newfd]) {
    fileclose(p->ofile[newfd]);
    p->ofile[newfd] = 0;
  }

  p->ofile[newfd] = f;
  filedup(f);
  return newfd;
}

uint64
sys_read(void)
{
  struct file *f;
  int n;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    return -1;
  return fileread(f, p, n);
}

uint64
sys_write(void)
{
  struct file *f;
  int n;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    return -1;

  return filewrite(f, p, n);
}

uint64
sys_close(void)
{
  int fd;
  struct file *f;

  if(argfd(0, &fd, &f) < 0)
    return -1;
  myproc()->ofile[fd] = 0;
  fileclose(f);
  return 0;
}

uint64
sys_fstat(void)
{
  struct file *f;
  uint64 st; // user pointer to struct stat

  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    return -1;
  return filestat(f, st);
}

struct dirent*
create(char *path, short type, int mode)
{
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    return NULL;

  if (type == T_DIR) {
    mode = ATTR_DIRECTORY;
  } else if (mode & O_RDONLY) {
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    eunlock(dp);
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
  eput(dp);

  elock(ep);
  return ep;
}

uint64
sys_open(void)
{
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    return -1;

  if(omode & O_CREATE){
    ep = create(path, T_FILE, omode);
    if(ep == NULL){
      return -1;
    }
  } else {
    if((ep = ename(path)) == NULL){
      return -1;
    }
    elock(ep);
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
      eunlock(ep);
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    if (f) {
      fileclose(f);
    }
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    etrunc(ep);
  }

  f->type = FD_ENTRY;
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
  f->ep = ep;
  f->readable = !(omode & O_WRONLY);
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);

  eunlock(ep);

  return fd;
}

uint64
sys_mkdir(void)
{
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    return -1;
  }
  eunlock(ep);
  eput(ep);
  return 0;
}

uint64
sys_chdir(void)
{
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    return -1;
  }
  elock(ep);
  if(!(ep->attribute & ATTR_DIRECTORY)){
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
  eput(p->cwd);
  p->cwd = ep;
  return 0;
}

uint64
sys_pipe(void)
{
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();

  if(argaddr(0, &fdarray) < 0)
    return -1;
  if(pipealloc(&rf, &wf) < 0)
    return -1;
  fd0 = -1;
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    if(fd0 >= 0)
      p->ofile[fd0] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    p->ofile[fd0] = 0;
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
}

// To open console device.
uint64
sys_dev(void)
{
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    return -1;
  }

  if(omode & O_CREATE){
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    return -1;

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
  f->off = 0;
  f->ep = 0;
  f->major = major;
  f->readable = !(omode & O_WRONLY);
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);

  return fd;
}

// To support ls command
uint64
sys_readdir(void)
{
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    return -1;
  return dirnext(f, p);
}

struct linux_dirent64_k {
  uint64 d_ino;
  long d_off;
  ushort d_reclen;
  uchar d_type;
  char d_name[256];
};

uint64
sys_getdents(void)
{
  struct file *f;
  uint64 addr;
  int len;
  int used = 0;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    return -1;
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    return -1;

  elock(f->ep);
  for (;;) {
    struct dirent de;
    int count = 0;
    int ret;

    memset(&de, 0, sizeof(de));
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
      f->off += count * 32;
    if(ret == -1)
      break;

    int namelen = strlen(de.filename);
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    if(used + reclen > len)
      break;

    struct linux_dirent64_k out;
    memset(&out, 0, sizeof(out));
    out.d_ino = f->off / 32 + 1;
    f->off += count * 32;
    out.d_off = f->off;
    out.d_reclen = reclen;
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));

    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
      eunlock(f->ep);
      return -1;
    }
    used += reclen;
  }
  eunlock(f->ep);
  return used;
}

// Get absolute current working directory string
uint64
sys_getcwd(void) {
  uint64 addr;
  int size;
  
  // 1. Get arguments; return 0 (NULL) on failure
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    return 0;

  struct dirent* de = myproc()->cwd;
  char path[FAT32_MAX_PATH];

  // 2. Build the path string starting from the end of the buffer
  char* s = path + sizeof(path) - 1;
  *s = '\0';

  if (de->parent == NULL) {
    s--;
    *s = '/';
  }
  else {
    while (de->parent) {
      int len = strlen(de->filename);
      s -= len;
      if (s < path)
        return 0;
      memmove(s, de->filename, len); // copy current directory name

      s--;
      if (s < path)
        return 0;
      *s = '/'; // add separator

      de = de->parent;
    }
  }

  // 3. Move the constructed path to the beginning of the buffer
  // The pointer 's' may point into the middle of 'path'; shift it to path[0]
  int actual_len = strlen(s) + 1;
  memmove(path, s, actual_len);

  // 4. Check user's buffer size
  if (actual_len > size) {
    return 0;
  }

  // 5. Copy the result to user space starting from path[0]
  if (copyout2(addr, path, actual_len) < 0)
    return 0;

  return addr;
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
  return ret == -1;
}

uint64
sys_remove(void)
{
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    return -1;

  char *s = path + len - 1;
  while (s >= path && *s == '/') {
    s--;
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    return -1;
  }
  elock(ep);
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);

  return 0;
}

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
      return -1;
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
      || (name = formatname(old)) == NULL) {
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
  srclock = 1;
  elock(pdst);
  dst = dirlookup(pdst, name, &off);
  if (dst != NULL) {
    eunlock(pdst);
    if (src == dst) {
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
      elock(dst);
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
        eunlock(dst);
        goto fail;
      }
      elock(pdst);
    } else {                    // src is not a dir || dst exists and is not an dir
      goto fail;
    }
  }

  if (dst) {
    eremove(dst);
    eunlock(dst);
  }
  memmove(src->filename, name, FAT32_MAX_FILENAME);
  emake(pdst, src, off);
  if (src->parent != pdst) {
    eunlock(pdst);
    elock(src->parent);
  }
  eremove(src);
  eunlock(src->parent);
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
  src->parent = edup(pdst);
  src->off = off;
  src->valid = 1;
  eunlock(src);

  eput(psrc);
  if (dst) {
    eput(dst);
  }
  eput(pdst);
  eput(src);

  return 0;

fail:
  if (srclock)
    eunlock(src);
  if (dst)
    eput(dst);
  if (pdst)
    eput(pdst);
  if (src)
    eput(src);
  return -1;
}

uint64 sys_shutdown() {
    sbi_shutdown();
    return 0;
}

// Recursively build an absolute path for a dirent
static int get_abspath(struct dirent *de, char *buf, int size) {
    if (de == 0 || de->parent == 0) {
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    int len = strlen(buf);
    if (len > 1) {           // 非根目录需要加 '/'
        if (len + 1 >= size) return -1;
        buf[len++] = '/';
        buf[len] = '\0';
    }
    safestrcpy(buf + len, de->filename, size - len);
    return 0;
}

// Public API: convert a path to an absolute path based on dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    if (path[0] == '/') return 0;

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
        rel += 2;

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
        struct file *f = myproc()->ofile[fd];
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    int len = strlen(final);
    if (len > 1) {
        if (len + 1 >= sizeof(final)) return -1;
        final[len++] = '/';
        final[len] = 0;
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    safestrcpy(path, final, FAT32_MAX_PATH);
    return 0;
}


  uint64
sys_openat(void)
{
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    if (strlen(path) == 0)
        return -1;

    if (get_path(path, dirfd) < 0)
        return -1;

    if (flags & LINUX_O_CREAT) {
        flags |= O_CREATE; 
    }

    if (flags & O_CREATE) {
        ep = create(path, T_FILE, mode);
        if (ep == 0)
            return -1;
    } else {
        if ((ep = ename(path)) == 0)
            return -1;
        elock(ep);
        if ((flags & O_DIRECTORY) && !(ep->attribute & ATTR_DIRECTORY)) {
          eunlock(ep);
          eput(ep);
          return -1;
        }
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
            eunlock(ep);
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
        if (f) fileclose(f);
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
        etrunc(ep);

    f->type = FD_ENTRY;
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    f->ep = ep;
    f->readable = !(flags & O_WRONLY);
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);

    eunlock(ep);
    return fd;
}


uint64
sys_mkdirat(void)
{
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    return -1;
  if(get_path(path, dirfd) < 0)
    return -1;
  if((ep = create(path, T_DIR, mode)) == 0)
    return -1;
  eunlock(ep);
  eput(ep);
  return 0;
}

uint64
sys_unlink(void)
{
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    return -1;
  if(flags != 0 && flags != 0x200)
    return -1;
  if(get_path(path, dirfd) < 0)
    return -1;

  int len = strlen(path);
  char *s = path + len - 1;
  while (s >= path && *s == '/')
    s--;
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    return -1;

  if((ep = ename(path)) == NULL)
    return -1;
  elock(ep);
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    eunlock(ep);
    eput(ep);
    return -1;
  }
  elock(ep->parent);
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}

uint64 sys_mount(void) {
    char src[FAT32_MAX_PATH];
    char dst[FAT32_MAX_PATH];
    char fstype[32];
    int flags;
    uint64 data;
  struct dirent *src_ep = NULL;
    if (argstr(1, dst, FAT32_MAX_PATH) < 0) {
  #ifdef DEBUG
      printf("[sys_mount] argstr dst failed\n");
  #endif
      return -1;
    }

    if (argstr(0, src, FAT32_MAX_PATH) < 0) {
        src[0] = '\0';
    }
    if (argstr(2, fstype, sizeof(fstype)) < 0) {
        fstype[0] = '\0'; 
    }

    // Allow optional arguments (use defaults if missing)
    flags = 0;
    data = 0;
    if (argint(3, &flags) < 0) {
      flags = 0;
    }
    if (argaddr(4, &data) < 0) {
      data = 0;
    }

    if (get_path(dst, AT_FDCWD) < 0) {
      return -1;
    }

    struct dirent* dst_ep = ename(dst);
    if (dst_ep == NULL) {
      return -1;
    }

    elock(dst_ep);
    if (!(dst_ep->attribute & ATTR_DIRECTORY)) {
      eunlock(dst_ep);
      eput(dst_ep);
      return -1;
    }

    // Check whether the destination is already a mount point
    int mounted = is_mounted(dst_ep);
    int fmid = find_mount(dst);
    if (mounted || fmid >= 0) {
      eunlock(dst_ep);
      eput(dst_ep);
      return -1;
    }

    // If src is specified, resolve and obtain src's dirent
    if (src[0] != '\0') {
      if (get_path(src, AT_FDCWD) < 0) {
#ifdef DEBUG
        printf("[sys_mount] get_path(src) failed src=\"%s\"\n", src);
#endif
        eunlock(dst_ep);
        eput(dst_ep);
        return -1;
      }
      src_ep = ename(src);
      if (src_ep == NULL) {
        // Allow device mounts like "/dev/vda2" even if no dirent exists in FAT
        if (strncmp(src, "/dev/", 5) == 0) {
          src_ep = NULL;
        } else {
          eunlock(dst_ep);
          eput(dst_ep);
          return -1;
        }
      }
    }

    int idx = -1;
    for (int i = 0; i < NMOUNT; i++) {
      if (!mounts[i].used) {
        idx = i;
        break;
      }
    }
    if (idx == -1) {
      if (src_ep) eput(src_ep);
      eunlock(dst_ep);
      eput(dst_ep);
      return -1;
    }

    mounts[idx].dst_de = edup(dst_ep);
    mounts[idx].src_de = src_ep ? edup(src_ep) : NULL;
    mounts[idx].used = 1;
    safestrcpy(mounts[idx].path, dst, FAT32_MAX_PATH);

    if (src_ep)
      eput(src_ep);

    eunlock(dst_ep);
    eput(dst_ep);
    return 0;
}

uint64 sys_umount(void) {
    char path[FAT32_MAX_PATH];
    int flags;

    // path argument is required
    if (argstr(0, path, FAT32_MAX_PATH) < 0) {
      return -1;
    }
    
    argint(1, &flags); 

    if (get_path(path, AT_FDCWD) < 0)
      return -1;

    int idx = find_mount(path);
    if (idx < 0)
      return -1;
    if (mounts[idx].dst_de) {
      eput(mounts[idx].dst_de);
      mounts[idx].dst_de = NULL;
    }
    if (mounts[idx].src_de) {
      eput(mounts[idx].src_de);
      mounts[idx].src_de = NULL;
    }

    safestrcpy(mounts[idx].path, "", FAT32_MAX_PATH);
    mounts[idx].used = 0;

    return 0;
}
