#ifndef __STAT_H
#define __STAT_H

#define T_DIR     1   // Directory
#define T_FILE    2   // File
#define T_DEVICE  3   // Device

#define STAT_MAX_NAME 32

struct stat {
  unsigned long dev;          // 8 bytes
  unsigned long ino;          // 8 bytes
  unsigned int type;          // 4 bytes
  unsigned int nlink;         // 4 bytes
  unsigned int st_uid;           // 4 bytes
  unsigned int st_gid;           // 4 bytes
  unsigned long st_rdev;         // 8 bytes
  unsigned long __pad1;          // 8 bytes
  long size;                  // 8 bytes
  int st_blksize;                // 4 bytes
  int __pad2;                    // 4 bytes
  long st_blocks;                // 8 bytes
  long st_atime_sec;             // 8 bytes
  long st_atime_nsec;            // 8 bytes
  long st_mtime_sec;             // 8 bytes
  long st_mtime_nsec;            // 8 bytes
  long st_ctime_sec;             // 8 bytes
  long st_ctime_nsec;            // 8 bytes
};


#endif