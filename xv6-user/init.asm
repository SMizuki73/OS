
xv6-user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

#else

int
main(void)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	e052                	sd	s4,0(sp)
   e:	1800                	addi	s0,sp,48

  // if(open("console", O_RDWR) < 0){
  //   mknod("console", CONSOLE, 0);
  //   open("console", O_RDWR);
  // }
  dev(O_RDWR, CONSOLE, 0);
  10:	4601                	li	a2,0
  12:	4585                	li	a1,1
  14:	4509                	li	a0,2
  16:	00000097          	auipc	ra,0x0
  1a:	47a080e7          	jalr	1146(ra) # 490 <dev>
  dup(0);  // stdout
  1e:	4501                	li	a0,0
  20:	00000097          	auipc	ra,0x0
  24:	42c080e7          	jalr	1068(ra) # 44c <dup>
  dup(0);  // stderr
  28:	4501                	li	a0,0
  2a:	00000097          	auipc	ra,0x0
  2e:	422080e7          	jalr	1058(ra) # 44c <dup>

  for(int i = 0; i < counts; i++){
  32:	00001797          	auipc	a5,0x1
  36:	b0e7a783          	lw	a5,-1266(a5) # b40 <counts>
  3a:	0af05b63          	blez	a5,f0 <main+0xf0>
  3e:	4901                	li	s2,0
    printf("init: starting sh\n");
  40:	00001a17          	auipc	s4,0x1
  44:	950a0a13          	addi	s4,s4,-1712 # 990 <malloc+0xf0>
  for(int i = 0; i < counts; i++){
  48:	00001997          	auipc	s3,0x1
  4c:	af898993          	addi	s3,s3,-1288 # b40 <counts>
  50:	a8a9                	j	aa <main+0xaa>
    pid = fork();
    if(pid < 0){
      printf("init: fork failed\n");
  52:	00001517          	auipc	a0,0x1
  56:	95650513          	addi	a0,a0,-1706 # 9a8 <malloc+0x108>
  5a:	00000097          	auipc	ra,0x0
  5e:	78e080e7          	jalr	1934(ra) # 7e8 <printf>
      exit(1);
  62:	4505                	li	a0,1
  64:	00000097          	auipc	ra,0x0
  68:	370080e7          	jalr	880(ra) # 3d4 <exit>
    }
    if(pid == 0){
      exec(tests[i], argv);
  6c:	00001597          	auipc	a1,0x1
  70:	adc58593          	addi	a1,a1,-1316 # b48 <argv>
  74:	00391493          	slli	s1,s2,0x3
  78:	94ae                	add	s1,s1,a1
  7a:	6888                	ld	a0,16(s1)
  7c:	00000097          	auipc	ra,0x0
  80:	39e080e7          	jalr	926(ra) # 41a <exec>
      printf("init: exec %s failed\n", tests[i]);
  84:	688c                	ld	a1,16(s1)
  86:	00001517          	auipc	a0,0x1
  8a:	93a50513          	addi	a0,a0,-1734 # 9c0 <malloc+0x120>
  8e:	00000097          	auipc	ra,0x0
  92:	75a080e7          	jalr	1882(ra) # 7e8 <printf>
      exit(1);
  96:	4505                	li	a0,1
  98:	00000097          	auipc	ra,0x0
  9c:	33c080e7          	jalr	828(ra) # 3d4 <exit>
  for(int i = 0; i < counts; i++){
  a0:	2905                	addiw	s2,s2,1
  a2:	0009a783          	lw	a5,0(s3)
  a6:	04f95563          	bge	s2,a5,f0 <main+0xf0>
    printf("init: starting sh\n");
  aa:	8552                	mv	a0,s4
  ac:	00000097          	auipc	ra,0x0
  b0:	73c080e7          	jalr	1852(ra) # 7e8 <printf>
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
  ca:	318080e7          	jalr	792(ra) # 3de <wait>
      if(wpid == pid){
  ce:	fca489e3          	beq	s1,a0,a0 <main+0xa0>
        break;
      } else if(wpid < 0){
  d2:	fe0559e3          	bgez	a0,c4 <main+0xc4>
        printf("init: wait returned an error\n");
  d6:	00001517          	auipc	a0,0x1
  da:	90250513          	addi	a0,a0,-1790 # 9d8 <malloc+0x138>
  de:	00000097          	auipc	ra,0x0
  e2:	70a080e7          	jalr	1802(ra) # 7e8 <printf>
        exit(1);
  e6:	4505                	li	a0,1
  e8:	00000097          	auipc	ra,0x0
  ec:	2ec080e7          	jalr	748(ra) # 3d4 <exit>
      } else {
        // it was a parentless process; do nothing.
      }
    }
  }
  printf("init: all tests done, shutting down...\n");
  f0:	00001517          	auipc	a0,0x1
  f4:	90850513          	addi	a0,a0,-1784 # 9f8 <malloc+0x158>
  f8:	00000097          	auipc	ra,0x0
  fc:	6f0080e7          	jalr	1776(ra) # 7e8 <printf>
  shutdown();
 100:	00000097          	auipc	ra,0x0
 104:	3d4080e7          	jalr	980(ra) # 4d4 <shutdown>
  return 0;
}
 108:	4501                	li	a0,0
 10a:	70a2                	ld	ra,40(sp)
 10c:	7402                	ld	s0,32(sp)
 10e:	64e2                	ld	s1,24(sp)
 110:	6942                	ld	s2,16(sp)
 112:	69a2                	ld	s3,8(sp)
 114:	6a02                	ld	s4,0(sp)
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
 1a0:	4685                	li	a3,1
 1a2:	9e89                	subw	a3,a3,a0
 1a4:	00f6853b          	addw	a0,a3,a5
 1a8:	0785                	addi	a5,a5,1
 1aa:	fff7c703          	lbu	a4,-1(a5)
 1ae:	fb7d                	bnez	a4,1a4 <strlen+0x14>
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
 23a:	1bc080e7          	jalr	444(ra) # 3f2 <read>
    if(cc < 1)
 23e:	00a05e63          	blez	a0,25a <gets+0x5a>
    buf[i++] = c;
 242:	faf44783          	lbu	a5,-81(s0)
 246:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 24a:	01678763          	beq	a5,s6,258 <gets+0x58>
 24e:	0905                	addi	s2,s2,1
 250:	fd879ce3          	bne	a5,s8,228 <gets+0x28>
  for(i=0; i+1 < max; ){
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
 280:	e426                	sd	s1,8(sp)
 282:	e04a                	sd	s2,0(sp)
 284:	1000                	addi	s0,sp,32
 286:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 288:	4581                	li	a1,0
 28a:	00000097          	auipc	ra,0x0
 28e:	19a080e7          	jalr	410(ra) # 424 <open>
  if(fd < 0)
 292:	02054563          	bltz	a0,2bc <stat+0x42>
 296:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 298:	85ca                	mv	a1,s2
 29a:	00000097          	auipc	ra,0x0
 29e:	194080e7          	jalr	404(ra) # 42e <fstat>
 2a2:	892a                	mv	s2,a0
  close(fd);
 2a4:	8526                	mv	a0,s1
 2a6:	00000097          	auipc	ra,0x0
 2aa:	160080e7          	jalr	352(ra) # 406 <close>
  return r;
}
 2ae:	854a                	mv	a0,s2
 2b0:	60e2                	ld	ra,24(sp)
 2b2:	6442                	ld	s0,16(sp)
 2b4:	64a2                	ld	s1,8(sp)
 2b6:	6902                	ld	s2,0(sp)
 2b8:	6105                	addi	sp,sp,32
 2ba:	8082                	ret
    return -1;
 2bc:	597d                	li	s2,-1
 2be:	bfc5                	j	2ae <stat+0x34>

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
 344:	fee79ae3          	bne	a5,a4,338 <memmove+0x18>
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
 3ca:	1f500893          	li	a7,501
 ecall
 3ce:	00000073          	ecall
 ret
 3d2:	8082                	ret

00000000000003d4 <exit>:
.global exit
exit:
 li a7, SYS_exit
 3d4:	05d00893          	li	a7,93
 ecall
 3d8:	00000073          	ecall
 ret
 3dc:	8082                	ret

00000000000003de <wait>:
.global wait
wait:
 li a7, SYS_wait
 3de:	1f600893          	li	a7,502
 ecall
 3e2:	00000073          	ecall
 ret
 3e6:	8082                	ret

00000000000003e8 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3e8:	03b00893          	li	a7,59
 ecall
 3ec:	00000073          	ecall
 ret
 3f0:	8082                	ret

00000000000003f2 <read>:
.global read
read:
 li a7, SYS_read
 3f2:	03f00893          	li	a7,63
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
 406:	03900893          	li	a7,57
 ecall
 40a:	00000073          	ecall
 ret
 40e:	8082                	ret

0000000000000410 <kill>:
.global kill
kill:
 li a7, SYS_kill
 410:	1f700893          	li	a7,503
 ecall
 414:	00000073          	ecall
 ret
 418:	8082                	ret

000000000000041a <exec>:
.global exec
exec:
 li a7, SYS_exec
 41a:	0dd00893          	li	a7,221
 ecall
 41e:	00000073          	ecall
 ret
 422:	8082                	ret

0000000000000424 <open>:
.global open
open:
 li a7, SYS_open
 424:	1fb00893          	li	a7,507
 ecall
 428:	00000073          	ecall
 ret
 42c:	8082                	ret

000000000000042e <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 42e:	05000893          	li	a7,80
 ecall
 432:	00000073          	ecall
 ret
 436:	8082                	ret

0000000000000438 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 438:	1fc00893          	li	a7,508
 ecall
 43c:	00000073          	ecall
 ret
 440:	8082                	ret

0000000000000442 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 442:	03100893          	li	a7,49
 ecall
 446:	00000073          	ecall
 ret
 44a:	8082                	ret

000000000000044c <dup>:
.global dup
dup:
 li a7, SYS_dup
 44c:	48dd                	li	a7,23
 ecall
 44e:	00000073          	ecall
 ret
 452:	8082                	ret

0000000000000454 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 454:	02100893          	li	a7,33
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

00000000000004f2 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 4f2:	19000893          	li	a7,400
 ecall
 4f6:	00000073          	ecall
 ret
 4fa:	8082                	ret

00000000000004fc <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 4fc:	19100893          	li	a7,401
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 506:	19200893          	li	a7,402
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 510:	1101                	addi	sp,sp,-32
 512:	ec06                	sd	ra,24(sp)
 514:	e822                	sd	s0,16(sp)
 516:	1000                	addi	s0,sp,32
 518:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 51c:	4605                	li	a2,1
 51e:	fef40593          	addi	a1,s0,-17
 522:	00000097          	auipc	ra,0x0
 526:	eda080e7          	jalr	-294(ra) # 3fc <write>
}
 52a:	60e2                	ld	ra,24(sp)
 52c:	6442                	ld	s0,16(sp)
 52e:	6105                	addi	sp,sp,32
 530:	8082                	ret

