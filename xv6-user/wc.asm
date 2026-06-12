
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
  26:	4981                	li	s3,0
  l = w = c = 0;
  28:	4c81                	li	s9,0
  2a:	4c01                	li	s8,0
  2c:	4b81                	li	s7,0
  2e:	00001d97          	auipc	s11,0x1
  32:	adbd8d93          	addi	s11,s11,-1317 # b09 <buf+0x1>
  while((n = read(fd, buf, sizeof(buf))) > 0){
    for(i=0; i<n; i++){
      c++;
      if(buf[i] == '\n')
  36:	4aa9                	li	s5,10
        l++;
      if(strchr(" \r\t\n\v", buf[i]))
  38:	00001a17          	auipc	s4,0x1
  3c:	9f8a0a13          	addi	s4,s4,-1544 # a30 <malloc+0xee>
        inword = 0;
  40:	4b01                	li	s6,0
  while((n = read(fd, buf, sizeof(buf))) > 0){
  42:	a805                	j	72 <wc+0x72>
      if(strchr(" \r\t\n\v", buf[i]))
  44:	8552                	mv	a0,s4
  46:	00000097          	auipc	ra,0x0
  4a:	224080e7          	jalr	548(ra) # 26a <strchr>
  4e:	c919                	beqz	a0,64 <wc+0x64>
        inword = 0;
  50:	89da                	mv	s3,s6
    for(i=0; i<n; i++){
  52:	0485                	addi	s1,s1,1
  54:	01248d63          	beq	s1,s2,6e <wc+0x6e>
      if(buf[i] == '\n')
  58:	0004c583          	lbu	a1,0(s1)
  5c:	ff5594e3          	bne	a1,s5,44 <wc+0x44>
        l++;
  60:	2b85                	addiw	s7,s7,1
  62:	b7cd                	j	44 <wc+0x44>
      else if(!inword){
  64:	fe0997e3          	bnez	s3,52 <wc+0x52>
        w++;
  68:	2c05                	addiw	s8,s8,1
        inword = 1;
  6a:	4985                	li	s3,1
  6c:	b7dd                	j	52 <wc+0x52>
      c++;
  6e:	01ac8cbb          	addw	s9,s9,s10
  while((n = read(fd, buf, sizeof(buf))) > 0){
  72:	20000613          	li	a2,512
  76:	00001597          	auipc	a1,0x1
  7a:	a9258593          	addi	a1,a1,-1390 # b08 <buf>
  7e:	f8843503          	ld	a0,-120(s0)
  82:	00000097          	auipc	ra,0x0
  86:	3fe080e7          	jalr	1022(ra) # 480 <read>
  8a:	00a05f63          	blez	a0,a8 <wc+0xa8>
    for(i=0; i<n; i++){
  8e:	00001497          	auipc	s1,0x1
  92:	a7a48493          	addi	s1,s1,-1414 # b08 <buf>
  96:	00050d1b          	sext.w	s10,a0
  9a:	fff5091b          	addiw	s2,a0,-1
  9e:	1902                	slli	s2,s2,0x20
  a0:	02095913          	srli	s2,s2,0x20
  a4:	996e                	add	s2,s2,s11
  a6:	bf4d                	j	58 <wc+0x58>
      }
    }
  }
  if(n < 0){
  a8:	02054e63          	bltz	a0,e4 <wc+0xe4>
    printf("wc: read error\n");
    exit(1);
  }
  printf("%d\t%d\t%d\t%s\n", l, w, c, name);
  ac:	f8043703          	ld	a4,-128(s0)
  b0:	86e6                	mv	a3,s9
  b2:	8662                	mv	a2,s8
  b4:	85de                	mv	a1,s7
  b6:	00001517          	auipc	a0,0x1
  ba:	99250513          	addi	a0,a0,-1646 # a48 <malloc+0x106>
  be:	00000097          	auipc	ra,0x0
  c2:	7cc080e7          	jalr	1996(ra) # 88a <printf>
}
  c6:	70e6                	ld	ra,120(sp)
  c8:	7446                	ld	s0,112(sp)
  ca:	74a6                	ld	s1,104(sp)
  cc:	7906                	ld	s2,96(sp)
  ce:	69e6                	ld	s3,88(sp)
  d0:	6a46                	ld	s4,80(sp)
  d2:	6aa6                	ld	s5,72(sp)
  d4:	6b06                	ld	s6,64(sp)
  d6:	7be2                	ld	s7,56(sp)
  d8:	7c42                	ld	s8,48(sp)
  da:	7ca2                	ld	s9,40(sp)
  dc:	7d02                	ld	s10,32(sp)
  de:	6de2                	ld	s11,24(sp)
  e0:	6109                	addi	sp,sp,128
  e2:	8082                	ret
    printf("wc: read error\n");
  e4:	00001517          	auipc	a0,0x1
  e8:	95450513          	addi	a0,a0,-1708 # a38 <malloc+0xf6>
  ec:	00000097          	auipc	ra,0x0
  f0:	79e080e7          	jalr	1950(ra) # 88a <printf>
    exit(1);
  f4:	4505                	li	a0,1
  f6:	00000097          	auipc	ra,0x0
  fa:	36c080e7          	jalr	876(ra) # 462 <exit>

00000000000000fe <main>:

int
main(int argc, char *argv[])
{
  fe:	7179                	addi	sp,sp,-48
 100:	f406                	sd	ra,40(sp)
 102:	f022                	sd	s0,32(sp)
 104:	ec26                	sd	s1,24(sp)
 106:	e84a                	sd	s2,16(sp)
 108:	e44e                	sd	s3,8(sp)
 10a:	e052                	sd	s4,0(sp)
 10c:	1800                	addi	s0,sp,48
  int fd, i;

  if(argc <= 1){
 10e:	4785                	li	a5,1
 110:	06a7d063          	bge	a5,a0,170 <main+0x72>
 114:	89aa                	mv	s3,a0
 116:	892e                	mv	s2,a1
    wc(0, "");
    exit(0);
  }

  printf("LINE\tWORD\tBYTE\tFILE\n");
 118:	00001517          	auipc	a0,0x1
 11c:	94850513          	addi	a0,a0,-1720 # a60 <malloc+0x11e>
 120:	00000097          	auipc	ra,0x0
 124:	76a080e7          	jalr	1898(ra) # 88a <printf>
  for(i = 1; i < argc; i++){
 128:	00890493          	addi	s1,s2,8
 12c:	39f9                	addiw	s3,s3,-2
 12e:	02099793          	slli	a5,s3,0x20
 132:	01d7d993          	srli	s3,a5,0x1d
 136:	0941                	addi	s2,s2,16
 138:	99ca                	add	s3,s3,s2
    if((fd = open(argv[i], 0)) < 0){
 13a:	4581                	li	a1,0
 13c:	6088                	ld	a0,0(s1)
 13e:	00000097          	auipc	ra,0x0
 142:	374080e7          	jalr	884(ra) # 4b2 <open>
 146:	892a                	mv	s2,a0
 148:	04054263          	bltz	a0,18c <main+0x8e>
      printf("wc: cannot open %s\n", argv[i]);
      exit(1);
    }
    wc(fd, argv[i]);
 14c:	608c                	ld	a1,0(s1)
 14e:	00000097          	auipc	ra,0x0
 152:	eb2080e7          	jalr	-334(ra) # 0 <wc>
    close(fd);
 156:	854a                	mv	a0,s2
 158:	00000097          	auipc	ra,0x0
 15c:	33c080e7          	jalr	828(ra) # 494 <close>
  for(i = 1; i < argc; i++){
 160:	04a1                	addi	s1,s1,8
 162:	fd349ce3          	bne	s1,s3,13a <main+0x3c>
  }
  exit(0);
 166:	4501                	li	a0,0
 168:	00000097          	auipc	ra,0x0
 16c:	2fa080e7          	jalr	762(ra) # 462 <exit>
    wc(0, "");
 170:	00001597          	auipc	a1,0x1
 174:	8e858593          	addi	a1,a1,-1816 # a58 <malloc+0x116>
 178:	4501                	li	a0,0
 17a:	00000097          	auipc	ra,0x0
 17e:	e86080e7          	jalr	-378(ra) # 0 <wc>
    exit(0);
 182:	4501                	li	a0,0
 184:	00000097          	auipc	ra,0x0
 188:	2de080e7          	jalr	734(ra) # 462 <exit>
      printf("wc: cannot open %s\n", argv[i]);
 18c:	608c                	ld	a1,0(s1)
 18e:	00001517          	auipc	a0,0x1
 192:	8ea50513          	addi	a0,a0,-1814 # a78 <malloc+0x136>
 196:	00000097          	auipc	ra,0x0
 19a:	6f4080e7          	jalr	1780(ra) # 88a <printf>
      exit(1);
 19e:	4505                	li	a0,1
 1a0:	00000097          	auipc	ra,0x0
 1a4:	2c2080e7          	jalr	706(ra) # 462 <exit>

00000000000001a8 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1a8:	1141                	addi	sp,sp,-16
 1aa:	e422                	sd	s0,8(sp)
 1ac:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1ae:	87aa                	mv	a5,a0
 1b0:	0585                	addi	a1,a1,1
 1b2:	0785                	addi	a5,a5,1
 1b4:	fff5c703          	lbu	a4,-1(a1)
 1b8:	fee78fa3          	sb	a4,-1(a5)
 1bc:	fb75                	bnez	a4,1b0 <strcpy+0x8>
    ;
  return os;
}
 1be:	6422                	ld	s0,8(sp)
 1c0:	0141                	addi	sp,sp,16
 1c2:	8082                	ret

00000000000001c4 <strcat>:

char*
strcat(char *s, const char *t)
{
 1c4:	1141                	addi	sp,sp,-16
 1c6:	e422                	sd	s0,8(sp)
 1c8:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1ca:	00054783          	lbu	a5,0(a0)
 1ce:	c385                	beqz	a5,1ee <strcat+0x2a>
 1d0:	87aa                	mv	a5,a0
    s++;
 1d2:	0785                	addi	a5,a5,1
  while(*s)
 1d4:	0007c703          	lbu	a4,0(a5)
 1d8:	ff6d                	bnez	a4,1d2 <strcat+0xe>
  while((*s++ = *t++))
 1da:	0585                	addi	a1,a1,1
 1dc:	0785                	addi	a5,a5,1
 1de:	fff5c703          	lbu	a4,-1(a1)
 1e2:	fee78fa3          	sb	a4,-1(a5)
 1e6:	fb75                	bnez	a4,1da <strcat+0x16>
    ;
  return os;
}
 1e8:	6422                	ld	s0,8(sp)
 1ea:	0141                	addi	sp,sp,16
 1ec:	8082                	ret
  while(*s)
 1ee:	87aa                	mv	a5,a0
 1f0:	b7ed                	j	1da <strcat+0x16>

00000000000001f2 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1f2:	1141                	addi	sp,sp,-16
 1f4:	e422                	sd	s0,8(sp)
 1f6:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1f8:	00054783          	lbu	a5,0(a0)
 1fc:	cb91                	beqz	a5,210 <strcmp+0x1e>
 1fe:	0005c703          	lbu	a4,0(a1)
 202:	00f71763          	bne	a4,a5,210 <strcmp+0x1e>
    p++, q++;
 206:	0505                	addi	a0,a0,1
 208:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 20a:	00054783          	lbu	a5,0(a0)
 20e:	fbe5                	bnez	a5,1fe <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 210:	0005c503          	lbu	a0,0(a1)
}
 214:	40a7853b          	subw	a0,a5,a0
 218:	6422                	ld	s0,8(sp)
 21a:	0141                	addi	sp,sp,16
 21c:	8082                	ret

000000000000021e <strlen>:

uint
strlen(const char *s)
{
 21e:	1141                	addi	sp,sp,-16
 220:	e422                	sd	s0,8(sp)
 222:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 224:	00054783          	lbu	a5,0(a0)
 228:	cf91                	beqz	a5,244 <strlen+0x26>
 22a:	0505                	addi	a0,a0,1
 22c:	87aa                	mv	a5,a0
 22e:	4685                	li	a3,1
 230:	9e89                	subw	a3,a3,a0
 232:	00f6853b          	addw	a0,a3,a5
 236:	0785                	addi	a5,a5,1
 238:	fff7c703          	lbu	a4,-1(a5)
 23c:	fb7d                	bnez	a4,232 <strlen+0x14>
    ;
  return n;
}
 23e:	6422                	ld	s0,8(sp)
 240:	0141                	addi	sp,sp,16
 242:	8082                	ret
  for(n = 0; s[n]; n++)
 244:	4501                	li	a0,0
 246:	bfe5                	j	23e <strlen+0x20>

0000000000000248 <memset>:

void*
memset(void *dst, int c, uint n)
{
 248:	1141                	addi	sp,sp,-16
 24a:	e422                	sd	s0,8(sp)
 24c:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 24e:	ca19                	beqz	a2,264 <memset+0x1c>
 250:	87aa                	mv	a5,a0
 252:	1602                	slli	a2,a2,0x20
 254:	9201                	srli	a2,a2,0x20
 256:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 25a:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 25e:	0785                	addi	a5,a5,1
 260:	fee79de3          	bne	a5,a4,25a <memset+0x12>
  }
  return dst;
}
 264:	6422                	ld	s0,8(sp)
 266:	0141                	addi	sp,sp,16
 268:	8082                	ret

000000000000026a <strchr>:

char*
strchr(const char *s, char c)
{
 26a:	1141                	addi	sp,sp,-16
 26c:	e422                	sd	s0,8(sp)
 26e:	0800                	addi	s0,sp,16
  for(; *s; s++)
 270:	00054783          	lbu	a5,0(a0)
 274:	cb99                	beqz	a5,28a <strchr+0x20>
    if(*s == c)
 276:	00f58763          	beq	a1,a5,284 <strchr+0x1a>
  for(; *s; s++)
 27a:	0505                	addi	a0,a0,1
 27c:	00054783          	lbu	a5,0(a0)
 280:	fbfd                	bnez	a5,276 <strchr+0xc>
      return (char*)s;
  return 0;
 282:	4501                	li	a0,0
}
 284:	6422                	ld	s0,8(sp)
 286:	0141                	addi	sp,sp,16
 288:	8082                	ret
  return 0;
 28a:	4501                	li	a0,0
 28c:	bfe5                	j	284 <strchr+0x1a>

000000000000028e <gets>:

char*
gets(char *buf, int max)
{
 28e:	711d                	addi	sp,sp,-96
 290:	ec86                	sd	ra,88(sp)
 292:	e8a2                	sd	s0,80(sp)
 294:	e4a6                	sd	s1,72(sp)
 296:	e0ca                	sd	s2,64(sp)
 298:	fc4e                	sd	s3,56(sp)
 29a:	f852                	sd	s4,48(sp)
 29c:	f456                	sd	s5,40(sp)
 29e:	f05a                	sd	s6,32(sp)
 2a0:	ec5e                	sd	s7,24(sp)
 2a2:	e862                	sd	s8,16(sp)
 2a4:	1080                	addi	s0,sp,96
 2a6:	8baa                	mv	s7,a0
 2a8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2aa:	892a                	mv	s2,a0
 2ac:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2ae:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2b2:	4b29                	li	s6,10
 2b4:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2b6:	89a6                	mv	s3,s1
 2b8:	2485                	addiw	s1,s1,1
 2ba:	0344d763          	bge	s1,s4,2e8 <gets+0x5a>
    cc = read(0, &c, 1);
 2be:	4605                	li	a2,1
 2c0:	85d6                	mv	a1,s5
 2c2:	4501                	li	a0,0
 2c4:	00000097          	auipc	ra,0x0
 2c8:	1bc080e7          	jalr	444(ra) # 480 <read>
    if(cc < 1)
 2cc:	00a05e63          	blez	a0,2e8 <gets+0x5a>
    buf[i++] = c;
 2d0:	faf44783          	lbu	a5,-81(s0)
 2d4:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2d8:	01678763          	beq	a5,s6,2e6 <gets+0x58>
 2dc:	0905                	addi	s2,s2,1
 2de:	fd879ce3          	bne	a5,s8,2b6 <gets+0x28>
  for(i=0; i+1 < max; ){
 2e2:	89a6                	mv	s3,s1
 2e4:	a011                	j	2e8 <gets+0x5a>
 2e6:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2e8:	99de                	add	s3,s3,s7
 2ea:	00098023          	sb	zero,0(s3)
  return buf;
}
 2ee:	855e                	mv	a0,s7
 2f0:	60e6                	ld	ra,88(sp)
 2f2:	6446                	ld	s0,80(sp)
 2f4:	64a6                	ld	s1,72(sp)
 2f6:	6906                	ld	s2,64(sp)
 2f8:	79e2                	ld	s3,56(sp)
 2fa:	7a42                	ld	s4,48(sp)
 2fc:	7aa2                	ld	s5,40(sp)
 2fe:	7b02                	ld	s6,32(sp)
 300:	6be2                	ld	s7,24(sp)
 302:	6c42                	ld	s8,16(sp)
 304:	6125                	addi	sp,sp,96
 306:	8082                	ret

0000000000000308 <stat>:

int
stat(const char *n, struct stat *st)
{
 308:	1101                	addi	sp,sp,-32
 30a:	ec06                	sd	ra,24(sp)
 30c:	e822                	sd	s0,16(sp)
 30e:	e426                	sd	s1,8(sp)
 310:	e04a                	sd	s2,0(sp)
 312:	1000                	addi	s0,sp,32
 314:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 316:	4581                	li	a1,0
 318:	00000097          	auipc	ra,0x0
 31c:	19a080e7          	jalr	410(ra) # 4b2 <open>
  if(fd < 0)
 320:	02054563          	bltz	a0,34a <stat+0x42>
 324:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 326:	85ca                	mv	a1,s2
 328:	00000097          	auipc	ra,0x0
 32c:	194080e7          	jalr	404(ra) # 4bc <fstat>
 330:	892a                	mv	s2,a0
  close(fd);
 332:	8526                	mv	a0,s1
 334:	00000097          	auipc	ra,0x0
 338:	160080e7          	jalr	352(ra) # 494 <close>
  return r;
}
 33c:	854a                	mv	a0,s2
 33e:	60e2                	ld	ra,24(sp)
 340:	6442                	ld	s0,16(sp)
 342:	64a2                	ld	s1,8(sp)
 344:	6902                	ld	s2,0(sp)
 346:	6105                	addi	sp,sp,32
 348:	8082                	ret
    return -1;
 34a:	597d                	li	s2,-1
 34c:	bfc5                	j	33c <stat+0x34>

000000000000034e <atoi>:

int
atoi(const char *s)
{
 34e:	1141                	addi	sp,sp,-16
 350:	e422                	sd	s0,8(sp)
 352:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 354:	00054703          	lbu	a4,0(a0)
 358:	02d00793          	li	a5,45
  int neg = 1;
 35c:	4585                	li	a1,1
  if (*s == '-') {
 35e:	04f70363          	beq	a4,a5,3a4 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 362:	00054703          	lbu	a4,0(a0)
 366:	fd07079b          	addiw	a5,a4,-48
 36a:	0ff7f793          	zext.b	a5,a5
 36e:	46a5                	li	a3,9
 370:	02f6ed63          	bltu	a3,a5,3aa <atoi+0x5c>
  n = 0;
 374:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 376:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 378:	0505                	addi	a0,a0,1
 37a:	0026979b          	slliw	a5,a3,0x2
 37e:	9fb5                	addw	a5,a5,a3
 380:	0017979b          	slliw	a5,a5,0x1
 384:	9fb9                	addw	a5,a5,a4
 386:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 38a:	00054703          	lbu	a4,0(a0)
 38e:	fd07079b          	addiw	a5,a4,-48
 392:	0ff7f793          	zext.b	a5,a5
 396:	fef671e3          	bgeu	a2,a5,378 <atoi+0x2a>
  return n * neg;
}
 39a:	02d5853b          	mulw	a0,a1,a3
 39e:	6422                	ld	s0,8(sp)
 3a0:	0141                	addi	sp,sp,16
 3a2:	8082                	ret
    s++;
 3a4:	0505                	addi	a0,a0,1
    neg = -1;
 3a6:	55fd                	li	a1,-1
 3a8:	bf6d                	j	362 <atoi+0x14>
  n = 0;
 3aa:	4681                	li	a3,0
 3ac:	b7fd                	j	39a <atoi+0x4c>

00000000000003ae <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3ae:	1141                	addi	sp,sp,-16
 3b0:	e422                	sd	s0,8(sp)
 3b2:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3b4:	02b57463          	bgeu	a0,a1,3dc <memmove+0x2e>
    while(n-- > 0)
 3b8:	00c05f63          	blez	a2,3d6 <memmove+0x28>
 3bc:	1602                	slli	a2,a2,0x20
 3be:	9201                	srli	a2,a2,0x20
 3c0:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3c4:	872a                	mv	a4,a0
      *dst++ = *src++;
 3c6:	0585                	addi	a1,a1,1
 3c8:	0705                	addi	a4,a4,1
 3ca:	fff5c683          	lbu	a3,-1(a1)
 3ce:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3d2:	fee79ae3          	bne	a5,a4,3c6 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3d6:	6422                	ld	s0,8(sp)
 3d8:	0141                	addi	sp,sp,16
 3da:	8082                	ret
    dst += n;
 3dc:	00c50733          	add	a4,a0,a2
    src += n;
 3e0:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3e2:	fec05ae3          	blez	a2,3d6 <memmove+0x28>
 3e6:	fff6079b          	addiw	a5,a2,-1
 3ea:	1782                	slli	a5,a5,0x20
 3ec:	9381                	srli	a5,a5,0x20
 3ee:	fff7c793          	not	a5,a5
 3f2:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3f4:	15fd                	addi	a1,a1,-1
 3f6:	177d                	addi	a4,a4,-1
 3f8:	0005c683          	lbu	a3,0(a1)
 3fc:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 400:	fee79ae3          	bne	a5,a4,3f4 <memmove+0x46>
 404:	bfc9                	j	3d6 <memmove+0x28>

0000000000000406 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 406:	1141                	addi	sp,sp,-16
 408:	e422                	sd	s0,8(sp)
 40a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 40c:	ca05                	beqz	a2,43c <memcmp+0x36>
 40e:	fff6069b          	addiw	a3,a2,-1
 412:	1682                	slli	a3,a3,0x20
 414:	9281                	srli	a3,a3,0x20
 416:	0685                	addi	a3,a3,1
 418:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 41a:	00054783          	lbu	a5,0(a0)
 41e:	0005c703          	lbu	a4,0(a1)
 422:	00e79863          	bne	a5,a4,432 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 426:	0505                	addi	a0,a0,1
    p2++;
 428:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 42a:	fed518e3          	bne	a0,a3,41a <memcmp+0x14>
  }
  return 0;
 42e:	4501                	li	a0,0
 430:	a019                	j	436 <memcmp+0x30>
      return *p1 - *p2;
 432:	40e7853b          	subw	a0,a5,a4
}
 436:	6422                	ld	s0,8(sp)
 438:	0141                	addi	sp,sp,16
 43a:	8082                	ret
  return 0;
 43c:	4501                	li	a0,0
 43e:	bfe5                	j	436 <memcmp+0x30>

0000000000000440 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 440:	1141                	addi	sp,sp,-16
 442:	e406                	sd	ra,8(sp)
 444:	e022                	sd	s0,0(sp)
 446:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 448:	00000097          	auipc	ra,0x0
 44c:	f66080e7          	jalr	-154(ra) # 3ae <memmove>
}
 450:	60a2                	ld	ra,8(sp)
 452:	6402                	ld	s0,0(sp)
 454:	0141                	addi	sp,sp,16
 456:	8082                	ret

0000000000000458 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 458:	1f500893          	li	a7,501
 ecall
 45c:	00000073          	ecall
 ret
 460:	8082                	ret

0000000000000462 <exit>:
.global exit
exit:
 li a7, SYS_exit
 462:	05d00893          	li	a7,93
 ecall
 466:	00000073          	ecall
 ret
 46a:	8082                	ret

000000000000046c <wait>:
.global wait
wait:
 li a7, SYS_wait
 46c:	1f600893          	li	a7,502
 ecall
 470:	00000073          	ecall
 ret
 474:	8082                	ret

0000000000000476 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 476:	03b00893          	li	a7,59
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <read>:
.global read
read:
 li a7, SYS_read
 480:	03f00893          	li	a7,63
 ecall
 484:	00000073          	ecall
 ret
 488:	8082                	ret

000000000000048a <write>:
.global write
write:
 li a7, SYS_write
 48a:	04000893          	li	a7,64
 ecall
 48e:	00000073          	ecall
 ret
 492:	8082                	ret

0000000000000494 <close>:
.global close
close:
 li a7, SYS_close
 494:	03900893          	li	a7,57
 ecall
 498:	00000073          	ecall
 ret
 49c:	8082                	ret

000000000000049e <kill>:
.global kill
kill:
 li a7, SYS_kill
 49e:	1f700893          	li	a7,503
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4a8:	0dd00893          	li	a7,221
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <open>:
.global open
open:
 li a7, SYS_open
 4b2:	1fb00893          	li	a7,507
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4bc:	05000893          	li	a7,80
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4c6:	1fc00893          	li	a7,508
 ecall
 4ca:	00000073          	ecall
 ret
 4ce:	8082                	ret

00000000000004d0 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4d0:	03100893          	li	a7,49
 ecall
 4d4:	00000073          	ecall
 ret
 4d8:	8082                	ret

00000000000004da <dup>:
.global dup
dup:
 li a7, SYS_dup
 4da:	48dd                	li	a7,23
 ecall
 4dc:	00000073          	ecall
 ret
 4e0:	8082                	ret

00000000000004e2 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4e2:	02100893          	li	a7,33
 ecall
 4e6:	00000073          	ecall
 ret
 4ea:	8082                	ret

00000000000004ec <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4ec:	0ac00893          	li	a7,172
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4f6:	1f800893          	li	a7,504
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 500:	1f900893          	li	a7,505
 ecall
 504:	00000073          	ecall
 ret
 508:	8082                	ret

000000000000050a <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 50a:	1fa00893          	li	a7,506
 ecall
 50e:	00000073          	ecall
 ret
 512:	8082                	ret

0000000000000514 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 514:	20000893          	li	a7,512
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <dev>:
.global dev
dev:
 li a7, SYS_dev
 51e:	20100893          	li	a7,513
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 528:	20200893          	li	a7,514
 ecall
 52c:	00000073          	ecall
 ret
 530:	8082                	ret

0000000000000532 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 532:	48c5                	li	a7,17
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <remove>:
.global remove
remove:
 li a7, SYS_remove
 53a:	1fd00893          	li	a7,509
 ecall
 53e:	00000073          	ecall
 ret
 542:	8082                	ret

0000000000000544 <trace>:
.global trace
trace:
 li a7, SYS_trace
 544:	1fe00893          	li	a7,510
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 54e:	1ff00893          	li	a7,511
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <rename>:
.global rename
rename:
 li a7, SYS_rename
 558:	20300893          	li	a7,515
 ecall
 55c:	00000073          	ecall
 ret
 560:	8082                	ret

0000000000000562 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 562:	0d200893          	li	a7,210
 ecall
 566:	00000073          	ecall
 ret
 56a:	8082                	ret

000000000000056c <times>:
.global times
times:
 li a7, SYS_times
 56c:	09900893          	li	a7,153
 ecall
 570:	00000073          	ecall
 ret
 574:	8082                	ret

0000000000000576 <uname>:
.global uname
uname:
 li a7, SYS_uname
 576:	0a000893          	li	a7,160
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 580:	19000893          	li	a7,400
 ecall
 584:	00000073          	ecall
 ret
 588:	8082                	ret

000000000000058a <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 58a:	19100893          	li	a7,401
 ecall
 58e:	00000073          	ecall
 ret
 592:	8082                	ret

0000000000000594 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 594:	19200893          	li	a7,402
 ecall
 598:	00000073          	ecall
 ret
 59c:	8082                	ret

000000000000059e <mount>:
.global mount
mount:
 li a7, SYS_mount
 59e:	02800893          	li	a7,40
 ecall
 5a2:	00000073          	ecall
 ret
 5a6:	8082                	ret

00000000000005a8 <umount2>:
.global umount2
umount2:
 li a7, SYS_umount2
 5a8:	02700893          	li	a7,39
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
 5c8:	ec6080e7          	jalr	-314(ra) # 48a <write>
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
 5dc:	f04a                	sd	s2,32(sp)
 5de:	ec4e                	sd	s3,24(sp)
 5e0:	0080                	addi	s0,sp,64
 5e2:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5e4:	c299                	beqz	a3,5ea <printint+0x16>
 5e6:	0805c863          	bltz	a1,676 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5ea:	2581                	sext.w	a1,a1
  neg = 0;
 5ec:	4881                	li	a7,0
  }

  i = 0;
 5ee:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5f2:	86ce                	mv	a3,s3
  i = 0;
 5f4:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5f6:	2601                	sext.w	a2,a2
 5f8:	00000517          	auipc	a0,0x0
 5fc:	4f850513          	addi	a0,a0,1272 # af0 <digits>
 600:	883a                	mv	a6,a4
 602:	2705                	addiw	a4,a4,1
 604:	02c5f7bb          	remuw	a5,a1,a2
 608:	1782                	slli	a5,a5,0x20
 60a:	9381                	srli	a5,a5,0x20
 60c:	97aa                	add	a5,a5,a0
 60e:	0007c783          	lbu	a5,0(a5)
 612:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 616:	0005879b          	sext.w	a5,a1
 61a:	02c5d5bb          	divuw	a1,a1,a2
 61e:	0685                	addi	a3,a3,1
 620:	fec7f0e3          	bgeu	a5,a2,600 <printint+0x2c>
  if(neg)
 624:	00088c63          	beqz	a7,63c <printint+0x68>
    buf[i++] = '-';
 628:	fd070793          	addi	a5,a4,-48
 62c:	00878733          	add	a4,a5,s0
 630:	02d00793          	li	a5,45
 634:	fef70823          	sb	a5,-16(a4)
 638:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 63c:	02e05663          	blez	a4,668 <printint+0x94>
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
}
 668:	70e2                	ld	ra,56(sp)
 66a:	7442                	ld	s0,48(sp)
 66c:	74a2                	ld	s1,40(sp)
 66e:	7902                	ld	s2,32(sp)
 670:	69e2                	ld	s3,24(sp)
 672:	6121                	addi	sp,sp,64
 674:	8082                	ret
    x = -xx;
 676:	40b005bb          	negw	a1,a1
    neg = 1;
 67a:	4885                	li	a7,1
    x = -xx;
 67c:	bf8d                	j	5ee <printint+0x1a>

