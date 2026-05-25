
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
char test_outputs[MAX_OUTPUT_SIZE];
char *order = "0";

int
main(void)
{
   0:	7119                	addi	sp,sp,-128
   2:	fc86                	sd	ra,120(sp)
   4:	f8a2                	sd	s0,112(sp)
   6:	f4a6                	sd	s1,104(sp)
   8:	f0ca                	sd	s2,96(sp)
   a:	ecce                	sd	s3,88(sp)
   c:	e8d2                	sd	s4,80(sp)
   e:	e4d6                	sd	s5,72(sp)
  10:	e0da                	sd	s6,64(sp)
  12:	0100                	addi	s0,sp,128
  int pid, wpid, status;

  dev(O_RDWR, CONSOLE, 0);
  14:	4601                	li	a2,0
  16:	4585                	li	a1,1
  18:	4509                	li	a0,2
  1a:	00000097          	auipc	ra,0x0
  1e:	622080e7          	jalr	1570(ra) # 63c <dev>
  dup(0);
  22:	4501                	li	a0,0
  24:	00000097          	auipc	ra,0x0
  28:	5d4080e7          	jalr	1492(ra) # 5f8 <dup>
  dup(0);
  2c:	4501                	li	a0,0
  2e:	00000097          	auipc	ra,0x0
  32:	5ca080e7          	jalr	1482(ra) # 5f8 <dup>

  char *program_name = TEST_PROGRAM;
  char *argv[] = { program_name, 0 };
  36:	00001597          	auipc	a1,0x1
  3a:	b0a58593          	addi	a1,a1,-1270 # b40 <malloc+0x106>
  3e:	fab43423          	sd	a1,-88(s0)
  42:	fa043823          	sd	zero,-80(s0)

  printf("Starting test program: %s\n", program_name);
  46:	00001517          	auipc	a0,0x1
  4a:	b1250513          	addi	a0,a0,-1262 # b58 <malloc+0x11e>
  4e:	00001097          	auipc	ra,0x1
  52:	934080e7          	jalr	-1740(ra) # 982 <printf>
  printf("Scheduler type: ");
  56:	00001517          	auipc	a0,0x1
  5a:	b2250513          	addi	a0,a0,-1246 # b78 <malloc+0x13e>
  5e:	00001097          	auipc	ra,0x1
  62:	924080e7          	jalr	-1756(ra) # 982 <printf>
#ifdef SCHEDULER_RR
  printf("Round Robin");
  order = "1";
#elif defined(SCHEDULER_PRIORITY)
  printf("Priority");
  66:	00001517          	auipc	a0,0x1
  6a:	b2a50513          	addi	a0,a0,-1238 # b90 <malloc+0x156>
  6e:	00001097          	auipc	ra,0x1
  72:	914080e7          	jalr	-1772(ra) # 982 <printf>
  order = "2";
  76:	00001497          	auipc	s1,0x1
  7a:	13a48493          	addi	s1,s1,314 # 11b0 <order>
  7e:	00001797          	auipc	a5,0x1
  82:	b2278793          	addi	a5,a5,-1246 # ba0 <malloc+0x166>
  86:	e09c                	sd	a5,0(s1)
  printf("MLFQ");
  order = "3";
#else
  printf("Unknown");
#endif
  printf("\n\n");
  88:	00001517          	auipc	a0,0x1
  8c:	b2050513          	addi	a0,a0,-1248 # ba8 <malloc+0x16e>
  90:	00001097          	auipc	ra,0x1
  94:	8f2080e7          	jalr	-1806(ra) # 982 <printf>
  if(order[0] == '0')
  98:	609c                	ld	a5,0(s1)
  9a:	0007c703          	lbu	a4,0(a5)
  9e:	03000793          	li	a5,48
  a2:	06f70163          	beq	a4,a5,104 <main+0x104>
    exit(1);

  printf("init: starting %s\n", program_name);
  a6:	00001597          	auipc	a1,0x1
  aa:	a9a58593          	addi	a1,a1,-1382 # b40 <malloc+0x106>
  ae:	00001517          	auipc	a0,0x1
  b2:	b0250513          	addi	a0,a0,-1278 # bb0 <malloc+0x176>
  b6:	00001097          	auipc	ra,0x1
  ba:	8cc080e7          	jalr	-1844(ra) # 982 <printf>
  int pipefd[2];
  if(pipe(pipefd) < 0){
  be:	fa040513          	addi	a0,s0,-96
  c2:	00000097          	auipc	ra,0x0
  c6:	4d2080e7          	jalr	1234(ra) # 594 <pipe>
  ca:	04054263          	bltz	a0,10e <main+0x10e>
    printf("init: pipe failed\n");
    exit(1);
  }

  pid = fork();
  ce:	00000097          	auipc	ra,0x0
  d2:	4a8080e7          	jalr	1192(ra) # 576 <fork>
  if(pid < 0){
  d6:	04054963          	bltz	a0,128 <main+0x128>
    printf("init: fork failed\n");
    exit(1);
  }
  if(pid == 0){
  da:	c525                	beqz	a0,142 <main+0x142>
    exec(program_name, argv);
    printf("init: exec %s failed\n", program_name);
    exit(1);
  }

  close(pipefd[1]);
  dc:	fa442503          	lw	a0,-92(s0)
  e0:	00000097          	auipc	ra,0x0
  e4:	4d2080e7          	jalr	1234(ra) # 5b2 <close>
  int total = 0;
  e8:	4481                	li	s1,0
  int n;
  while(total < MAX_OUTPUT_SIZE - 1 &&
        (n = read(pipefd[0], test_outputs + total, MIN(MAX_READ_BYTES, MAX_OUTPUT_SIZE - 1 - total))) > 0){
  ea:	3ff00a13          	li	s4,1023
  ee:	06400993          	li	s3,100
  f2:	06400b13          	li	s6,100
  f6:	00001917          	auipc	s2,0x1
  fa:	12290913          	addi	s2,s2,290 # 1218 <test_outputs>
  while(total < MAX_OUTPUT_SIZE - 1 &&
  fe:	3fe00a93          	li	s5,1022
 102:	a865                	j	1ba <main+0x1ba>
    exit(1);
 104:	4505                	li	a0,1
 106:	00000097          	auipc	ra,0x0
 10a:	47a080e7          	jalr	1146(ra) # 580 <exit>
    printf("init: pipe failed\n");
 10e:	00001517          	auipc	a0,0x1
 112:	aba50513          	addi	a0,a0,-1350 # bc8 <malloc+0x18e>
 116:	00001097          	auipc	ra,0x1
 11a:	86c080e7          	jalr	-1940(ra) # 982 <printf>
    exit(1);
 11e:	4505                	li	a0,1
 120:	00000097          	auipc	ra,0x0
 124:	460080e7          	jalr	1120(ra) # 580 <exit>
    printf("init: fork failed\n");
 128:	00001517          	auipc	a0,0x1
 12c:	ab850513          	addi	a0,a0,-1352 # be0 <malloc+0x1a6>
 130:	00001097          	auipc	ra,0x1
 134:	852080e7          	jalr	-1966(ra) # 982 <printf>
    exit(1);
 138:	4505                	li	a0,1
 13a:	00000097          	auipc	ra,0x0
 13e:	446080e7          	jalr	1094(ra) # 580 <exit>
    close(pipefd[0]);
 142:	fa042503          	lw	a0,-96(s0)
 146:	00000097          	auipc	ra,0x0
 14a:	46c080e7          	jalr	1132(ra) # 5b2 <close>
    dup2(pipefd[1], STDOUT);
 14e:	4585                	li	a1,1
 150:	fa442503          	lw	a0,-92(s0)
 154:	00000097          	auipc	ra,0x0
 158:	4ac080e7          	jalr	1196(ra) # 600 <dup2>
    close(pipefd[1]);
 15c:	fa442503          	lw	a0,-92(s0)
 160:	00000097          	auipc	ra,0x0
 164:	452080e7          	jalr	1106(ra) # 5b2 <close>
    exec(program_name, argv);
 168:	fa840593          	addi	a1,s0,-88
 16c:	00001517          	auipc	a0,0x1
 170:	9d450513          	addi	a0,a0,-1580 # b40 <malloc+0x106>
 174:	00000097          	auipc	ra,0x0
 178:	452080e7          	jalr	1106(ra) # 5c6 <exec>
    printf("init: exec %s failed\n", program_name);
 17c:	00001597          	auipc	a1,0x1
 180:	9c458593          	addi	a1,a1,-1596 # b40 <malloc+0x106>
 184:	00001517          	auipc	a0,0x1
 188:	a7450513          	addi	a0,a0,-1420 # bf8 <malloc+0x1be>
 18c:	00000097          	auipc	ra,0x0
 190:	7f6080e7          	jalr	2038(ra) # 982 <printf>
    exit(1);
 194:	4505                	li	a0,1
 196:	00000097          	auipc	ra,0x0
 19a:	3ea080e7          	jalr	1002(ra) # 580 <exit>
        (n = read(pipefd[0], test_outputs + total, MIN(MAX_READ_BYTES, MAX_OUTPUT_SIZE - 1 - total))) > 0){
 19e:	2601                	sext.w	a2,a2
 1a0:	009905b3          	add	a1,s2,s1
 1a4:	fa042503          	lw	a0,-96(s0)
 1a8:	00000097          	auipc	ra,0x0
 1ac:	3f6080e7          	jalr	1014(ra) # 59e <read>
  while(total < MAX_OUTPUT_SIZE - 1 &&
 1b0:	00a05d63          	blez	a0,1ca <main+0x1ca>
    total += n;
 1b4:	9ca9                	addw	s1,s1,a0
  while(total < MAX_OUTPUT_SIZE - 1 &&
 1b6:	009aca63          	blt	s5,s1,1ca <main+0x1ca>
        (n = read(pipefd[0], test_outputs + total, MIN(MAX_READ_BYTES, MAX_OUTPUT_SIZE - 1 - total))) > 0){
 1ba:	409a063b          	subw	a2,s4,s1
 1be:	0006079b          	sext.w	a5,a2
 1c2:	fcf9dee3          	bge	s3,a5,19e <main+0x19e>
 1c6:	865a                	mv	a2,s6
 1c8:	bfd9                	j	19e <main+0x19e>
  }
  test_outputs[total] = '\0';
 1ca:	00001617          	auipc	a2,0x1
 1ce:	04e60613          	addi	a2,a2,78 # 1218 <test_outputs>
 1d2:	009607b3          	add	a5,a2,s1
 1d6:	00078023          	sb	zero,0(a5)
  printf("testing output size:%d, contents:\n%s", total, test_outputs);
 1da:	85a6                	mv	a1,s1
 1dc:	00001517          	auipc	a0,0x1
 1e0:	a3450513          	addi	a0,a0,-1484 # c10 <malloc+0x1d6>
 1e4:	00000097          	auipc	ra,0x0
 1e8:	79e080e7          	jalr	1950(ra) # 982 <printf>
  close(pipefd[0]);
 1ec:	fa042503          	lw	a0,-96(s0)
 1f0:	00000097          	auipc	ra,0x0
 1f4:	3c2080e7          	jalr	962(ra) # 5b2 <close>

  wpid = wait(&status);
 1f8:	fbc40513          	addi	a0,s0,-68
 1fc:	00000097          	auipc	ra,0x0
 200:	38e080e7          	jalr	910(ra) # 58a <wait>
  if(wpid > 0)
 204:	08a04063          	bgtz	a0,284 <main+0x284>
    printf("init: process pid=%d exited\n", wpid);

  printf("init: test execution completed, starting judger\n");
 208:	00001517          	auipc	a0,0x1
 20c:	a5050513          	addi	a0,a0,-1456 # c58 <malloc+0x21e>
 210:	00000097          	auipc	ra,0x0
 214:	772080e7          	jalr	1906(ra) # 982 <printf>
  char *judger_argv[] = { "judger", order, test_outputs, 0 };
 218:	00001797          	auipc	a5,0x1
 21c:	a7878793          	addi	a5,a5,-1416 # c90 <malloc+0x256>
 220:	f8f43023          	sd	a5,-128(s0)
 224:	00001797          	auipc	a5,0x1
 228:	f8c7b783          	ld	a5,-116(a5) # 11b0 <order>
 22c:	f8f43423          	sd	a5,-120(s0)
 230:	00001797          	auipc	a5,0x1
 234:	fe878793          	addi	a5,a5,-24 # 1218 <test_outputs>
 238:	f8f43823          	sd	a5,-112(s0)
 23c:	f8043c23          	sd	zero,-104(s0)
  pid = fork();
 240:	00000097          	auipc	ra,0x0
 244:	336080e7          	jalr	822(ra) # 576 <fork>
  if(pid == 0){
 248:	c921                	beqz	a0,298 <main+0x298>
    exec("judger", judger_argv);
    printf("exec judger failed\n");
    exit(1);
  }
  wait(&status);
 24a:	fbc40513          	addi	a0,s0,-68
 24e:	00000097          	auipc	ra,0x0
 252:	33c080e7          	jalr	828(ra) # 58a <wait>
  printf("init: judger completed\n");
 256:	00001517          	auipc	a0,0x1
 25a:	a5a50513          	addi	a0,a0,-1446 # cb0 <malloc+0x276>
 25e:	00000097          	auipc	ra,0x0
 262:	724080e7          	jalr	1828(ra) # 982 <printf>

  shutdown();
 266:	00000097          	auipc	ra,0x0
 26a:	41a080e7          	jalr	1050(ra) # 680 <shutdown>
  return 0;
}
 26e:	4501                	li	a0,0
 270:	70e6                	ld	ra,120(sp)
 272:	7446                	ld	s0,112(sp)
 274:	74a6                	ld	s1,104(sp)
 276:	7906                	ld	s2,96(sp)
 278:	69e6                	ld	s3,88(sp)
 27a:	6a46                	ld	s4,80(sp)
 27c:	6aa6                	ld	s5,72(sp)
 27e:	6b06                	ld	s6,64(sp)
 280:	6109                	addi	sp,sp,128
 282:	8082                	ret
    printf("init: process pid=%d exited\n", wpid);
 284:	85aa                	mv	a1,a0
 286:	00001517          	auipc	a0,0x1
 28a:	9b250513          	addi	a0,a0,-1614 # c38 <malloc+0x1fe>
 28e:	00000097          	auipc	ra,0x0
 292:	6f4080e7          	jalr	1780(ra) # 982 <printf>
 296:	bf8d                	j	208 <main+0x208>
    exec("judger", judger_argv);
 298:	f8040593          	addi	a1,s0,-128
 29c:	00001517          	auipc	a0,0x1
 2a0:	9f450513          	addi	a0,a0,-1548 # c90 <malloc+0x256>
 2a4:	00000097          	auipc	ra,0x0
 2a8:	322080e7          	jalr	802(ra) # 5c6 <exec>
    printf("exec judger failed\n");
 2ac:	00001517          	auipc	a0,0x1
 2b0:	9ec50513          	addi	a0,a0,-1556 # c98 <malloc+0x25e>
 2b4:	00000097          	auipc	ra,0x0
 2b8:	6ce080e7          	jalr	1742(ra) # 982 <printf>
    exit(1);
 2bc:	4505                	li	a0,1
 2be:	00000097          	auipc	ra,0x0
 2c2:	2c2080e7          	jalr	706(ra) # 580 <exit>

00000000000002c6 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 2c6:	1141                	addi	sp,sp,-16
 2c8:	e422                	sd	s0,8(sp)
 2ca:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 2cc:	87aa                	mv	a5,a0
 2ce:	0585                	addi	a1,a1,1
 2d0:	0785                	addi	a5,a5,1
 2d2:	fff5c703          	lbu	a4,-1(a1)
 2d6:	fee78fa3          	sb	a4,-1(a5)
 2da:	fb75                	bnez	a4,2ce <strcpy+0x8>
    ;
  return os;
}
 2dc:	6422                	ld	s0,8(sp)
 2de:	0141                	addi	sp,sp,16
 2e0:	8082                	ret

00000000000002e2 <strcat>:

char*
strcat(char *s, const char *t)
{
 2e2:	1141                	addi	sp,sp,-16
 2e4:	e422                	sd	s0,8(sp)
 2e6:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 2e8:	00054783          	lbu	a5,0(a0)
 2ec:	c385                	beqz	a5,30c <strcat+0x2a>
 2ee:	87aa                	mv	a5,a0
    s++;
 2f0:	0785                	addi	a5,a5,1
  while(*s)
 2f2:	0007c703          	lbu	a4,0(a5)
 2f6:	ff6d                	bnez	a4,2f0 <strcat+0xe>
  while((*s++ = *t++))
 2f8:	0585                	addi	a1,a1,1
 2fa:	0785                	addi	a5,a5,1
 2fc:	fff5c703          	lbu	a4,-1(a1)
 300:	fee78fa3          	sb	a4,-1(a5)
 304:	fb75                	bnez	a4,2f8 <strcat+0x16>
    ;
  return os;
}
 306:	6422                	ld	s0,8(sp)
 308:	0141                	addi	sp,sp,16
 30a:	8082                	ret
  while(*s)
 30c:	87aa                	mv	a5,a0
 30e:	b7ed                	j	2f8 <strcat+0x16>

0000000000000310 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 310:	1141                	addi	sp,sp,-16
 312:	e422                	sd	s0,8(sp)
 314:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 316:	00054783          	lbu	a5,0(a0)
 31a:	cb91                	beqz	a5,32e <strcmp+0x1e>
 31c:	0005c703          	lbu	a4,0(a1)
 320:	00f71763          	bne	a4,a5,32e <strcmp+0x1e>
    p++, q++;
 324:	0505                	addi	a0,a0,1
 326:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 328:	00054783          	lbu	a5,0(a0)
 32c:	fbe5                	bnez	a5,31c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 32e:	0005c503          	lbu	a0,0(a1)
}
 332:	40a7853b          	subw	a0,a5,a0
 336:	6422                	ld	s0,8(sp)
 338:	0141                	addi	sp,sp,16
 33a:	8082                	ret

000000000000033c <strlen>:

uint
strlen(const char *s)
{
 33c:	1141                	addi	sp,sp,-16
 33e:	e422                	sd	s0,8(sp)
 340:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 342:	00054783          	lbu	a5,0(a0)
 346:	cf91                	beqz	a5,362 <strlen+0x26>
 348:	0505                	addi	a0,a0,1
 34a:	87aa                	mv	a5,a0
 34c:	86be                	mv	a3,a5
 34e:	0785                	addi	a5,a5,1
 350:	fff7c703          	lbu	a4,-1(a5)
 354:	ff65                	bnez	a4,34c <strlen+0x10>
 356:	40a6853b          	subw	a0,a3,a0
 35a:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 35c:	6422                	ld	s0,8(sp)
 35e:	0141                	addi	sp,sp,16
 360:	8082                	ret
  for(n = 0; s[n]; n++)
 362:	4501                	li	a0,0
 364:	bfe5                	j	35c <strlen+0x20>

0000000000000366 <memset>:

void*
memset(void *dst, int c, uint n)
{
 366:	1141                	addi	sp,sp,-16
 368:	e422                	sd	s0,8(sp)
 36a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 36c:	ca19                	beqz	a2,382 <memset+0x1c>
 36e:	87aa                	mv	a5,a0
 370:	1602                	slli	a2,a2,0x20
 372:	9201                	srli	a2,a2,0x20
 374:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 378:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 37c:	0785                	addi	a5,a5,1
 37e:	fee79de3          	bne	a5,a4,378 <memset+0x12>
  }
  return dst;
}
 382:	6422                	ld	s0,8(sp)
 384:	0141                	addi	sp,sp,16
 386:	8082                	ret

0000000000000388 <strchr>:

char*
strchr(const char *s, char c)
{
 388:	1141                	addi	sp,sp,-16
 38a:	e422                	sd	s0,8(sp)
 38c:	0800                	addi	s0,sp,16
  for(; *s; s++)
 38e:	00054783          	lbu	a5,0(a0)
 392:	cb99                	beqz	a5,3a8 <strchr+0x20>
    if(*s == c)
 394:	00f58763          	beq	a1,a5,3a2 <strchr+0x1a>
  for(; *s; s++)
 398:	0505                	addi	a0,a0,1
 39a:	00054783          	lbu	a5,0(a0)
 39e:	fbfd                	bnez	a5,394 <strchr+0xc>
      return (char*)s;
  return 0;
 3a0:	4501                	li	a0,0
}
 3a2:	6422                	ld	s0,8(sp)
 3a4:	0141                	addi	sp,sp,16
 3a6:	8082                	ret
  return 0;
 3a8:	4501                	li	a0,0
 3aa:	bfe5                	j	3a2 <strchr+0x1a>

00000000000003ac <gets>:

char*
gets(char *buf, int max)
{
 3ac:	711d                	addi	sp,sp,-96
 3ae:	ec86                	sd	ra,88(sp)
 3b0:	e8a2                	sd	s0,80(sp)
 3b2:	e4a6                	sd	s1,72(sp)
 3b4:	e0ca                	sd	s2,64(sp)
 3b6:	fc4e                	sd	s3,56(sp)
 3b8:	f852                	sd	s4,48(sp)
 3ba:	f456                	sd	s5,40(sp)
 3bc:	f05a                	sd	s6,32(sp)
 3be:	ec5e                	sd	s7,24(sp)
 3c0:	e862                	sd	s8,16(sp)
 3c2:	1080                	addi	s0,sp,96
 3c4:	8baa                	mv	s7,a0
 3c6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 3c8:	892a                	mv	s2,a0
 3ca:	4481                	li	s1,0
    cc = read(0, &c, 1);
 3cc:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 3d0:	4b29                	li	s6,10
 3d2:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 3d4:	89a6                	mv	s3,s1
 3d6:	2485                	addiw	s1,s1,1
 3d8:	0344d763          	bge	s1,s4,406 <gets+0x5a>
    cc = read(0, &c, 1);
 3dc:	4605                	li	a2,1
 3de:	85d6                	mv	a1,s5
 3e0:	4501                	li	a0,0
 3e2:	00000097          	auipc	ra,0x0
 3e6:	1bc080e7          	jalr	444(ra) # 59e <read>
    if(cc < 1)
 3ea:	00a05e63          	blez	a0,406 <gets+0x5a>
    buf[i++] = c;
 3ee:	faf44783          	lbu	a5,-81(s0)
 3f2:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 3f6:	01678763          	beq	a5,s6,404 <gets+0x58>
 3fa:	0905                	addi	s2,s2,1
 3fc:	fd879ce3          	bne	a5,s8,3d4 <gets+0x28>
    buf[i++] = c;
 400:	89a6                	mv	s3,s1
 402:	a011                	j	406 <gets+0x5a>
 404:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 406:	99de                	add	s3,s3,s7
 408:	00098023          	sb	zero,0(s3)
  return buf;
}
 40c:	855e                	mv	a0,s7
 40e:	60e6                	ld	ra,88(sp)
 410:	6446                	ld	s0,80(sp)
 412:	64a6                	ld	s1,72(sp)
 414:	6906                	ld	s2,64(sp)
 416:	79e2                	ld	s3,56(sp)
 418:	7a42                	ld	s4,48(sp)
 41a:	7aa2                	ld	s5,40(sp)
 41c:	7b02                	ld	s6,32(sp)
 41e:	6be2                	ld	s7,24(sp)
 420:	6c42                	ld	s8,16(sp)
 422:	6125                	addi	sp,sp,96
 424:	8082                	ret

0000000000000426 <stat>:

int
stat(const char *n, struct stat *st)
{
 426:	1101                	addi	sp,sp,-32
 428:	ec06                	sd	ra,24(sp)
 42a:	e822                	sd	s0,16(sp)
 42c:	e04a                	sd	s2,0(sp)
 42e:	1000                	addi	s0,sp,32
 430:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 432:	4581                	li	a1,0
 434:	00000097          	auipc	ra,0x0
 438:	19c080e7          	jalr	412(ra) # 5d0 <open>
  if(fd < 0)
 43c:	02054663          	bltz	a0,468 <stat+0x42>
 440:	e426                	sd	s1,8(sp)
 442:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 444:	85ca                	mv	a1,s2
 446:	00000097          	auipc	ra,0x0
 44a:	194080e7          	jalr	404(ra) # 5da <fstat>
 44e:	892a                	mv	s2,a0
  close(fd);
 450:	8526                	mv	a0,s1
 452:	00000097          	auipc	ra,0x0
 456:	160080e7          	jalr	352(ra) # 5b2 <close>
  return r;
 45a:	64a2                	ld	s1,8(sp)
}
 45c:	854a                	mv	a0,s2
 45e:	60e2                	ld	ra,24(sp)
 460:	6442                	ld	s0,16(sp)
 462:	6902                	ld	s2,0(sp)
 464:	6105                	addi	sp,sp,32
 466:	8082                	ret
    return -1;
 468:	597d                	li	s2,-1
 46a:	bfcd                	j	45c <stat+0x36>

000000000000046c <atoi>:

int
atoi(const char *s)
{
 46c:	1141                	addi	sp,sp,-16
 46e:	e422                	sd	s0,8(sp)
 470:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 472:	00054703          	lbu	a4,0(a0)
 476:	02d00793          	li	a5,45
  int neg = 1;
 47a:	4585                	li	a1,1
  if (*s == '-') {
 47c:	04f70363          	beq	a4,a5,4c2 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 480:	00054703          	lbu	a4,0(a0)
 484:	fd07079b          	addiw	a5,a4,-48
 488:	0ff7f793          	zext.b	a5,a5
 48c:	46a5                	li	a3,9
 48e:	02f6ed63          	bltu	a3,a5,4c8 <atoi+0x5c>
  n = 0;
 492:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 494:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 496:	0505                	addi	a0,a0,1
 498:	0026979b          	slliw	a5,a3,0x2
 49c:	9fb5                	addw	a5,a5,a3
 49e:	0017979b          	slliw	a5,a5,0x1
 4a2:	9fb9                	addw	a5,a5,a4
 4a4:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 4a8:	00054703          	lbu	a4,0(a0)
 4ac:	fd07079b          	addiw	a5,a4,-48
 4b0:	0ff7f793          	zext.b	a5,a5
 4b4:	fef671e3          	bgeu	a2,a5,496 <atoi+0x2a>
  return n * neg;
}
 4b8:	02d5853b          	mulw	a0,a1,a3
 4bc:	6422                	ld	s0,8(sp)
 4be:	0141                	addi	sp,sp,16
 4c0:	8082                	ret
    s++;
 4c2:	0505                	addi	a0,a0,1
    neg = -1;
 4c4:	55fd                	li	a1,-1
 4c6:	bf6d                	j	480 <atoi+0x14>
  n = 0;
 4c8:	4681                	li	a3,0
 4ca:	b7fd                	j	4b8 <atoi+0x4c>

00000000000004cc <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 4cc:	1141                	addi	sp,sp,-16
 4ce:	e422                	sd	s0,8(sp)
 4d0:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 4d2:	02b57463          	bgeu	a0,a1,4fa <memmove+0x2e>
    while(n-- > 0)
 4d6:	00c05f63          	blez	a2,4f4 <memmove+0x28>
 4da:	1602                	slli	a2,a2,0x20
 4dc:	9201                	srli	a2,a2,0x20
 4de:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 4e2:	872a                	mv	a4,a0
      *dst++ = *src++;
 4e4:	0585                	addi	a1,a1,1
 4e6:	0705                	addi	a4,a4,1
 4e8:	fff5c683          	lbu	a3,-1(a1)
 4ec:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 4f0:	fef71ae3          	bne	a4,a5,4e4 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 4f4:	6422                	ld	s0,8(sp)
 4f6:	0141                	addi	sp,sp,16
 4f8:	8082                	ret
    dst += n;
 4fa:	00c50733          	add	a4,a0,a2
    src += n;
 4fe:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 500:	fec05ae3          	blez	a2,4f4 <memmove+0x28>
 504:	fff6079b          	addiw	a5,a2,-1
 508:	1782                	slli	a5,a5,0x20
 50a:	9381                	srli	a5,a5,0x20
 50c:	fff7c793          	not	a5,a5
 510:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 512:	15fd                	addi	a1,a1,-1
 514:	177d                	addi	a4,a4,-1
 516:	0005c683          	lbu	a3,0(a1)
 51a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 51e:	fee79ae3          	bne	a5,a4,512 <memmove+0x46>
 522:	bfc9                	j	4f4 <memmove+0x28>

0000000000000524 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 524:	1141                	addi	sp,sp,-16
 526:	e422                	sd	s0,8(sp)
 528:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 52a:	ca05                	beqz	a2,55a <memcmp+0x36>
 52c:	fff6069b          	addiw	a3,a2,-1
 530:	1682                	slli	a3,a3,0x20
 532:	9281                	srli	a3,a3,0x20
 534:	0685                	addi	a3,a3,1
 536:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 538:	00054783          	lbu	a5,0(a0)
 53c:	0005c703          	lbu	a4,0(a1)
 540:	00e79863          	bne	a5,a4,550 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 544:	0505                	addi	a0,a0,1
    p2++;
 546:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 548:	fed518e3          	bne	a0,a3,538 <memcmp+0x14>
  }
  return 0;
 54c:	4501                	li	a0,0
 54e:	a019                	j	554 <memcmp+0x30>
      return *p1 - *p2;
 550:	40e7853b          	subw	a0,a5,a4
}
 554:	6422                	ld	s0,8(sp)
 556:	0141                	addi	sp,sp,16
 558:	8082                	ret
  return 0;
 55a:	4501                	li	a0,0
 55c:	bfe5                	j	554 <memcmp+0x30>

