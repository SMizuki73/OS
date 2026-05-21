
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
   a:	1800                	addi	s0,sp,48
   c:	892a                	mv	s2,a0
  static char buf[FAT32_MAX_FILENAME+1];
  int len = strlen(name);
   e:	00000097          	auipc	ra,0x0
  12:	270080e7          	jalr	624(ra) # 27e <strlen>
  16:	0005049b          	sext.w	s1,a0
  if(len >= FAT32_MAX_FILENAME)
  1a:	0fe00793          	li	a5,254
  1e:	0097d963          	bge	a5,s1,30 <fmtname+0x30>
    return name;
  memmove(buf, name, len);
  memset(buf + len, ' ', FAT32_MAX_FILENAME - len);
  buf[FAT32_MAX_FILENAME] = '\0';
  return buf;
}
  22:	854a                	mv	a0,s2
  24:	70a2                	ld	ra,40(sp)
  26:	7402                	ld	s0,32(sp)
  28:	64e2                	ld	s1,24(sp)
  2a:	6942                	ld	s2,16(sp)
  2c:	6145                	addi	sp,sp,48
  2e:	8082                	ret
  30:	e44e                	sd	s3,8(sp)
  memmove(buf, name, len);
  32:	00001997          	auipc	s3,0x1
  36:	f8698993          	addi	s3,s3,-122 # fb8 <buf.0>
  3a:	8626                	mv	a2,s1
  3c:	85ca                	mv	a1,s2
  3e:	854e                	mv	a0,s3
  40:	00000097          	auipc	ra,0x0
  44:	3ce080e7          	jalr	974(ra) # 40e <memmove>
  memset(buf + len, ' ', FAT32_MAX_FILENAME - len);
  48:	0ff00613          	li	a2,255
  4c:	9e05                	subw	a2,a2,s1
  4e:	02000593          	li	a1,32
  52:	00998533          	add	a0,s3,s1
  56:	00000097          	auipc	ra,0x0
  5a:	252080e7          	jalr	594(ra) # 2a8 <memset>
  buf[FAT32_MAX_FILENAME] = '\0';
  5e:	0e098fa3          	sb	zero,255(s3)
  return buf;
  62:	894e                	mv	s2,s3
  64:	69a2                	ld	s3,8(sp)
  66:	bf75                	j	22 <fmtname+0x22>

0000000000000068 <ls>:

void
ls(char *path)
{
  68:	de010113          	addi	sp,sp,-544
  6c:	20113c23          	sd	ra,536(sp)
  70:	20813823          	sd	s0,528(sp)
  74:	21213023          	sd	s2,512(sp)
  78:	1400                	addi	s0,sp,544
  7a:	892a                	mv	s2,a0
  int fd;
  struct stat st;
  struct dirent de;   // readdir 的返回结构

  if((fd = open(path, 0)) < 0){
  7c:	4581                	li	a1,0
  7e:	00000097          	auipc	ra,0x0
  82:	494080e7          	jalr	1172(ra) # 512 <open>
  86:	04054663          	bltz	a0,d2 <ls+0x6a>
  8a:	20913423          	sd	s1,520(sp)
  8e:	84aa                	mv	s1,a0
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if(fstat(fd, &st) < 0){
  90:	f4840593          	addi	a1,s0,-184
  94:	00000097          	auipc	ra,0x0
  98:	488080e7          	jalr	1160(ra) # 51c <fstat>
  9c:	04054663          	bltz	a0,e8 <ls+0x80>
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  if (st.type == T_DIR){
  a0:	f5842703          	lw	a4,-168(s0)
  a4:	4785                	li	a5,1
  a6:	0cf71363          	bne	a4,a5,16c <ls+0x104>
  aa:	ffce                	sd	s3,504(sp)
  ac:	fbd2                	sd	s4,496(sp)
  ae:	f7d6                	sd	s5,488(sp)
  b0:	f3da                	sd	s6,480(sp)
    while(readdir(fd, &de) == 1){
  b2:	de040913          	addi	s2,s0,-544
  b6:	4985                	li	s3,1
      printf("%s %s\t%d\n", fmtname(de.filename),
  b8:	00001a97          	auipc	s5,0x1
  bc:	9b0a8a93          	addi	s5,s5,-1616 # a68 <malloc+0x114>
  c0:	00001b17          	auipc	s6,0x1
  c4:	998b0b13          	addi	s6,s6,-1640 # a58 <malloc+0x104>
  c8:	00001a17          	auipc	s4,0x1
  cc:	9d8a0a13          	addi	s4,s4,-1576 # aa0 <malloc+0x14c>
  d0:	a0a9                	j	11a <ls+0xb2>
    fprintf(2, "ls: cannot open %s\n", path);
  d2:	864a                	mv	a2,s2
  d4:	00001597          	auipc	a1,0x1
  d8:	99c58593          	addi	a1,a1,-1636 # a70 <malloc+0x11c>
  dc:	4509                	li	a0,2
  de:	00000097          	auipc	ra,0x0
  e2:	790080e7          	jalr	1936(ra) # 86e <fprintf>
    return;
  e6:	a895                	j	15a <ls+0xf2>
    fprintf(2, "ls: cannot stat %s\n", path);
  e8:	864a                	mv	a2,s2
  ea:	00001597          	auipc	a1,0x1
  ee:	99e58593          	addi	a1,a1,-1634 # a88 <malloc+0x134>
  f2:	4509                	li	a0,2
  f4:	00000097          	auipc	ra,0x0
  f8:	77a080e7          	jalr	1914(ra) # 86e <fprintf>
    close(fd);
  fc:	8526                	mv	a0,s1
  fe:	00000097          	auipc	ra,0x0
 102:	3f6080e7          	jalr	1014(ra) # 4f4 <close>
    return;
 106:	20813483          	ld	s1,520(sp)
 10a:	a881                	j	15a <ls+0xf2>
      printf("%s %s\t%d\n", fmtname(de.filename),
 10c:	ee842683          	lw	a3,-280(s0)
 110:	8552                	mv	a0,s4
 112:	00000097          	auipc	ra,0x0
 116:	78a080e7          	jalr	1930(ra) # 89c <printf>
    while(readdir(fd, &de) == 1){
 11a:	85ca                	mv	a1,s2
 11c:	8526                	mv	a0,s1
 11e:	00000097          	auipc	ra,0x0
 122:	460080e7          	jalr	1120(ra) # 57e <readdir>
 126:	01351f63          	bne	a0,s3,144 <ls+0xdc>
      printf("%s %s\t%d\n", fmtname(de.filename),
 12a:	854a                	mv	a0,s2
 12c:	00000097          	auipc	ra,0x0
 130:	ed4080e7          	jalr	-300(ra) # 0 <fmtname>
 134:	85aa                	mv	a1,a0
 136:	ee044783          	lbu	a5,-288(s0)
 13a:	8bc1                	andi	a5,a5,16
 13c:	8656                	mv	a2,s5
 13e:	d7f9                	beqz	a5,10c <ls+0xa4>
 140:	865a                	mv	a2,s6
 142:	b7e9                	j	10c <ls+0xa4>
 144:	79fe                	ld	s3,504(sp)
 146:	7a5e                	ld	s4,496(sp)
 148:	7abe                	ld	s5,488(sp)
 14a:	7b1e                	ld	s6,480(sp)
  } else {
    printf("%s %s\t%d\n", fmtname(path),
           st.type == T_DIR ? "DIR " : "FILE",
           st.size);
  }
  close(fd);
 14c:	8526                	mv	a0,s1
 14e:	00000097          	auipc	ra,0x0
 152:	3a6080e7          	jalr	934(ra) # 4f4 <close>
 156:	20813483          	ld	s1,520(sp)
}
 15a:	21813083          	ld	ra,536(sp)
 15e:	21013403          	ld	s0,528(sp)
 162:	20013903          	ld	s2,512(sp)
 166:	22010113          	addi	sp,sp,544
 16a:	8082                	ret
    printf("%s %s\t%d\n", fmtname(path),
 16c:	854a                	mv	a0,s2
 16e:	00000097          	auipc	ra,0x0
 172:	e92080e7          	jalr	-366(ra) # 0 <fmtname>
 176:	85aa                	mv	a1,a0
 178:	f5842703          	lw	a4,-168(s0)
 17c:	4785                	li	a5,1
 17e:	00001617          	auipc	a2,0x1
 182:	8ea60613          	addi	a2,a2,-1814 # a68 <malloc+0x114>
 186:	00f70d63          	beq	a4,a5,1a0 <ls+0x138>
 18a:	f7843683          	ld	a3,-136(s0)
 18e:	00001517          	auipc	a0,0x1
 192:	91250513          	addi	a0,a0,-1774 # aa0 <malloc+0x14c>
 196:	00000097          	auipc	ra,0x0
 19a:	706080e7          	jalr	1798(ra) # 89c <printf>
 19e:	b77d                	j	14c <ls+0xe4>
 1a0:	00001617          	auipc	a2,0x1
 1a4:	8b860613          	addi	a2,a2,-1864 # a58 <malloc+0x104>
 1a8:	b7cd                	j	18a <ls+0x122>

00000000000001aa <main>:

int
main(int argc, char *argv[])
{
 1aa:	1101                	addi	sp,sp,-32
 1ac:	ec06                	sd	ra,24(sp)
 1ae:	e822                	sd	s0,16(sp)
 1b0:	1000                	addi	s0,sp,32
  int i;
  if(argc < 2){
 1b2:	4785                	li	a5,1
 1b4:	02a7db63          	bge	a5,a0,1ea <main+0x40>
 1b8:	e426                	sd	s1,8(sp)
 1ba:	e04a                	sd	s2,0(sp)
 1bc:	00858493          	addi	s1,a1,8
 1c0:	ffe5091b          	addiw	s2,a0,-2
 1c4:	02091793          	slli	a5,s2,0x20
 1c8:	01d7d913          	srli	s2,a5,0x1d
 1cc:	05c1                	addi	a1,a1,16
 1ce:	992e                	add	s2,s2,a1
    ls(".");
    exit(0);
  }
  for(i=1; i<argc; i++)
    ls(argv[i]);
 1d0:	6088                	ld	a0,0(s1)
 1d2:	00000097          	auipc	ra,0x0
 1d6:	e96080e7          	jalr	-362(ra) # 68 <ls>
  for(i=1; i<argc; i++)
 1da:	04a1                	addi	s1,s1,8
 1dc:	ff249ae3          	bne	s1,s2,1d0 <main+0x26>
  exit(0);
 1e0:	4501                	li	a0,0
 1e2:	00000097          	auipc	ra,0x0
 1e6:	2e0080e7          	jalr	736(ra) # 4c2 <exit>
 1ea:	e426                	sd	s1,8(sp)
 1ec:	e04a                	sd	s2,0(sp)
    ls(".");
 1ee:	00001517          	auipc	a0,0x1
 1f2:	8c250513          	addi	a0,a0,-1854 # ab0 <malloc+0x15c>
 1f6:	00000097          	auipc	ra,0x0
 1fa:	e72080e7          	jalr	-398(ra) # 68 <ls>
    exit(0);
 1fe:	4501                	li	a0,0
 200:	00000097          	auipc	ra,0x0
 204:	2c2080e7          	jalr	706(ra) # 4c2 <exit>

0000000000000208 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 208:	1141                	addi	sp,sp,-16
 20a:	e422                	sd	s0,8(sp)
 20c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 20e:	87aa                	mv	a5,a0
 210:	0585                	addi	a1,a1,1
 212:	0785                	addi	a5,a5,1
 214:	fff5c703          	lbu	a4,-1(a1)
 218:	fee78fa3          	sb	a4,-1(a5)
 21c:	fb75                	bnez	a4,210 <strcpy+0x8>
    ;
  return os;
}
 21e:	6422                	ld	s0,8(sp)
 220:	0141                	addi	sp,sp,16
 222:	8082                	ret

0000000000000224 <strcat>:

char*
strcat(char *s, const char *t)
{
 224:	1141                	addi	sp,sp,-16
 226:	e422                	sd	s0,8(sp)
 228:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 22a:	00054783          	lbu	a5,0(a0)
 22e:	c385                	beqz	a5,24e <strcat+0x2a>
 230:	87aa                	mv	a5,a0
    s++;
 232:	0785                	addi	a5,a5,1
  while(*s)
 234:	0007c703          	lbu	a4,0(a5)
 238:	ff6d                	bnez	a4,232 <strcat+0xe>
  while((*s++ = *t++))
 23a:	0585                	addi	a1,a1,1
 23c:	0785                	addi	a5,a5,1
 23e:	fff5c703          	lbu	a4,-1(a1)
 242:	fee78fa3          	sb	a4,-1(a5)
 246:	fb75                	bnez	a4,23a <strcat+0x16>
    ;
  return os;
}
 248:	6422                	ld	s0,8(sp)
 24a:	0141                	addi	sp,sp,16
 24c:	8082                	ret
  while(*s)
 24e:	87aa                	mv	a5,a0
 250:	b7ed                	j	23a <strcat+0x16>

0000000000000252 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 252:	1141                	addi	sp,sp,-16
 254:	e422                	sd	s0,8(sp)
 256:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 258:	00054783          	lbu	a5,0(a0)
 25c:	cb91                	beqz	a5,270 <strcmp+0x1e>
 25e:	0005c703          	lbu	a4,0(a1)
 262:	00f71763          	bne	a4,a5,270 <strcmp+0x1e>
    p++, q++;
 266:	0505                	addi	a0,a0,1
 268:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 26a:	00054783          	lbu	a5,0(a0)
 26e:	fbe5                	bnez	a5,25e <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 270:	0005c503          	lbu	a0,0(a1)
}
 274:	40a7853b          	subw	a0,a5,a0
 278:	6422                	ld	s0,8(sp)
 27a:	0141                	addi	sp,sp,16
 27c:	8082                	ret

000000000000027e <strlen>:

uint
strlen(const char *s)
{
 27e:	1141                	addi	sp,sp,-16
 280:	e422                	sd	s0,8(sp)
 282:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 284:	00054783          	lbu	a5,0(a0)
 288:	cf91                	beqz	a5,2a4 <strlen+0x26>
 28a:	0505                	addi	a0,a0,1
 28c:	87aa                	mv	a5,a0
 28e:	86be                	mv	a3,a5
 290:	0785                	addi	a5,a5,1
 292:	fff7c703          	lbu	a4,-1(a5)
 296:	ff65                	bnez	a4,28e <strlen+0x10>
 298:	40a6853b          	subw	a0,a3,a0
 29c:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 29e:	6422                	ld	s0,8(sp)
 2a0:	0141                	addi	sp,sp,16
 2a2:	8082                	ret
  for(n = 0; s[n]; n++)
 2a4:	4501                	li	a0,0
 2a6:	bfe5                	j	29e <strlen+0x20>

00000000000002a8 <memset>:

void*
memset(void *dst, int c, uint n)
{
 2a8:	1141                	addi	sp,sp,-16
 2aa:	e422                	sd	s0,8(sp)
 2ac:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2ae:	ca19                	beqz	a2,2c4 <memset+0x1c>
 2b0:	87aa                	mv	a5,a0
 2b2:	1602                	slli	a2,a2,0x20
 2b4:	9201                	srli	a2,a2,0x20
 2b6:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2ba:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2be:	0785                	addi	a5,a5,1
 2c0:	fee79de3          	bne	a5,a4,2ba <memset+0x12>
  }
  return dst;
}
 2c4:	6422                	ld	s0,8(sp)
 2c6:	0141                	addi	sp,sp,16
 2c8:	8082                	ret

00000000000002ca <strchr>:

char*
strchr(const char *s, char c)
{
 2ca:	1141                	addi	sp,sp,-16
 2cc:	e422                	sd	s0,8(sp)
 2ce:	0800                	addi	s0,sp,16
  for(; *s; s++)
 2d0:	00054783          	lbu	a5,0(a0)
 2d4:	cb99                	beqz	a5,2ea <strchr+0x20>
    if(*s == c)
 2d6:	00f58763          	beq	a1,a5,2e4 <strchr+0x1a>
  for(; *s; s++)
 2da:	0505                	addi	a0,a0,1
 2dc:	00054783          	lbu	a5,0(a0)
 2e0:	fbfd                	bnez	a5,2d6 <strchr+0xc>
      return (char*)s;
  return 0;
 2e2:	4501                	li	a0,0
}
 2e4:	6422                	ld	s0,8(sp)
 2e6:	0141                	addi	sp,sp,16
 2e8:	8082                	ret
  return 0;
 2ea:	4501                	li	a0,0
 2ec:	bfe5                	j	2e4 <strchr+0x1a>

00000000000002ee <gets>:

char*
gets(char *buf, int max)
{
 2ee:	711d                	addi	sp,sp,-96
 2f0:	ec86                	sd	ra,88(sp)
 2f2:	e8a2                	sd	s0,80(sp)
 2f4:	e4a6                	sd	s1,72(sp)
 2f6:	e0ca                	sd	s2,64(sp)
 2f8:	fc4e                	sd	s3,56(sp)
 2fa:	f852                	sd	s4,48(sp)
 2fc:	f456                	sd	s5,40(sp)
 2fe:	f05a                	sd	s6,32(sp)
 300:	ec5e                	sd	s7,24(sp)
 302:	e862                	sd	s8,16(sp)
 304:	1080                	addi	s0,sp,96
 306:	8baa                	mv	s7,a0
 308:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 30a:	892a                	mv	s2,a0
 30c:	4481                	li	s1,0
    cc = read(0, &c, 1);
 30e:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 312:	4b29                	li	s6,10
 314:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 316:	89a6                	mv	s3,s1
 318:	2485                	addiw	s1,s1,1
 31a:	0344d763          	bge	s1,s4,348 <gets+0x5a>
    cc = read(0, &c, 1);
 31e:	4605                	li	a2,1
 320:	85d6                	mv	a1,s5
 322:	4501                	li	a0,0
 324:	00000097          	auipc	ra,0x0
 328:	1bc080e7          	jalr	444(ra) # 4e0 <read>
    if(cc < 1)
 32c:	00a05e63          	blez	a0,348 <gets+0x5a>
    buf[i++] = c;
 330:	faf44783          	lbu	a5,-81(s0)
 334:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 338:	01678763          	beq	a5,s6,346 <gets+0x58>
 33c:	0905                	addi	s2,s2,1
 33e:	fd879ce3          	bne	a5,s8,316 <gets+0x28>
    buf[i++] = c;
 342:	89a6                	mv	s3,s1
 344:	a011                	j	348 <gets+0x5a>
 346:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 348:	99de                	add	s3,s3,s7
 34a:	00098023          	sb	zero,0(s3)
  return buf;
}
 34e:	855e                	mv	a0,s7
 350:	60e6                	ld	ra,88(sp)
 352:	6446                	ld	s0,80(sp)
 354:	64a6                	ld	s1,72(sp)
 356:	6906                	ld	s2,64(sp)
 358:	79e2                	ld	s3,56(sp)
 35a:	7a42                	ld	s4,48(sp)
 35c:	7aa2                	ld	s5,40(sp)
 35e:	7b02                	ld	s6,32(sp)
 360:	6be2                	ld	s7,24(sp)
 362:	6c42                	ld	s8,16(sp)
 364:	6125                	addi	sp,sp,96
 366:	8082                	ret

0000000000000368 <stat>:

int
stat(const char *n, struct stat *st)
{
 368:	1101                	addi	sp,sp,-32
 36a:	ec06                	sd	ra,24(sp)
 36c:	e822                	sd	s0,16(sp)
 36e:	e04a                	sd	s2,0(sp)
 370:	1000                	addi	s0,sp,32
 372:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 374:	4581                	li	a1,0
 376:	00000097          	auipc	ra,0x0
 37a:	19c080e7          	jalr	412(ra) # 512 <open>
  if(fd < 0)
 37e:	02054663          	bltz	a0,3aa <stat+0x42>
 382:	e426                	sd	s1,8(sp)
 384:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 386:	85ca                	mv	a1,s2
 388:	00000097          	auipc	ra,0x0
 38c:	194080e7          	jalr	404(ra) # 51c <fstat>
 390:	892a                	mv	s2,a0
  close(fd);
 392:	8526                	mv	a0,s1
 394:	00000097          	auipc	ra,0x0
 398:	160080e7          	jalr	352(ra) # 4f4 <close>
  return r;
 39c:	64a2                	ld	s1,8(sp)
}
 39e:	854a                	mv	a0,s2
 3a0:	60e2                	ld	ra,24(sp)
 3a2:	6442                	ld	s0,16(sp)
 3a4:	6902                	ld	s2,0(sp)
 3a6:	6105                	addi	sp,sp,32
 3a8:	8082                	ret
    return -1;
 3aa:	597d                	li	s2,-1
 3ac:	bfcd                	j	39e <stat+0x36>

00000000000003ae <atoi>:

int
atoi(const char *s)
{
 3ae:	1141                	addi	sp,sp,-16
 3b0:	e422                	sd	s0,8(sp)
 3b2:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 3b4:	00054703          	lbu	a4,0(a0)
 3b8:	02d00793          	li	a5,45
  int neg = 1;
 3bc:	4585                	li	a1,1
  if (*s == '-') {
 3be:	04f70363          	beq	a4,a5,404 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 3c2:	00054703          	lbu	a4,0(a0)
 3c6:	fd07079b          	addiw	a5,a4,-48
 3ca:	0ff7f793          	zext.b	a5,a5
 3ce:	46a5                	li	a3,9
 3d0:	02f6ed63          	bltu	a3,a5,40a <atoi+0x5c>
  n = 0;
 3d4:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 3d6:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 3d8:	0505                	addi	a0,a0,1
 3da:	0026979b          	slliw	a5,a3,0x2
 3de:	9fb5                	addw	a5,a5,a3
 3e0:	0017979b          	slliw	a5,a5,0x1
 3e4:	9fb9                	addw	a5,a5,a4
 3e6:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 3ea:	00054703          	lbu	a4,0(a0)
 3ee:	fd07079b          	addiw	a5,a4,-48
 3f2:	0ff7f793          	zext.b	a5,a5
 3f6:	fef671e3          	bgeu	a2,a5,3d8 <atoi+0x2a>
  return n * neg;
}
 3fa:	02d5853b          	mulw	a0,a1,a3
 3fe:	6422                	ld	s0,8(sp)
 400:	0141                	addi	sp,sp,16
 402:	8082                	ret
    s++;
 404:	0505                	addi	a0,a0,1
    neg = -1;
 406:	55fd                	li	a1,-1
 408:	bf6d                	j	3c2 <atoi+0x14>
  n = 0;
 40a:	4681                	li	a3,0
 40c:	b7fd                	j	3fa <atoi+0x4c>

000000000000040e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 40e:	1141                	addi	sp,sp,-16
 410:	e422                	sd	s0,8(sp)
 412:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 414:	02b57463          	bgeu	a0,a1,43c <memmove+0x2e>
    while(n-- > 0)
 418:	00c05f63          	blez	a2,436 <memmove+0x28>
 41c:	1602                	slli	a2,a2,0x20
 41e:	9201                	srli	a2,a2,0x20
 420:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 424:	872a                	mv	a4,a0
      *dst++ = *src++;
 426:	0585                	addi	a1,a1,1
 428:	0705                	addi	a4,a4,1
 42a:	fff5c683          	lbu	a3,-1(a1)
 42e:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 432:	fef71ae3          	bne	a4,a5,426 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 436:	6422                	ld	s0,8(sp)
 438:	0141                	addi	sp,sp,16
 43a:	8082                	ret
    dst += n;
 43c:	00c50733          	add	a4,a0,a2
    src += n;
 440:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 442:	fec05ae3          	blez	a2,436 <memmove+0x28>
 446:	fff6079b          	addiw	a5,a2,-1
 44a:	1782                	slli	a5,a5,0x20
 44c:	9381                	srli	a5,a5,0x20
 44e:	fff7c793          	not	a5,a5
 452:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 454:	15fd                	addi	a1,a1,-1
 456:	177d                	addi	a4,a4,-1
 458:	0005c683          	lbu	a3,0(a1)
 45c:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 460:	fee79ae3          	bne	a5,a4,454 <memmove+0x46>
 464:	bfc9                	j	436 <memmove+0x28>

0000000000000466 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 466:	1141                	addi	sp,sp,-16
 468:	e422                	sd	s0,8(sp)
 46a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 46c:	ca05                	beqz	a2,49c <memcmp+0x36>
 46e:	fff6069b          	addiw	a3,a2,-1
 472:	1682                	slli	a3,a3,0x20
 474:	9281                	srli	a3,a3,0x20
 476:	0685                	addi	a3,a3,1
 478:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 47a:	00054783          	lbu	a5,0(a0)
 47e:	0005c703          	lbu	a4,0(a1)
 482:	00e79863          	bne	a5,a4,492 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 486:	0505                	addi	a0,a0,1
    p2++;
 488:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 48a:	fed518e3          	bne	a0,a3,47a <memcmp+0x14>
  }
  return 0;
 48e:	4501                	li	a0,0
 490:	a019                	j	496 <memcmp+0x30>
      return *p1 - *p2;
 492:	40e7853b          	subw	a0,a5,a4
}
 496:	6422                	ld	s0,8(sp)
 498:	0141                	addi	sp,sp,16
 49a:	8082                	ret
  return 0;
 49c:	4501                	li	a0,0
 49e:	bfe5                	j	496 <memcmp+0x30>

00000000000004a0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 4a0:	1141                	addi	sp,sp,-16
 4a2:	e406                	sd	ra,8(sp)
 4a4:	e022                	sd	s0,0(sp)
 4a6:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 4a8:	00000097          	auipc	ra,0x0
 4ac:	f66080e7          	jalr	-154(ra) # 40e <memmove>
}
 4b0:	60a2                	ld	ra,8(sp)
 4b2:	6402                	ld	s0,0(sp)
 4b4:	0141                	addi	sp,sp,16
 4b6:	8082                	ret

00000000000004b8 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 4b8:	1f500893          	li	a7,501
 ecall
 4bc:	00000073          	ecall
 ret
 4c0:	8082                	ret

00000000000004c2 <exit>:
.global exit
exit:
 li a7, SYS_exit
 4c2:	05d00893          	li	a7,93
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <wait>:
.global wait
wait:
 li a7, SYS_wait
 4cc:	1f600893          	li	a7,502
 ecall
 4d0:	00000073          	ecall
 ret
 4d4:	8082                	ret

00000000000004d6 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4d6:	03b00893          	li	a7,59
 ecall
 4da:	00000073          	ecall
 ret
 4de:	8082                	ret

00000000000004e0 <read>:
.global read
read:
 li a7, SYS_read
 4e0:	03f00893          	li	a7,63
 ecall
 4e4:	00000073          	ecall
 ret
 4e8:	8082                	ret

00000000000004ea <write>:
.global write
write:
 li a7, SYS_write
 4ea:	04000893          	li	a7,64
 ecall
 4ee:	00000073          	ecall
 ret
 4f2:	8082                	ret

00000000000004f4 <close>:
.global close
close:
 li a7, SYS_close
 4f4:	03900893          	li	a7,57
 ecall
 4f8:	00000073          	ecall
 ret
 4fc:	8082                	ret

00000000000004fe <kill>:
.global kill
kill:
 li a7, SYS_kill
 4fe:	1f700893          	li	a7,503
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <exec>:
.global exec
exec:
 li a7, SYS_exec
 508:	0dd00893          	li	a7,221
 ecall
 50c:	00000073          	ecall
 ret
 510:	8082                	ret

0000000000000512 <open>:
.global open
open:
 li a7, SYS_open
 512:	1fb00893          	li	a7,507
 ecall
 516:	00000073          	ecall
 ret
 51a:	8082                	ret

000000000000051c <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 51c:	05000893          	li	a7,80
 ecall
 520:	00000073          	ecall
 ret
 524:	8082                	ret

0000000000000526 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 526:	1fc00893          	li	a7,508
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 530:	03100893          	li	a7,49
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <dup>:
.global dup
dup:
 li a7, SYS_dup
 53a:	48dd                	li	a7,23
 ecall
 53c:	00000073          	ecall
 ret
 540:	8082                	ret

0000000000000542 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 542:	0ac00893          	li	a7,172
 ecall
 546:	00000073          	ecall
 ret
 54a:	8082                	ret

000000000000054c <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 54c:	1f800893          	li	a7,504
 ecall
 550:	00000073          	ecall
 ret
 554:	8082                	ret

0000000000000556 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 556:	1f900893          	li	a7,505
 ecall
 55a:	00000073          	ecall
 ret
 55e:	8082                	ret

0000000000000560 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 560:	1fa00893          	li	a7,506
 ecall
 564:	00000073          	ecall
 ret
 568:	8082                	ret

000000000000056a <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 56a:	20000893          	li	a7,512
 ecall
 56e:	00000073          	ecall
 ret
 572:	8082                	ret

0000000000000574 <dev>:
.global dev
dev:
 li a7, SYS_dev
 574:	20100893          	li	a7,513
 ecall
 578:	00000073          	ecall
 ret
 57c:	8082                	ret

000000000000057e <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 57e:	20200893          	li	a7,514
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 588:	48c5                	li	a7,17
 ecall
 58a:	00000073          	ecall
 ret
 58e:	8082                	ret

0000000000000590 <remove>:
.global remove
remove:
 li a7, SYS_remove
 590:	1fd00893          	li	a7,509
 ecall
 594:	00000073          	ecall
 ret
 598:	8082                	ret

000000000000059a <trace>:
.global trace
trace:
 li a7, SYS_trace
 59a:	1fe00893          	li	a7,510
 ecall
 59e:	00000073          	ecall
 ret
 5a2:	8082                	ret

00000000000005a4 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 5a4:	1ff00893          	li	a7,511
 ecall
 5a8:	00000073          	ecall
 ret
 5ac:	8082                	ret

00000000000005ae <rename>:
.global rename
rename:
 li a7, SYS_rename
 5ae:	20300893          	li	a7,515
 ecall
 5b2:	00000073          	ecall
 ret
 5b6:	8082                	ret

00000000000005b8 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 5b8:	0d200893          	li	a7,210
 ecall
 5bc:	00000073          	ecall
 ret
 5c0:	8082                	ret

00000000000005c2 <times>:
.global times
times:
 li a7, SYS_times
 5c2:	09900893          	li	a7,153
 ecall
 5c6:	00000073          	ecall
 ret
 5ca:	8082                	ret

00000000000005cc <uname>:
.global uname
uname:
 li a7, SYS_uname
 5cc:	0a000893          	li	a7,160
 ecall
 5d0:	00000073          	ecall
 ret
 5d4:	8082                	ret

00000000000005d6 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5d6:	1101                	addi	sp,sp,-32
 5d8:	ec06                	sd	ra,24(sp)
 5da:	e822                	sd	s0,16(sp)
 5dc:	1000                	addi	s0,sp,32
 5de:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5e2:	4605                	li	a2,1
 5e4:	fef40593          	addi	a1,s0,-17
 5e8:	00000097          	auipc	ra,0x0
 5ec:	f02080e7          	jalr	-254(ra) # 4ea <write>
}
 5f0:	60e2                	ld	ra,24(sp)
 5f2:	6442                	ld	s0,16(sp)
 5f4:	6105                	addi	sp,sp,32
 5f6:	8082                	ret

00000000000005f8 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5f8:	7139                	addi	sp,sp,-64
 5fa:	fc06                	sd	ra,56(sp)
 5fc:	f822                	sd	s0,48(sp)
 5fe:	f426                	sd	s1,40(sp)
 600:	ec4e                	sd	s3,24(sp)
 602:	0080                	addi	s0,sp,64
 604:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 606:	c299                	beqz	a3,60c <printint+0x14>
 608:	0805c963          	bltz	a1,69a <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 60c:	2581                	sext.w	a1,a1
  neg = 0;
 60e:	4881                	li	a7,0
  }

  i = 0;
 610:	fc040993          	addi	s3,s0,-64
  neg = 0;
 614:	86ce                	mv	a3,s3
  i = 0;
 616:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 618:	2601                	sext.w	a2,a2
 61a:	00000517          	auipc	a0,0x0
 61e:	4fe50513          	addi	a0,a0,1278 # b18 <digits>
 622:	883a                	mv	a6,a4
 624:	2705                	addiw	a4,a4,1
 626:	02c5f7bb          	remuw	a5,a1,a2
 62a:	1782                	slli	a5,a5,0x20
 62c:	9381                	srli	a5,a5,0x20
 62e:	97aa                	add	a5,a5,a0
 630:	0007c783          	lbu	a5,0(a5)
 634:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 638:	0005879b          	sext.w	a5,a1
 63c:	02c5d5bb          	divuw	a1,a1,a2
 640:	0685                	addi	a3,a3,1
 642:	fec7f0e3          	bgeu	a5,a2,622 <printint+0x2a>
  if(neg)
 646:	00088c63          	beqz	a7,65e <printint+0x66>
    buf[i++] = '-';
 64a:	fd070793          	addi	a5,a4,-48
 64e:	00878733          	add	a4,a5,s0
 652:	02d00793          	li	a5,45
 656:	fef70823          	sb	a5,-16(a4)
 65a:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 65e:	02e05863          	blez	a4,68e <printint+0x96>
 662:	f04a                	sd	s2,32(sp)
 664:	fc040913          	addi	s2,s0,-64
 668:	993a                	add	s2,s2,a4
 66a:	19fd                	addi	s3,s3,-1
 66c:	99ba                	add	s3,s3,a4
 66e:	377d                	addiw	a4,a4,-1
 670:	1702                	slli	a4,a4,0x20
 672:	9301                	srli	a4,a4,0x20
 674:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 678:	fff94583          	lbu	a1,-1(s2)
 67c:	8526                	mv	a0,s1
 67e:	00000097          	auipc	ra,0x0
 682:	f58080e7          	jalr	-168(ra) # 5d6 <putc>
  while(--i >= 0)
 686:	197d                	addi	s2,s2,-1
 688:	ff3918e3          	bne	s2,s3,678 <printint+0x80>
 68c:	7902                	ld	s2,32(sp)
}
 68e:	70e2                	ld	ra,56(sp)
 690:	7442                	ld	s0,48(sp)
 692:	74a2                	ld	s1,40(sp)
 694:	69e2                	ld	s3,24(sp)
 696:	6121                	addi	sp,sp,64
 698:	8082                	ret
    x = -xx;
 69a:	40b005bb          	negw	a1,a1
    neg = 1;
 69e:	4885                	li	a7,1
    x = -xx;
 6a0:	bf85                	j	610 <printint+0x18>

00000000000006a2 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 6a2:	715d                	addi	sp,sp,-80
 6a4:	e486                	sd	ra,72(sp)
 6a6:	e0a2                	sd	s0,64(sp)
 6a8:	f84a                	sd	s2,48(sp)
 6aa:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 6ac:	0005c903          	lbu	s2,0(a1)
 6b0:	1a090a63          	beqz	s2,864 <vprintf+0x1c2>
 6b4:	fc26                	sd	s1,56(sp)
 6b6:	f44e                	sd	s3,40(sp)
 6b8:	f052                	sd	s4,32(sp)
 6ba:	ec56                	sd	s5,24(sp)
 6bc:	e85a                	sd	s6,16(sp)
 6be:	e45e                	sd	s7,8(sp)
 6c0:	8aaa                	mv	s5,a0
 6c2:	8bb2                	mv	s7,a2
 6c4:	00158493          	addi	s1,a1,1
  state = 0;
 6c8:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 6ca:	02500a13          	li	s4,37
 6ce:	4b55                	li	s6,21
 6d0:	a839                	j	6ee <vprintf+0x4c>
        putc(fd, c);
 6d2:	85ca                	mv	a1,s2
 6d4:	8556                	mv	a0,s5
 6d6:	00000097          	auipc	ra,0x0
 6da:	f00080e7          	jalr	-256(ra) # 5d6 <putc>
 6de:	a019                	j	6e4 <vprintf+0x42>
    } else if(state == '%'){
 6e0:	01498d63          	beq	s3,s4,6fa <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6e4:	0485                	addi	s1,s1,1
 6e6:	fff4c903          	lbu	s2,-1(s1)
 6ea:	16090763          	beqz	s2,858 <vprintf+0x1b6>
    if(state == 0){
 6ee:	fe0999e3          	bnez	s3,6e0 <vprintf+0x3e>
      if(c == '%'){
 6f2:	ff4910e3          	bne	s2,s4,6d2 <vprintf+0x30>
        state = '%';
 6f6:	89d2                	mv	s3,s4
 6f8:	b7f5                	j	6e4 <vprintf+0x42>
      if(c == 'd'){
 6fa:	13490463          	beq	s2,s4,822 <vprintf+0x180>
 6fe:	f9d9079b          	addiw	a5,s2,-99
 702:	0ff7f793          	zext.b	a5,a5
 706:	12fb6763          	bltu	s6,a5,834 <vprintf+0x192>
 70a:	f9d9079b          	addiw	a5,s2,-99
 70e:	0ff7f713          	zext.b	a4,a5
 712:	12eb6163          	bltu	s6,a4,834 <vprintf+0x192>
 716:	00271793          	slli	a5,a4,0x2
 71a:	00000717          	auipc	a4,0x0
 71e:	3a670713          	addi	a4,a4,934 # ac0 <malloc+0x16c>
 722:	97ba                	add	a5,a5,a4
 724:	439c                	lw	a5,0(a5)
 726:	97ba                	add	a5,a5,a4
 728:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 72a:	008b8913          	addi	s2,s7,8
 72e:	4685                	li	a3,1
 730:	4629                	li	a2,10
 732:	000ba583          	lw	a1,0(s7)
 736:	8556                	mv	a0,s5
 738:	00000097          	auipc	ra,0x0
 73c:	ec0080e7          	jalr	-320(ra) # 5f8 <printint>
 740:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 742:	4981                	li	s3,0
 744:	b745                	j	6e4 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 746:	008b8913          	addi	s2,s7,8
 74a:	4681                	li	a3,0
 74c:	4629                	li	a2,10
 74e:	000ba583          	lw	a1,0(s7)
 752:	8556                	mv	a0,s5
 754:	00000097          	auipc	ra,0x0
 758:	ea4080e7          	jalr	-348(ra) # 5f8 <printint>
 75c:	8bca                	mv	s7,s2
      state = 0;
 75e:	4981                	li	s3,0
 760:	b751                	j	6e4 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 762:	008b8913          	addi	s2,s7,8
 766:	4681                	li	a3,0
 768:	4641                	li	a2,16
 76a:	000ba583          	lw	a1,0(s7)
 76e:	8556                	mv	a0,s5
 770:	00000097          	auipc	ra,0x0
 774:	e88080e7          	jalr	-376(ra) # 5f8 <printint>
 778:	8bca                	mv	s7,s2
      state = 0;
 77a:	4981                	li	s3,0
 77c:	b7a5                	j	6e4 <vprintf+0x42>
 77e:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 780:	008b8c13          	addi	s8,s7,8
 784:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 788:	03000593          	li	a1,48
 78c:	8556                	mv	a0,s5
 78e:	00000097          	auipc	ra,0x0
 792:	e48080e7          	jalr	-440(ra) # 5d6 <putc>
  putc(fd, 'x');
 796:	07800593          	li	a1,120
 79a:	8556                	mv	a0,s5
 79c:	00000097          	auipc	ra,0x0
 7a0:	e3a080e7          	jalr	-454(ra) # 5d6 <putc>
 7a4:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 7a6:	00000b97          	auipc	s7,0x0
 7aa:	372b8b93          	addi	s7,s7,882 # b18 <digits>
 7ae:	03c9d793          	srli	a5,s3,0x3c
 7b2:	97de                	add	a5,a5,s7
 7b4:	0007c583          	lbu	a1,0(a5)
 7b8:	8556                	mv	a0,s5
 7ba:	00000097          	auipc	ra,0x0
 7be:	e1c080e7          	jalr	-484(ra) # 5d6 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7c2:	0992                	slli	s3,s3,0x4
 7c4:	397d                	addiw	s2,s2,-1
 7c6:	fe0914e3          	bnez	s2,7ae <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 7ca:	8be2                	mv	s7,s8
      state = 0;
 7cc:	4981                	li	s3,0
 7ce:	6c02                	ld	s8,0(sp)
 7d0:	bf11                	j	6e4 <vprintf+0x42>
        s = va_arg(ap, char*);
 7d2:	008b8993          	addi	s3,s7,8
 7d6:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7da:	02090163          	beqz	s2,7fc <vprintf+0x15a>
        while(*s != 0){
 7de:	00094583          	lbu	a1,0(s2)
 7e2:	c9a5                	beqz	a1,852 <vprintf+0x1b0>
          putc(fd, *s);
 7e4:	8556                	mv	a0,s5
 7e6:	00000097          	auipc	ra,0x0
 7ea:	df0080e7          	jalr	-528(ra) # 5d6 <putc>
          s++;
 7ee:	0905                	addi	s2,s2,1
        while(*s != 0){
 7f0:	00094583          	lbu	a1,0(s2)
 7f4:	f9e5                	bnez	a1,7e4 <vprintf+0x142>
        s = va_arg(ap, char*);
 7f6:	8bce                	mv	s7,s3
      state = 0;
 7f8:	4981                	li	s3,0
 7fa:	b5ed                	j	6e4 <vprintf+0x42>
          s = "(null)";
 7fc:	00000917          	auipc	s2,0x0
 800:	2bc90913          	addi	s2,s2,700 # ab8 <malloc+0x164>
        while(*s != 0){
 804:	02800593          	li	a1,40
 808:	bff1                	j	7e4 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 80a:	008b8913          	addi	s2,s7,8
 80e:	000bc583          	lbu	a1,0(s7)
 812:	8556                	mv	a0,s5
 814:	00000097          	auipc	ra,0x0
 818:	dc2080e7          	jalr	-574(ra) # 5d6 <putc>
 81c:	8bca                	mv	s7,s2
      state = 0;
 81e:	4981                	li	s3,0
 820:	b5d1                	j	6e4 <vprintf+0x42>
        putc(fd, c);
 822:	02500593          	li	a1,37
 826:	8556                	mv	a0,s5
 828:	00000097          	auipc	ra,0x0
 82c:	dae080e7          	jalr	-594(ra) # 5d6 <putc>
      state = 0;
 830:	4981                	li	s3,0
 832:	bd4d                	j	6e4 <vprintf+0x42>
        putc(fd, '%');
 834:	02500593          	li	a1,37
 838:	8556                	mv	a0,s5
 83a:	00000097          	auipc	ra,0x0
 83e:	d9c080e7          	jalr	-612(ra) # 5d6 <putc>
        putc(fd, c);
 842:	85ca                	mv	a1,s2
 844:	8556                	mv	a0,s5
 846:	00000097          	auipc	ra,0x0
 84a:	d90080e7          	jalr	-624(ra) # 5d6 <putc>
      state = 0;
 84e:	4981                	li	s3,0
 850:	bd51                	j	6e4 <vprintf+0x42>
        s = va_arg(ap, char*);
 852:	8bce                	mv	s7,s3
      state = 0;
 854:	4981                	li	s3,0
 856:	b579                	j	6e4 <vprintf+0x42>
 858:	74e2                	ld	s1,56(sp)
 85a:	79a2                	ld	s3,40(sp)
 85c:	7a02                	ld	s4,32(sp)
 85e:	6ae2                	ld	s5,24(sp)
 860:	6b42                	ld	s6,16(sp)
 862:	6ba2                	ld	s7,8(sp)
    }
  }
}
 864:	60a6                	ld	ra,72(sp)
 866:	6406                	ld	s0,64(sp)
 868:	7942                	ld	s2,48(sp)
 86a:	6161                	addi	sp,sp,80
 86c:	8082                	ret

000000000000086e <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 86e:	715d                	addi	sp,sp,-80
 870:	ec06                	sd	ra,24(sp)
 872:	e822                	sd	s0,16(sp)
 874:	1000                	addi	s0,sp,32
 876:	e010                	sd	a2,0(s0)
 878:	e414                	sd	a3,8(s0)
 87a:	e818                	sd	a4,16(s0)
 87c:	ec1c                	sd	a5,24(s0)
 87e:	03043023          	sd	a6,32(s0)
 882:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 886:	8622                	mv	a2,s0
 888:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 88c:	00000097          	auipc	ra,0x0
 890:	e16080e7          	jalr	-490(ra) # 6a2 <vprintf>
}
 894:	60e2                	ld	ra,24(sp)
 896:	6442                	ld	s0,16(sp)
 898:	6161                	addi	sp,sp,80
 89a:	8082                	ret

000000000000089c <printf>:

void
printf(const char *fmt, ...)
{
 89c:	711d                	addi	sp,sp,-96
 89e:	ec06                	sd	ra,24(sp)
 8a0:	e822                	sd	s0,16(sp)
 8a2:	1000                	addi	s0,sp,32
 8a4:	e40c                	sd	a1,8(s0)
 8a6:	e810                	sd	a2,16(s0)
 8a8:	ec14                	sd	a3,24(s0)
 8aa:	f018                	sd	a4,32(s0)
 8ac:	f41c                	sd	a5,40(s0)
 8ae:	03043823          	sd	a6,48(s0)
 8b2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8b6:	00840613          	addi	a2,s0,8
 8ba:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8be:	85aa                	mv	a1,a0
 8c0:	4505                	li	a0,1
 8c2:	00000097          	auipc	ra,0x0
 8c6:	de0080e7          	jalr	-544(ra) # 6a2 <vprintf>
}
 8ca:	60e2                	ld	ra,24(sp)
 8cc:	6442                	ld	s0,16(sp)
 8ce:	6125                	addi	sp,sp,96
 8d0:	8082                	ret

00000000000008d2 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8d2:	1141                	addi	sp,sp,-16
 8d4:	e422                	sd	s0,8(sp)
 8d6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8d8:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8dc:	00000797          	auipc	a5,0x0
 8e0:	7dc7b783          	ld	a5,2012(a5) # 10b8 <freep>
 8e4:	a02d                	j	90e <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8e6:	4618                	lw	a4,8(a2)
 8e8:	9f2d                	addw	a4,a4,a1
 8ea:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8ee:	6398                	ld	a4,0(a5)
 8f0:	6310                	ld	a2,0(a4)
 8f2:	a83d                	j	930 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8f4:	ff852703          	lw	a4,-8(a0)
 8f8:	9f31                	addw	a4,a4,a2
 8fa:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8fc:	ff053683          	ld	a3,-16(a0)
 900:	a091                	j	944 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 902:	6398                	ld	a4,0(a5)
 904:	00e7e463          	bltu	a5,a4,90c <free+0x3a>
 908:	00e6ea63          	bltu	a3,a4,91c <free+0x4a>
{
 90c:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 90e:	fed7fae3          	bgeu	a5,a3,902 <free+0x30>
 912:	6398                	ld	a4,0(a5)
 914:	00e6e463          	bltu	a3,a4,91c <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 918:	fee7eae3          	bltu	a5,a4,90c <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 91c:	ff852583          	lw	a1,-8(a0)
 920:	6390                	ld	a2,0(a5)
 922:	02059813          	slli	a6,a1,0x20
 926:	01c85713          	srli	a4,a6,0x1c
 92a:	9736                	add	a4,a4,a3
 92c:	fae60de3          	beq	a2,a4,8e6 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 930:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 934:	4790                	lw	a2,8(a5)
 936:	02061593          	slli	a1,a2,0x20
 93a:	01c5d713          	srli	a4,a1,0x1c
 93e:	973e                	add	a4,a4,a5
 940:	fae68ae3          	beq	a3,a4,8f4 <free+0x22>
    p->s.ptr = bp->s.ptr;
 944:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 946:	00000717          	auipc	a4,0x0
 94a:	76f73923          	sd	a5,1906(a4) # 10b8 <freep>
}
 94e:	6422                	ld	s0,8(sp)
 950:	0141                	addi	sp,sp,16
 952:	8082                	ret

0000000000000954 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 954:	7139                	addi	sp,sp,-64
 956:	fc06                	sd	ra,56(sp)
 958:	f822                	sd	s0,48(sp)
 95a:	f426                	sd	s1,40(sp)
 95c:	ec4e                	sd	s3,24(sp)
 95e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 960:	02051493          	slli	s1,a0,0x20
 964:	9081                	srli	s1,s1,0x20
 966:	04bd                	addi	s1,s1,15
 968:	8091                	srli	s1,s1,0x4
 96a:	0014899b          	addiw	s3,s1,1
 96e:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 970:	00000517          	auipc	a0,0x0
 974:	74853503          	ld	a0,1864(a0) # 10b8 <freep>
 978:	c915                	beqz	a0,9ac <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 97a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 97c:	4798                	lw	a4,8(a5)
 97e:	08977f63          	bgeu	a4,s1,a1c <malloc+0xc8>
 982:	f04a                	sd	s2,32(sp)
 984:	e852                	sd	s4,16(sp)
 986:	e456                	sd	s5,8(sp)
 988:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 98a:	8a4e                	mv	s4,s3
 98c:	0009871b          	sext.w	a4,s3
 990:	6685                	lui	a3,0x1
 992:	00d77363          	bgeu	a4,a3,998 <malloc+0x44>
 996:	6a05                	lui	s4,0x1
 998:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 99c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 9a0:	00000917          	auipc	s2,0x0
 9a4:	71890913          	addi	s2,s2,1816 # 10b8 <freep>
  if(p == (char*)-1)
 9a8:	5afd                	li	s5,-1
 9aa:	a099                	j	9f0 <malloc+0x9c>
 9ac:	f04a                	sd	s2,32(sp)
 9ae:	e852                	sd	s4,16(sp)
 9b0:	e456                	sd	s5,8(sp)
 9b2:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 9b4:	00000717          	auipc	a4,0x0
 9b8:	70470713          	addi	a4,a4,1796 # 10b8 <freep>
 9bc:	00000797          	auipc	a5,0x0
 9c0:	70478793          	addi	a5,a5,1796 # 10c0 <base>
 9c4:	e31c                	sd	a5,0(a4)
 9c6:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 9c8:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 9cc:	bf7d                	j	98a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 9ce:	6398                	ld	a4,0(a5)
 9d0:	e118                	sd	a4,0(a0)
 9d2:	a08d                	j	a34 <malloc+0xe0>
  hp->s.size = nu;
 9d4:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9d8:	0541                	addi	a0,a0,16
 9da:	00000097          	auipc	ra,0x0
 9de:	ef8080e7          	jalr	-264(ra) # 8d2 <free>
  return freep;
 9e2:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9e6:	c13d                	beqz	a0,a4c <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9e8:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9ea:	4798                	lw	a4,8(a5)
 9ec:	02977463          	bgeu	a4,s1,a14 <malloc+0xc0>
    if(p == freep)
 9f0:	00093703          	ld	a4,0(s2)
 9f4:	853e                	mv	a0,a5
 9f6:	fef719e3          	bne	a4,a5,9e8 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9fa:	8552                	mv	a0,s4
 9fc:	00000097          	auipc	ra,0x0
 a00:	b50080e7          	jalr	-1200(ra) # 54c <sbrk>
  if(p == (char*)-1)
 a04:	fd5518e3          	bne	a0,s5,9d4 <malloc+0x80>
        return 0;
 a08:	4501                	li	a0,0
 a0a:	7902                	ld	s2,32(sp)
 a0c:	6a42                	ld	s4,16(sp)
 a0e:	6aa2                	ld	s5,8(sp)
 a10:	6b02                	ld	s6,0(sp)
 a12:	a03d                	j	a40 <malloc+0xec>
 a14:	7902                	ld	s2,32(sp)
 a16:	6a42                	ld	s4,16(sp)
 a18:	6aa2                	ld	s5,8(sp)
 a1a:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 a1c:	fae489e3          	beq	s1,a4,9ce <malloc+0x7a>
        p->s.size -= nunits;
 a20:	4137073b          	subw	a4,a4,s3
 a24:	c798                	sw	a4,8(a5)
        p += p->s.size;
 a26:	02071693          	slli	a3,a4,0x20
 a2a:	01c6d713          	srli	a4,a3,0x1c
 a2e:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a30:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a34:	00000717          	auipc	a4,0x0
 a38:	68a73223          	sd	a0,1668(a4) # 10b8 <freep>
      return (void*)(p + 1);
 a3c:	01078513          	addi	a0,a5,16
  }
}
 a40:	70e2                	ld	ra,56(sp)
 a42:	7442                	ld	s0,48(sp)
 a44:	74a2                	ld	s1,40(sp)
 a46:	69e2                	ld	s3,24(sp)
 a48:	6121                	addi	sp,sp,64
 a4a:	8082                	ret
 a4c:	7902                	ld	s2,32(sp)
 a4e:	6a42                	ld	s4,16(sp)
 a50:	6aa2                	ld	s5,8(sp)
 a52:	6b02                	ld	s6,0(sp)
 a54:	b7f5                	j	a40 <malloc+0xec>
