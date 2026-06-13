// init: The initial user-level program

#include "kernel/include/types.h"
#include "kernel/include/stat.h"
#include "kernel/include/file.h"
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char *argv[] = { "sh", 0 };
char* tests[] = {
        "getcwd",
    "write",
    "getpid",
    "times",
    "uname",
    "read",
    "open",
    "close",
    "openat",
    "fstat",
    "wait",
    "clone",
    "fork",
    "execve",
    "getppid",
    "exit",
    "yield",
    "waitpid",
    "gettimeofday",
    "sleep",
    "brk",
    "mmap",
    "munmap",
    "dup",
    "dup2",
    "pipe",
    "getdents",
    "mkdir_",
    "chdir",
    "unlink",
    "mount",
    "umount",
    0
};

int counts = sizeof(tests) / sizeof((tests)[0]);


#if defined(ENABLE_JUDGER) && defined(SCHEDULER_TYPE)

#define MAX_OUTPUT_SIZE (1<<10)
#define STDOUT 1
#define MAX_READ_BYTES 100
#define MIN(a, b) ((a) < (b) ? (a) : (b))

char test_outputs[MAX_OUTPUT_SIZE];
char *order = "0";

int
main(void)
{
  int pid, wpid, status;

  dev(O_RDWR, CONSOLE, 0);
  dup(0);
  dup(0);

  char *program_name = TEST_PROGRAM;
  char *argv[] = { program_name, 0 };

  printf("Starting test program: %s\n", program_name);
  printf("Scheduler type: ");
#ifdef SCHEDULER_RR
  printf("Round Robin");
  order = "1";
#elif defined(SCHEDULER_PRIORITY)
  printf("Priority");
  order = "2";
#elif defined(SCHEDULER_MLFQ)
  printf("MLFQ");
  order = "3";
#else
  printf("Unknown");
#endif
  printf("\n\n");
  if(order[0] == '0')
    exit(1);

  printf("init: starting %s\n", program_name);
  int pipefd[2];
  if(pipe(pipefd) < 0){
    printf("init: pipe failed\n");
    exit(1);
  }

  pid = fork();
  if(pid < 0){
    printf("init: fork failed\n");
    exit(1);
  }
  if(pid == 0){
    close(pipefd[0]);
    dup2(pipefd[1], STDOUT);
    close(pipefd[1]);
    exec(program_name, argv);
    printf("init: exec %s failed\n", program_name);
    exit(1);
  }

  close(pipefd[1]);
  int total = 0;
  int n;
  while(total < MAX_OUTPUT_SIZE - 1 &&
        (n = read(pipefd[0], test_outputs + total, MIN(MAX_READ_BYTES, MAX_OUTPUT_SIZE - 1 - total))) > 0){
    total += n;
  }
  test_outputs[total] = '\0';
  printf("testing output size:%d, contents:\n%s", total, test_outputs);
  close(pipefd[0]);

  wpid = wait(&status);
  if(wpid > 0)
    printf("init: process pid=%d exited\n", wpid);

  printf("init: test execution completed, starting judger\n");
  char *judger_argv[] = { "judger", order, test_outputs, 0 };
  pid = fork();
  if(pid == 0){
    exec("judger", judger_argv);
    printf("exec judger failed\n");
    exit(1);
  }
  wait(&status);
  printf("init: judger completed\n");

  shutdown();
  return 0;
}

#else

int
main(void)
{
  int pid, wpid;

  // if(open("console", O_RDWR) < 0){
  //   mknod("console", CONSOLE, 0);
  //   open("console", O_RDWR);
  // }
  dev(O_RDWR, CONSOLE, 0);
  dup(0);  // stdout
  dup(0);  // stderr

  for(int i = 0; i < counts; i++){
    printf("init: starting sh\n");
    pid = fork();
    if(pid < 0){
      printf("init: fork failed\n");
      exit(1);
    }
    if(pid == 0){
      exec(tests[i], argv);
      printf("init: exec %s failed\n", tests[i]);
      exit(1);
    }

    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
      if(wpid == pid){
        break;
      } else if(wpid < 0){
        printf("init: wait returned an error\n");
        exit(1);
      } else {
        // it was a parentless process; do nothing.
      }
    }
  }
  printf("init: all tests done, shutting down...\n");
  shutdown();
  return 0;
}

#endif