000000000000055e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 55e:	1141                	addi	sp,sp,-16
 560:	e406                	sd	ra,8(sp)
 562:	e022                	sd	s0,0(sp)
 564:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 566:	00000097          	auipc	ra,0x0
 56a:	f66080e7          	jalr	-154(ra) # 4cc <memmove>
}
 56e:	60a2                	ld	ra,8(sp)
 570:	6402                	ld	s0,0(sp)
 572:	0141                	addi	sp,sp,16
 574:	8082                	ret

0000000000000576 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 576:	1f500893          	li	a7,501
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <exit>:
.global exit
exit:
 li a7, SYS_exit
 580:	05d00893          	li	a7,93
 ecall
 584:	00000073          	ecall
 ret
 588:	8082                	ret

000000000000058a <wait>:
.global wait
wait:
 li a7, SYS_wait
 58a:	1f600893          	li	a7,502
 ecall
 58e:	00000073          	ecall
 ret
 592:	8082                	ret

0000000000000594 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 594:	03b00893          	li	a7,59
 ecall
 598:	00000073          	ecall
 ret
 59c:	8082                	ret

000000000000059e <read>:
.global read
read:
 li a7, SYS_read
 59e:	03f00893          	li	a7,63
 ecall
 5a2:	00000073          	ecall
 ret
 5a6:	8082                	ret

