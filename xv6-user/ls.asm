
xv6-user/_ls:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <fmtname>:
#include "kernel/include/fat32.h"        // 为了 dirent, ATTR_DIRECTORY
#include "xv6-user/user.h"

char*
fmtname(char *name)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	1800                	addi	s0,sp,48
   e:	892a                	mv	s2,a0
  static char buf[FAT32_MAX_FILENAME+1];
  int len = strlen(name);
  10:	00000097          	auipc	ra,0x0
  14:	262080e7          	jalr	610(ra) # 272 <strlen>
  18:	0005049b          	sext.w	s1,a0
  if(len >= FAT32_MAX_FILENAME)
  1c:	0fe00793          	li	a5,254
  20:	0097da63          	bge	a5,s1,34 <fmtname+0x34>
    return name;
  memmove(buf, name, len);
  memset(buf + len, ' ', FAT32_MAX_FILENAME - len);
  buf[FAT32_MAX_FILENAME] = '\0';
  return buf;
}
  24:	854a                	mv	a0,s2
  26:	70a2                	ld	ra,40(sp)
  28:	7402                	ld	s0,32(sp)
  2a:	64e2                	ld	s1,24(sp)
  2c:	6942                	ld	s2,16(sp)
  2e:	69a2                	ld	s3,8(sp)
  30:	6145                	addi	sp,sp,48
  32:	8082                	ret
  memmove(buf, name, len);
  34:	00001997          	auipc	s3,0x1
  38:	b1c98993          	addi	s3,s3,-1252 # b50 <buf.0>
  3c:	8626                	mv	a2,s1
  3e:	85ca                	mv	a1,s2
  40:	854e                	mv	a0,s3
  42:	00000097          	auipc	ra,0x0
  46:	3c0080e7          	jalr	960(ra) # 402 <memmove>
  memset(buf + len, ' ', FAT32_MAX_FILENAME - len);
  4a:	0ff00613          	li	a2,255
  4e:	9e05                	subw	a2,a2,s1
  50:	02000593          	li	a1,32
  54:	00998533          	add	a0,s3,s1
  58:	00000097          	auipc	ra,0x0
  5c:	244080e7          	jalr	580(ra) # 29c <memset>
  buf[FAT32_MAX_FILENAME] = '\0';
  60:	0e098fa3          	sb	zero,255(s3)
  return buf;
  64:	894e                	mv	s2,s3
  66:	bf7d                	j	24 <fmtname+0x24>

0000000000000068 <ls>:

void
ls(char *path)
{
  68:	de010113          	addi	sp,sp,-544
  6c:	20113c23          	sd	ra,536(sp)
  70:	20813823          	sd	s0,528(sp)
  74:	20913423          	sd	s1,520(sp)
  78:	21213023          	sd	s2,512(sp)
  7c:	ffce                	sd	s3,504(sp)
  7e:	fbd2                	sd	s4,496(sp)
  80:	f7d6                	sd	s5,488(sp)
  82:	f3da                	sd	s6,480(sp)
  84:	1400                	addi	s0,sp,544
  86:	892a                	mv	s2,a0
  int fd;
  struct stat st;
  struct dirent de;   // readdir 的返回结构

  if((fd = open(path, 0)) < 0){
  88:	4581                	li	a1,0
  8a:	00000097          	auipc	ra,0x0
  8e:	47c080e7          	jalr	1148(ra) # 506 <open>
  92:	04054063          	bltz	a0,d2 <ls+0x6a>
  96:	84aa                	mv	s1,a0
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if(fstat(fd, &st) < 0){
  98:	f4840593          	addi	a1,s0,-184
  9c:	00000097          	auipc	ra,0x0
  a0:	474080e7          	jalr	1140(ra) # 510 <fstat>
  a4:	04054263          	bltz	a0,e8 <ls+0x80>
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  if (st.type == T_DIR){
  a8:	f5842703          	lw	a4,-168(s0)
  ac:	4785                	li	a5,1
  ae:	08f71963          	bne	a4,a5,140 <ls+0xd8>
    while(readdir(fd, &de) == 1){
  b2:	de040913          	addi	s2,s0,-544
  b6:	4985                	li	s3,1
      printf("%s %s\t%d\n", fmtname(de.filename),
  b8:	00001a97          	auipc	s5,0x1
  bc:	9c8a8a93          	addi	s5,s5,-1592 # a80 <malloc+0xea>
  c0:	00001b17          	auipc	s6,0x1
  c4:	9c8b0b13          	addi	s6,s6,-1592 # a88 <malloc+0xf2>
  c8:	00001a17          	auipc	s4,0x1
  cc:	9f8a0a13          	addi	s4,s4,-1544 # ac0 <malloc+0x12a>
  d0:	a099                	j	116 <ls+0xae>
    fprintf(2, "ls: cannot open %s\n", path);
  d2:	864a                	mv	a2,s2
  d4:	00001597          	auipc	a1,0x1
  d8:	9bc58593          	addi	a1,a1,-1604 # a90 <malloc+0xfa>
  dc:	4509                	li	a0,2
  de:	00000097          	auipc	ra,0x0
  e2:	7d2080e7          	jalr	2002(ra) # 8b0 <fprintf>
    return;
  e6:	a879                	j	184 <ls+0x11c>
    fprintf(2, "ls: cannot stat %s\n", path);
  e8:	864a                	mv	a2,s2
  ea:	00001597          	auipc	a1,0x1
  ee:	9be58593          	addi	a1,a1,-1602 # aa8 <malloc+0x112>
  f2:	4509                	li	a0,2
  f4:	00000097          	auipc	ra,0x0
  f8:	7bc080e7          	jalr	1980(ra) # 8b0 <fprintf>
    close(fd);
  fc:	8526                	mv	a0,s1
  fe:	00000097          	auipc	ra,0x0
 102:	3ea080e7          	jalr	1002(ra) # 4e8 <close>
    return;
 106:	a8bd                	j	184 <ls+0x11c>
      printf("%s %s\t%d\n", fmtname(de.filename),
 108:	ee842683          	lw	a3,-280(s0)
 10c:	8552                	mv	a0,s4
 10e:	00000097          	auipc	ra,0x0
 112:	7d0080e7          	jalr	2000(ra) # 8de <printf>
    while(readdir(fd, &de) == 1){
 116:	85ca                	mv	a1,s2
 118:	8526                	mv	a0,s1
 11a:	00000097          	auipc	ra,0x0
 11e:	462080e7          	jalr	1122(ra) # 57c <readdir>
 122:	05351c63          	bne	a0,s3,17a <ls+0x112>
      printf("%s %s\t%d\n", fmtname(de.filename),
 126:	854a                	mv	a0,s2
 128:	00000097          	auipc	ra,0x0
 12c:	ed8080e7          	jalr	-296(ra) # 0 <fmtname>
 130:	85aa                	mv	a1,a0
 132:	ee044783          	lbu	a5,-288(s0)
 136:	8bc1                	andi	a5,a5,16
 138:	8656                	mv	a2,s5
 13a:	f7f9                	bnez	a5,108 <ls+0xa0>
 13c:	865a                	mv	a2,s6
 13e:	b7e9                	j	108 <ls+0xa0>
             (de.attribute & ATTR_DIRECTORY) ? "DIR " : "FILE",
             de.file_size);
    }
  } else {
    printf("%s %s\t%d\n", fmtname(path),
 140:	854a                	mv	a0,s2
 142:	00000097          	auipc	ra,0x0
 146:	ebe080e7          	jalr	-322(ra) # 0 <fmtname>
 14a:	85aa                	mv	a1,a0
 14c:	f5842703          	lw	a4,-168(s0)
 150:	4785                	li	a5,1
 152:	00001617          	auipc	a2,0x1
 156:	92e60613          	addi	a2,a2,-1746 # a80 <malloc+0xea>
 15a:	00f70663          	beq	a4,a5,166 <ls+0xfe>
 15e:	00001617          	auipc	a2,0x1
 162:	92a60613          	addi	a2,a2,-1750 # a88 <malloc+0xf2>
 166:	f7843683          	ld	a3,-136(s0)
 16a:	00001517          	auipc	a0,0x1
 16e:	95650513          	addi	a0,a0,-1706 # ac0 <malloc+0x12a>
 172:	00000097          	auipc	ra,0x0
 176:	76c080e7          	jalr	1900(ra) # 8de <printf>
           st.type == T_DIR ? "DIR " : "FILE",
           st.size);
  }
  close(fd);
 17a:	8526                	mv	a0,s1
 17c:	00000097          	auipc	ra,0x0
 180:	36c080e7          	jalr	876(ra) # 4e8 <close>
}
 184:	21813083          	ld	ra,536(sp)
 188:	21013403          	ld	s0,528(sp)
 18c:	20813483          	ld	s1,520(sp)
 190:	20013903          	ld	s2,512(sp)
 194:	79fe                	ld	s3,504(sp)
 196:	7a5e                	ld	s4,496(sp)
 198:	7abe                	ld	s5,488(sp)
 19a:	7b1e                	ld	s6,480(sp)
 19c:	22010113          	addi	sp,sp,544
 1a0:	8082                	ret

00000000000001a2 <main>:

int
main(int argc, char *argv[])
{
 1a2:	1101                	addi	sp,sp,-32
 1a4:	ec06                	sd	ra,24(sp)
 1a6:	e822                	sd	s0,16(sp)
 1a8:	e426                	sd	s1,8(sp)
 1aa:	e04a                	sd	s2,0(sp)
 1ac:	1000                	addi	s0,sp,32
  int i;
  if(argc < 2){
 1ae:	4785                	li	a5,1
 1b0:	02a7d963          	bge	a5,a0,1e2 <main+0x40>
 1b4:	00858493          	addi	s1,a1,8
 1b8:	ffe5091b          	addiw	s2,a0,-2
 1bc:	02091793          	slli	a5,s2,0x20
 1c0:	01d7d913          	srli	s2,a5,0x1d
 1c4:	05c1                	addi	a1,a1,16
 1c6:	992e                	add	s2,s2,a1
    ls(".");
    exit(0);
  }
  for(i=1; i<argc; i++)
    ls(argv[i]);
 1c8:	6088                	ld	a0,0(s1)
 1ca:	00000097          	auipc	ra,0x0
 1ce:	e9e080e7          	jalr	-354(ra) # 68 <ls>
  for(i=1; i<argc; i++)
 1d2:	04a1                	addi	s1,s1,8
 1d4:	ff249ae3          	bne	s1,s2,1c8 <main+0x26>
  exit(0);
 1d8:	4501                	li	a0,0
 1da:	00000097          	auipc	ra,0x0
 1de:	2dc080e7          	jalr	732(ra) # 4b6 <exit>
    ls(".");
 1e2:	00001517          	auipc	a0,0x1
 1e6:	8ee50513          	addi	a0,a0,-1810 # ad0 <malloc+0x13a>
 1ea:	00000097          	auipc	ra,0x0
 1ee:	e7e080e7          	jalr	-386(ra) # 68 <ls>
    exit(0);
 1f2:	4501                	li	a0,0
 1f4:	00000097          	auipc	ra,0x0
 1f8:	2c2080e7          	jalr	706(ra) # 4b6 <exit>

00000000000001fc <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1fc:	1141                	addi	sp,sp,-16
 1fe:	e422                	sd	s0,8(sp)
 200:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 202:	87aa                	mv	a5,a0
 204:	0585                	addi	a1,a1,1
 206:	0785                	addi	a5,a5,1
 208:	fff5c703          	lbu	a4,-1(a1)
 20c:	fee78fa3          	sb	a4,-1(a5)
 210:	fb75                	bnez	a4,204 <strcpy+0x8>
    ;
  return os;
}
 212:	6422                	ld	s0,8(sp)
 214:	0141                	addi	sp,sp,16
 216:	8082                	ret

0000000000000218 <strcat>:

char*
strcat(char *s, const char *t)
{
 218:	1141                	addi	sp,sp,-16
 21a:	e422                	sd	s0,8(sp)
 21c:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 21e:	00054783          	lbu	a5,0(a0)
 222:	c385                	beqz	a5,242 <strcat+0x2a>
 224:	87aa                	mv	a5,a0
    s++;
 226:	0785                	addi	a5,a5,1
  while(*s)
 228:	0007c703          	lbu	a4,0(a5)
 22c:	ff6d                	bnez	a4,226 <strcat+0xe>
  while((*s++ = *t++))
 22e:	0585                	addi	a1,a1,1
 230:	0785                	addi	a5,a5,1
 232:	fff5c703          	lbu	a4,-1(a1)
 236:	fee78fa3          	sb	a4,-1(a5)
 23a:	fb75                	bnez	a4,22e <strcat+0x16>
    ;
  return os;
}
 23c:	6422                	ld	s0,8(sp)
 23e:	0141                	addi	sp,sp,16
 240:	8082                	ret
  while(*s)
 242:	87aa                	mv	a5,a0
 244:	b7ed                	j	22e <strcat+0x16>

0000000000000246 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 246:	1141                	addi	sp,sp,-16
 248:	e422                	sd	s0,8(sp)
 24a:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 24c:	00054783          	lbu	a5,0(a0)
 250:	cb91                	beqz	a5,264 <strcmp+0x1e>
 252:	0005c703          	lbu	a4,0(a1)
 256:	00f71763          	bne	a4,a5,264 <strcmp+0x1e>
    p++, q++;
 25a:	0505                	addi	a0,a0,1
 25c:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 25e:	00054783          	lbu	a5,0(a0)
 262:	fbe5                	bnez	a5,252 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 264:	0005c503          	lbu	a0,0(a1)
}
 268:	40a7853b          	subw	a0,a5,a0
 26c:	6422                	ld	s0,8(sp)
 26e:	0141                	addi	sp,sp,16
 270:	8082                	ret

0000000000000272 <strlen>:

uint
strlen(const char *s)
{
 272:	1141                	addi	sp,sp,-16
 274:	e422                	sd	s0,8(sp)
 276:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 278:	00054783          	lbu	a5,0(a0)
 27c:	cf91                	beqz	a5,298 <strlen+0x26>
 27e:	0505                	addi	a0,a0,1
 280:	87aa                	mv	a5,a0
 282:	4685                	li	a3,1
 284:	9e89                	subw	a3,a3,a0
 286:	00f6853b          	addw	a0,a3,a5
 28a:	0785                	addi	a5,a5,1
 28c:	fff7c703          	lbu	a4,-1(a5)
 290:	fb7d                	bnez	a4,286 <strlen+0x14>
    ;
  return n;
}
 292:	6422                	ld	s0,8(sp)
 294:	0141                	addi	sp,sp,16
 296:	8082                	ret
  for(n = 0; s[n]; n++)
 298:	4501                	li	a0,0
 29a:	bfe5                	j	292 <strlen+0x20>

000000000000029c <memset>:

void*
memset(void *dst, int c, uint n)
{
 29c:	1141                	addi	sp,sp,-16
 29e:	e422                	sd	s0,8(sp)
 2a0:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2a2:	ca19                	beqz	a2,2b8 <memset+0x1c>
 2a4:	87aa                	mv	a5,a0
 2a6:	1602                	slli	a2,a2,0x20
 2a8:	9201                	srli	a2,a2,0x20
 2aa:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2ae:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2b2:	0785                	addi	a5,a5,1
 2b4:	fee79de3          	bne	a5,a4,2ae <memset+0x12>
  }
  return dst;
}
 2b8:	6422                	ld	s0,8(sp)
 2ba:	0141                	addi	sp,sp,16
 2bc:	8082                	ret

00000000000002be <strchr>:

char*
strchr(const char *s, char c)
{
 2be:	1141                	addi	sp,sp,-16
 2c0:	e422                	sd	s0,8(sp)
 2c2:	0800                	addi	s0,sp,16
  for(; *s; s++)
 2c4:	00054783          	lbu	a5,0(a0)
 2c8:	cb99                	beqz	a5,2de <strchr+0x20>
    if(*s == c)
 2ca:	00f58763          	beq	a1,a5,2d8 <strchr+0x1a>
  for(; *s; s++)
 2ce:	0505                	addi	a0,a0,1
 2d0:	00054783          	lbu	a5,0(a0)
 2d4:	fbfd                	bnez	a5,2ca <strchr+0xc>
      return (char*)s;
  return 0;
 2d6:	4501                	li	a0,0
}
 2d8:	6422                	ld	s0,8(sp)
 2da:	0141                	addi	sp,sp,16
 2dc:	8082                	ret
  return 0;
 2de:	4501                	li	a0,0
 2e0:	bfe5                	j	2d8 <strchr+0x1a>

00000000000002e2 <gets>:

char*
gets(char *buf, int max)
{
 2e2:	711d                	addi	sp,sp,-96
 2e4:	ec86                	sd	ra,88(sp)
 2e6:	e8a2                	sd	s0,80(sp)
 2e8:	e4a6                	sd	s1,72(sp)
 2ea:	e0ca                	sd	s2,64(sp)
 2ec:	fc4e                	sd	s3,56(sp)
 2ee:	f852                	sd	s4,48(sp)
 2f0:	f456                	sd	s5,40(sp)
 2f2:	f05a                	sd	s6,32(sp)
 2f4:	ec5e                	sd	s7,24(sp)
 2f6:	e862                	sd	s8,16(sp)
 2f8:	1080                	addi	s0,sp,96
 2fa:	8baa                	mv	s7,a0
 2fc:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2fe:	892a                	mv	s2,a0
 300:	4481                	li	s1,0
    cc = read(0, &c, 1);
 302:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 306:	4b29                	li	s6,10
 308:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 30a:	89a6                	mv	s3,s1
 30c:	2485                	addiw	s1,s1,1
 30e:	0344d763          	bge	s1,s4,33c <gets+0x5a>
    cc = read(0, &c, 1);
 312:	4605                	li	a2,1
 314:	85d6                	mv	a1,s5
 316:	4501                	li	a0,0
 318:	00000097          	auipc	ra,0x0
 31c:	1bc080e7          	jalr	444(ra) # 4d4 <read>
    if(cc < 1)
 320:	00a05e63          	blez	a0,33c <gets+0x5a>
    buf[i++] = c;
 324:	faf44783          	lbu	a5,-81(s0)
 328:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 32c:	01678763          	beq	a5,s6,33a <gets+0x58>
 330:	0905                	addi	s2,s2,1
 332:	fd879ce3          	bne	a5,s8,30a <gets+0x28>
  for(i=0; i+1 < max; ){
 336:	89a6                	mv	s3,s1
 338:	a011                	j	33c <gets+0x5a>
 33a:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 33c:	99de                	add	s3,s3,s7
 33e:	00098023          	sb	zero,0(s3)
  return buf;
}
 342:	855e                	mv	a0,s7
 344:	60e6                	ld	ra,88(sp)
 346:	6446                	ld	s0,80(sp)
 348:	64a6                	ld	s1,72(sp)
 34a:	6906                	ld	s2,64(sp)
 34c:	79e2                	ld	s3,56(sp)
 34e:	7a42                	ld	s4,48(sp)
 350:	7aa2                	ld	s5,40(sp)
 352:	7b02                	ld	s6,32(sp)
 354:	6be2                	ld	s7,24(sp)
 356:	6c42                	ld	s8,16(sp)
 358:	6125                	addi	sp,sp,96
 35a:	8082                	ret

000000000000035c <stat>:

int
stat(const char *n, struct stat *st)
{
 35c:	1101                	addi	sp,sp,-32
 35e:	ec06                	sd	ra,24(sp)
 360:	e822                	sd	s0,16(sp)
 362:	e426                	sd	s1,8(sp)
 364:	e04a                	sd	s2,0(sp)
 366:	1000                	addi	s0,sp,32
 368:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 36a:	4581                	li	a1,0
 36c:	00000097          	auipc	ra,0x0
 370:	19a080e7          	jalr	410(ra) # 506 <open>
  if(fd < 0)
 374:	02054563          	bltz	a0,39e <stat+0x42>
 378:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 37a:	85ca                	mv	a1,s2
 37c:	00000097          	auipc	ra,0x0
 380:	194080e7          	jalr	404(ra) # 510 <fstat>
 384:	892a                	mv	s2,a0
  close(fd);
 386:	8526                	mv	a0,s1
 388:	00000097          	auipc	ra,0x0
 38c:	160080e7          	jalr	352(ra) # 4e8 <close>
  return r;
}
 390:	854a                	mv	a0,s2
 392:	60e2                	ld	ra,24(sp)
 394:	6442                	ld	s0,16(sp)
 396:	64a2                	ld	s1,8(sp)
 398:	6902                	ld	s2,0(sp)
 39a:	6105                	addi	sp,sp,32
 39c:	8082                	ret
    return -1;
 39e:	597d                	li	s2,-1
 3a0:	bfc5                	j	390 <stat+0x34>

00000000000003a2 <atoi>:

int
atoi(const char *s)
{
 3a2:	1141                	addi	sp,sp,-16
 3a4:	e422                	sd	s0,8(sp)
 3a6:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 3a8:	00054703          	lbu	a4,0(a0)
 3ac:	02d00793          	li	a5,45
  int neg = 1;
 3b0:	4585                	li	a1,1
  if (*s == '-') {
 3b2:	04f70363          	beq	a4,a5,3f8 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 3b6:	00054703          	lbu	a4,0(a0)
 3ba:	fd07079b          	addiw	a5,a4,-48
 3be:	0ff7f793          	zext.b	a5,a5
 3c2:	46a5                	li	a3,9
 3c4:	02f6ed63          	bltu	a3,a5,3fe <atoi+0x5c>
  n = 0;
 3c8:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 3ca:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 3cc:	0505                	addi	a0,a0,1
 3ce:	0026979b          	slliw	a5,a3,0x2
 3d2:	9fb5                	addw	a5,a5,a3
 3d4:	0017979b          	slliw	a5,a5,0x1
 3d8:	9fb9                	addw	a5,a5,a4
 3da:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 3de:	00054703          	lbu	a4,0(a0)
 3e2:	fd07079b          	addiw	a5,a4,-48
 3e6:	0ff7f793          	zext.b	a5,a5
 3ea:	fef671e3          	bgeu	a2,a5,3cc <atoi+0x2a>
  return n * neg;
}
 3ee:	02d5853b          	mulw	a0,a1,a3
 3f2:	6422                	ld	s0,8(sp)
 3f4:	0141                	addi	sp,sp,16
 3f6:	8082                	ret
    s++;
 3f8:	0505                	addi	a0,a0,1
    neg = -1;
 3fa:	55fd                	li	a1,-1
 3fc:	bf6d                	j	3b6 <atoi+0x14>
  n = 0;
 3fe:	4681                	li	a3,0
 400:	b7fd                	j	3ee <atoi+0x4c>

0000000000000402 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 402:	1141                	addi	sp,sp,-16
 404:	e422                	sd	s0,8(sp)
 406:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 408:	02b57463          	bgeu	a0,a1,430 <memmove+0x2e>
    while(n-- > 0)
 40c:	00c05f63          	blez	a2,42a <memmove+0x28>
 410:	1602                	slli	a2,a2,0x20
 412:	9201                	srli	a2,a2,0x20
 414:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 418:	872a                	mv	a4,a0
      *dst++ = *src++;
 41a:	0585                	addi	a1,a1,1
 41c:	0705                	addi	a4,a4,1
 41e:	fff5c683          	lbu	a3,-1(a1)
 422:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 426:	fee79ae3          	bne	a5,a4,41a <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 42a:	6422                	ld	s0,8(sp)
 42c:	0141                	addi	sp,sp,16
 42e:	8082                	ret
    dst += n;
 430:	00c50733          	add	a4,a0,a2
    src += n;
 434:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 436:	fec05ae3          	blez	a2,42a <memmove+0x28>
 43a:	fff6079b          	addiw	a5,a2,-1
 43e:	1782                	slli	a5,a5,0x20
 440:	9381                	srli	a5,a5,0x20
 442:	fff7c793          	not	a5,a5
 446:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 448:	15fd                	addi	a1,a1,-1
 44a:	177d                	addi	a4,a4,-1
 44c:	0005c683          	lbu	a3,0(a1)
 450:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 454:	fee79ae3          	bne	a5,a4,448 <memmove+0x46>
 458:	bfc9                	j	42a <memmove+0x28>

000000000000045a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 45a:	1141                	addi	sp,sp,-16
 45c:	e422                	sd	s0,8(sp)
 45e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 460:	ca05                	beqz	a2,490 <memcmp+0x36>
 462:	fff6069b          	addiw	a3,a2,-1
 466:	1682                	slli	a3,a3,0x20
 468:	9281                	srli	a3,a3,0x20
 46a:	0685                	addi	a3,a3,1
 46c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 46e:	00054783          	lbu	a5,0(a0)
 472:	0005c703          	lbu	a4,0(a1)
 476:	00e79863          	bne	a5,a4,486 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 47a:	0505                	addi	a0,a0,1
    p2++;
 47c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 47e:	fed518e3          	bne	a0,a3,46e <memcmp+0x14>
  }
  return 0;
 482:	4501                	li	a0,0
 484:	a019                	j	48a <memcmp+0x30>
      return *p1 - *p2;
 486:	40e7853b          	subw	a0,a5,a4
}
 48a:	6422                	ld	s0,8(sp)
 48c:	0141                	addi	sp,sp,16
 48e:	8082                	ret
  return 0;
 490:	4501                	li	a0,0
 492:	bfe5                	j	48a <memcmp+0x30>

0000000000000494 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 494:	1141                	addi	sp,sp,-16
 496:	e406                	sd	ra,8(sp)
 498:	e022                	sd	s0,0(sp)
 49a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 49c:	00000097          	auipc	ra,0x0
 4a0:	f66080e7          	jalr	-154(ra) # 402 <memmove>
}
 4a4:	60a2                	ld	ra,8(sp)
 4a6:	6402                	ld	s0,0(sp)
 4a8:	0141                	addi	sp,sp,16
 4aa:	8082                	ret

00000000000004ac <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 4ac:	1f500893          	li	a7,501
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <exit>:
.global exit
exit:
 li a7, SYS_exit
 4b6:	05d00893          	li	a7,93
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <wait>:
.global wait
wait:
 li a7, SYS_wait
 4c0:	1f600893          	li	a7,502
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4ca:	03b00893          	li	a7,59
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <read>:
.global read
read:
 li a7, SYS_read
 4d4:	03f00893          	li	a7,63
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <write>:
.global write
write:
 li a7, SYS_write
 4de:	04000893          	li	a7,64
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <close>:
.global close
close:
 li a7, SYS_close
 4e8:	03900893          	li	a7,57
 ecall
 4ec:	00000073          	ecall
 ret
 4f0:	8082                	ret

00000000000004f2 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4f2:	1f700893          	li	a7,503
 ecall
 4f6:	00000073          	ecall
 ret
 4fa:	8082                	ret

00000000000004fc <exec>:
.global exec
exec:
 li a7, SYS_exec
 4fc:	0dd00893          	li	a7,221
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <open>:
.global open
open:
 li a7, SYS_open
 506:	1fb00893          	li	a7,507
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 510:	05000893          	li	a7,80
 ecall
 514:	00000073          	ecall
 ret
 518:	8082                	ret

000000000000051a <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 51a:	1fc00893          	li	a7,508
 ecall
 51e:	00000073          	ecall
 ret
 522:	8082                	ret

0000000000000524 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 524:	03100893          	li	a7,49
 ecall
 528:	00000073          	ecall
 ret
 52c:	8082                	ret

000000000000052e <dup>:
.global dup
dup:
 li a7, SYS_dup
 52e:	48dd                	li	a7,23
 ecall
 530:	00000073          	ecall
 ret
 534:	8082                	ret

0000000000000536 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 536:	02100893          	li	a7,33
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 540:	0ac00893          	li	a7,172
 ecall
 544:	00000073          	ecall
 ret
 548:	8082                	ret

000000000000054a <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 54a:	1f800893          	li	a7,504
 ecall
 54e:	00000073          	ecall
 ret
 552:	8082                	ret

0000000000000554 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 554:	1f900893          	li	a7,505
 ecall
 558:	00000073          	ecall
 ret
 55c:	8082                	ret

000000000000055e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 55e:	1fa00893          	li	a7,506
 ecall
 562:	00000073          	ecall
 ret
 566:	8082                	ret

0000000000000568 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 568:	20000893          	li	a7,512
 ecall
 56c:	00000073          	ecall
 ret
 570:	8082                	ret

0000000000000572 <dev>:
.global dev
dev:
 li a7, SYS_dev
 572:	20100893          	li	a7,513
 ecall
 576:	00000073          	ecall
 ret
 57a:	8082                	ret

000000000000057c <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 57c:	20200893          	li	a7,514
 ecall
 580:	00000073          	ecall
 ret
 584:	8082                	ret

0000000000000586 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 586:	48c5                	li	a7,17
 ecall
 588:	00000073          	ecall
 ret
 58c:	8082                	ret

000000000000058e <remove>:
.global remove
remove:
 li a7, SYS_remove
 58e:	1fd00893          	li	a7,509
 ecall
 592:	00000073          	ecall
 ret
 596:	8082                	ret

0000000000000598 <trace>:
.global trace
trace:
 li a7, SYS_trace
 598:	1fe00893          	li	a7,510
 ecall
 59c:	00000073          	ecall
 ret
 5a0:	8082                	ret

00000000000005a2 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 5a2:	1ff00893          	li	a7,511
 ecall
 5a6:	00000073          	ecall
 ret
 5aa:	8082                	ret

00000000000005ac <rename>:
.global rename
rename:
 li a7, SYS_rename
 5ac:	20300893          	li	a7,515
 ecall
 5b0:	00000073          	ecall
 ret
 5b4:	8082                	ret

00000000000005b6 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 5b6:	0d200893          	li	a7,210
 ecall
 5ba:	00000073          	ecall
 ret
 5be:	8082                	ret

00000000000005c0 <times>:
.global times
times:
 li a7, SYS_times
 5c0:	09900893          	li	a7,153
 ecall
 5c4:	00000073          	ecall
 ret
 5c8:	8082                	ret

00000000000005ca <uname>:
.global uname
uname:
 li a7, SYS_uname
 5ca:	0a000893          	li	a7,160
 ecall
 5ce:	00000073          	ecall
 ret
 5d2:	8082                	ret

00000000000005d4 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 5d4:	19000893          	li	a7,400
 ecall
 5d8:	00000073          	ecall
 ret
 5dc:	8082                	ret

00000000000005de <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 5de:	19100893          	li	a7,401
 ecall
 5e2:	00000073          	ecall
 ret
 5e6:	8082                	ret

00000000000005e8 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 5e8:	19200893          	li	a7,402
 ecall
 5ec:	00000073          	ecall
 ret
 5f0:	8082                	ret

00000000000005f2 <mount>:
.global mount
mount:
 li a7, SYS_mount
 5f2:	02800893          	li	a7,40
 ecall
 5f6:	00000073          	ecall
 ret
 5fa:	8082                	ret

00000000000005fc <umount2>:
.global umount2
umount2:
 li a7, SYS_umount2
 5fc:	02700893          	li	a7,39
 ecall
 600:	00000073          	ecall
 ret
 604:	8082                	ret

0000000000000606 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 606:	1101                	addi	sp,sp,-32
 608:	ec06                	sd	ra,24(sp)
 60a:	e822                	sd	s0,16(sp)
 60c:	1000                	addi	s0,sp,32
 60e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 612:	4605                	li	a2,1
 614:	fef40593          	addi	a1,s0,-17
 618:	00000097          	auipc	ra,0x0
 61c:	ec6080e7          	jalr	-314(ra) # 4de <write>
}
 620:	60e2                	ld	ra,24(sp)
 622:	6442                	ld	s0,16(sp)
 624:	6105                	addi	sp,sp,32
 626:	8082                	ret

0000000000000628 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 628:	7139                	addi	sp,sp,-64
 62a:	fc06                	sd	ra,56(sp)
 62c:	f822                	sd	s0,48(sp)
 62e:	f426                	sd	s1,40(sp)
 630:	f04a                	sd	s2,32(sp)
 632:	ec4e                	sd	s3,24(sp)
 634:	0080                	addi	s0,sp,64
 636:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 638:	c299                	beqz	a3,63e <printint+0x16>
 63a:	0805c863          	bltz	a1,6ca <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 63e:	2581                	sext.w	a1,a1
  neg = 0;
 640:	4881                	li	a7,0
  }

  i = 0;
 642:	fc040993          	addi	s3,s0,-64
  neg = 0;
 646:	86ce                	mv	a3,s3
  i = 0;
 648:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 64a:	2601                	sext.w	a2,a2
 64c:	00000517          	auipc	a0,0x0
 650:	4ec50513          	addi	a0,a0,1260 # b38 <digits>
 654:	883a                	mv	a6,a4
 656:	2705                	addiw	a4,a4,1
 658:	02c5f7bb          	remuw	a5,a1,a2
 65c:	1782                	slli	a5,a5,0x20
 65e:	9381                	srli	a5,a5,0x20
 660:	97aa                	add	a5,a5,a0
 662:	0007c783          	lbu	a5,0(a5)
 666:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 66a:	0005879b          	sext.w	a5,a1
 66e:	02c5d5bb          	divuw	a1,a1,a2
 672:	0685                	addi	a3,a3,1
 674:	fec7f0e3          	bgeu	a5,a2,654 <printint+0x2c>
  if(neg)
 678:	00088c63          	beqz	a7,690 <printint+0x68>
    buf[i++] = '-';
 67c:	fd070793          	addi	a5,a4,-48
 680:	00878733          	add	a4,a5,s0
 684:	02d00793          	li	a5,45
 688:	fef70823          	sb	a5,-16(a4)
 68c:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 690:	02e05663          	blez	a4,6bc <printint+0x94>
 694:	fc040913          	addi	s2,s0,-64
 698:	993a                	add	s2,s2,a4
 69a:	19fd                	addi	s3,s3,-1
 69c:	99ba                	add	s3,s3,a4
 69e:	377d                	addiw	a4,a4,-1
 6a0:	1702                	slli	a4,a4,0x20
 6a2:	9301                	srli	a4,a4,0x20
 6a4:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 6a8:	fff94583          	lbu	a1,-1(s2)
 6ac:	8526                	mv	a0,s1
 6ae:	00000097          	auipc	ra,0x0
 6b2:	f58080e7          	jalr	-168(ra) # 606 <putc>
  while(--i >= 0)
 6b6:	197d                	addi	s2,s2,-1
 6b8:	ff3918e3          	bne	s2,s3,6a8 <printint+0x80>
}
 6bc:	70e2                	ld	ra,56(sp)
 6be:	7442                	ld	s0,48(sp)
 6c0:	74a2                	ld	s1,40(sp)
 6c2:	7902                	ld	s2,32(sp)
 6c4:	69e2                	ld	s3,24(sp)
 6c6:	6121                	addi	sp,sp,64
 6c8:	8082                	ret
    x = -xx;
 6ca:	40b005bb          	negw	a1,a1
    neg = 1;
 6ce:	4885                	li	a7,1
    x = -xx;
 6d0:	bf8d                	j	642 <printint+0x1a>

