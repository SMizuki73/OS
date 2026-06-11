
xv6-user/_xargs:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <readline>:
/**
 * len:    include the 0 in the end.
 * return: the number of bytes that read successfully (0 in the end is not included)
 */
int readline(int fd, char *buf, int len)
{
   0:	7139                	addi	sp,sp,-64
   2:	fc06                	sd	ra,56(sp)
   4:	f822                	sd	s0,48(sp)
   6:	f426                	sd	s1,40(sp)
   8:	f04a                	sd	s2,32(sp)
   a:	ec4e                	sd	s3,24(sp)
   c:	e852                	sd	s4,16(sp)
   e:	e456                	sd	s5,8(sp)
  10:	0080                	addi	s0,sp,64
  12:	89aa                	mv	s3,a0
  14:	892e                	mv	s2,a1
    char *p = buf;
  16:	84ae                	mv	s1,a1
    while (read(fd, p, 1) != 0 && p < buf + len) {
  18:	00c58a33          	add	s4,a1,a2
        if (*p == '\n') {
  1c:	4aa9                	li	s5,10
    while (read(fd, p, 1) != 0 && p < buf + len) {
  1e:	a011                	j	22 <readline+0x22>
                continue;
            }
            *p = '\0';
            break;
        }
        p++;
  20:	0485                	addi	s1,s1,1
    while (read(fd, p, 1) != 0 && p < buf + len) {
  22:	4605                	li	a2,1
  24:	85a6                	mv	a1,s1
  26:	854e                	mv	a0,s3
  28:	00000097          	auipc	ra,0x0
  2c:	466080e7          	jalr	1126(ra) # 48e <read>
  30:	c905                	beqz	a0,60 <readline+0x60>
  32:	0344f763          	bgeu	s1,s4,60 <readline+0x60>
        if (*p == '\n') {
  36:	0004c783          	lbu	a5,0(s1)
  3a:	ff5793e3          	bne	a5,s5,20 <readline+0x20>
            if (p == buf) {     // ignore empty line
  3e:	01248f63          	beq	s1,s2,5c <readline+0x5c>
            *p = '\0';
  42:	00048023          	sb	zero,0(s1)
    }
    if (p == buf) {
        return 0;
    }
    return p - buf;
  46:	4124853b          	subw	a0,s1,s2
}
  4a:	70e2                	ld	ra,56(sp)
  4c:	7442                	ld	s0,48(sp)
  4e:	74a2                	ld	s1,40(sp)
  50:	7902                	ld	s2,32(sp)
  52:	69e2                	ld	s3,24(sp)
  54:	6a42                	ld	s4,16(sp)
  56:	6aa2                	ld	s5,8(sp)
  58:	6121                	addi	sp,sp,64
  5a:	8082                	ret
  5c:	84ca                	mv	s1,s2
  5e:	b7d1                	j	22 <readline+0x22>
        return 0;
  60:	4501                	li	a0,0
    if (p == buf) {
  62:	ff2484e3          	beq	s1,s2,4a <readline+0x4a>
  66:	b7c5                	j	46 <readline+0x46>

0000000000000068 <main>:

int main(int argc, char *argv[])
{
  68:	7161                	addi	sp,sp,-432
  6a:	f706                	sd	ra,424(sp)
  6c:	f322                	sd	s0,416(sp)
  6e:	ef26                	sd	s1,408(sp)
  70:	eb4a                	sd	s2,400(sp)
  72:	e74e                	sd	s3,392(sp)
  74:	1b00                	addi	s0,sp,432
    if (argc < 2) {
  76:	4785                	li	a5,1
  78:	0aa7d063          	bge	a5,a0,118 <main+0xb0>
  7c:	84aa                	mv	s1,a0
  7e:	892e                	mv	s2,a1
  80:	00858713          	addi	a4,a1,8
  84:	ed040793          	addi	a5,s0,-304
  88:	0005059b          	sext.w	a1,a0
  8c:	ffe5061b          	addiw	a2,a0,-2
  90:	02061693          	slli	a3,a2,0x20
  94:	01d6d613          	srli	a2,a3,0x1d
  98:	ed840693          	addi	a3,s0,-296
  9c:	9636                	add	a2,a2,a3
    }
    char *argvs[MAXARG];
    char buf[128];
    int i;
    for (i = 1; i < argc; i++) {
        argvs[i - 1] = argv[i];         // argvs[0] = COMMAND
  9e:	6314                	ld	a3,0(a4)
  a0:	e394                	sd	a3,0(a5)
    for (i = 1; i < argc; i++) {
  a2:	0721                	addi	a4,a4,8
  a4:	07a1                	addi	a5,a5,8
  a6:	fec79ce3          	bne	a5,a2,9e <main+0x36>
  aa:	fff5899b          	addiw	s3,a1,-1
    }
    i--;
    if (readline(0, buf, 128) == 0) {   // if there is no input
  ae:	08000613          	li	a2,128
  b2:	e5040593          	addi	a1,s0,-432
  b6:	4501                	li	a0,0
  b8:	00000097          	auipc	ra,0x0
  bc:	f48080e7          	jalr	-184(ra) # 0 <readline>
  c0:	c935                	beqz	a0,134 <main+0xcc>
            printf("xargs: exec %s fail\n", argv[1]);
            exit(0);
        }
        wait(0);
    } else {
        argvs[i] = buf;
  c2:	00399593          	slli	a1,s3,0x3
  c6:	fd058793          	addi	a5,a1,-48
  ca:	008785b3          	add	a1,a5,s0
  ce:	e5040793          	addi	a5,s0,-432
  d2:	f0f5b023          	sd	a5,-256(a1)
        argvs[i + 1] = 0;
  d6:	048e                	slli	s1,s1,0x3
  d8:	fd048793          	addi	a5,s1,-48
  dc:	008784b3          	add	s1,a5,s0
  e0:	f004b023          	sd	zero,-256(s1)
                exec(argv[1], argvs);
                printf("xargs: exec %s fail\n", argv[1]);
                exit(0);
            }
            wait(0);
        } while (readline(0, buf, 128) != 0);
  e4:	e5040493          	addi	s1,s0,-432
            if (fork() == 0) {
  e8:	00000097          	auipc	ra,0x0
  ec:	37e080e7          	jalr	894(ra) # 466 <fork>
  f0:	cd41                	beqz	a0,188 <main+0x120>
            wait(0);
  f2:	4501                	li	a0,0
  f4:	00000097          	auipc	ra,0x0
  f8:	386080e7          	jalr	902(ra) # 47a <wait>
        } while (readline(0, buf, 128) != 0);
  fc:	08000613          	li	a2,128
 100:	85a6                	mv	a1,s1
 102:	4501                	li	a0,0
 104:	00000097          	auipc	ra,0x0
 108:	efc080e7          	jalr	-260(ra) # 0 <readline>
 10c:	fd71                	bnez	a0,e8 <main+0x80>
    }
    exit(0);
 10e:	4501                	li	a0,0
 110:	00000097          	auipc	ra,0x0
 114:	360080e7          	jalr	864(ra) # 470 <exit>
        fprintf(2, "Usage: xargs COMMAND [INITIAL-ARGS]...\n");
 118:	00001597          	auipc	a1,0x1
 11c:	91058593          	addi	a1,a1,-1776 # a28 <malloc+0xec>
 120:	4509                	li	a0,2
 122:	00000097          	auipc	ra,0x0
 126:	734080e7          	jalr	1844(ra) # 856 <fprintf>
        exit(-1);
 12a:	557d                	li	a0,-1
 12c:	00000097          	auipc	ra,0x0
 130:	344080e7          	jalr	836(ra) # 470 <exit>
        argvs[i] = 0;
 134:	00399593          	slli	a1,s3,0x3
 138:	fd058793          	addi	a5,a1,-48
 13c:	008785b3          	add	a1,a5,s0
 140:	f005b023          	sd	zero,-256(a1)
        if (fork() == 0) {
 144:	00000097          	auipc	ra,0x0
 148:	322080e7          	jalr	802(ra) # 466 <fork>
 14c:	e905                	bnez	a0,17c <main+0x114>
            exec(argv[1], argvs);
 14e:	ed040593          	addi	a1,s0,-304
 152:	00893503          	ld	a0,8(s2)
 156:	00000097          	auipc	ra,0x0
 15a:	360080e7          	jalr	864(ra) # 4b6 <exec>
            printf("xargs: exec %s fail\n", argv[1]);
 15e:	00893583          	ld	a1,8(s2)
 162:	00001517          	auipc	a0,0x1
 166:	8ee50513          	addi	a0,a0,-1810 # a50 <malloc+0x114>
 16a:	00000097          	auipc	ra,0x0
 16e:	71a080e7          	jalr	1818(ra) # 884 <printf>
            exit(0);
 172:	4501                	li	a0,0
 174:	00000097          	auipc	ra,0x0
 178:	2fc080e7          	jalr	764(ra) # 470 <exit>
        wait(0);
 17c:	4501                	li	a0,0
 17e:	00000097          	auipc	ra,0x0
 182:	2fc080e7          	jalr	764(ra) # 47a <wait>
 186:	b761                	j	10e <main+0xa6>
                exec(argv[1], argvs);
 188:	ed040593          	addi	a1,s0,-304
 18c:	00893503          	ld	a0,8(s2)
 190:	00000097          	auipc	ra,0x0
 194:	326080e7          	jalr	806(ra) # 4b6 <exec>
                printf("xargs: exec %s fail\n", argv[1]);
 198:	00893583          	ld	a1,8(s2)
 19c:	00001517          	auipc	a0,0x1
 1a0:	8b450513          	addi	a0,a0,-1868 # a50 <malloc+0x114>
 1a4:	00000097          	auipc	ra,0x0
 1a8:	6e0080e7          	jalr	1760(ra) # 884 <printf>
                exit(0);
 1ac:	4501                	li	a0,0
 1ae:	00000097          	auipc	ra,0x0
 1b2:	2c2080e7          	jalr	706(ra) # 470 <exit>

00000000000001b6 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1b6:	1141                	addi	sp,sp,-16
 1b8:	e422                	sd	s0,8(sp)
 1ba:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1bc:	87aa                	mv	a5,a0
 1be:	0585                	addi	a1,a1,1
 1c0:	0785                	addi	a5,a5,1
 1c2:	fff5c703          	lbu	a4,-1(a1)
 1c6:	fee78fa3          	sb	a4,-1(a5)
 1ca:	fb75                	bnez	a4,1be <strcpy+0x8>
    ;
  return os;
}
 1cc:	6422                	ld	s0,8(sp)
 1ce:	0141                	addi	sp,sp,16
 1d0:	8082                	ret

00000000000001d2 <strcat>:

char*
strcat(char *s, const char *t)
{
 1d2:	1141                	addi	sp,sp,-16
 1d4:	e422                	sd	s0,8(sp)
 1d6:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1d8:	00054783          	lbu	a5,0(a0)
 1dc:	c385                	beqz	a5,1fc <strcat+0x2a>
 1de:	87aa                	mv	a5,a0
    s++;
 1e0:	0785                	addi	a5,a5,1
  while(*s)
 1e2:	0007c703          	lbu	a4,0(a5)
 1e6:	ff6d                	bnez	a4,1e0 <strcat+0xe>
  while((*s++ = *t++))
 1e8:	0585                	addi	a1,a1,1
 1ea:	0785                	addi	a5,a5,1
 1ec:	fff5c703          	lbu	a4,-1(a1)
 1f0:	fee78fa3          	sb	a4,-1(a5)
 1f4:	fb75                	bnez	a4,1e8 <strcat+0x16>
    ;
  return os;
}
 1f6:	6422                	ld	s0,8(sp)
 1f8:	0141                	addi	sp,sp,16
 1fa:	8082                	ret
  while(*s)
 1fc:	87aa                	mv	a5,a0
 1fe:	b7ed                	j	1e8 <strcat+0x16>

0000000000000200 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 200:	1141                	addi	sp,sp,-16
 202:	e422                	sd	s0,8(sp)
 204:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 206:	00054783          	lbu	a5,0(a0)
 20a:	cb91                	beqz	a5,21e <strcmp+0x1e>
 20c:	0005c703          	lbu	a4,0(a1)
 210:	00f71763          	bne	a4,a5,21e <strcmp+0x1e>
    p++, q++;
 214:	0505                	addi	a0,a0,1
 216:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 218:	00054783          	lbu	a5,0(a0)
 21c:	fbe5                	bnez	a5,20c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 21e:	0005c503          	lbu	a0,0(a1)
}
 222:	40a7853b          	subw	a0,a5,a0
 226:	6422                	ld	s0,8(sp)
 228:	0141                	addi	sp,sp,16
 22a:	8082                	ret

000000000000022c <strlen>:

uint
strlen(const char *s)
{
 22c:	1141                	addi	sp,sp,-16
 22e:	e422                	sd	s0,8(sp)
 230:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 232:	00054783          	lbu	a5,0(a0)
 236:	cf91                	beqz	a5,252 <strlen+0x26>
 238:	0505                	addi	a0,a0,1
 23a:	87aa                	mv	a5,a0
 23c:	4685                	li	a3,1
 23e:	9e89                	subw	a3,a3,a0
 240:	00f6853b          	addw	a0,a3,a5
 244:	0785                	addi	a5,a5,1
 246:	fff7c703          	lbu	a4,-1(a5)
 24a:	fb7d                	bnez	a4,240 <strlen+0x14>
    ;
  return n;
}
 24c:	6422                	ld	s0,8(sp)
 24e:	0141                	addi	sp,sp,16
 250:	8082                	ret
  for(n = 0; s[n]; n++)
 252:	4501                	li	a0,0
 254:	bfe5                	j	24c <strlen+0x20>

0000000000000256 <memset>:

void*
memset(void *dst, int c, uint n)
{
 256:	1141                	addi	sp,sp,-16
 258:	e422                	sd	s0,8(sp)
 25a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 25c:	ca19                	beqz	a2,272 <memset+0x1c>
 25e:	87aa                	mv	a5,a0
 260:	1602                	slli	a2,a2,0x20
 262:	9201                	srli	a2,a2,0x20
 264:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 268:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 26c:	0785                	addi	a5,a5,1
 26e:	fee79de3          	bne	a5,a4,268 <memset+0x12>
  }
  return dst;
}
 272:	6422                	ld	s0,8(sp)
 274:	0141                	addi	sp,sp,16
 276:	8082                	ret

0000000000000278 <strchr>:

char*
strchr(const char *s, char c)
{
 278:	1141                	addi	sp,sp,-16
 27a:	e422                	sd	s0,8(sp)
 27c:	0800                	addi	s0,sp,16
  for(; *s; s++)
 27e:	00054783          	lbu	a5,0(a0)
 282:	cb99                	beqz	a5,298 <strchr+0x20>
    if(*s == c)
 284:	00f58763          	beq	a1,a5,292 <strchr+0x1a>
  for(; *s; s++)
 288:	0505                	addi	a0,a0,1
 28a:	00054783          	lbu	a5,0(a0)
 28e:	fbfd                	bnez	a5,284 <strchr+0xc>
      return (char*)s;
  return 0;
 290:	4501                	li	a0,0
}
 292:	6422                	ld	s0,8(sp)
 294:	0141                	addi	sp,sp,16
 296:	8082                	ret
  return 0;
 298:	4501                	li	a0,0
 29a:	bfe5                	j	292 <strchr+0x1a>

000000000000029c <gets>:

char*
gets(char *buf, int max)
{
 29c:	711d                	addi	sp,sp,-96
 29e:	ec86                	sd	ra,88(sp)
 2a0:	e8a2                	sd	s0,80(sp)
 2a2:	e4a6                	sd	s1,72(sp)
 2a4:	e0ca                	sd	s2,64(sp)
 2a6:	fc4e                	sd	s3,56(sp)
 2a8:	f852                	sd	s4,48(sp)
 2aa:	f456                	sd	s5,40(sp)
 2ac:	f05a                	sd	s6,32(sp)
 2ae:	ec5e                	sd	s7,24(sp)
 2b0:	e862                	sd	s8,16(sp)
 2b2:	1080                	addi	s0,sp,96
 2b4:	8baa                	mv	s7,a0
 2b6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2b8:	892a                	mv	s2,a0
 2ba:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2bc:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2c0:	4b29                	li	s6,10
 2c2:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2c4:	89a6                	mv	s3,s1
 2c6:	2485                	addiw	s1,s1,1
 2c8:	0344d763          	bge	s1,s4,2f6 <gets+0x5a>
    cc = read(0, &c, 1);
 2cc:	4605                	li	a2,1
 2ce:	85d6                	mv	a1,s5
 2d0:	4501                	li	a0,0
 2d2:	00000097          	auipc	ra,0x0
 2d6:	1bc080e7          	jalr	444(ra) # 48e <read>
    if(cc < 1)
 2da:	00a05e63          	blez	a0,2f6 <gets+0x5a>
    buf[i++] = c;
 2de:	faf44783          	lbu	a5,-81(s0)
 2e2:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2e6:	01678763          	beq	a5,s6,2f4 <gets+0x58>
 2ea:	0905                	addi	s2,s2,1
 2ec:	fd879ce3          	bne	a5,s8,2c4 <gets+0x28>
  for(i=0; i+1 < max; ){
 2f0:	89a6                	mv	s3,s1
 2f2:	a011                	j	2f6 <gets+0x5a>
 2f4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2f6:	99de                	add	s3,s3,s7
 2f8:	00098023          	sb	zero,0(s3)
  return buf;
}
 2fc:	855e                	mv	a0,s7
 2fe:	60e6                	ld	ra,88(sp)
 300:	6446                	ld	s0,80(sp)
 302:	64a6                	ld	s1,72(sp)
 304:	6906                	ld	s2,64(sp)
 306:	79e2                	ld	s3,56(sp)
 308:	7a42                	ld	s4,48(sp)
 30a:	7aa2                	ld	s5,40(sp)
 30c:	7b02                	ld	s6,32(sp)
 30e:	6be2                	ld	s7,24(sp)
 310:	6c42                	ld	s8,16(sp)
 312:	6125                	addi	sp,sp,96
 314:	8082                	ret

0000000000000316 <stat>:

int
stat(const char *n, struct stat *st)
{
 316:	1101                	addi	sp,sp,-32
 318:	ec06                	sd	ra,24(sp)
 31a:	e822                	sd	s0,16(sp)
 31c:	e426                	sd	s1,8(sp)
 31e:	e04a                	sd	s2,0(sp)
 320:	1000                	addi	s0,sp,32
 322:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 324:	4581                	li	a1,0
 326:	00000097          	auipc	ra,0x0
 32a:	19a080e7          	jalr	410(ra) # 4c0 <open>
  if(fd < 0)
 32e:	02054563          	bltz	a0,358 <stat+0x42>
 332:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 334:	85ca                	mv	a1,s2
 336:	00000097          	auipc	ra,0x0
 33a:	194080e7          	jalr	404(ra) # 4ca <fstat>
 33e:	892a                	mv	s2,a0
  close(fd);
 340:	8526                	mv	a0,s1
 342:	00000097          	auipc	ra,0x0
 346:	160080e7          	jalr	352(ra) # 4a2 <close>
  return r;
}
 34a:	854a                	mv	a0,s2
 34c:	60e2                	ld	ra,24(sp)
 34e:	6442                	ld	s0,16(sp)
 350:	64a2                	ld	s1,8(sp)
 352:	6902                	ld	s2,0(sp)
 354:	6105                	addi	sp,sp,32
 356:	8082                	ret
    return -1;
 358:	597d                	li	s2,-1
 35a:	bfc5                	j	34a <stat+0x34>

000000000000035c <atoi>:

int
atoi(const char *s)
{
 35c:	1141                	addi	sp,sp,-16
 35e:	e422                	sd	s0,8(sp)
 360:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 362:	00054703          	lbu	a4,0(a0)
 366:	02d00793          	li	a5,45
  int neg = 1;
 36a:	4585                	li	a1,1
  if (*s == '-') {
 36c:	04f70363          	beq	a4,a5,3b2 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 370:	00054703          	lbu	a4,0(a0)
 374:	fd07079b          	addiw	a5,a4,-48
 378:	0ff7f793          	zext.b	a5,a5
 37c:	46a5                	li	a3,9
 37e:	02f6ed63          	bltu	a3,a5,3b8 <atoi+0x5c>
  n = 0;
 382:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 384:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 386:	0505                	addi	a0,a0,1
 388:	0026979b          	slliw	a5,a3,0x2
 38c:	9fb5                	addw	a5,a5,a3
 38e:	0017979b          	slliw	a5,a5,0x1
 392:	9fb9                	addw	a5,a5,a4
 394:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 398:	00054703          	lbu	a4,0(a0)
 39c:	fd07079b          	addiw	a5,a4,-48
 3a0:	0ff7f793          	zext.b	a5,a5
 3a4:	fef671e3          	bgeu	a2,a5,386 <atoi+0x2a>
  return n * neg;
}
 3a8:	02d5853b          	mulw	a0,a1,a3
 3ac:	6422                	ld	s0,8(sp)
 3ae:	0141                	addi	sp,sp,16
 3b0:	8082                	ret
    s++;
 3b2:	0505                	addi	a0,a0,1
    neg = -1;
 3b4:	55fd                	li	a1,-1
 3b6:	bf6d                	j	370 <atoi+0x14>
  n = 0;
 3b8:	4681                	li	a3,0
 3ba:	b7fd                	j	3a8 <atoi+0x4c>

00000000000003bc <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3bc:	1141                	addi	sp,sp,-16
 3be:	e422                	sd	s0,8(sp)
 3c0:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3c2:	02b57463          	bgeu	a0,a1,3ea <memmove+0x2e>
    while(n-- > 0)
 3c6:	00c05f63          	blez	a2,3e4 <memmove+0x28>
 3ca:	1602                	slli	a2,a2,0x20
 3cc:	9201                	srli	a2,a2,0x20
 3ce:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3d2:	872a                	mv	a4,a0
      *dst++ = *src++;
 3d4:	0585                	addi	a1,a1,1
 3d6:	0705                	addi	a4,a4,1
 3d8:	fff5c683          	lbu	a3,-1(a1)
 3dc:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3e0:	fee79ae3          	bne	a5,a4,3d4 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3e4:	6422                	ld	s0,8(sp)
 3e6:	0141                	addi	sp,sp,16
 3e8:	8082                	ret
    dst += n;
 3ea:	00c50733          	add	a4,a0,a2
    src += n;
 3ee:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3f0:	fec05ae3          	blez	a2,3e4 <memmove+0x28>
 3f4:	fff6079b          	addiw	a5,a2,-1
 3f8:	1782                	slli	a5,a5,0x20
 3fa:	9381                	srli	a5,a5,0x20
 3fc:	fff7c793          	not	a5,a5
 400:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 402:	15fd                	addi	a1,a1,-1
 404:	177d                	addi	a4,a4,-1
 406:	0005c683          	lbu	a3,0(a1)
 40a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 40e:	fee79ae3          	bne	a5,a4,402 <memmove+0x46>
 412:	bfc9                	j	3e4 <memmove+0x28>

0000000000000414 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 414:	1141                	addi	sp,sp,-16
 416:	e422                	sd	s0,8(sp)
 418:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 41a:	ca05                	beqz	a2,44a <memcmp+0x36>
 41c:	fff6069b          	addiw	a3,a2,-1
 420:	1682                	slli	a3,a3,0x20
 422:	9281                	srli	a3,a3,0x20
 424:	0685                	addi	a3,a3,1
 426:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 428:	00054783          	lbu	a5,0(a0)
 42c:	0005c703          	lbu	a4,0(a1)
 430:	00e79863          	bne	a5,a4,440 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 434:	0505                	addi	a0,a0,1
    p2++;
 436:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 438:	fed518e3          	bne	a0,a3,428 <memcmp+0x14>
  }
  return 0;
 43c:	4501                	li	a0,0
 43e:	a019                	j	444 <memcmp+0x30>
      return *p1 - *p2;
 440:	40e7853b          	subw	a0,a5,a4
}
 444:	6422                	ld	s0,8(sp)
 446:	0141                	addi	sp,sp,16
 448:	8082                	ret
  return 0;
 44a:	4501                	li	a0,0
 44c:	bfe5                	j	444 <memcmp+0x30>

000000000000044e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 44e:	1141                	addi	sp,sp,-16
 450:	e406                	sd	ra,8(sp)
 452:	e022                	sd	s0,0(sp)
 454:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 456:	00000097          	auipc	ra,0x0
 45a:	f66080e7          	jalr	-154(ra) # 3bc <memmove>
}
 45e:	60a2                	ld	ra,8(sp)
 460:	6402                	ld	s0,0(sp)
 462:	0141                	addi	sp,sp,16
 464:	8082                	ret