00000000000005a8 <write>:
.global write
write:
 li a7, SYS_write
 5a8:	04000893          	li	a7,64
 ecall
 5ac:	00000073          	ecall
 ret
 5b0:	8082                	ret

00000000000005b2 <close>:
.global close
close:
 li a7, SYS_close
 5b2:	03900893          	li	a7,57
 ecall
 5b6:	00000073          	ecall
 ret
 5ba:	8082                	ret

00000000000005bc <kill>:
.global kill
kill:
 li a7, SYS_kill
 5bc:	1f700893          	li	a7,503
 ecall
 5c0:	00000073          	ecall
 ret
 5c4:	8082                	ret

00000000000005c6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 5c6:	0dd00893          	li	a7,221
 ecall
 5ca:	00000073          	ecall
 ret
 5ce:	8082                	ret

00000000000005d0 <open>:
.global open
open:
 li a7, SYS_open
 5d0:	1fb00893          	li	a7,507
 ecall
 5d4:	00000073          	ecall
 ret
 5d8:	8082                	ret

00000000000005da <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 5da:	05000893          	li	a7,80
 ecall
 5de:	00000073          	ecall
 ret
 5e2:	8082                	ret

00000000000005e4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 5e4:	1fc00893          	li	a7,508
 ecall
 5e8:	00000073          	ecall
 ret
 5ec:	8082                	ret

