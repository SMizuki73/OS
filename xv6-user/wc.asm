
xv6-user/_wc:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <wc>:

char buf[512];

void
wc(int fd, char *name)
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
  12:	fc5e                	sd	s7,56(sp)
  14:	f862                	sd	s8,48(sp)
  16:	f466                	sd	s9,40(sp)
  18:	f06a                	sd	s10,32(sp)
  1a:	ec6e                	sd	s11,24(sp)
  1c:	0100                	addi	s0,sp,128
  1e:	f8a43423          	sd	a0,-120(s0)
  22:	f8b43023          	sd	a1,-128(s0)
  int i, n;
  int l, w, c, inword;

  l = w = c = 0;
  inword = 0;
  26:	4901                	li	s2,0
  l = w = c = 0;
  28:	4d01                	li	s10,0
  2a:	4c81                	li	s9,0
  2c:	4c01                	li	s8,0
  while((n = read(fd, buf, sizeof(buf))) > 0){
  2e:	00001d97          	auipc	s11,0x1
  32:	ee2d8d93          	addi	s11,s11,-286 # f10 <buf>
    for(i=0; i<n; i++){
      c++;
      if(buf[i] == '\n')
  36:	4aa9                	li	s5,10
        l++;
      if(strchr(" \r\t\n\v", buf[i]))
  38:	00001a17          	auipc	s4,0x1
  3c:	9b8a0a13          	addi	s4,s4,-1608 # 9f0 <malloc+0x102>
        inword = 0;
  40:	4b81                	li	s7,0
  while((n = read(fd, buf, sizeof(buf))) > 0){
  42:	a805                	j	72 <wc+0x72>
      if(strchr(" \r\t\n\v", buf[i]))
  44:	8552                	mv	a0,s4
  46:	00000097          	auipc	ra,0x0
  4a:	21e080e7          	jalr	542(ra) # 264 <strchr>
  4e:	c919                	beqz	a0,64 <wc+0x64>
        inword = 0;
  50:	895e                	mv	s2,s7
    for(i=0; i<n; i++){
  52:	0485                	addi	s1,s1,1
  54:	01348d63          	beq	s1,s3,6e <wc+0x6e>
      if(buf[i] == '\n')
  58:	0004c583          	lbu	a1,0(s1)
  5c:	ff5594e3          	bne	a1,s5,44 <wc+0x44>
        l++;
  60:	2c05                	addiw	s8,s8,1
  62:	b7cd                	j	44 <wc+0x44>
      else if(!inword){
  64:	fe0917e3          	bnez	s2,52 <wc+0x52>
        w++;
  68:	2c85                	addiw	s9,s9,1
        inword = 1;
  6a:	4905                	li	s2,1
  6c:	b7dd                	j	52 <wc+0x52>
  6e:	01ab0d3b          	addw	s10,s6,s10
  while((n = read(fd, buf, sizeof(buf))) > 0){
  72:	20000613          	li	a2,512
  76:	85ee                	mv	a1,s11
  78:	f8843503          	ld	a0,-120(s0)
  7c:	00000097          	auipc	ra,0x0
  80:	3fe080e7          	jalr	1022(ra) # 47a <read>
  84:	8b2a                	mv	s6,a0
  86:	00a05963          	blez	a0,98 <wc+0x98>
    for(i=0; i<n; i++){
  8a:	00001497          	auipc	s1,0x1
  8e:	e8648493          	addi	s1,s1,-378 # f10 <buf>
  92:	009509b3          	add	s3,a0,s1
  96:	b7c9                	j	58 <wc+0x58>
      }
    }
  }
  if(n < 0){
  98:	02054e63          	bltz	a0,d4 <wc+0xd4>
    printf("wc: read error\n");
    exit(1);
  }
  printf("%d\t%d\t%d\t%s\n", l, w, c, name);
  9c:	f8043703          	ld	a4,-128(s0)
  a0:	86ea                	mv	a3,s10
  a2:	8666                	mv	a2,s9
  a4:	85e2                	mv	a1,s8
  a6:	00001517          	auipc	a0,0x1
  aa:	96a50513          	addi	a0,a0,-1686 # a10 <malloc+0x122>
  ae:	00000097          	auipc	ra,0x0
  b2:	788080e7          	jalr	1928(ra) # 836 <printf>
}
  b6:	70e6                	ld	ra,120(sp)
  b8:	7446                	ld	s0,112(sp)
  ba:	74a6                	ld	s1,104(sp)
  bc:	7906                	ld	s2,96(sp)
  be:	69e6                	ld	s3,88(sp)
  c0:	6a46                	ld	s4,80(sp)
  c2:	6aa6                	ld	s5,72(sp)
  c4:	6b06                	ld	s6,64(sp)
  c6:	7be2                	ld	s7,56(sp)
  c8:	7c42                	ld	s8,48(sp)
  ca:	7ca2                	ld	s9,40(sp)
  cc:	7d02                	ld	s10,32(sp)
  ce:	6de2                	ld	s11,24(sp)
  d0:	6109                	addi	sp,sp,128
  d2:	8082                	ret
    printf("wc: read error\n");
  d4:	00001517          	auipc	a0,0x1
  d8:	92c50513          	addi	a0,a0,-1748 # a00 <malloc+0x112>
  dc:	00000097          	auipc	ra,0x0
  e0:	75a080e7          	jalr	1882(ra) # 836 <printf>
    exit(1);
  e4:	4505                	li	a0,1
  e6:	00000097          	auipc	ra,0x0
  ea:	376080e7          	jalr	886(ra) # 45c <exit>

00000000000000ee <main>:

int
main(int argc, char *argv[])
{
  ee:	7179                	addi	sp,sp,-48
  f0:	f406                	sd	ra,40(sp)
  f2:	f022                	sd	s0,32(sp)
  f4:	1800                	addi	s0,sp,48
  int fd, i;

  if(argc <= 1){
  f6:	4785                	li	a5,1
  f8:	06a7d563          	bge	a5,a0,162 <main+0x74>
  fc:	ec26                	sd	s1,24(sp)
  fe:	e84a                	sd	s2,16(sp)
 100:	e44e                	sd	s3,8(sp)
 102:	89aa                	mv	s3,a0
 104:	84ae                	mv	s1,a1
    wc(0, "");
    exit(0);
  }

  printf("LINE\tWORD\tBYTE\tFILE\n");
 106:	00001517          	auipc	a0,0x1
 10a:	91a50513          	addi	a0,a0,-1766 # a20 <malloc+0x132>
 10e:	00000097          	auipc	ra,0x0
 112:	728080e7          	jalr	1832(ra) # 836 <printf>
  for(i = 1; i < argc; i++){
 116:	00848913          	addi	s2,s1,8
 11a:	39f9                	addiw	s3,s3,-2
 11c:	02099793          	slli	a5,s3,0x20
 120:	01d7d993          	srli	s3,a5,0x1d
 124:	04c1                	addi	s1,s1,16
 126:	99a6                	add	s3,s3,s1
    if((fd = open(argv[i], 0)) < 0){
 128:	4581                	li	a1,0
 12a:	00093503          	ld	a0,0(s2)
 12e:	00000097          	auipc	ra,0x0
 132:	37e080e7          	jalr	894(ra) # 4ac <open>
 136:	84aa                	mv	s1,a0
 138:	04054663          	bltz	a0,184 <main+0x96>
      printf("wc: cannot open %s\n", argv[i]);
      exit(1);
    }
    wc(fd, argv[i]);
 13c:	00093583          	ld	a1,0(s2)
 140:	00000097          	auipc	ra,0x0
 144:	ec0080e7          	jalr	-320(ra) # 0 <wc>
    close(fd);
 148:	8526                	mv	a0,s1
 14a:	00000097          	auipc	ra,0x0
 14e:	344080e7          	jalr	836(ra) # 48e <close>
  for(i = 1; i < argc; i++){
 152:	0921                	addi	s2,s2,8
 154:	fd391ae3          	bne	s2,s3,128 <main+0x3a>
  }
  exit(0);
 158:	4501                	li	a0,0
 15a:	00000097          	auipc	ra,0x0
 15e:	302080e7          	jalr	770(ra) # 45c <exit>
 162:	ec26                	sd	s1,24(sp)
 164:	e84a                	sd	s2,16(sp)
 166:	e44e                	sd	s3,8(sp)
    wc(0, "");
 168:	00001597          	auipc	a1,0x1
 16c:	89058593          	addi	a1,a1,-1904 # 9f8 <malloc+0x10a>
 170:	4501                	li	a0,0
 172:	00000097          	auipc	ra,0x0
 176:	e8e080e7          	jalr	-370(ra) # 0 <wc>
    exit(0);
 17a:	4501                	li	a0,0
 17c:	00000097          	auipc	ra,0x0
 180:	2e0080e7          	jalr	736(ra) # 45c <exit>
      printf("wc: cannot open %s\n", argv[i]);
 184:	00093583          	ld	a1,0(s2)
 188:	00001517          	auipc	a0,0x1
 18c:	8b050513          	addi	a0,a0,-1872 # a38 <malloc+0x14a>
 190:	00000097          	auipc	ra,0x0
 194:	6a6080e7          	jalr	1702(ra) # 836 <printf>
      exit(1);
 198:	4505                	li	a0,1
 19a:	00000097          	auipc	ra,0x0
 19e:	2c2080e7          	jalr	706(ra) # 45c <exit>

00000000000001a2 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1a2:	1141                	addi	sp,sp,-16
 1a4:	e422                	sd	s0,8(sp)
 1a6:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1a8:	87aa                	mv	a5,a0
 1aa:	0585                	addi	a1,a1,1
 1ac:	0785                	addi	a5,a5,1
 1ae:	fff5c703          	lbu	a4,-1(a1)
 1b2:	fee78fa3          	sb	a4,-1(a5)
 1b6:	fb75                	bnez	a4,1aa <strcpy+0x8>
    ;
  return os;
}
 1b8:	6422                	ld	s0,8(sp)
 1ba:	0141                	addi	sp,sp,16
 1bc:	8082                	ret

00000000000001be <strcat>:

char*
strcat(char *s, const char *t)
{
 1be:	1141                	addi	sp,sp,-16
 1c0:	e422                	sd	s0,8(sp)
 1c2:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1c4:	00054783          	lbu	a5,0(a0)
 1c8:	c385                	beqz	a5,1e8 <strcat+0x2a>
 1ca:	87aa                	mv	a5,a0
    s++;
 1cc:	0785                	addi	a5,a5,1
  while(*s)
 1ce:	0007c703          	lbu	a4,0(a5)
 1d2:	ff6d                	bnez	a4,1cc <strcat+0xe>
  while((*s++ = *t++))
 1d4:	0585                	addi	a1,a1,1
 1d6:	0785                	addi	a5,a5,1
 1d8:	fff5c703          	lbu	a4,-1(a1)
 1dc:	fee78fa3          	sb	a4,-1(a5)
 1e0:	fb75                	bnez	a4,1d4 <strcat+0x16>
    ;
  return os;
}
 1e2:	6422                	ld	s0,8(sp)
 1e4:	0141                	addi	sp,sp,16
 1e6:	8082                	ret
  while(*s)
 1e8:	87aa                	mv	a5,a0
 1ea:	b7ed                	j	1d4 <strcat+0x16>

00000000000001ec <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1ec:	1141                	addi	sp,sp,-16
 1ee:	e422                	sd	s0,8(sp)
 1f0:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1f2:	00054783          	lbu	a5,0(a0)
 1f6:	cb91                	beqz	a5,20a <strcmp+0x1e>
 1f8:	0005c703          	lbu	a4,0(a1)
 1fc:	00f71763          	bne	a4,a5,20a <strcmp+0x1e>
    p++, q++;
 200:	0505                	addi	a0,a0,1
 202:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 204:	00054783          	lbu	a5,0(a0)
 208:	fbe5                	bnez	a5,1f8 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 20a:	0005c503          	lbu	a0,0(a1)
}
 20e:	40a7853b          	subw	a0,a5,a0
 212:	6422                	ld	s0,8(sp)
 214:	0141                	addi	sp,sp,16
 216:	8082                	ret

0000000000000218 <strlen>:

uint
strlen(const char *s)
{
 218:	1141                	addi	sp,sp,-16
 21a:	e422                	sd	s0,8(sp)
 21c:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 21e:	00054783          	lbu	a5,0(a0)
 222:	cf91                	beqz	a5,23e <strlen+0x26>
 224:	0505                	addi	a0,a0,1
 226:	87aa                	mv	a5,a0
 228:	86be                	mv	a3,a5
 22a:	0785                	addi	a5,a5,1
 22c:	fff7c703          	lbu	a4,-1(a5)
 230:	ff65                	bnez	a4,228 <strlen+0x10>
 232:	40a6853b          	subw	a0,a3,a0
 236:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 238:	6422                	ld	s0,8(sp)
 23a:	0141                	addi	sp,sp,16
 23c:	8082                	ret
  for(n = 0; s[n]; n++)
 23e:	4501                	li	a0,0
 240:	bfe5                	j	238 <strlen+0x20>

0000000000000242 <memset>:

void*
memset(void *dst, int c, uint n)
{
 242:	1141                	addi	sp,sp,-16
 244:	e422                	sd	s0,8(sp)
 246:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 248:	ca19                	beqz	a2,25e <memset+0x1c>
 24a:	87aa                	mv	a5,a0
 24c:	1602                	slli	a2,a2,0x20
 24e:	9201                	srli	a2,a2,0x20
 250:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 254:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 258:	0785                	addi	a5,a5,1
 25a:	fee79de3          	bne	a5,a4,254 <memset+0x12>
  }
  return dst;
}
 25e:	6422                	ld	s0,8(sp)
 260:	0141                	addi	sp,sp,16
 262:	8082                	ret

0000000000000264 <strchr>:

char*
strchr(const char *s, char c)
{
 264:	1141                	addi	sp,sp,-16
 266:	e422                	sd	s0,8(sp)
 268:	0800                	addi	s0,sp,16
  for(; *s; s++)
 26a:	00054783          	lbu	a5,0(a0)
 26e:	cb99                	beqz	a5,284 <strchr+0x20>
    if(*s == c)
 270:	00f58763          	beq	a1,a5,27e <strchr+0x1a>
  for(; *s; s++)
 274:	0505                	addi	a0,a0,1
 276:	00054783          	lbu	a5,0(a0)
 27a:	fbfd                	bnez	a5,270 <strchr+0xc>
      return (char*)s;
  return 0;
 27c:	4501                	li	a0,0
}
 27e:	6422                	ld	s0,8(sp)
 280:	0141                	addi	sp,sp,16
 282:	8082                	ret
  return 0;
 284:	4501                	li	a0,0
 286:	bfe5                	j	27e <strchr+0x1a>

0000000000000288 <gets>:

char*
gets(char *buf, int max)
{
 288:	711d                	addi	sp,sp,-96
 28a:	ec86                	sd	ra,88(sp)
 28c:	e8a2                	sd	s0,80(sp)
 28e:	e4a6                	sd	s1,72(sp)
 290:	e0ca                	sd	s2,64(sp)
 292:	fc4e                	sd	s3,56(sp)
 294:	f852                	sd	s4,48(sp)
 296:	f456                	sd	s5,40(sp)
 298:	f05a                	sd	s6,32(sp)
 29a:	ec5e                	sd	s7,24(sp)
 29c:	e862                	sd	s8,16(sp)
 29e:	1080                	addi	s0,sp,96
 2a0:	8baa                	mv	s7,a0
 2a2:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2a4:	892a                	mv	s2,a0
 2a6:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2a8:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2ac:	4b29                	li	s6,10
 2ae:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2b0:	89a6                	mv	s3,s1
 2b2:	2485                	addiw	s1,s1,1
 2b4:	0344d763          	bge	s1,s4,2e2 <gets+0x5a>
    cc = read(0, &c, 1);
 2b8:	4605                	li	a2,1
 2ba:	85d6                	mv	a1,s5
 2bc:	4501                	li	a0,0
 2be:	00000097          	auipc	ra,0x0
 2c2:	1bc080e7          	jalr	444(ra) # 47a <read>
    if(cc < 1)
 2c6:	00a05e63          	blez	a0,2e2 <gets+0x5a>
    buf[i++] = c;
 2ca:	faf44783          	lbu	a5,-81(s0)
 2ce:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2d2:	01678763          	beq	a5,s6,2e0 <gets+0x58>
 2d6:	0905                	addi	s2,s2,1
 2d8:	fd879ce3          	bne	a5,s8,2b0 <gets+0x28>
    buf[i++] = c;
 2dc:	89a6                	mv	s3,s1
 2de:	a011                	j	2e2 <gets+0x5a>
 2e0:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2e2:	99de                	add	s3,s3,s7
 2e4:	00098023          	sb	zero,0(s3)
  return buf;
}
 2e8:	855e                	mv	a0,s7
 2ea:	60e6                	ld	ra,88(sp)
 2ec:	6446                	ld	s0,80(sp)
 2ee:	64a6                	ld	s1,72(sp)
 2f0:	6906                	ld	s2,64(sp)
 2f2:	79e2                	ld	s3,56(sp)
 2f4:	7a42                	ld	s4,48(sp)
 2f6:	7aa2                	ld	s5,40(sp)
 2f8:	7b02                	ld	s6,32(sp)
 2fa:	6be2                	ld	s7,24(sp)
 2fc:	6c42                	ld	s8,16(sp)
 2fe:	6125                	addi	sp,sp,96
 300:	8082                	ret

0000000000000302 <stat>:

int
stat(const char *n, struct stat *st)
{
 302:	1101                	addi	sp,sp,-32
 304:	ec06                	sd	ra,24(sp)
 306:	e822                	sd	s0,16(sp)
 308:	e04a                	sd	s2,0(sp)
 30a:	1000                	addi	s0,sp,32
 30c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 30e:	4581                	li	a1,0
 310:	00000097          	auipc	ra,0x0
 314:	19c080e7          	jalr	412(ra) # 4ac <open>
  if(fd < 0)
 318:	02054663          	bltz	a0,344 <stat+0x42>
 31c:	e426                	sd	s1,8(sp)
 31e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 320:	85ca                	mv	a1,s2
 322:	00000097          	auipc	ra,0x0
 326:	194080e7          	jalr	404(ra) # 4b6 <fstat>
 32a:	892a                	mv	s2,a0
  close(fd);
 32c:	8526                	mv	a0,s1
 32e:	00000097          	auipc	ra,0x0
 332:	160080e7          	jalr	352(ra) # 48e <close>
  return r;
 336:	64a2                	ld	s1,8(sp)
}
 338:	854a                	mv	a0,s2
 33a:	60e2                	ld	ra,24(sp)
 33c:	6442                	ld	s0,16(sp)
 33e:	6902                	ld	s2,0(sp)
 340:	6105                	addi	sp,sp,32
 342:	8082                	ret
    return -1;
 344:	597d                	li	s2,-1
 346:	bfcd                	j	338 <stat+0x36>

0000000000000348 <atoi>:

int
atoi(const char *s)
{
 348:	1141                	addi	sp,sp,-16
 34a:	e422                	sd	s0,8(sp)
 34c:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 34e:	00054703          	lbu	a4,0(a0)
 352:	02d00793          	li	a5,45
  int neg = 1;
 356:	4585                	li	a1,1
  if (*s == '-') {
 358:	04f70363          	beq	a4,a5,39e <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 35c:	00054703          	lbu	a4,0(a0)
 360:	fd07079b          	addiw	a5,a4,-48
 364:	0ff7f793          	zext.b	a5,a5
 368:	46a5                	li	a3,9
 36a:	02f6ed63          	bltu	a3,a5,3a4 <atoi+0x5c>
  n = 0;
 36e:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 370:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 372:	0505                	addi	a0,a0,1
 374:	0026979b          	slliw	a5,a3,0x2
 378:	9fb5                	addw	a5,a5,a3
 37a:	0017979b          	slliw	a5,a5,0x1
 37e:	9fb9                	addw	a5,a5,a4
 380:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 384:	00054703          	lbu	a4,0(a0)
 388:	fd07079b          	addiw	a5,a4,-48
 38c:	0ff7f793          	zext.b	a5,a5
 390:	fef671e3          	bgeu	a2,a5,372 <atoi+0x2a>
  return n * neg;
}
 394:	02d5853b          	mulw	a0,a1,a3
 398:	6422                	ld	s0,8(sp)
 39a:	0141                	addi	sp,sp,16
 39c:	8082                	ret
    s++;
 39e:	0505                	addi	a0,a0,1
    neg = -1;
 3a0:	55fd                	li	a1,-1
 3a2:	bf6d                	j	35c <atoi+0x14>
  n = 0;
 3a4:	4681                	li	a3,0
 3a6:	b7fd                	j	394 <atoi+0x4c>

00000000000003a8 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3a8:	1141                	addi	sp,sp,-16
 3aa:	e422                	sd	s0,8(sp)
 3ac:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3ae:	02b57463          	bgeu	a0,a1,3d6 <memmove+0x2e>
    while(n-- > 0)
 3b2:	00c05f63          	blez	a2,3d0 <memmove+0x28>
 3b6:	1602                	slli	a2,a2,0x20
 3b8:	9201                	srli	a2,a2,0x20
 3ba:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3be:	872a                	mv	a4,a0
      *dst++ = *src++;
 3c0:	0585                	addi	a1,a1,1
 3c2:	0705                	addi	a4,a4,1
 3c4:	fff5c683          	lbu	a3,-1(a1)
 3c8:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3cc:	fef71ae3          	bne	a4,a5,3c0 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3d0:	6422                	ld	s0,8(sp)
 3d2:	0141                	addi	sp,sp,16
 3d4:	8082                	ret
    dst += n;
 3d6:	00c50733          	add	a4,a0,a2
    src += n;
 3da:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3dc:	fec05ae3          	blez	a2,3d0 <memmove+0x28>
 3e0:	fff6079b          	addiw	a5,a2,-1
 3e4:	1782                	slli	a5,a5,0x20
 3e6:	9381                	srli	a5,a5,0x20
 3e8:	fff7c793          	not	a5,a5
 3ec:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3ee:	15fd                	addi	a1,a1,-1
 3f0:	177d                	addi	a4,a4,-1
 3f2:	0005c683          	lbu	a3,0(a1)
 3f6:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 3fa:	fee79ae3          	bne	a5,a4,3ee <memmove+0x46>
 3fe:	bfc9                	j	3d0 <memmove+0x28>

0000000000000400 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 400:	1141                	addi	sp,sp,-16
 402:	e422                	sd	s0,8(sp)
 404:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 406:	ca05                	beqz	a2,436 <memcmp+0x36>
 408:	fff6069b          	addiw	a3,a2,-1
 40c:	1682                	slli	a3,a3,0x20
 40e:	9281                	srli	a3,a3,0x20
 410:	0685                	addi	a3,a3,1
 412:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 414:	00054783          	lbu	a5,0(a0)
 418:	0005c703          	lbu	a4,0(a1)
 41c:	00e79863          	bne	a5,a4,42c <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 420:	0505                	addi	a0,a0,1
    p2++;
 422:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 424:	fed518e3          	bne	a0,a3,414 <memcmp+0x14>
  }
  return 0;
 428:	4501                	li	a0,0
 42a:	a019                	j	430 <memcmp+0x30>
      return *p1 - *p2;
 42c:	40e7853b          	subw	a0,a5,a4
}
 430:	6422                	ld	s0,8(sp)
 432:	0141                	addi	sp,sp,16
 434:	8082                	ret
  return 0;
 436:	4501                	li	a0,0
 438:	bfe5                	j	430 <memcmp+0x30>

000000000000043a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 43a:	1141                	addi	sp,sp,-16
 43c:	e406                	sd	ra,8(sp)
 43e:	e022                	sd	s0,0(sp)
 440:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 442:	00000097          	auipc	ra,0x0
 446:	f66080e7          	jalr	-154(ra) # 3a8 <memmove>
}
 44a:	60a2                	ld	ra,8(sp)
 44c:	6402                	ld	s0,0(sp)
 44e:	0141                	addi	sp,sp,16
 450:	8082                	ret

0000000000000452 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 452:	1f500893          	li	a7,501
 ecall
 456:	00000073          	ecall
 ret
 45a:	8082                	ret

000000000000045c <exit>:
.global exit
exit:
 li a7, SYS_exit
 45c:	05d00893          	li	a7,93
 ecall
 460:	00000073          	ecall
 ret
 464:	8082                	ret

0000000000000466 <wait>:
.global wait
wait:
 li a7, SYS_wait
 466:	1f600893          	li	a7,502
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 470:	03b00893          	li	a7,59
 ecall
 474:	00000073          	ecall
 ret
 478:	8082                	ret

000000000000047a <read>:
.global read
read:
 li a7, SYS_read
 47a:	03f00893          	li	a7,63
 ecall
 47e:	00000073          	ecall
 ret
 482:	8082                	ret

0000000000000484 <write>:
.global write
write:
 li a7, SYS_write
 484:	04000893          	li	a7,64
 ecall
 488:	00000073          	ecall
 ret
 48c:	8082                	ret

000000000000048e <close>:
.global close
close:
 li a7, SYS_close
 48e:	03900893          	li	a7,57
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <kill>:
.global kill
kill:
 li a7, SYS_kill
 498:	1f700893          	li	a7,503
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4a2:	0dd00893          	li	a7,221
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <open>:
.global open
open:
 li a7, SYS_open
 4ac:	1fb00893          	li	a7,507
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4b6:	05000893          	li	a7,80
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4c0:	1fc00893          	li	a7,508
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4ca:	03100893          	li	a7,49
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4d4:	48dd                	li	a7,23
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4dc:	0ac00893          	li	a7,172
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4e6:	1f800893          	li	a7,504
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4f0:	1f900893          	li	a7,505
 ecall
 4f4:	00000073          	ecall
 ret
 4f8:	8082                	ret

00000000000004fa <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4fa:	1fa00893          	li	a7,506
 ecall
 4fe:	00000073          	ecall
 ret
 502:	8082                	ret

0000000000000504 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 504:	20000893          	li	a7,512
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <dev>:
.global dev
dev:
 li a7, SYS_dev
 50e:	20100893          	li	a7,513
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 518:	20200893          	li	a7,514
 ecall
 51c:	00000073          	ecall
 ret
 520:	8082                	ret

0000000000000522 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 522:	48c5                	li	a7,17
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <remove>:
.global remove
remove:
 li a7, SYS_remove
 52a:	1fd00893          	li	a7,509
 ecall
 52e:	00000073          	ecall
 ret
 532:	8082                	ret

0000000000000534 <trace>:
.global trace
trace:
 li a7, SYS_trace
 534:	1fe00893          	li	a7,510
 ecall
 538:	00000073          	ecall
 ret
 53c:	8082                	ret

000000000000053e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 53e:	1ff00893          	li	a7,511
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <rename>:
.global rename
rename:
 li a7, SYS_rename
 548:	20300893          	li	a7,515
 ecall
 54c:	00000073          	ecall
 ret
 550:	8082                	ret

0000000000000552 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 552:	0d200893          	li	a7,210
 ecall
 556:	00000073          	ecall
 ret
 55a:	8082                	ret

000000000000055c <times>:
.global times
times:
 li a7, SYS_times
 55c:	09900893          	li	a7,153
 ecall
 560:	00000073          	ecall
 ret
 564:	8082                	ret

0000000000000566 <uname>:
.global uname
uname:
 li a7, SYS_uname
 566:	0a000893          	li	a7,160
 ecall
 56a:	00000073          	ecall
 ret
 56e:	8082                	ret

0000000000000570 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 570:	1101                	addi	sp,sp,-32
 572:	ec06                	sd	ra,24(sp)
 574:	e822                	sd	s0,16(sp)
 576:	1000                	addi	s0,sp,32
 578:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 57c:	4605                	li	a2,1
 57e:	fef40593          	addi	a1,s0,-17
 582:	00000097          	auipc	ra,0x0
 586:	f02080e7          	jalr	-254(ra) # 484 <write>
}
 58a:	60e2                	ld	ra,24(sp)
 58c:	6442                	ld	s0,16(sp)
 58e:	6105                	addi	sp,sp,32
 590:	8082                	ret