0000000000000466 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 466:	1f500893          	li	a7,501
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <exit>:
.global exit
exit:
 li a7, SYS_exit
 470:	05d00893          	li	a7,93
 ecall
 474:	00000073          	ecall
 ret
 478:	8082                	ret

000000000000047a <wait>:
.global wait
wait:
 li a7, SYS_wait
 47a:	1f600893          	li	a7,502
 ecall
 47e:	00000073          	ecall
 ret
 482:	8082                	ret

0000000000000484 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 484:	03b00893          	li	a7,59
 ecall
 488:	00000073          	ecall
 ret
 48c:	8082                	ret

000000000000048e <read>:
.global read
read:
 li a7, SYS_read
 48e:	03f00893          	li	a7,63
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <write>:
.global write
write:
 li a7, SYS_write
 498:	04000893          	li	a7,64
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <close>:
.global close
close:
 li a7, SYS_close
 4a2:	03900893          	li	a7,57
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <kill>:
.global kill
kill:
 li a7, SYS_kill
 4ac:	1f700893          	li	a7,503
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4b6:	0dd00893          	li	a7,221
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <open>:
.global open
open:
 li a7, SYS_open
 4c0:	1fb00893          	li	a7,507
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4ca:	05000893          	li	a7,80
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4d4:	1fc00893          	li	a7,508
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4de:	03100893          	li	a7,49
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4e8:	48dd                	li	a7,23
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4f0:	02100893          	li	a7,33
 ecall
 4f4:	00000073          	ecall
 ret
 4f8:	8082                	ret