00000000000005ee <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 5ee:	03100893          	li	a7,49
 ecall
 5f2:	00000073          	ecall
 ret
 5f6:	8082                	ret

00000000000005f8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 5f8:	48dd                	li	a7,23
 ecall
 5fa:	00000073          	ecall
 ret
 5fe:	8082                	ret

0000000000000600 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 600:	02100893          	li	a7,33
 ecall
 604:	00000073          	ecall
 ret
 608:	8082                	ret

000000000000060a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 60a:	0ac00893          	li	a7,172
 ecall
 60e:	00000073          	ecall
 ret
 612:	8082                	ret

0000000000000614 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 614:	1f800893          	li	a7,504
 ecall
 618:	00000073          	ecall
 ret
 61c:	8082                	ret

000000000000061e <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 61e:	1f900893          	li	a7,505
 ecall
 622:	00000073          	ecall
 ret
 626:	8082                	ret

0000000000000628 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 628:	1fa00893          	li	a7,506
 ecall
 62c:	00000073          	ecall
 ret
 630:	8082                	ret

0000000000000632 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 632:	20000893          	li	a7,512
 ecall
 636:	00000073          	ecall
 ret
 63a:	8082                	ret

000000000000063c <dev>:
.global dev
dev:
 li a7, SYS_dev
 63c:	20100893          	li	a7,513
 ecall
 640:	00000073          	ecall
 ret
 644:	8082                	ret