0000000000000532 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 532:	7139                	addi	sp,sp,-64
 534:	fc06                	sd	ra,56(sp)
 536:	f822                	sd	s0,48(sp)
 538:	f426                	sd	s1,40(sp)
 53a:	f04a                	sd	s2,32(sp)
 53c:	ec4e                	sd	s3,24(sp)
 53e:	0080                	addi	s0,sp,64
 540:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 542:	c299                	beqz	a3,548 <printint+0x16>
 544:	0805c863          	bltz	a1,5d4 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 548:	2581                	sext.w	a1,a1
  neg = 0;
 54a:	4881                	li	a7,0
  }

  i = 0;
 54c:	fc040993          	addi	s3,s0,-64
  neg = 0;
 550:	86ce                	mv	a3,s3
  i = 0;
 552:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 554:	2601                	sext.w	a2,a2
 556:	00000517          	auipc	a0,0x0
 55a:	5d250513          	addi	a0,a0,1490 # b28 <digits>
 55e:	883a                	mv	a6,a4
 560:	2705                	addiw	a4,a4,1
 562:	02c5f7bb          	remuw	a5,a1,a2
 566:	1782                	slli	a5,a5,0x20
 568:	9381                	srli	a5,a5,0x20
 56a:	97aa                	add	a5,a5,a0
 56c:	0007c783          	lbu	a5,0(a5)
 570:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 574:	0005879b          	sext.w	a5,a1
 578:	02c5d5bb          	divuw	a1,a1,a2
 57c:	0685                	addi	a3,a3,1
 57e:	fec7f0e3          	bgeu	a5,a2,55e <printint+0x2c>
  if(neg)
 582:	00088c63          	beqz	a7,59a <printint+0x68>
    buf[i++] = '-';
 586:	fd070793          	addi	a5,a4,-48
 58a:	00878733          	add	a4,a5,s0
 58e:	02d00793          	li	a5,45
 592:	fef70823          	sb	a5,-16(a4)
 596:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 59a:	02e05663          	blez	a4,5c6 <printint+0x94>
 59e:	fc040913          	addi	s2,s0,-64
 5a2:	993a                	add	s2,s2,a4
 5a4:	19fd                	addi	s3,s3,-1
 5a6:	99ba                	add	s3,s3,a4
 5a8:	377d                	addiw	a4,a4,-1
 5aa:	1702                	slli	a4,a4,0x20
 5ac:	9301                	srli	a4,a4,0x20
 5ae:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5b2:	fff94583          	lbu	a1,-1(s2)
 5b6:	8526                	mv	a0,s1
 5b8:	00000097          	auipc	ra,0x0
 5bc:	f58080e7          	jalr	-168(ra) # 510 <putc>
  while(--i >= 0)
 5c0:	197d                	addi	s2,s2,-1
 5c2:	ff3918e3          	bne	s2,s3,5b2 <printint+0x80>
}
 5c6:	70e2                	ld	ra,56(sp)
 5c8:	7442                	ld	s0,48(sp)
 5ca:	74a2                	ld	s1,40(sp)
 5cc:	7902                	ld	s2,32(sp)
 5ce:	69e2                	ld	s3,24(sp)
 5d0:	6121                	addi	sp,sp,64
 5d2:	8082                	ret
    x = -xx;
 5d4:	40b005bb          	negw	a1,a1
    neg = 1;
 5d8:	4885                	li	a7,1
    x = -xx;
 5da:	bf8d                	j	54c <printint+0x1a>