00000000000004fa <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4fa:	0ac00893          	li	a7,172
 ecall
 4fe:	00000073          	ecall
 ret
 502:	8082                	ret

0000000000000504 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 504:	1f800893          	li	a7,504
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 50e:	1f900893          	li	a7,505
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 518:	1fa00893          	li	a7,506
 ecall
 51c:	00000073          	ecall
 ret
 520:	8082                	ret

0000000000000522 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 522:	20000893          	li	a7,512
 ecall
 526:	00000073          	ecall
 ret
 52a:	8082                	ret

000000000000052c <dev>:
.global dev
dev:
 li a7, SYS_dev
 52c:	20100893          	li	a7,513
 ecall
 530:	00000073          	ecall
 ret
 534:	8082                	ret

0000000000000536 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 536:	20200893          	li	a7,514
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 540:	48c5                	li	a7,17
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <remove>:
.global remove
remove:
 li a7, SYS_remove
 548:	1fd00893          	li	a7,509
 ecall
 54c:	00000073          	ecall
 ret
 550:	8082                	ret

0000000000000552 <trace>:
.global trace
trace:
 li a7, SYS_trace
 552:	1fe00893          	li	a7,510
 ecall
 556:	00000073          	ecall
 ret
 55a:	8082                	ret

000000000000055c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 55c:	1ff00893          	li	a7,511
 ecall
 560:	00000073          	ecall
 ret
 564:	8082                	ret

