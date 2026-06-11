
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
  2c:	46c080e7          	jalr	1132(ra) # 494 <read>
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
  6e:	1b00                	addi	s0,sp,432
    if (argc < 2) {
  70:	4785                	li	a5,1
  72:	0aa7d363          	bge	a5,a0,118 <main+0xb0>
  76:	ef26                	sd	s1,408(sp)
  78:	eb4a                	sd	s2,400(sp)
  7a:	e74e                	sd	s3,392(sp)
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
  c0:	cd2d                	beqz	a0,13a <main+0xd2>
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
  ec:	384080e7          	jalr	900(ra) # 46c <fork>
  f0:	cd59                	beqz	a0,18e <main+0x126>
            wait(0);
  f2:	4501                	li	a0,0
  f4:	00000097          	auipc	ra,0x0
  f8:	38c080e7          	jalr	908(ra) # 480 <wait>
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
 114:	366080e7          	jalr	870(ra) # 476 <exit>
 118:	ef26                	sd	s1,408(sp)
 11a:	eb4a                	sd	s2,400(sp)
 11c:	e74e                	sd	s3,392(sp)
        fprintf(2, "Usage: xargs COMMAND [INITIAL-ARGS]...\n");
 11e:	00001597          	auipc	a1,0x1
 122:	91a58593          	addi	a1,a1,-1766 # a38 <malloc+0x108>
 126:	4509                	li	a0,2
 128:	00000097          	auipc	ra,0x0
 12c:	722080e7          	jalr	1826(ra) # 84a <fprintf>
        exit(-1);
 130:	557d                	li	a0,-1
 132:	00000097          	auipc	ra,0x0
 136:	344080e7          	jalr	836(ra) # 476 <exit>
        argvs[i] = 0;
 13a:	00399593          	slli	a1,s3,0x3
 13e:	fd058793          	addi	a5,a1,-48
 142:	008785b3          	add	a1,a5,s0
 146:	f005b023          	sd	zero,-256(a1)
        if (fork() == 0) {
 14a:	00000097          	auipc	ra,0x0
 14e:	322080e7          	jalr	802(ra) # 46c <fork>
 152:	e905                	bnez	a0,182 <main+0x11a>
            exec(argv[1], argvs);
 154:	ed040593          	addi	a1,s0,-304
 158:	00893503          	ld	a0,8(s2)
 15c:	00000097          	auipc	ra,0x0
 160:	360080e7          	jalr	864(ra) # 4bc <exec>
            printf("xargs: exec %s fail\n", argv[1]);
 164:	00893583          	ld	a1,8(s2)
 168:	00001517          	auipc	a0,0x1
 16c:	8f850513          	addi	a0,a0,-1800 # a60 <malloc+0x130>
 170:	00000097          	auipc	ra,0x0
 174:	708080e7          	jalr	1800(ra) # 878 <printf>
            exit(0);
 178:	4501                	li	a0,0
 17a:	00000097          	auipc	ra,0x0
 17e:	2fc080e7          	jalr	764(ra) # 476 <exit>
        wait(0);
 182:	4501                	li	a0,0
 184:	00000097          	auipc	ra,0x0
 188:	2fc080e7          	jalr	764(ra) # 480 <wait>
 18c:	b749                	j	10e <main+0xa6>
                exec(argv[1], argvs);
 18e:	ed040593          	addi	a1,s0,-304
 192:	00893503          	ld	a0,8(s2)
 196:	00000097          	auipc	ra,0x0
 19a:	326080e7          	jalr	806(ra) # 4bc <exec>
                printf("xargs: exec %s fail\n", argv[1]);
 19e:	00893583          	ld	a1,8(s2)
 1a2:	00001517          	auipc	a0,0x1
 1a6:	8be50513          	addi	a0,a0,-1858 # a60 <malloc+0x130>
 1aa:	00000097          	auipc	ra,0x0
 1ae:	6ce080e7          	jalr	1742(ra) # 878 <printf>
                exit(0);
 1b2:	4501                	li	a0,0
 1b4:	00000097          	auipc	ra,0x0
 1b8:	2c2080e7          	jalr	706(ra) # 476 <exit>

00000000000001bc <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1bc:	1141                	addi	sp,sp,-16
 1be:	e422                	sd	s0,8(sp)
 1c0:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1c2:	87aa                	mv	a5,a0
 1c4:	0585                	addi	a1,a1,1
 1c6:	0785                	addi	a5,a5,1
 1c8:	fff5c703          	lbu	a4,-1(a1)
 1cc:	fee78fa3          	sb	a4,-1(a5)
 1d0:	fb75                	bnez	a4,1c4 <strcpy+0x8>
    ;
  return os;
}
 1d2:	6422                	ld	s0,8(sp)
 1d4:	0141                	addi	sp,sp,16
 1d6:	8082                	ret

00000000000001d8 <strcat>:

char*
strcat(char *s, const char *t)
{
 1d8:	1141                	addi	sp,sp,-16
 1da:	e422                	sd	s0,8(sp)
 1dc:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1de:	00054783          	lbu	a5,0(a0)
 1e2:	c385                	beqz	a5,202 <strcat+0x2a>
 1e4:	87aa                	mv	a5,a0
    s++;
 1e6:	0785                	addi	a5,a5,1
  while(*s)
 1e8:	0007c703          	lbu	a4,0(a5)
 1ec:	ff6d                	bnez	a4,1e6 <strcat+0xe>
  while((*s++ = *t++))
 1ee:	0585                	addi	a1,a1,1
 1f0:	0785                	addi	a5,a5,1
 1f2:	fff5c703          	lbu	a4,-1(a1)
 1f6:	fee78fa3          	sb	a4,-1(a5)
 1fa:	fb75                	bnez	a4,1ee <strcat+0x16>
    ;
  return os;
}
 1fc:	6422                	ld	s0,8(sp)
 1fe:	0141                	addi	sp,sp,16
 200:	8082                	ret
  while(*s)
 202:	87aa                	mv	a5,a0
 204:	b7ed                	j	1ee <strcat+0x16>

0000000000000206 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 206:	1141                	addi	sp,sp,-16
 208:	e422                	sd	s0,8(sp)
 20a:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 20c:	00054783          	lbu	a5,0(a0)
 210:	cb91                	beqz	a5,224 <strcmp+0x1e>
 212:	0005c703          	lbu	a4,0(a1)
 216:	00f71763          	bne	a4,a5,224 <strcmp+0x1e>
    p++, q++;
 21a:	0505                	addi	a0,a0,1
 21c:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 21e:	00054783          	lbu	a5,0(a0)
 222:	fbe5                	bnez	a5,212 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 224:	0005c503          	lbu	a0,0(a1)
}
 228:	40a7853b          	subw	a0,a5,a0
 22c:	6422                	ld	s0,8(sp)
 22e:	0141                	addi	sp,sp,16
 230:	8082                	ret

