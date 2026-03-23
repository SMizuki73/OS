
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
char *argv[] = { "sh", 0 };
char *tests[] = {"getcwd", "shutdown", "getpid", "times", "uname", 0};

int
main(void)
{
   0:	7139                	addi	sp,sp,-64
   2:	fc06                	sd	ra,56(sp)
   4:	f822                	sd	s0,48(sp)
   6:	0080                	addi	s0,sp,64

  // if(open("console", O_RDWR) < 0){
  //   mknod("console", CONSOLE, 0);
  //   open("console", O_RDWR);
  // }
  dev(O_RDWR, CONSOLE, 0);
   8:	4601                	li	a2,0
   a:	4585                	li	a1,1
   c:	4509                	li	a0,2
   e:	00000097          	auipc	ra,0x0
  12:	462080e7          	jalr	1122(ra) # 470 <dev>
  dup(0);  // stdout
  16:	4501                	li	a0,0
  18:	00000097          	auipc	ra,0x0
  1c:	426080e7          	jalr	1062(ra) # 43e <dup>
  dup(0);  // stderr
  20:	4501                	li	a0,0
  22:	00000097          	auipc	ra,0x0
  26:	41c080e7          	jalr	1052(ra) # 43e <dup>

  for(int i = 0; tests[i]; i++){
  2a:	00001797          	auipc	a5,0x1
  2e:	e5e7b783          	ld	a5,-418(a5) # e88 <tests>
  32:	c7e5                	beqz	a5,11a <main+0x11a>
  34:	f426                	sd	s1,40(sp)
  36:	f04a                	sd	s2,32(sp)
  38:	ec4e                	sd	s3,24(sp)
  3a:	e852                	sd	s4,16(sp)
  3c:	e456                	sd	s5,8(sp)
  3e:	00001917          	auipc	s2,0x1
  42:	e4a90913          	addi	s2,s2,-438 # e88 <tests>
  46:	4981                	li	s3,0
    printf("init: starting sh\n");
  48:	00001a97          	auipc	s5,0x1
  4c:	900a8a93          	addi	s5,s5,-1792 # 948 <malloc+0x106>
    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
      if(wpid == pid){
        printf("init: shell exited, shutting down...\n");
  50:	00001a17          	auipc	s4,0x1
  54:	940a0a13          	addi	s4,s4,-1728 # 990 <malloc+0x14e>
  58:	a88d                	j	ca <main+0xca>
      printf("init: fork failed\n");
  5a:	00001517          	auipc	a0,0x1
  5e:	90650513          	addi	a0,a0,-1786 # 960 <malloc+0x11e>
  62:	00000097          	auipc	ra,0x0
  66:	728080e7          	jalr	1832(ra) # 78a <printf>
      exit(1);
  6a:	4505                	li	a0,1
  6c:	00000097          	auipc	ra,0x0
  70:	370080e7          	jalr	880(ra) # 3dc <exit>
      exec(tests[i], argv);
  74:	098e                	slli	s3,s3,0x3
  76:	00001497          	auipc	s1,0x1
  7a:	e1248493          	addi	s1,s1,-494 # e88 <tests>
  7e:	94ce                	add	s1,s1,s3
  80:	00001597          	auipc	a1,0x1
  84:	e3858593          	addi	a1,a1,-456 # eb8 <argv>
  88:	6088                	ld	a0,0(s1)
  8a:	00000097          	auipc	ra,0x0
  8e:	38c080e7          	jalr	908(ra) # 416 <exec>
      printf("init: exec %s failed\n", tests[i]);
  92:	608c                	ld	a1,0(s1)
  94:	00001517          	auipc	a0,0x1
  98:	8e450513          	addi	a0,a0,-1820 # 978 <malloc+0x136>
  9c:	00000097          	auipc	ra,0x0
  a0:	6ee080e7          	jalr	1774(ra) # 78a <printf>
      exit(1);
  a4:	4505                	li	a0,1
  a6:	00000097          	auipc	ra,0x0
  aa:	336080e7          	jalr	822(ra) # 3dc <exit>
        printf("init: shell exited, shutting down...\n");
  ae:	8552                	mv	a0,s4
  b0:	00000097          	auipc	ra,0x0
  b4:	6da080e7          	jalr	1754(ra) # 78a <printf>
        shutdown();
  b8:	00000097          	auipc	ra,0x0
  bc:	3f0080e7          	jalr	1008(ra) # 4a8 <shutdown>
  for(int i = 0; tests[i]; i++){
  c0:	2985                	addiw	s3,s3,1
  c2:	0921                	addi	s2,s2,8
  c4:	00093783          	ld	a5,0(s2)
  c8:	c7a1                	beqz	a5,110 <main+0x110>
    printf("init: starting sh\n");
  ca:	8556                	mv	a0,s5
  cc:	00000097          	auipc	ra,0x0
  d0:	6be080e7          	jalr	1726(ra) # 78a <printf>
    pid = fork();
  d4:	00000097          	auipc	ra,0x0
  d8:	300080e7          	jalr	768(ra) # 3d4 <fork>
  dc:	84aa                	mv	s1,a0
    if(pid < 0){
  de:	f6054ee3          	bltz	a0,5a <main+0x5a>
    if(pid == 0){
  e2:	d949                	beqz	a0,74 <main+0x74>
      wpid = wait((int *) 0);
  e4:	4501                	li	a0,0
  e6:	00000097          	auipc	ra,0x0
  ea:	2fe080e7          	jalr	766(ra) # 3e4 <wait>
      if(wpid == pid){
  ee:	fca480e3          	beq	s1,a0,ae <main+0xae>
        // the shell exited; restart it.
        break;
      } else if(wpid < 0){
  f2:	fe0559e3          	bgez	a0,e4 <main+0xe4>
        printf("init: wait returned an error\n");
  f6:	00001517          	auipc	a0,0x1
  fa:	8c250513          	addi	a0,a0,-1854 # 9b8 <malloc+0x176>
  fe:	00000097          	auipc	ra,0x0
 102:	68c080e7          	jalr	1676(ra) # 78a <printf>
        exit(1);
 106:	4505                	li	a0,1
 108:	00000097          	auipc	ra,0x0
 10c:	2d4080e7          	jalr	724(ra) # 3dc <exit>
 110:	74a2                	ld	s1,40(sp)
 112:	7902                	ld	s2,32(sp)
 114:	69e2                	ld	s3,24(sp)
 116:	6a42                	ld	s4,16(sp)
 118:	6aa2                	ld	s5,8(sp)
      } else {
        // it was a parentless process; do nothing.
      }
    }
  }
}
 11a:	4501                	li	a0,0
 11c:	70e2                	ld	ra,56(sp)
 11e:	7442                	ld	s0,48(sp)
 120:	6121                	addi	sp,sp,64
 122:	8082                	ret

0000000000000124 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 124:	1141                	addi	sp,sp,-16
 126:	e422                	sd	s0,8(sp)
 128:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 12a:	87aa                	mv	a5,a0
 12c:	0585                	addi	a1,a1,1
 12e:	0785                	addi	a5,a5,1
 130:	fff5c703          	lbu	a4,-1(a1)
 134:	fee78fa3          	sb	a4,-1(a5)
 138:	fb75                	bnez	a4,12c <strcpy+0x8>
    ;
  return os;
}
 13a:	6422                	ld	s0,8(sp)
 13c:	0141                	addi	sp,sp,16
 13e:	8082                	ret

0000000000000140 <strcat>:

char*
strcat(char *s, const char *t)
{
 140:	1141                	addi	sp,sp,-16
 142:	e422                	sd	s0,8(sp)
 144:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 146:	00054783          	lbu	a5,0(a0)
 14a:	c385                	beqz	a5,16a <strcat+0x2a>
 14c:	87aa                	mv	a5,a0
    s++;
 14e:	0785                	addi	a5,a5,1
  while(*s)
 150:	0007c703          	lbu	a4,0(a5)
 154:	ff6d                	bnez	a4,14e <strcat+0xe>
  while((*s++ = *t++))
 156:	0585                	addi	a1,a1,1
 158:	0785                	addi	a5,a5,1
 15a:	fff5c703          	lbu	a4,-1(a1)
 15e:	fee78fa3          	sb	a4,-1(a5)
 162:	fb75                	bnez	a4,156 <strcat+0x16>
    ;
  return os;
}
 164:	6422                	ld	s0,8(sp)
 166:	0141                	addi	sp,sp,16
 168:	8082                	ret
  while(*s)
 16a:	87aa                	mv	a5,a0
 16c:	b7ed                	j	156 <strcat+0x16>

000000000000016e <strcmp>:


int
strcmp(const char *p, const char *q)
{
 16e:	1141                	addi	sp,sp,-16
 170:	e422                	sd	s0,8(sp)
 172:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 174:	00054783          	lbu	a5,0(a0)
 178:	cb91                	beqz	a5,18c <strcmp+0x1e>
 17a:	0005c703          	lbu	a4,0(a1)
 17e:	00f71763          	bne	a4,a5,18c <strcmp+0x1e>
    p++, q++;
 182:	0505                	addi	a0,a0,1
 184:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 186:	00054783          	lbu	a5,0(a0)
 18a:	fbe5                	bnez	a5,17a <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 18c:	0005c503          	lbu	a0,0(a1)
}
 190:	40a7853b          	subw	a0,a5,a0
 194:	6422                	ld	s0,8(sp)
 196:	0141                	addi	sp,sp,16
 198:	8082                	ret

000000000000019a <strlen>:

uint
strlen(const char *s)
{
 19a:	1141                	addi	sp,sp,-16
 19c:	e422                	sd	s0,8(sp)
 19e:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1a0:	00054783          	lbu	a5,0(a0)
 1a4:	cf91                	beqz	a5,1c0 <strlen+0x26>
 1a6:	0505                	addi	a0,a0,1
 1a8:	87aa                	mv	a5,a0
 1aa:	86be                	mv	a3,a5
 1ac:	0785                	addi	a5,a5,1
 1ae:	fff7c703          	lbu	a4,-1(a5)
 1b2:	ff65                	bnez	a4,1aa <strlen+0x10>
 1b4:	40a6853b          	subw	a0,a3,a0
 1b8:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 1ba:	6422                	ld	s0,8(sp)
 1bc:	0141                	addi	sp,sp,16
 1be:	8082                	ret
  for(n = 0; s[n]; n++)
 1c0:	4501                	li	a0,0
 1c2:	bfe5                	j	1ba <strlen+0x20>

00000000000001c4 <memset>:

void*
memset(void *dst, int c, uint n)
{
 1c4:	1141                	addi	sp,sp,-16
 1c6:	e422                	sd	s0,8(sp)
 1c8:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 1ca:	ca19                	beqz	a2,1e0 <memset+0x1c>
 1cc:	87aa                	mv	a5,a0
 1ce:	1602                	slli	a2,a2,0x20
 1d0:	9201                	srli	a2,a2,0x20
 1d2:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 1d6:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 1da:	0785                	addi	a5,a5,1
 1dc:	fee79de3          	bne	a5,a4,1d6 <memset+0x12>
  }
  return dst;
}
 1e0:	6422                	ld	s0,8(sp)
 1e2:	0141                	addi	sp,sp,16
 1e4:	8082                	ret

00000000000001e6 <strchr>:

char*
strchr(const char *s, char c)
{
 1e6:	1141                	addi	sp,sp,-16
 1e8:	e422                	sd	s0,8(sp)
 1ea:	0800                	addi	s0,sp,16
  for(; *s; s++)
 1ec:	00054783          	lbu	a5,0(a0)
 1f0:	cb99                	beqz	a5,206 <strchr+0x20>
    if(*s == c)
 1f2:	00f58763          	beq	a1,a5,200 <strchr+0x1a>
  for(; *s; s++)
 1f6:	0505                	addi	a0,a0,1
 1f8:	00054783          	lbu	a5,0(a0)
 1fc:	fbfd                	bnez	a5,1f2 <strchr+0xc>
      return (char*)s;
  return 0;
 1fe:	4501                	li	a0,0
}
 200:	6422                	ld	s0,8(sp)
 202:	0141                	addi	sp,sp,16
 204:	8082                	ret
  return 0;
 206:	4501                	li	a0,0
 208:	bfe5                	j	200 <strchr+0x1a>

000000000000020a <gets>:

char*
gets(char *buf, int max)
{
 20a:	711d                	addi	sp,sp,-96
 20c:	ec86                	sd	ra,88(sp)
 20e:	e8a2                	sd	s0,80(sp)
 210:	e4a6                	sd	s1,72(sp)
 212:	e0ca                	sd	s2,64(sp)
 214:	fc4e                	sd	s3,56(sp)
 216:	f852                	sd	s4,48(sp)
 218:	f456                	sd	s5,40(sp)
 21a:	f05a                	sd	s6,32(sp)
 21c:	ec5e                	sd	s7,24(sp)
 21e:	e862                	sd	s8,16(sp)
 220:	1080                	addi	s0,sp,96
 222:	8baa                	mv	s7,a0
 224:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 226:	892a                	mv	s2,a0
 228:	4481                	li	s1,0
    cc = read(0, &c, 1);
 22a:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 22e:	4b29                	li	s6,10
 230:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 232:	89a6                	mv	s3,s1
 234:	2485                	addiw	s1,s1,1
 236:	0344d763          	bge	s1,s4,264 <gets+0x5a>
    cc = read(0, &c, 1);
 23a:	4605                	li	a2,1
 23c:	85d6                	mv	a1,s5
 23e:	4501                	li	a0,0
 240:	00000097          	auipc	ra,0x0
 244:	1b4080e7          	jalr	436(ra) # 3f4 <read>
    if(cc < 1)
 248:	00a05e63          	blez	a0,264 <gets+0x5a>
    buf[i++] = c;
 24c:	faf44783          	lbu	a5,-81(s0)
 250:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 254:	01678763          	beq	a5,s6,262 <gets+0x58>
 258:	0905                	addi	s2,s2,1
 25a:	fd879ce3          	bne	a5,s8,232 <gets+0x28>
    buf[i++] = c;
 25e:	89a6                	mv	s3,s1
 260:	a011                	j	264 <gets+0x5a>
 262:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 264:	99de                	add	s3,s3,s7
 266:	00098023          	sb	zero,0(s3)
  return buf;
}
 26a:	855e                	mv	a0,s7
 26c:	60e6                	ld	ra,88(sp)
 26e:	6446                	ld	s0,80(sp)
 270:	64a6                	ld	s1,72(sp)
 272:	6906                	ld	s2,64(sp)
 274:	79e2                	ld	s3,56(sp)
 276:	7a42                	ld	s4,48(sp)
 278:	7aa2                	ld	s5,40(sp)
 27a:	7b02                	ld	s6,32(sp)
 27c:	6be2                	ld	s7,24(sp)
 27e:	6c42                	ld	s8,16(sp)
 280:	6125                	addi	sp,sp,96
 282:	8082                	ret

0000000000000284 <stat>:

int
stat(const char *n, struct stat *st)
{
 284:	1101                	addi	sp,sp,-32
 286:	ec06                	sd	ra,24(sp)
 288:	e822                	sd	s0,16(sp)
 28a:	e04a                	sd	s2,0(sp)
 28c:	1000                	addi	s0,sp,32
 28e:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 290:	4581                	li	a1,0
 292:	00000097          	auipc	ra,0x0
 296:	18c080e7          	jalr	396(ra) # 41e <open>
  if(fd < 0)
 29a:	02054663          	bltz	a0,2c6 <stat+0x42>
 29e:	e426                	sd	s1,8(sp)
 2a0:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2a2:	85ca                	mv	a1,s2
 2a4:	00000097          	auipc	ra,0x0
 2a8:	182080e7          	jalr	386(ra) # 426 <fstat>
 2ac:	892a                	mv	s2,a0
  close(fd);
 2ae:	8526                	mv	a0,s1
 2b0:	00000097          	auipc	ra,0x0
 2b4:	156080e7          	jalr	342(ra) # 406 <close>
  return r;
 2b8:	64a2                	ld	s1,8(sp)
}
 2ba:	854a                	mv	a0,s2
 2bc:	60e2                	ld	ra,24(sp)
 2be:	6442                	ld	s0,16(sp)
 2c0:	6902                	ld	s2,0(sp)
 2c2:	6105                	addi	sp,sp,32
 2c4:	8082                	ret
    return -1;
 2c6:	597d                	li	s2,-1
 2c8:	bfcd                	j	2ba <stat+0x36>

00000000000002ca <atoi>:

int
atoi(const char *s)
{
 2ca:	1141                	addi	sp,sp,-16
 2cc:	e422                	sd	s0,8(sp)
 2ce:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 2d0:	00054703          	lbu	a4,0(a0)
 2d4:	02d00793          	li	a5,45
  int neg = 1;
 2d8:	4585                	li	a1,1
  if (*s == '-') {
 2da:	04f70363          	beq	a4,a5,320 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 2de:	00054703          	lbu	a4,0(a0)
 2e2:	fd07079b          	addiw	a5,a4,-48
 2e6:	0ff7f793          	zext.b	a5,a5
 2ea:	46a5                	li	a3,9
 2ec:	02f6ed63          	bltu	a3,a5,326 <atoi+0x5c>
  n = 0;
 2f0:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 2f2:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 2f4:	0505                	addi	a0,a0,1
 2f6:	0026979b          	slliw	a5,a3,0x2
 2fa:	9fb5                	addw	a5,a5,a3
 2fc:	0017979b          	slliw	a5,a5,0x1
 300:	9fb9                	addw	a5,a5,a4
 302:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 306:	00054703          	lbu	a4,0(a0)
 30a:	fd07079b          	addiw	a5,a4,-48
 30e:	0ff7f793          	zext.b	a5,a5
 312:	fef671e3          	bgeu	a2,a5,2f4 <atoi+0x2a>
  return n * neg;
}
 316:	02d5853b          	mulw	a0,a1,a3
 31a:	6422                	ld	s0,8(sp)
 31c:	0141                	addi	sp,sp,16
 31e:	8082                	ret
    s++;
 320:	0505                	addi	a0,a0,1
    neg = -1;
 322:	55fd                	li	a1,-1
 324:	bf6d                	j	2de <atoi+0x14>
  n = 0;
 326:	4681                	li	a3,0
 328:	b7fd                	j	316 <atoi+0x4c>

000000000000032a <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 32a:	1141                	addi	sp,sp,-16
 32c:	e422                	sd	s0,8(sp)
 32e:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 330:	02b57463          	bgeu	a0,a1,358 <memmove+0x2e>
    while(n-- > 0)
 334:	00c05f63          	blez	a2,352 <memmove+0x28>
 338:	1602                	slli	a2,a2,0x20
 33a:	9201                	srli	a2,a2,0x20
 33c:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 340:	872a                	mv	a4,a0
      *dst++ = *src++;
 342:	0585                	addi	a1,a1,1
 344:	0705                	addi	a4,a4,1
 346:	fff5c683          	lbu	a3,-1(a1)
 34a:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 34e:	fef71ae3          	bne	a4,a5,342 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 352:	6422                	ld	s0,8(sp)
 354:	0141                	addi	sp,sp,16
 356:	8082                	ret
    dst += n;
 358:	00c50733          	add	a4,a0,a2
    src += n;
 35c:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 35e:	fec05ae3          	blez	a2,352 <memmove+0x28>
 362:	fff6079b          	addiw	a5,a2,-1
 366:	1782                	slli	a5,a5,0x20
 368:	9381                	srli	a5,a5,0x20
 36a:	fff7c793          	not	a5,a5
 36e:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 370:	15fd                	addi	a1,a1,-1
 372:	177d                	addi	a4,a4,-1
 374:	0005c683          	lbu	a3,0(a1)
 378:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 37c:	fee79ae3          	bne	a5,a4,370 <memmove+0x46>
 380:	bfc9                	j	352 <memmove+0x28>

0000000000000382 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 382:	1141                	addi	sp,sp,-16
 384:	e422                	sd	s0,8(sp)
 386:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 388:	ca05                	beqz	a2,3b8 <memcmp+0x36>
 38a:	fff6069b          	addiw	a3,a2,-1
 38e:	1682                	slli	a3,a3,0x20
 390:	9281                	srli	a3,a3,0x20
 392:	0685                	addi	a3,a3,1
 394:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 396:	00054783          	lbu	a5,0(a0)
 39a:	0005c703          	lbu	a4,0(a1)
 39e:	00e79863          	bne	a5,a4,3ae <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 3a2:	0505                	addi	a0,a0,1
    p2++;
 3a4:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3a6:	fed518e3          	bne	a0,a3,396 <memcmp+0x14>
  }
  return 0;
 3aa:	4501                	li	a0,0
 3ac:	a019                	j	3b2 <memcmp+0x30>
      return *p1 - *p2;
 3ae:	40e7853b          	subw	a0,a5,a4
}
 3b2:	6422                	ld	s0,8(sp)
 3b4:	0141                	addi	sp,sp,16
 3b6:	8082                	ret
  return 0;
 3b8:	4501                	li	a0,0
 3ba:	bfe5                	j	3b2 <memcmp+0x30>

00000000000003bc <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3bc:	1141                	addi	sp,sp,-16
 3be:	e406                	sd	ra,8(sp)
 3c0:	e022                	sd	s0,0(sp)
 3c2:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 3c4:	00000097          	auipc	ra,0x0
 3c8:	f66080e7          	jalr	-154(ra) # 32a <memmove>
}
 3cc:	60a2                	ld	ra,8(sp)
 3ce:	6402                	ld	s0,0(sp)
 3d0:	0141                	addi	sp,sp,16
 3d2:	8082                	ret