000000000000067e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 67e:	7119                	addi	sp,sp,-128
 680:	fc86                	sd	ra,120(sp)
 682:	f8a2                	sd	s0,112(sp)
 684:	f4a6                	sd	s1,104(sp)
 686:	f0ca                	sd	s2,96(sp)
 688:	ecce                	sd	s3,88(sp)
 68a:	e8d2                	sd	s4,80(sp)
 68c:	e4d6                	sd	s5,72(sp)
 68e:	e0da                	sd	s6,64(sp)
 690:	fc5e                	sd	s7,56(sp)
 692:	f862                	sd	s8,48(sp)
 694:	f466                	sd	s9,40(sp)
 696:	f06a                	sd	s10,32(sp)
 698:	ec6e                	sd	s11,24(sp)
 69a:	0100                	addi	s0,sp,128
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 69c:	0005c903          	lbu	s2,0(a1)
 6a0:	18090f63          	beqz	s2,83e <vprintf+0x1c0>
 6a4:	8aaa                	mv	s5,a0
 6a6:	8b32                	mv	s6,a2
 6a8:	00158493          	addi	s1,a1,1
  state = 0;
 6ac:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 6ae:	02500a13          	li	s4,37
 6b2:	4c55                	li	s8,21
 6b4:	00000c97          	auipc	s9,0x0
 6b8:	3e4c8c93          	addi	s9,s9,996 # a98 <malloc+0x156>
        printptr(fd, va_arg(ap, uint64));
      } else if(c == 's'){
        s = va_arg(ap, char*);
        if(s == 0)
          s = "(null)";
        while(*s != 0){
 6bc:	02800d93          	li	s11,40
  putc(fd, 'x');
 6c0:	4d41                	li	s10,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6c2:	00000b97          	auipc	s7,0x0
 6c6:	42eb8b93          	addi	s7,s7,1070 # af0 <digits>
 6ca:	a839                	j	6e8 <vprintf+0x6a>
        putc(fd, c);
 6cc:	85ca                	mv	a1,s2
 6ce:	8556                	mv	a0,s5
 6d0:	00000097          	auipc	ra,0x0
 6d4:	ee2080e7          	jalr	-286(ra) # 5b2 <putc>
 6d8:	a019                	j	6de <vprintf+0x60>
    } else if(state == '%'){
 6da:	01498d63          	beq	s3,s4,6f4 <vprintf+0x76>
  for(i = 0; fmt[i]; i++){
 6de:	0485                	addi	s1,s1,1
 6e0:	fff4c903          	lbu	s2,-1(s1)
 6e4:	14090d63          	beqz	s2,83e <vprintf+0x1c0>
    if(state == 0){
 6e8:	fe0999e3          	bnez	s3,6da <vprintf+0x5c>
      if(c == '%'){
 6ec:	ff4910e3          	bne	s2,s4,6cc <vprintf+0x4e>
        state = '%';
 6f0:	89d2                	mv	s3,s4
 6f2:	b7f5                	j	6de <vprintf+0x60>
      if(c == 'd'){
 6f4:	11490c63          	beq	s2,s4,80c <vprintf+0x18e>
 6f8:	f9d9079b          	addiw	a5,s2,-99
 6fc:	0ff7f793          	zext.b	a5,a5
 700:	10fc6e63          	bltu	s8,a5,81c <vprintf+0x19e>
 704:	f9d9079b          	addiw	a5,s2,-99
 708:	0ff7f713          	zext.b	a4,a5
 70c:	10ec6863          	bltu	s8,a4,81c <vprintf+0x19e>
 710:	00271793          	slli	a5,a4,0x2
 714:	97e6                	add	a5,a5,s9
 716:	439c                	lw	a5,0(a5)
 718:	97e6                	add	a5,a5,s9
 71a:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 71c:	008b0913          	addi	s2,s6,8
 720:	4685                	li	a3,1
 722:	4629                	li	a2,10
 724:	000b2583          	lw	a1,0(s6)
 728:	8556                	mv	a0,s5
 72a:	00000097          	auipc	ra,0x0
 72e:	eaa080e7          	jalr	-342(ra) # 5d4 <printint>
 732:	8b4a                	mv	s6,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 734:	4981                	li	s3,0
 736:	b765                	j	6de <vprintf+0x60>
        printint(fd, va_arg(ap, uint64), 10, 0);
 738:	008b0913          	addi	s2,s6,8
 73c:	4681                	li	a3,0
 73e:	4629                	li	a2,10
 740:	000b2583          	lw	a1,0(s6)
 744:	8556                	mv	a0,s5
 746:	00000097          	auipc	ra,0x0
 74a:	e8e080e7          	jalr	-370(ra) # 5d4 <printint>
 74e:	8b4a                	mv	s6,s2
      state = 0;
 750:	4981                	li	s3,0
 752:	b771                	j	6de <vprintf+0x60>
        printint(fd, va_arg(ap, int), 16, 0);
 754:	008b0913          	addi	s2,s6,8
 758:	4681                	li	a3,0
 75a:	866a                	mv	a2,s10
 75c:	000b2583          	lw	a1,0(s6)
 760:	8556                	mv	a0,s5
 762:	00000097          	auipc	ra,0x0
 766:	e72080e7          	jalr	-398(ra) # 5d4 <printint>
 76a:	8b4a                	mv	s6,s2
      state = 0;
 76c:	4981                	li	s3,0
 76e:	bf85                	j	6de <vprintf+0x60>
        printptr(fd, va_arg(ap, uint64));
 770:	008b0793          	addi	a5,s6,8
 774:	f8f43423          	sd	a5,-120(s0)
 778:	000b3983          	ld	s3,0(s6)
  putc(fd, '0');
 77c:	03000593          	li	a1,48
 780:	8556                	mv	a0,s5
 782:	00000097          	auipc	ra,0x0
 786:	e30080e7          	jalr	-464(ra) # 5b2 <putc>
  putc(fd, 'x');
 78a:	07800593          	li	a1,120
 78e:	8556                	mv	a0,s5
 790:	00000097          	auipc	ra,0x0
 794:	e22080e7          	jalr	-478(ra) # 5b2 <putc>
 798:	896a                	mv	s2,s10
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 79a:	03c9d793          	srli	a5,s3,0x3c
 79e:	97de                	add	a5,a5,s7
 7a0:	0007c583          	lbu	a1,0(a5)
 7a4:	8556                	mv	a0,s5
 7a6:	00000097          	auipc	ra,0x0
 7aa:	e0c080e7          	jalr	-500(ra) # 5b2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7ae:	0992                	slli	s3,s3,0x4
 7b0:	397d                	addiw	s2,s2,-1
 7b2:	fe0914e3          	bnez	s2,79a <vprintf+0x11c>
        printptr(fd, va_arg(ap, uint64));
 7b6:	f8843b03          	ld	s6,-120(s0)
      state = 0;
 7ba:	4981                	li	s3,0
 7bc:	b70d                	j	6de <vprintf+0x60>
        s = va_arg(ap, char*);
 7be:	008b0913          	addi	s2,s6,8
 7c2:	000b3983          	ld	s3,0(s6)
        if(s == 0)
 7c6:	02098163          	beqz	s3,7e8 <vprintf+0x16a>
        while(*s != 0){
 7ca:	0009c583          	lbu	a1,0(s3)
 7ce:	c5ad                	beqz	a1,838 <vprintf+0x1ba>
          putc(fd, *s);
 7d0:	8556                	mv	a0,s5
 7d2:	00000097          	auipc	ra,0x0
 7d6:	de0080e7          	jalr	-544(ra) # 5b2 <putc>
          s++;
 7da:	0985                	addi	s3,s3,1
        while(*s != 0){
 7dc:	0009c583          	lbu	a1,0(s3)
 7e0:	f9e5                	bnez	a1,7d0 <vprintf+0x152>
        s = va_arg(ap, char*);
 7e2:	8b4a                	mv	s6,s2
      state = 0;
 7e4:	4981                	li	s3,0
 7e6:	bde5                	j	6de <vprintf+0x60>
          s = "(null)";
 7e8:	00000997          	auipc	s3,0x0
 7ec:	2a898993          	addi	s3,s3,680 # a90 <malloc+0x14e>
        while(*s != 0){
 7f0:	85ee                	mv	a1,s11
 7f2:	bff9                	j	7d0 <vprintf+0x152>
        putc(fd, va_arg(ap, uint));
 7f4:	008b0913          	addi	s2,s6,8
 7f8:	000b4583          	lbu	a1,0(s6)
 7fc:	8556                	mv	a0,s5
 7fe:	00000097          	auipc	ra,0x0
 802:	db4080e7          	jalr	-588(ra) # 5b2 <putc>
 806:	8b4a                	mv	s6,s2
      state = 0;
 808:	4981                	li	s3,0
 80a:	bdd1                	j	6de <vprintf+0x60>
        putc(fd, c);
 80c:	85d2                	mv	a1,s4
 80e:	8556                	mv	a0,s5
 810:	00000097          	auipc	ra,0x0
 814:	da2080e7          	jalr	-606(ra) # 5b2 <putc>
      state = 0;
 818:	4981                	li	s3,0
 81a:	b5d1                	j	6de <vprintf+0x60>
        putc(fd, '%');
 81c:	85d2                	mv	a1,s4
 81e:	8556                	mv	a0,s5
 820:	00000097          	auipc	ra,0x0
 824:	d92080e7          	jalr	-622(ra) # 5b2 <putc>
        putc(fd, c);
 828:	85ca                	mv	a1,s2
 82a:	8556                	mv	a0,s5
 82c:	00000097          	auipc	ra,0x0
 830:	d86080e7          	jalr	-634(ra) # 5b2 <putc>
      state = 0;
 834:	4981                	li	s3,0
 836:	b565                	j	6de <vprintf+0x60>
        s = va_arg(ap, char*);
 838:	8b4a                	mv	s6,s2
      state = 0;
 83a:	4981                	li	s3,0
 83c:	b54d                	j	6de <vprintf+0x60>
    }
  }
}
 83e:	70e6                	ld	ra,120(sp)
 840:	7446                	ld	s0,112(sp)
 842:	74a6                	ld	s1,104(sp)
 844:	7906                	ld	s2,96(sp)
 846:	69e6                	ld	s3,88(sp)
 848:	6a46                	ld	s4,80(sp)
 84a:	6aa6                	ld	s5,72(sp)
 84c:	6b06                	ld	s6,64(sp)
 84e:	7be2                	ld	s7,56(sp)
 850:	7c42                	ld	s8,48(sp)
 852:	7ca2                	ld	s9,40(sp)
 854:	7d02                	ld	s10,32(sp)
 856:	6de2                	ld	s11,24(sp)
 858:	6109                	addi	sp,sp,128
 85a:	8082                	ret

000000000000085c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 85c:	715d                	addi	sp,sp,-80
 85e:	ec06                	sd	ra,24(sp)
 860:	e822                	sd	s0,16(sp)
 862:	1000                	addi	s0,sp,32
 864:	e010                	sd	a2,0(s0)
 866:	e414                	sd	a3,8(s0)
 868:	e818                	sd	a4,16(s0)
 86a:	ec1c                	sd	a5,24(s0)
 86c:	03043023          	sd	a6,32(s0)
 870:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 874:	8622                	mv	a2,s0
 876:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 87a:	00000097          	auipc	ra,0x0
 87e:	e04080e7          	jalr	-508(ra) # 67e <vprintf>
}
 882:	60e2                	ld	ra,24(sp)
 884:	6442                	ld	s0,16(sp)
 886:	6161                	addi	sp,sp,80
 888:	8082                	ret

000000000000088a <printf>:

void
printf(const char *fmt, ...)
{
 88a:	711d                	addi	sp,sp,-96
 88c:	ec06                	sd	ra,24(sp)
 88e:	e822                	sd	s0,16(sp)
 890:	1000                	addi	s0,sp,32
 892:	e40c                	sd	a1,8(s0)
 894:	e810                	sd	a2,16(s0)
 896:	ec14                	sd	a3,24(s0)
 898:	f018                	sd	a4,32(s0)
 89a:	f41c                	sd	a5,40(s0)
 89c:	03043823          	sd	a6,48(s0)
 8a0:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8a4:	00840613          	addi	a2,s0,8
 8a8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8ac:	85aa                	mv	a1,a0
 8ae:	4505                	li	a0,1
 8b0:	00000097          	auipc	ra,0x0
 8b4:	dce080e7          	jalr	-562(ra) # 67e <vprintf>
}
 8b8:	60e2                	ld	ra,24(sp)
 8ba:	6442                	ld	s0,16(sp)
 8bc:	6125                	addi	sp,sp,96
 8be:	8082                	ret

00000000000008c0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8c0:	1141                	addi	sp,sp,-16
 8c2:	e422                	sd	s0,8(sp)
 8c4:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8c6:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8ca:	00000797          	auipc	a5,0x0
 8ce:	43e7b783          	ld	a5,1086(a5) # d08 <freep>
 8d2:	a02d                	j	8fc <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8d4:	4618                	lw	a4,8(a2)
 8d6:	9f2d                	addw	a4,a4,a1
 8d8:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8dc:	6398                	ld	a4,0(a5)
 8de:	6310                	ld	a2,0(a4)
 8e0:	a83d                	j	91e <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8e2:	ff852703          	lw	a4,-8(a0)
 8e6:	9f31                	addw	a4,a4,a2
 8e8:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8ea:	ff053683          	ld	a3,-16(a0)
 8ee:	a091                	j	932 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8f0:	6398                	ld	a4,0(a5)
 8f2:	00e7e463          	bltu	a5,a4,8fa <free+0x3a>
 8f6:	00e6ea63          	bltu	a3,a4,90a <free+0x4a>
{
 8fa:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8fc:	fed7fae3          	bgeu	a5,a3,8f0 <free+0x30>
 900:	6398                	ld	a4,0(a5)
 902:	00e6e463          	bltu	a3,a4,90a <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 906:	fee7eae3          	bltu	a5,a4,8fa <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 90a:	ff852583          	lw	a1,-8(a0)
 90e:	6390                	ld	a2,0(a5)
 910:	02059813          	slli	a6,a1,0x20
 914:	01c85713          	srli	a4,a6,0x1c
 918:	9736                	add	a4,a4,a3
 91a:	fae60de3          	beq	a2,a4,8d4 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 91e:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 922:	4790                	lw	a2,8(a5)
 924:	02061593          	slli	a1,a2,0x20
 928:	01c5d713          	srli	a4,a1,0x1c
 92c:	973e                	add	a4,a4,a5
 92e:	fae68ae3          	beq	a3,a4,8e2 <free+0x22>
    p->s.ptr = bp->s.ptr;
 932:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 934:	00000717          	auipc	a4,0x0
 938:	3cf73a23          	sd	a5,980(a4) # d08 <freep>
}
 93c:	6422                	ld	s0,8(sp)
 93e:	0141                	addi	sp,sp,16
 940:	8082                	ret

0000000000000942 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 942:	7139                	addi	sp,sp,-64
 944:	fc06                	sd	ra,56(sp)
 946:	f822                	sd	s0,48(sp)
 948:	f426                	sd	s1,40(sp)
 94a:	f04a                	sd	s2,32(sp)
 94c:	ec4e                	sd	s3,24(sp)
 94e:	e852                	sd	s4,16(sp)
 950:	e456                	sd	s5,8(sp)
 952:	e05a                	sd	s6,0(sp)
 954:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 956:	02051493          	slli	s1,a0,0x20
 95a:	9081                	srli	s1,s1,0x20
 95c:	04bd                	addi	s1,s1,15
 95e:	8091                	srli	s1,s1,0x4
 960:	00148a1b          	addiw	s4,s1,1
 964:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 966:	00000517          	auipc	a0,0x0
 96a:	3a253503          	ld	a0,930(a0) # d08 <freep>
 96e:	c515                	beqz	a0,99a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 970:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 972:	4798                	lw	a4,8(a5)
 974:	04977163          	bgeu	a4,s1,9b6 <malloc+0x74>
 978:	89d2                	mv	s3,s4
 97a:	000a071b          	sext.w	a4,s4
 97e:	6685                	lui	a3,0x1
 980:	00d77363          	bgeu	a4,a3,986 <malloc+0x44>
 984:	6985                	lui	s3,0x1
 986:	00098b1b          	sext.w	s6,s3
  p = sbrk(nu * sizeof(Header));
 98a:	0049999b          	slliw	s3,s3,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 98e:	00000917          	auipc	s2,0x0
 992:	37a90913          	addi	s2,s2,890 # d08 <freep>
  if(p == (char*)-1)
 996:	5afd                	li	s5,-1
 998:	a8a5                	j	a10 <malloc+0xce>
    base.s.ptr = freep = prevp = &base;
 99a:	00000797          	auipc	a5,0x0
 99e:	36e78793          	addi	a5,a5,878 # d08 <freep>
 9a2:	00000717          	auipc	a4,0x0
 9a6:	36e70713          	addi	a4,a4,878 # d10 <base>
 9aa:	e398                	sd	a4,0(a5)
 9ac:	e798                	sd	a4,8(a5)
    base.s.size = 0;
 9ae:	0007a823          	sw	zero,16(a5)
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9b2:	87ba                	mv	a5,a4
 9b4:	b7d1                	j	978 <malloc+0x36>
      if(p->s.size == nunits)
 9b6:	02e48c63          	beq	s1,a4,9ee <malloc+0xac>
        p->s.size -= nunits;
 9ba:	4147073b          	subw	a4,a4,s4
 9be:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9c0:	02071693          	slli	a3,a4,0x20
 9c4:	01c6d713          	srli	a4,a3,0x1c
 9c8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ca:	0147a423          	sw	s4,8(a5)
      freep = prevp;
 9ce:	00000717          	auipc	a4,0x0
 9d2:	32a73d23          	sd	a0,826(a4) # d08 <freep>
      return (void*)(p + 1);
 9d6:	01078513          	addi	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 9da:	70e2                	ld	ra,56(sp)
 9dc:	7442                	ld	s0,48(sp)
 9de:	74a2                	ld	s1,40(sp)
 9e0:	7902                	ld	s2,32(sp)
 9e2:	69e2                	ld	s3,24(sp)
 9e4:	6a42                	ld	s4,16(sp)
 9e6:	6aa2                	ld	s5,8(sp)
 9e8:	6b02                	ld	s6,0(sp)
 9ea:	6121                	addi	sp,sp,64
 9ec:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 9ee:	6398                	ld	a4,0(a5)
 9f0:	e118                	sd	a4,0(a0)
 9f2:	bff1                	j	9ce <malloc+0x8c>
  hp->s.size = nu;
 9f4:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9f8:	0541                	addi	a0,a0,16
 9fa:	00000097          	auipc	ra,0x0
 9fe:	ec6080e7          	jalr	-314(ra) # 8c0 <free>
  return freep;
 a02:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 a06:	d971                	beqz	a0,9da <malloc+0x98>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a08:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a0a:	4798                	lw	a4,8(a5)
 a0c:	fa9775e3          	bgeu	a4,s1,9b6 <malloc+0x74>
    if(p == freep)
 a10:	00093703          	ld	a4,0(s2)
 a14:	853e                	mv	a0,a5
 a16:	fef719e3          	bne	a4,a5,a08 <malloc+0xc6>
  p = sbrk(nu * sizeof(Header));
 a1a:	854e                	mv	a0,s3
 a1c:	00000097          	auipc	ra,0x0
 a20:	ada080e7          	jalr	-1318(ra) # 4f6 <sbrk>
  if(p == (char*)-1)
 a24:	fd5518e3          	bne	a0,s5,9f4 <malloc+0xb2>
        return 0;
 a28:	4501                	li	a0,0
 a2a:	bf45                	j	9da <malloc+0x98>