0000000000000232 <strlen>:

uint
strlen(const char *s)
{
 232:	1141                	addi	sp,sp,-16
 234:	e422                	sd	s0,8(sp)
 236:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 238:	00054783          	lbu	a5,0(a0)
 23c:	cf91                	beqz	a5,258 <strlen+0x26>
 23e:	0505                	addi	a0,a0,1
 240:	87aa                	mv	a5,a0
 242:	86be                	mv	a3,a5
 244:	0785                	addi	a5,a5,1
 246:	fff7c703          	lbu	a4,-1(a5)
 24a:	ff65                	bnez	a4,242 <strlen+0x10>
 24c:	40a6853b          	subw	a0,a3,a0
 250:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 252:	6422                	ld	s0,8(sp)
 254:	0141                	addi	sp,sp,16
 256:	8082                	ret
  for(n = 0; s[n]; n++)
 258:	4501                	li	a0,0
 25a:	bfe5                	j	252 <strlen+0x20>

000000000000025c <memset>:

void*
memset(void *dst, int c, uint n)
{
 25c:	1141                	addi	sp,sp,-16
 25e:	e422                	sd	s0,8(sp)
 260:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 262:	ca19                	beqz	a2,278 <memset+0x1c>
 264:	87aa                	mv	a5,a0
 266:	1602                	slli	a2,a2,0x20
 268:	9201                	srli	a2,a2,0x20
 26a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 26e:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 272:	0785                	addi	a5,a5,1
 274:	fee79de3          	bne	a5,a4,26e <memset+0x12>
  }
  return dst;
}
 278:	6422                	ld	s0,8(sp)
 27a:	0141                	addi	sp,sp,16
 27c:	8082                	ret

000000000000027e <strchr>:

char*
strchr(const char *s, char c)
{
 27e:	1141                	addi	sp,sp,-16
 280:	e422                	sd	s0,8(sp)
 282:	0800                	addi	s0,sp,16
  for(; *s; s++)
 284:	00054783          	lbu	a5,0(a0)
 288:	cb99                	beqz	a5,29e <strchr+0x20>
    if(*s == c)
 28a:	00f58763          	beq	a1,a5,298 <strchr+0x1a>
  for(; *s; s++)
 28e:	0505                	addi	a0,a0,1
 290:	00054783          	lbu	a5,0(a0)
 294:	fbfd                	bnez	a5,28a <strchr+0xc>
      return (char*)s;
  return 0;
 296:	4501                	li	a0,0
}
 298:	6422                	ld	s0,8(sp)
 29a:	0141                	addi	sp,sp,16
 29c:	8082                	ret
  return 0;
 29e:	4501                	li	a0,0
 2a0:	bfe5                	j	298 <strchr+0x1a>

00000000000002a2 <gets>:

char*
gets(char *buf, int max)
{
 2a2:	711d                	addi	sp,sp,-96
 2a4:	ec86                	sd	ra,88(sp)
 2a6:	e8a2                	sd	s0,80(sp)
 2a8:	e4a6                	sd	s1,72(sp)
 2aa:	e0ca                	sd	s2,64(sp)
 2ac:	fc4e                	sd	s3,56(sp)
 2ae:	f852                	sd	s4,48(sp)
 2b0:	f456                	sd	s5,40(sp)
 2b2:	f05a                	sd	s6,32(sp)
 2b4:	ec5e                	sd	s7,24(sp)
 2b6:	e862                	sd	s8,16(sp)
 2b8:	1080                	addi	s0,sp,96
 2ba:	8baa                	mv	s7,a0
 2bc:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2be:	892a                	mv	s2,a0
 2c0:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2c2:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2c6:	4b29                	li	s6,10
 2c8:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2ca:	89a6                	mv	s3,s1
 2cc:	2485                	addiw	s1,s1,1
 2ce:	0344d763          	bge	s1,s4,2fc <gets+0x5a>
    cc = read(0, &c, 1);
 2d2:	4605                	li	a2,1
 2d4:	85d6                	mv	a1,s5
 2d6:	4501                	li	a0,0
 2d8:	00000097          	auipc	ra,0x0
 2dc:	1bc080e7          	jalr	444(ra) # 494 <read>
    if(cc < 1)
 2e0:	00a05e63          	blez	a0,2fc <gets+0x5a>
    buf[i++] = c;
 2e4:	faf44783          	lbu	a5,-81(s0)
 2e8:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2ec:	01678763          	beq	a5,s6,2fa <gets+0x58>
 2f0:	0905                	addi	s2,s2,1
 2f2:	fd879ce3          	bne	a5,s8,2ca <gets+0x28>
    buf[i++] = c;
 2f6:	89a6                	mv	s3,s1
 2f8:	a011                	j	2fc <gets+0x5a>
 2fa:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2fc:	99de                	add	s3,s3,s7
 2fe:	00098023          	sb	zero,0(s3)
  return buf;
}
 302:	855e                	mv	a0,s7
 304:	60e6                	ld	ra,88(sp)
 306:	6446                	ld	s0,80(sp)
 308:	64a6                	ld	s1,72(sp)
 30a:	6906                	ld	s2,64(sp)
 30c:	79e2                	ld	s3,56(sp)
 30e:	7a42                	ld	s4,48(sp)
 310:	7aa2                	ld	s5,40(sp)
 312:	7b02                	ld	s6,32(sp)
 314:	6be2                	ld	s7,24(sp)
 316:	6c42                	ld	s8,16(sp)
 318:	6125                	addi	sp,sp,96
 31a:	8082                	ret