00000000000003d4 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 3d4:	4885                	li	a7,1
 ecall
 3d6:	00000073          	ecall
 ret
 3da:	8082                	ret

00000000000003dc <exit>:
.global exit
exit:
 li a7, SYS_exit
 3dc:	4889                	li	a7,2
 ecall
 3de:	00000073          	ecall
 ret
 3e2:	8082                	ret

00000000000003e4 <wait>:
.global wait
wait:
 li a7, SYS_wait
 3e4:	488d                	li	a7,3
 ecall
 3e6:	00000073          	ecall
 ret
 3ea:	8082                	ret

00000000000003ec <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3ec:	4891                	li	a7,4
 ecall
 3ee:	00000073          	ecall
 ret
 3f2:	8082                	ret

00000000000003f4 <read>:
.global read
read:
 li a7, SYS_read
 3f4:	4895                	li	a7,5
 ecall
 3f6:	00000073          	ecall
 ret
 3fa:	8082                	ret

00000000000003fc <write>:
.global write
write:
 li a7, SYS_write
 3fc:	04000893          	li	a7,64
 ecall
 400:	00000073          	ecall
 ret
 404:	8082                	ret

0000000000000406 <close>:
.global close
close:
 li a7, SYS_close
 406:	48d5                	li	a7,21
 ecall
 408:	00000073          	ecall
 ret
 40c:	8082                	ret

