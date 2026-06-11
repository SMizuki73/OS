#include "kernel/include/types.h"
#include "kernel/include/stat.h"
#include "kernel/include/fat32.h"        // 为了 dirent, ATTR_DIRECTORY
#include "xv6-user/user.h"

char*
fmtname(char *name)
{
  static char buf[FAT32_MAX_FILENAME+1];
  int len = strlen(name);
  if(len >= FAT32_MAX_FILENAME)
    return name;
  memmove(buf, name, len);
  memset(buf + len, ' ', FAT32_MAX_FILENAME - len);
  buf[FAT32_MAX_FILENAME] = '\0';
  return buf;
}

void
ls(char *path)
{
  int fd;
  struct stat st;
  struct dirent de;   // readdir 的返回结构

  if((fd = open(path, 0)) < 0){
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if(fstat(fd, &st) < 0){
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  if (st.type == T_DIR){
    while(readdir(fd, &de) == 1){
      printf("%s %s\t%d\n", fmtname(de.filename),
             (de.attribute & ATTR_DIRECTORY) ? "DIR " : "FILE",
             de.file_size);
    }
  } else {
    printf("%s %s\t%d\n", fmtname(path),
           st.type == T_DIR ? "DIR " : "FILE",
           st.size);
  }
  close(fd);
}

int
main(int argc, char *argv[])
{
  int i;
  if(argc < 2){
    ls(".");
    exit(0);
  }
  for(i=1; i<argc; i++)
    ls(argv[i]);
  exit(0);
}