0000000000000592 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 592:	7139                	addi	sp,sp,-64
 594:	fc06                	sd	ra,56(sp)
 596:	f822                	sd	s0,48(sp)
 598:	f426                	sd	s1,40(sp)
 59a:	ec4e                	sd	s3,24(sp)
 59c:	0080                	addi	s0,sp,64
 59e:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5a0:	c299                	beqz	a3,5a6 <printint+0x14>
 5a2:	0805c963          	bltz	a1,634 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5a6:	2581                	sext.w	a1,a1
  neg = 0;
 5a8:	4881                	li	a7,0
  }

  i = 0;
 5aa:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5ae:	86ce                	mv	a3,s3
  i = 0;
 5b0:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5b2:	2601                	sext.w	a2,a2
 5b4:	00000517          	auipc	a0,0x0
 5b8:	4fc50513          	addi	a0,a0,1276 # ab0 <digits>
 5bc:	883a                	mv	a6,a4
 5be:	2705                	addiw	a4,a4,1
 5c0:	02c5f7bb          	remuw	a5,a1,a2
 5c4:	1782                	slli	a5,a5,0x20
 5c6:	9381                	srli	a5,a5,0x20
 5c8:	97aa                	add	a5,a5,a0
 5ca:	0007c783          	lbu	a5,0(a5)
 5ce:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5d2:	0005879b          	sext.w	a5,a1
 5d6:	02c5d5bb          	divuw	a1,a1,a2
 5da:	0685                	addi	a3,a3,1
 5dc:	fec7f0e3          	bgeu	a5,a2,5bc <printint+0x2a>
  if(neg)
 5e0:	00088c63          	beqz	a7,5f8 <printint+0x66>
    buf[i++] = '-';
 5e4:	fd070793          	addi	a5,a4,-48
 5e8:	00878733          	add	a4,a5,s0
 5ec:	02d00793          	li	a5,45
 5f0:	fef70823          	sb	a5,-16(a4)
 5f4:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5f8:	02e05863          	blez	a4,628 <printint+0x96>
 5fc:	f04a                	sd	s2,32(sp)
 5fe:	fc040913          	addi	s2,s0,-64
 602:	993a                	add	s2,s2,a4
 604:	19fd                	addi	s3,s3,-1
 606:	99ba                	add	s3,s3,a4
 608:	377d                	addiw	a4,a4,-1
 60a:	1702                	slli	a4,a4,0x20
 60c:	9301                	srli	a4,a4,0x20
 60e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 612:	fff94583          	lbu	a1,-1(s2)
 616:	8526                	mv	a0,s1
 618:	00000097          	auipc	ra,0x0
 61c:	f58080e7          	jalr	-168(ra) # 570 <putc>
  while(--i >= 0)
 620:	197d                	addi	s2,s2,-1
 622:	ff3918e3          	bne	s2,s3,612 <printint+0x80>
 626:	7902                	ld	s2,32(sp)
}
 628:	70e2                	ld	ra,56(sp)
 62a:	7442                	ld	s0,48(sp)
 62c:	74a2                	ld	s1,40(sp)
 62e:	69e2                	ld	s3,24(sp)
 630:	6121                	addi	sp,sp,64
 632:	8082                	ret
    x = -xx;
 634:	40b005bb          	negw	a1,a1
    neg = 1;
 638:	4885                	li	a7,1
    x = -xx;
 63a:	bf85                	j	5aa <printint+0x18>