000000000000040e <kill>:
.global kill
kill:
 li a7, SYS_kill
 40e:	4899                	li	a7,6
 ecall
 410:	00000073          	ecall
 ret
 414:	8082                	ret

0000000000000416 <exec>:
.global exec
exec:
 li a7, SYS_exec
 416:	489d                	li	a7,7
 ecall
 418:	00000073          	ecall
 ret
 41c:	8082                	ret

000000000000041e <open>:
.global open
open:
 li a7, SYS_open
 41e:	48bd                	li	a7,15
 ecall
 420:	00000073          	ecall
 ret
 424:	8082                	ret

0000000000000426 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 426:	48a1                	li	a7,8
 ecall
 428:	00000073          	ecall
 ret
 42c:	8082                	ret

000000000000042e <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 42e:	48d1                	li	a7,20
 ecall
 430:	00000073          	ecall
 ret
 434:	8082                	ret

0000000000000436 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 436:	48a5                	li	a7,9
 ecall
 438:	00000073          	ecall
 ret
 43c:	8082                	ret

000000000000043e <dup>:
.global dup
dup:
 li a7, SYS_dup
 43e:	48a9                	li	a7,10
 ecall
 440:	00000073          	ecall
 ret
 444:	8082                	ret

0000000000000446 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 446:	0ac00893          	li	a7,172
 ecall
 44a:	00000073          	ecall
 ret
 44e:	8082                	ret

