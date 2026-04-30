
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

int counts = sizeof(tests) / sizeof((tests)[0]);

int
main(void)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	1800                	addi	s0,sp,48

  // if(open("console", O_RDWR) < 0){
  //   mknod("console", CONSOLE, 0);
  //   open("console", O_RDWR);
  // }
  dev(O_RDWR, CONSOLE, 0);
   8:	4601                	li	a2,0
   a:	4585                	li	a1,1
   c:	4509                	li	a0,2
   e:	00000097          	auipc	ra,0x0
  12:	460080e7          	jalr	1120(ra) # 46e <dev>
  dup(0);  // stdout
  16:	4501                	li	a0,0
  18:	00000097          	auipc	ra,0x0
  1c:	424080e7          	jalr	1060(ra) # 43c <dup>
  dup(0);  // stderr
  20:	4501                	li	a0,0
  22:	00000097          	auipc	ra,0x0
  26:	41a080e7          	jalr	1050(ra) # 43c <dup>

  for(int i = 0; i < counts; i++){
  2a:	00001797          	auipc	a5,0x1
  2e:	e767a783          	lw	a5,-394(a5) # ea0 <counts>
  32:	0cf05363          	blez	a5,f8 <main+0xf8>
  36:	ec26                	sd	s1,24(sp)
  38:	e84a                	sd	s2,16(sp)
  3a:	e44e                	sd	s3,8(sp)
  3c:	e052                	sd	s4,0(sp)
  3e:	4901                	li	s2,0
    printf("init: starting sh\n");
  40:	00001a17          	auipc	s4,0x1
  44:	908a0a13          	addi	s4,s4,-1784 # 948 <malloc+0x104>
  for(int i = 0; i < counts; i++){
  48:	00001997          	auipc	s3,0x1
  4c:	e5898993          	addi	s3,s3,-424 # ea0 <counts>
  50:	a8a9                	j	aa <main+0xaa>
    pid = fork();
    if(pid < 0){
      printf("init: fork failed\n");
  52:	00001517          	auipc	a0,0x1
  56:	90e50513          	addi	a0,a0,-1778 # 960 <malloc+0x11c>
  5a:	00000097          	auipc	ra,0x0
  5e:	732080e7          	jalr	1842(ra) # 78c <printf>
      exit(1);
  62:	4505                	li	a0,1
  64:	00000097          	auipc	ra,0x0
  68:	36e080e7          	jalr	878(ra) # 3d2 <exit>
    }
    if(pid == 0){
      exec(tests[i], argv);
  6c:	00001597          	auipc	a1,0x1
  70:	e3c58593          	addi	a1,a1,-452 # ea8 <argv>
  74:	00391493          	slli	s1,s2,0x3
  78:	94ae                	add	s1,s1,a1
  7a:	6888                	ld	a0,16(s1)
  7c:	00000097          	auipc	ra,0x0
  80:	396080e7          	jalr	918(ra) # 412 <exec>
      printf("init: exec %s failed\n", tests[i]);
  84:	688c                	ld	a1,16(s1)
  86:	00001517          	auipc	a0,0x1
  8a:	8f250513          	addi	a0,a0,-1806 # 978 <malloc+0x134>
  8e:	00000097          	auipc	ra,0x0
  92:	6fe080e7          	jalr	1790(ra) # 78c <printf>
      exit(1);
  96:	4505                	li	a0,1
  98:	00000097          	auipc	ra,0x0
  9c:	33a080e7          	jalr	826(ra) # 3d2 <exit>
  for(int i = 0; i < counts; i++){
  a0:	2905                	addiw	s2,s2,1
  a2:	0009a783          	lw	a5,0(s3)
  a6:	04f95563          	bge	s2,a5,f0 <main+0xf0>
    printf("init: starting sh\n");
  aa:	8552                	mv	a0,s4
  ac:	00000097          	auipc	ra,0x0
  b0:	6e0080e7          	jalr	1760(ra) # 78c <printf>
    pid = fork();
  b4:	00000097          	auipc	ra,0x0
  b8:	316080e7          	jalr	790(ra) # 3ca <fork>
  bc:	84aa                	mv	s1,a0
    if(pid < 0){
  be:	f8054ae3          	bltz	a0,52 <main+0x52>
    if(pid == 0){
  c2:	d54d                	beqz	a0,6c <main+0x6c>
    }

    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
  c4:	4501                	li	a0,0
  c6:	00000097          	auipc	ra,0x0
  ca:	316080e7          	jalr	790(ra) # 3dc <wait>
      if(wpid == pid){
  ce:	fca489e3          	beq	s1,a0,a0 <main+0xa0>
        break;
      } else if(wpid < 0){
  d2:	fe0559e3          	bgez	a0,c4 <main+0xc4>
        printf("init: wait returned an error\n");
  d6:	00001517          	auipc	a0,0x1
  da:	8ba50513          	addi	a0,a0,-1862 # 990 <malloc+0x14c>
  de:	00000097          	auipc	ra,0x0
  e2:	6ae080e7          	jalr	1710(ra) # 78c <printf>
        exit(1);
  e6:	4505                	li	a0,1
  e8:	00000097          	auipc	ra,0x0
  ec:	2ea080e7          	jalr	746(ra) # 3d2 <exit>
  f0:	64e2                	ld	s1,24(sp)
  f2:	6942                	ld	s2,16(sp)
  f4:	69a2                	ld	s3,8(sp)
  f6:	6a02                	ld	s4,0(sp)
      } else {
        // it was a parentless process; do nothing.
      }
    }
  }
  printf("init: all tests done, shutting down...\n");
  f8:	00001517          	auipc	a0,0x1
  fc:	8b850513          	addi	a0,a0,-1864 # 9b0 <malloc+0x16c>
 100:	00000097          	auipc	ra,0x0
 104:	68c080e7          	jalr	1676(ra) # 78c <printf>
  shutdown();
 108:	00000097          	auipc	ra,0x0
 10c:	3a0080e7          	jalr	928(ra) # 4a8 <shutdown>
  return 0;
}
 110:	4501                	li	a0,0
 112:	70a2                	ld	ra,40(sp)
 114:	7402                	ld	s0,32(sp)
 116:	6145                	addi	sp,sp,48
 118:	8082                	ret

000000000000011a <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 11a:	1141                	addi	sp,sp,-16
 11c:	e422                	sd	s0,8(sp)
 11e:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 120:	87aa                	mv	a5,a0
 122:	0585                	addi	a1,a1,1
 124:	0785                	addi	a5,a5,1
 126:	fff5c703          	lbu	a4,-1(a1)
 12a:	fee78fa3          	sb	a4,-1(a5)
 12e:	fb75                	bnez	a4,122 <strcpy+0x8>
    ;
  return os;
}
 130:	6422                	ld	s0,8(sp)
 132:	0141                	addi	sp,sp,16
 134:	8082                	ret

0000000000000136 <strcat>:

char*
strcat(char *s, const char *t)
{
 136:	1141                	addi	sp,sp,-16
 138:	e422                	sd	s0,8(sp)
 13a:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 13c:	00054783          	lbu	a5,0(a0)
 140:	c385                	beqz	a5,160 <strcat+0x2a>
 142:	87aa                	mv	a5,a0
    s++;
 144:	0785                	addi	a5,a5,1
  while(*s)
 146:	0007c703          	lbu	a4,0(a5)
 14a:	ff6d                	bnez	a4,144 <strcat+0xe>
  while((*s++ = *t++))
 14c:	0585                	addi	a1,a1,1
 14e:	0785                	addi	a5,a5,1
 150:	fff5c703          	lbu	a4,-1(a1)
 154:	fee78fa3          	sb	a4,-1(a5)
 158:	fb75                	bnez	a4,14c <strcat+0x16>
    ;
  return os;
}
 15a:	6422                	ld	s0,8(sp)
 15c:	0141                	addi	sp,sp,16
 15e:	8082                	ret
  while(*s)
 160:	87aa                	mv	a5,a0
 162:	b7ed                	j	14c <strcat+0x16>

0000000000000164 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 164:	1141                	addi	sp,sp,-16
 166:	e422                	sd	s0,8(sp)
 168:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 16a:	00054783          	lbu	a5,0(a0)
 16e:	cb91                	beqz	a5,182 <strcmp+0x1e>
 170:	0005c703          	lbu	a4,0(a1)
 174:	00f71763          	bne	a4,a5,182 <strcmp+0x1e>
    p++, q++;
 178:	0505                	addi	a0,a0,1
 17a:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 17c:	00054783          	lbu	a5,0(a0)
 180:	fbe5                	bnez	a5,170 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 182:	0005c503          	lbu	a0,0(a1)
}
 186:	40a7853b          	subw	a0,a5,a0
 18a:	6422                	ld	s0,8(sp)
 18c:	0141                	addi	sp,sp,16
 18e:	8082                	ret

