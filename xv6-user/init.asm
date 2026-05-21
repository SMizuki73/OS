
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

int counts = sizeof(tests) / sizeof((tests)[0]);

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
  12:	482080e7          	jalr	1154(ra) # 490 <dev>
  dup(0);  // stdout
  16:	4501                	li	a0,0
  18:	00000097          	auipc	ra,0x0
  1c:	43e080e7          	jalr	1086(ra) # 456 <dup>
  dup(0);  // stderr
  20:	4501                	li	a0,0
  22:	00000097          	auipc	ra,0x0
  26:	434080e7          	jalr	1076(ra) # 456 <dup>

  for(int i = 0; i < counts; i++){
  2a:	00001797          	auipc	a5,0x1
  2e:	e6e7a783          	lw	a5,-402(a5) # e98 <counts>
  32:	0cf05863          	blez	a5,102 <main+0x102>
  36:	f426                	sd	s1,40(sp)
  38:	f04a                	sd	s2,32(sp)
  3a:	ec4e                	sd	s3,24(sp)
  3c:	e852                	sd	s4,16(sp)
  3e:	4901                	li	s2,0
    printf("init: starting sh\n");
  40:	00001a17          	auipc	s4,0x1
  44:	938a0a13          	addi	s4,s4,-1736 # 978 <malloc+0x108>
  for(int i = 0; i < counts; i++){
  48:	00001997          	auipc	s3,0x1
  4c:	e5098993          	addi	s3,s3,-432 # e98 <counts>
  50:	a095                	j	b4 <main+0xb4>
    pid = fork();
    if(pid < 0){
      printf("init: fork failed\n");
  52:	00001517          	auipc	a0,0x1
  56:	93e50513          	addi	a0,a0,-1730 # 990 <malloc+0x120>
  5a:	00000097          	auipc	ra,0x0
  5e:	75e080e7          	jalr	1886(ra) # 7b8 <printf>
      exit(1);
  62:	4505                	li	a0,1
  64:	00000097          	auipc	ra,0x0
  68:	37a080e7          	jalr	890(ra) # 3de <exit>
    }
    if(pid == 0){
      char *test_argv[] = { tests[i], 0 };
  6c:	090e                	slli	s2,s2,0x3
  6e:	00001497          	auipc	s1,0x1
  72:	e3248493          	addi	s1,s1,-462 # ea0 <tests>
  76:	94ca                	add	s1,s1,s2
  78:	6088                	ld	a0,0(s1)
  7a:	fca43023          	sd	a0,-64(s0)
  7e:	fc043423          	sd	zero,-56(s0)
      exec(tests[i], test_argv);
  82:	fc040593          	addi	a1,s0,-64
  86:	00000097          	auipc	ra,0x0
  8a:	39e080e7          	jalr	926(ra) # 424 <exec>
      printf("init: exec %s failed\n", tests[i]);
  8e:	608c                	ld	a1,0(s1)
  90:	00001517          	auipc	a0,0x1
  94:	91850513          	addi	a0,a0,-1768 # 9a8 <malloc+0x138>
  98:	00000097          	auipc	ra,0x0
  9c:	720080e7          	jalr	1824(ra) # 7b8 <printf>
      exit(1);
  a0:	4505                	li	a0,1
  a2:	00000097          	auipc	ra,0x0
  a6:	33c080e7          	jalr	828(ra) # 3de <exit>
  for(int i = 0; i < counts; i++){
  aa:	2905                	addiw	s2,s2,1
  ac:	0009a783          	lw	a5,0(s3)
  b0:	04f95563          	bge	s2,a5,fa <main+0xfa>
    printf("init: starting sh\n");
  b4:	8552                	mv	a0,s4
  b6:	00000097          	auipc	ra,0x0
  ba:	702080e7          	jalr	1794(ra) # 7b8 <printf>
    pid = fork();
  be:	00000097          	auipc	ra,0x0
  c2:	316080e7          	jalr	790(ra) # 3d4 <fork>
  c6:	84aa                	mv	s1,a0
    if(pid < 0){
  c8:	f80545e3          	bltz	a0,52 <main+0x52>
    if(pid == 0){
  cc:	d145                	beqz	a0,6c <main+0x6c>


    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
  ce:	4501                	li	a0,0
  d0:	00000097          	auipc	ra,0x0
  d4:	318080e7          	jalr	792(ra) # 3e8 <wait>
      if(wpid == pid){
  d8:	fca489e3          	beq	s1,a0,aa <main+0xaa>
        break;
      } else if(wpid < 0){
  dc:	fe0559e3          	bgez	a0,ce <main+0xce>
        printf("init: wait returned an error\n");
  e0:	00001517          	auipc	a0,0x1
  e4:	8e050513          	addi	a0,a0,-1824 # 9c0 <malloc+0x150>
  e8:	00000097          	auipc	ra,0x0
  ec:	6d0080e7          	jalr	1744(ra) # 7b8 <printf>
        exit(1);
  f0:	4505                	li	a0,1
  f2:	00000097          	auipc	ra,0x0
  f6:	2ec080e7          	jalr	748(ra) # 3de <exit>
  fa:	74a2                	ld	s1,40(sp)
  fc:	7902                	ld	s2,32(sp)
  fe:	69e2                	ld	s3,24(sp)
 100:	6a42                	ld	s4,16(sp)
      } else {
        // it was a parentless process; do nothing.
      }
    }
  }
  printf("init: all tests done, shutting down...\n");
 102:	00001517          	auipc	a0,0x1
 106:	8de50513          	addi	a0,a0,-1826 # 9e0 <malloc+0x170>
 10a:	00000097          	auipc	ra,0x0
 10e:	6ae080e7          	jalr	1710(ra) # 7b8 <printf>
  shutdown();
 112:	00000097          	auipc	ra,0x0
 116:	3c2080e7          	jalr	962(ra) # 4d4 <shutdown>
  return 0;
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
 244:	1bc080e7          	jalr	444(ra) # 3fc <read>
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
 296:	19c080e7          	jalr	412(ra) # 42e <open>
  if(fd < 0)
 29a:	02054663          	bltz	a0,2c6 <stat+0x42>
 29e:	e426                	sd	s1,8(sp)
 2a0:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2a2:	85ca                	mv	a1,s2
 2a4:	00000097          	auipc	ra,0x0
 2a8:	194080e7          	jalr	404(ra) # 438 <fstat>
 2ac:	892a                	mv	s2,a0
  close(fd);
 2ae:	8526                	mv	a0,s1
 2b0:	00000097          	auipc	ra,0x0
 2b4:	160080e7          	jalr	352(ra) # 410 <close>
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
 3d4:	1f500893          	li	a7,501
 ecall
 3d8:	00000073          	ecall
 ret
 3dc:	8082                	ret

00000000000003de <exit>:
.global exit
exit:
 li a7, SYS_exit
 3de:	05d00893          	li	a7,93
 ecall
 3e2:	00000073          	ecall
 ret
 3e6:	8082                	ret

00000000000003e8 <wait>:
.global wait
wait:
 li a7, SYS_wait
 3e8:	1f600893          	li	a7,502
 ecall
 3ec:	00000073          	ecall
 ret
 3f0:	8082                	ret

00000000000003f2 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3f2:	03b00893          	li	a7,59
 ecall
 3f6:	00000073          	ecall
 ret
 3fa:	8082                	ret

00000000000003fc <read>:
.global read
read:
 li a7, SYS_read
 3fc:	03f00893          	li	a7,63
 ecall
 400:	00000073          	ecall
 ret
 404:	8082                	ret

0000000000000406 <write>:
.global write
write:
 li a7, SYS_write
 406:	04000893          	li	a7,64
 ecall
 40a:	00000073          	ecall
 ret
 40e:	8082                	ret

0000000000000410 <close>:
.global close
close:
 li a7, SYS_close
 410:	03900893          	li	a7,57
 ecall
 414:	00000073          	ecall
 ret
 418:	8082                	ret

000000000000041a <kill>:
.global kill
kill:
 li a7, SYS_kill
 41a:	1f700893          	li	a7,503
 ecall
 41e:	00000073          	ecall
 ret
 422:	8082                	ret

0000000000000424 <exec>:
.global exec
exec:
 li a7, SYS_exec
 424:	0dd00893          	li	a7,221
 ecall
 428:	00000073          	ecall
 ret
 42c:	8082                	ret

000000000000042e <open>:
.global open
open:
 li a7, SYS_open
 42e:	1fb00893          	li	a7,507
 ecall
 432:	00000073          	ecall
 ret
 436:	8082                	ret

0000000000000438 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 438:	05000893          	li	a7,80
 ecall
 43c:	00000073          	ecall
 ret
 440:	8082                	ret

0000000000000442 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 442:	1fc00893          	li	a7,508
 ecall
 446:	00000073          	ecall
 ret
 44a:	8082                	ret

000000000000044c <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 44c:	03100893          	li	a7,49
 ecall
 450:	00000073          	ecall
 ret
 454:	8082                	ret

0000000000000456 <dup>:
.global dup
dup:
 li a7, SYS_dup
 456:	48dd                	li	a7,23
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
 468:	1f800893          	li	a7,504
 ecall
 46c:	00000073          	ecall
 ret
 470:	8082                	ret

0000000000000472 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 472:	1f900893          	li	a7,505
 ecall
 476:	00000073          	ecall
 ret
 47a:	8082                	ret

000000000000047c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 47c:	1fa00893          	li	a7,506
 ecall
 480:	00000073          	ecall
 ret
 484:	8082                	ret

0000000000000486 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 486:	20000893          	li	a7,512
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <dev>:
.global dev
dev:
 li a7, SYS_dev
 490:	20100893          	li	a7,513
 ecall
 494:	00000073          	ecall
 ret
 498:	8082                	ret

000000000000049a <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 49a:	20200893          	li	a7,514
 ecall
 49e:	00000073          	ecall
 ret
 4a2:	8082                	ret

00000000000004a4 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 4a4:	48c5                	li	a7,17
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <remove>:
.global remove
remove:
 li a7, SYS_remove
 4ac:	1fd00893          	li	a7,509
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <trace>:
.global trace
trace:
 li a7, SYS_trace
 4b6:	1fe00893          	li	a7,510
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 4c0:	1ff00893          	li	a7,511
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <rename>:
.global rename
rename:
 li a7, SYS_rename
 4ca:	20300893          	li	a7,515
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 4d4:	0d200893          	li	a7,210
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <times>:
.global times
times:
 li a7, SYS_times
 4de:	09900893          	li	a7,153
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <uname>:
.global uname
uname:
 li a7, SYS_uname
 4e8:	0a000893          	li	a7,160
 ecall
 4ec:	00000073          	ecall
 ret
 4f0:	8082                	ret

00000000000004f2 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 4f2:	1101                	addi	sp,sp,-32
 4f4:	ec06                	sd	ra,24(sp)
 4f6:	e822                	sd	s0,16(sp)
 4f8:	1000                	addi	s0,sp,32
 4fa:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 4fe:	4605                	li	a2,1
 500:	fef40593          	addi	a1,s0,-17
 504:	00000097          	auipc	ra,0x0
 508:	f02080e7          	jalr	-254(ra) # 406 <write>
}
 50c:	60e2                	ld	ra,24(sp)
 50e:	6442                	ld	s0,16(sp)
 510:	6105                	addi	sp,sp,32
 512:	8082                	ret

0000000000000514 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 514:	7139                	addi	sp,sp,-64
 516:	fc06                	sd	ra,56(sp)
 518:	f822                	sd	s0,48(sp)
 51a:	f426                	sd	s1,40(sp)
 51c:	ec4e                	sd	s3,24(sp)
 51e:	0080                	addi	s0,sp,64
 520:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 522:	c299                	beqz	a3,528 <printint+0x14>
 524:	0805c963          	bltz	a1,5b6 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 528:	2581                	sext.w	a1,a1
  neg = 0;
 52a:	4881                	li	a7,0
  }

  i = 0;
 52c:	fc040993          	addi	s3,s0,-64
  neg = 0;
 530:	86ce                	mv	a3,s3
  i = 0;
 532:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 534:	2601                	sext.w	a2,a2
 536:	00000517          	auipc	a0,0x0
 53a:	55250513          	addi	a0,a0,1362 # a88 <digits>
 53e:	883a                	mv	a6,a4
 540:	2705                	addiw	a4,a4,1
 542:	02c5f7bb          	remuw	a5,a1,a2
 546:	1782                	slli	a5,a5,0x20
 548:	9381                	srli	a5,a5,0x20
 54a:	97aa                	add	a5,a5,a0
 54c:	0007c783          	lbu	a5,0(a5)
 550:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 554:	0005879b          	sext.w	a5,a1
 558:	02c5d5bb          	divuw	a1,a1,a2
 55c:	0685                	addi	a3,a3,1
 55e:	fec7f0e3          	bgeu	a5,a2,53e <printint+0x2a>
  if(neg)
 562:	00088c63          	beqz	a7,57a <printint+0x66>
    buf[i++] = '-';
 566:	fd070793          	addi	a5,a4,-48
 56a:	00878733          	add	a4,a5,s0
 56e:	02d00793          	li	a5,45
 572:	fef70823          	sb	a5,-16(a4)
 576:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 57a:	02e05863          	blez	a4,5aa <printint+0x96>
 57e:	f04a                	sd	s2,32(sp)
 580:	fc040913          	addi	s2,s0,-64
 584:	993a                	add	s2,s2,a4
 586:	19fd                	addi	s3,s3,-1
 588:	99ba                	add	s3,s3,a4
 58a:	377d                	addiw	a4,a4,-1
 58c:	1702                	slli	a4,a4,0x20
 58e:	9301                	srli	a4,a4,0x20
 590:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 594:	fff94583          	lbu	a1,-1(s2)
 598:	8526                	mv	a0,s1
 59a:	00000097          	auipc	ra,0x0
 59e:	f58080e7          	jalr	-168(ra) # 4f2 <putc>
  while(--i >= 0)
 5a2:	197d                	addi	s2,s2,-1
 5a4:	ff3918e3          	bne	s2,s3,594 <printint+0x80>
 5a8:	7902                	ld	s2,32(sp)
}
 5aa:	70e2                	ld	ra,56(sp)
 5ac:	7442                	ld	s0,48(sp)
 5ae:	74a2                	ld	s1,40(sp)
 5b0:	69e2                	ld	s3,24(sp)
 5b2:	6121                	addi	sp,sp,64
 5b4:	8082                	ret
    x = -xx;
 5b6:	40b005bb          	negw	a1,a1
    neg = 1;
 5ba:	4885                	li	a7,1
    x = -xx;
 5bc:	bf85                	j	52c <printint+0x18>

00000000000005be <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 5be:	715d                	addi	sp,sp,-80
 5c0:	e486                	sd	ra,72(sp)
 5c2:	e0a2                	sd	s0,64(sp)
 5c4:	f84a                	sd	s2,48(sp)
 5c6:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 5c8:	0005c903          	lbu	s2,0(a1)
 5cc:	1a090a63          	beqz	s2,780 <vprintf+0x1c2>
 5d0:	fc26                	sd	s1,56(sp)
 5d2:	f44e                	sd	s3,40(sp)
 5d4:	f052                	sd	s4,32(sp)
 5d6:	ec56                	sd	s5,24(sp)
 5d8:	e85a                	sd	s6,16(sp)
 5da:	e45e                	sd	s7,8(sp)
 5dc:	8aaa                	mv	s5,a0
 5de:	8bb2                	mv	s7,a2
 5e0:	00158493          	addi	s1,a1,1
  state = 0;
 5e4:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 5e6:	02500a13          	li	s4,37
 5ea:	4b55                	li	s6,21
 5ec:	a839                	j	60a <vprintf+0x4c>
        putc(fd, c);
 5ee:	85ca                	mv	a1,s2
 5f0:	8556                	mv	a0,s5
 5f2:	00000097          	auipc	ra,0x0
 5f6:	f00080e7          	jalr	-256(ra) # 4f2 <putc>
 5fa:	a019                	j	600 <vprintf+0x42>
    } else if(state == '%'){
 5fc:	01498d63          	beq	s3,s4,616 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 600:	0485                	addi	s1,s1,1
 602:	fff4c903          	lbu	s2,-1(s1)
 606:	16090763          	beqz	s2,774 <vprintf+0x1b6>
    if(state == 0){
 60a:	fe0999e3          	bnez	s3,5fc <vprintf+0x3e>
      if(c == '%'){
 60e:	ff4910e3          	bne	s2,s4,5ee <vprintf+0x30>
        state = '%';
 612:	89d2                	mv	s3,s4
 614:	b7f5                	j	600 <vprintf+0x42>
      if(c == 'd'){
 616:	13490463          	beq	s2,s4,73e <vprintf+0x180>
 61a:	f9d9079b          	addiw	a5,s2,-99
 61e:	0ff7f793          	zext.b	a5,a5
 622:	12fb6763          	bltu	s6,a5,750 <vprintf+0x192>
 626:	f9d9079b          	addiw	a5,s2,-99
 62a:	0ff7f713          	zext.b	a4,a5
 62e:	12eb6163          	bltu	s6,a4,750 <vprintf+0x192>
 632:	00271793          	slli	a5,a4,0x2
 636:	00000717          	auipc	a4,0x0
 63a:	3fa70713          	addi	a4,a4,1018 # a30 <malloc+0x1c0>
 63e:	97ba                	add	a5,a5,a4
 640:	439c                	lw	a5,0(a5)
 642:	97ba                	add	a5,a5,a4
 644:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 646:	008b8913          	addi	s2,s7,8
 64a:	4685                	li	a3,1
 64c:	4629                	li	a2,10
 64e:	000ba583          	lw	a1,0(s7)
 652:	8556                	mv	a0,s5
 654:	00000097          	auipc	ra,0x0
 658:	ec0080e7          	jalr	-320(ra) # 514 <printint>
 65c:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 65e:	4981                	li	s3,0
 660:	b745                	j	600 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 662:	008b8913          	addi	s2,s7,8
 666:	4681                	li	a3,0
 668:	4629                	li	a2,10
 66a:	000ba583          	lw	a1,0(s7)
 66e:	8556                	mv	a0,s5
 670:	00000097          	auipc	ra,0x0
 674:	ea4080e7          	jalr	-348(ra) # 514 <printint>
 678:	8bca                	mv	s7,s2
      state = 0;
 67a:	4981                	li	s3,0
 67c:	b751                	j	600 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 67e:	008b8913          	addi	s2,s7,8
 682:	4681                	li	a3,0
 684:	4641                	li	a2,16
 686:	000ba583          	lw	a1,0(s7)
 68a:	8556                	mv	a0,s5
 68c:	00000097          	auipc	ra,0x0
 690:	e88080e7          	jalr	-376(ra) # 514 <printint>
 694:	8bca                	mv	s7,s2
      state = 0;
 696:	4981                	li	s3,0
 698:	b7a5                	j	600 <vprintf+0x42>
 69a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 69c:	008b8c13          	addi	s8,s7,8
 6a0:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 6a4:	03000593          	li	a1,48
 6a8:	8556                	mv	a0,s5
 6aa:	00000097          	auipc	ra,0x0
 6ae:	e48080e7          	jalr	-440(ra) # 4f2 <putc>
  putc(fd, 'x');
 6b2:	07800593          	li	a1,120
 6b6:	8556                	mv	a0,s5
 6b8:	00000097          	auipc	ra,0x0
 6bc:	e3a080e7          	jalr	-454(ra) # 4f2 <putc>
 6c0:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6c2:	00000b97          	auipc	s7,0x0
 6c6:	3c6b8b93          	addi	s7,s7,966 # a88 <digits>
 6ca:	03c9d793          	srli	a5,s3,0x3c
 6ce:	97de                	add	a5,a5,s7
 6d0:	0007c583          	lbu	a1,0(a5)
 6d4:	8556                	mv	a0,s5
 6d6:	00000097          	auipc	ra,0x0
 6da:	e1c080e7          	jalr	-484(ra) # 4f2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 6de:	0992                	slli	s3,s3,0x4
 6e0:	397d                	addiw	s2,s2,-1
 6e2:	fe0914e3          	bnez	s2,6ca <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 6e6:	8be2                	mv	s7,s8
      state = 0;
 6e8:	4981                	li	s3,0
 6ea:	6c02                	ld	s8,0(sp)
 6ec:	bf11                	j	600 <vprintf+0x42>
        s = va_arg(ap, char*);
 6ee:	008b8993          	addi	s3,s7,8
 6f2:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 6f6:	02090163          	beqz	s2,718 <vprintf+0x15a>
        while(*s != 0){
 6fa:	00094583          	lbu	a1,0(s2)
 6fe:	c9a5                	beqz	a1,76e <vprintf+0x1b0>
          putc(fd, *s);
 700:	8556                	mv	a0,s5
 702:	00000097          	auipc	ra,0x0
 706:	df0080e7          	jalr	-528(ra) # 4f2 <putc>
          s++;
 70a:	0905                	addi	s2,s2,1
        while(*s != 0){
 70c:	00094583          	lbu	a1,0(s2)
 710:	f9e5                	bnez	a1,700 <vprintf+0x142>
        s = va_arg(ap, char*);
 712:	8bce                	mv	s7,s3
      state = 0;
 714:	4981                	li	s3,0
 716:	b5ed                	j	600 <vprintf+0x42>
          s = "(null)";
 718:	00000917          	auipc	s2,0x0
 71c:	31090913          	addi	s2,s2,784 # a28 <malloc+0x1b8>
        while(*s != 0){
 720:	02800593          	li	a1,40
 724:	bff1                	j	700 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 726:	008b8913          	addi	s2,s7,8
 72a:	000bc583          	lbu	a1,0(s7)
 72e:	8556                	mv	a0,s5
 730:	00000097          	auipc	ra,0x0
 734:	dc2080e7          	jalr	-574(ra) # 4f2 <putc>
 738:	8bca                	mv	s7,s2
      state = 0;
 73a:	4981                	li	s3,0
 73c:	b5d1                	j	600 <vprintf+0x42>
        putc(fd, c);
 73e:	02500593          	li	a1,37
 742:	8556                	mv	a0,s5
 744:	00000097          	auipc	ra,0x0
 748:	dae080e7          	jalr	-594(ra) # 4f2 <putc>
      state = 0;
 74c:	4981                	li	s3,0
 74e:	bd4d                	j	600 <vprintf+0x42>
        putc(fd, '%');
 750:	02500593          	li	a1,37
 754:	8556                	mv	a0,s5
 756:	00000097          	auipc	ra,0x0
 75a:	d9c080e7          	jalr	-612(ra) # 4f2 <putc>
        putc(fd, c);
 75e:	85ca                	mv	a1,s2
 760:	8556                	mv	a0,s5
 762:	00000097          	auipc	ra,0x0
 766:	d90080e7          	jalr	-624(ra) # 4f2 <putc>
      state = 0;
 76a:	4981                	li	s3,0
 76c:	bd51                	j	600 <vprintf+0x42>
        s = va_arg(ap, char*);
 76e:	8bce                	mv	s7,s3
      state = 0;
 770:	4981                	li	s3,0
 772:	b579                	j	600 <vprintf+0x42>
 774:	74e2                	ld	s1,56(sp)
 776:	79a2                	ld	s3,40(sp)
 778:	7a02                	ld	s4,32(sp)
 77a:	6ae2                	ld	s5,24(sp)
 77c:	6b42                	ld	s6,16(sp)
 77e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 780:	60a6                	ld	ra,72(sp)
 782:	6406                	ld	s0,64(sp)
 784:	7942                	ld	s2,48(sp)
 786:	6161                	addi	sp,sp,80
 788:	8082                	ret

000000000000078a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 78a:	715d                	addi	sp,sp,-80
 78c:	ec06                	sd	ra,24(sp)
 78e:	e822                	sd	s0,16(sp)
 790:	1000                	addi	s0,sp,32
 792:	e010                	sd	a2,0(s0)
 794:	e414                	sd	a3,8(s0)
 796:	e818                	sd	a4,16(s0)
 798:	ec1c                	sd	a5,24(s0)
 79a:	03043023          	sd	a6,32(s0)
 79e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 7a2:	8622                	mv	a2,s0
 7a4:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 7a8:	00000097          	auipc	ra,0x0
 7ac:	e16080e7          	jalr	-490(ra) # 5be <vprintf>
}
 7b0:	60e2                	ld	ra,24(sp)
 7b2:	6442                	ld	s0,16(sp)
 7b4:	6161                	addi	sp,sp,80
 7b6:	8082                	ret

00000000000007b8 <printf>:

void
printf(const char *fmt, ...)
{
 7b8:	711d                	addi	sp,sp,-96
 7ba:	ec06                	sd	ra,24(sp)
 7bc:	e822                	sd	s0,16(sp)
 7be:	1000                	addi	s0,sp,32
 7c0:	e40c                	sd	a1,8(s0)
 7c2:	e810                	sd	a2,16(s0)
 7c4:	ec14                	sd	a3,24(s0)
 7c6:	f018                	sd	a4,32(s0)
 7c8:	f41c                	sd	a5,40(s0)
 7ca:	03043823          	sd	a6,48(s0)
 7ce:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 7d2:	00840613          	addi	a2,s0,8
 7d6:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 7da:	85aa                	mv	a1,a0
 7dc:	4505                	li	a0,1
 7de:	00000097          	auipc	ra,0x0
 7e2:	de0080e7          	jalr	-544(ra) # 5be <vprintf>
}
 7e6:	60e2                	ld	ra,24(sp)
 7e8:	6442                	ld	s0,16(sp)
 7ea:	6125                	addi	sp,sp,96
 7ec:	8082                	ret

00000000000007ee <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 7ee:	1141                	addi	sp,sp,-16
 7f0:	e422                	sd	s0,8(sp)
 7f2:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 7f4:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7f8:	00000797          	auipc	a5,0x0
 7fc:	6d07b783          	ld	a5,1744(a5) # ec8 <freep>
 800:	a02d                	j	82a <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 802:	4618                	lw	a4,8(a2)
 804:	9f2d                	addw	a4,a4,a1
 806:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 80a:	6398                	ld	a4,0(a5)
 80c:	6310                	ld	a2,0(a4)
 80e:	a83d                	j	84c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 810:	ff852703          	lw	a4,-8(a0)
 814:	9f31                	addw	a4,a4,a2
 816:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 818:	ff053683          	ld	a3,-16(a0)
 81c:	a091                	j	860 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 81e:	6398                	ld	a4,0(a5)
 820:	00e7e463          	bltu	a5,a4,828 <free+0x3a>
 824:	00e6ea63          	bltu	a3,a4,838 <free+0x4a>
{
 828:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 82a:	fed7fae3          	bgeu	a5,a3,81e <free+0x30>
 82e:	6398                	ld	a4,0(a5)
 830:	00e6e463          	bltu	a3,a4,838 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 834:	fee7eae3          	bltu	a5,a4,828 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 838:	ff852583          	lw	a1,-8(a0)
 83c:	6390                	ld	a2,0(a5)
 83e:	02059813          	slli	a6,a1,0x20
 842:	01c85713          	srli	a4,a6,0x1c
 846:	9736                	add	a4,a4,a3
 848:	fae60de3          	beq	a2,a4,802 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 84c:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 850:	4790                	lw	a2,8(a5)
 852:	02061593          	slli	a1,a2,0x20
 856:	01c5d713          	srli	a4,a1,0x1c
 85a:	973e                	add	a4,a4,a5
 85c:	fae68ae3          	beq	a3,a4,810 <free+0x22>
    p->s.ptr = bp->s.ptr;
 860:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 862:	00000717          	auipc	a4,0x0
 866:	66f73323          	sd	a5,1638(a4) # ec8 <freep>
}
 86a:	6422                	ld	s0,8(sp)
 86c:	0141                	addi	sp,sp,16
 86e:	8082                	ret

0000000000000870 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 870:	7139                	addi	sp,sp,-64
 872:	fc06                	sd	ra,56(sp)
 874:	f822                	sd	s0,48(sp)
 876:	f426                	sd	s1,40(sp)
 878:	ec4e                	sd	s3,24(sp)
 87a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 87c:	02051493          	slli	s1,a0,0x20
 880:	9081                	srli	s1,s1,0x20
 882:	04bd                	addi	s1,s1,15
 884:	8091                	srli	s1,s1,0x4
 886:	0014899b          	addiw	s3,s1,1
 88a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 88c:	00000517          	auipc	a0,0x0
 890:	63c53503          	ld	a0,1596(a0) # ec8 <freep>
 894:	c915                	beqz	a0,8c8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 896:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 898:	4798                	lw	a4,8(a5)
 89a:	08977f63          	bgeu	a4,s1,938 <malloc+0xc8>
 89e:	f04a                	sd	s2,32(sp)
 8a0:	e852                	sd	s4,16(sp)
 8a2:	e456                	sd	s5,8(sp)
 8a4:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 8a6:	8a4e                	mv	s4,s3
 8a8:	0009871b          	sext.w	a4,s3
 8ac:	6685                	lui	a3,0x1
 8ae:	00d77363          	bgeu	a4,a3,8b4 <malloc+0x44>
 8b2:	6a05                	lui	s4,0x1
 8b4:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 8b8:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 8bc:	00000917          	auipc	s2,0x0
 8c0:	60c90913          	addi	s2,s2,1548 # ec8 <freep>
  if(p == (char*)-1)
 8c4:	5afd                	li	s5,-1
 8c6:	a099                	j	90c <malloc+0x9c>
 8c8:	f04a                	sd	s2,32(sp)
 8ca:	e852                	sd	s4,16(sp)
 8cc:	e456                	sd	s5,8(sp)
 8ce:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 8d0:	00000717          	auipc	a4,0x0
 8d4:	5f870713          	addi	a4,a4,1528 # ec8 <freep>
 8d8:	00000797          	auipc	a5,0x0
 8dc:	5f878793          	addi	a5,a5,1528 # ed0 <base>
 8e0:	e31c                	sd	a5,0(a4)
 8e2:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 8e4:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 8e8:	bf7d                	j	8a6 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 8ea:	6398                	ld	a4,0(a5)
 8ec:	e118                	sd	a4,0(a0)
 8ee:	a08d                	j	950 <malloc+0xe0>
  hp->s.size = nu;
 8f0:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 8f4:	0541                	addi	a0,a0,16
 8f6:	00000097          	auipc	ra,0x0
 8fa:	ef8080e7          	jalr	-264(ra) # 7ee <free>
  return freep;
 8fe:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 902:	c13d                	beqz	a0,968 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 904:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 906:	4798                	lw	a4,8(a5)
 908:	02977463          	bgeu	a4,s1,930 <malloc+0xc0>
    if(p == freep)
 90c:	00093703          	ld	a4,0(s2)
 910:	853e                	mv	a0,a5
 912:	fef719e3          	bne	a4,a5,904 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 916:	8552                	mv	a0,s4
 918:	00000097          	auipc	ra,0x0
 91c:	b50080e7          	jalr	-1200(ra) # 468 <sbrk>
  if(p == (char*)-1)
 920:	fd5518e3          	bne	a0,s5,8f0 <malloc+0x80>
        return 0;
 924:	4501                	li	a0,0
 926:	7902                	ld	s2,32(sp)
 928:	6a42                	ld	s4,16(sp)
 92a:	6aa2                	ld	s5,8(sp)
 92c:	6b02                	ld	s6,0(sp)
 92e:	a03d                	j	95c <malloc+0xec>
 930:	7902                	ld	s2,32(sp)
 932:	6a42                	ld	s4,16(sp)
 934:	6aa2                	ld	s5,8(sp)
 936:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 938:	fae489e3          	beq	s1,a4,8ea <malloc+0x7a>
        p->s.size -= nunits;
 93c:	4137073b          	subw	a4,a4,s3
 940:	c798                	sw	a4,8(a5)
        p += p->s.size;
 942:	02071693          	slli	a3,a4,0x20
 946:	01c6d713          	srli	a4,a3,0x1c
 94a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 94c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 950:	00000717          	auipc	a4,0x0
 954:	56a73c23          	sd	a0,1400(a4) # ec8 <freep>
      return (void*)(p + 1);
 958:	01078513          	addi	a0,a5,16
  }
}
 95c:	70e2                	ld	ra,56(sp)
 95e:	7442                	ld	s0,48(sp)
 960:	74a2                	ld	s1,40(sp)
 962:	69e2                	ld	s3,24(sp)
 964:	6121                	addi	sp,sp,64
 966:	8082                	ret
 968:	7902                	ld	s2,32(sp)
 96a:	6a42                	ld	s4,16(sp)
 96c:	6aa2                	ld	s5,8(sp)
 96e:	6b02                	ld	s6,0(sp)
 970:	b7f5                	j	95c <malloc+0xec>