0000000000000450 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 450:	48b1                	li	a7,12
 ecall
 452:	00000073          	ecall
 ret
 456:	8082                	ret

0000000000000458 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 458:	48b5                	li	a7,13
 ecall
 45a:	00000073          	ecall
 ret
 45e:	8082                	ret

0000000000000460 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 460:	48b9                	li	a7,14
 ecall
 462:	00000073          	ecall
 ret
 466:	8082                	ret

0000000000000468 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 468:	48d9                	li	a7,22
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <dev>:
.global dev
dev:
 li a7, SYS_dev
 470:	48dd                	li	a7,23
 ecall
 472:	00000073          	ecall
 ret
 476:	8082                	ret

0000000000000478 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 478:	48e1                	li	a7,24
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 480:	48c5                	li	a7,17
 ecall
 482:	00000073          	ecall
 ret
 486:	8082                	ret

0000000000000488 <remove>:
.global remove
remove:
 li a7, SYS_remove
 488:	48c5                	li	a7,17
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <trace>:
.global trace
trace:
 li a7, SYS_trace
 490:	48c9                	li	a7,18
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 498:	48cd                	li	a7,19
 ecall
 49a:	00000073          	ecall
 ret
 49e:	8082                	ret

00000000000004a0 <rename>:
.global rename
rename:
 li a7, SYS_rename
 4a0:	48e9                	li	a7,26
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 4a8:	48ed                	li	a7,27
 ecall
 4aa:	00000073          	ecall
 ret
 4ae:	8082                	ret