0000000000000190 <strlen>:

uint
strlen(const char *s)
{
 190:	1141                	addi	sp,sp,-16
 192:	e422                	sd	s0,8(sp)
 194:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 196:	00054783          	lbu	a5,0(a0)
 19a:	cf91                	beqz	a5,1b6 <strlen+0x26>
 19c:	0505                	addi	a0,a0,1
 19e:	87aa                	mv	a5,a0
 1a0:	86be                	mv	a3,a5
 1a2:	0785                	addi	a5,a5,1
 1a4:	fff7c703          	lbu	a4,-1(a5)
 1a8:	ff65                	bnez	a4,1a0 <strlen+0x10>
 1aa:	40a6853b          	subw	a0,a3,a0
 1ae:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 1b0:	6422                	ld	s0,8(sp)
 1b2:	0141                	addi	sp,sp,16
 1b4:	8082                	ret
  for(n = 0; s[n]; n++)
 1b6:	4501                	li	a0,0
 1b8:	bfe5                	j	1b0 <strlen+0x20>

00000000000001ba <memset>:

void*
memset(void *dst, int c, uint n)
{
 1ba:	1141                	addi	sp,sp,-16
 1bc:	e422                	sd	s0,8(sp)
 1be:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 1c0:	ca19                	beqz	a2,1d6 <memset+0x1c>
 1c2:	87aa                	mv	a5,a0
 1c4:	1602                	slli	a2,a2,0x20
 1c6:	9201                	srli	a2,a2,0x20
 1c8:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 1cc:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 1d0:	0785                	addi	a5,a5,1
 1d2:	fee79de3          	bne	a5,a4,1cc <memset+0x12>
  }
  return dst;
}
 1d6:	6422                	ld	s0,8(sp)
 1d8:	0141                	addi	sp,sp,16
 1da:	8082                	ret

00000000000001dc <strchr>:

char*
strchr(const char *s, char c)
{
 1dc:	1141                	addi	sp,sp,-16
 1de:	e422                	sd	s0,8(sp)
 1e0:	0800                	addi	s0,sp,16
  for(; *s; s++)
 1e2:	00054783          	lbu	a5,0(a0)
 1e6:	cb99                	beqz	a5,1fc <strchr+0x20>
    if(*s == c)
 1e8:	00f58763          	beq	a1,a5,1f6 <strchr+0x1a>
  for(; *s; s++)
 1ec:	0505                	addi	a0,a0,1
 1ee:	00054783          	lbu	a5,0(a0)
 1f2:	fbfd                	bnez	a5,1e8 <strchr+0xc>
      return (char*)s;
  return 0;
 1f4:	4501                	li	a0,0
}
 1f6:	6422                	ld	s0,8(sp)
 1f8:	0141                	addi	sp,sp,16
 1fa:	8082                	ret
  return 0;
 1fc:	4501                	li	a0,0
 1fe:	bfe5                	j	1f6 <strchr+0x1a>

0000000000000200 <gets>:

char*
gets(char *buf, int max)
{
 200:	711d                	addi	sp,sp,-96
 202:	ec86                	sd	ra,88(sp)
 204:	e8a2                	sd	s0,80(sp)
 206:	e4a6                	sd	s1,72(sp)
 208:	e0ca                	sd	s2,64(sp)
 20a:	fc4e                	sd	s3,56(sp)
 20c:	f852                	sd	s4,48(sp)
 20e:	f456                	sd	s5,40(sp)
 210:	f05a                	sd	s6,32(sp)
 212:	ec5e                	sd	s7,24(sp)
 214:	e862                	sd	s8,16(sp)
 216:	1080                	addi	s0,sp,96
 218:	8baa                	mv	s7,a0
 21a:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 21c:	892a                	mv	s2,a0
 21e:	4481                	li	s1,0
    cc = read(0, &c, 1);
 220:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 224:	4b29                	li	s6,10
 226:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 228:	89a6                	mv	s3,s1
 22a:	2485                	addiw	s1,s1,1
 22c:	0344d763          	bge	s1,s4,25a <gets+0x5a>
    cc = read(0, &c, 1);
 230:	4605                	li	a2,1
 232:	85d6                	mv	a1,s5
 234:	4501                	li	a0,0
 236:	00000097          	auipc	ra,0x0
 23a:	1b6080e7          	jalr	438(ra) # 3ec <read>
    if(cc < 1)
 23e:	00a05e63          	blez	a0,25a <gets+0x5a>
    buf[i++] = c;
 242:	faf44783          	lbu	a5,-81(s0)
 246:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 24a:	01678763          	beq	a5,s6,258 <gets+0x58>
 24e:	0905                	addi	s2,s2,1
 250:	fd879ce3          	bne	a5,s8,228 <gets+0x28>
    buf[i++] = c;
 254:	89a6                	mv	s3,s1
 256:	a011                	j	25a <gets+0x5a>
 258:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 25a:	99de                	add	s3,s3,s7
 25c:	00098023          	sb	zero,0(s3)
  return buf;
}
 260:	855e                	mv	a0,s7
 262:	60e6                	ld	ra,88(sp)
 264:	6446                	ld	s0,80(sp)
 266:	64a6                	ld	s1,72(sp)
 268:	6906                	ld	s2,64(sp)
 26a:	79e2                	ld	s3,56(sp)
 26c:	7a42                	ld	s4,48(sp)
 26e:	7aa2                	ld	s5,40(sp)
 270:	7b02                	ld	s6,32(sp)
 272:	6be2                	ld	s7,24(sp)
 274:	6c42                	ld	s8,16(sp)
 276:	6125                	addi	sp,sp,96
 278:	8082                	ret

000000000000027a <stat>:

int
stat(const char *n, struct stat *st)
{
 27a:	1101                	addi	sp,sp,-32
 27c:	ec06                	sd	ra,24(sp)
 27e:	e822                	sd	s0,16(sp)
 280:	e04a                	sd	s2,0(sp)
 282:	1000                	addi	s0,sp,32
 284:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 286:	4581                	li	a1,0
 288:	00000097          	auipc	ra,0x0
 28c:	192080e7          	jalr	402(ra) # 41a <open>
  if(fd < 0)
 290:	02054663          	bltz	a0,2bc <stat+0x42>
 294:	e426                	sd	s1,8(sp)
 296:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 298:	85ca                	mv	a1,s2
 29a:	00000097          	auipc	ra,0x0
 29e:	188080e7          	jalr	392(ra) # 422 <fstat>
 2a2:	892a                	mv	s2,a0
  close(fd);
 2a4:	8526                	mv	a0,s1
 2a6:	00000097          	auipc	ra,0x0
 2aa:	15a080e7          	jalr	346(ra) # 400 <close>
  return r;
 2ae:	64a2                	ld	s1,8(sp)
}
 2b0:	854a                	mv	a0,s2
 2b2:	60e2                	ld	ra,24(sp)
 2b4:	6442                	ld	s0,16(sp)
 2b6:	6902                	ld	s2,0(sp)
 2b8:	6105                	addi	sp,sp,32
 2ba:	8082                	ret
    return -1;
 2bc:	597d                	li	s2,-1
 2be:	bfcd                	j	2b0 <stat+0x36>

00000000000002c0 <atoi>:

int
atoi(const char *s)
{
 2c0:	1141                	addi	sp,sp,-16
 2c2:	e422                	sd	s0,8(sp)
 2c4:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 2c6:	00054703          	lbu	a4,0(a0)
 2ca:	02d00793          	li	a5,45
  int neg = 1;
 2ce:	4585                	li	a1,1
  if (*s == '-') {
 2d0:	04f70363          	beq	a4,a5,316 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 2d4:	00054703          	lbu	a4,0(a0)
 2d8:	fd07079b          	addiw	a5,a4,-48
 2dc:	0ff7f793          	zext.b	a5,a5
 2e0:	46a5                	li	a3,9
 2e2:	02f6ed63          	bltu	a3,a5,31c <atoi+0x5c>
  n = 0;
 2e6:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 2e8:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 2ea:	0505                	addi	a0,a0,1
 2ec:	0026979b          	slliw	a5,a3,0x2
 2f0:	9fb5                	addw	a5,a5,a3
 2f2:	0017979b          	slliw	a5,a5,0x1
 2f6:	9fb9                	addw	a5,a5,a4
 2f8:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 2fc:	00054703          	lbu	a4,0(a0)
 300:	fd07079b          	addiw	a5,a4,-48
 304:	0ff7f793          	zext.b	a5,a5
 308:	fef671e3          	bgeu	a2,a5,2ea <atoi+0x2a>
  return n * neg;
}
 30c:	02d5853b          	mulw	a0,a1,a3
 310:	6422                	ld	s0,8(sp)
 312:	0141                	addi	sp,sp,16
 314:	8082                	ret
    s++;
 316:	0505                	addi	a0,a0,1
    neg = -1;
 318:	55fd                	li	a1,-1
 31a:	bf6d                	j	2d4 <atoi+0x14>
  n = 0;
 31c:	4681                	li	a3,0
 31e:	b7fd                	j	30c <atoi+0x4c>

0000000000000320 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 320:	1141                	addi	sp,sp,-16
 322:	e422                	sd	s0,8(sp)
 324:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 326:	02b57463          	bgeu	a0,a1,34e <memmove+0x2e>
    while(n-- > 0)
 32a:	00c05f63          	blez	a2,348 <memmove+0x28>
 32e:	1602                	slli	a2,a2,0x20
 330:	9201                	srli	a2,a2,0x20
 332:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 336:	872a                	mv	a4,a0
      *dst++ = *src++;
 338:	0585                	addi	a1,a1,1
 33a:	0705                	addi	a4,a4,1
 33c:	fff5c683          	lbu	a3,-1(a1)
 340:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 344:	fef71ae3          	bne	a4,a5,338 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 348:	6422                	ld	s0,8(sp)
 34a:	0141                	addi	sp,sp,16
 34c:	8082                	ret
    dst += n;
 34e:	00c50733          	add	a4,a0,a2
    src += n;
 352:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 354:	fec05ae3          	blez	a2,348 <memmove+0x28>
 358:	fff6079b          	addiw	a5,a2,-1
 35c:	1782                	slli	a5,a5,0x20
 35e:	9381                	srli	a5,a5,0x20
 360:	fff7c793          	not	a5,a5
 364:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 366:	15fd                	addi	a1,a1,-1
 368:	177d                	addi	a4,a4,-1
 36a:	0005c683          	lbu	a3,0(a1)
 36e:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 372:	fee79ae3          	bne	a5,a4,366 <memmove+0x46>
 376:	bfc9                	j	348 <memmove+0x28>

0000000000000378 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 378:	1141                	addi	sp,sp,-16
 37a:	e422                	sd	s0,8(sp)
 37c:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 37e:	ca05                	beqz	a2,3ae <memcmp+0x36>
 380:	fff6069b          	addiw	a3,a2,-1
 384:	1682                	slli	a3,a3,0x20
 386:	9281                	srli	a3,a3,0x20
 388:	0685                	addi	a3,a3,1
 38a:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 38c:	00054783          	lbu	a5,0(a0)
 390:	0005c703          	lbu	a4,0(a1)
 394:	00e79863          	bne	a5,a4,3a4 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 398:	0505                	addi	a0,a0,1
    p2++;
 39a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 39c:	fed518e3          	bne	a0,a3,38c <memcmp+0x14>
  }
  return 0;
 3a0:	4501                	li	a0,0
 3a2:	a019                	j	3a8 <memcmp+0x30>
      return *p1 - *p2;
 3a4:	40e7853b          	subw	a0,a5,a4
}
 3a8:	6422                	ld	s0,8(sp)
 3aa:	0141                	addi	sp,sp,16
 3ac:	8082                	ret
  return 0;
 3ae:	4501                	li	a0,0
 3b0:	bfe5                	j	3a8 <memcmp+0x30>

00000000000003b2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3b2:	1141                	addi	sp,sp,-16
 3b4:	e406                	sd	ra,8(sp)
 3b6:	e022                	sd	s0,0(sp)
 3b8:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 3ba:	00000097          	auipc	ra,0x0
 3be:	f66080e7          	jalr	-154(ra) # 320 <memmove>
}
 3c2:	60a2                	ld	ra,8(sp)
 3c4:	6402                	ld	s0,0(sp)
 3c6:	0141                	addi	sp,sp,16
 3c8:	8082                	ret

00000000000003ca <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 3ca:	4885                	li	a7,1
 ecall
 3cc:	00000073          	ecall
 ret
 3d0:	8082                	ret

00000000000003d2 <exit>:
.global exit
exit:
 li a7, SYS_exit
 3d2:	05d00893          	li	a7,93
 ecall
 3d6:	00000073          	ecall
 ret
 3da:	8082                	ret

00000000000003dc <wait>:
.global wait
wait:
 li a7, SYS_wait
 3dc:	488d                	li	a7,3
 ecall
 3de:	00000073          	ecall
 ret
 3e2:	8082                	ret

00000000000003e4 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3e4:	4891                	li	a7,4
 ecall
 3e6:	00000073          	ecall
 ret
 3ea:	8082                	ret

00000000000003ec <read>:
.global read
read:
 li a7, SYS_read
 3ec:	03f00893          	li	a7,63
 ecall
 3f0:	00000073          	ecall
 ret
 3f4:	8082                	ret

00000000000003f6 <write>:
.global write
write:
 li a7, SYS_write
 3f6:	04000893          	li	a7,64
 ecall
 3fa:	00000073          	ecall
 ret
 3fe:	8082                	ret

0000000000000400 <close>:
.global close
close:
 li a7, SYS_close
 400:	03900893          	li	a7,57
 ecall
 404:	00000073          	ecall
 ret
 408:	8082                	ret

000000000000040a <kill>:
.global kill
kill:
 li a7, SYS_kill
 40a:	4899                	li	a7,6
 ecall
 40c:	00000073          	ecall
 ret
 410:	8082                	ret

0000000000000412 <exec>:
.global exec
exec:
 li a7, SYS_exec
 412:	489d                	li	a7,7
 ecall
 414:	00000073          	ecall
 ret
 418:	8082                	ret

000000000000041a <open>:
.global open
open:
 li a7, SYS_open
 41a:	48bd                	li	a7,15
 ecall
 41c:	00000073          	ecall
 ret
 420:	8082                	ret

0000000000000422 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 422:	05000893          	li	a7,80
 ecall
 426:	00000073          	ecall
 ret
 42a:	8082                	ret

000000000000042c <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 42c:	48d1                	li	a7,20
 ecall
 42e:	00000073          	ecall
 ret
 432:	8082                	ret

0000000000000434 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 434:	48a5                	li	a7,9
 ecall
 436:	00000073          	ecall
 ret
 43a:	8082                	ret

000000000000043c <dup>:
.global dup
dup:
 li a7, SYS_dup
 43c:	48a9                	li	a7,10
 ecall
 43e:	00000073          	ecall
 ret
 442:	8082                	ret

0000000000000444 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 444:	0ac00893          	li	a7,172
 ecall
 448:	00000073          	ecall
 ret
 44c:	8082                	ret

000000000000044e <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 44e:	48b1                	li	a7,12
 ecall
 450:	00000073          	ecall
 ret
 454:	8082                	ret