000000000000031c <stat>:

int
stat(const char *n, struct stat *st)
{
 31c:	1101                	addi	sp,sp,-32
 31e:	ec06                	sd	ra,24(sp)
 320:	e822                	sd	s0,16(sp)
 322:	e04a                	sd	s2,0(sp)
 324:	1000                	addi	s0,sp,32
 326:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 328:	4581                	li	a1,0
 32a:	00000097          	auipc	ra,0x0
 32e:	19c080e7          	jalr	412(ra) # 4c6 <open>
  if(fd < 0)
 332:	02054663          	bltz	a0,35e <stat+0x42>
 336:	e426                	sd	s1,8(sp)
 338:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 33a:	85ca                	mv	a1,s2
 33c:	00000097          	auipc	ra,0x0
 340:	194080e7          	jalr	404(ra) # 4d0 <fstat>
 344:	892a                	mv	s2,a0
  close(fd);
 346:	8526                	mv	a0,s1
 348:	00000097          	auipc	ra,0x0
 34c:	160080e7          	jalr	352(ra) # 4a8 <close>
  return r;
 350:	64a2                	ld	s1,8(sp)
}
 352:	854a                	mv	a0,s2
 354:	60e2                	ld	ra,24(sp)
 356:	6442                	ld	s0,16(sp)
 358:	6902                	ld	s2,0(sp)
 35a:	6105                	addi	sp,sp,32
 35c:	8082                	ret
    return -1;
 35e:	597d                	li	s2,-1
 360:	bfcd                	j	352 <stat+0x36>

0000000000000362 <atoi>:

int
atoi(const char *s)
{
 362:	1141                	addi	sp,sp,-16
 364:	e422                	sd	s0,8(sp)
 366:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 368:	00054703          	lbu	a4,0(a0)
 36c:	02d00793          	li	a5,45
  int neg = 1;
 370:	4585                	li	a1,1
  if (*s == '-') {
 372:	04f70363          	beq	a4,a5,3b8 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 376:	00054703          	lbu	a4,0(a0)
 37a:	fd07079b          	addiw	a5,a4,-48
 37e:	0ff7f793          	zext.b	a5,a5
 382:	46a5                	li	a3,9
 384:	02f6ed63          	bltu	a3,a5,3be <atoi+0x5c>
  n = 0;
 388:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 38a:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 38c:	0505                	addi	a0,a0,1
 38e:	0026979b          	slliw	a5,a3,0x2
 392:	9fb5                	addw	a5,a5,a3
 394:	0017979b          	slliw	a5,a5,0x1
 398:	9fb9                	addw	a5,a5,a4
 39a:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 39e:	00054703          	lbu	a4,0(a0)
 3a2:	fd07079b          	addiw	a5,a4,-48
 3a6:	0ff7f793          	zext.b	a5,a5
 3aa:	fef671e3          	bgeu	a2,a5,38c <atoi+0x2a>
  return n * neg;
}
 3ae:	02d5853b          	mulw	a0,a1,a3
 3b2:	6422                	ld	s0,8(sp)
 3b4:	0141                	addi	sp,sp,16
 3b6:	8082                	ret
    s++;
 3b8:	0505                	addi	a0,a0,1
    neg = -1;
 3ba:	55fd                	li	a1,-1
 3bc:	bf6d                	j	376 <atoi+0x14>
  n = 0;
 3be:	4681                	li	a3,0
 3c0:	b7fd                	j	3ae <atoi+0x4c>

00000000000003c2 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3c2:	1141                	addi	sp,sp,-16
 3c4:	e422                	sd	s0,8(sp)
 3c6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3c8:	02b57463          	bgeu	a0,a1,3f0 <memmove+0x2e>
    while(n-- > 0)
 3cc:	00c05f63          	blez	a2,3ea <memmove+0x28>
 3d0:	1602                	slli	a2,a2,0x20
 3d2:	9201                	srli	a2,a2,0x20
 3d4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3d8:	872a                	mv	a4,a0
      *dst++ = *src++;
 3da:	0585                	addi	a1,a1,1
 3dc:	0705                	addi	a4,a4,1
 3de:	fff5c683          	lbu	a3,-1(a1)
 3e2:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3e6:	fef71ae3          	bne	a4,a5,3da <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3ea:	6422                	ld	s0,8(sp)
 3ec:	0141                	addi	sp,sp,16
 3ee:	8082                	ret
    dst += n;
 3f0:	00c50733          	add	a4,a0,a2
    src += n;
 3f4:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3f6:	fec05ae3          	blez	a2,3ea <memmove+0x28>
 3fa:	fff6079b          	addiw	a5,a2,-1
 3fe:	1782                	slli	a5,a5,0x20
 400:	9381                	srli	a5,a5,0x20
 402:	fff7c793          	not	a5,a5
 406:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 408:	15fd                	addi	a1,a1,-1
 40a:	177d                	addi	a4,a4,-1
 40c:	0005c683          	lbu	a3,0(a1)
 410:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 414:	fee79ae3          	bne	a5,a4,408 <memmove+0x46>
 418:	bfc9                	j	3ea <memmove+0x28>

000000000000041a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 41a:	1141                	addi	sp,sp,-16
 41c:	e422                	sd	s0,8(sp)
 41e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 420:	ca05                	beqz	a2,450 <memcmp+0x36>
 422:	fff6069b          	addiw	a3,a2,-1
 426:	1682                	slli	a3,a3,0x20
 428:	9281                	srli	a3,a3,0x20
 42a:	0685                	addi	a3,a3,1
 42c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 42e:	00054783          	lbu	a5,0(a0)
 432:	0005c703          	lbu	a4,0(a1)
 436:	00e79863          	bne	a5,a4,446 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 43a:	0505                	addi	a0,a0,1
    p2++;
 43c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 43e:	fed518e3          	bne	a0,a3,42e <memcmp+0x14>
  }
  return 0;
 442:	4501                	li	a0,0
 444:	a019                	j	44a <memcmp+0x30>
      return *p1 - *p2;
 446:	40e7853b          	subw	a0,a5,a4
}
 44a:	6422                	ld	s0,8(sp)
 44c:	0141                	addi	sp,sp,16
 44e:	8082                	ret
  return 0;
 450:	4501                	li	a0,0
 452:	bfe5                	j	44a <memcmp+0x30>