00000000000004b0 <times>:
.global times
times:
 li a7, SYS_times
 4b0:	09900893          	li	a7,153
 ecall
 4b4:	00000073          	ecall
 ret
 4b8:	8082                	ret

00000000000004ba <uname>:
.global uname
uname:
 li a7, SYS_uname
 4ba:	0a000893          	li	a7,160
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 4c4:	1101                	addi	sp,sp,-32
 4c6:	ec06                	sd	ra,24(sp)
 4c8:	e822                	sd	s0,16(sp)
 4ca:	1000                	addi	s0,sp,32
 4cc:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 4d0:	4605                	li	a2,1
 4d2:	fef40593          	addi	a1,s0,-17
 4d6:	00000097          	auipc	ra,0x0
 4da:	f26080e7          	jalr	-218(ra) # 3fc <write>
}
 4de:	60e2                	ld	ra,24(sp)
 4e0:	6442                	ld	s0,16(sp)
 4e2:	6105                	addi	sp,sp,32
 4e4:	8082                	ret

00000000000004e6 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 4e6:	7139                	addi	sp,sp,-64
 4e8:	fc06                	sd	ra,56(sp)
 4ea:	f822                	sd	s0,48(sp)
 4ec:	f426                	sd	s1,40(sp)
 4ee:	ec4e                	sd	s3,24(sp)
 4f0:	0080                	addi	s0,sp,64
 4f2:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 4f4:	c299                	beqz	a3,4fa <printint+0x14>
 4f6:	0805c963          	bltz	a1,588 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 4fa:	2581                	sext.w	a1,a1
  neg = 0;
 4fc:	4881                	li	a7,0
  }

  i = 0;
 4fe:	fc040993          	addi	s3,s0,-64
  neg = 0;
 502:	86ce                	mv	a3,s3
  i = 0;
 504:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 506:	2601                	sext.w	a2,a2
 508:	00000517          	auipc	a0,0x0
 50c:	56850513          	addi	a0,a0,1384 # a70 <digits>
 510:	883a                	mv	a6,a4
 512:	2705                	addiw	a4,a4,1
 514:	02c5f7bb          	remuw	a5,a1,a2
 518:	1782                	slli	a5,a5,0x20
 51a:	9381                	srli	a5,a5,0x20
 51c:	97aa                	add	a5,a5,a0
 51e:	0007c783          	lbu	a5,0(a5)
 522:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 526:	0005879b          	sext.w	a5,a1
 52a:	02c5d5bb          	divuw	a1,a1,a2
 52e:	0685                	addi	a3,a3,1
 530:	fec7f0e3          	bgeu	a5,a2,510 <printint+0x2a>
  if(neg)
 534:	00088c63          	beqz	a7,54c <printint+0x66>
    buf[i++] = '-';
 538:	fd070793          	addi	a5,a4,-48
 53c:	00878733          	add	a4,a5,s0
 540:	02d00793          	li	a5,45
 544:	fef70823          	sb	a5,-16(a4)
 548:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 54c:	02e05863          	blez	a4,57c <printint+0x96>
 550:	f04a                	sd	s2,32(sp)
 552:	fc040913          	addi	s2,s0,-64
 556:	993a                	add	s2,s2,a4
 558:	19fd                	addi	s3,s3,-1
 55a:	99ba                	add	s3,s3,a4
 55c:	377d                	addiw	a4,a4,-1
 55e:	1702                	slli	a4,a4,0x20
 560:	9301                	srli	a4,a4,0x20
 562:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 566:	fff94583          	lbu	a1,-1(s2)
 56a:	8526                	mv	a0,s1
 56c:	00000097          	auipc	ra,0x0
 570:	f58080e7          	jalr	-168(ra) # 4c4 <putc>
  while(--i >= 0)
 574:	197d                	addi	s2,s2,-1
 576:	ff3918e3          	bne	s2,s3,566 <printint+0x80>
 57a:	7902                	ld	s2,32(sp)
}
 57c:	70e2                	ld	ra,56(sp)
 57e:	7442                	ld	s0,48(sp)
 580:	74a2                	ld	s1,40(sp)
 582:	69e2                	ld	s3,24(sp)
 584:	6121                	addi	sp,sp,64
 586:	8082                	ret
    x = -xx;
 588:	40b005bb          	negw	a1,a1
    neg = 1;
 58c:	4885                	li	a7,1
    x = -xx;
 58e:	bf85                	j	4fe <printint+0x18>