00000000000005dc <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 5dc:	7119                	addi	sp,sp,-128
 5de:	fc86                	sd	ra,120(sp)
 5e0:	f8a2                	sd	s0,112(sp)
 5e2:	f4a6                	sd	s1,104(sp)
 5e4:	f0ca                	sd	s2,96(sp)
 5e6:	ecce                	sd	s3,88(sp)
 5e8:	e8d2                	sd	s4,80(sp)
 5ea:	e4d6                	sd	s5,72(sp)
 5ec:	e0da                	sd	s6,64(sp)
 5ee:	fc5e                	sd	s7,56(sp)
 5f0:	f862                	sd	s8,48(sp)
 5f2:	f466                	sd	s9,40(sp)
 5f4:	f06a                	sd	s10,32(sp)
 5f6:	ec6e                	sd	s11,24(sp)
 5f8:	0100                	addi	s0,sp,128
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 5fa:	0005c903          	lbu	s2,0(a1)
 5fe:	18090f63          	beqz	s2,79c <vprintf+0x1c0>
 602:	8aaa                	mv	s5,a0
 604:	8b32                	mv	s6,a2
 606:	00158493          	addi	s1,a1,1
  state = 0;
 60a:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 60c:	02500a13          	li	s4,37
 610:	4c55                	li	s8,21
 612:	00000c97          	auipc	s9,0x0
 616:	4bec8c93          	addi	s9,s9,1214 # ad0 <malloc+0x230>
        printptr(fd, va_arg(ap, uint64));
      } else if(c == 's'){
        s = va_arg(ap, char*);
        if(s == 0)
          s = "(null)";
        while(*s != 0){
 61a:	02800d93          	li	s11,40
  putc(fd, 'x');
 61e:	4d41                	li	s10,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 620:	00000b97          	auipc	s7,0x0
 624:	508b8b93          	addi	s7,s7,1288 # b28 <digits>
 628:	a839                	j	646 <vprintf+0x6a>
        putc(fd, c);
 62a:	85ca                	mv	a1,s2
 62c:	8556                	mv	a0,s5
 62e:	00000097          	auipc	ra,0x0
 632:	ee2080e7          	jalr	-286(ra) # 510 <putc>
 636:	a019                	j	63c <vprintf+0x60>
    } else if(state == '%'){
 638:	01498d63          	beq	s3,s4,652 <vprintf+0x76>
  for(i = 0; fmt[i]; i++){
 63c:	0485                	addi	s1,s1,1
 63e:	fff4c903          	lbu	s2,-1(s1)
 642:	14090d63          	beqz	s2,79c <vprintf+0x1c0>
    if(state == 0){
 646:	fe0999e3          	bnez	s3,638 <vprintf+0x5c>
      if(c == '%'){
 64a:	ff4910e3          	bne	s2,s4,62a <vprintf+0x4e>
        state = '%';
 64e:	89d2                	mv	s3,s4
 650:	b7f5                	j	63c <vprintf+0x60>
      if(c == 'd'){
 652:	11490c63          	beq	s2,s4,76a <vprintf+0x18e>
 656:	f9d9079b          	addiw	a5,s2,-99
 65a:	0ff7f793          	zext.b	a5,a5
 65e:	10fc6e63          	bltu	s8,a5,77a <vprintf+0x19e>
 662:	f9d9079b          	addiw	a5,s2,-99
 666:	0ff7f713          	zext.b	a4,a5
 66a:	10ec6863          	bltu	s8,a4,77a <vprintf+0x19e>
 66e:	00271793          	slli	a5,a4,0x2
 672:	97e6                	add	a5,a5,s9
 674:	439c                	lw	a5,0(a5)
 676:	97e6                	add	a5,a5,s9
 678:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 67a:	008b0913          	addi	s2,s6,8
 67e:	4685                	li	a3,1
 680:	4629                	li	a2,10
 682:	000b2583          	lw	a1,0(s6)
 686:	8556                	mv	a0,s5
 688:	00000097          	auipc	ra,0x0
 68c:	eaa080e7          	jalr	-342(ra) # 532 <printint>
 690:	8b4a                	mv	s6,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 692:	4981                	li	s3,0
 694:	b765                	j	63c <vprintf+0x60>
        printint(fd, va_arg(ap, uint64), 10, 0);
 696:	008b0913          	addi	s2,s6,8
 69a:	4681                	li	a3,0
 69c:	4629                	li	a2,10
 69e:	000b2583          	lw	a1,0(s6)
 6a2:	8556                	mv	a0,s5
 6a4:	00000097          	auipc	ra,0x0
 6a8:	e8e080e7          	jalr	-370(ra) # 532 <printint>
 6ac:	8b4a                	mv	s6,s2
      state = 0;
 6ae:	4981                	li	s3,0
 6b0:	b771                	j	63c <vprintf+0x60>
        printint(fd, va_arg(ap, int), 16, 0);
 6b2:	008b0913          	addi	s2,s6,8
 6b6:	4681                	li	a3,0
 6b8:	866a                	mv	a2,s10
 6ba:	000b2583          	lw	a1,0(s6)
 6be:	8556                	mv	a0,s5
 6c0:	00000097          	auipc	ra,0x0
 6c4:	e72080e7          	jalr	-398(ra) # 532 <printint>
 6c8:	8b4a                	mv	s6,s2
      state = 0;
 6ca:	4981                	li	s3,0
 6cc:	bf85                	j	63c <vprintf+0x60>
        printptr(fd, va_arg(ap, uint64));
 6ce:	008b0793          	addi	a5,s6,8
 6d2:	f8f43423          	sd	a5,-120(s0)
 6d6:	000b3983          	ld	s3,0(s6)
  putc(fd, '0');
 6da:	03000593          	li	a1,48
 6de:	8556                	mv	a0,s5
 6e0:	00000097          	auipc	ra,0x0
 6e4:	e30080e7          	jalr	-464(ra) # 510 <putc>
  putc(fd, 'x');
 6e8:	07800593          	li	a1,120
 6ec:	8556                	mv	a0,s5
 6ee:	00000097          	auipc	ra,0x0
 6f2:	e22080e7          	jalr	-478(ra) # 510 <putc>
 6f6:	896a                	mv	s2,s10
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6f8:	03c9d793          	srli	a5,s3,0x3c
 6fc:	97de                	add	a5,a5,s7
 6fe:	0007c583          	lbu	a1,0(a5)
 702:	8556                	mv	a0,s5
 704:	00000097          	auipc	ra,0x0
 708:	e0c080e7          	jalr	-500(ra) # 510 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 70c:	0992                	slli	s3,s3,0x4
 70e:	397d                	addiw	s2,s2,-1
 710:	fe0914e3          	bnez	s2,6f8 <vprintf+0x11c>
        printptr(fd, va_arg(ap, uint64));
 714:	f8843b03          	ld	s6,-120(s0)
      state = 0;
 718:	4981                	li	s3,0
 71a:	b70d                	j	63c <vprintf+0x60>
        s = va_arg(ap, char*);
 71c:	008b0913          	addi	s2,s6,8
 720:	000b3983          	ld	s3,0(s6)
        if(s == 0)
 724:	02098163          	beqz	s3,746 <vprintf+0x16a>
        while(*s != 0){
 728:	0009c583          	lbu	a1,0(s3)
 72c:	c5ad                	beqz	a1,796 <vprintf+0x1ba>
          putc(fd, *s);
 72e:	8556                	mv	a0,s5
 730:	00000097          	auipc	ra,0x0
 734:	de0080e7          	jalr	-544(ra) # 510 <putc>
          s++;
 738:	0985                	addi	s3,s3,1
        while(*s != 0){
 73a:	0009c583          	lbu	a1,0(s3)
 73e:	f9e5                	bnez	a1,72e <vprintf+0x152>
        s = va_arg(ap, char*);
 740:	8b4a                	mv	s6,s2
      state = 0;
 742:	4981                	li	s3,0
 744:	bde5                	j	63c <vprintf+0x60>
          s = "(null)";
 746:	00000997          	auipc	s3,0x0
 74a:	38298993          	addi	s3,s3,898 # ac8 <malloc+0x228>
        while(*s != 0){
 74e:	85ee                	mv	a1,s11
 750:	bff9                	j	72e <vprintf+0x152>
        putc(fd, va_arg(ap, uint));
 752:	008b0913          	addi	s2,s6,8
 756:	000b4583          	lbu	a1,0(s6)
 75a:	8556                	mv	a0,s5
 75c:	00000097          	auipc	ra,0x0
 760:	db4080e7          	jalr	-588(ra) # 510 <putc>
 764:	8b4a                	mv	s6,s2
      state = 0;
 766:	4981                	li	s3,0
 768:	bdd1                	j	63c <vprintf+0x60>
        putc(fd, c);
 76a:	85d2                	mv	a1,s4
 76c:	8556                	mv	a0,s5
 76e:	00000097          	auipc	ra,0x0
 772:	da2080e7          	jalr	-606(ra) # 510 <putc>
      state = 0;
 776:	4981                	li	s3,0
 778:	b5d1                	j	63c <vprintf+0x60>
        putc(fd, '%');
 77a:	85d2                	mv	a1,s4
 77c:	8556                	mv	a0,s5
 77e:	00000097          	auipc	ra,0x0
 782:	d92080e7          	jalr	-622(ra) # 510 <putc>
        putc(fd, c);
 786:	85ca                	mv	a1,s2
 788:	8556                	mv	a0,s5
 78a:	00000097          	auipc	ra,0x0
 78e:	d86080e7          	jalr	-634(ra) # 510 <putc>
      state = 0;
 792:	4981                	li	s3,0
 794:	b565                	j	63c <vprintf+0x60>
        s = va_arg(ap, char*);
 796:	8b4a                	mv	s6,s2
      state = 0;
 798:	4981                	li	s3,0
 79a:	b54d                	j	63c <vprintf+0x60>
    }
  }
}
 79c:	70e6                	ld	ra,120(sp)
 79e:	7446                	ld	s0,112(sp)
 7a0:	74a6                	ld	s1,104(sp)
 7a2:	7906                	ld	s2,96(sp)
 7a4:	69e6                	ld	s3,88(sp)
 7a6:	6a46                	ld	s4,80(sp)
 7a8:	6aa6                	ld	s5,72(sp)
 7aa:	6b06                	ld	s6,64(sp)
 7ac:	7be2                	ld	s7,56(sp)
 7ae:	7c42                	ld	s8,48(sp)
 7b0:	7ca2                	ld	s9,40(sp)
 7b2:	7d02                	ld	s10,32(sp)
 7b4:	6de2                	ld	s11,24(sp)
 7b6:	6109                	addi	sp,sp,128
 7b8:	8082                	ret

00000000000007ba <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7ba:	715d                	addi	sp,sp,-80
 7bc:	ec06                	sd	ra,24(sp)
 7be:	e822                	sd	s0,16(sp)
 7c0:	1000                	addi	s0,sp,32
 7c2:	e010                	sd	a2,0(s0)
 7c4:	e414                	sd	a3,8(s0)
 7c6:	e818                	sd	a4,16(s0)
 7c8:	ec1c                	sd	a5,24(s0)
 7ca:	03043023          	sd	a6,32(s0)
 7ce:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 7d2:	8622                	mv	a2,s0
 7d4:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 7d8:	00000097          	auipc	ra,0x0
 7dc:	e04080e7          	jalr	-508(ra) # 5dc <vprintf>
}
 7e0:	60e2                	ld	ra,24(sp)
 7e2:	6442                	ld	s0,16(sp)
 7e4:	6161                	addi	sp,sp,80
 7e6:	8082                	ret

00000000000007e8 <printf>:

void
printf(const char *fmt, ...)
{
 7e8:	711d                	addi	sp,sp,-96
 7ea:	ec06                	sd	ra,24(sp)
 7ec:	e822                	sd	s0,16(sp)
 7ee:	1000                	addi	s0,sp,32
 7f0:	e40c                	sd	a1,8(s0)
 7f2:	e810                	sd	a2,16(s0)
 7f4:	ec14                	sd	a3,24(s0)
 7f6:	f018                	sd	a4,32(s0)
 7f8:	f41c                	sd	a5,40(s0)
 7fa:	03043823          	sd	a6,48(s0)
 7fe:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 802:	00840613          	addi	a2,s0,8
 806:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 80a:	85aa                	mv	a1,a0
 80c:	4505                	li	a0,1
 80e:	00000097          	auipc	ra,0x0
 812:	dce080e7          	jalr	-562(ra) # 5dc <vprintf>
}
 816:	60e2                	ld	ra,24(sp)
 818:	6442                	ld	s0,16(sp)
 81a:	6125                	addi	sp,sp,96
 81c:	8082                	ret

000000000000081e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 81e:	1141                	addi	sp,sp,-16
 820:	e422                	sd	s0,8(sp)
 822:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 824:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 828:	00000797          	auipc	a5,0x0
 82c:	3d07b783          	ld	a5,976(a5) # bf8 <freep>
 830:	a02d                	j	85a <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 832:	4618                	lw	a4,8(a2)
 834:	9f2d                	addw	a4,a4,a1
 836:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 83a:	6398                	ld	a4,0(a5)
 83c:	6310                	ld	a2,0(a4)
 83e:	a83d                	j	87c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 840:	ff852703          	lw	a4,-8(a0)
 844:	9f31                	addw	a4,a4,a2
 846:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 848:	ff053683          	ld	a3,-16(a0)
 84c:	a091                	j	890 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 84e:	6398                	ld	a4,0(a5)
 850:	00e7e463          	bltu	a5,a4,858 <free+0x3a>
 854:	00e6ea63          	bltu	a3,a4,868 <free+0x4a>
{
 858:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 85a:	fed7fae3          	bgeu	a5,a3,84e <free+0x30>
 85e:	6398                	ld	a4,0(a5)
 860:	00e6e463          	bltu	a3,a4,868 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 864:	fee7eae3          	bltu	a5,a4,858 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 868:	ff852583          	lw	a1,-8(a0)
 86c:	6390                	ld	a2,0(a5)
 86e:	02059813          	slli	a6,a1,0x20
 872:	01c85713          	srli	a4,a6,0x1c
 876:	9736                	add	a4,a4,a3
 878:	fae60de3          	beq	a2,a4,832 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 87c:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 880:	4790                	lw	a2,8(a5)
 882:	02061593          	slli	a1,a2,0x20
 886:	01c5d713          	srli	a4,a1,0x1c
 88a:	973e                	add	a4,a4,a5
 88c:	fae68ae3          	beq	a3,a4,840 <free+0x22>
    p->s.ptr = bp->s.ptr;
 890:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 892:	00000717          	auipc	a4,0x0
 896:	36f73323          	sd	a5,870(a4) # bf8 <freep>
}
 89a:	6422                	ld	s0,8(sp)
 89c:	0141                	addi	sp,sp,16
 89e:	8082                	ret

00000000000008a0 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8a0:	7139                	addi	sp,sp,-64
 8a2:	fc06                	sd	ra,56(sp)
 8a4:	f822                	sd	s0,48(sp)
 8a6:	f426                	sd	s1,40(sp)
 8a8:	f04a                	sd	s2,32(sp)
 8aa:	ec4e                	sd	s3,24(sp)
 8ac:	e852                	sd	s4,16(sp)
 8ae:	e456                	sd	s5,8(sp)
 8b0:	e05a                	sd	s6,0(sp)
 8b2:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8b4:	02051493          	slli	s1,a0,0x20
 8b8:	9081                	srli	s1,s1,0x20
 8ba:	04bd                	addi	s1,s1,15
 8bc:	8091                	srli	s1,s1,0x4
 8be:	00148a1b          	addiw	s4,s1,1
 8c2:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8c4:	00000517          	auipc	a0,0x0
 8c8:	33453503          	ld	a0,820(a0) # bf8 <freep>
 8cc:	c515                	beqz	a0,8f8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8ce:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8d0:	4798                	lw	a4,8(a5)
 8d2:	04977163          	bgeu	a4,s1,914 <malloc+0x74>
 8d6:	89d2                	mv	s3,s4
 8d8:	000a071b          	sext.w	a4,s4
 8dc:	6685                	lui	a3,0x1
 8de:	00d77363          	bgeu	a4,a3,8e4 <malloc+0x44>
 8e2:	6985                	lui	s3,0x1
 8e4:	00098b1b          	sext.w	s6,s3
  p = sbrk(nu * sizeof(Header));
 8e8:	0049999b          	slliw	s3,s3,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 8ec:	00000917          	auipc	s2,0x0
 8f0:	30c90913          	addi	s2,s2,780 # bf8 <freep>
  if(p == (char*)-1)
 8f4:	5afd                	li	s5,-1
 8f6:	a8a5                	j	96e <malloc+0xce>
    base.s.ptr = freep = prevp = &base;
 8f8:	00000797          	auipc	a5,0x0
 8fc:	30078793          	addi	a5,a5,768 # bf8 <freep>
 900:	00000717          	auipc	a4,0x0
 904:	30070713          	addi	a4,a4,768 # c00 <base>
 908:	e398                	sd	a4,0(a5)
 90a:	e798                	sd	a4,8(a5)
    base.s.size = 0;
 90c:	0007a823          	sw	zero,16(a5)
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 910:	87ba                	mv	a5,a4
 912:	b7d1                	j	8d6 <malloc+0x36>
      if(p->s.size == nunits)
 914:	02e48c63          	beq	s1,a4,94c <malloc+0xac>
        p->s.size -= nunits;
 918:	4147073b          	subw	a4,a4,s4
 91c:	c798                	sw	a4,8(a5)
        p += p->s.size;
 91e:	02071693          	slli	a3,a4,0x20
 922:	01c6d713          	srli	a4,a3,0x1c
 926:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 928:	0147a423          	sw	s4,8(a5)
      freep = prevp;
 92c:	00000717          	auipc	a4,0x0
 930:	2ca73623          	sd	a0,716(a4) # bf8 <freep>
      return (void*)(p + 1);
 934:	01078513          	addi	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 938:	70e2                	ld	ra,56(sp)
 93a:	7442                	ld	s0,48(sp)
 93c:	74a2                	ld	s1,40(sp)
 93e:	7902                	ld	s2,32(sp)
 940:	69e2                	ld	s3,24(sp)
 942:	6a42                	ld	s4,16(sp)
 944:	6aa2                	ld	s5,8(sp)
 946:	6b02                	ld	s6,0(sp)
 948:	6121                	addi	sp,sp,64
 94a:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 94c:	6398                	ld	a4,0(a5)
 94e:	e118                	sd	a4,0(a0)
 950:	bff1                	j	92c <malloc+0x8c>
  hp->s.size = nu;
 952:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 956:	0541                	addi	a0,a0,16
 958:	00000097          	auipc	ra,0x0
 95c:	ec6080e7          	jalr	-314(ra) # 81e <free>
  return freep;
 960:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 964:	d971                	beqz	a0,938 <malloc+0x98>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 966:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 968:	4798                	lw	a4,8(a5)
 96a:	fa9775e3          	bgeu	a4,s1,914 <malloc+0x74>
    if(p == freep)
 96e:	00093703          	ld	a4,0(s2)
 972:	853e                	mv	a0,a5
 974:	fef719e3          	bne	a4,a5,966 <malloc+0xc6>
  p = sbrk(nu * sizeof(Header));
 978:	854e                	mv	a0,s3
 97a:	00000097          	auipc	ra,0x0
 97e:	aee080e7          	jalr	-1298(ra) # 468 <sbrk>
  if(p == (char*)-1)
 982:	fd5518e3          	bne	a0,s5,952 <malloc+0xb2>
        return 0;
 986:	4501                	li	a0,0
 988:	bf45                	j	938 <malloc+0x98>