0000000000000646 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 646:	20200893          	li	a7,514
 ecall
 64a:	00000073          	ecall
 ret
 64e:	8082                	ret

0000000000000650 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 650:	48c5                	li	a7,17
 ecall
 652:	00000073          	ecall
 ret
 656:	8082                	ret

0000000000000658 <remove>:
.global remove
remove:
 li a7, SYS_remove
 658:	1fd00893          	li	a7,509
 ecall
 65c:	00000073          	ecall
 ret
 660:	8082                	ret

0000000000000662 <trace>:
.global trace
trace:
 li a7, SYS_trace
 662:	1fe00893          	li	a7,510
 ecall
 666:	00000073          	ecall
 ret
 66a:	8082                	ret

000000000000066c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 66c:	1ff00893          	li	a7,511
 ecall
 670:	00000073          	ecall
 ret
 674:	8082                	ret

0000000000000676 <rename>:
.global rename
rename:
 li a7, SYS_rename
 676:	20300893          	li	a7,515
 ecall
 67a:	00000073          	ecall
 ret
 67e:	8082                	ret

0000000000000680 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 680:	0d200893          	li	a7,210
 ecall
 684:	00000073          	ecall
 ret
 688:	8082                	ret

000000000000068a <times>:
.global times
times:
 li a7, SYS_times
 68a:	09900893          	li	a7,153
 ecall
 68e:	00000073          	ecall
 ret
 692:	8082                	ret

0000000000000694 <uname>:
.global uname
uname:
 li a7, SYS_uname
 694:	0a000893          	li	a7,160
 ecall
 698:	00000073          	ecall
 ret
 69c:	8082                	ret

000000000000069e <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 69e:	19000893          	li	a7,400
 ecall
 6a2:	00000073          	ecall
 ret
 6a6:	8082                	ret

00000000000006a8 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 6a8:	19100893          	li	a7,401
 ecall
 6ac:	00000073          	ecall
 ret
 6b0:	8082                	ret

00000000000006b2 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 6b2:	19200893          	li	a7,402
 ecall
 6b6:	00000073          	ecall
 ret
 6ba:	8082                	ret

00000000000006bc <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 6bc:	1101                	addi	sp,sp,-32
 6be:	ec06                	sd	ra,24(sp)
 6c0:	e822                	sd	s0,16(sp)
 6c2:	1000                	addi	s0,sp,32
 6c4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 6c8:	4605                	li	a2,1
 6ca:	fef40593          	addi	a1,s0,-17
 6ce:	00000097          	auipc	ra,0x0
 6d2:	eda080e7          	jalr	-294(ra) # 5a8 <write>
}
 6d6:	60e2                	ld	ra,24(sp)
 6d8:	6442                	ld	s0,16(sp)
 6da:	6105                	addi	sp,sp,32
 6dc:	8082                	ret

