#include "kernel/include/types.h"
#include "kernel/include/stat.h"
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"


void
find(char *path, char *target)
{
    char buf[512], *p;
    int fd;
    struct dirent de;   // 用于 readdir
    struct stat st;     // 用于 fstat

    if ((fd = open(path, 0)) < 0) {
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }

    if (fstat(fd, &st) < 0) {   // 使用 stat 获取类型
        fprintf(2, "find: cannot stat %s\n", path);
        close(fd);
        return;
    }

    // 不是目录，直接检查名字（但 find 通常只对目录递归，所以可以跳过）
    if (st.type != T_DIR) {
        // 如果只是普通文件，可以直接比对 target
        // 但按原逻辑，find 可接受目录或文件
        if (strcmp(path, target) == 0)
            printf("%s\n", path);
        close(fd);
        return;
    }

    strcpy(buf, path);
    p = buf + strlen(buf);
    *p++ = '/';

    while (readdir(fd, &de) == 1) {   // 使用 dirent
        // 跳过 . 和 ..
        if (strcmp(de.filename, ".") == 0 || strcmp(de.filename, "..") == 0)
            continue;

        strcpy(p, de.filename);   // 文件名在 de.filename 中

        // 如果是目录，递归查找
        if (de.attribute & ATTR_DIRECTORY) {
            find(buf, target);
        } else {
            // 普通文件，比较文件名
            if (strcmp(de.filename, target) == 0)
                printf("%s\n", buf);
        }
    }
    close(fd);
}

int
  main(int argc, char *argv[])
  {
      if (argc != 3) {
          fprintf(2, "usage: find path target\n");
          exit(1);
      }
      find(argv[1], argv[2]);
      exit(0);
  }