0000000000000454 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 454:	1141                	addi	sp,sp,-16
 456:	e406                	sd	ra,8(sp)
 458:	e022                	sd	s0,0(sp)
 45a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 45c:	00000097          	auipc	ra,0x0
 460:	f66080e7          	jalr	-154(ra) # 3c2 <memmove>
}
 464:	60a2                	ld	ra,8(sp)
 466:	6402                	ld	s0,0(sp)
 468:	0141                	addi	sp,sp,16
 46a:	8082                	ret

000000000000046c <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 46c:	1f500893          	li	a7,501
 ecall
 470:	00000073          	ecall
 ret
 474:	8082                	ret

0000000000000476 <exit>:
.global exit
exit:
 li a7, SYS_exit
 476:	05d00893          	li	a7,93
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <wait>:
.global wait
wait:
 li a7, SYS_wait
 480:	1f600893          	li	a7,502
 ecall
 484:	00000073          	ecall
 ret
 488:	8082                	ret

000000000000048a <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 48a:	03b00893          	li	a7,59
 ecall
 48e:	00000073          	ecall
 ret
 492:	8082                	ret

0000000000000494 <read>:
.global read
read:
 li a7, SYS_read
 494:	03f00893          	li	a7,63
 ecall
 498:	00000073          	ecall
 ret
 49c:	8082                	ret

000000000000049e <write>:
.global write
write:
 li a7, SYS_write
 49e:	04000893          	li	a7,64
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <close>:
.global close
close:
 li a7, SYS_close
 4a8:	03900893          	li	a7,57
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4b2:	1f700893          	li	a7,503
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <exec>:
.global exec
exec:
 li a7, SYS_exec
 4bc:	0dd00893          	li	a7,221
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <open>:
.global open
open:
 li a7, SYS_open
 4c6:	1fb00893          	li	a7,507
 ecall
 4ca:	00000073          	ecall
 ret
 4ce:	8082                	ret

00000000000004d0 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4d0:	05000893          	li	a7,80
 ecall
 4d4:	00000073          	ecall
 ret
 4d8:	8082                	ret

00000000000004da <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4da:	1fc00893          	li	a7,508
 ecall
 4de:	00000073          	ecall
 ret
 4e2:	8082                	ret

00000000000004e4 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4e4:	03100893          	li	a7,49
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <dup>:
.global dup
dup:
 li a7, SYS_dup
 4ee:	48dd                	li	a7,23
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4f6:	02100893          	li	a7,33
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 500:	0ac00893          	li	a7,172
 ecall
 504:	00000073          	ecall
 ret
 508:	8082                	ret

000000000000050a <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 50a:	1f800893          	li	a7,504
 ecall
 50e:	00000073          	ecall
 ret
 512:	8082                	ret

0000000000000514 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 514:	1f900893          	li	a7,505
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 51e:	1fa00893          	li	a7,506
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 528:	20000893          	li	a7,512
 ecall
 52c:	00000073          	ecall
 ret
 530:	8082                	ret

0000000000000532 <dev>:
.global dev
dev:
 li a7, SYS_dev
 532:	20100893          	li	a7,513
 ecall
 536:	00000073          	ecall
 ret
 53a:	8082                	ret

000000000000053c <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 53c:	20200893          	li	a7,514
 ecall
 540:	00000073          	ecall
 ret
 544:	8082                	ret

0000000000000546 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 546:	48c5                	li	a7,17
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <remove>:
.global remove
remove:
 li a7, SYS_remove
 54e:	1fd00893          	li	a7,509
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <trace>:
.global trace
trace:
 li a7, SYS_trace
 558:	1fe00893          	li	a7,510
 ecall
 55c:	00000073          	ecall
 ret
 560:	8082                	ret

0000000000000562 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 562:	1ff00893          	li	a7,511
 ecall
 566:	00000073          	ecall
 ret
 56a:	8082                	ret

000000000000056c <rename>:
.global rename
rename:
 li a7, SYS_rename
 56c:	20300893          	li	a7,515
 ecall
 570:	00000073          	ecall
 ret
 574:	8082                	ret

0000000000000576 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 576:	0d200893          	li	a7,210
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <times>:
.global times
times:
 li a7, SYS_times
 580:	09900893          	li	a7,153
 ecall
 584:	00000073          	ecall
 ret
 588:	8082                	ret

000000000000058a <uname>:
.global uname
uname:
 li a7, SYS_uname
 58a:	0a000893          	li	a7,160
 ecall
 58e:	00000073          	ecall
 ret
 592:	8082                	ret