00000000000006de <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 6de:	7139                	addi	sp,sp,-64
 6e0:	fc06                	sd	ra,56(sp)
 6e2:	f822                	sd	s0,48(sp)
 6e4:	f426                	sd	s1,40(sp)
 6e6:	ec4e                	sd	s3,24(sp)
 6e8:	0080                	addi	s0,sp,64
 6ea:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 6ec:	c299                	beqz	a3,6f2 <printint+0x14>
 6ee:	0805c963          	bltz	a1,780 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 6f2:	2581                	sext.w	a1,a1
  neg = 0;
 6f4:	4881                	li	a7,0
  }

  i = 0;
 6f6:	fc040993          	addi	s3,s0,-64
  neg = 0;
 6fa:	86ce                	mv	a3,s3
  i = 0;
 6fc:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 6fe:	2601                	sext.w	a2,a2
 700:	00000517          	auipc	a0,0x0
 704:	68850513          	addi	a0,a0,1672 # d88 <digits>
 708:	883a                	mv	a6,a4
 70a:	2705                	addiw	a4,a4,1
 70c:	02c5f7bb          	remuw	a5,a1,a2
 710:	1782                	slli	a5,a5,0x20
 712:	9381                	srli	a5,a5,0x20
 714:	97aa                	add	a5,a5,a0
 716:	0007c783          	lbu	a5,0(a5)
 71a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 71e:	0005879b          	sext.w	a5,a1
 722:	02c5d5bb          	divuw	a1,a1,a2
 726:	0685                	addi	a3,a3,1
 728:	fec7f0e3          	bgeu	a5,a2,708 <printint+0x2a>
  if(neg)
 72c:	00088c63          	beqz	a7,744 <printint+0x66>
    buf[i++] = '-';
 730:	fd070793          	addi	a5,a4,-48
 734:	00878733          	add	a4,a5,s0
 738:	02d00793          	li	a5,45
 73c:	fef70823          	sb	a5,-16(a4)
 740:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 744:	02e05863          	blez	a4,774 <printint+0x96>
 748:	f04a                	sd	s2,32(sp)
 74a:	fc040913          	addi	s2,s0,-64
 74e:	993a                	add	s2,s2,a4
 750:	19fd                	addi	s3,s3,-1
 752:	99ba                	add	s3,s3,a4
 754:	377d                	addiw	a4,a4,-1
 756:	1702                	slli	a4,a4,0x20
 758:	9301                	srli	a4,a4,0x20
 75a:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 75e:	fff94583          	lbu	a1,-1(s2)
 762:	8526                	mv	a0,s1
 764:	00000097          	auipc	ra,0x0
 768:	f58080e7          	jalr	-168(ra) # 6bc <putc>
  while(--i >= 0)
 76c:	197d                	addi	s2,s2,-1
 76e:	ff3918e3          	bne	s2,s3,75e <printint+0x80>
 772:	7902                	ld	s2,32(sp)
}
 774:	70e2                	ld	ra,56(sp)
 776:	7442                	ld	s0,48(sp)
 778:	74a2                	ld	s1,40(sp)
 77a:	69e2                	ld	s3,24(sp)
 77c:	6121                	addi	sp,sp,64
 77e:	8082                	ret
    x = -xx;
 780:	40b005bb          	negw	a1,a1
    neg = 1;
 784:	4885                	li	a7,1
    x = -xx;
 786:	bf85                	j	6f6 <printint+0x18>

