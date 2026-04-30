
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
  32:	ec2d8d93          	addi	s11,s11,-318 # ef0 <buf>
    for(i=0; i<n; i++){
      c++;
      if(buf[i] == '\n')
  36:	4aa9                	li	s5,10
        l++;
      if(strchr(" \r\t\n\v", buf[i]))
  38:	00001a17          	auipc	s4,0x1
  3c:	998a0a13          	addi	s4,s4,-1640 # 9d0 <malloc+0x104>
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
  80:	3f8080e7          	jalr	1016(ra) # 474 <read>
  84:	8b2a                	mv	s6,a0
  86:	00a05963          	blez	a0,98 <wc+0x98>
    for(i=0; i<n; i++){
  8a:	00001497          	auipc	s1,0x1
  8e:	e6648493          	addi	s1,s1,-410 # ef0 <buf>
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
  aa:	94a50513          	addi	a0,a0,-1718 # 9f0 <malloc+0x124>
  ae:	00000097          	auipc	ra,0x0
  b2:	766080e7          	jalr	1894(ra) # 814 <printf>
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
  d8:	90c50513          	addi	a0,a0,-1780 # 9e0 <malloc+0x114>
  dc:	00000097          	auipc	ra,0x0
  e0:	738080e7          	jalr	1848(ra) # 814 <printf>
    exit(1);
  e4:	4505                	li	a0,1
  e6:	00000097          	auipc	ra,0x0
  ea:	374080e7          	jalr	884(ra) # 45a <exit>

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
 10a:	8fa50513          	addi	a0,a0,-1798 # a00 <malloc+0x134>
 10e:	00000097          	auipc	ra,0x0
 112:	706080e7          	jalr	1798(ra) # 814 <printf>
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
 132:	374080e7          	jalr	884(ra) # 4a2 <open>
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
 14e:	33e080e7          	jalr	830(ra) # 488 <close>
  for(i = 1; i < argc; i++){
 152:	0921                	addi	s2,s2,8
 154:	fd391ae3          	bne	s2,s3,128 <main+0x3a>
  }
  exit(0);
 158:	4501                	li	a0,0
 15a:	00000097          	auipc	ra,0x0
 15e:	300080e7          	jalr	768(ra) # 45a <exit>
 162:	ec26                	sd	s1,24(sp)
 164:	e84a                	sd	s2,16(sp)
 166:	e44e                	sd	s3,8(sp)
    wc(0, "");
 168:	00001597          	auipc	a1,0x1
 16c:	87058593          	addi	a1,a1,-1936 # 9d8 <malloc+0x10c>
 170:	4501                	li	a0,0
 172:	00000097          	auipc	ra,0x0
 176:	e8e080e7          	jalr	-370(ra) # 0 <wc>
    exit(0);
 17a:	4501                	li	a0,0
 17c:	00000097          	auipc	ra,0x0
 180:	2de080e7          	jalr	734(ra) # 45a <exit>
      printf("wc: cannot open %s\n", argv[i]);
 184:	00093583          	ld	a1,0(s2)
 188:	00001517          	auipc	a0,0x1
 18c:	89050513          	addi	a0,a0,-1904 # a18 <malloc+0x14c>
 190:	00000097          	auipc	ra,0x0
 194:	684080e7          	jalr	1668(ra) # 814 <printf>
      exit(1);
 198:	4505                	li	a0,1
 19a:	00000097          	auipc	ra,0x0
 19e:	2c0080e7          	jalr	704(ra) # 45a <exit>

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
 2c2:	1b6080e7          	jalr	438(ra) # 474 <read>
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
 314:	192080e7          	jalr	402(ra) # 4a2 <open>
  if(fd < 0)
 318:	02054663          	bltz	a0,344 <stat+0x42>
 31c:	e426                	sd	s1,8(sp)
 31e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 320:	85ca                	mv	a1,s2
 322:	00000097          	auipc	ra,0x0
 326:	188080e7          	jalr	392(ra) # 4aa <fstat>
 32a:	892a                	mv	s2,a0
  close(fd);
 32c:	8526                	mv	a0,s1
 32e:	00000097          	auipc	ra,0x0
 332:	15a080e7          	jalr	346(ra) # 488 <close>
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
 452:	4885                	li	a7,1
 ecall
 454:	00000073          	ecall
 ret
 458:	8082                	ret

000000000000045a <exit>:
.global exit
exit:
 li a7, SYS_exit
 45a:	05d00893          	li	a7,93
 ecall
 45e:	00000073          	ecall
 ret
 462:	8082                	ret

0000000000000464 <wait>:
.global wait
wait:
 li a7, SYS_wait
 464:	488d                	li	a7,3
 ecall
 466:	00000073          	ecall
 ret
 46a:	8082                	ret

000000000000046c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 46c:	4891                	li	a7,4
 ecall
 46e:	00000073          	ecall
 ret
 472:	8082                	ret

0000000000000474 <read>:
.global read
read:
 li a7, SYS_read
 474:	03f00893          	li	a7,63
 ecall
 478:	00000073          	ecall
 ret
 47c:	8082                	ret

000000000000047e <write>:
.global write
write:
 li a7, SYS_write
 47e:	04000893          	li	a7,64
 ecall
 482:	00000073          	ecall
 ret
 486:	8082                	ret

0000000000000488 <close>:
.global close
close:
 li a7, SYS_close
 488:	03900893          	li	a7,57
 ecall
 48c:	00000073          	ecall
 ret
 490:	8082                	ret

0000000000000492 <kill>:
.global kill
kill:
 li a7, SYS_kill
 492:	4899                	li	a7,6
 ecall
 494:	00000073          	ecall
 ret
 498:	8082                	ret

000000000000049a <exec>:
.global exec
exec:
 li a7, SYS_exec
 49a:	489d                	li	a7,7
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <open>:
.global open
open:
 li a7, SYS_open
 4a2:	48bd                	li	a7,15
 ecall
 4a4:	00000073          	ecall
 ret
 4a8:	8082                	ret

00000000000004aa <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4aa:	05000893          	li	a7,80
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4b4:	48d1                	li	a7,20
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4bc:	48a5                	li	a7,9
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4c4:	48a9                	li	a7,10
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4cc:	0ac00893          	li	a7,172
 ecall
 4d0:	00000073          	ecall
 ret
 4d4:	8082                	ret

00000000000004d6 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4d6:	48b1                	li	a7,12
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4de:	48b5                	li	a7,13
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4e6:	48b9                	li	a7,14
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4ee:	48d9                	li	a7,22
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <dev>:
.global dev
dev:
 li a7, SYS_dev
 4f6:	48dd                	li	a7,23
 ecall
 4f8:	00000073          	ecall
 ret
 4fc:	8082                	ret

00000000000004fe <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 4fe:	48e1                	li	a7,24
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 506:	48c5                	li	a7,17
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <remove>:
.global remove
remove:
 li a7, SYS_remove
 50e:	02300893          	li	a7,35
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <trace>:
.global trace
trace:
 li a7, SYS_trace
 518:	48c9                	li	a7,18
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 520:	48cd                	li	a7,19
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <rename>:
.global rename
rename:
 li a7, SYS_rename
 528:	48e9                	li	a7,26
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 530:	0d200893          	li	a7,210
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <times>:
.global times
times:
 li a7, SYS_times
 53a:	09900893          	li	a7,153
 ecall
 53e:	00000073          	ecall
 ret
 542:	8082                	ret

0000000000000544 <uname>:
.global uname
uname:
 li a7, SYS_uname
 544:	0a000893          	li	a7,160
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 54e:	1101                	addi	sp,sp,-32
 550:	ec06                	sd	ra,24(sp)
 552:	e822                	sd	s0,16(sp)
 554:	1000                	addi	s0,sp,32
 556:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 55a:	4605                	li	a2,1
 55c:	fef40593          	addi	a1,s0,-17
 560:	00000097          	auipc	ra,0x0
 564:	f1e080e7          	jalr	-226(ra) # 47e <write>
}
 568:	60e2                	ld	ra,24(sp)
 56a:	6442                	ld	s0,16(sp)
 56c:	6105                	addi	sp,sp,32
 56e:	8082                	ret

0000000000000570 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 570:	7139                	addi	sp,sp,-64
 572:	fc06                	sd	ra,56(sp)
 574:	f822                	sd	s0,48(sp)
 576:	f426                	sd	s1,40(sp)
 578:	ec4e                	sd	s3,24(sp)
 57a:	0080                	addi	s0,sp,64
 57c:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 57e:	c299                	beqz	a3,584 <printint+0x14>
 580:	0805c963          	bltz	a1,612 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 584:	2581                	sext.w	a1,a1
  neg = 0;
 586:	4881                	li	a7,0
  }

  i = 0;
 588:	fc040993          	addi	s3,s0,-64
  neg = 0;
 58c:	86ce                	mv	a3,s3
  i = 0;
 58e:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 590:	2601                	sext.w	a2,a2
 592:	00000517          	auipc	a0,0x0
 596:	4fe50513          	addi	a0,a0,1278 # a90 <digits>
 59a:	883a                	mv	a6,a4
 59c:	2705                	addiw	a4,a4,1
 59e:	02c5f7bb          	remuw	a5,a1,a2
 5a2:	1782                	slli	a5,a5,0x20
 5a4:	9381                	srli	a5,a5,0x20
 5a6:	97aa                	add	a5,a5,a0
 5a8:	0007c783          	lbu	a5,0(a5)
 5ac:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5b0:	0005879b          	sext.w	a5,a1
 5b4:	02c5d5bb          	divuw	a1,a1,a2
 5b8:	0685                	addi	a3,a3,1
 5ba:	fec7f0e3          	bgeu	a5,a2,59a <printint+0x2a>
  if(neg)
 5be:	00088c63          	beqz	a7,5d6 <printint+0x66>
    buf[i++] = '-';
 5c2:	fd070793          	addi	a5,a4,-48
 5c6:	00878733          	add	a4,a5,s0
 5ca:	02d00793          	li	a5,45
 5ce:	fef70823          	sb	a5,-16(a4)
 5d2:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5d6:	02e05863          	blez	a4,606 <printint+0x96>
 5da:	f04a                	sd	s2,32(sp)
 5dc:	fc040913          	addi	s2,s0,-64
 5e0:	993a                	add	s2,s2,a4
 5e2:	19fd                	addi	s3,s3,-1
 5e4:	99ba                	add	s3,s3,a4
 5e6:	377d                	addiw	a4,a4,-1
 5e8:	1702                	slli	a4,a4,0x20
 5ea:	9301                	srli	a4,a4,0x20
 5ec:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5f0:	fff94583          	lbu	a1,-1(s2)
 5f4:	8526                	mv	a0,s1
 5f6:	00000097          	auipc	ra,0x0
 5fa:	f58080e7          	jalr	-168(ra) # 54e <putc>
  while(--i >= 0)
 5fe:	197d                	addi	s2,s2,-1
 600:	ff3918e3          	bne	s2,s3,5f0 <printint+0x80>
 604:	7902                	ld	s2,32(sp)
}
 606:	70e2                	ld	ra,56(sp)
 608:	7442                	ld	s0,48(sp)
 60a:	74a2                	ld	s1,40(sp)
 60c:	69e2                	ld	s3,24(sp)
 60e:	6121                	addi	sp,sp,64
 610:	8082                	ret
    x = -xx;
 612:	40b005bb          	negw	a1,a1
    neg = 1;
 616:	4885                	li	a7,1
    x = -xx;
 618:	bf85                	j	588 <printint+0x18>