0000000000000590 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 590:	715d                	addi	sp,sp,-80
 592:	e486                	sd	ra,72(sp)
 594:	e0a2                	sd	s0,64(sp)
 596:	f84a                	sd	s2,48(sp)
 598:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 59a:	0005c903          	lbu	s2,0(a1)
 59e:	1a090a63          	beqz	s2,752 <vprintf+0x1c2>
 5a2:	fc26                	sd	s1,56(sp)
 5a4:	f44e                	sd	s3,40(sp)
 5a6:	f052                	sd	s4,32(sp)
 5a8:	ec56                	sd	s5,24(sp)
 5aa:	e85a                	sd	s6,16(sp)
 5ac:	e45e                	sd	s7,8(sp)
 5ae:	8aaa                	mv	s5,a0
 5b0:	8bb2                	mv	s7,a2
 5b2:	00158493          	addi	s1,a1,1
  state = 0;
 5b6:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 5b8:	02500a13          	li	s4,37
 5bc:	4b55                	li	s6,21
 5be:	a839                	j	5dc <vprintf+0x4c>
        putc(fd, c);
 5c0:	85ca                	mv	a1,s2
 5c2:	8556                	mv	a0,s5
 5c4:	00000097          	auipc	ra,0x0
 5c8:	f00080e7          	jalr	-256(ra) # 4c4 <putc>
 5cc:	a019                	j	5d2 <vprintf+0x42>
    } else if(state == '%'){
 5ce:	01498d63          	beq	s3,s4,5e8 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 5d2:	0485                	addi	s1,s1,1
 5d4:	fff4c903          	lbu	s2,-1(s1)
 5d8:	16090763          	beqz	s2,746 <vprintf+0x1b6>
    if(state == 0){
 5dc:	fe0999e3          	bnez	s3,5ce <vprintf+0x3e>
      if(c == '%'){
 5e0:	ff4910e3          	bne	s2,s4,5c0 <vprintf+0x30>
        state = '%';
 5e4:	89d2                	mv	s3,s4
 5e6:	b7f5                	j	5d2 <vprintf+0x42>
      if(c == 'd'){
 5e8:	13490463          	beq	s2,s4,710 <vprintf+0x180>
 5ec:	f9d9079b          	addiw	a5,s2,-99
 5f0:	0ff7f793          	zext.b	a5,a5
 5f4:	12fb6763          	bltu	s6,a5,722 <vprintf+0x192>
 5f8:	f9d9079b          	addiw	a5,s2,-99
 5fc:	0ff7f713          	zext.b	a4,a5
 600:	12eb6163          	bltu	s6,a4,722 <vprintf+0x192>
 604:	00271793          	slli	a5,a4,0x2
 608:	00000717          	auipc	a4,0x0
 60c:	41070713          	addi	a4,a4,1040 # a18 <malloc+0x1d6>
 610:	97ba                	add	a5,a5,a4
 612:	439c                	lw	a5,0(a5)
 614:	97ba                	add	a5,a5,a4
 616:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 618:	008b8913          	addi	s2,s7,8
 61c:	4685                	li	a3,1
 61e:	4629                	li	a2,10
 620:	000ba583          	lw	a1,0(s7)
 624:	8556                	mv	a0,s5
 626:	00000097          	auipc	ra,0x0
 62a:	ec0080e7          	jalr	-320(ra) # 4e6 <printint>
 62e:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 630:	4981                	li	s3,0
 632:	b745                	j	5d2 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 634:	008b8913          	addi	s2,s7,8
 638:	4681                	li	a3,0
 63a:	4629                	li	a2,10
 63c:	000ba583          	lw	a1,0(s7)
 640:	8556                	mv	a0,s5
 642:	00000097          	auipc	ra,0x0
 646:	ea4080e7          	jalr	-348(ra) # 4e6 <printint>
 64a:	8bca                	mv	s7,s2
      state = 0;
 64c:	4981                	li	s3,0
 64e:	b751                	j	5d2 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 650:	008b8913          	addi	s2,s7,8
 654:	4681                	li	a3,0
 656:	4641                	li	a2,16
 658:	000ba583          	lw	a1,0(s7)
 65c:	8556                	mv	a0,s5
 65e:	00000097          	auipc	ra,0x0
 662:	e88080e7          	jalr	-376(ra) # 4e6 <printint>
 666:	8bca                	mv	s7,s2
      state = 0;
 668:	4981                	li	s3,0
 66a:	b7a5                	j	5d2 <vprintf+0x42>
 66c:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 66e:	008b8c13          	addi	s8,s7,8
 672:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 676:	03000593          	li	a1,48
 67a:	8556                	mv	a0,s5
 67c:	00000097          	auipc	ra,0x0
 680:	e48080e7          	jalr	-440(ra) # 4c4 <putc>
  putc(fd, 'x');
 684:	07800593          	li	a1,120
 688:	8556                	mv	a0,s5
 68a:	00000097          	auipc	ra,0x0
 68e:	e3a080e7          	jalr	-454(ra) # 4c4 <putc>
 692:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 694:	00000b97          	auipc	s7,0x0
 698:	3dcb8b93          	addi	s7,s7,988 # a70 <digits>
 69c:	03c9d793          	srli	a5,s3,0x3c
 6a0:	97de                	add	a5,a5,s7
 6a2:	0007c583          	lbu	a1,0(a5)
 6a6:	8556                	mv	a0,s5
 6a8:	00000097          	auipc	ra,0x0
 6ac:	e1c080e7          	jalr	-484(ra) # 4c4 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 6b0:	0992                	slli	s3,s3,0x4
 6b2:	397d                	addiw	s2,s2,-1
 6b4:	fe0914e3          	bnez	s2,69c <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 6b8:	8be2                	mv	s7,s8
      state = 0;
 6ba:	4981                	li	s3,0
 6bc:	6c02                	ld	s8,0(sp)
 6be:	bf11                	j	5d2 <vprintf+0x42>
        s = va_arg(ap, char*);
 6c0:	008b8993          	addi	s3,s7,8
 6c4:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 6c8:	02090163          	beqz	s2,6ea <vprintf+0x15a>
        while(*s != 0){
 6cc:	00094583          	lbu	a1,0(s2)
 6d0:	c9a5                	beqz	a1,740 <vprintf+0x1b0>
          putc(fd, *s);
 6d2:	8556                	mv	a0,s5
 6d4:	00000097          	auipc	ra,0x0
 6d8:	df0080e7          	jalr	-528(ra) # 4c4 <putc>
          s++;
 6dc:	0905                	addi	s2,s2,1
        while(*s != 0){
 6de:	00094583          	lbu	a1,0(s2)
 6e2:	f9e5                	bnez	a1,6d2 <vprintf+0x142>
        s = va_arg(ap, char*);
 6e4:	8bce                	mv	s7,s3
      state = 0;
 6e6:	4981                	li	s3,0
 6e8:	b5ed                	j	5d2 <vprintf+0x42>
          s = "(null)";
 6ea:	00000917          	auipc	s2,0x0
 6ee:	32690913          	addi	s2,s2,806 # a10 <malloc+0x1ce>
        while(*s != 0){
 6f2:	02800593          	li	a1,40
 6f6:	bff1                	j	6d2 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 6f8:	008b8913          	addi	s2,s7,8
 6fc:	000bc583          	lbu	a1,0(s7)
 700:	8556                	mv	a0,s5
 702:	00000097          	auipc	ra,0x0
 706:	dc2080e7          	jalr	-574(ra) # 4c4 <putc>
 70a:	8bca                	mv	s7,s2
      state = 0;
 70c:	4981                	li	s3,0
 70e:	b5d1                	j	5d2 <vprintf+0x42>
        putc(fd, c);
 710:	02500593          	li	a1,37
 714:	8556                	mv	a0,s5
 716:	00000097          	auipc	ra,0x0
 71a:	dae080e7          	jalr	-594(ra) # 4c4 <putc>
      state = 0;
 71e:	4981                	li	s3,0
 720:	bd4d                	j	5d2 <vprintf+0x42>
        putc(fd, '%');
 722:	02500593          	li	a1,37
 726:	8556                	mv	a0,s5
 728:	00000097          	auipc	ra,0x0
 72c:	d9c080e7          	jalr	-612(ra) # 4c4 <putc>
        putc(fd, c);
 730:	85ca                	mv	a1,s2
 732:	8556                	mv	a0,s5
 734:	00000097          	auipc	ra,0x0
 738:	d90080e7          	jalr	-624(ra) # 4c4 <putc>
      state = 0;
 73c:	4981                	li	s3,0
 73e:	bd51                	j	5d2 <vprintf+0x42>
        s = va_arg(ap, char*);
 740:	8bce                	mv	s7,s3
      state = 0;
 742:	4981                	li	s3,0
 744:	b579                	j	5d2 <vprintf+0x42>
 746:	74e2                	ld	s1,56(sp)
 748:	79a2                	ld	s3,40(sp)
 74a:	7a02                	ld	s4,32(sp)
 74c:	6ae2                	ld	s5,24(sp)
 74e:	6b42                	ld	s6,16(sp)
 750:	6ba2                	ld	s7,8(sp)
    }
  }
}
 752:	60a6                	ld	ra,72(sp)
 754:	6406                	ld	s0,64(sp)
 756:	7942                	ld	s2,48(sp)
 758:	6161                	addi	sp,sp,80
 75a:	8082                	ret

000000000000075c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 75c:	715d                	addi	sp,sp,-80
 75e:	ec06                	sd	ra,24(sp)
 760:	e822                	sd	s0,16(sp)
 762:	1000                	addi	s0,sp,32
 764:	e010                	sd	a2,0(s0)
 766:	e414                	sd	a3,8(s0)
 768:	e818                	sd	a4,16(s0)
 76a:	ec1c                	sd	a5,24(s0)
 76c:	03043023          	sd	a6,32(s0)
 770:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 774:	8622                	mv	a2,s0
 776:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 77a:	00000097          	auipc	ra,0x0
 77e:	e16080e7          	jalr	-490(ra) # 590 <vprintf>
}
 782:	60e2                	ld	ra,24(sp)
 784:	6442                	ld	s0,16(sp)
 786:	6161                	addi	sp,sp,80
 788:	8082                	ret

000000000000078a <printf>:

void
printf(const char *fmt, ...)
{
 78a:	711d                	addi	sp,sp,-96
 78c:	ec06                	sd	ra,24(sp)
 78e:	e822                	sd	s0,16(sp)
 790:	1000                	addi	s0,sp,32
 792:	e40c                	sd	a1,8(s0)
 794:	e810                	sd	a2,16(s0)
 796:	ec14                	sd	a3,24(s0)
 798:	f018                	sd	a4,32(s0)
 79a:	f41c                	sd	a5,40(s0)
 79c:	03043823          	sd	a6,48(s0)
 7a0:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 7a4:	00840613          	addi	a2,s0,8
 7a8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 7ac:	85aa                	mv	a1,a0
 7ae:	4505                	li	a0,1
 7b0:	00000097          	auipc	ra,0x0
 7b4:	de0080e7          	jalr	-544(ra) # 590 <vprintf>
}
 7b8:	60e2                	ld	ra,24(sp)
 7ba:	6442                	ld	s0,16(sp)
 7bc:	6125                	addi	sp,sp,96
 7be:	8082                	ret

00000000000007c0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 7c0:	1141                	addi	sp,sp,-16
 7c2:	e422                	sd	s0,8(sp)
 7c4:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 7c6:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7ca:	00000797          	auipc	a5,0x0
 7ce:	6fe7b783          	ld	a5,1790(a5) # ec8 <freep>
 7d2:	a02d                	j	7fc <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 7d4:	4618                	lw	a4,8(a2)
 7d6:	9f2d                	addw	a4,a4,a1
 7d8:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 7dc:	6398                	ld	a4,0(a5)
 7de:	6310                	ld	a2,0(a4)
 7e0:	a83d                	j	81e <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 7e2:	ff852703          	lw	a4,-8(a0)
 7e6:	9f31                	addw	a4,a4,a2
 7e8:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 7ea:	ff053683          	ld	a3,-16(a0)
 7ee:	a091                	j	832 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 7f0:	6398                	ld	a4,0(a5)
 7f2:	00e7e463          	bltu	a5,a4,7fa <free+0x3a>
 7f6:	00e6ea63          	bltu	a3,a4,80a <free+0x4a>
{
 7fa:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7fc:	fed7fae3          	bgeu	a5,a3,7f0 <free+0x30>
 800:	6398                	ld	a4,0(a5)
 802:	00e6e463          	bltu	a3,a4,80a <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 806:	fee7eae3          	bltu	a5,a4,7fa <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 80a:	ff852583          	lw	a1,-8(a0)
 80e:	6390                	ld	a2,0(a5)
 810:	02059813          	slli	a6,a1,0x20
 814:	01c85713          	srli	a4,a6,0x1c
 818:	9736                	add	a4,a4,a3
 81a:	fae60de3          	beq	a2,a4,7d4 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 81e:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 822:	4790                	lw	a2,8(a5)
 824:	02061593          	slli	a1,a2,0x20
 828:	01c5d713          	srli	a4,a1,0x1c
 82c:	973e                	add	a4,a4,a5
 82e:	fae68ae3          	beq	a3,a4,7e2 <free+0x22>
    p->s.ptr = bp->s.ptr;
 832:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 834:	00000717          	auipc	a4,0x0
 838:	68f73a23          	sd	a5,1684(a4) # ec8 <freep>
}
 83c:	6422                	ld	s0,8(sp)
 83e:	0141                	addi	sp,sp,16
 840:	8082                	ret

0000000000000842 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 842:	7139                	addi	sp,sp,-64
 844:	fc06                	sd	ra,56(sp)
 846:	f822                	sd	s0,48(sp)
 848:	f426                	sd	s1,40(sp)
 84a:	ec4e                	sd	s3,24(sp)
 84c:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 84e:	02051493          	slli	s1,a0,0x20
 852:	9081                	srli	s1,s1,0x20
 854:	04bd                	addi	s1,s1,15
 856:	8091                	srli	s1,s1,0x4
 858:	0014899b          	addiw	s3,s1,1
 85c:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 85e:	00000517          	auipc	a0,0x0
 862:	66a53503          	ld	a0,1642(a0) # ec8 <freep>
 866:	c915                	beqz	a0,89a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 868:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 86a:	4798                	lw	a4,8(a5)
 86c:	08977f63          	bgeu	a4,s1,90a <malloc+0xc8>
 870:	f04a                	sd	s2,32(sp)
 872:	e852                	sd	s4,16(sp)
 874:	e456                	sd	s5,8(sp)
 876:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 878:	8a4e                	mv	s4,s3
 87a:	0009871b          	sext.w	a4,s3
 87e:	6685                	lui	a3,0x1
 880:	00d77363          	bgeu	a4,a3,886 <malloc+0x44>
 884:	6a05                	lui	s4,0x1
 886:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 88a:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 88e:	00000917          	auipc	s2,0x0
 892:	63a90913          	addi	s2,s2,1594 # ec8 <freep>
  if(p == (char*)-1)
 896:	5afd                	li	s5,-1
 898:	a099                	j	8de <malloc+0x9c>
 89a:	f04a                	sd	s2,32(sp)
 89c:	e852                	sd	s4,16(sp)
 89e:	e456                	sd	s5,8(sp)
 8a0:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 8a2:	00000717          	auipc	a4,0x0
 8a6:	62670713          	addi	a4,a4,1574 # ec8 <freep>
 8aa:	00000797          	auipc	a5,0x0
 8ae:	62678793          	addi	a5,a5,1574 # ed0 <base>
 8b2:	e31c                	sd	a5,0(a4)
 8b4:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 8b6:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 8ba:	bf7d                	j	878 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 8bc:	6398                	ld	a4,0(a5)
 8be:	e118                	sd	a4,0(a0)
 8c0:	a08d                	j	922 <malloc+0xe0>
  hp->s.size = nu;
 8c2:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 8c6:	0541                	addi	a0,a0,16
 8c8:	00000097          	auipc	ra,0x0
 8cc:	ef8080e7          	jalr	-264(ra) # 7c0 <free>
  return freep;
 8d0:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 8d4:	c13d                	beqz	a0,93a <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8d6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8d8:	4798                	lw	a4,8(a5)
 8da:	02977463          	bgeu	a4,s1,902 <malloc+0xc0>
    if(p == freep)
 8de:	00093703          	ld	a4,0(s2)
 8e2:	853e                	mv	a0,a5
 8e4:	fef719e3          	bne	a4,a5,8d6 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 8e8:	8552                	mv	a0,s4
 8ea:	00000097          	auipc	ra,0x0
 8ee:	b66080e7          	jalr	-1178(ra) # 450 <sbrk>
  if(p == (char*)-1)
 8f2:	fd5518e3          	bne	a0,s5,8c2 <malloc+0x80>
        return 0;
 8f6:	4501                	li	a0,0
 8f8:	7902                	ld	s2,32(sp)
 8fa:	6a42                	ld	s4,16(sp)
 8fc:	6aa2                	ld	s5,8(sp)
 8fe:	6b02                	ld	s6,0(sp)
 900:	a03d                	j	92e <malloc+0xec>
 902:	7902                	ld	s2,32(sp)
 904:	6a42                	ld	s4,16(sp)
 906:	6aa2                	ld	s5,8(sp)
 908:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 90a:	fae489e3          	beq	s1,a4,8bc <malloc+0x7a>
        p->s.size -= nunits;
 90e:	4137073b          	subw	a4,a4,s3
 912:	c798                	sw	a4,8(a5)
        p += p->s.size;
 914:	02071693          	slli	a3,a4,0x20
 918:	01c6d713          	srli	a4,a3,0x1c
 91c:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 91e:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 922:	00000717          	auipc	a4,0x0
 926:	5aa73323          	sd	a0,1446(a4) # ec8 <freep>
      return (void*)(p + 1);
 92a:	01078513          	addi	a0,a5,16
  }
}
 92e:	70e2                	ld	ra,56(sp)
 930:	7442                	ld	s0,48(sp)
 932:	74a2                	ld	s1,40(sp)
 934:	69e2                	ld	s3,24(sp)
 936:	6121                	addi	sp,sp,64
 938:	8082                	ret
 93a:	7902                	ld	s2,32(sp)
 93c:	6a42                	ld	s4,16(sp)
 93e:	6aa2                	ld	s5,8(sp)
 940:	6b02                	ld	s6,0(sp)
 942:	b7f5                	j	92e <malloc+0xec>