00000000000006d2 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 6d2:	7119                	addi	sp,sp,-128
 6d4:	fc86                	sd	ra,120(sp)
 6d6:	f8a2                	sd	s0,112(sp)
 6d8:	f4a6                	sd	s1,104(sp)
 6da:	f0ca                	sd	s2,96(sp)
 6dc:	ecce                	sd	s3,88(sp)
 6de:	e8d2                	sd	s4,80(sp)
 6e0:	e4d6                	sd	s5,72(sp)
 6e2:	e0da                	sd	s6,64(sp)
 6e4:	fc5e                	sd	s7,56(sp)
 6e6:	f862                	sd	s8,48(sp)
 6e8:	f466                	sd	s9,40(sp)
 6ea:	f06a                	sd	s10,32(sp)
 6ec:	ec6e                	sd	s11,24(sp)
 6ee:	0100                	addi	s0,sp,128
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 6f0:	0005c903          	lbu	s2,0(a1)
 6f4:	18090f63          	beqz	s2,892 <vprintf+0x1c0>
 6f8:	8aaa                	mv	s5,a0
 6fa:	8b32                	mv	s6,a2
 6fc:	00158493          	addi	s1,a1,1
  state = 0;
 700:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 702:	02500a13          	li	s4,37
 706:	4c55                	li	s8,21
 708:	00000c97          	auipc	s9,0x0
 70c:	3d8c8c93          	addi	s9,s9,984 # ae0 <malloc+0x14a>
        printptr(fd, va_arg(ap, uint64));
      } else if(c == 's'){
        s = va_arg(ap, char*);
        if(s == 0)
          s = "(null)";
        while(*s != 0){
 710:	02800d93          	li	s11,40
  putc(fd, 'x');
 714:	4d41                	li	s10,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 716:	00000b97          	auipc	s7,0x0
 71a:	422b8b93          	addi	s7,s7,1058 # b38 <digits>
 71e:	a839                	j	73c <vprintf+0x6a>
        putc(fd, c);
 720:	85ca                	mv	a1,s2
 722:	8556                	mv	a0,s5
 724:	00000097          	auipc	ra,0x0
 728:	ee2080e7          	jalr	-286(ra) # 606 <putc>
 72c:	a019                	j	732 <vprintf+0x60>
    } else if(state == '%'){
 72e:	01498d63          	beq	s3,s4,748 <vprintf+0x76>
  for(i = 0; fmt[i]; i++){
 732:	0485                	addi	s1,s1,1
 734:	fff4c903          	lbu	s2,-1(s1)
 738:	14090d63          	beqz	s2,892 <vprintf+0x1c0>
    if(state == 0){
 73c:	fe0999e3          	bnez	s3,72e <vprintf+0x5c>
      if(c == '%'){
 740:	ff4910e3          	bne	s2,s4,720 <vprintf+0x4e>
        state = '%';
 744:	89d2                	mv	s3,s4
 746:	b7f5                	j	732 <vprintf+0x60>
      if(c == 'd'){
 748:	11490c63          	beq	s2,s4,860 <vprintf+0x18e>
 74c:	f9d9079b          	addiw	a5,s2,-99
 750:	0ff7f793          	zext.b	a5,a5
 754:	10fc6e63          	bltu	s8,a5,870 <vprintf+0x19e>
 758:	f9d9079b          	addiw	a5,s2,-99
 75c:	0ff7f713          	zext.b	a4,a5
 760:	10ec6863          	bltu	s8,a4,870 <vprintf+0x19e>
 764:	00271793          	slli	a5,a4,0x2
 768:	97e6                	add	a5,a5,s9
 76a:	439c                	lw	a5,0(a5)
 76c:	97e6                	add	a5,a5,s9
 76e:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 770:	008b0913          	addi	s2,s6,8
 774:	4685                	li	a3,1
 776:	4629                	li	a2,10
 778:	000b2583          	lw	a1,0(s6)
 77c:	8556                	mv	a0,s5
 77e:	00000097          	auipc	ra,0x0
 782:	eaa080e7          	jalr	-342(ra) # 628 <printint>
 786:	8b4a                	mv	s6,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 788:	4981                	li	s3,0
 78a:	b765                	j	732 <vprintf+0x60>
        printint(fd, va_arg(ap, uint64), 10, 0);
 78c:	008b0913          	addi	s2,s6,8
 790:	4681                	li	a3,0
 792:	4629                	li	a2,10
 794:	000b2583          	lw	a1,0(s6)
 798:	8556                	mv	a0,s5
 79a:	00000097          	auipc	ra,0x0
 79e:	e8e080e7          	jalr	-370(ra) # 628 <printint>
 7a2:	8b4a                	mv	s6,s2
      state = 0;
 7a4:	4981                	li	s3,0
 7a6:	b771                	j	732 <vprintf+0x60>
        printint(fd, va_arg(ap, int), 16, 0);
 7a8:	008b0913          	addi	s2,s6,8
 7ac:	4681                	li	a3,0
 7ae:	866a                	mv	a2,s10
 7b0:	000b2583          	lw	a1,0(s6)
 7b4:	8556                	mv	a0,s5
 7b6:	00000097          	auipc	ra,0x0
 7ba:	e72080e7          	jalr	-398(ra) # 628 <printint>
 7be:	8b4a                	mv	s6,s2
      state = 0;
 7c0:	4981                	li	s3,0
 7c2:	bf85                	j	732 <vprintf+0x60>
        printptr(fd, va_arg(ap, uint64));
 7c4:	008b0793          	addi	a5,s6,8
 7c8:	f8f43423          	sd	a5,-120(s0)
 7cc:	000b3983          	ld	s3,0(s6)
  putc(fd, '0');
 7d0:	03000593          	li	a1,48
 7d4:	8556                	mv	a0,s5
 7d6:	00000097          	auipc	ra,0x0
 7da:	e30080e7          	jalr	-464(ra) # 606 <putc>
  putc(fd, 'x');
 7de:	07800593          	li	a1,120
 7e2:	8556                	mv	a0,s5
 7e4:	00000097          	auipc	ra,0x0
 7e8:	e22080e7          	jalr	-478(ra) # 606 <putc>
 7ec:	896a                	mv	s2,s10
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 7ee:	03c9d793          	srli	a5,s3,0x3c
 7f2:	97de                	add	a5,a5,s7
 7f4:	0007c583          	lbu	a1,0(a5)
 7f8:	8556                	mv	a0,s5
 7fa:	00000097          	auipc	ra,0x0
 7fe:	e0c080e7          	jalr	-500(ra) # 606 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 802:	0992                	slli	s3,s3,0x4
 804:	397d                	addiw	s2,s2,-1
 806:	fe0914e3          	bnez	s2,7ee <vprintf+0x11c>
        printptr(fd, va_arg(ap, uint64));
 80a:	f8843b03          	ld	s6,-120(s0)
      state = 0;
 80e:	4981                	li	s3,0
 810:	b70d                	j	732 <vprintf+0x60>
        s = va_arg(ap, char*);
 812:	008b0913          	addi	s2,s6,8
 816:	000b3983          	ld	s3,0(s6)
        if(s == 0)
 81a:	02098163          	beqz	s3,83c <vprintf+0x16a>
        while(*s != 0){
 81e:	0009c583          	lbu	a1,0(s3)
 822:	c5ad                	beqz	a1,88c <vprintf+0x1ba>
          putc(fd, *s);
 824:	8556                	mv	a0,s5
 826:	00000097          	auipc	ra,0x0
 82a:	de0080e7          	jalr	-544(ra) # 606 <putc>
          s++;
 82e:	0985                	addi	s3,s3,1
        while(*s != 0){
 830:	0009c583          	lbu	a1,0(s3)
 834:	f9e5                	bnez	a1,824 <vprintf+0x152>
        s = va_arg(ap, char*);
 836:	8b4a                	mv	s6,s2
      state = 0;
 838:	4981                	li	s3,0
 83a:	bde5                	j	732 <vprintf+0x60>
          s = "(null)";
 83c:	00000997          	auipc	s3,0x0
 840:	29c98993          	addi	s3,s3,668 # ad8 <malloc+0x142>
        while(*s != 0){
 844:	85ee                	mv	a1,s11
 846:	bff9                	j	824 <vprintf+0x152>
        putc(fd, va_arg(ap, uint));
 848:	008b0913          	addi	s2,s6,8
 84c:	000b4583          	lbu	a1,0(s6)
 850:	8556                	mv	a0,s5
 852:	00000097          	auipc	ra,0x0
 856:	db4080e7          	jalr	-588(ra) # 606 <putc>
 85a:	8b4a                	mv	s6,s2
      state = 0;
 85c:	4981                	li	s3,0
 85e:	bdd1                	j	732 <vprintf+0x60>
        putc(fd, c);
 860:	85d2                	mv	a1,s4
 862:	8556                	mv	a0,s5
 864:	00000097          	auipc	ra,0x0
 868:	da2080e7          	jalr	-606(ra) # 606 <putc>
      state = 0;
 86c:	4981                	li	s3,0
 86e:	b5d1                	j	732 <vprintf+0x60>
        putc(fd, '%');
 870:	85d2                	mv	a1,s4
 872:	8556                	mv	a0,s5
 874:	00000097          	auipc	ra,0x0
 878:	d92080e7          	jalr	-622(ra) # 606 <putc>
        putc(fd, c);
 87c:	85ca                	mv	a1,s2
 87e:	8556                	mv	a0,s5
 880:	00000097          	auipc	ra,0x0
 884:	d86080e7          	jalr	-634(ra) # 606 <putc>
      state = 0;
 888:	4981                	li	s3,0
 88a:	b565                	j	732 <vprintf+0x60>
        s = va_arg(ap, char*);
 88c:	8b4a                	mv	s6,s2
      state = 0;
 88e:	4981                	li	s3,0
 890:	b54d                	j	732 <vprintf+0x60>
    }
  }
}
 892:	70e6                	ld	ra,120(sp)
 894:	7446                	ld	s0,112(sp)
 896:	74a6                	ld	s1,104(sp)
 898:	7906                	ld	s2,96(sp)
 89a:	69e6                	ld	s3,88(sp)
 89c:	6a46                	ld	s4,80(sp)
 89e:	6aa6                	ld	s5,72(sp)
 8a0:	6b06                	ld	s6,64(sp)
 8a2:	7be2                	ld	s7,56(sp)
 8a4:	7c42                	ld	s8,48(sp)
 8a6:	7ca2                	ld	s9,40(sp)
 8a8:	7d02                	ld	s10,32(sp)
 8aa:	6de2                	ld	s11,24(sp)
 8ac:	6109                	addi	sp,sp,128
 8ae:	8082                	ret

00000000000008b0 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 8b0:	715d                	addi	sp,sp,-80
 8b2:	ec06                	sd	ra,24(sp)
 8b4:	e822                	sd	s0,16(sp)
 8b6:	1000                	addi	s0,sp,32
 8b8:	e010                	sd	a2,0(s0)
 8ba:	e414                	sd	a3,8(s0)
 8bc:	e818                	sd	a4,16(s0)
 8be:	ec1c                	sd	a5,24(s0)
 8c0:	03043023          	sd	a6,32(s0)
 8c4:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 8c8:	8622                	mv	a2,s0
 8ca:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 8ce:	00000097          	auipc	ra,0x0
 8d2:	e04080e7          	jalr	-508(ra) # 6d2 <vprintf>
}
 8d6:	60e2                	ld	ra,24(sp)
 8d8:	6442                	ld	s0,16(sp)
 8da:	6161                	addi	sp,sp,80
 8dc:	8082                	ret

00000000000008de <printf>:

void
printf(const char *fmt, ...)
{
 8de:	711d                	addi	sp,sp,-96
 8e0:	ec06                	sd	ra,24(sp)
 8e2:	e822                	sd	s0,16(sp)
 8e4:	1000                	addi	s0,sp,32
 8e6:	e40c                	sd	a1,8(s0)
 8e8:	e810                	sd	a2,16(s0)
 8ea:	ec14                	sd	a3,24(s0)
 8ec:	f018                	sd	a4,32(s0)
 8ee:	f41c                	sd	a5,40(s0)
 8f0:	03043823          	sd	a6,48(s0)
 8f4:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8f8:	00840613          	addi	a2,s0,8
 8fc:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 900:	85aa                	mv	a1,a0
 902:	4505                	li	a0,1
 904:	00000097          	auipc	ra,0x0
 908:	dce080e7          	jalr	-562(ra) # 6d2 <vprintf>
}
 90c:	60e2                	ld	ra,24(sp)
 90e:	6442                	ld	s0,16(sp)
 910:	6125                	addi	sp,sp,96
 912:	8082                	ret

0000000000000914 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 914:	1141                	addi	sp,sp,-16
 916:	e422                	sd	s0,8(sp)
 918:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 91a:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 91e:	00000797          	auipc	a5,0x0
 922:	3327b783          	ld	a5,818(a5) # c50 <freep>
 926:	a02d                	j	950 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 928:	4618                	lw	a4,8(a2)
 92a:	9f2d                	addw	a4,a4,a1
 92c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 930:	6398                	ld	a4,0(a5)
 932:	6310                	ld	a2,0(a4)
 934:	a83d                	j	972 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 936:	ff852703          	lw	a4,-8(a0)
 93a:	9f31                	addw	a4,a4,a2
 93c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 93e:	ff053683          	ld	a3,-16(a0)
 942:	a091                	j	986 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 944:	6398                	ld	a4,0(a5)
 946:	00e7e463          	bltu	a5,a4,94e <free+0x3a>
 94a:	00e6ea63          	bltu	a3,a4,95e <free+0x4a>
{
 94e:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 950:	fed7fae3          	bgeu	a5,a3,944 <free+0x30>
 954:	6398                	ld	a4,0(a5)
 956:	00e6e463          	bltu	a3,a4,95e <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 95a:	fee7eae3          	bltu	a5,a4,94e <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 95e:	ff852583          	lw	a1,-8(a0)
 962:	6390                	ld	a2,0(a5)
 964:	02059813          	slli	a6,a1,0x20
 968:	01c85713          	srli	a4,a6,0x1c
 96c:	9736                	add	a4,a4,a3
 96e:	fae60de3          	beq	a2,a4,928 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 972:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 976:	4790                	lw	a2,8(a5)
 978:	02061593          	slli	a1,a2,0x20
 97c:	01c5d713          	srli	a4,a1,0x1c
 980:	973e                	add	a4,a4,a5
 982:	fae68ae3          	beq	a3,a4,936 <free+0x22>
    p->s.ptr = bp->s.ptr;
 986:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 988:	00000717          	auipc	a4,0x0
 98c:	2cf73423          	sd	a5,712(a4) # c50 <freep>
}
 990:	6422                	ld	s0,8(sp)
 992:	0141                	addi	sp,sp,16
 994:	8082                	ret

0000000000000996 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 996:	7139                	addi	sp,sp,-64
 998:	fc06                	sd	ra,56(sp)
 99a:	f822                	sd	s0,48(sp)
 99c:	f426                	sd	s1,40(sp)
 99e:	f04a                	sd	s2,32(sp)
 9a0:	ec4e                	sd	s3,24(sp)
 9a2:	e852                	sd	s4,16(sp)
 9a4:	e456                	sd	s5,8(sp)
 9a6:	e05a                	sd	s6,0(sp)
 9a8:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 9aa:	02051493          	slli	s1,a0,0x20
 9ae:	9081                	srli	s1,s1,0x20
 9b0:	04bd                	addi	s1,s1,15
 9b2:	8091                	srli	s1,s1,0x4
 9b4:	00148a1b          	addiw	s4,s1,1
 9b8:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 9ba:	00000517          	auipc	a0,0x0
 9be:	29653503          	ld	a0,662(a0) # c50 <freep>
 9c2:	c515                	beqz	a0,9ee <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9c4:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9c6:	4798                	lw	a4,8(a5)
 9c8:	04977163          	bgeu	a4,s1,a0a <malloc+0x74>
 9cc:	89d2                	mv	s3,s4
 9ce:	000a071b          	sext.w	a4,s4
 9d2:	6685                	lui	a3,0x1
 9d4:	00d77363          	bgeu	a4,a3,9da <malloc+0x44>
 9d8:	6985                	lui	s3,0x1
 9da:	00098b1b          	sext.w	s6,s3
  p = sbrk(nu * sizeof(Header));
 9de:	0049999b          	slliw	s3,s3,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 9e2:	00000917          	auipc	s2,0x0
 9e6:	26e90913          	addi	s2,s2,622 # c50 <freep>
  if(p == (char*)-1)
 9ea:	5afd                	li	s5,-1
 9ec:	a8a5                	j	a64 <malloc+0xce>
    base.s.ptr = freep = prevp = &base;
 9ee:	00000797          	auipc	a5,0x0
 9f2:	26278793          	addi	a5,a5,610 # c50 <freep>
 9f6:	00000717          	auipc	a4,0x0
 9fa:	26270713          	addi	a4,a4,610 # c58 <base>
 9fe:	e398                	sd	a4,0(a5)
 a00:	e798                	sd	a4,8(a5)
    base.s.size = 0;
 a02:	0007a823          	sw	zero,16(a5)
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a06:	87ba                	mv	a5,a4
 a08:	b7d1                	j	9cc <malloc+0x36>
      if(p->s.size == nunits)
 a0a:	02e48c63          	beq	s1,a4,a42 <malloc+0xac>
        p->s.size -= nunits;
 a0e:	4147073b          	subw	a4,a4,s4
 a12:	c798                	sw	a4,8(a5)
        p += p->s.size;
 a14:	02071693          	slli	a3,a4,0x20
 a18:	01c6d713          	srli	a4,a3,0x1c
 a1c:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a1e:	0147a423          	sw	s4,8(a5)
      freep = prevp;
 a22:	00000717          	auipc	a4,0x0
 a26:	22a73723          	sd	a0,558(a4) # c50 <freep>
      return (void*)(p + 1);
 a2a:	01078513          	addi	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 a2e:	70e2                	ld	ra,56(sp)
 a30:	7442                	ld	s0,48(sp)
 a32:	74a2                	ld	s1,40(sp)
 a34:	7902                	ld	s2,32(sp)
 a36:	69e2                	ld	s3,24(sp)
 a38:	6a42                	ld	s4,16(sp)
 a3a:	6aa2                	ld	s5,8(sp)
 a3c:	6b02                	ld	s6,0(sp)
 a3e:	6121                	addi	sp,sp,64
 a40:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 a42:	6398                	ld	a4,0(a5)
 a44:	e118                	sd	a4,0(a0)
 a46:	bff1                	j	a22 <malloc+0x8c>
  hp->s.size = nu;
 a48:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 a4c:	0541                	addi	a0,a0,16
 a4e:	00000097          	auipc	ra,0x0
 a52:	ec6080e7          	jalr	-314(ra) # 914 <free>
  return freep;
 a56:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 a5a:	d971                	beqz	a0,a2e <malloc+0x98>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a5c:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a5e:	4798                	lw	a4,8(a5)
 a60:	fa9775e3          	bgeu	a4,s1,a0a <malloc+0x74>
    if(p == freep)
 a64:	00093703          	ld	a4,0(s2)
 a68:	853e                	mv	a0,a5
 a6a:	fef719e3          	bne	a4,a5,a5c <malloc+0xc6>
  p = sbrk(nu * sizeof(Header));
 a6e:	854e                	mv	a0,s3
 a70:	00000097          	auipc	ra,0x0
 a74:	ada080e7          	jalr	-1318(ra) # 54a <sbrk>
  if(p == (char*)-1)
 a78:	fd5518e3          	bne	a0,s5,a48 <malloc+0xb2>
        return 0;
 a7c:	4501                	li	a0,0
 a7e:	bf45                	j	a2e <malloc+0x98>