0000000000000566 <rename>:
.global rename
rename:
 li a7, SYS_rename
 566:	20300893          	li	a7,515
 ecall
 56a:	00000073          	ecall
 ret
 56e:	8082                	ret

0000000000000570 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 570:	0d200893          	li	a7,210
 ecall
 574:	00000073          	ecall
 ret
 578:	8082                	ret

000000000000057a <times>:
.global times
times:
 li a7, SYS_times
 57a:	09900893          	li	a7,153
 ecall
 57e:	00000073          	ecall
 ret
 582:	8082                	ret

0000000000000584 <uname>:
.global uname
uname:
 li a7, SYS_uname
 584:	0a000893          	li	a7,160
 ecall
 588:	00000073          	ecall
 ret
 58c:	8082                	ret

000000000000058e <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 58e:	19000893          	li	a7,400
 ecall
 592:	00000073          	ecall
 ret
 596:	8082                	ret

0000000000000598 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 598:	19100893          	li	a7,401
 ecall
 59c:	00000073          	ecall
 ret
 5a0:	8082                	ret

00000000000005a2 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 5a2:	19200893          	li	a7,402
 ecall
 5a6:	00000073          	ecall
 ret
 5aa:	8082                	ret

00000000000005ac <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5ac:	1101                	addi	sp,sp,-32
 5ae:	ec06                	sd	ra,24(sp)
 5b0:	e822                	sd	s0,16(sp)
 5b2:	1000                	addi	s0,sp,32
 5b4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5b8:	4605                	li	a2,1
 5ba:	fef40593          	addi	a1,s0,-17
 5be:	00000097          	auipc	ra,0x0
 5c2:	eda080e7          	jalr	-294(ra) # 498 <write>
}
 5c6:	60e2                	ld	ra,24(sp)
 5c8:	6442                	ld	s0,16(sp)
 5ca:	6105                	addi	sp,sp,32
 5cc:	8082                	ret

