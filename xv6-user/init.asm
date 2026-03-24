
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
char *argv[] = { "sh", 0 };
char *tests[] = {"getcwd", "getpid", "times", "uname", 0};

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
  12:	47a080e7          	jalr	1146(ra) # 488 <dev>
  dup(0);  // stdout
  16:	4501                	li	a0,0
  18:	00000097          	auipc	ra,0x0
  1c:	43e080e7          	jalr	1086(ra) # 456 <dup>
  dup(0);  // stderr
  20:	4501                	li	a0,0
  22:	00000097          	auipc	ra,0x0
  26:	434080e7          	jalr	1076(ra) # 456 <dup>

  for(int i = 0; tests[i]; i++){
  2a:	00001797          	auipc	a5,0x1
  2e:	e8e7b783          	ld	a5,-370(a5) # eb8 <tests>
  32:	c7e5                	beqz	a5,11a <main+0x11a>
  34:	f426                	sd	s1,40(sp)
  36:	f04a                	sd	s2,32(sp)
  38:	ec4e                	sd	s3,24(sp)
  3a:	e852                	sd	s4,16(sp)
  3c:	e456                	sd	s5,8(sp)
  3e:	00001917          	auipc	s2,0x1
  42:	e8290913          	addi	s2,s2,-382 # ec0 <tests+0x8>
  46:	4981                	li	s3,0
    printf("init: starting sh\n");
  48:	00001a97          	auipc	s5,0x1
  4c:	918a8a93          	addi	s5,s5,-1768 # 960 <malloc+0x106>
    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
      if(wpid == pid){
        printf("init: shell exited, shutting down...\n");
  50:	00001a17          	auipc	s4,0x1
  54:	958a0a13          	addi	s4,s4,-1704 # 9a8 <malloc+0x14e>
  58:	a88d                	j	ca <main+0xca>
      printf("init: fork failed\n");
  5a:	00001517          	auipc	a0,0x1
  5e:	91e50513          	addi	a0,a0,-1762 # 978 <malloc+0x11e>
  62:	00000097          	auipc	ra,0x0
  66:	740080e7          	jalr	1856(ra) # 7a2 <printf>
      exit(1);
  6a:	4505                	li	a0,1
  6c:	00000097          	auipc	ra,0x0
  70:	388080e7          	jalr	904(ra) # 3f4 <exit>
      exec(tests[i], argv);
  74:	098e                	slli	s3,s3,0x3
  76:	00001497          	auipc	s1,0x1
  7a:	e4248493          	addi	s1,s1,-446 # eb8 <tests>
  7e:	94ce                	add	s1,s1,s3
  80:	00001597          	auipc	a1,0x1
  84:	e6058593          	addi	a1,a1,-416 # ee0 <argv>
  88:	6088                	ld	a0,0(s1)
  8a:	00000097          	auipc	ra,0x0
  8e:	3a4080e7          	jalr	932(ra) # 42e <exec>
      printf("init: exec %s failed\n", tests[i]);
  92:	608c                	ld	a1,0(s1)
  94:	00001517          	auipc	a0,0x1
  98:	8fc50513          	addi	a0,a0,-1796 # 990 <malloc+0x136>
  9c:	00000097          	auipc	ra,0x0
  a0:	706080e7          	jalr	1798(ra) # 7a2 <printf>
      exit(1);
  a4:	4505                	li	a0,1
  a6:	00000097          	auipc	ra,0x0
  aa:	34e080e7          	jalr	846(ra) # 3f4 <exit>
        printf("init: shell exited, shutting down...\n");
  ae:	8552                	mv	a0,s4
  b0:	00000097          	auipc	ra,0x0
  b4:	6f2080e7          	jalr	1778(ra) # 7a2 <printf>
        shutdown();
  b8:	00000097          	auipc	ra,0x0
  bc:	408080e7          	jalr	1032(ra) # 4c0 <shutdown>
  for(int i = 0; tests[i]; i++){
  c0:	2985                	addiw	s3,s3,1
  c2:	0921                	addi	s2,s2,8
  c4:	ff893783          	ld	a5,-8(s2)
  c8:	c7a1                	beqz	a5,110 <main+0x110>
    printf("init: starting sh\n");
  ca:	8556                	mv	a0,s5
  cc:	00000097          	auipc	ra,0x0
  d0:	6d6080e7          	jalr	1750(ra) # 7a2 <printf>
    pid = fork();
  d4:	00000097          	auipc	ra,0x0
  d8:	318080e7          	jalr	792(ra) # 3ec <fork>
  dc:	84aa                	mv	s1,a0
    if(pid < 0){
  de:	f6054ee3          	bltz	a0,5a <main+0x5a>
    if(pid == 0){
  e2:	d949                	beqz	a0,74 <main+0x74>
      wpid = wait((int *) 0);
  e4:	4501                	li	a0,0
  e6:	00000097          	auipc	ra,0x0
  ea:	316080e7          	jalr	790(ra) # 3fc <wait>
      if(wpid == pid){
  ee:	fca480e3          	beq	s1,a0,ae <main+0xae>
        // the shell exited; restart it.
        break;
      } else if(wpid < 0){
  f2:	fe0559e3          	bgez	a0,e4 <main+0xe4>
        printf("init: wait returned an error\n");
  f6:	00001517          	auipc	a0,0x1
  fa:	8da50513          	addi	a0,a0,-1830 # 9d0 <malloc+0x176>
  fe:	00000097          	auipc	ra,0x0
 102:	6a4080e7          	jalr	1700(ra) # 7a2 <printf>
        exit(1);
 106:	4505                	li	a0,1
 108:	00000097          	auipc	ra,0x0
 10c:	2ec080e7          	jalr	748(ra) # 3f4 <exit>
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
  printf("init: all tests done, shutting down...\n");
 11a:	00001517          	auipc	a0,0x1
 11e:	8d650513          	addi	a0,a0,-1834 # 9f0 <malloc+0x196>
 122:	00000097          	auipc	ra,0x0
 126:	680080e7          	jalr	1664(ra) # 7a2 <printf>
  shutdown();
 12a:	00000097          	auipc	ra,0x0
 12e:	396080e7          	jalr	918(ra) # 4c0 <shutdown>
  return 0;
}
 132:	4501                	li	a0,0
 134:	70e2                	ld	ra,56(sp)
 136:	7442                	ld	s0,48(sp)
 138:	6121                	addi	sp,sp,64
 13a:	8082                	ret

000000000000013c <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 13c:	1141                	addi	sp,sp,-16
 13e:	e422                	sd	s0,8(sp)
 140:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 142:	87aa                	mv	a5,a0
 144:	0585                	addi	a1,a1,1
 146:	0785                	addi	a5,a5,1
 148:	fff5c703          	lbu	a4,-1(a1)
 14c:	fee78fa3          	sb	a4,-1(a5)
 150:	fb75                	bnez	a4,144 <strcpy+0x8>
    ;
  return os;
}
 152:	6422                	ld	s0,8(sp)
 154:	0141                	addi	sp,sp,16
 156:	8082                	ret

0000000000000158 <strcat>:

char*
strcat(char *s, const char *t)
{
 158:	1141                	addi	sp,sp,-16
 15a:	e422                	sd	s0,8(sp)
 15c:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 15e:	00054783          	lbu	a5,0(a0)
 162:	c385                	beqz	a5,182 <strcat+0x2a>
 164:	87aa                	mv	a5,a0
    s++;
 166:	0785                	addi	a5,a5,1
  while(*s)
 168:	0007c703          	lbu	a4,0(a5)
 16c:	ff6d                	bnez	a4,166 <strcat+0xe>
  while((*s++ = *t++))
 16e:	0585                	addi	a1,a1,1
 170:	0785                	addi	a5,a5,1
 172:	fff5c703          	lbu	a4,-1(a1)
 176:	fee78fa3          	sb	a4,-1(a5)
 17a:	fb75                	bnez	a4,16e <strcat+0x16>
    ;
  return os;
}
 17c:	6422                	ld	s0,8(sp)
 17e:	0141                	addi	sp,sp,16
 180:	8082                	ret
  while(*s)
 182:	87aa                	mv	a5,a0
 184:	b7ed                	j	16e <strcat+0x16>

0000000000000186 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 186:	1141                	addi	sp,sp,-16
 188:	e422                	sd	s0,8(sp)
 18a:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 18c:	00054783          	lbu	a5,0(a0)
 190:	cb91                	beqz	a5,1a4 <strcmp+0x1e>
 192:	0005c703          	lbu	a4,0(a1)
 196:	00f71763          	bne	a4,a5,1a4 <strcmp+0x1e>
    p++, q++;
 19a:	0505                	addi	a0,a0,1
 19c:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 19e:	00054783          	lbu	a5,0(a0)
 1a2:	fbe5                	bnez	a5,192 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 1a4:	0005c503          	lbu	a0,0(a1)
}
 1a8:	40a7853b          	subw	a0,a5,a0
 1ac:	6422                	ld	s0,8(sp)
 1ae:	0141                	addi	sp,sp,16
 1b0:	8082                	ret

00000000000001b2 <strlen>:

uint
strlen(const char *s)
{
 1b2:	1141                	addi	sp,sp,-16
 1b4:	e422                	sd	s0,8(sp)
 1b6:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1b8:	00054783          	lbu	a5,0(a0)
 1bc:	cf91                	beqz	a5,1d8 <strlen+0x26>
 1be:	0505                	addi	a0,a0,1
 1c0:	87aa                	mv	a5,a0
 1c2:	86be                	mv	a3,a5
 1c4:	0785                	addi	a5,a5,1
 1c6:	fff7c703          	lbu	a4,-1(a5)
 1ca:	ff65                	bnez	a4,1c2 <strlen+0x10>
 1cc:	40a6853b          	subw	a0,a3,a0
 1d0:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 1d2:	6422                	ld	s0,8(sp)
 1d4:	0141                	addi	sp,sp,16
 1d6:	8082                	ret
  for(n = 0; s[n]; n++)
 1d8:	4501                	li	a0,0
 1da:	bfe5                	j	1d2 <strlen+0x20>

00000000000001dc <memset>:

void*
memset(void *dst, int c, uint n)
{
 1dc:	1141                	addi	sp,sp,-16
 1de:	e422                	sd	s0,8(sp)
 1e0:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 1e2:	ca19                	beqz	a2,1f8 <memset+0x1c>
 1e4:	87aa                	mv	a5,a0
 1e6:	1602                	slli	a2,a2,0x20
 1e8:	9201                	srli	a2,a2,0x20
 1ea:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 1ee:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 1f2:	0785                	addi	a5,a5,1
 1f4:	fee79de3          	bne	a5,a4,1ee <memset+0x12>
  }
  return dst;
}
 1f8:	6422                	ld	s0,8(sp)
 1fa:	0141                	addi	sp,sp,16
 1fc:	8082                	ret

00000000000001fe <strchr>:

char*
strchr(const char *s, char c)
{
 1fe:	1141                	addi	sp,sp,-16
 200:	e422                	sd	s0,8(sp)
 202:	0800                	addi	s0,sp,16
  for(; *s; s++)
 204:	00054783          	lbu	a5,0(a0)
 208:	cb99                	beqz	a5,21e <strchr+0x20>
    if(*s == c)
 20a:	00f58763          	beq	a1,a5,218 <strchr+0x1a>
  for(; *s; s++)
 20e:	0505                	addi	a0,a0,1
 210:	00054783          	lbu	a5,0(a0)
 214:	fbfd                	bnez	a5,20a <strchr+0xc>
      return (char*)s;
  return 0;
 216:	4501                	li	a0,0
}
 218:	6422                	ld	s0,8(sp)
 21a:	0141                	addi	sp,sp,16
 21c:	8082                	ret
  return 0;
 21e:	4501                	li	a0,0
 220:	bfe5                	j	218 <strchr+0x1a>

0000000000000222 <gets>:

char*
gets(char *buf, int max)
{
 222:	711d                	addi	sp,sp,-96
 224:	ec86                	sd	ra,88(sp)
 226:	e8a2                	sd	s0,80(sp)
 228:	e4a6                	sd	s1,72(sp)
 22a:	e0ca                	sd	s2,64(sp)
 22c:	fc4e                	sd	s3,56(sp)
 22e:	f852                	sd	s4,48(sp)
 230:	f456                	sd	s5,40(sp)
 232:	f05a                	sd	s6,32(sp)
 234:	ec5e                	sd	s7,24(sp)
 236:	e862                	sd	s8,16(sp)
 238:	1080                	addi	s0,sp,96
 23a:	8baa                	mv	s7,a0
 23c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 23e:	892a                	mv	s2,a0
 240:	4481                	li	s1,0
    cc = read(0, &c, 1);
 242:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 246:	4b29                	li	s6,10
 248:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 24a:	89a6                	mv	s3,s1
 24c:	2485                	addiw	s1,s1,1
 24e:	0344d763          	bge	s1,s4,27c <gets+0x5a>
    cc = read(0, &c, 1);
 252:	4605                	li	a2,1
 254:	85d6                	mv	a1,s5
 256:	4501                	li	a0,0
 258:	00000097          	auipc	ra,0x0
 25c:	1b4080e7          	jalr	436(ra) # 40c <read>
    if(cc < 1)
 260:	00a05e63          	blez	a0,27c <gets+0x5a>
    buf[i++] = c;
 264:	faf44783          	lbu	a5,-81(s0)
 268:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 26c:	01678763          	beq	a5,s6,27a <gets+0x58>
 270:	0905                	addi	s2,s2,1
 272:	fd879ce3          	bne	a5,s8,24a <gets+0x28>
    buf[i++] = c;
 276:	89a6                	mv	s3,s1
 278:	a011                	j	27c <gets+0x5a>
 27a:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 27c:	99de                	add	s3,s3,s7
 27e:	00098023          	sb	zero,0(s3)
  return buf;
}
 282:	855e                	mv	a0,s7
 284:	60e6                	ld	ra,88(sp)
 286:	6446                	ld	s0,80(sp)
 288:	64a6                	ld	s1,72(sp)
 28a:	6906                	ld	s2,64(sp)
 28c:	79e2                	ld	s3,56(sp)
 28e:	7a42                	ld	s4,48(sp)
 290:	7aa2                	ld	s5,40(sp)
 292:	7b02                	ld	s6,32(sp)
 294:	6be2                	ld	s7,24(sp)
 296:	6c42                	ld	s8,16(sp)
 298:	6125                	addi	sp,sp,96
 29a:	8082                	ret

000000000000029c <stat>:

int
stat(const char *n, struct stat *st)
{
 29c:	1101                	addi	sp,sp,-32
 29e:	ec06                	sd	ra,24(sp)
 2a0:	e822                	sd	s0,16(sp)
 2a2:	e04a                	sd	s2,0(sp)
 2a4:	1000                	addi	s0,sp,32
 2a6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 2a8:	4581                	li	a1,0
 2aa:	00000097          	auipc	ra,0x0
 2ae:	18c080e7          	jalr	396(ra) # 436 <open>
  if(fd < 0)
 2b2:	02054663          	bltz	a0,2de <stat+0x42>
 2b6:	e426                	sd	s1,8(sp)
 2b8:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2ba:	85ca                	mv	a1,s2
 2bc:	00000097          	auipc	ra,0x0
 2c0:	182080e7          	jalr	386(ra) # 43e <fstat>
 2c4:	892a                	mv	s2,a0
  close(fd);
 2c6:	8526                	mv	a0,s1
 2c8:	00000097          	auipc	ra,0x0
 2cc:	156080e7          	jalr	342(ra) # 41e <close>
  return r;
 2d0:	64a2                	ld	s1,8(sp)
}
 2d2:	854a                	mv	a0,s2
 2d4:	60e2                	ld	ra,24(sp)
 2d6:	6442                	ld	s0,16(sp)
 2d8:	6902                	ld	s2,0(sp)
 2da:	6105                	addi	sp,sp,32
 2dc:	8082                	ret
    return -1;
 2de:	597d                	li	s2,-1
 2e0:	bfcd                	j	2d2 <stat+0x36>

00000000000002e2 <atoi>:

int
atoi(const char *s)
{
 2e2:	1141                	addi	sp,sp,-16
 2e4:	e422                	sd	s0,8(sp)
 2e6:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 2e8:	00054703          	lbu	a4,0(a0)
 2ec:	02d00793          	li	a5,45
  int neg = 1;
 2f0:	4585                	li	a1,1
  if (*s == '-') {
 2f2:	04f70363          	beq	a4,a5,338 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 2f6:	00054703          	lbu	a4,0(a0)
 2fa:	fd07079b          	addiw	a5,a4,-48
 2fe:	0ff7f793          	zext.b	a5,a5
 302:	46a5                	li	a3,9
 304:	02f6ed63          	bltu	a3,a5,33e <atoi+0x5c>
  n = 0;
 308:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 30a:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 30c:	0505                	addi	a0,a0,1
 30e:	0026979b          	slliw	a5,a3,0x2
 312:	9fb5                	addw	a5,a5,a3
 314:	0017979b          	slliw	a5,a5,0x1
 318:	9fb9                	addw	a5,a5,a4
 31a:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 31e:	00054703          	lbu	a4,0(a0)
 322:	fd07079b          	addiw	a5,a4,-48
 326:	0ff7f793          	zext.b	a5,a5
 32a:	fef671e3          	bgeu	a2,a5,30c <atoi+0x2a>
  return n * neg;
}
 32e:	02d5853b          	mulw	a0,a1,a3
 332:	6422                	ld	s0,8(sp)
 334:	0141                	addi	sp,sp,16
 336:	8082                	ret
    s++;
 338:	0505                	addi	a0,a0,1
    neg = -1;
 33a:	55fd                	li	a1,-1
 33c:	bf6d                	j	2f6 <atoi+0x14>
  n = 0;
 33e:	4681                	li	a3,0
 340:	b7fd                	j	32e <atoi+0x4c>

0000000000000342 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 342:	1141                	addi	sp,sp,-16
 344:	e422                	sd	s0,8(sp)
 346:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 348:	02b57463          	bgeu	a0,a1,370 <memmove+0x2e>
    while(n-- > 0)
 34c:	00c05f63          	blez	a2,36a <memmove+0x28>
 350:	1602                	slli	a2,a2,0x20
 352:	9201                	srli	a2,a2,0x20
 354:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 358:	872a                	mv	a4,a0
      *dst++ = *src++;
 35a:	0585                	addi	a1,a1,1
 35c:	0705                	addi	a4,a4,1
 35e:	fff5c683          	lbu	a3,-1(a1)
 362:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 366:	fef71ae3          	bne	a4,a5,35a <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 36a:	6422                	ld	s0,8(sp)
 36c:	0141                	addi	sp,sp,16
 36e:	8082                	ret
    dst += n;
 370:	00c50733          	add	a4,a0,a2
    src += n;
 374:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 376:	fec05ae3          	blez	a2,36a <memmove+0x28>
 37a:	fff6079b          	addiw	a5,a2,-1
 37e:	1782                	slli	a5,a5,0x20
 380:	9381                	srli	a5,a5,0x20
 382:	fff7c793          	not	a5,a5
 386:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 388:	15fd                	addi	a1,a1,-1
 38a:	177d                	addi	a4,a4,-1
 38c:	0005c683          	lbu	a3,0(a1)
 390:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 394:	fee79ae3          	bne	a5,a4,388 <memmove+0x46>
 398:	bfc9                	j	36a <memmove+0x28>

000000000000039a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 39a:	1141                	addi	sp,sp,-16
 39c:	e422                	sd	s0,8(sp)
 39e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 3a0:	ca05                	beqz	a2,3d0 <memcmp+0x36>
 3a2:	fff6069b          	addiw	a3,a2,-1
 3a6:	1682                	slli	a3,a3,0x20
 3a8:	9281                	srli	a3,a3,0x20
 3aa:	0685                	addi	a3,a3,1
 3ac:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 3ae:	00054783          	lbu	a5,0(a0)
 3b2:	0005c703          	lbu	a4,0(a1)
 3b6:	00e79863          	bne	a5,a4,3c6 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 3ba:	0505                	addi	a0,a0,1
    p2++;
 3bc:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3be:	fed518e3          	bne	a0,a3,3ae <memcmp+0x14>
  }
  return 0;
 3c2:	4501                	li	a0,0
 3c4:	a019                	j	3ca <memcmp+0x30>
      return *p1 - *p2;
 3c6:	40e7853b          	subw	a0,a5,a4
}
 3ca:	6422                	ld	s0,8(sp)
 3cc:	0141                	addi	sp,sp,16
 3ce:	8082                	ret
  return 0;
 3d0:	4501                	li	a0,0
 3d2:	bfe5                	j	3ca <memcmp+0x30>

00000000000003d4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3d4:	1141                	addi	sp,sp,-16
 3d6:	e406                	sd	ra,8(sp)
 3d8:	e022                	sd	s0,0(sp)
 3da:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 3dc:	00000097          	auipc	ra,0x0
 3e0:	f66080e7          	jalr	-154(ra) # 342 <memmove>
}
 3e4:	60a2                	ld	ra,8(sp)
 3e6:	6402                	ld	s0,0(sp)
 3e8:	0141                	addi	sp,sp,16
 3ea:	8082                	ret

00000000000003ec <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 3ec:	4885                	li	a7,1
 ecall
 3ee:	00000073          	ecall
 ret
 3f2:	8082                	ret

00000000000003f4 <exit>:
.global exit
exit:
 li a7, SYS_exit
 3f4:	4889                	li	a7,2
 ecall
 3f6:	00000073          	ecall
 ret
 3fa:	8082                	ret

00000000000003fc <wait>:
.global wait
wait:
 li a7, SYS_wait
 3fc:	488d                	li	a7,3
 ecall
 3fe:	00000073          	ecall
 ret
 402:	8082                	ret

0000000000000404 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 404:	4891                	li	a7,4
 ecall
 406:	00000073          	ecall
 ret
 40a:	8082                	ret

000000000000040c <read>:
.global read
read:
 li a7, SYS_read
 40c:	4895                	li	a7,5
 ecall
 40e:	00000073          	ecall
 ret
 412:	8082                	ret

0000000000000414 <write>:
.global write
write:
 li a7, SYS_write
 414:	04000893          	li	a7,64
 ecall
 418:	00000073          	ecall
 ret
 41c:	8082                	ret

000000000000041e <close>:
.global close
close:
 li a7, SYS_close
 41e:	48d5                	li	a7,21
 ecall
 420:	00000073          	ecall
 ret
 424:	8082                	ret

0000000000000426 <kill>:
.global kill
kill:
 li a7, SYS_kill
 426:	4899                	li	a7,6
 ecall
 428:	00000073          	ecall
 ret
 42c:	8082                	ret

000000000000042e <exec>:
.global exec
exec:
 li a7, SYS_exec
 42e:	489d                	li	a7,7
 ecall
 430:	00000073          	ecall
 ret
 434:	8082                	ret

0000000000000436 <open>:
.global open
open:
 li a7, SYS_open
 436:	48bd                	li	a7,15
 ecall
 438:	00000073          	ecall
 ret
 43c:	8082                	ret

000000000000043e <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 43e:	48a1                	li	a7,8
 ecall
 440:	00000073          	ecall
 ret
 444:	8082                	ret

0000000000000446 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 446:	48d1                	li	a7,20
 ecall
 448:	00000073          	ecall
 ret
 44c:	8082                	ret

000000000000044e <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 44e:	48a5                	li	a7,9
 ecall
 450:	00000073          	ecall
 ret
 454:	8082                	ret

0000000000000456 <dup>:
.global dup
dup:
 li a7, SYS_dup
 456:	48a9                	li	a7,10
 ecall
 458:	00000073          	ecall
 ret
 45c:	8082                	ret

000000000000045e <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 45e:	0ac00893          	li	a7,172
 ecall
 462:	00000073          	ecall
 ret
 466:	8082                	ret

0000000000000468 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 468:	48b1                	li	a7,12
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 470:	48b5                	li	a7,13
 ecall
 472:	00000073          	ecall
 ret
 476:	8082                	ret

0000000000000478 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 478:	48b9                	li	a7,14
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 480:	48d9                	li	a7,22
 ecall
 482:	00000073          	ecall
 ret
 486:	8082                	ret

0000000000000488 <dev>:
.global dev
dev:
 li a7, SYS_dev
 488:	48dd                	li	a7,23
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 490:	48e1                	li	a7,24
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 498:	48c5                	li	a7,17
 ecall
 49a:	00000073          	ecall
 ret
 49e:	8082                	ret

00000000000004a0 <remove>:
.global remove
remove:
 li a7, SYS_remove
 4a0:	48c5                	li	a7,17
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <trace>:
.global trace
trace:
 li a7, SYS_trace
 4a8:	48c9                	li	a7,18
 ecall
 4aa:	00000073          	ecall
 ret
 4ae:	8082                	ret

00000000000004b0 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 4b0:	48cd                	li	a7,19
 ecall
 4b2:	00000073          	ecall
 ret
 4b6:	8082                	ret

00000000000004b8 <rename>:
.global rename
rename:
 li a7, SYS_rename
 4b8:	48e9                	li	a7,26
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 4c0:	48ed                	li	a7,27
 ecall
 4c2:	00000073          	ecall
 ret
 4c6:	8082                	ret

00000000000004c8 <times>:
.global times
times:
 li a7, SYS_times
 4c8:	09900893          	li	a7,153
 ecall
 4cc:	00000073          	ecall
 ret
 4d0:	8082                	ret

00000000000004d2 <uname>:
.global uname
uname:
 li a7, SYS_uname
 4d2:	0a000893          	li	a7,160
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 4dc:	1101                	addi	sp,sp,-32
 4de:	ec06                	sd	ra,24(sp)
 4e0:	e822                	sd	s0,16(sp)
 4e2:	1000                	addi	s0,sp,32
 4e4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 4e8:	4605                	li	a2,1
 4ea:	fef40593          	addi	a1,s0,-17
 4ee:	00000097          	auipc	ra,0x0
 4f2:	f26080e7          	jalr	-218(ra) # 414 <write>
}
 4f6:	60e2                	ld	ra,24(sp)
 4f8:	6442                	ld	s0,16(sp)
 4fa:	6105                	addi	sp,sp,32
 4fc:	8082                	ret