0000000000000594 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 594:	19000893          	li	a7,400
 ecall
 598:	00000073          	ecall
 ret
 59c:	8082                	ret

000000000000059e <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 59e:	19100893          	li	a7,401
 ecall
 5a2:	00000073          	ecall
 ret
 5a6:	8082                	ret

00000000000005a8 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 5a8:	19200893          	li	a7,402
 ecall
 5ac:	00000073          	ecall
 ret
 5b0:	8082                	ret

00000000000005b2 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5b2:	1101                	addi	sp,sp,-32
 5b4:	ec06                	sd	ra,24(sp)
 5b6:	e822                	sd	s0,16(sp)
 5b8:	1000                	addi	s0,sp,32
 5ba:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5be:	4605                	li	a2,1
 5c0:	fef40593          	addi	a1,s0,-17
 5c4:	00000097          	auipc	ra,0x0
 5c8:	eda080e7          	jalr	-294(ra) # 49e <write>
}
 5cc:	60e2                	ld	ra,24(sp)
 5ce:	6442                	ld	s0,16(sp)
 5d0:	6105                	addi	sp,sp,32
 5d2:	8082                	ret

00000000000005d4 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5d4:	7139                	addi	sp,sp,-64
 5d6:	fc06                	sd	ra,56(sp)
 5d8:	f822                	sd	s0,48(sp)
 5da:	f426                	sd	s1,40(sp)
 5dc:	ec4e                	sd	s3,24(sp)
 5de:	0080                	addi	s0,sp,64
 5e0:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5e2:	c299                	beqz	a3,5e8 <printint+0x14>
 5e4:	0805c963          	bltz	a1,676 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5e8:	2581                	sext.w	a1,a1
  neg = 0;
 5ea:	4881                	li	a7,0
  }

  i = 0;
 5ec:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5f0:	86ce                	mv	a3,s3
  i = 0;
 5f2:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5f4:	2601                	sext.w	a2,a2
 5f6:	00000517          	auipc	a0,0x0
 5fa:	4e250513          	addi	a0,a0,1250 # ad8 <digits>
 5fe:	883a                	mv	a6,a4
 600:	2705                	addiw	a4,a4,1
 602:	02c5f7bb          	remuw	a5,a1,a2
 606:	1782                	slli	a5,a5,0x20
 608:	9381                	srli	a5,a5,0x20
 60a:	97aa                	add	a5,a5,a0
 60c:	0007c783          	lbu	a5,0(a5)
 610:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 614:	0005879b          	sext.w	a5,a1
 618:	02c5d5bb          	divuw	a1,a1,a2
 61c:	0685                	addi	a3,a3,1
 61e:	fec7f0e3          	bgeu	a5,a2,5fe <printint+0x2a>
  if(neg)
 622:	00088c63          	beqz	a7,63a <printint+0x66>
    buf[i++] = '-';
 626:	fd070793          	addi	a5,a4,-48
 62a:	00878733          	add	a4,a5,s0
 62e:	02d00793          	li	a5,45
 632:	fef70823          	sb	a5,-16(a4)
 636:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 63a:	02e05863          	blez	a4,66a <printint+0x96>
 63e:	f04a                	sd	s2,32(sp)
 640:	fc040913          	addi	s2,s0,-64
 644:	993a                	add	s2,s2,a4
 646:	19fd                	addi	s3,s3,-1
 648:	99ba                	add	s3,s3,a4
 64a:	377d                	addiw	a4,a4,-1
 64c:	1702                	slli	a4,a4,0x20
 64e:	9301                	srli	a4,a4,0x20
 650:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 654:	fff94583          	lbu	a1,-1(s2)
 658:	8526                	mv	a0,s1
 65a:	00000097          	auipc	ra,0x0
 65e:	f58080e7          	jalr	-168(ra) # 5b2 <putc>
  while(--i >= 0)
 662:	197d                	addi	s2,s2,-1
 664:	ff3918e3          	bne	s2,s3,654 <printint+0x80>
 668:	7902                	ld	s2,32(sp)
}
 66a:	70e2                	ld	ra,56(sp)
 66c:	7442                	ld	s0,48(sp)
 66e:	74a2                	ld	s1,40(sp)
 670:	69e2                	ld	s3,24(sp)
 672:	6121                	addi	sp,sp,64
 674:	8082                	ret
    x = -xx;
 676:	40b005bb          	negw	a1,a1
    neg = 1;
 67a:	4885                	li	a7,1
    x = -xx;
 67c:	bf85                	j	5ec <printint+0x18>