0000000000000456 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 456:	48b5                	li	a7,13
 ecall
 458:	00000073          	ecall
 ret
 45c:	8082                	ret

000000000000045e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 45e:	48b9                	li	a7,14
 ecall
 460:	00000073          	ecall
 ret
 464:	8082                	ret

0000000000000466 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 466:	48d9                	li	a7,22
 ecall
 468:	00000073          	ecall
 ret
 46c:	8082                	ret

000000000000046e <dev>:
.global dev
dev:
 li a7, SYS_dev
 46e:	48dd                	li	a7,23
 ecall
 470:	00000073          	ecall
 ret
 474:	8082                	ret

0000000000000476 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 476:	48e1                	li	a7,24
 ecall
 478:	00000073          	ecall
 ret
 47c:	8082                	ret

000000000000047e <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 47e:	48c5                	li	a7,17
 ecall
 480:	00000073          	ecall
 ret
 484:	8082                	ret

0000000000000486 <remove>:
.global remove
remove:
 li a7, SYS_remove
 486:	02300893          	li	a7,35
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
 4a8:	0d200893          	li	a7,210
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <times>:
.global times
times:
 li a7, SYS_times
 4b2:	09900893          	li	a7,153
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <uname>:
.global uname
uname:
 li a7, SYS_uname
 4bc:	0a000893          	li	a7,160
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 4c6:	1101                	addi	sp,sp,-32
 4c8:	ec06                	sd	ra,24(sp)
 4ca:	e822                	sd	s0,16(sp)
 4cc:	1000                	addi	s0,sp,32
 4ce:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 4d2:	4605                	li	a2,1
 4d4:	fef40593          	addi	a1,s0,-17
 4d8:	00000097          	auipc	ra,0x0
 4dc:	f1e080e7          	jalr	-226(ra) # 3f6 <write>
}
 4e0:	60e2                	ld	ra,24(sp)
 4e2:	6442                	ld	s0,16(sp)
 4e4:	6105                	addi	sp,sp,32
 4e6:	8082                	ret

00000000000004e8 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 4e8:	7139                	addi	sp,sp,-64
 4ea:	fc06                	sd	ra,56(sp)
 4ec:	f822                	sd	s0,48(sp)
 4ee:	f426                	sd	s1,40(sp)
 4f0:	ec4e                	sd	s3,24(sp)
 4f2:	0080                	addi	s0,sp,64
 4f4:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 4f6:	c299                	beqz	a3,4fc <printint+0x14>
 4f8:	0805c963          	bltz	a1,58a <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 4fc:	2581                	sext.w	a1,a1
  neg = 0;
 4fe:	4881                	li	a7,0
  }

  i = 0;
 500:	fc040993          	addi	s3,s0,-64
  neg = 0;
 504:	86ce                	mv	a3,s3
  i = 0;
 506:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 508:	2601                	sext.w	a2,a2
 50a:	00000517          	auipc	a0,0x0
 50e:	58650513          	addi	a0,a0,1414 # a90 <digits>
 512:	883a                	mv	a6,a4
 514:	2705                	addiw	a4,a4,1
 516:	02c5f7bb          	remuw	a5,a1,a2
 51a:	1782                	slli	a5,a5,0x20
 51c:	9381                	srli	a5,a5,0x20
 51e:	97aa                	add	a5,a5,a0
 520:	0007c783          	lbu	a5,0(a5)
 524:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 528:	0005879b          	sext.w	a5,a1
 52c:	02c5d5bb          	divuw	a1,a1,a2
 530:	0685                	addi	a3,a3,1
 532:	fec7f0e3          	bgeu	a5,a2,512 <printint+0x2a>
  if(neg)
 536:	00088c63          	beqz	a7,54e <printint+0x66>
    buf[i++] = '-';
 53a:	fd070793          	addi	a5,a4,-48
 53e:	00878733          	add	a4,a5,s0
 542:	02d00793          	li	a5,45
 546:	fef70823          	sb	a5,-16(a4)
 54a:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 54e:	02e05863          	blez	a4,57e <printint+0x96>
 552:	f04a                	sd	s2,32(sp)
 554:	fc040913          	addi	s2,s0,-64
 558:	993a                	add	s2,s2,a4
 55a:	19fd                	addi	s3,s3,-1
 55c:	99ba                	add	s3,s3,a4
 55e:	377d                	addiw	a4,a4,-1
 560:	1702                	slli	a4,a4,0x20
 562:	9301                	srli	a4,a4,0x20
 564:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 568:	fff94583          	lbu	a1,-1(s2)
 56c:	8526                	mv	a0,s1
 56e:	00000097          	auipc	ra,0x0
 572:	f58080e7          	jalr	-168(ra) # 4c6 <putc>
  while(--i >= 0)
 576:	197d                	addi	s2,s2,-1
 578:	ff3918e3          	bne	s2,s3,568 <printint+0x80>
 57c:	7902                	ld	s2,32(sp)
}
 57e:	70e2                	ld	ra,56(sp)
 580:	7442                	ld	s0,48(sp)
 582:	74a2                	ld	s1,40(sp)
 584:	69e2                	ld	s3,24(sp)
 586:	6121                	addi	sp,sp,64
 588:	8082                	ret
    x = -xx;
 58a:	40b005bb          	negw	a1,a1
    neg = 1;
 58e:	4885                	li	a7,1
    x = -xx;
 590:	bf85                	j	500 <printint+0x18>