00000000000005ce <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5ce:	7139                	addi	sp,sp,-64
 5d0:	fc06                	sd	ra,56(sp)
 5d2:	f822                	sd	s0,48(sp)
 5d4:	f426                	sd	s1,40(sp)
 5d6:	f04a                	sd	s2,32(sp)
 5d8:	ec4e                	sd	s3,24(sp)
 5da:	0080                	addi	s0,sp,64
 5dc:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5de:	c299                	beqz	a3,5e4 <printint+0x16>
 5e0:	0805c863          	bltz	a1,670 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5e4:	2581                	sext.w	a1,a1
  neg = 0;
 5e6:	4881                	li	a7,0
  }

  i = 0;
 5e8:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5ec:	86ce                	mv	a3,s3
  i = 0;
 5ee:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5f0:	2601                	sext.w	a2,a2
 5f2:	00000517          	auipc	a0,0x0
 5f6:	4d650513          	addi	a0,a0,1238 # ac8 <digits>
 5fa:	883a                	mv	a6,a4
 5fc:	2705                	addiw	a4,a4,1
 5fe:	02c5f7bb          	remuw	a5,a1,a2
 602:	1782                	slli	a5,a5,0x20
 604:	9381                	srli	a5,a5,0x20
 606:	97aa                	add	a5,a5,a0
 608:	0007c783          	lbu	a5,0(a5)
 60c:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 610:	0005879b          	sext.w	a5,a1
 614:	02c5d5bb          	divuw	a1,a1,a2
 618:	0685                	addi	a3,a3,1
 61a:	fec7f0e3          	bgeu	a5,a2,5fa <printint+0x2c>
  if(neg)
 61e:	00088c63          	beqz	a7,636 <printint+0x68>
    buf[i++] = '-';
 622:	fd070793          	addi	a5,a4,-48
 626:	00878733          	add	a4,a5,s0
 62a:	02d00793          	li	a5,45
 62e:	fef70823          	sb	a5,-16(a4)
 632:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 636:	02e05663          	blez	a4,662 <printint+0x94>
 63a:	fc040913          	addi	s2,s0,-64
 63e:	993a                	add	s2,s2,a4
 640:	19fd                	addi	s3,s3,-1
 642:	99ba                	add	s3,s3,a4
 644:	377d                	addiw	a4,a4,-1
 646:	1702                	slli	a4,a4,0x20
 648:	9301                	srli	a4,a4,0x20
 64a:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 64e:	fff94583          	lbu	a1,-1(s2)
 652:	8526                	mv	a0,s1
 654:	00000097          	auipc	ra,0x0
 658:	f58080e7          	jalr	-168(ra) # 5ac <putc>
  while(--i >= 0)
 65c:	197d                	addi	s2,s2,-1
 65e:	ff3918e3          	bne	s2,s3,64e <printint+0x80>
}
 662:	70e2                	ld	ra,56(sp)
 664:	7442                	ld	s0,48(sp)
 666:	74a2                	ld	s1,40(sp)
 668:	7902                	ld	s2,32(sp)
 66a:	69e2                	ld	s3,24(sp)
 66c:	6121                	addi	sp,sp,64
 66e:	8082                	ret
    x = -xx;
 670:	40b005bb          	negw	a1,a1
    neg = 1;
 674:	4885                	li	a7,1
    x = -xx;
 676:	bf8d                	j	5e8 <printint+0x1a>