000000000000067e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 67e:	715d                	addi	sp,sp,-80
 680:	e486                	sd	ra,72(sp)
 682:	e0a2                	sd	s0,64(sp)
 684:	f84a                	sd	s2,48(sp)
 686:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 688:	0005c903          	lbu	s2,0(a1)
 68c:	1a090a63          	beqz	s2,840 <vprintf+0x1c2>
 690:	fc26                	sd	s1,56(sp)
 692:	f44e                	sd	s3,40(sp)
 694:	f052                	sd	s4,32(sp)
 696:	ec56                	sd	s5,24(sp)
 698:	e85a                	sd	s6,16(sp)
 69a:	e45e                	sd	s7,8(sp)
 69c:	8aaa                	mv	s5,a0
 69e:	8bb2                	mv	s7,a2
 6a0:	00158493          	addi	s1,a1,1
  state = 0;
 6a4:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 6a6:	02500a13          	li	s4,37
 6aa:	4b55                	li	s6,21
 6ac:	a839                	j	6ca <vprintf+0x4c>
        putc(fd, c);
 6ae:	85ca                	mv	a1,s2
 6b0:	8556                	mv	a0,s5
 6b2:	00000097          	auipc	ra,0x0
 6b6:	f00080e7          	jalr	-256(ra) # 5b2 <putc>
 6ba:	a019                	j	6c0 <vprintf+0x42>
    } else if(state == '%'){
 6bc:	01498d63          	beq	s3,s4,6d6 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6c0:	0485                	addi	s1,s1,1
 6c2:	fff4c903          	lbu	s2,-1(s1)
 6c6:	16090763          	beqz	s2,834 <vprintf+0x1b6>
    if(state == 0){
 6ca:	fe0999e3          	bnez	s3,6bc <vprintf+0x3e>
      if(c == '%'){
 6ce:	ff4910e3          	bne	s2,s4,6ae <vprintf+0x30>
        state = '%';
 6d2:	89d2                	mv	s3,s4
 6d4:	b7f5                	j	6c0 <vprintf+0x42>
      if(c == 'd'){
 6d6:	13490463          	beq	s2,s4,7fe <vprintf+0x180>
 6da:	f9d9079b          	addiw	a5,s2,-99
 6de:	0ff7f793          	zext.b	a5,a5
 6e2:	12fb6763          	bltu	s6,a5,810 <vprintf+0x192>
 6e6:	f9d9079b          	addiw	a5,s2,-99
 6ea:	0ff7f713          	zext.b	a4,a5
 6ee:	12eb6163          	bltu	s6,a4,810 <vprintf+0x192>
 6f2:	00271793          	slli	a5,a4,0x2
 6f6:	00000717          	auipc	a4,0x0
 6fa:	38a70713          	addi	a4,a4,906 # a80 <malloc+0x150>
 6fe:	97ba                	add	a5,a5,a4
 700:	439c                	lw	a5,0(a5)
 702:	97ba                	add	a5,a5,a4
 704:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 706:	008b8913          	addi	s2,s7,8
 70a:	4685                	li	a3,1
 70c:	4629                	li	a2,10
 70e:	000ba583          	lw	a1,0(s7)
 712:	8556                	mv	a0,s5
 714:	00000097          	auipc	ra,0x0
 718:	ec0080e7          	jalr	-320(ra) # 5d4 <printint>
 71c:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 71e:	4981                	li	s3,0
 720:	b745                	j	6c0 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 722:	008b8913          	addi	s2,s7,8
 726:	4681                	li	a3,0
 728:	4629                	li	a2,10
 72a:	000ba583          	lw	a1,0(s7)
 72e:	8556                	mv	a0,s5
 730:	00000097          	auipc	ra,0x0
 734:	ea4080e7          	jalr	-348(ra) # 5d4 <printint>
 738:	8bca                	mv	s7,s2
      state = 0;
 73a:	4981                	li	s3,0
 73c:	b751                	j	6c0 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 73e:	008b8913          	addi	s2,s7,8
 742:	4681                	li	a3,0
 744:	4641                	li	a2,16
 746:	000ba583          	lw	a1,0(s7)
 74a:	8556                	mv	a0,s5
 74c:	00000097          	auipc	ra,0x0
 750:	e88080e7          	jalr	-376(ra) # 5d4 <printint>
 754:	8bca                	mv	s7,s2
      state = 0;
 756:	4981                	li	s3,0
 758:	b7a5                	j	6c0 <vprintf+0x42>
 75a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 75c:	008b8c13          	addi	s8,s7,8
 760:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 764:	03000593          	li	a1,48
 768:	8556                	mv	a0,s5
 76a:	00000097          	auipc	ra,0x0
 76e:	e48080e7          	jalr	-440(ra) # 5b2 <putc>
  putc(fd, 'x');
 772:	07800593          	li	a1,120
 776:	8556                	mv	a0,s5
 778:	00000097          	auipc	ra,0x0
 77c:	e3a080e7          	jalr	-454(ra) # 5b2 <putc>
 780:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 782:	00000b97          	auipc	s7,0x0
 786:	356b8b93          	addi	s7,s7,854 # ad8 <digits>
 78a:	03c9d793          	srli	a5,s3,0x3c
 78e:	97de                	add	a5,a5,s7
 790:	0007c583          	lbu	a1,0(a5)
 794:	8556                	mv	a0,s5
 796:	00000097          	auipc	ra,0x0
 79a:	e1c080e7          	jalr	-484(ra) # 5b2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 79e:	0992                	slli	s3,s3,0x4
 7a0:	397d                	addiw	s2,s2,-1
 7a2:	fe0914e3          	bnez	s2,78a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 7a6:	8be2                	mv	s7,s8
      state = 0;
 7a8:	4981                	li	s3,0
 7aa:	6c02                	ld	s8,0(sp)
 7ac:	bf11                	j	6c0 <vprintf+0x42>
        s = va_arg(ap, char*);
 7ae:	008b8993          	addi	s3,s7,8
 7b2:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7b6:	02090163          	beqz	s2,7d8 <vprintf+0x15a>
        while(*s != 0){
 7ba:	00094583          	lbu	a1,0(s2)
 7be:	c9a5                	beqz	a1,82e <vprintf+0x1b0>
          putc(fd, *s);
 7c0:	8556                	mv	a0,s5
 7c2:	00000097          	auipc	ra,0x0
 7c6:	df0080e7          	jalr	-528(ra) # 5b2 <putc>
          s++;
 7ca:	0905                	addi	s2,s2,1
        while(*s != 0){
 7cc:	00094583          	lbu	a1,0(s2)
 7d0:	f9e5                	bnez	a1,7c0 <vprintf+0x142>
        s = va_arg(ap, char*);
 7d2:	8bce                	mv	s7,s3
      state = 0;
 7d4:	4981                	li	s3,0
 7d6:	b5ed                	j	6c0 <vprintf+0x42>
          s = "(null)";
 7d8:	00000917          	auipc	s2,0x0
 7dc:	2a090913          	addi	s2,s2,672 # a78 <malloc+0x148>
        while(*s != 0){
 7e0:	02800593          	li	a1,40
 7e4:	bff1                	j	7c0 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7e6:	008b8913          	addi	s2,s7,8
 7ea:	000bc583          	lbu	a1,0(s7)
 7ee:	8556                	mv	a0,s5
 7f0:	00000097          	auipc	ra,0x0
 7f4:	dc2080e7          	jalr	-574(ra) # 5b2 <putc>
 7f8:	8bca                	mv	s7,s2
      state = 0;
 7fa:	4981                	li	s3,0
 7fc:	b5d1                	j	6c0 <vprintf+0x42>
        putc(fd, c);
 7fe:	02500593          	li	a1,37
 802:	8556                	mv	a0,s5
 804:	00000097          	auipc	ra,0x0
 808:	dae080e7          	jalr	-594(ra) # 5b2 <putc>
      state = 0;
 80c:	4981                	li	s3,0
 80e:	bd4d                	j	6c0 <vprintf+0x42>
        putc(fd, '%');
 810:	02500593          	li	a1,37
 814:	8556                	mv	a0,s5
 816:	00000097          	auipc	ra,0x0
 81a:	d9c080e7          	jalr	-612(ra) # 5b2 <putc>
        putc(fd, c);
 81e:	85ca                	mv	a1,s2
 820:	8556                	mv	a0,s5
 822:	00000097          	auipc	ra,0x0
 826:	d90080e7          	jalr	-624(ra) # 5b2 <putc>
      state = 0;
 82a:	4981                	li	s3,0
 82c:	bd51                	j	6c0 <vprintf+0x42>
        s = va_arg(ap, char*);
 82e:	8bce                	mv	s7,s3
      state = 0;
 830:	4981                	li	s3,0
 832:	b579                	j	6c0 <vprintf+0x42>
 834:	74e2                	ld	s1,56(sp)
 836:	79a2                	ld	s3,40(sp)
 838:	7a02                	ld	s4,32(sp)
 83a:	6ae2                	ld	s5,24(sp)
 83c:	6b42                	ld	s6,16(sp)
 83e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 840:	60a6                	ld	ra,72(sp)
 842:	6406                	ld	s0,64(sp)
 844:	7942                	ld	s2,48(sp)
 846:	6161                	addi	sp,sp,80
 848:	8082                	ret

000000000000084a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 84a:	715d                	addi	sp,sp,-80
 84c:	ec06                	sd	ra,24(sp)
 84e:	e822                	sd	s0,16(sp)
 850:	1000                	addi	s0,sp,32
 852:	e010                	sd	a2,0(s0)
 854:	e414                	sd	a3,8(s0)
 856:	e818                	sd	a4,16(s0)
 858:	ec1c                	sd	a5,24(s0)
 85a:	03043023          	sd	a6,32(s0)
 85e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 862:	8622                	mv	a2,s0
 864:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 868:	00000097          	auipc	ra,0x0
 86c:	e16080e7          	jalr	-490(ra) # 67e <vprintf>
}
 870:	60e2                	ld	ra,24(sp)
 872:	6442                	ld	s0,16(sp)
 874:	6161                	addi	sp,sp,80
 876:	8082                	ret

0000000000000878 <printf>:

void
printf(const char *fmt, ...)
{
 878:	711d                	addi	sp,sp,-96
 87a:	ec06                	sd	ra,24(sp)
 87c:	e822                	sd	s0,16(sp)
 87e:	1000                	addi	s0,sp,32
 880:	e40c                	sd	a1,8(s0)
 882:	e810                	sd	a2,16(s0)
 884:	ec14                	sd	a3,24(s0)
 886:	f018                	sd	a4,32(s0)
 888:	f41c                	sd	a5,40(s0)
 88a:	03043823          	sd	a6,48(s0)
 88e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 892:	00840613          	addi	a2,s0,8
 896:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 89a:	85aa                	mv	a1,a0
 89c:	4505                	li	a0,1
 89e:	00000097          	auipc	ra,0x0
 8a2:	de0080e7          	jalr	-544(ra) # 67e <vprintf>
}
 8a6:	60e2                	ld	ra,24(sp)
 8a8:	6442                	ld	s0,16(sp)
 8aa:	6125                	addi	sp,sp,96
 8ac:	8082                	ret

00000000000008ae <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8ae:	1141                	addi	sp,sp,-16
 8b0:	e422                	sd	s0,8(sp)
 8b2:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8b4:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8b8:	00000797          	auipc	a5,0x0
 8bc:	6687b783          	ld	a5,1640(a5) # f20 <freep>
 8c0:	a02d                	j	8ea <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8c2:	4618                	lw	a4,8(a2)
 8c4:	9f2d                	addw	a4,a4,a1
 8c6:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8ca:	6398                	ld	a4,0(a5)
 8cc:	6310                	ld	a2,0(a4)
 8ce:	a83d                	j	90c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8d0:	ff852703          	lw	a4,-8(a0)
 8d4:	9f31                	addw	a4,a4,a2
 8d6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8d8:	ff053683          	ld	a3,-16(a0)
 8dc:	a091                	j	920 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8de:	6398                	ld	a4,0(a5)
 8e0:	00e7e463          	bltu	a5,a4,8e8 <free+0x3a>
 8e4:	00e6ea63          	bltu	a3,a4,8f8 <free+0x4a>
{
 8e8:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8ea:	fed7fae3          	bgeu	a5,a3,8de <free+0x30>
 8ee:	6398                	ld	a4,0(a5)
 8f0:	00e6e463          	bltu	a3,a4,8f8 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8f4:	fee7eae3          	bltu	a5,a4,8e8 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8f8:	ff852583          	lw	a1,-8(a0)
 8fc:	6390                	ld	a2,0(a5)
 8fe:	02059813          	slli	a6,a1,0x20
 902:	01c85713          	srli	a4,a6,0x1c
 906:	9736                	add	a4,a4,a3
 908:	fae60de3          	beq	a2,a4,8c2 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 90c:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 910:	4790                	lw	a2,8(a5)
 912:	02061593          	slli	a1,a2,0x20
 916:	01c5d713          	srli	a4,a1,0x1c
 91a:	973e                	add	a4,a4,a5
 91c:	fae68ae3          	beq	a3,a4,8d0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 920:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 922:	00000717          	auipc	a4,0x0
 926:	5ef73f23          	sd	a5,1534(a4) # f20 <freep>
}
 92a:	6422                	ld	s0,8(sp)
 92c:	0141                	addi	sp,sp,16
 92e:	8082                	ret

0000000000000930 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 930:	7139                	addi	sp,sp,-64
 932:	fc06                	sd	ra,56(sp)
 934:	f822                	sd	s0,48(sp)
 936:	f426                	sd	s1,40(sp)
 938:	ec4e                	sd	s3,24(sp)
 93a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 93c:	02051493          	slli	s1,a0,0x20
 940:	9081                	srli	s1,s1,0x20
 942:	04bd                	addi	s1,s1,15
 944:	8091                	srli	s1,s1,0x4
 946:	0014899b          	addiw	s3,s1,1
 94a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 94c:	00000517          	auipc	a0,0x0
 950:	5d453503          	ld	a0,1492(a0) # f20 <freep>
 954:	c915                	beqz	a0,988 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 956:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 958:	4798                	lw	a4,8(a5)
 95a:	08977f63          	bgeu	a4,s1,9f8 <malloc+0xc8>
 95e:	f04a                	sd	s2,32(sp)
 960:	e852                	sd	s4,16(sp)
 962:	e456                	sd	s5,8(sp)
 964:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 966:	8a4e                	mv	s4,s3
 968:	0009871b          	sext.w	a4,s3
 96c:	6685                	lui	a3,0x1
 96e:	00d77363          	bgeu	a4,a3,974 <malloc+0x44>
 972:	6a05                	lui	s4,0x1
 974:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 978:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 97c:	00000917          	auipc	s2,0x0
 980:	5a490913          	addi	s2,s2,1444 # f20 <freep>
  if(p == (char*)-1)
 984:	5afd                	li	s5,-1
 986:	a099                	j	9cc <malloc+0x9c>
 988:	f04a                	sd	s2,32(sp)
 98a:	e852                	sd	s4,16(sp)
 98c:	e456                	sd	s5,8(sp)
 98e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 990:	00000717          	auipc	a4,0x0
 994:	59070713          	addi	a4,a4,1424 # f20 <freep>
 998:	00000797          	auipc	a5,0x0
 99c:	59078793          	addi	a5,a5,1424 # f28 <base>
 9a0:	e31c                	sd	a5,0(a4)
 9a2:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 9a4:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 9a8:	bf7d                	j	966 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 9aa:	6398                	ld	a4,0(a5)
 9ac:	e118                	sd	a4,0(a0)
 9ae:	a08d                	j	a10 <malloc+0xe0>
  hp->s.size = nu;
 9b0:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9b4:	0541                	addi	a0,a0,16
 9b6:	00000097          	auipc	ra,0x0
 9ba:	ef8080e7          	jalr	-264(ra) # 8ae <free>
  return freep;
 9be:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9c2:	c13d                	beqz	a0,a28 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9c4:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9c6:	4798                	lw	a4,8(a5)
 9c8:	02977463          	bgeu	a4,s1,9f0 <malloc+0xc0>
    if(p == freep)
 9cc:	00093703          	ld	a4,0(s2)
 9d0:	853e                	mv	a0,a5
 9d2:	fef719e3          	bne	a4,a5,9c4 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9d6:	8552                	mv	a0,s4
 9d8:	00000097          	auipc	ra,0x0
 9dc:	b32080e7          	jalr	-1230(ra) # 50a <sbrk>
  if(p == (char*)-1)
 9e0:	fd5518e3          	bne	a0,s5,9b0 <malloc+0x80>
        return 0;
 9e4:	4501                	li	a0,0
 9e6:	7902                	ld	s2,32(sp)
 9e8:	6a42                	ld	s4,16(sp)
 9ea:	6aa2                	ld	s5,8(sp)
 9ec:	6b02                	ld	s6,0(sp)
 9ee:	a03d                	j	a1c <malloc+0xec>
 9f0:	7902                	ld	s2,32(sp)
 9f2:	6a42                	ld	s4,16(sp)
 9f4:	6aa2                	ld	s5,8(sp)
 9f6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9f8:	fae489e3          	beq	s1,a4,9aa <malloc+0x7a>
        p->s.size -= nunits;
 9fc:	4137073b          	subw	a4,a4,s3
 a00:	c798                	sw	a4,8(a5)
        p += p->s.size;
 a02:	02071693          	slli	a3,a4,0x20
 a06:	01c6d713          	srli	a4,a3,0x1c
 a0a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a0c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a10:	00000717          	auipc	a4,0x0
 a14:	50a73823          	sd	a0,1296(a4) # f20 <freep>
      return (void*)(p + 1);
 a18:	01078513          	addi	a0,a5,16
  }
}
 a1c:	70e2                	ld	ra,56(sp)
 a1e:	7442                	ld	s0,48(sp)
 a20:	74a2                	ld	s1,40(sp)
 a22:	69e2                	ld	s3,24(sp)
 a24:	6121                	addi	sp,sp,64
 a26:	8082                	ret
 a28:	7902                	ld	s2,32(sp)
 a2a:	6a42                	ld	s4,16(sp)
 a2c:	6aa2                	ld	s5,8(sp)
 a2e:	6b02                	ld	s6,0(sp)
 a30:	b7f5                	j	a1c <malloc+0xec>