0000000000000592 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 592:	715d                	addi	sp,sp,-80
 594:	e486                	sd	ra,72(sp)
 596:	e0a2                	sd	s0,64(sp)
 598:	f84a                	sd	s2,48(sp)
 59a:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 59c:	0005c903          	lbu	s2,0(a1)
 5a0:	1a090a63          	beqz	s2,754 <vprintf+0x1c2>
 5a4:	fc26                	sd	s1,56(sp)
 5a6:	f44e                	sd	s3,40(sp)
 5a8:	f052                	sd	s4,32(sp)
 5aa:	ec56                	sd	s5,24(sp)
 5ac:	e85a                	sd	s6,16(sp)
 5ae:	e45e                	sd	s7,8(sp)
 5b0:	8aaa                	mv	s5,a0
 5b2:	8bb2                	mv	s7,a2
 5b4:	00158493          	addi	s1,a1,1
  state = 0;
 5b8:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 5ba:	02500a13          	li	s4,37
 5be:	4b55                	li	s6,21
 5c0:	a839                	j	5de <vprintf+0x4c>
        putc(fd, c);
 5c2:	85ca                	mv	a1,s2
 5c4:	8556                	mv	a0,s5
 5c6:	00000097          	auipc	ra,0x0
 5ca:	f00080e7          	jalr	-256(ra) # 4c6 <putc>
 5ce:	a019                	j	5d4 <vprintf+0x42>
    } else if(state == '%'){
 5d0:	01498d63          	beq	s3,s4,5ea <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 5d4:	0485                	addi	s1,s1,1
 5d6:	fff4c903          	lbu	s2,-1(s1)
 5da:	16090763          	beqz	s2,748 <vprintf+0x1b6>
    if(state == 0){
 5de:	fe0999e3          	bnez	s3,5d0 <vprintf+0x3e>
      if(c == '%'){
 5e2:	ff4910e3          	bne	s2,s4,5c2 <vprintf+0x30>
        state = '%';
 5e6:	89d2                	mv	s3,s4
 5e8:	b7f5                	j	5d4 <vprintf+0x42>
      if(c == 'd'){
 5ea:	13490463          	beq	s2,s4,712 <vprintf+0x180>
 5ee:	f9d9079b          	addiw	a5,s2,-99
 5f2:	0ff7f793          	zext.b	a5,a5
 5f6:	12fb6763          	bltu	s6,a5,724 <vprintf+0x192>
 5fa:	f9d9079b          	addiw	a5,s2,-99
 5fe:	0ff7f713          	zext.b	a4,a5
 602:	12eb6163          	bltu	s6,a4,724 <vprintf+0x192>
 606:	00271793          	slli	a5,a4,0x2
 60a:	00000717          	auipc	a4,0x0
 60e:	42e70713          	addi	a4,a4,1070 # a38 <malloc+0x1f4>
 612:	97ba                	add	a5,a5,a4
 614:	439c                	lw	a5,0(a5)
 616:	97ba                	add	a5,a5,a4
 618:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 61a:	008b8913          	addi	s2,s7,8
 61e:	4685                	li	a3,1
 620:	4629                	li	a2,10
 622:	000ba583          	lw	a1,0(s7)
 626:	8556                	mv	a0,s5
 628:	00000097          	auipc	ra,0x0
 62c:	ec0080e7          	jalr	-320(ra) # 4e8 <printint>
 630:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 632:	4981                	li	s3,0
 634:	b745                	j	5d4 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 636:	008b8913          	addi	s2,s7,8
 63a:	4681                	li	a3,0
 63c:	4629                	li	a2,10
 63e:	000ba583          	lw	a1,0(s7)
 642:	8556                	mv	a0,s5
 644:	00000097          	auipc	ra,0x0
 648:	ea4080e7          	jalr	-348(ra) # 4e8 <printint>
 64c:	8bca                	mv	s7,s2
      state = 0;
 64e:	4981                	li	s3,0
 650:	b751                	j	5d4 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 652:	008b8913          	addi	s2,s7,8
 656:	4681                	li	a3,0
 658:	4641                	li	a2,16
 65a:	000ba583          	lw	a1,0(s7)
 65e:	8556                	mv	a0,s5
 660:	00000097          	auipc	ra,0x0
 664:	e88080e7          	jalr	-376(ra) # 4e8 <printint>
 668:	8bca                	mv	s7,s2
      state = 0;
 66a:	4981                	li	s3,0
 66c:	b7a5                	j	5d4 <vprintf+0x42>
 66e:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 670:	008b8c13          	addi	s8,s7,8
 674:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 678:	03000593          	li	a1,48
 67c:	8556                	mv	a0,s5
 67e:	00000097          	auipc	ra,0x0
 682:	e48080e7          	jalr	-440(ra) # 4c6 <putc>
  putc(fd, 'x');
 686:	07800593          	li	a1,120
 68a:	8556                	mv	a0,s5
 68c:	00000097          	auipc	ra,0x0
 690:	e3a080e7          	jalr	-454(ra) # 4c6 <putc>
 694:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 696:	00000b97          	auipc	s7,0x0
 69a:	3fab8b93          	addi	s7,s7,1018 # a90 <digits>
 69e:	03c9d793          	srli	a5,s3,0x3c
 6a2:	97de                	add	a5,a5,s7
 6a4:	0007c583          	lbu	a1,0(a5)
 6a8:	8556                	mv	a0,s5
 6aa:	00000097          	auipc	ra,0x0
 6ae:	e1c080e7          	jalr	-484(ra) # 4c6 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 6b2:	0992                	slli	s3,s3,0x4
 6b4:	397d                	addiw	s2,s2,-1
 6b6:	fe0914e3          	bnez	s2,69e <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 6ba:	8be2                	mv	s7,s8
      state = 0;
 6bc:	4981                	li	s3,0
 6be:	6c02                	ld	s8,0(sp)
 6c0:	bf11                	j	5d4 <vprintf+0x42>
        s = va_arg(ap, char*);
 6c2:	008b8993          	addi	s3,s7,8
 6c6:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 6ca:	02090163          	beqz	s2,6ec <vprintf+0x15a>
        while(*s != 0){
 6ce:	00094583          	lbu	a1,0(s2)
 6d2:	c9a5                	beqz	a1,742 <vprintf+0x1b0>
          putc(fd, *s);
 6d4:	8556                	mv	a0,s5
 6d6:	00000097          	auipc	ra,0x0
 6da:	df0080e7          	jalr	-528(ra) # 4c6 <putc>
          s++;
 6de:	0905                	addi	s2,s2,1
        while(*s != 0){
 6e0:	00094583          	lbu	a1,0(s2)
 6e4:	f9e5                	bnez	a1,6d4 <vprintf+0x142>
        s = va_arg(ap, char*);
 6e6:	8bce                	mv	s7,s3
      state = 0;
 6e8:	4981                	li	s3,0
 6ea:	b5ed                	j	5d4 <vprintf+0x42>
          s = "(null)";
 6ec:	00000917          	auipc	s2,0x0
 6f0:	34490913          	addi	s2,s2,836 # a30 <malloc+0x1ec>
        while(*s != 0){
 6f4:	02800593          	li	a1,40
 6f8:	bff1                	j	6d4 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 6fa:	008b8913          	addi	s2,s7,8
 6fe:	000bc583          	lbu	a1,0(s7)
 702:	8556                	mv	a0,s5
 704:	00000097          	auipc	ra,0x0
 708:	dc2080e7          	jalr	-574(ra) # 4c6 <putc>
 70c:	8bca                	mv	s7,s2
      state = 0;
 70e:	4981                	li	s3,0
 710:	b5d1                	j	5d4 <vprintf+0x42>
        putc(fd, c);
 712:	02500593          	li	a1,37
 716:	8556                	mv	a0,s5
 718:	00000097          	auipc	ra,0x0
 71c:	dae080e7          	jalr	-594(ra) # 4c6 <putc>
      state = 0;
 720:	4981                	li	s3,0
 722:	bd4d                	j	5d4 <vprintf+0x42>
        putc(fd, '%');
 724:	02500593          	li	a1,37
 728:	8556                	mv	a0,s5
 72a:	00000097          	auipc	ra,0x0
 72e:	d9c080e7          	jalr	-612(ra) # 4c6 <putc>
        putc(fd, c);
 732:	85ca                	mv	a1,s2
 734:	8556                	mv	a0,s5
 736:	00000097          	auipc	ra,0x0
 73a:	d90080e7          	jalr	-624(ra) # 4c6 <putc>
      state = 0;
 73e:	4981                	li	s3,0
 740:	bd51                	j	5d4 <vprintf+0x42>
        s = va_arg(ap, char*);
 742:	8bce                	mv	s7,s3
      state = 0;
 744:	4981                	li	s3,0
 746:	b579                	j	5d4 <vprintf+0x42>
 748:	74e2                	ld	s1,56(sp)
 74a:	79a2                	ld	s3,40(sp)
 74c:	7a02                	ld	s4,32(sp)
 74e:	6ae2                	ld	s5,24(sp)
 750:	6b42                	ld	s6,16(sp)
 752:	6ba2                	ld	s7,8(sp)
    }
  }
}
 754:	60a6                	ld	ra,72(sp)
 756:	6406                	ld	s0,64(sp)
 758:	7942                	ld	s2,48(sp)
 75a:	6161                	addi	sp,sp,80
 75c:	8082                	ret

000000000000075e <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 75e:	715d                	addi	sp,sp,-80
 760:	ec06                	sd	ra,24(sp)
 762:	e822                	sd	s0,16(sp)
 764:	1000                	addi	s0,sp,32
 766:	e010                	sd	a2,0(s0)
 768:	e414                	sd	a3,8(s0)
 76a:	e818                	sd	a4,16(s0)
 76c:	ec1c                	sd	a5,24(s0)
 76e:	03043023          	sd	a6,32(s0)
 772:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 776:	8622                	mv	a2,s0
 778:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 77c:	00000097          	auipc	ra,0x0
 780:	e16080e7          	jalr	-490(ra) # 592 <vprintf>
}
 784:	60e2                	ld	ra,24(sp)
 786:	6442                	ld	s0,16(sp)
 788:	6161                	addi	sp,sp,80
 78a:	8082                	ret

000000000000078c <printf>:

void
printf(const char *fmt, ...)
{
 78c:	711d                	addi	sp,sp,-96
 78e:	ec06                	sd	ra,24(sp)
 790:	e822                	sd	s0,16(sp)
 792:	1000                	addi	s0,sp,32
 794:	e40c                	sd	a1,8(s0)
 796:	e810                	sd	a2,16(s0)
 798:	ec14                	sd	a3,24(s0)
 79a:	f018                	sd	a4,32(s0)
 79c:	f41c                	sd	a5,40(s0)
 79e:	03043823          	sd	a6,48(s0)
 7a2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 7a6:	00840613          	addi	a2,s0,8
 7aa:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 7ae:	85aa                	mv	a1,a0
 7b0:	4505                	li	a0,1
 7b2:	00000097          	auipc	ra,0x0
 7b6:	de0080e7          	jalr	-544(ra) # 592 <vprintf>
}
 7ba:	60e2                	ld	ra,24(sp)
 7bc:	6442                	ld	s0,16(sp)
 7be:	6125                	addi	sp,sp,96
 7c0:	8082                	ret

00000000000007c2 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 7c2:	1141                	addi	sp,sp,-16
 7c4:	e422                	sd	s0,8(sp)
 7c6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 7c8:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7cc:	00000797          	auipc	a5,0x0
 7d0:	73c7b783          	ld	a5,1852(a5) # f08 <freep>
 7d4:	a02d                	j	7fe <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 7d6:	4618                	lw	a4,8(a2)
 7d8:	9f2d                	addw	a4,a4,a1
 7da:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 7de:	6398                	ld	a4,0(a5)
 7e0:	6310                	ld	a2,0(a4)
 7e2:	a83d                	j	820 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 7e4:	ff852703          	lw	a4,-8(a0)
 7e8:	9f31                	addw	a4,a4,a2
 7ea:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 7ec:	ff053683          	ld	a3,-16(a0)
 7f0:	a091                	j	834 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 7f2:	6398                	ld	a4,0(a5)
 7f4:	00e7e463          	bltu	a5,a4,7fc <free+0x3a>
 7f8:	00e6ea63          	bltu	a3,a4,80c <free+0x4a>
{
 7fc:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 7fe:	fed7fae3          	bgeu	a5,a3,7f2 <free+0x30>
 802:	6398                	ld	a4,0(a5)
 804:	00e6e463          	bltu	a3,a4,80c <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 808:	fee7eae3          	bltu	a5,a4,7fc <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 80c:	ff852583          	lw	a1,-8(a0)
 810:	6390                	ld	a2,0(a5)
 812:	02059813          	slli	a6,a1,0x20
 816:	01c85713          	srli	a4,a6,0x1c
 81a:	9736                	add	a4,a4,a3
 81c:	fae60de3          	beq	a2,a4,7d6 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 820:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 824:	4790                	lw	a2,8(a5)
 826:	02061593          	slli	a1,a2,0x20
 82a:	01c5d713          	srli	a4,a1,0x1c
 82e:	973e                	add	a4,a4,a5
 830:	fae68ae3          	beq	a3,a4,7e4 <free+0x22>
    p->s.ptr = bp->s.ptr;
 834:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 836:	00000717          	auipc	a4,0x0
 83a:	6cf73923          	sd	a5,1746(a4) # f08 <freep>
}
 83e:	6422                	ld	s0,8(sp)
 840:	0141                	addi	sp,sp,16
 842:	8082                	ret

0000000000000844 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 844:	7139                	addi	sp,sp,-64
 846:	fc06                	sd	ra,56(sp)
 848:	f822                	sd	s0,48(sp)
 84a:	f426                	sd	s1,40(sp)
 84c:	ec4e                	sd	s3,24(sp)
 84e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 850:	02051493          	slli	s1,a0,0x20
 854:	9081                	srli	s1,s1,0x20
 856:	04bd                	addi	s1,s1,15
 858:	8091                	srli	s1,s1,0x4
 85a:	0014899b          	addiw	s3,s1,1
 85e:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 860:	00000517          	auipc	a0,0x0
 864:	6a853503          	ld	a0,1704(a0) # f08 <freep>
 868:	c915                	beqz	a0,89c <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 86a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 86c:	4798                	lw	a4,8(a5)
 86e:	08977f63          	bgeu	a4,s1,90c <malloc+0xc8>
 872:	f04a                	sd	s2,32(sp)
 874:	e852                	sd	s4,16(sp)
 876:	e456                	sd	s5,8(sp)
 878:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 87a:	8a4e                	mv	s4,s3
 87c:	0009871b          	sext.w	a4,s3
 880:	6685                	lui	a3,0x1
 882:	00d77363          	bgeu	a4,a3,888 <malloc+0x44>
 886:	6a05                	lui	s4,0x1
 888:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 88c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 890:	00000917          	auipc	s2,0x0
 894:	67890913          	addi	s2,s2,1656 # f08 <freep>
  if(p == (char*)-1)
 898:	5afd                	li	s5,-1
 89a:	a099                	j	8e0 <malloc+0x9c>
 89c:	f04a                	sd	s2,32(sp)
 89e:	e852                	sd	s4,16(sp)
 8a0:	e456                	sd	s5,8(sp)
 8a2:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 8a4:	00000717          	auipc	a4,0x0
 8a8:	66470713          	addi	a4,a4,1636 # f08 <freep>
 8ac:	00000797          	auipc	a5,0x0
 8b0:	66478793          	addi	a5,a5,1636 # f10 <base>
 8b4:	e31c                	sd	a5,0(a4)
 8b6:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 8b8:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 8bc:	bf7d                	j	87a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 8be:	6398                	ld	a4,0(a5)
 8c0:	e118                	sd	a4,0(a0)
 8c2:	a08d                	j	924 <malloc+0xe0>
  hp->s.size = nu;
 8c4:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 8c8:	0541                	addi	a0,a0,16
 8ca:	00000097          	auipc	ra,0x0
 8ce:	ef8080e7          	jalr	-264(ra) # 7c2 <free>
  return freep;
 8d2:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 8d6:	c13d                	beqz	a0,93c <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8d8:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8da:	4798                	lw	a4,8(a5)
 8dc:	02977463          	bgeu	a4,s1,904 <malloc+0xc0>
    if(p == freep)
 8e0:	00093703          	ld	a4,0(s2)
 8e4:	853e                	mv	a0,a5
 8e6:	fef719e3          	bne	a4,a5,8d8 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 8ea:	8552                	mv	a0,s4
 8ec:	00000097          	auipc	ra,0x0
 8f0:	b62080e7          	jalr	-1182(ra) # 44e <sbrk>
  if(p == (char*)-1)
 8f4:	fd5518e3          	bne	a0,s5,8c4 <malloc+0x80>
        return 0;
 8f8:	4501                	li	a0,0
 8fa:	7902                	ld	s2,32(sp)
 8fc:	6a42                	ld	s4,16(sp)
 8fe:	6aa2                	ld	s5,8(sp)
 900:	6b02                	ld	s6,0(sp)
 902:	a03d                	j	930 <malloc+0xec>
 904:	7902                	ld	s2,32(sp)
 906:	6a42                	ld	s4,16(sp)
 908:	6aa2                	ld	s5,8(sp)
 90a:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 90c:	fae489e3          	beq	s1,a4,8be <malloc+0x7a>
        p->s.size -= nunits;
 910:	4137073b          	subw	a4,a4,s3
 914:	c798                	sw	a4,8(a5)
        p += p->s.size;
 916:	02071693          	slli	a3,a4,0x20
 91a:	01c6d713          	srli	a4,a3,0x1c
 91e:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 920:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 924:	00000717          	auipc	a4,0x0
 928:	5ea73223          	sd	a0,1508(a4) # f08 <freep>
      return (void*)(p + 1);
 92c:	01078513          	addi	a0,a5,16
  }
}
 930:	70e2                	ld	ra,56(sp)
 932:	7442                	ld	s0,48(sp)
 934:	74a2                	ld	s1,40(sp)
 936:	69e2                	ld	s3,24(sp)
 938:	6121                	addi	sp,sp,64
 93a:	8082                	ret
 93c:	7902                	ld	s2,32(sp)
 93e:	6a42                	ld	s4,16(sp)
 940:	6aa2                	ld	s5,8(sp)
 942:	6b02                	ld	s6,0(sp)
 944:	b7f5                	j	930 <malloc+0xec>