00000000000004fe <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 4fe:	7139                	addi	sp,sp,-64
 500:	fc06                	sd	ra,56(sp)
 502:	f822                	sd	s0,48(sp)
 504:	f426                	sd	s1,40(sp)
 506:	ec4e                	sd	s3,24(sp)
 508:	0080                	addi	s0,sp,64
 50a:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 50c:	c299                	beqz	a3,512 <printint+0x14>
 50e:	0805c963          	bltz	a1,5a0 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 512:	2581                	sext.w	a1,a1
  neg = 0;
 514:	4881                	li	a7,0
  }

  i = 0;
 516:	fc040993          	addi	s3,s0,-64
  neg = 0;
 51a:	86ce                	mv	a3,s3
  i = 0;
 51c:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 51e:	2601                	sext.w	a2,a2
 520:	00000517          	auipc	a0,0x0
 524:	58050513          	addi	a0,a0,1408 # aa0 <digits>
 528:	883a                	mv	a6,a4
 52a:	2705                	addiw	a4,a4,1
 52c:	02c5f7bb          	remuw	a5,a1,a2
 530:	1782                	slli	a5,a5,0x20
 532:	9381                	srli	a5,a5,0x20
 534:	97aa                	add	a5,a5,a0
 536:	0007c783          	lbu	a5,0(a5)
 53a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 53e:	0005879b          	sext.w	a5,a1
 542:	02c5d5bb          	divuw	a1,a1,a2
 546:	0685                	addi	a3,a3,1
 548:	fec7f0e3          	bgeu	a5,a2,528 <printint+0x2a>
  if(neg)
 54c:	00088c63          	beqz	a7,564 <printint+0x66>
    buf[i++] = '-';
 550:	fd070793          	addi	a5,a4,-48
 554:	00878733          	add	a4,a5,s0
 558:	02d00793          	li	a5,45
 55c:	fef70823          	sb	a5,-16(a4)
 560:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 564:	02e05863          	blez	a4,594 <printint+0x96>
 568:	f04a                	sd	s2,32(sp)
 56a:	fc040913          	addi	s2,s0,-64
 56e:	993a                	add	s2,s2,a4
 570:	19fd                	addi	s3,s3,-1
 572:	99ba                	add	s3,s3,a4
 574:	377d                	addiw	a4,a4,-1
 576:	1702                	slli	a4,a4,0x20
 578:	9301                	srli	a4,a4,0x20
 57a:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 57e:	fff94583          	lbu	a1,-1(s2)
 582:	8526                	mv	a0,s1
 584:	00000097          	auipc	ra,0x0
 588:	f58080e7          	jalr	-168(ra) # 4dc <putc>
  while(--i >= 0)
 58c:	197d                	addi	s2,s2,-1
 58e:	ff3918e3          	bne	s2,s3,57e <printint+0x80>
 592:	7902                	ld	s2,32(sp)
}
 594:	70e2                	ld	ra,56(sp)
 596:	7442                	ld	s0,48(sp)
 598:	74a2                	ld	s1,40(sp)
 59a:	69e2                	ld	s3,24(sp)
 59c:	6121                	addi	sp,sp,64
 59e:	8082                	ret
    x = -xx;
 5a0:	40b005bb          	negw	a1,a1
    neg = 1;
 5a4:	4885                	li	a7,1
    x = -xx;
 5a6:	bf85                	j	516 <printint+0x18>