000000000000061a <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 61a:	715d                	addi	sp,sp,-80
 61c:	e486                	sd	ra,72(sp)
 61e:	e0a2                	sd	s0,64(sp)
 620:	f84a                	sd	s2,48(sp)
 622:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 624:	0005c903          	lbu	s2,0(a1)
 628:	1a090a63          	beqz	s2,7dc <vprintf+0x1c2>
 62c:	fc26                	sd	s1,56(sp)
 62e:	f44e                	sd	s3,40(sp)
 630:	f052                	sd	s4,32(sp)
 632:	ec56                	sd	s5,24(sp)
 634:	e85a                	sd	s6,16(sp)
 636:	e45e                	sd	s7,8(sp)
 638:	8aaa                	mv	s5,a0
 63a:	8bb2                	mv	s7,a2
 63c:	00158493          	addi	s1,a1,1
  state = 0;
 640:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 642:	02500a13          	li	s4,37
 646:	4b55                	li	s6,21
 648:	a839                	j	666 <vprintf+0x4c>
        putc(fd, c);
 64a:	85ca                	mv	a1,s2
 64c:	8556                	mv	a0,s5
 64e:	00000097          	auipc	ra,0x0
 652:	f00080e7          	jalr	-256(ra) # 54e <putc>
 656:	a019                	j	65c <vprintf+0x42>
    } else if(state == '%'){
 658:	01498d63          	beq	s3,s4,672 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 65c:	0485                	addi	s1,s1,1
 65e:	fff4c903          	lbu	s2,-1(s1)
 662:	16090763          	beqz	s2,7d0 <vprintf+0x1b6>
    if(state == 0){
 666:	fe0999e3          	bnez	s3,658 <vprintf+0x3e>
      if(c == '%'){
 66a:	ff4910e3          	bne	s2,s4,64a <vprintf+0x30>
        state = '%';
 66e:	89d2                	mv	s3,s4
 670:	b7f5                	j	65c <vprintf+0x42>
      if(c == 'd'){
 672:	13490463          	beq	s2,s4,79a <vprintf+0x180>
 676:	f9d9079b          	addiw	a5,s2,-99
 67a:	0ff7f793          	zext.b	a5,a5
 67e:	12fb6763          	bltu	s6,a5,7ac <vprintf+0x192>
 682:	f9d9079b          	addiw	a5,s2,-99
 686:	0ff7f713          	zext.b	a4,a5
 68a:	12eb6163          	bltu	s6,a4,7ac <vprintf+0x192>
 68e:	00271793          	slli	a5,a4,0x2
 692:	00000717          	auipc	a4,0x0
 696:	3a670713          	addi	a4,a4,934 # a38 <malloc+0x16c>
 69a:	97ba                	add	a5,a5,a4
 69c:	439c                	lw	a5,0(a5)
 69e:	97ba                	add	a5,a5,a4
 6a0:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6a2:	008b8913          	addi	s2,s7,8
 6a6:	4685                	li	a3,1
 6a8:	4629                	li	a2,10
 6aa:	000ba583          	lw	a1,0(s7)
 6ae:	8556                	mv	a0,s5
 6b0:	00000097          	auipc	ra,0x0
 6b4:	ec0080e7          	jalr	-320(ra) # 570 <printint>
 6b8:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6ba:	4981                	li	s3,0
 6bc:	b745                	j	65c <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6be:	008b8913          	addi	s2,s7,8
 6c2:	4681                	li	a3,0
 6c4:	4629                	li	a2,10
 6c6:	000ba583          	lw	a1,0(s7)
 6ca:	8556                	mv	a0,s5
 6cc:	00000097          	auipc	ra,0x0
 6d0:	ea4080e7          	jalr	-348(ra) # 570 <printint>
 6d4:	8bca                	mv	s7,s2
      state = 0;
 6d6:	4981                	li	s3,0
 6d8:	b751                	j	65c <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6da:	008b8913          	addi	s2,s7,8
 6de:	4681                	li	a3,0
 6e0:	4641                	li	a2,16
 6e2:	000ba583          	lw	a1,0(s7)
 6e6:	8556                	mv	a0,s5
 6e8:	00000097          	auipc	ra,0x0
 6ec:	e88080e7          	jalr	-376(ra) # 570 <printint>
 6f0:	8bca                	mv	s7,s2
      state = 0;
 6f2:	4981                	li	s3,0
 6f4:	b7a5                	j	65c <vprintf+0x42>
 6f6:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 6f8:	008b8c13          	addi	s8,s7,8
 6fc:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 700:	03000593          	li	a1,48
 704:	8556                	mv	a0,s5
 706:	00000097          	auipc	ra,0x0
 70a:	e48080e7          	jalr	-440(ra) # 54e <putc>
  putc(fd, 'x');
 70e:	07800593          	li	a1,120
 712:	8556                	mv	a0,s5
 714:	00000097          	auipc	ra,0x0
 718:	e3a080e7          	jalr	-454(ra) # 54e <putc>
 71c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 71e:	00000b97          	auipc	s7,0x0
 722:	372b8b93          	addi	s7,s7,882 # a90 <digits>
 726:	03c9d793          	srli	a5,s3,0x3c
 72a:	97de                	add	a5,a5,s7
 72c:	0007c583          	lbu	a1,0(a5)
 730:	8556                	mv	a0,s5
 732:	00000097          	auipc	ra,0x0
 736:	e1c080e7          	jalr	-484(ra) # 54e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 73a:	0992                	slli	s3,s3,0x4
 73c:	397d                	addiw	s2,s2,-1
 73e:	fe0914e3          	bnez	s2,726 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 742:	8be2                	mv	s7,s8
      state = 0;
 744:	4981                	li	s3,0
 746:	6c02                	ld	s8,0(sp)
 748:	bf11                	j	65c <vprintf+0x42>
        s = va_arg(ap, char*);
 74a:	008b8993          	addi	s3,s7,8
 74e:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 752:	02090163          	beqz	s2,774 <vprintf+0x15a>
        while(*s != 0){
 756:	00094583          	lbu	a1,0(s2)
 75a:	c9a5                	beqz	a1,7ca <vprintf+0x1b0>
          putc(fd, *s);
 75c:	8556                	mv	a0,s5
 75e:	00000097          	auipc	ra,0x0
 762:	df0080e7          	jalr	-528(ra) # 54e <putc>
          s++;
 766:	0905                	addi	s2,s2,1
        while(*s != 0){
 768:	00094583          	lbu	a1,0(s2)
 76c:	f9e5                	bnez	a1,75c <vprintf+0x142>
        s = va_arg(ap, char*);
 76e:	8bce                	mv	s7,s3
      state = 0;
 770:	4981                	li	s3,0
 772:	b5ed                	j	65c <vprintf+0x42>
          s = "(null)";
 774:	00000917          	auipc	s2,0x0
 778:	2bc90913          	addi	s2,s2,700 # a30 <malloc+0x164>
        while(*s != 0){
 77c:	02800593          	li	a1,40
 780:	bff1                	j	75c <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 782:	008b8913          	addi	s2,s7,8
 786:	000bc583          	lbu	a1,0(s7)
 78a:	8556                	mv	a0,s5
 78c:	00000097          	auipc	ra,0x0
 790:	dc2080e7          	jalr	-574(ra) # 54e <putc>
 794:	8bca                	mv	s7,s2
      state = 0;
 796:	4981                	li	s3,0
 798:	b5d1                	j	65c <vprintf+0x42>
        putc(fd, c);
 79a:	02500593          	li	a1,37
 79e:	8556                	mv	a0,s5
 7a0:	00000097          	auipc	ra,0x0
 7a4:	dae080e7          	jalr	-594(ra) # 54e <putc>
      state = 0;
 7a8:	4981                	li	s3,0
 7aa:	bd4d                	j	65c <vprintf+0x42>
        putc(fd, '%');
 7ac:	02500593          	li	a1,37
 7b0:	8556                	mv	a0,s5
 7b2:	00000097          	auipc	ra,0x0
 7b6:	d9c080e7          	jalr	-612(ra) # 54e <putc>
        putc(fd, c);
 7ba:	85ca                	mv	a1,s2
 7bc:	8556                	mv	a0,s5
 7be:	00000097          	auipc	ra,0x0
 7c2:	d90080e7          	jalr	-624(ra) # 54e <putc>
      state = 0;
 7c6:	4981                	li	s3,0
 7c8:	bd51                	j	65c <vprintf+0x42>
        s = va_arg(ap, char*);
 7ca:	8bce                	mv	s7,s3
      state = 0;
 7cc:	4981                	li	s3,0
 7ce:	b579                	j	65c <vprintf+0x42>
 7d0:	74e2                	ld	s1,56(sp)
 7d2:	79a2                	ld	s3,40(sp)
 7d4:	7a02                	ld	s4,32(sp)
 7d6:	6ae2                	ld	s5,24(sp)
 7d8:	6b42                	ld	s6,16(sp)
 7da:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7dc:	60a6                	ld	ra,72(sp)
 7de:	6406                	ld	s0,64(sp)
 7e0:	7942                	ld	s2,48(sp)
 7e2:	6161                	addi	sp,sp,80
 7e4:	8082                	ret

00000000000007e6 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7e6:	715d                	addi	sp,sp,-80
 7e8:	ec06                	sd	ra,24(sp)
 7ea:	e822                	sd	s0,16(sp)
 7ec:	1000                	addi	s0,sp,32
 7ee:	e010                	sd	a2,0(s0)
 7f0:	e414                	sd	a3,8(s0)
 7f2:	e818                	sd	a4,16(s0)
 7f4:	ec1c                	sd	a5,24(s0)
 7f6:	03043023          	sd	a6,32(s0)
 7fa:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 7fe:	8622                	mv	a2,s0
 800:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 804:	00000097          	auipc	ra,0x0
 808:	e16080e7          	jalr	-490(ra) # 61a <vprintf>
}
 80c:	60e2                	ld	ra,24(sp)
 80e:	6442                	ld	s0,16(sp)
 810:	6161                	addi	sp,sp,80
 812:	8082                	ret

0000000000000814 <printf>:

void
printf(const char *fmt, ...)
{
 814:	711d                	addi	sp,sp,-96
 816:	ec06                	sd	ra,24(sp)
 818:	e822                	sd	s0,16(sp)
 81a:	1000                	addi	s0,sp,32
 81c:	e40c                	sd	a1,8(s0)
 81e:	e810                	sd	a2,16(s0)
 820:	ec14                	sd	a3,24(s0)
 822:	f018                	sd	a4,32(s0)
 824:	f41c                	sd	a5,40(s0)
 826:	03043823          	sd	a6,48(s0)
 82a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 82e:	00840613          	addi	a2,s0,8
 832:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 836:	85aa                	mv	a1,a0
 838:	4505                	li	a0,1
 83a:	00000097          	auipc	ra,0x0
 83e:	de0080e7          	jalr	-544(ra) # 61a <vprintf>
}
 842:	60e2                	ld	ra,24(sp)
 844:	6442                	ld	s0,16(sp)
 846:	6125                	addi	sp,sp,96
 848:	8082                	ret

000000000000084a <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 84a:	1141                	addi	sp,sp,-16
 84c:	e422                	sd	s0,8(sp)
 84e:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 850:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 854:	00001797          	auipc	a5,0x1
 858:	89c7b783          	ld	a5,-1892(a5) # 10f0 <freep>
 85c:	a02d                	j	886 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 85e:	4618                	lw	a4,8(a2)
 860:	9f2d                	addw	a4,a4,a1
 862:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 866:	6398                	ld	a4,0(a5)
 868:	6310                	ld	a2,0(a4)
 86a:	a83d                	j	8a8 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 86c:	ff852703          	lw	a4,-8(a0)
 870:	9f31                	addw	a4,a4,a2
 872:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 874:	ff053683          	ld	a3,-16(a0)
 878:	a091                	j	8bc <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 87a:	6398                	ld	a4,0(a5)
 87c:	00e7e463          	bltu	a5,a4,884 <free+0x3a>
 880:	00e6ea63          	bltu	a3,a4,894 <free+0x4a>
{
 884:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 886:	fed7fae3          	bgeu	a5,a3,87a <free+0x30>
 88a:	6398                	ld	a4,0(a5)
 88c:	00e6e463          	bltu	a3,a4,894 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 890:	fee7eae3          	bltu	a5,a4,884 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 894:	ff852583          	lw	a1,-8(a0)
 898:	6390                	ld	a2,0(a5)
 89a:	02059813          	slli	a6,a1,0x20
 89e:	01c85713          	srli	a4,a6,0x1c
 8a2:	9736                	add	a4,a4,a3
 8a4:	fae60de3          	beq	a2,a4,85e <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8a8:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8ac:	4790                	lw	a2,8(a5)
 8ae:	02061593          	slli	a1,a2,0x20
 8b2:	01c5d713          	srli	a4,a1,0x1c
 8b6:	973e                	add	a4,a4,a5
 8b8:	fae68ae3          	beq	a3,a4,86c <free+0x22>
    p->s.ptr = bp->s.ptr;
 8bc:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8be:	00001717          	auipc	a4,0x1
 8c2:	82f73923          	sd	a5,-1998(a4) # 10f0 <freep>
}
 8c6:	6422                	ld	s0,8(sp)
 8c8:	0141                	addi	sp,sp,16
 8ca:	8082                	ret

00000000000008cc <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8cc:	7139                	addi	sp,sp,-64
 8ce:	fc06                	sd	ra,56(sp)
 8d0:	f822                	sd	s0,48(sp)
 8d2:	f426                	sd	s1,40(sp)
 8d4:	ec4e                	sd	s3,24(sp)
 8d6:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8d8:	02051493          	slli	s1,a0,0x20
 8dc:	9081                	srli	s1,s1,0x20
 8de:	04bd                	addi	s1,s1,15
 8e0:	8091                	srli	s1,s1,0x4
 8e2:	0014899b          	addiw	s3,s1,1
 8e6:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8e8:	00001517          	auipc	a0,0x1
 8ec:	80853503          	ld	a0,-2040(a0) # 10f0 <freep>
 8f0:	c915                	beqz	a0,924 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8f2:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8f4:	4798                	lw	a4,8(a5)
 8f6:	08977f63          	bgeu	a4,s1,994 <malloc+0xc8>
 8fa:	f04a                	sd	s2,32(sp)
 8fc:	e852                	sd	s4,16(sp)
 8fe:	e456                	sd	s5,8(sp)
 900:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 902:	8a4e                	mv	s4,s3
 904:	0009871b          	sext.w	a4,s3
 908:	6685                	lui	a3,0x1
 90a:	00d77363          	bgeu	a4,a3,910 <malloc+0x44>
 90e:	6a05                	lui	s4,0x1
 910:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 914:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 918:	00000917          	auipc	s2,0x0
 91c:	7d890913          	addi	s2,s2,2008 # 10f0 <freep>
  if(p == (char*)-1)
 920:	5afd                	li	s5,-1
 922:	a099                	j	968 <malloc+0x9c>
 924:	f04a                	sd	s2,32(sp)
 926:	e852                	sd	s4,16(sp)
 928:	e456                	sd	s5,8(sp)
 92a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 92c:	00000717          	auipc	a4,0x0
 930:	7c470713          	addi	a4,a4,1988 # 10f0 <freep>
 934:	00000797          	auipc	a5,0x0
 938:	7c478793          	addi	a5,a5,1988 # 10f8 <base>
 93c:	e31c                	sd	a5,0(a4)
 93e:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 940:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 944:	bf7d                	j	902 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 946:	6398                	ld	a4,0(a5)
 948:	e118                	sd	a4,0(a0)
 94a:	a08d                	j	9ac <malloc+0xe0>
  hp->s.size = nu;
 94c:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 950:	0541                	addi	a0,a0,16
 952:	00000097          	auipc	ra,0x0
 956:	ef8080e7          	jalr	-264(ra) # 84a <free>
  return freep;
 95a:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 95e:	c13d                	beqz	a0,9c4 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 960:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 962:	4798                	lw	a4,8(a5)
 964:	02977463          	bgeu	a4,s1,98c <malloc+0xc0>
    if(p == freep)
 968:	00093703          	ld	a4,0(s2)
 96c:	853e                	mv	a0,a5
 96e:	fef719e3          	bne	a4,a5,960 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 972:	8552                	mv	a0,s4
 974:	00000097          	auipc	ra,0x0
 978:	b62080e7          	jalr	-1182(ra) # 4d6 <sbrk>
  if(p == (char*)-1)
 97c:	fd5518e3          	bne	a0,s5,94c <malloc+0x80>
        return 0;
 980:	4501                	li	a0,0
 982:	7902                	ld	s2,32(sp)
 984:	6a42                	ld	s4,16(sp)
 986:	6aa2                	ld	s5,8(sp)
 988:	6b02                	ld	s6,0(sp)
 98a:	a03d                	j	9b8 <malloc+0xec>
 98c:	7902                	ld	s2,32(sp)
 98e:	6a42                	ld	s4,16(sp)
 990:	6aa2                	ld	s5,8(sp)
 992:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 994:	fae489e3          	beq	s1,a4,946 <malloc+0x7a>
        p->s.size -= nunits;
 998:	4137073b          	subw	a4,a4,s3
 99c:	c798                	sw	a4,8(a5)
        p += p->s.size;
 99e:	02071693          	slli	a3,a4,0x20
 9a2:	01c6d713          	srli	a4,a3,0x1c
 9a6:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9a8:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9ac:	00000717          	auipc	a4,0x0
 9b0:	74a73223          	sd	a0,1860(a4) # 10f0 <freep>
      return (void*)(p + 1);
 9b4:	01078513          	addi	a0,a5,16
  }
}
 9b8:	70e2                	ld	ra,56(sp)
 9ba:	7442                	ld	s0,48(sp)
 9bc:	74a2                	ld	s1,40(sp)
 9be:	69e2                	ld	s3,24(sp)
 9c0:	6121                	addi	sp,sp,64
 9c2:	8082                	ret
 9c4:	7902                	ld	s2,32(sp)
 9c6:	6a42                	ld	s4,16(sp)
 9c8:	6aa2                	ld	s5,8(sp)
 9ca:	6b02                	ld	s6,0(sp)
 9cc:	b7f5                	j	9b8 <malloc+0xec>