0000000000000788 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 788:	715d                	addi	sp,sp,-80
 78a:	e486                	sd	ra,72(sp)
 78c:	e0a2                	sd	s0,64(sp)
 78e:	f84a                	sd	s2,48(sp)
 790:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 792:	0005c903          	lbu	s2,0(a1)
 796:	1a090a63          	beqz	s2,94a <vprintf+0x1c2>
 79a:	fc26                	sd	s1,56(sp)
 79c:	f44e                	sd	s3,40(sp)
 79e:	f052                	sd	s4,32(sp)
 7a0:	ec56                	sd	s5,24(sp)
 7a2:	e85a                	sd	s6,16(sp)
 7a4:	e45e                	sd	s7,8(sp)
 7a6:	8aaa                	mv	s5,a0
 7a8:	8bb2                	mv	s7,a2
 7aa:	00158493          	addi	s1,a1,1
  state = 0;
 7ae:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 7b0:	02500a13          	li	s4,37
 7b4:	4b55                	li	s6,21
 7b6:	a839                	j	7d4 <vprintf+0x4c>
        putc(fd, c);
 7b8:	85ca                	mv	a1,s2
 7ba:	8556                	mv	a0,s5
 7bc:	00000097          	auipc	ra,0x0
 7c0:	f00080e7          	jalr	-256(ra) # 6bc <putc>
 7c4:	a019                	j	7ca <vprintf+0x42>
    } else if(state == '%'){
 7c6:	01498d63          	beq	s3,s4,7e0 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 7ca:	0485                	addi	s1,s1,1
 7cc:	fff4c903          	lbu	s2,-1(s1)
 7d0:	16090763          	beqz	s2,93e <vprintf+0x1b6>
    if(state == 0){
 7d4:	fe0999e3          	bnez	s3,7c6 <vprintf+0x3e>
      if(c == '%'){
 7d8:	ff4910e3          	bne	s2,s4,7b8 <vprintf+0x30>
        state = '%';
 7dc:	89d2                	mv	s3,s4
 7de:	b7f5                	j	7ca <vprintf+0x42>
      if(c == 'd'){
 7e0:	13490463          	beq	s2,s4,908 <vprintf+0x180>
 7e4:	f9d9079b          	addiw	a5,s2,-99
 7e8:	0ff7f793          	zext.b	a5,a5
 7ec:	12fb6763          	bltu	s6,a5,91a <vprintf+0x192>
 7f0:	f9d9079b          	addiw	a5,s2,-99
 7f4:	0ff7f713          	zext.b	a4,a5
 7f8:	12eb6163          	bltu	s6,a4,91a <vprintf+0x192>
 7fc:	00271793          	slli	a5,a4,0x2
 800:	00000717          	auipc	a4,0x0
 804:	53070713          	addi	a4,a4,1328 # d30 <malloc+0x2f6>
 808:	97ba                	add	a5,a5,a4
 80a:	439c                	lw	a5,0(a5)
 80c:	97ba                	add	a5,a5,a4
 80e:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 810:	008b8913          	addi	s2,s7,8
 814:	4685                	li	a3,1
 816:	4629                	li	a2,10
 818:	000ba583          	lw	a1,0(s7)
 81c:	8556                	mv	a0,s5
 81e:	00000097          	auipc	ra,0x0
 822:	ec0080e7          	jalr	-320(ra) # 6de <printint>
 826:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 828:	4981                	li	s3,0
 82a:	b745                	j	7ca <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 82c:	008b8913          	addi	s2,s7,8
 830:	4681                	li	a3,0
 832:	4629                	li	a2,10
 834:	000ba583          	lw	a1,0(s7)
 838:	8556                	mv	a0,s5
 83a:	00000097          	auipc	ra,0x0
 83e:	ea4080e7          	jalr	-348(ra) # 6de <printint>
 842:	8bca                	mv	s7,s2
      state = 0;
 844:	4981                	li	s3,0
 846:	b751                	j	7ca <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 848:	008b8913          	addi	s2,s7,8
 84c:	4681                	li	a3,0
 84e:	4641                	li	a2,16
 850:	000ba583          	lw	a1,0(s7)
 854:	8556                	mv	a0,s5
 856:	00000097          	auipc	ra,0x0
 85a:	e88080e7          	jalr	-376(ra) # 6de <printint>
 85e:	8bca                	mv	s7,s2
      state = 0;
 860:	4981                	li	s3,0
 862:	b7a5                	j	7ca <vprintf+0x42>
 864:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 866:	008b8c13          	addi	s8,s7,8
 86a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 86e:	03000593          	li	a1,48
 872:	8556                	mv	a0,s5
 874:	00000097          	auipc	ra,0x0
 878:	e48080e7          	jalr	-440(ra) # 6bc <putc>
  putc(fd, 'x');
 87c:	07800593          	li	a1,120
 880:	8556                	mv	a0,s5
 882:	00000097          	auipc	ra,0x0
 886:	e3a080e7          	jalr	-454(ra) # 6bc <putc>
 88a:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 88c:	00000b97          	auipc	s7,0x0
 890:	4fcb8b93          	addi	s7,s7,1276 # d88 <digits>
 894:	03c9d793          	srli	a5,s3,0x3c
 898:	97de                	add	a5,a5,s7
 89a:	0007c583          	lbu	a1,0(a5)
 89e:	8556                	mv	a0,s5
 8a0:	00000097          	auipc	ra,0x0
 8a4:	e1c080e7          	jalr	-484(ra) # 6bc <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 8a8:	0992                	slli	s3,s3,0x4
 8aa:	397d                	addiw	s2,s2,-1
 8ac:	fe0914e3          	bnez	s2,894 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 8b0:	8be2                	mv	s7,s8
      state = 0;
 8b2:	4981                	li	s3,0
 8b4:	6c02                	ld	s8,0(sp)
 8b6:	bf11                	j	7ca <vprintf+0x42>
        s = va_arg(ap, char*);
 8b8:	008b8993          	addi	s3,s7,8
 8bc:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 8c0:	02090163          	beqz	s2,8e2 <vprintf+0x15a>
        while(*s != 0){
 8c4:	00094583          	lbu	a1,0(s2)
 8c8:	c9a5                	beqz	a1,938 <vprintf+0x1b0>
          putc(fd, *s);
 8ca:	8556                	mv	a0,s5
 8cc:	00000097          	auipc	ra,0x0
 8d0:	df0080e7          	jalr	-528(ra) # 6bc <putc>
          s++;
 8d4:	0905                	addi	s2,s2,1
        while(*s != 0){
 8d6:	00094583          	lbu	a1,0(s2)
 8da:	f9e5                	bnez	a1,8ca <vprintf+0x142>
        s = va_arg(ap, char*);
 8dc:	8bce                	mv	s7,s3
      state = 0;
 8de:	4981                	li	s3,0
 8e0:	b5ed                	j	7ca <vprintf+0x42>
          s = "(null)";
 8e2:	00000917          	auipc	s2,0x0
 8e6:	44690913          	addi	s2,s2,1094 # d28 <malloc+0x2ee>
        while(*s != 0){
 8ea:	02800593          	li	a1,40
 8ee:	bff1                	j	8ca <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 8f0:	008b8913          	addi	s2,s7,8
 8f4:	000bc583          	lbu	a1,0(s7)
 8f8:	8556                	mv	a0,s5
 8fa:	00000097          	auipc	ra,0x0
 8fe:	dc2080e7          	jalr	-574(ra) # 6bc <putc>
 902:	8bca                	mv	s7,s2
      state = 0;
 904:	4981                	li	s3,0
 906:	b5d1                	j	7ca <vprintf+0x42>
        putc(fd, c);
 908:	02500593          	li	a1,37
 90c:	8556                	mv	a0,s5
 90e:	00000097          	auipc	ra,0x0
 912:	dae080e7          	jalr	-594(ra) # 6bc <putc>
      state = 0;
 916:	4981                	li	s3,0
 918:	bd4d                	j	7ca <vprintf+0x42>
        putc(fd, '%');
 91a:	02500593          	li	a1,37
 91e:	8556                	mv	a0,s5
 920:	00000097          	auipc	ra,0x0
 924:	d9c080e7          	jalr	-612(ra) # 6bc <putc>
        putc(fd, c);
 928:	85ca                	mv	a1,s2
 92a:	8556                	mv	a0,s5
 92c:	00000097          	auipc	ra,0x0
 930:	d90080e7          	jalr	-624(ra) # 6bc <putc>
      state = 0;
 934:	4981                	li	s3,0
 936:	bd51                	j	7ca <vprintf+0x42>
        s = va_arg(ap, char*);
 938:	8bce                	mv	s7,s3
      state = 0;
 93a:	4981                	li	s3,0
 93c:	b579                	j	7ca <vprintf+0x42>
 93e:	74e2                	ld	s1,56(sp)
 940:	79a2                	ld	s3,40(sp)
 942:	7a02                	ld	s4,32(sp)
 944:	6ae2                	ld	s5,24(sp)
 946:	6b42                	ld	s6,16(sp)
 948:	6ba2                	ld	s7,8(sp)
    }
  }
}
 94a:	60a6                	ld	ra,72(sp)
 94c:	6406                	ld	s0,64(sp)
 94e:	7942                	ld	s2,48(sp)
 950:	6161                	addi	sp,sp,80
 952:	8082                	ret

0000000000000954 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 954:	715d                	addi	sp,sp,-80
 956:	ec06                	sd	ra,24(sp)
 958:	e822                	sd	s0,16(sp)
 95a:	1000                	addi	s0,sp,32
 95c:	e010                	sd	a2,0(s0)
 95e:	e414                	sd	a3,8(s0)
 960:	e818                	sd	a4,16(s0)
 962:	ec1c                	sd	a5,24(s0)
 964:	03043023          	sd	a6,32(s0)
 968:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 96c:	8622                	mv	a2,s0
 96e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 972:	00000097          	auipc	ra,0x0
 976:	e16080e7          	jalr	-490(ra) # 788 <vprintf>
}
 97a:	60e2                	ld	ra,24(sp)
 97c:	6442                	ld	s0,16(sp)
 97e:	6161                	addi	sp,sp,80
 980:	8082                	ret

0000000000000982 <printf>:

void
printf(const char *fmt, ...)
{
 982:	711d                	addi	sp,sp,-96
 984:	ec06                	sd	ra,24(sp)
 986:	e822                	sd	s0,16(sp)
 988:	1000                	addi	s0,sp,32
 98a:	e40c                	sd	a1,8(s0)
 98c:	e810                	sd	a2,16(s0)
 98e:	ec14                	sd	a3,24(s0)
 990:	f018                	sd	a4,32(s0)
 992:	f41c                	sd	a5,40(s0)
 994:	03043823          	sd	a6,48(s0)
 998:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 99c:	00840613          	addi	a2,s0,8
 9a0:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 9a4:	85aa                	mv	a1,a0
 9a6:	4505                	li	a0,1
 9a8:	00000097          	auipc	ra,0x0
 9ac:	de0080e7          	jalr	-544(ra) # 788 <vprintf>
}
 9b0:	60e2                	ld	ra,24(sp)
 9b2:	6442                	ld	s0,16(sp)
 9b4:	6125                	addi	sp,sp,96
 9b6:	8082                	ret

00000000000009b8 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 9b8:	1141                	addi	sp,sp,-16
 9ba:	e422                	sd	s0,8(sp)
 9bc:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 9be:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9c2:	00001797          	auipc	a5,0x1
 9c6:	c567b783          	ld	a5,-938(a5) # 1618 <freep>
 9ca:	a02d                	j	9f4 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 9cc:	4618                	lw	a4,8(a2)
 9ce:	9f2d                	addw	a4,a4,a1
 9d0:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 9d4:	6398                	ld	a4,0(a5)
 9d6:	6310                	ld	a2,0(a4)
 9d8:	a83d                	j	a16 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 9da:	ff852703          	lw	a4,-8(a0)
 9de:	9f31                	addw	a4,a4,a2
 9e0:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 9e2:	ff053683          	ld	a3,-16(a0)
 9e6:	a091                	j	a2a <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9e8:	6398                	ld	a4,0(a5)
 9ea:	00e7e463          	bltu	a5,a4,9f2 <free+0x3a>
 9ee:	00e6ea63          	bltu	a3,a4,a02 <free+0x4a>
{
 9f2:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9f4:	fed7fae3          	bgeu	a5,a3,9e8 <free+0x30>
 9f8:	6398                	ld	a4,0(a5)
 9fa:	00e6e463          	bltu	a3,a4,a02 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9fe:	fee7eae3          	bltu	a5,a4,9f2 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 a02:	ff852583          	lw	a1,-8(a0)
 a06:	6390                	ld	a2,0(a5)
 a08:	02059813          	slli	a6,a1,0x20
 a0c:	01c85713          	srli	a4,a6,0x1c
 a10:	9736                	add	a4,a4,a3
 a12:	fae60de3          	beq	a2,a4,9cc <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 a16:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 a1a:	4790                	lw	a2,8(a5)
 a1c:	02061593          	slli	a1,a2,0x20
 a20:	01c5d713          	srli	a4,a1,0x1c
 a24:	973e                	add	a4,a4,a5
 a26:	fae68ae3          	beq	a3,a4,9da <free+0x22>
    p->s.ptr = bp->s.ptr;
 a2a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 a2c:	00001717          	auipc	a4,0x1
 a30:	bef73623          	sd	a5,-1044(a4) # 1618 <freep>
}
 a34:	6422                	ld	s0,8(sp)
 a36:	0141                	addi	sp,sp,16
 a38:	8082                	ret

0000000000000a3a <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 a3a:	7139                	addi	sp,sp,-64
 a3c:	fc06                	sd	ra,56(sp)
 a3e:	f822                	sd	s0,48(sp)
 a40:	f426                	sd	s1,40(sp)
 a42:	ec4e                	sd	s3,24(sp)
 a44:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a46:	02051493          	slli	s1,a0,0x20
 a4a:	9081                	srli	s1,s1,0x20
 a4c:	04bd                	addi	s1,s1,15
 a4e:	8091                	srli	s1,s1,0x4
 a50:	0014899b          	addiw	s3,s1,1
 a54:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 a56:	00001517          	auipc	a0,0x1
 a5a:	bc253503          	ld	a0,-1086(a0) # 1618 <freep>
 a5e:	c915                	beqz	a0,a92 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a60:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a62:	4798                	lw	a4,8(a5)
 a64:	08977f63          	bgeu	a4,s1,b02 <malloc+0xc8>
 a68:	f04a                	sd	s2,32(sp)
 a6a:	e852                	sd	s4,16(sp)
 a6c:	e456                	sd	s5,8(sp)
 a6e:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 a70:	8a4e                	mv	s4,s3
 a72:	0009871b          	sext.w	a4,s3
 a76:	6685                	lui	a3,0x1
 a78:	00d77363          	bgeu	a4,a3,a7e <malloc+0x44>
 a7c:	6a05                	lui	s4,0x1
 a7e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a82:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a86:	00001917          	auipc	s2,0x1
 a8a:	b9290913          	addi	s2,s2,-1134 # 1618 <freep>
  if(p == (char*)-1)
 a8e:	5afd                	li	s5,-1
 a90:	a099                	j	ad6 <malloc+0x9c>
 a92:	f04a                	sd	s2,32(sp)
 a94:	e852                	sd	s4,16(sp)
 a96:	e456                	sd	s5,8(sp)
 a98:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 a9a:	00001717          	auipc	a4,0x1
 a9e:	b7e70713          	addi	a4,a4,-1154 # 1618 <freep>
 aa2:	00001797          	auipc	a5,0x1
 aa6:	b7e78793          	addi	a5,a5,-1154 # 1620 <base>
 aaa:	e31c                	sd	a5,0(a4)
 aac:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 aae:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 ab2:	bf7d                	j	a70 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 ab4:	6398                	ld	a4,0(a5)
 ab6:	e118                	sd	a4,0(a0)
 ab8:	a08d                	j	b1a <malloc+0xe0>
  hp->s.size = nu;
 aba:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 abe:	0541                	addi	a0,a0,16
 ac0:	00000097          	auipc	ra,0x0
 ac4:	ef8080e7          	jalr	-264(ra) # 9b8 <free>
  return freep;
 ac8:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 acc:	c13d                	beqz	a0,b32 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 ace:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 ad0:	4798                	lw	a4,8(a5)
 ad2:	02977463          	bgeu	a4,s1,afa <malloc+0xc0>
    if(p == freep)
 ad6:	00093703          	ld	a4,0(s2)
 ada:	853e                	mv	a0,a5
 adc:	fef719e3          	bne	a4,a5,ace <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 ae0:	8552                	mv	a0,s4
 ae2:	00000097          	auipc	ra,0x0
 ae6:	b32080e7          	jalr	-1230(ra) # 614 <sbrk>
  if(p == (char*)-1)
 aea:	fd5518e3          	bne	a0,s5,aba <malloc+0x80>
        return 0;
 aee:	4501                	li	a0,0
 af0:	7902                	ld	s2,32(sp)
 af2:	6a42                	ld	s4,16(sp)
 af4:	6aa2                	ld	s5,8(sp)
 af6:	6b02                	ld	s6,0(sp)
 af8:	a03d                	j	b26 <malloc+0xec>
 afa:	7902                	ld	s2,32(sp)
 afc:	6a42                	ld	s4,16(sp)
 afe:	6aa2                	ld	s5,8(sp)
 b00:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 b02:	fae489e3          	beq	s1,a4,ab4 <malloc+0x7a>
        p->s.size -= nunits;
 b06:	4137073b          	subw	a4,a4,s3
 b0a:	c798                	sw	a4,8(a5)
        p += p->s.size;
 b0c:	02071693          	slli	a3,a4,0x20
 b10:	01c6d713          	srli	a4,a3,0x1c
 b14:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 b16:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 b1a:	00001717          	auipc	a4,0x1
 b1e:	aea73f23          	sd	a0,-1282(a4) # 1618 <freep>
      return (void*)(p + 1);
 b22:	01078513          	addi	a0,a5,16
  }
}
 b26:	70e2                	ld	ra,56(sp)
 b28:	7442                	ld	s0,48(sp)
 b2a:	74a2                	ld	s1,40(sp)
 b2c:	69e2                	ld	s3,24(sp)
 b2e:	6121                	addi	sp,sp,64
 b30:	8082                	ret
 b32:	7902                	ld	s2,32(sp)
 b34:	6a42                	ld	s4,16(sp)
 b36:	6aa2                	ld	s5,8(sp)
 b38:	6b02                	ld	s6,0(sp)
 b3a:	b7f5                	j	b26 <malloc+0xec>