00000000000005a8 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 5a8:	715d                	addi	sp,sp,-80
 5aa:	e486                	sd	ra,72(sp)
 5ac:	e0a2                	sd	s0,64(sp)
 5ae:	f84a                	sd	s2,48(sp)
 5b0:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 5b2:	0005c903          	lbu	s2,0(a1)
 5b6:	1a090a63          	beqz	s2,76a <vprintf+0x1c2>
 5ba:	fc26                	sd	s1,56(sp)
 5bc:	f44e                	sd	s3,40(sp)
 5be:	f052                	sd	s4,32(sp)
 5c0:	ec56                	sd	s5,24(sp)
 5c2:	e85a                	sd	s6,16(sp)
 5c4:	e45e                	sd	s7,8(sp)
 5c6:	8aaa                	mv	s5,a0
 5c8:	8bb2                	mv	s7,a2
 5ca:	00158493          	addi	s1,a1,1
  state = 0;
 5ce:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 5d0:	02500a13          	li	s4,37
 5d4:	4b55                	li	s6,21
 5d6:	a839                	j	5f4 <vprintf+0x4c>
        putc(fd, c);
 5d8:	85ca                	mv	a1,s2
 5da:	8556                	mv	a0,s5
 5dc:	00000097          	auipc	ra,0x0
 5e0:	f00080e7          	jalr	-256(ra) # 4dc <putc>
 5e4:	a019                	j	5ea <vprintf+0x42>
    } else if(state == '%'){
 5e6:	01498d63          	beq	s3,s4,600 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 5ea:	0485                	addi	s1,s1,1
 5ec:	fff4c903          	lbu	s2,-1(s1)
 5f0:	16090763          	beqz	s2,75e <vprintf+0x1b6>
    if(state == 0){
 5f4:	fe0999e3          	bnez	s3,5e6 <vprintf+0x3e>
      if(c == '%'){
 5f8:	ff4910e3          	bne	s2,s4,5d8 <vprintf+0x30>
        state = '%';
 5fc:	89d2                	mv	s3,s4
 5fe:	b7f5                	j	5ea <vprintf+0x42>
      if(c == 'd'){
 600:	13490463          	beq	s2,s4,728 <vprintf+0x180>
 604:	f9d9079b          	addiw	a5,s2,-99
 608:	0ff7f793          	zext.b	a5,a5
 60c:	12fb6763          	bltu	s6,a5,73a <vprintf+0x192>
 610:	f9d9079b          	addiw	a5,s2,-99
 614:	0ff7f713          	zext.b	a4,a5
 618:	12eb6163          	bltu	s6,a4,73a <vprintf+0x192>
 61c:	00271793          	slli	a5,a4,0x2
 620:	00000717          	auipc	a4,0x0
 624:	42870713          	addi	a4,a4,1064 # a48 <malloc+0x1ee>
 628:	97ba                	add	a5,a5,a4
 62a:	439c                	lw	a5,0(a5)
 62c:	97ba                	add	a5,a5,a4
 62e:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 630:	008b8913          	addi	s2,s7,8
 634:	4685                	li	a3,1
 636:	4629                	li	a2,10
 638:	000ba583          	lw	a1,0(s7)
 63c:	8556                	mv	a0,s5
 63e:	00000097          	auipc	ra,0x0
 642:	ec0080e7          	jalr	-320(ra) # 4fe <printint>
 646:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 648:	4981                	li	s3,0
 64a:	b745                	j	5ea <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 64c:	008b8913          	addi	s2,s7,8
 650:	4681                	li	a3,0
 652:	4629                	li	a2,10
 654:	000ba583          	lw	a1,0(s7)
 658:	8556                	mv	a0,s5
 65a:	00000097          	auipc	ra,0x0
 65e:	ea4080e7          	jalr	-348(ra) # 4fe <printint>
 662:	8bca                	mv	s7,s2
      state = 0;
 664:	4981                	li	s3,0
 666:	b751                	j	5ea <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 668:	008b8913          	addi	s2,s7,8
 66c:	4681                	li	a3,0
 66e:	4641                	li	a2,16
 670:	000ba583          	lw	a1,0(s7)
 674:	8556                	mv	a0,s5
 676:	00000097          	auipc	ra,0x0
 67a:	e88080e7          	jalr	-376(ra) # 4fe <printint>
 67e:	8bca                	mv	s7,s2
      state = 0;
 680:	4981                	li	s3,0
 682:	b7a5                	j	5ea <vprintf+0x42>
 684:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 686:	008b8c13          	addi	s8,s7,8
 68a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 68e:	03000593          	li	a1,48
 692:	8556                	mv	a0,s5
 694:	00000097          	auipc	ra,0x0
 698:	e48080e7          	jalr	-440(ra) # 4dc <putc>
  putc(fd, 'x');
 69c:	07800593          	li	a1,120
 6a0:	8556                	mv	a0,s5
 6a2:	00000097          	auipc	ra,0x0
 6a6:	e3a080e7          	jalr	-454(ra) # 4dc <putc>
 6aa:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6ac:	00000b97          	auipc	s7,0x0
 6b0:	3f4b8b93          	addi	s7,s7,1012 # aa0 <digits>
 6b4:	03c9d793          	srli	a5,s3,0x3c
 6b8:	97de                	add	a5,a5,s7
 6ba:	0007c583          	lbu	a1,0(a5)
 6be:	8556                	mv	a0,s5
 6c0:	00000097          	auipc	ra,0x0
 6c4:	e1c080e7          	jalr	-484(ra) # 4dc <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 6c8:	0992                	slli	s3,s3,0x4
 6ca:	397d                	addiw	s2,s2,-1
 6cc:	fe0914e3          	bnez	s2,6b4 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 6d0:	8be2                	mv	s7,s8
      state = 0;
 6d2:	4981                	li	s3,0
 6d4:	6c02                	ld	s8,0(sp)
 6d6:	bf11                	j	5ea <vprintf+0x42>
        s = va_arg(ap, char*);
 6d8:	008b8993          	addi	s3,s7,8
 6dc:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 6e0:	02090163          	beqz	s2,702 <vprintf+0x15a>
        while(*s != 0){
 6e4:	00094583          	lbu	a1,0(s2)
 6e8:	c9a5                	beqz	a1,758 <vprintf+0x1b0>
          putc(fd, *s);
 6ea:	8556                	mv	a0,s5
 6ec:	00000097          	auipc	ra,0x0
 6f0:	df0080e7          	jalr	-528(ra) # 4dc <putc>
          s++;
 6f4:	0905                	addi	s2,s2,1
        while(*s != 0){
 6f6:	00094583          	lbu	a1,0(s2)
 6fa:	f9e5                	bnez	a1,6ea <vprintf+0x142>
        s = va_arg(ap, char*);
 6fc:	8bce                	mv	s7,s3
      state = 0;
 6fe:	4981                	li	s3,0
 700:	b5ed                	j	5ea <vprintf+0x42>
          s = "(null)";
 702:	00000917          	auipc	s2,0x0
 706:	33e90913          	addi	s2,s2,830 # a40 <malloc+0x1e6>
        while(*s != 0){
 70a:	02800593          	li	a1,40
 70e:	bff1                	j	6ea <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 710:	008b8913          	addi	s2,s7,8
 714:	000bc583          	lbu	a1,0(s7)
 718:	8556                	mv	a0,s5
 71a:	00000097          	auipc	ra,0x0
 71e:	dc2080e7          	jalr	-574(ra) # 4dc <putc>
 722:	8bca                	mv	s7,s2
      state = 0;
 724:	4981                	li	s3,0
 726:	b5d1                	j	5ea <vprintf+0x42>
        putc(fd, c);
 728:	02500593          	li	a1,37
 72c:	8556                	mv	a0,s5
 72e:	00000097          	auipc	ra,0x0
 732:	dae080e7          	jalr	-594(ra) # 4dc <putc>
      state = 0;
 736:	4981                	li	s3,0
 738:	bd4d                	j	5ea <vprintf+0x42>
        putc(fd, '%');
 73a:	02500593          	li	a1,37
 73e:	8556                	mv	a0,s5
 740:	00000097          	auipc	ra,0x0
 744:	d9c080e7          	jalr	-612(ra) # 4dc <putc>
        putc(fd, c);
 748:	85ca                	mv	a1,s2
 74a:	8556                	mv	a0,s5
 74c:	00000097          	auipc	ra,0x0
 750:	d90080e7          	jalr	-624(ra) # 4dc <putc>
      state = 0;
 754:	4981                	li	s3,0
 756:	bd51                	j	5ea <vprintf+0x42>
        s = va_arg(ap, char*);
 758:	8bce                	mv	s7,s3
      state = 0;
 75a:	4981                	li	s3,0
 75c:	b579                	j	5ea <vprintf+0x42>
 75e:	74e2                	ld	s1,56(sp)
 760:	79a2                	ld	s3,40(sp)
 762:	7a02                	ld	s4,32(sp)
 764:	6ae2                	ld	s5,24(sp)
 766:	6b42                	ld	s6,16(sp)
 768:	6ba2                	ld	s7,8(sp)
    }
  }
}
 76a:	60a6                	ld	ra,72(sp)
 76c:	6406                	ld	s0,64(sp)
 76e:	7942                	ld	s2,48(sp)
 770:	6161                	addi	sp,sp,80
 772:	8082                	ret

0000000000000774 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 774:	715d                	addi	sp,sp,-80
 776:	ec06                	sd	ra,24(sp)
 778:	e822                	sd	s0,16(sp)
 77a:	1000                	addi	s0,sp,32
 77c:	e010                	sd	a2,0(s0)
 77e:	e414                	sd	a3,8(s0)
 780:	e818                	sd	a4,16(s0)
 782:	ec1c                	sd	a5,24(s0)
 784:	03043023          	sd	a6,32(s0)
 788:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 78c:	8622                	mv	a2,s0
 78e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 792:	00000097          	auipc	ra,0x0
 796:	e16080e7          	jalr	-490(ra) # 5a8 <vprintf>
}
 79a:	60e2                	ld	ra,24(sp)
 79c:	6442                	ld	s0,16(sp)
 79e:	6161                	addi	sp,sp,80
 7a0:	8082                	ret

00000000000007a2 <printf>:

void
printf(const char *fmt, ...)
{
 7a2:	711d                	addi	sp,sp,-96
 7a4:	ec06                	sd	ra,24(sp)
 7a6:	e822                	sd	s0,16(sp)
 7a8:	1000                	addi	s0,sp,32
 7aa:	e40c                	sd	a1,8(s0)
 7ac:	e810                	sd	a2,16(s0)
 7ae:	ec14                	sd	a3,24(s0)
 7b0:	f018                	sd	a4,32(s0)
 7b2:	f41c                	sd	a5,40(s0)
 7b4:	03043823          	sd	a6,48(s0)
 7b8:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 7bc:	00840613          	addi	a2,s0,8
 7c0:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 7c4:	85aa                	mv	a1,a0
 7c6:	4505                	li	a0,1
 7c8:	00000097          	auipc	ra,0x0
 7cc:	de0080e7          	jalr	-544(ra) # 5a8 <vprintf>
}
 7d0:	60e2                	ld	ra,24(sp)
 7d2:	6442                	ld	s0,16(sp)
 7d4:	6125                	addi	sp,sp,96
 7d6:	8082                	ret

00000000000007d8 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 7d8:	1141                	addi	sp,sp,-16
 7da:	e422                	sd	s0,8(sp)
 7dc:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 7de:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7e2:	00000797          	auipc	a5,0x0
 7e6:	70e7b783          	ld	a5,1806(a5) # ef0 <freep>
 7ea:	a02d                	j	814 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 7ec:	4618                	lw	a4,8(a2)
 7ee:	9f2d                	addw	a4,a4,a1
 7f0:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 7f4:	6398                	ld	a4,0(a5)
 7f6:	6310                	ld	a2,0(a4)
 7f8:	a83d                	j	836 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 7fa:	ff852703          	lw	a4,-8(a0)
 7fe:	9f31                	addw	a4,a4,a2
 800:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 802:	ff053683          	ld	a3,-16(a0)
 806:	a091                	j	84a <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 808:	6398                	ld	a4,0(a5)
 80a:	00e7e463          	bltu	a5,a4,812 <free+0x3a>
 80e:	00e6ea63          	bltu	a3,a4,822 <free+0x4a>
{
 812:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 814:	fed7fae3          	bgeu	a5,a3,808 <free+0x30>
 818:	6398                	ld	a4,0(a5)
 81a:	00e6e463          	bltu	a3,a4,822 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 81e:	fee7eae3          	bltu	a5,a4,812 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 822:	ff852583          	lw	a1,-8(a0)
 826:	6390                	ld	a2,0(a5)
 828:	02059813          	slli	a6,a1,0x20
 82c:	01c85713          	srli	a4,a6,0x1c
 830:	9736                	add	a4,a4,a3
 832:	fae60de3          	beq	a2,a4,7ec <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 836:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 83a:	4790                	lw	a2,8(a5)
 83c:	02061593          	slli	a1,a2,0x20
 840:	01c5d713          	srli	a4,a1,0x1c
 844:	973e                	add	a4,a4,a5
 846:	fae68ae3          	beq	a3,a4,7fa <free+0x22>
    p->s.ptr = bp->s.ptr;
 84a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 84c:	00000717          	auipc	a4,0x0
 850:	6af73223          	sd	a5,1700(a4) # ef0 <freep>
}
 854:	6422                	ld	s0,8(sp)
 856:	0141                	addi	sp,sp,16
 858:	8082                	ret

000000000000085a <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 85a:	7139                	addi	sp,sp,-64
 85c:	fc06                	sd	ra,56(sp)
 85e:	f822                	sd	s0,48(sp)
 860:	f426                	sd	s1,40(sp)
 862:	ec4e                	sd	s3,24(sp)
 864:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 866:	02051493          	slli	s1,a0,0x20
 86a:	9081                	srli	s1,s1,0x20
 86c:	04bd                	addi	s1,s1,15
 86e:	8091                	srli	s1,s1,0x4
 870:	0014899b          	addiw	s3,s1,1
 874:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 876:	00000517          	auipc	a0,0x0
 87a:	67a53503          	ld	a0,1658(a0) # ef0 <freep>
 87e:	c915                	beqz	a0,8b2 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 880:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 882:	4798                	lw	a4,8(a5)
 884:	08977f63          	bgeu	a4,s1,922 <malloc+0xc8>
 888:	f04a                	sd	s2,32(sp)
 88a:	e852                	sd	s4,16(sp)
 88c:	e456                	sd	s5,8(sp)
 88e:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 890:	8a4e                	mv	s4,s3
 892:	0009871b          	sext.w	a4,s3
 896:	6685                	lui	a3,0x1
 898:	00d77363          	bgeu	a4,a3,89e <malloc+0x44>
 89c:	6a05                	lui	s4,0x1
 89e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 8a2:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 8a6:	00000917          	auipc	s2,0x0
 8aa:	64a90913          	addi	s2,s2,1610 # ef0 <freep>
  if(p == (char*)-1)
 8ae:	5afd                	li	s5,-1
 8b0:	a099                	j	8f6 <malloc+0x9c>
 8b2:	f04a                	sd	s2,32(sp)
 8b4:	e852                	sd	s4,16(sp)
 8b6:	e456                	sd	s5,8(sp)
 8b8:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 8ba:	00000717          	auipc	a4,0x0
 8be:	63670713          	addi	a4,a4,1590 # ef0 <freep>
 8c2:	00000797          	auipc	a5,0x0
 8c6:	63678793          	addi	a5,a5,1590 # ef8 <base>
 8ca:	e31c                	sd	a5,0(a4)
 8cc:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 8ce:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 8d2:	bf7d                	j	890 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 8d4:	6398                	ld	a4,0(a5)
 8d6:	e118                	sd	a4,0(a0)
 8d8:	a08d                	j	93a <malloc+0xe0>
  hp->s.size = nu;
 8da:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 8de:	0541                	addi	a0,a0,16
 8e0:	00000097          	auipc	ra,0x0
 8e4:	ef8080e7          	jalr	-264(ra) # 7d8 <free>
  return freep;
 8e8:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 8ec:	c13d                	beqz	a0,952 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8ee:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8f0:	4798                	lw	a4,8(a5)
 8f2:	02977463          	bgeu	a4,s1,91a <malloc+0xc0>
    if(p == freep)
 8f6:	00093703          	ld	a4,0(s2)
 8fa:	853e                	mv	a0,a5
 8fc:	fef719e3          	bne	a4,a5,8ee <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 900:	8552                	mv	a0,s4
 902:	00000097          	auipc	ra,0x0
 906:	b66080e7          	jalr	-1178(ra) # 468 <sbrk>
  if(p == (char*)-1)
 90a:	fd5518e3          	bne	a0,s5,8da <malloc+0x80>
        return 0;
 90e:	4501                	li	a0,0
 910:	7902                	ld	s2,32(sp)
 912:	6a42                	ld	s4,16(sp)
 914:	6aa2                	ld	s5,8(sp)
 916:	6b02                	ld	s6,0(sp)
 918:	a03d                	j	946 <malloc+0xec>
 91a:	7902                	ld	s2,32(sp)
 91c:	6a42                	ld	s4,16(sp)
 91e:	6aa2                	ld	s5,8(sp)
 920:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 922:	fae489e3          	beq	s1,a4,8d4 <malloc+0x7a>
        p->s.size -= nunits;
 926:	4137073b          	subw	a4,a4,s3
 92a:	c798                	sw	a4,8(a5)
        p += p->s.size;
 92c:	02071693          	slli	a3,a4,0x20
 930:	01c6d713          	srli	a4,a3,0x1c
 934:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 936:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 93a:	00000717          	auipc	a4,0x0
 93e:	5aa73b23          	sd	a0,1462(a4) # ef0 <freep>
      return (void*)(p + 1);
 942:	01078513          	addi	a0,a5,16
  }
}
 946:	70e2                	ld	ra,56(sp)
 948:	7442                	ld	s0,48(sp)
 94a:	74a2                	ld	s1,40(sp)
 94c:	69e2                	ld	s3,24(sp)
 94e:	6121                	addi	sp,sp,64
 950:	8082                	ret
 952:	7902                	ld	s2,32(sp)
 954:	6a42                	ld	s4,16(sp)
 956:	6aa2                	ld	s5,8(sp)
 958:	6b02                	ld	s6,0(sp)
 95a:	b7f5                	j	946 <malloc+0xec>