0000000000000678 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 678:	7119                	addi	sp,sp,-128
 67a:	fc86                	sd	ra,120(sp)
 67c:	f8a2                	sd	s0,112(sp)
 67e:	f4a6                	sd	s1,104(sp)
 680:	f0ca                	sd	s2,96(sp)
 682:	ecce                	sd	s3,88(sp)
 684:	e8d2                	sd	s4,80(sp)
 686:	e4d6                	sd	s5,72(sp)
 688:	e0da                	sd	s6,64(sp)
 68a:	fc5e                	sd	s7,56(sp)
 68c:	f862                	sd	s8,48(sp)
 68e:	f466                	sd	s9,40(sp)
 690:	f06a                	sd	s10,32(sp)
 692:	ec6e                	sd	s11,24(sp)
 694:	0100                	addi	s0,sp,128
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 696:	0005c903          	lbu	s2,0(a1)
 69a:	18090f63          	beqz	s2,838 <vprintf+0x1c0>
 69e:	8aaa                	mv	s5,a0
 6a0:	8b32                	mv	s6,a2
 6a2:	00158493          	addi	s1,a1,1
  state = 0;
 6a6:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 6a8:	02500a13          	li	s4,37
 6ac:	4c55                	li	s8,21
 6ae:	00000c97          	auipc	s9,0x0
 6b2:	3c2c8c93          	addi	s9,s9,962 # a70 <malloc+0x134>
        printptr(fd, va_arg(ap, uint64));
      } else if(c == 's'){
        s = va_arg(ap, char*);
        if(s == 0)
          s = "(null)";
        while(*s != 0){
 6b6:	02800d93          	li	s11,40
  putc(fd, 'x');
 6ba:	4d41                	li	s10,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6bc:	00000b97          	auipc	s7,0x0
 6c0:	40cb8b93          	addi	s7,s7,1036 # ac8 <digits>
 6c4:	a839                	j	6e2 <vprintf+0x6a>
        putc(fd, c);
 6c6:	85ca                	mv	a1,s2
 6c8:	8556                	mv	a0,s5
 6ca:	00000097          	auipc	ra,0x0
 6ce:	ee2080e7          	jalr	-286(ra) # 5ac <putc>
 6d2:	a019                	j	6d8 <vprintf+0x60>
    } else if(state == '%'){
 6d4:	01498d63          	beq	s3,s4,6ee <vprintf+0x76>
  for(i = 0; fmt[i]; i++){
 6d8:	0485                	addi	s1,s1,1
 6da:	fff4c903          	lbu	s2,-1(s1)
 6de:	14090d63          	beqz	s2,838 <vprintf+0x1c0>
    if(state == 0){
 6e2:	fe0999e3          	bnez	s3,6d4 <vprintf+0x5c>
      if(c == '%'){
 6e6:	ff4910e3          	bne	s2,s4,6c6 <vprintf+0x4e>
        state = '%';
 6ea:	89d2                	mv	s3,s4
 6ec:	b7f5                	j	6d8 <vprintf+0x60>
      if(c == 'd'){
 6ee:	11490c63          	beq	s2,s4,806 <vprintf+0x18e>
 6f2:	f9d9079b          	addiw	a5,s2,-99
 6f6:	0ff7f793          	zext.b	a5,a5
 6fa:	10fc6e63          	bltu	s8,a5,816 <vprintf+0x19e>
 6fe:	f9d9079b          	addiw	a5,s2,-99
 702:	0ff7f713          	zext.b	a4,a5
 706:	10ec6863          	bltu	s8,a4,816 <vprintf+0x19e>
 70a:	00271793          	slli	a5,a4,0x2
 70e:	97e6                	add	a5,a5,s9
 710:	439c                	lw	a5,0(a5)
 712:	97e6                	add	a5,a5,s9
 714:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 716:	008b0913          	addi	s2,s6,8
 71a:	4685                	li	a3,1
 71c:	4629                	li	a2,10
 71e:	000b2583          	lw	a1,0(s6)
 722:	8556                	mv	a0,s5
 724:	00000097          	auipc	ra,0x0
 728:	eaa080e7          	jalr	-342(ra) # 5ce <printint>
 72c:	8b4a                	mv	s6,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 72e:	4981                	li	s3,0
 730:	b765                	j	6d8 <vprintf+0x60>
        printint(fd, va_arg(ap, uint64), 10, 0);
 732:	008b0913          	addi	s2,s6,8
 736:	4681                	li	a3,0
 738:	4629                	li	a2,10
 73a:	000b2583          	lw	a1,0(s6)
 73e:	8556                	mv	a0,s5
 740:	00000097          	auipc	ra,0x0
 744:	e8e080e7          	jalr	-370(ra) # 5ce <printint>
 748:	8b4a                	mv	s6,s2
      state = 0;
 74a:	4981                	li	s3,0
 74c:	b771                	j	6d8 <vprintf+0x60>
        printint(fd, va_arg(ap, int), 16, 0);
 74e:	008b0913          	addi	s2,s6,8
 752:	4681                	li	a3,0
 754:	866a                	mv	a2,s10
 756:	000b2583          	lw	a1,0(s6)
 75a:	8556                	mv	a0,s5
 75c:	00000097          	auipc	ra,0x0
 760:	e72080e7          	jalr	-398(ra) # 5ce <printint>
 764:	8b4a                	mv	s6,s2
      state = 0;
 766:	4981                	li	s3,0
 768:	bf85                	j	6d8 <vprintf+0x60>
        printptr(fd, va_arg(ap, uint64));
 76a:	008b0793          	addi	a5,s6,8
 76e:	f8f43423          	sd	a5,-120(s0)
 772:	000b3983          	ld	s3,0(s6)
  putc(fd, '0');
 776:	03000593          	li	a1,48
 77a:	8556                	mv	a0,s5
 77c:	00000097          	auipc	ra,0x0
 780:	e30080e7          	jalr	-464(ra) # 5ac <putc>
  putc(fd, 'x');
 784:	07800593          	li	a1,120
 788:	8556                	mv	a0,s5
 78a:	00000097          	auipc	ra,0x0
 78e:	e22080e7          	jalr	-478(ra) # 5ac <putc>
 792:	896a                	mv	s2,s10
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 794:	03c9d793          	srli	a5,s3,0x3c
 798:	97de                	add	a5,a5,s7
 79a:	0007c583          	lbu	a1,0(a5)
 79e:	8556                	mv	a0,s5
 7a0:	00000097          	auipc	ra,0x0
 7a4:	e0c080e7          	jalr	-500(ra) # 5ac <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7a8:	0992                	slli	s3,s3,0x4
 7aa:	397d                	addiw	s2,s2,-1
 7ac:	fe0914e3          	bnez	s2,794 <vprintf+0x11c>
        printptr(fd, va_arg(ap, uint64));
 7b0:	f8843b03          	ld	s6,-120(s0)
      state = 0;
 7b4:	4981                	li	s3,0
 7b6:	b70d                	j	6d8 <vprintf+0x60>
        s = va_arg(ap, char*);
 7b8:	008b0913          	addi	s2,s6,8
 7bc:	000b3983          	ld	s3,0(s6)
        if(s == 0)
 7c0:	02098163          	beqz	s3,7e2 <vprintf+0x16a>
        while(*s != 0){
 7c4:	0009c583          	lbu	a1,0(s3)
 7c8:	c5ad                	beqz	a1,832 <vprintf+0x1ba>
          putc(fd, *s);
 7ca:	8556                	mv	a0,s5
 7cc:	00000097          	auipc	ra,0x0
 7d0:	de0080e7          	jalr	-544(ra) # 5ac <putc>
          s++;
 7d4:	0985                	addi	s3,s3,1
        while(*s != 0){
 7d6:	0009c583          	lbu	a1,0(s3)
 7da:	f9e5                	bnez	a1,7ca <vprintf+0x152>
        s = va_arg(ap, char*);
 7dc:	8b4a                	mv	s6,s2
      state = 0;
 7de:	4981                	li	s3,0
 7e0:	bde5                	j	6d8 <vprintf+0x60>
          s = "(null)";
 7e2:	00000997          	auipc	s3,0x0
 7e6:	28698993          	addi	s3,s3,646 # a68 <malloc+0x12c>
        while(*s != 0){
 7ea:	85ee                	mv	a1,s11
 7ec:	bff9                	j	7ca <vprintf+0x152>
        putc(fd, va_arg(ap, uint));
 7ee:	008b0913          	addi	s2,s6,8
 7f2:	000b4583          	lbu	a1,0(s6)
 7f6:	8556                	mv	a0,s5
 7f8:	00000097          	auipc	ra,0x0
 7fc:	db4080e7          	jalr	-588(ra) # 5ac <putc>
 800:	8b4a                	mv	s6,s2
      state = 0;
 802:	4981                	li	s3,0
 804:	bdd1                	j	6d8 <vprintf+0x60>
        putc(fd, c);
 806:	85d2                	mv	a1,s4
 808:	8556                	mv	a0,s5
 80a:	00000097          	auipc	ra,0x0
 80e:	da2080e7          	jalr	-606(ra) # 5ac <putc>
      state = 0;
 812:	4981                	li	s3,0
 814:	b5d1                	j	6d8 <vprintf+0x60>
        putc(fd, '%');
 816:	85d2                	mv	a1,s4
 818:	8556                	mv	a0,s5
 81a:	00000097          	auipc	ra,0x0
 81e:	d92080e7          	jalr	-622(ra) # 5ac <putc>
        putc(fd, c);
 822:	85ca                	mv	a1,s2
 824:	8556                	mv	a0,s5
 826:	00000097          	auipc	ra,0x0
 82a:	d86080e7          	jalr	-634(ra) # 5ac <putc>
      state = 0;
 82e:	4981                	li	s3,0
 830:	b565                	j	6d8 <vprintf+0x60>
        s = va_arg(ap, char*);
 832:	8b4a                	mv	s6,s2
      state = 0;
 834:	4981                	li	s3,0
 836:	b54d                	j	6d8 <vprintf+0x60>
    }
  }
}
 838:	70e6                	ld	ra,120(sp)
 83a:	7446                	ld	s0,112(sp)
 83c:	74a6                	ld	s1,104(sp)
 83e:	7906                	ld	s2,96(sp)
 840:	69e6                	ld	s3,88(sp)
 842:	6a46                	ld	s4,80(sp)
 844:	6aa6                	ld	s5,72(sp)
 846:	6b06                	ld	s6,64(sp)
 848:	7be2                	ld	s7,56(sp)
 84a:	7c42                	ld	s8,48(sp)
 84c:	7ca2                	ld	s9,40(sp)
 84e:	7d02                	ld	s10,32(sp)
 850:	6de2                	ld	s11,24(sp)
 852:	6109                	addi	sp,sp,128
 854:	8082                	ret

0000000000000856 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 856:	715d                	addi	sp,sp,-80
 858:	ec06                	sd	ra,24(sp)
 85a:	e822                	sd	s0,16(sp)
 85c:	1000                	addi	s0,sp,32
 85e:	e010                	sd	a2,0(s0)
 860:	e414                	sd	a3,8(s0)
 862:	e818                	sd	a4,16(s0)
 864:	ec1c                	sd	a5,24(s0)
 866:	03043023          	sd	a6,32(s0)
 86a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 86e:	8622                	mv	a2,s0
 870:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 874:	00000097          	auipc	ra,0x0
 878:	e04080e7          	jalr	-508(ra) # 678 <vprintf>
}
 87c:	60e2                	ld	ra,24(sp)
 87e:	6442                	ld	s0,16(sp)
 880:	6161                	addi	sp,sp,80
 882:	8082                	ret

0000000000000884 <printf>:

void
printf(const char *fmt, ...)
{
 884:	711d                	addi	sp,sp,-96
 886:	ec06                	sd	ra,24(sp)
 888:	e822                	sd	s0,16(sp)
 88a:	1000                	addi	s0,sp,32
 88c:	e40c                	sd	a1,8(s0)
 88e:	e810                	sd	a2,16(s0)
 890:	ec14                	sd	a3,24(s0)
 892:	f018                	sd	a4,32(s0)
 894:	f41c                	sd	a5,40(s0)
 896:	03043823          	sd	a6,48(s0)
 89a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 89e:	00840613          	addi	a2,s0,8
 8a2:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8a6:	85aa                	mv	a1,a0
 8a8:	4505                	li	a0,1
 8aa:	00000097          	auipc	ra,0x0
 8ae:	dce080e7          	jalr	-562(ra) # 678 <vprintf>
}
 8b2:	60e2                	ld	ra,24(sp)
 8b4:	6442                	ld	s0,16(sp)
 8b6:	6125                	addi	sp,sp,96
 8b8:	8082                	ret

00000000000008ba <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8ba:	1141                	addi	sp,sp,-16
 8bc:	e422                	sd	s0,8(sp)
 8be:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8c0:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8c4:	00000797          	auipc	a5,0x0
 8c8:	21c7b783          	ld	a5,540(a5) # ae0 <freep>
 8cc:	a02d                	j	8f6 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8ce:	4618                	lw	a4,8(a2)
 8d0:	9f2d                	addw	a4,a4,a1
 8d2:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8d6:	6398                	ld	a4,0(a5)
 8d8:	6310                	ld	a2,0(a4)
 8da:	a83d                	j	918 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8dc:	ff852703          	lw	a4,-8(a0)
 8e0:	9f31                	addw	a4,a4,a2
 8e2:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8e4:	ff053683          	ld	a3,-16(a0)
 8e8:	a091                	j	92c <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ea:	6398                	ld	a4,0(a5)
 8ec:	00e7e463          	bltu	a5,a4,8f4 <free+0x3a>
 8f0:	00e6ea63          	bltu	a3,a4,904 <free+0x4a>
{
 8f4:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8f6:	fed7fae3          	bgeu	a5,a3,8ea <free+0x30>
 8fa:	6398                	ld	a4,0(a5)
 8fc:	00e6e463          	bltu	a3,a4,904 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 900:	fee7eae3          	bltu	a5,a4,8f4 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 904:	ff852583          	lw	a1,-8(a0)
 908:	6390                	ld	a2,0(a5)
 90a:	02059813          	slli	a6,a1,0x20
 90e:	01c85713          	srli	a4,a6,0x1c
 912:	9736                	add	a4,a4,a3
 914:	fae60de3          	beq	a2,a4,8ce <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 918:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 91c:	4790                	lw	a2,8(a5)
 91e:	02061593          	slli	a1,a2,0x20
 922:	01c5d713          	srli	a4,a1,0x1c
 926:	973e                	add	a4,a4,a5
 928:	fae68ae3          	beq	a3,a4,8dc <free+0x22>
    p->s.ptr = bp->s.ptr;
 92c:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 92e:	00000717          	auipc	a4,0x0
 932:	1af73923          	sd	a5,434(a4) # ae0 <freep>
}
 936:	6422                	ld	s0,8(sp)
 938:	0141                	addi	sp,sp,16
 93a:	8082                	ret

000000000000093c <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 93c:	7139                	addi	sp,sp,-64
 93e:	fc06                	sd	ra,56(sp)
 940:	f822                	sd	s0,48(sp)
 942:	f426                	sd	s1,40(sp)
 944:	f04a                	sd	s2,32(sp)
 946:	ec4e                	sd	s3,24(sp)
 948:	e852                	sd	s4,16(sp)
 94a:	e456                	sd	s5,8(sp)
 94c:	e05a                	sd	s6,0(sp)
 94e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 950:	02051493          	slli	s1,a0,0x20
 954:	9081                	srli	s1,s1,0x20
 956:	04bd                	addi	s1,s1,15
 958:	8091                	srli	s1,s1,0x4
 95a:	00148a1b          	addiw	s4,s1,1
 95e:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 960:	00000517          	auipc	a0,0x0
 964:	18053503          	ld	a0,384(a0) # ae0 <freep>
 968:	c515                	beqz	a0,994 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 96a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 96c:	4798                	lw	a4,8(a5)
 96e:	04977163          	bgeu	a4,s1,9b0 <malloc+0x74>
 972:	89d2                	mv	s3,s4
 974:	000a071b          	sext.w	a4,s4
 978:	6685                	lui	a3,0x1
 97a:	00d77363          	bgeu	a4,a3,980 <malloc+0x44>
 97e:	6985                	lui	s3,0x1
 980:	00098b1b          	sext.w	s6,s3
  p = sbrk(nu * sizeof(Header));
 984:	0049999b          	slliw	s3,s3,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 988:	00000917          	auipc	s2,0x0
 98c:	15890913          	addi	s2,s2,344 # ae0 <freep>
  if(p == (char*)-1)
 990:	5afd                	li	s5,-1
 992:	a8a5                	j	a0a <malloc+0xce>
    base.s.ptr = freep = prevp = &base;
 994:	00000797          	auipc	a5,0x0
 998:	14c78793          	addi	a5,a5,332 # ae0 <freep>
 99c:	00000717          	auipc	a4,0x0
 9a0:	14c70713          	addi	a4,a4,332 # ae8 <base>
 9a4:	e398                	sd	a4,0(a5)
 9a6:	e798                	sd	a4,8(a5)
    base.s.size = 0;
 9a8:	0007a823          	sw	zero,16(a5)
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9ac:	87ba                	mv	a5,a4
 9ae:	b7d1                	j	972 <malloc+0x36>
      if(p->s.size == nunits)
 9b0:	02e48c63          	beq	s1,a4,9e8 <malloc+0xac>
        p->s.size -= nunits;
 9b4:	4147073b          	subw	a4,a4,s4
 9b8:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9ba:	02071693          	slli	a3,a4,0x20
 9be:	01c6d713          	srli	a4,a3,0x1c
 9c2:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9c4:	0147a423          	sw	s4,8(a5)
      freep = prevp;
 9c8:	00000717          	auipc	a4,0x0
 9cc:	10a73c23          	sd	a0,280(a4) # ae0 <freep>
      return (void*)(p + 1);
 9d0:	01078513          	addi	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 9d4:	70e2                	ld	ra,56(sp)
 9d6:	7442                	ld	s0,48(sp)
 9d8:	74a2                	ld	s1,40(sp)
 9da:	7902                	ld	s2,32(sp)
 9dc:	69e2                	ld	s3,24(sp)
 9de:	6a42                	ld	s4,16(sp)
 9e0:	6aa2                	ld	s5,8(sp)
 9e2:	6b02                	ld	s6,0(sp)
 9e4:	6121                	addi	sp,sp,64
 9e6:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 9e8:	6398                	ld	a4,0(a5)
 9ea:	e118                	sd	a4,0(a0)
 9ec:	bff1                	j	9c8 <malloc+0x8c>
  hp->s.size = nu;
 9ee:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9f2:	0541                	addi	a0,a0,16
 9f4:	00000097          	auipc	ra,0x0
 9f8:	ec6080e7          	jalr	-314(ra) # 8ba <free>
  return freep;
 9fc:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 a00:	d971                	beqz	a0,9d4 <malloc+0x98>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a02:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a04:	4798                	lw	a4,8(a5)
 a06:	fa9775e3          	bgeu	a4,s1,9b0 <malloc+0x74>
    if(p == freep)
 a0a:	00093703          	ld	a4,0(s2)
 a0e:	853e                	mv	a0,a5
 a10:	fef719e3          	bne	a4,a5,a02 <malloc+0xc6>
  p = sbrk(nu * sizeof(Header));
 a14:	854e                	mv	a0,s3
 a16:	00000097          	auipc	ra,0x0
 a1a:	aee080e7          	jalr	-1298(ra) # 504 <sbrk>
  if(p == (char*)-1)
 a1e:	fd5518e3          	bne	a0,s5,9ee <malloc+0xb2>
        return 0;
 a22:	4501                	li	a0,0
 a24:	bf45                	j	9d4 <malloc+0x98>