000000000000063c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 63c:	715d                	addi	sp,sp,-80
 63e:	e486                	sd	ra,72(sp)
 640:	e0a2                	sd	s0,64(sp)
 642:	f84a                	sd	s2,48(sp)
 644:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 646:	0005c903          	lbu	s2,0(a1)
 64a:	1a090a63          	beqz	s2,7fe <vprintf+0x1c2>
 64e:	fc26                	sd	s1,56(sp)
 650:	f44e                	sd	s3,40(sp)
 652:	f052                	sd	s4,32(sp)
 654:	ec56                	sd	s5,24(sp)
 656:	e85a                	sd	s6,16(sp)
 658:	e45e                	sd	s7,8(sp)
 65a:	8aaa                	mv	s5,a0
 65c:	8bb2                	mv	s7,a2
 65e:	00158493          	addi	s1,a1,1
  state = 0;
 662:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 664:	02500a13          	li	s4,37
 668:	4b55                	li	s6,21
 66a:	a839                	j	688 <vprintf+0x4c>
        putc(fd, c);
 66c:	85ca                	mv	a1,s2
 66e:	8556                	mv	a0,s5
 670:	00000097          	auipc	ra,0x0
 674:	f00080e7          	jalr	-256(ra) # 570 <putc>
 678:	a019                	j	67e <vprintf+0x42>
    } else if(state == '%'){
 67a:	01498d63          	beq	s3,s4,694 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 67e:	0485                	addi	s1,s1,1
 680:	fff4c903          	lbu	s2,-1(s1)
 684:	16090763          	beqz	s2,7f2 <vprintf+0x1b6>
    if(state == 0){
 688:	fe0999e3          	bnez	s3,67a <vprintf+0x3e>
      if(c == '%'){
 68c:	ff4910e3          	bne	s2,s4,66c <vprintf+0x30>
        state = '%';
 690:	89d2                	mv	s3,s4
 692:	b7f5                	j	67e <vprintf+0x42>
      if(c == 'd'){
 694:	13490463          	beq	s2,s4,7bc <vprintf+0x180>
 698:	f9d9079b          	addiw	a5,s2,-99
 69c:	0ff7f793          	zext.b	a5,a5
 6a0:	12fb6763          	bltu	s6,a5,7ce <vprintf+0x192>
 6a4:	f9d9079b          	addiw	a5,s2,-99
 6a8:	0ff7f713          	zext.b	a4,a5
 6ac:	12eb6163          	bltu	s6,a4,7ce <vprintf+0x192>
 6b0:	00271793          	slli	a5,a4,0x2
 6b4:	00000717          	auipc	a4,0x0
 6b8:	3a470713          	addi	a4,a4,932 # a58 <malloc+0x16a>
 6bc:	97ba                	add	a5,a5,a4
 6be:	439c                	lw	a5,0(a5)
 6c0:	97ba                	add	a5,a5,a4
 6c2:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6c4:	008b8913          	addi	s2,s7,8
 6c8:	4685                	li	a3,1
 6ca:	4629                	li	a2,10
 6cc:	000ba583          	lw	a1,0(s7)
 6d0:	8556                	mv	a0,s5
 6d2:	00000097          	auipc	ra,0x0
 6d6:	ec0080e7          	jalr	-320(ra) # 592 <printint>
 6da:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6dc:	4981                	li	s3,0
 6de:	b745                	j	67e <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6e0:	008b8913          	addi	s2,s7,8
 6e4:	4681                	li	a3,0
 6e6:	4629                	li	a2,10
 6e8:	000ba583          	lw	a1,0(s7)
 6ec:	8556                	mv	a0,s5
 6ee:	00000097          	auipc	ra,0x0
 6f2:	ea4080e7          	jalr	-348(ra) # 592 <printint>
 6f6:	8bca                	mv	s7,s2
      state = 0;
 6f8:	4981                	li	s3,0
 6fa:	b751                	j	67e <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6fc:	008b8913          	addi	s2,s7,8
 700:	4681                	li	a3,0
 702:	4641                	li	a2,16
 704:	000ba583          	lw	a1,0(s7)
 708:	8556                	mv	a0,s5
 70a:	00000097          	auipc	ra,0x0
 70e:	e88080e7          	jalr	-376(ra) # 592 <printint>
 712:	8bca                	mv	s7,s2
      state = 0;
 714:	4981                	li	s3,0
 716:	b7a5                	j	67e <vprintf+0x42>
 718:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 71a:	008b8c13          	addi	s8,s7,8
 71e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 722:	03000593          	li	a1,48
 726:	8556                	mv	a0,s5
 728:	00000097          	auipc	ra,0x0
 72c:	e48080e7          	jalr	-440(ra) # 570 <putc>
  putc(fd, 'x');
 730:	07800593          	li	a1,120
 734:	8556                	mv	a0,s5
 736:	00000097          	auipc	ra,0x0
 73a:	e3a080e7          	jalr	-454(ra) # 570 <putc>
 73e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 740:	00000b97          	auipc	s7,0x0
 744:	370b8b93          	addi	s7,s7,880 # ab0 <digits>
 748:	03c9d793          	srli	a5,s3,0x3c
 74c:	97de                	add	a5,a5,s7
 74e:	0007c583          	lbu	a1,0(a5)
 752:	8556                	mv	a0,s5
 754:	00000097          	auipc	ra,0x0
 758:	e1c080e7          	jalr	-484(ra) # 570 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 75c:	0992                	slli	s3,s3,0x4
 75e:	397d                	addiw	s2,s2,-1
 760:	fe0914e3          	bnez	s2,748 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 764:	8be2                	mv	s7,s8
      state = 0;
 766:	4981                	li	s3,0
 768:	6c02                	ld	s8,0(sp)
 76a:	bf11                	j	67e <vprintf+0x42>
        s = va_arg(ap, char*);
 76c:	008b8993          	addi	s3,s7,8
 770:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 774:	02090163          	beqz	s2,796 <vprintf+0x15a>
        while(*s != 0){
 778:	00094583          	lbu	a1,0(s2)
 77c:	c9a5                	beqz	a1,7ec <vprintf+0x1b0>
          putc(fd, *s);
 77e:	8556                	mv	a0,s5
 780:	00000097          	auipc	ra,0x0
 784:	df0080e7          	jalr	-528(ra) # 570 <putc>
          s++;
 788:	0905                	addi	s2,s2,1
        while(*s != 0){
 78a:	00094583          	lbu	a1,0(s2)
 78e:	f9e5                	bnez	a1,77e <vprintf+0x142>
        s = va_arg(ap, char*);
 790:	8bce                	mv	s7,s3
      state = 0;
 792:	4981                	li	s3,0
 794:	b5ed                	j	67e <vprintf+0x42>
          s = "(null)";
 796:	00000917          	auipc	s2,0x0
 79a:	2ba90913          	addi	s2,s2,698 # a50 <malloc+0x162>
        while(*s != 0){
 79e:	02800593          	li	a1,40
 7a2:	bff1                	j	77e <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7a4:	008b8913          	addi	s2,s7,8
 7a8:	000bc583          	lbu	a1,0(s7)
 7ac:	8556                	mv	a0,s5
 7ae:	00000097          	auipc	ra,0x0
 7b2:	dc2080e7          	jalr	-574(ra) # 570 <putc>
 7b6:	8bca                	mv	s7,s2
      state = 0;
 7b8:	4981                	li	s3,0
 7ba:	b5d1                	j	67e <vprintf+0x42>
        putc(fd, c);
 7bc:	02500593          	li	a1,37
 7c0:	8556                	mv	a0,s5
 7c2:	00000097          	auipc	ra,0x0
 7c6:	dae080e7          	jalr	-594(ra) # 570 <putc>
      state = 0;
 7ca:	4981                	li	s3,0
 7cc:	bd4d                	j	67e <vprintf+0x42>
        putc(fd, '%');
 7ce:	02500593          	li	a1,37
 7d2:	8556                	mv	a0,s5
 7d4:	00000097          	auipc	ra,0x0
 7d8:	d9c080e7          	jalr	-612(ra) # 570 <putc>
        putc(fd, c);
 7dc:	85ca                	mv	a1,s2
 7de:	8556                	mv	a0,s5
 7e0:	00000097          	auipc	ra,0x0
 7e4:	d90080e7          	jalr	-624(ra) # 570 <putc>
      state = 0;
 7e8:	4981                	li	s3,0
 7ea:	bd51                	j	67e <vprintf+0x42>
        s = va_arg(ap, char*);
 7ec:	8bce                	mv	s7,s3
      state = 0;
 7ee:	4981                	li	s3,0
 7f0:	b579                	j	67e <vprintf+0x42>
 7f2:	74e2                	ld	s1,56(sp)
 7f4:	79a2                	ld	s3,40(sp)
 7f6:	7a02                	ld	s4,32(sp)
 7f8:	6ae2                	ld	s5,24(sp)
 7fa:	6b42                	ld	s6,16(sp)
 7fc:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7fe:	60a6                	ld	ra,72(sp)
 800:	6406                	ld	s0,64(sp)
 802:	7942                	ld	s2,48(sp)
 804:	6161                	addi	sp,sp,80
 806:	8082                	ret

0000000000000808 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 808:	715d                	addi	sp,sp,-80
 80a:	ec06                	sd	ra,24(sp)
 80c:	e822                	sd	s0,16(sp)
 80e:	1000                	addi	s0,sp,32
 810:	e010                	sd	a2,0(s0)
 812:	e414                	sd	a3,8(s0)
 814:	e818                	sd	a4,16(s0)
 816:	ec1c                	sd	a5,24(s0)
 818:	03043023          	sd	a6,32(s0)
 81c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 820:	8622                	mv	a2,s0
 822:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 826:	00000097          	auipc	ra,0x0
 82a:	e16080e7          	jalr	-490(ra) # 63c <vprintf>
}
 82e:	60e2                	ld	ra,24(sp)
 830:	6442                	ld	s0,16(sp)
 832:	6161                	addi	sp,sp,80
 834:	8082                	ret

0000000000000836 <printf>:

void
printf(const char *fmt, ...)
{
 836:	711d                	addi	sp,sp,-96
 838:	ec06                	sd	ra,24(sp)
 83a:	e822                	sd	s0,16(sp)
 83c:	1000                	addi	s0,sp,32
 83e:	e40c                	sd	a1,8(s0)
 840:	e810                	sd	a2,16(s0)
 842:	ec14                	sd	a3,24(s0)
 844:	f018                	sd	a4,32(s0)
 846:	f41c                	sd	a5,40(s0)
 848:	03043823          	sd	a6,48(s0)
 84c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 850:	00840613          	addi	a2,s0,8
 854:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 858:	85aa                	mv	a1,a0
 85a:	4505                	li	a0,1
 85c:	00000097          	auipc	ra,0x0
 860:	de0080e7          	jalr	-544(ra) # 63c <vprintf>
}
 864:	60e2                	ld	ra,24(sp)
 866:	6442                	ld	s0,16(sp)
 868:	6125                	addi	sp,sp,96
 86a:	8082                	ret

000000000000086c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 86c:	1141                	addi	sp,sp,-16
 86e:	e422                	sd	s0,8(sp)
 870:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 872:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 876:	00001797          	auipc	a5,0x1
 87a:	89a7b783          	ld	a5,-1894(a5) # 1110 <freep>
 87e:	a02d                	j	8a8 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 880:	4618                	lw	a4,8(a2)
 882:	9f2d                	addw	a4,a4,a1
 884:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 888:	6398                	ld	a4,0(a5)
 88a:	6310                	ld	a2,0(a4)
 88c:	a83d                	j	8ca <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 88e:	ff852703          	lw	a4,-8(a0)
 892:	9f31                	addw	a4,a4,a2
 894:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 896:	ff053683          	ld	a3,-16(a0)
 89a:	a091                	j	8de <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 89c:	6398                	ld	a4,0(a5)
 89e:	00e7e463          	bltu	a5,a4,8a6 <free+0x3a>
 8a2:	00e6ea63          	bltu	a3,a4,8b6 <free+0x4a>
{
 8a6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8a8:	fed7fae3          	bgeu	a5,a3,89c <free+0x30>
 8ac:	6398                	ld	a4,0(a5)
 8ae:	00e6e463          	bltu	a3,a4,8b6 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8b2:	fee7eae3          	bltu	a5,a4,8a6 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8b6:	ff852583          	lw	a1,-8(a0)
 8ba:	6390                	ld	a2,0(a5)
 8bc:	02059813          	slli	a6,a1,0x20
 8c0:	01c85713          	srli	a4,a6,0x1c
 8c4:	9736                	add	a4,a4,a3
 8c6:	fae60de3          	beq	a2,a4,880 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8ca:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8ce:	4790                	lw	a2,8(a5)
 8d0:	02061593          	slli	a1,a2,0x20
 8d4:	01c5d713          	srli	a4,a1,0x1c
 8d8:	973e                	add	a4,a4,a5
 8da:	fae68ae3          	beq	a3,a4,88e <free+0x22>
    p->s.ptr = bp->s.ptr;
 8de:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8e0:	00001717          	auipc	a4,0x1
 8e4:	82f73823          	sd	a5,-2000(a4) # 1110 <freep>
}
 8e8:	6422                	ld	s0,8(sp)
 8ea:	0141                	addi	sp,sp,16
 8ec:	8082                	ret

00000000000008ee <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8ee:	7139                	addi	sp,sp,-64
 8f0:	fc06                	sd	ra,56(sp)
 8f2:	f822                	sd	s0,48(sp)
 8f4:	f426                	sd	s1,40(sp)
 8f6:	ec4e                	sd	s3,24(sp)
 8f8:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8fa:	02051493          	slli	s1,a0,0x20
 8fe:	9081                	srli	s1,s1,0x20
 900:	04bd                	addi	s1,s1,15
 902:	8091                	srli	s1,s1,0x4
 904:	0014899b          	addiw	s3,s1,1
 908:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 90a:	00001517          	auipc	a0,0x1
 90e:	80653503          	ld	a0,-2042(a0) # 1110 <freep>
 912:	c915                	beqz	a0,946 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 914:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 916:	4798                	lw	a4,8(a5)
 918:	08977f63          	bgeu	a4,s1,9b6 <malloc+0xc8>
 91c:	f04a                	sd	s2,32(sp)
 91e:	e852                	sd	s4,16(sp)
 920:	e456                	sd	s5,8(sp)
 922:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 924:	8a4e                	mv	s4,s3
 926:	0009871b          	sext.w	a4,s3
 92a:	6685                	lui	a3,0x1
 92c:	00d77363          	bgeu	a4,a3,932 <malloc+0x44>
 930:	6a05                	lui	s4,0x1
 932:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 936:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 93a:	00000917          	auipc	s2,0x0
 93e:	7d690913          	addi	s2,s2,2006 # 1110 <freep>
  if(p == (char*)-1)
 942:	5afd                	li	s5,-1
 944:	a099                	j	98a <malloc+0x9c>
 946:	f04a                	sd	s2,32(sp)
 948:	e852                	sd	s4,16(sp)
 94a:	e456                	sd	s5,8(sp)
 94c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 94e:	00000717          	auipc	a4,0x0
 952:	7c270713          	addi	a4,a4,1986 # 1110 <freep>
 956:	00000797          	auipc	a5,0x0
 95a:	7c278793          	addi	a5,a5,1986 # 1118 <base>
 95e:	e31c                	sd	a5,0(a4)
 960:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 962:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 966:	bf7d                	j	924 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 968:	6398                	ld	a4,0(a5)
 96a:	e118                	sd	a4,0(a0)
 96c:	a08d                	j	9ce <malloc+0xe0>
  hp->s.size = nu;
 96e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 972:	0541                	addi	a0,a0,16
 974:	00000097          	auipc	ra,0x0
 978:	ef8080e7          	jalr	-264(ra) # 86c <free>
  return freep;
 97c:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 980:	c13d                	beqz	a0,9e6 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 982:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 984:	4798                	lw	a4,8(a5)
 986:	02977463          	bgeu	a4,s1,9ae <malloc+0xc0>
    if(p == freep)
 98a:	00093703          	ld	a4,0(s2)
 98e:	853e                	mv	a0,a5
 990:	fef719e3          	bne	a4,a5,982 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 994:	8552                	mv	a0,s4
 996:	00000097          	auipc	ra,0x0
 99a:	b50080e7          	jalr	-1200(ra) # 4e6 <sbrk>
  if(p == (char*)-1)
 99e:	fd5518e3          	bne	a0,s5,96e <malloc+0x80>
        return 0;
 9a2:	4501                	li	a0,0
 9a4:	7902                	ld	s2,32(sp)
 9a6:	6a42                	ld	s4,16(sp)
 9a8:	6aa2                	ld	s5,8(sp)
 9aa:	6b02                	ld	s6,0(sp)
 9ac:	a03d                	j	9da <malloc+0xec>
 9ae:	7902                	ld	s2,32(sp)
 9b0:	6a42                	ld	s4,16(sp)
 9b2:	6aa2                	ld	s5,8(sp)
 9b4:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9b6:	fae489e3          	beq	s1,a4,968 <malloc+0x7a>
        p->s.size -= nunits;
 9ba:	4137073b          	subw	a4,a4,s3
 9be:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9c0:	02071693          	slli	a3,a4,0x20
 9c4:	01c6d713          	srli	a4,a3,0x1c
 9c8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ca:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9ce:	00000717          	auipc	a4,0x0
 9d2:	74a73123          	sd	a0,1858(a4) # 1110 <freep>
      return (void*)(p + 1);
 9d6:	01078513          	addi	a0,a5,16
  }
}
 9da:	70e2                	ld	ra,56(sp)
 9dc:	7442                	ld	s0,48(sp)
 9de:	74a2                	ld	s1,40(sp)
 9e0:	69e2                	ld	s3,24(sp)
 9e2:	6121                	addi	sp,sp,64
 9e4:	8082                	ret
 9e6:	7902                	ld	s2,32(sp)
 9e8:	6a42                	ld	s4,16(sp)
 9ea:	6aa2                	ld	s5,8(sp)
 9ec:	6b02                	ld	s6,0(sp)
 9ee:	b7f5                	j	9da <malloc+0xec>
