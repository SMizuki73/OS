
xv6-user/_ls:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <fmtname>:
#include "kernel/include/stat.h"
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
  static char buf[STAT_MAX_NAME+1];
  int len = strlen(name);
   e:	00000097          	auipc	ra,0x0
  12:	254080e7          	jalr	596(ra) # 262 <strlen>
  16:	0005049b          	sext.w	s1,a0

  // Return blank-padded name.
  if(len >= STAT_MAX_NAME)
  1a:	47fd                	li	a5,31
  1c:	0097d963          	bge	a5,s1,2e <fmtname+0x2e>
    return name;
  memmove(buf, name, len);
  memset(buf + len, ' ', STAT_MAX_NAME - len);
  buf[STAT_MAX_NAME] = '\0';
  return buf;
}
  20:	854a                	mv	a0,s2
  22:	70a2                	ld	ra,40(sp)
  24:	7402                	ld	s0,32(sp)
  26:	64e2                	ld	s1,24(sp)
  28:	6942                	ld	s2,16(sp)
  2a:	6145                	addi	sp,sp,48
  2c:	8082                	ret
  2e:	e44e                	sd	s3,8(sp)
  memmove(buf, name, len);
  30:	00001997          	auipc	s3,0x1
  34:	f4898993          	addi	s3,s3,-184 # f78 <buf.0>
  38:	8626                	mv	a2,s1
  3a:	85ca                	mv	a1,s2
  3c:	854e                	mv	a0,s3
  3e:	00000097          	auipc	ra,0x0
  42:	3b4080e7          	jalr	948(ra) # 3f2 <memmove>
  memset(buf + len, ' ', STAT_MAX_NAME - len);
  46:	02000613          	li	a2,32
  4a:	9e05                	subw	a2,a2,s1
  4c:	02000593          	li	a1,32
  50:	00998533          	add	a0,s3,s1
  54:	00000097          	auipc	ra,0x0
  58:	238080e7          	jalr	568(ra) # 28c <memset>
  buf[STAT_MAX_NAME] = '\0';
  5c:	02098023          	sb	zero,32(s3)
  return buf;
  60:	894e                	mv	s2,s3
  62:	69a2                	ld	s3,8(sp)
  64:	bf75                	j	20 <fmtname+0x20>

0000000000000066 <ls>:

void
ls(char *path)
{
  66:	7119                	addi	sp,sp,-128
  68:	fc86                	sd	ra,120(sp)
  6a:	f8a2                	sd	s0,112(sp)
  6c:	f0ca                	sd	s2,96(sp)
  6e:	0100                	addi	s0,sp,128
  70:	892a                	mv	s2,a0
  int fd;
  struct stat st;
  char *types[] = {
  72:	f8043023          	sd	zero,-128(s0)
  76:	00001797          	auipc	a5,0x1
  7a:	9a278793          	addi	a5,a5,-1630 # a18 <malloc+0x108>
  7e:	f8f43423          	sd	a5,-120(s0)
  82:	00001797          	auipc	a5,0x1
  86:	9a678793          	addi	a5,a5,-1626 # a28 <malloc+0x118>
  8a:	f8f43823          	sd	a5,-112(s0)
    [T_DIR]   "DIR ",
    [T_FILE]  "FILE",
  };

  if((fd = open(path, 0)) < 0){
  8e:	4581                	li	a1,0
  90:	00000097          	auipc	ra,0x0
  94:	458080e7          	jalr	1112(ra) # 4e8 <open>
  98:	02054b63          	bltz	a0,ce <ls+0x68>
  9c:	f4a6                	sd	s1,104(sp)
  9e:	84aa                	mv	s1,a0
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if(fstat(fd, &st) < 0){
  a0:	f9840593          	addi	a1,s0,-104
  a4:	00000097          	auipc	ra,0x0
  a8:	44c080e7          	jalr	1100(ra) # 4f0 <fstat>
  ac:	02054c63          	bltz	a0,e4 <ls+0x7e>
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  if (st.type == T_DIR){
  b0:	fc041703          	lh	a4,-64(s0)
  b4:	4785                	li	a5,1
  b6:	0af71263          	bne	a4,a5,15a <ls+0xf4>
  ba:	ecce                	sd	s3,88(sp)
  bc:	e8d2                	sd	s4,80(sp)
    while(readdir(fd, &st) == 1){
  be:	f9840913          	addi	s2,s0,-104
  c2:	4985                	li	s3,1
      printf("%s %s\t%d\n", fmtname(st.name), types[st.type], st.size);
  c4:	00001a17          	auipc	s4,0x1
  c8:	99ca0a13          	addi	s4,s4,-1636 # a60 <malloc+0x150>
  cc:	a095                	j	130 <ls+0xca>
    fprintf(2, "ls: cannot open %s\n", path);
  ce:	864a                	mv	a2,s2
  d0:	00001597          	auipc	a1,0x1
  d4:	96058593          	addi	a1,a1,-1696 # a30 <malloc+0x120>
  d8:	4509                	li	a0,2
  da:	00000097          	auipc	ra,0x0
  de:	750080e7          	jalr	1872(ra) # 82a <fprintf>
    return;
  e2:	a0bd                	j	150 <ls+0xea>
    fprintf(2, "ls: cannot stat %s\n", path);
  e4:	864a                	mv	a2,s2
  e6:	00001597          	auipc	a1,0x1
  ea:	96258593          	addi	a1,a1,-1694 # a48 <malloc+0x138>
  ee:	4509                	li	a0,2
  f0:	00000097          	auipc	ra,0x0
  f4:	73a080e7          	jalr	1850(ra) # 82a <fprintf>
    close(fd);
  f8:	8526                	mv	a0,s1
  fa:	00000097          	auipc	ra,0x0
  fe:	3d6080e7          	jalr	982(ra) # 4d0 <close>
    return;
 102:	74a6                	ld	s1,104(sp)
 104:	a0b1                	j	150 <ls+0xea>
      printf("%s %s\t%d\n", fmtname(st.name), types[st.type], st.size);
 106:	854a                	mv	a0,s2
 108:	00000097          	auipc	ra,0x0
 10c:	ef8080e7          	jalr	-264(ra) # 0 <fmtname>
 110:	85aa                	mv	a1,a0
 112:	fc041783          	lh	a5,-64(s0)
 116:	078e                	slli	a5,a5,0x3
 118:	fd078793          	addi	a5,a5,-48
 11c:	97a2                	add	a5,a5,s0
 11e:	fc843683          	ld	a3,-56(s0)
 122:	fb07b603          	ld	a2,-80(a5)
 126:	8552                	mv	a0,s4
 128:	00000097          	auipc	ra,0x0
 12c:	730080e7          	jalr	1840(ra) # 858 <printf>
    while(readdir(fd, &st) == 1){
 130:	85ca                	mv	a1,s2
 132:	8526                	mv	a0,s1
 134:	00000097          	auipc	ra,0x0
 138:	40e080e7          	jalr	1038(ra) # 542 <readdir>
 13c:	fd3505e3          	beq	a0,s3,106 <ls+0xa0>
 140:	69e6                	ld	s3,88(sp)
 142:	6a46                	ld	s4,80(sp)
    }
  } else {
    printf("%s %s\t%l\n", fmtname(st.name), types[st.type], st.size);
  }
  close(fd);
 144:	8526                	mv	a0,s1
 146:	00000097          	auipc	ra,0x0
 14a:	38a080e7          	jalr	906(ra) # 4d0 <close>
 14e:	74a6                	ld	s1,104(sp)
}
 150:	70e6                	ld	ra,120(sp)
 152:	7446                	ld	s0,112(sp)
 154:	7906                	ld	s2,96(sp)
 156:	6109                	addi	sp,sp,128
 158:	8082                	ret
    printf("%s %s\t%l\n", fmtname(st.name), types[st.type], st.size);
 15a:	f9840513          	addi	a0,s0,-104
 15e:	00000097          	auipc	ra,0x0
 162:	ea2080e7          	jalr	-350(ra) # 0 <fmtname>
 166:	85aa                	mv	a1,a0
 168:	fc041783          	lh	a5,-64(s0)
 16c:	078e                	slli	a5,a5,0x3
 16e:	fd078793          	addi	a5,a5,-48
 172:	97a2                	add	a5,a5,s0
 174:	fc843683          	ld	a3,-56(s0)
 178:	fb07b603          	ld	a2,-80(a5)
 17c:	00001517          	auipc	a0,0x1
 180:	8f450513          	addi	a0,a0,-1804 # a70 <malloc+0x160>
 184:	00000097          	auipc	ra,0x0
 188:	6d4080e7          	jalr	1748(ra) # 858 <printf>
 18c:	bf65                	j	144 <ls+0xde>

000000000000018e <main>:

int
main(int argc, char *argv[])
{
 18e:	1101                	addi	sp,sp,-32
 190:	ec06                	sd	ra,24(sp)
 192:	e822                	sd	s0,16(sp)
 194:	1000                	addi	s0,sp,32
  int i;

  if(argc < 2){
 196:	4785                	li	a5,1
 198:	02a7db63          	bge	a5,a0,1ce <main+0x40>
 19c:	e426                	sd	s1,8(sp)
 19e:	e04a                	sd	s2,0(sp)
 1a0:	00858493          	addi	s1,a1,8
 1a4:	ffe5091b          	addiw	s2,a0,-2
 1a8:	02091793          	slli	a5,s2,0x20
 1ac:	01d7d913          	srli	s2,a5,0x1d
 1b0:	05c1                	addi	a1,a1,16
 1b2:	992e                	add	s2,s2,a1
    ls(".");
    exit(0);
  }
  for(i=1; i<argc; i++)
    ls(argv[i]);
 1b4:	6088                	ld	a0,0(s1)
 1b6:	00000097          	auipc	ra,0x0
 1ba:	eb0080e7          	jalr	-336(ra) # 66 <ls>
  for(i=1; i<argc; i++)
 1be:	04a1                	addi	s1,s1,8
 1c0:	ff249ae3          	bne	s1,s2,1b4 <main+0x26>
  exit(0);
 1c4:	4501                	li	a0,0
 1c6:	00000097          	auipc	ra,0x0
 1ca:	2de080e7          	jalr	734(ra) # 4a4 <exit>
 1ce:	e426                	sd	s1,8(sp)
 1d0:	e04a                	sd	s2,0(sp)
    ls(".");
 1d2:	00001517          	auipc	a0,0x1
 1d6:	8ae50513          	addi	a0,a0,-1874 # a80 <malloc+0x170>
 1da:	00000097          	auipc	ra,0x0
 1de:	e8c080e7          	jalr	-372(ra) # 66 <ls>
    exit(0);
 1e2:	4501                	li	a0,0
 1e4:	00000097          	auipc	ra,0x0
 1e8:	2c0080e7          	jalr	704(ra) # 4a4 <exit>

00000000000001ec <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1ec:	1141                	addi	sp,sp,-16
 1ee:	e422                	sd	s0,8(sp)
 1f0:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1f2:	87aa                	mv	a5,a0
 1f4:	0585                	addi	a1,a1,1
 1f6:	0785                	addi	a5,a5,1
 1f8:	fff5c703          	lbu	a4,-1(a1)
 1fc:	fee78fa3          	sb	a4,-1(a5)
 200:	fb75                	bnez	a4,1f4 <strcpy+0x8>
    ;
  return os;
}
 202:	6422                	ld	s0,8(sp)
 204:	0141                	addi	sp,sp,16
 206:	8082                	ret

0000000000000208 <strcat>:

char*
strcat(char *s, const char *t)
{
 208:	1141                	addi	sp,sp,-16
 20a:	e422                	sd	s0,8(sp)
 20c:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 20e:	00054783          	lbu	a5,0(a0)
 212:	c385                	beqz	a5,232 <strcat+0x2a>
 214:	87aa                	mv	a5,a0
    s++;
 216:	0785                	addi	a5,a5,1
  while(*s)
 218:	0007c703          	lbu	a4,0(a5)
 21c:	ff6d                	bnez	a4,216 <strcat+0xe>
  while((*s++ = *t++))
 21e:	0585                	addi	a1,a1,1
 220:	0785                	addi	a5,a5,1
 222:	fff5c703          	lbu	a4,-1(a1)
 226:	fee78fa3          	sb	a4,-1(a5)
 22a:	fb75                	bnez	a4,21e <strcat+0x16>
    ;
  return os;
}
 22c:	6422                	ld	s0,8(sp)
 22e:	0141                	addi	sp,sp,16
 230:	8082                	ret
  while(*s)
 232:	87aa                	mv	a5,a0
 234:	b7ed                	j	21e <strcat+0x16>

0000000000000236 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 236:	1141                	addi	sp,sp,-16
 238:	e422                	sd	s0,8(sp)
 23a:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 23c:	00054783          	lbu	a5,0(a0)
 240:	cb91                	beqz	a5,254 <strcmp+0x1e>
 242:	0005c703          	lbu	a4,0(a1)
 246:	00f71763          	bne	a4,a5,254 <strcmp+0x1e>
    p++, q++;
 24a:	0505                	addi	a0,a0,1
 24c:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 24e:	00054783          	lbu	a5,0(a0)
 252:	fbe5                	bnez	a5,242 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 254:	0005c503          	lbu	a0,0(a1)
}
 258:	40a7853b          	subw	a0,a5,a0
 25c:	6422                	ld	s0,8(sp)
 25e:	0141                	addi	sp,sp,16
 260:	8082                	ret

0000000000000262 <strlen>:

uint
strlen(const char *s)
{
 262:	1141                	addi	sp,sp,-16
 264:	e422                	sd	s0,8(sp)
 266:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 268:	00054783          	lbu	a5,0(a0)
 26c:	cf91                	beqz	a5,288 <strlen+0x26>
 26e:	0505                	addi	a0,a0,1
 270:	87aa                	mv	a5,a0
 272:	86be                	mv	a3,a5
 274:	0785                	addi	a5,a5,1
 276:	fff7c703          	lbu	a4,-1(a5)
 27a:	ff65                	bnez	a4,272 <strlen+0x10>
 27c:	40a6853b          	subw	a0,a3,a0
 280:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 282:	6422                	ld	s0,8(sp)
 284:	0141                	addi	sp,sp,16
 286:	8082                	ret
  for(n = 0; s[n]; n++)
 288:	4501                	li	a0,0
 28a:	bfe5                	j	282 <strlen+0x20>

000000000000028c <memset>:

void*
memset(void *dst, int c, uint n)
{
 28c:	1141                	addi	sp,sp,-16
 28e:	e422                	sd	s0,8(sp)
 290:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 292:	ca19                	beqz	a2,2a8 <memset+0x1c>
 294:	87aa                	mv	a5,a0
 296:	1602                	slli	a2,a2,0x20
 298:	9201                	srli	a2,a2,0x20
 29a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 29e:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2a2:	0785                	addi	a5,a5,1
 2a4:	fee79de3          	bne	a5,a4,29e <memset+0x12>
  }
  return dst;
}
 2a8:	6422                	ld	s0,8(sp)
 2aa:	0141                	addi	sp,sp,16
 2ac:	8082                	ret

00000000000002ae <strchr>:

char*
strchr(const char *s, char c)
{
 2ae:	1141                	addi	sp,sp,-16
 2b0:	e422                	sd	s0,8(sp)
 2b2:	0800                	addi	s0,sp,16
  for(; *s; s++)
 2b4:	00054783          	lbu	a5,0(a0)
 2b8:	cb99                	beqz	a5,2ce <strchr+0x20>
    if(*s == c)
 2ba:	00f58763          	beq	a1,a5,2c8 <strchr+0x1a>
  for(; *s; s++)
 2be:	0505                	addi	a0,a0,1
 2c0:	00054783          	lbu	a5,0(a0)
 2c4:	fbfd                	bnez	a5,2ba <strchr+0xc>
      return (char*)s;
  return 0;
 2c6:	4501                	li	a0,0
}
 2c8:	6422                	ld	s0,8(sp)
 2ca:	0141                	addi	sp,sp,16
 2cc:	8082                	ret
  return 0;
 2ce:	4501                	li	a0,0
 2d0:	bfe5                	j	2c8 <strchr+0x1a>

00000000000002d2 <gets>:

char*
gets(char *buf, int max)
{
 2d2:	711d                	addi	sp,sp,-96
 2d4:	ec86                	sd	ra,88(sp)
 2d6:	e8a2                	sd	s0,80(sp)
 2d8:	e4a6                	sd	s1,72(sp)
 2da:	e0ca                	sd	s2,64(sp)
 2dc:	fc4e                	sd	s3,56(sp)
 2de:	f852                	sd	s4,48(sp)
 2e0:	f456                	sd	s5,40(sp)
 2e2:	f05a                	sd	s6,32(sp)
 2e4:	ec5e                	sd	s7,24(sp)
 2e6:	e862                	sd	s8,16(sp)
 2e8:	1080                	addi	s0,sp,96
 2ea:	8baa                	mv	s7,a0
 2ec:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2ee:	892a                	mv	s2,a0
 2f0:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2f2:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2f6:	4b29                	li	s6,10
 2f8:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2fa:	89a6                	mv	s3,s1
 2fc:	2485                	addiw	s1,s1,1
 2fe:	0344d763          	bge	s1,s4,32c <gets+0x5a>
    cc = read(0, &c, 1);
 302:	4605                	li	a2,1
 304:	85d6                	mv	a1,s5
 306:	4501                	li	a0,0
 308:	00000097          	auipc	ra,0x0
 30c:	1b6080e7          	jalr	438(ra) # 4be <read>
    if(cc < 1)
 310:	00a05e63          	blez	a0,32c <gets+0x5a>
    buf[i++] = c;
 314:	faf44783          	lbu	a5,-81(s0)
 318:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 31c:	01678763          	beq	a5,s6,32a <gets+0x58>
 320:	0905                	addi	s2,s2,1
 322:	fd879ce3          	bne	a5,s8,2fa <gets+0x28>
    buf[i++] = c;
 326:	89a6                	mv	s3,s1
 328:	a011                	j	32c <gets+0x5a>
 32a:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 32c:	99de                	add	s3,s3,s7
 32e:	00098023          	sb	zero,0(s3)
  return buf;
}
 332:	855e                	mv	a0,s7
 334:	60e6                	ld	ra,88(sp)
 336:	6446                	ld	s0,80(sp)
 338:	64a6                	ld	s1,72(sp)
 33a:	6906                	ld	s2,64(sp)
 33c:	79e2                	ld	s3,56(sp)
 33e:	7a42                	ld	s4,48(sp)
 340:	7aa2                	ld	s5,40(sp)
 342:	7b02                	ld	s6,32(sp)
 344:	6be2                	ld	s7,24(sp)
 346:	6c42                	ld	s8,16(sp)
 348:	6125                	addi	sp,sp,96
 34a:	8082                	ret

000000000000034c <stat>:

int
stat(const char *n, struct stat *st)
{
 34c:	1101                	addi	sp,sp,-32
 34e:	ec06                	sd	ra,24(sp)
 350:	e822                	sd	s0,16(sp)
 352:	e04a                	sd	s2,0(sp)
 354:	1000                	addi	s0,sp,32
 356:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 358:	4581                	li	a1,0
 35a:	00000097          	auipc	ra,0x0
 35e:	18e080e7          	jalr	398(ra) # 4e8 <open>
  if(fd < 0)
 362:	02054663          	bltz	a0,38e <stat+0x42>
 366:	e426                	sd	s1,8(sp)
 368:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 36a:	85ca                	mv	a1,s2
 36c:	00000097          	auipc	ra,0x0
 370:	184080e7          	jalr	388(ra) # 4f0 <fstat>
 374:	892a                	mv	s2,a0
  close(fd);
 376:	8526                	mv	a0,s1
 378:	00000097          	auipc	ra,0x0
 37c:	158080e7          	jalr	344(ra) # 4d0 <close>
  return r;
 380:	64a2                	ld	s1,8(sp)
}
 382:	854a                	mv	a0,s2
 384:	60e2                	ld	ra,24(sp)
 386:	6442                	ld	s0,16(sp)
 388:	6902                	ld	s2,0(sp)
 38a:	6105                	addi	sp,sp,32
 38c:	8082                	ret
    return -1;
 38e:	597d                	li	s2,-1
 390:	bfcd                	j	382 <stat+0x36>

0000000000000392 <atoi>:

int
atoi(const char *s)
{
 392:	1141                	addi	sp,sp,-16
 394:	e422                	sd	s0,8(sp)
 396:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 398:	00054703          	lbu	a4,0(a0)
 39c:	02d00793          	li	a5,45
  int neg = 1;
 3a0:	4585                	li	a1,1
  if (*s == '-') {
 3a2:	04f70363          	beq	a4,a5,3e8 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 3a6:	00054703          	lbu	a4,0(a0)
 3aa:	fd07079b          	addiw	a5,a4,-48
 3ae:	0ff7f793          	zext.b	a5,a5
 3b2:	46a5                	li	a3,9
 3b4:	02f6ed63          	bltu	a3,a5,3ee <atoi+0x5c>
  n = 0;
 3b8:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 3ba:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 3bc:	0505                	addi	a0,a0,1
 3be:	0026979b          	slliw	a5,a3,0x2
 3c2:	9fb5                	addw	a5,a5,a3
 3c4:	0017979b          	slliw	a5,a5,0x1
 3c8:	9fb9                	addw	a5,a5,a4
 3ca:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 3ce:	00054703          	lbu	a4,0(a0)
 3d2:	fd07079b          	addiw	a5,a4,-48
 3d6:	0ff7f793          	zext.b	a5,a5
 3da:	fef671e3          	bgeu	a2,a5,3bc <atoi+0x2a>
  return n * neg;
}
 3de:	02d5853b          	mulw	a0,a1,a3
 3e2:	6422                	ld	s0,8(sp)
 3e4:	0141                	addi	sp,sp,16
 3e6:	8082                	ret
    s++;
 3e8:	0505                	addi	a0,a0,1
    neg = -1;
 3ea:	55fd                	li	a1,-1
 3ec:	bf6d                	j	3a6 <atoi+0x14>
  n = 0;
 3ee:	4681                	li	a3,0
 3f0:	b7fd                	j	3de <atoi+0x4c>

00000000000003f2 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3f2:	1141                	addi	sp,sp,-16
 3f4:	e422                	sd	s0,8(sp)
 3f6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3f8:	02b57463          	bgeu	a0,a1,420 <memmove+0x2e>
    while(n-- > 0)
 3fc:	00c05f63          	blez	a2,41a <memmove+0x28>
 400:	1602                	slli	a2,a2,0x20
 402:	9201                	srli	a2,a2,0x20
 404:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 408:	872a                	mv	a4,a0
      *dst++ = *src++;
 40a:	0585                	addi	a1,a1,1
 40c:	0705                	addi	a4,a4,1
 40e:	fff5c683          	lbu	a3,-1(a1)
 412:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 416:	fef71ae3          	bne	a4,a5,40a <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 41a:	6422                	ld	s0,8(sp)
 41c:	0141                	addi	sp,sp,16
 41e:	8082                	ret
    dst += n;
 420:	00c50733          	add	a4,a0,a2
    src += n;
 424:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 426:	fec05ae3          	blez	a2,41a <memmove+0x28>
 42a:	fff6079b          	addiw	a5,a2,-1
 42e:	1782                	slli	a5,a5,0x20
 430:	9381                	srli	a5,a5,0x20
 432:	fff7c793          	not	a5,a5
 436:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 438:	15fd                	addi	a1,a1,-1
 43a:	177d                	addi	a4,a4,-1
 43c:	0005c683          	lbu	a3,0(a1)
 440:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 444:	fee79ae3          	bne	a5,a4,438 <memmove+0x46>
 448:	bfc9                	j	41a <memmove+0x28>

000000000000044a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 44a:	1141                	addi	sp,sp,-16
 44c:	e422                	sd	s0,8(sp)
 44e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 450:	ca05                	beqz	a2,480 <memcmp+0x36>
 452:	fff6069b          	addiw	a3,a2,-1
 456:	1682                	slli	a3,a3,0x20
 458:	9281                	srli	a3,a3,0x20
 45a:	0685                	addi	a3,a3,1
 45c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 45e:	00054783          	lbu	a5,0(a0)
 462:	0005c703          	lbu	a4,0(a1)
 466:	00e79863          	bne	a5,a4,476 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 46a:	0505                	addi	a0,a0,1
    p2++;
 46c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 46e:	fed518e3          	bne	a0,a3,45e <memcmp+0x14>
  }
  return 0;
 472:	4501                	li	a0,0
 474:	a019                	j	47a <memcmp+0x30>
      return *p1 - *p2;
 476:	40e7853b          	subw	a0,a5,a4
}
 47a:	6422                	ld	s0,8(sp)
 47c:	0141                	addi	sp,sp,16
 47e:	8082                	ret
  return 0;
 480:	4501                	li	a0,0
 482:	bfe5                	j	47a <memcmp+0x30>

0000000000000484 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 484:	1141                	addi	sp,sp,-16
 486:	e406                	sd	ra,8(sp)
 488:	e022                	sd	s0,0(sp)
 48a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 48c:	00000097          	auipc	ra,0x0
 490:	f66080e7          	jalr	-154(ra) # 3f2 <memmove>
}
 494:	60a2                	ld	ra,8(sp)
 496:	6402                	ld	s0,0(sp)
 498:	0141                	addi	sp,sp,16
 49a:	8082                	ret

000000000000049c <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 49c:	4885                	li	a7,1
 ecall
 49e:	00000073          	ecall
 ret
 4a2:	8082                	ret

00000000000004a4 <exit>:
.global exit
exit:
 li a7, SYS_exit
 4a4:	05d00893          	li	a7,93
 ecall
 4a8:	00000073          	ecall
 ret
 4ac:	8082                	ret

00000000000004ae <wait>:
.global wait
wait:
 li a7, SYS_wait
 4ae:	488d                	li	a7,3
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4b6:	4891                	li	a7,4
 ecall
 4b8:	00000073          	ecall
 ret
 4bc:	8082                	ret

00000000000004be <read>:
.global read
read:
 li a7, SYS_read
 4be:	4895                	li	a7,5
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <write>:
.global write
write:
 li a7, SYS_write
 4c6:	04000893          	li	a7,64
 ecall
 4ca:	00000073          	ecall
 ret
 4ce:	8082                	ret

00000000000004d0 <close>:
.global close
close:
 li a7, SYS_close
 4d0:	48d5                	li	a7,21
 ecall
 4d2:	00000073          	ecall
 ret
 4d6:	8082                	ret

00000000000004d8 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4d8:	4899                	li	a7,6
 ecall
 4da:	00000073          	ecall
 ret
 4de:	8082                	ret

00000000000004e0 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4e0:	489d                	li	a7,7
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <open>:
.global open
open:
 li a7, SYS_open
 4e8:	48bd                	li	a7,15
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4f0:	48a1                	li	a7,8
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4f8:	48d1                	li	a7,20
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 500:	48a5                	li	a7,9
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <dup>:
.global dup
dup:
 li a7, SYS_dup
 508:	48a9                	li	a7,10
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 510:	0ac00893          	li	a7,172
 ecall
 514:	00000073          	ecall
 ret
 518:	8082                	ret

000000000000051a <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 51a:	48b1                	li	a7,12
 ecall
 51c:	00000073          	ecall
 ret
 520:	8082                	ret

0000000000000522 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 522:	48b5                	li	a7,13
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 52a:	48b9                	li	a7,14
 ecall
 52c:	00000073          	ecall
 ret
 530:	8082                	ret

0000000000000532 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 532:	48d9                	li	a7,22
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <dev>:
.global dev
dev:
 li a7, SYS_dev
 53a:	48dd                	li	a7,23
 ecall
 53c:	00000073          	ecall
 ret
 540:	8082                	ret

0000000000000542 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 542:	48e1                	li	a7,24
 ecall
 544:	00000073          	ecall
 ret
 548:	8082                	ret

000000000000054a <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 54a:	48c5                	li	a7,17
 ecall
 54c:	00000073          	ecall
 ret
 550:	8082                	ret

0000000000000552 <remove>:
.global remove
remove:
 li a7, SYS_remove
 552:	02300893          	li	a7,35
 ecall
 556:	00000073          	ecall
 ret
 55a:	8082                	ret

000000000000055c <trace>:
.global trace
trace:
 li a7, SYS_trace
 55c:	48c9                	li	a7,18
 ecall
 55e:	00000073          	ecall
 ret
 562:	8082                	ret

0000000000000564 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 564:	48cd                	li	a7,19
 ecall
 566:	00000073          	ecall
 ret
 56a:	8082                	ret

000000000000056c <rename>:
.global rename
rename:
 li a7, SYS_rename
 56c:	48e9                	li	a7,26
 ecall
 56e:	00000073          	ecall
 ret
 572:	8082                	ret

0000000000000574 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 574:	0d200893          	li	a7,210
 ecall
 578:	00000073          	ecall
 ret
 57c:	8082                	ret

000000000000057e <times>:
.global times
times:
 li a7, SYS_times
 57e:	09900893          	li	a7,153
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <uname>:
.global uname
uname:
 li a7, SYS_uname
 588:	0a000893          	li	a7,160
 ecall
 58c:	00000073          	ecall
 ret
 590:	8082                	ret

0000000000000592 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 592:	1101                	addi	sp,sp,-32
 594:	ec06                	sd	ra,24(sp)
 596:	e822                	sd	s0,16(sp)
 598:	1000                	addi	s0,sp,32
 59a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 59e:	4605                	li	a2,1
 5a0:	fef40593          	addi	a1,s0,-17
 5a4:	00000097          	auipc	ra,0x0
 5a8:	f22080e7          	jalr	-222(ra) # 4c6 <write>
}
 5ac:	60e2                	ld	ra,24(sp)
 5ae:	6442                	ld	s0,16(sp)
 5b0:	6105                	addi	sp,sp,32
 5b2:	8082                	ret

00000000000005b4 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5b4:	7139                	addi	sp,sp,-64
 5b6:	fc06                	sd	ra,56(sp)
 5b8:	f822                	sd	s0,48(sp)
 5ba:	f426                	sd	s1,40(sp)
 5bc:	ec4e                	sd	s3,24(sp)
 5be:	0080                	addi	s0,sp,64
 5c0:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5c2:	c299                	beqz	a3,5c8 <printint+0x14>
 5c4:	0805c963          	bltz	a1,656 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5c8:	2581                	sext.w	a1,a1
  neg = 0;
 5ca:	4881                	li	a7,0
  }

  i = 0;
 5cc:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5d0:	86ce                	mv	a3,s3
  i = 0;
 5d2:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5d4:	2601                	sext.w	a2,a2
 5d6:	00000517          	auipc	a0,0x0
 5da:	51250513          	addi	a0,a0,1298 # ae8 <digits>
 5de:	883a                	mv	a6,a4
 5e0:	2705                	addiw	a4,a4,1
 5e2:	02c5f7bb          	remuw	a5,a1,a2
 5e6:	1782                	slli	a5,a5,0x20
 5e8:	9381                	srli	a5,a5,0x20
 5ea:	97aa                	add	a5,a5,a0
 5ec:	0007c783          	lbu	a5,0(a5)
 5f0:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5f4:	0005879b          	sext.w	a5,a1
 5f8:	02c5d5bb          	divuw	a1,a1,a2
 5fc:	0685                	addi	a3,a3,1
 5fe:	fec7f0e3          	bgeu	a5,a2,5de <printint+0x2a>
  if(neg)
 602:	00088c63          	beqz	a7,61a <printint+0x66>
    buf[i++] = '-';
 606:	fd070793          	addi	a5,a4,-48
 60a:	00878733          	add	a4,a5,s0
 60e:	02d00793          	li	a5,45
 612:	fef70823          	sb	a5,-16(a4)
 616:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 61a:	02e05863          	blez	a4,64a <printint+0x96>
 61e:	f04a                	sd	s2,32(sp)
 620:	fc040913          	addi	s2,s0,-64
 624:	993a                	add	s2,s2,a4
 626:	19fd                	addi	s3,s3,-1
 628:	99ba                	add	s3,s3,a4
 62a:	377d                	addiw	a4,a4,-1
 62c:	1702                	slli	a4,a4,0x20
 62e:	9301                	srli	a4,a4,0x20
 630:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 634:	fff94583          	lbu	a1,-1(s2)
 638:	8526                	mv	a0,s1
 63a:	00000097          	auipc	ra,0x0
 63e:	f58080e7          	jalr	-168(ra) # 592 <putc>
  while(--i >= 0)
 642:	197d                	addi	s2,s2,-1
 644:	ff3918e3          	bne	s2,s3,634 <printint+0x80>
 648:	7902                	ld	s2,32(sp)
}
 64a:	70e2                	ld	ra,56(sp)
 64c:	7442                	ld	s0,48(sp)
 64e:	74a2                	ld	s1,40(sp)
 650:	69e2                	ld	s3,24(sp)
 652:	6121                	addi	sp,sp,64
 654:	8082                	ret
    x = -xx;
 656:	40b005bb          	negw	a1,a1
    neg = 1;
 65a:	4885                	li	a7,1
    x = -xx;
 65c:	bf85                	j	5cc <printint+0x18>

000000000000065e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 65e:	715d                	addi	sp,sp,-80
 660:	e486                	sd	ra,72(sp)
 662:	e0a2                	sd	s0,64(sp)
 664:	f84a                	sd	s2,48(sp)
 666:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 668:	0005c903          	lbu	s2,0(a1)
 66c:	1a090a63          	beqz	s2,820 <vprintf+0x1c2>
 670:	fc26                	sd	s1,56(sp)
 672:	f44e                	sd	s3,40(sp)
 674:	f052                	sd	s4,32(sp)
 676:	ec56                	sd	s5,24(sp)
 678:	e85a                	sd	s6,16(sp)
 67a:	e45e                	sd	s7,8(sp)
 67c:	8aaa                	mv	s5,a0
 67e:	8bb2                	mv	s7,a2
 680:	00158493          	addi	s1,a1,1
  state = 0;
 684:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 686:	02500a13          	li	s4,37
 68a:	4b55                	li	s6,21
 68c:	a839                	j	6aa <vprintf+0x4c>
        putc(fd, c);
 68e:	85ca                	mv	a1,s2
 690:	8556                	mv	a0,s5
 692:	00000097          	auipc	ra,0x0
 696:	f00080e7          	jalr	-256(ra) # 592 <putc>
 69a:	a019                	j	6a0 <vprintf+0x42>
    } else if(state == '%'){
 69c:	01498d63          	beq	s3,s4,6b6 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6a0:	0485                	addi	s1,s1,1
 6a2:	fff4c903          	lbu	s2,-1(s1)
 6a6:	16090763          	beqz	s2,814 <vprintf+0x1b6>
    if(state == 0){
 6aa:	fe0999e3          	bnez	s3,69c <vprintf+0x3e>
      if(c == '%'){
 6ae:	ff4910e3          	bne	s2,s4,68e <vprintf+0x30>
        state = '%';
 6b2:	89d2                	mv	s3,s4
 6b4:	b7f5                	j	6a0 <vprintf+0x42>
      if(c == 'd'){
 6b6:	13490463          	beq	s2,s4,7de <vprintf+0x180>
 6ba:	f9d9079b          	addiw	a5,s2,-99
 6be:	0ff7f793          	zext.b	a5,a5
 6c2:	12fb6763          	bltu	s6,a5,7f0 <vprintf+0x192>
 6c6:	f9d9079b          	addiw	a5,s2,-99
 6ca:	0ff7f713          	zext.b	a4,a5
 6ce:	12eb6163          	bltu	s6,a4,7f0 <vprintf+0x192>
 6d2:	00271793          	slli	a5,a4,0x2
 6d6:	00000717          	auipc	a4,0x0
 6da:	3ba70713          	addi	a4,a4,954 # a90 <malloc+0x180>
 6de:	97ba                	add	a5,a5,a4
 6e0:	439c                	lw	a5,0(a5)
 6e2:	97ba                	add	a5,a5,a4
 6e4:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6e6:	008b8913          	addi	s2,s7,8
 6ea:	4685                	li	a3,1
 6ec:	4629                	li	a2,10
 6ee:	000ba583          	lw	a1,0(s7)
 6f2:	8556                	mv	a0,s5
 6f4:	00000097          	auipc	ra,0x0
 6f8:	ec0080e7          	jalr	-320(ra) # 5b4 <printint>
 6fc:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6fe:	4981                	li	s3,0
 700:	b745                	j	6a0 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 702:	008b8913          	addi	s2,s7,8
 706:	4681                	li	a3,0
 708:	4629                	li	a2,10
 70a:	000ba583          	lw	a1,0(s7)
 70e:	8556                	mv	a0,s5
 710:	00000097          	auipc	ra,0x0
 714:	ea4080e7          	jalr	-348(ra) # 5b4 <printint>
 718:	8bca                	mv	s7,s2
      state = 0;
 71a:	4981                	li	s3,0
 71c:	b751                	j	6a0 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 71e:	008b8913          	addi	s2,s7,8
 722:	4681                	li	a3,0
 724:	4641                	li	a2,16
 726:	000ba583          	lw	a1,0(s7)
 72a:	8556                	mv	a0,s5
 72c:	00000097          	auipc	ra,0x0
 730:	e88080e7          	jalr	-376(ra) # 5b4 <printint>
 734:	8bca                	mv	s7,s2
      state = 0;
 736:	4981                	li	s3,0
 738:	b7a5                	j	6a0 <vprintf+0x42>
 73a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 73c:	008b8c13          	addi	s8,s7,8
 740:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 744:	03000593          	li	a1,48
 748:	8556                	mv	a0,s5
 74a:	00000097          	auipc	ra,0x0
 74e:	e48080e7          	jalr	-440(ra) # 592 <putc>
  putc(fd, 'x');
 752:	07800593          	li	a1,120
 756:	8556                	mv	a0,s5
 758:	00000097          	auipc	ra,0x0
 75c:	e3a080e7          	jalr	-454(ra) # 592 <putc>
 760:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 762:	00000b97          	auipc	s7,0x0
 766:	386b8b93          	addi	s7,s7,902 # ae8 <digits>
 76a:	03c9d793          	srli	a5,s3,0x3c
 76e:	97de                	add	a5,a5,s7
 770:	0007c583          	lbu	a1,0(a5)
 774:	8556                	mv	a0,s5
 776:	00000097          	auipc	ra,0x0
 77a:	e1c080e7          	jalr	-484(ra) # 592 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 77e:	0992                	slli	s3,s3,0x4
 780:	397d                	addiw	s2,s2,-1
 782:	fe0914e3          	bnez	s2,76a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 786:	8be2                	mv	s7,s8
      state = 0;
 788:	4981                	li	s3,0
 78a:	6c02                	ld	s8,0(sp)
 78c:	bf11                	j	6a0 <vprintf+0x42>
        s = va_arg(ap, char*);
 78e:	008b8993          	addi	s3,s7,8
 792:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 796:	02090163          	beqz	s2,7b8 <vprintf+0x15a>
        while(*s != 0){
 79a:	00094583          	lbu	a1,0(s2)
 79e:	c9a5                	beqz	a1,80e <vprintf+0x1b0>
          putc(fd, *s);
 7a0:	8556                	mv	a0,s5
 7a2:	00000097          	auipc	ra,0x0
 7a6:	df0080e7          	jalr	-528(ra) # 592 <putc>
          s++;
 7aa:	0905                	addi	s2,s2,1
        while(*s != 0){
 7ac:	00094583          	lbu	a1,0(s2)
 7b0:	f9e5                	bnez	a1,7a0 <vprintf+0x142>
        s = va_arg(ap, char*);
 7b2:	8bce                	mv	s7,s3
      state = 0;
 7b4:	4981                	li	s3,0
 7b6:	b5ed                	j	6a0 <vprintf+0x42>
          s = "(null)";
 7b8:	00000917          	auipc	s2,0x0
 7bc:	2d090913          	addi	s2,s2,720 # a88 <malloc+0x178>
        while(*s != 0){
 7c0:	02800593          	li	a1,40
 7c4:	bff1                	j	7a0 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7c6:	008b8913          	addi	s2,s7,8
 7ca:	000bc583          	lbu	a1,0(s7)
 7ce:	8556                	mv	a0,s5
 7d0:	00000097          	auipc	ra,0x0
 7d4:	dc2080e7          	jalr	-574(ra) # 592 <putc>
 7d8:	8bca                	mv	s7,s2
      state = 0;
 7da:	4981                	li	s3,0
 7dc:	b5d1                	j	6a0 <vprintf+0x42>
        putc(fd, c);
 7de:	02500593          	li	a1,37
 7e2:	8556                	mv	a0,s5
 7e4:	00000097          	auipc	ra,0x0
 7e8:	dae080e7          	jalr	-594(ra) # 592 <putc>
      state = 0;
 7ec:	4981                	li	s3,0
 7ee:	bd4d                	j	6a0 <vprintf+0x42>
        putc(fd, '%');
 7f0:	02500593          	li	a1,37
 7f4:	8556                	mv	a0,s5
 7f6:	00000097          	auipc	ra,0x0
 7fa:	d9c080e7          	jalr	-612(ra) # 592 <putc>
        putc(fd, c);
 7fe:	85ca                	mv	a1,s2
 800:	8556                	mv	a0,s5
 802:	00000097          	auipc	ra,0x0
 806:	d90080e7          	jalr	-624(ra) # 592 <putc>
      state = 0;
 80a:	4981                	li	s3,0
 80c:	bd51                	j	6a0 <vprintf+0x42>
        s = va_arg(ap, char*);
 80e:	8bce                	mv	s7,s3
      state = 0;
 810:	4981                	li	s3,0
 812:	b579                	j	6a0 <vprintf+0x42>
 814:	74e2                	ld	s1,56(sp)
 816:	79a2                	ld	s3,40(sp)
 818:	7a02                	ld	s4,32(sp)
 81a:	6ae2                	ld	s5,24(sp)
 81c:	6b42                	ld	s6,16(sp)
 81e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 820:	60a6                	ld	ra,72(sp)
 822:	6406                	ld	s0,64(sp)
 824:	7942                	ld	s2,48(sp)
 826:	6161                	addi	sp,sp,80
 828:	8082                	ret

000000000000082a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 82a:	715d                	addi	sp,sp,-80
 82c:	ec06                	sd	ra,24(sp)
 82e:	e822                	sd	s0,16(sp)
 830:	1000                	addi	s0,sp,32
 832:	e010                	sd	a2,0(s0)
 834:	e414                	sd	a3,8(s0)
 836:	e818                	sd	a4,16(s0)
 838:	ec1c                	sd	a5,24(s0)
 83a:	03043023          	sd	a6,32(s0)
 83e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 842:	8622                	mv	a2,s0
 844:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 848:	00000097          	auipc	ra,0x0
 84c:	e16080e7          	jalr	-490(ra) # 65e <vprintf>
}
 850:	60e2                	ld	ra,24(sp)
 852:	6442                	ld	s0,16(sp)
 854:	6161                	addi	sp,sp,80
 856:	8082                	ret

0000000000000858 <printf>:

void
printf(const char *fmt, ...)
{
 858:	711d                	addi	sp,sp,-96
 85a:	ec06                	sd	ra,24(sp)
 85c:	e822                	sd	s0,16(sp)
 85e:	1000                	addi	s0,sp,32
 860:	e40c                	sd	a1,8(s0)
 862:	e810                	sd	a2,16(s0)
 864:	ec14                	sd	a3,24(s0)
 866:	f018                	sd	a4,32(s0)
 868:	f41c                	sd	a5,40(s0)
 86a:	03043823          	sd	a6,48(s0)
 86e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 872:	00840613          	addi	a2,s0,8
 876:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 87a:	85aa                	mv	a1,a0
 87c:	4505                	li	a0,1
 87e:	00000097          	auipc	ra,0x0
 882:	de0080e7          	jalr	-544(ra) # 65e <vprintf>
}
 886:	60e2                	ld	ra,24(sp)
 888:	6442                	ld	s0,16(sp)
 88a:	6125                	addi	sp,sp,96
 88c:	8082                	ret

000000000000088e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 88e:	1141                	addi	sp,sp,-16
 890:	e422                	sd	s0,8(sp)
 892:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 894:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 898:	00000797          	auipc	a5,0x0
 89c:	7087b783          	ld	a5,1800(a5) # fa0 <freep>
 8a0:	a02d                	j	8ca <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8a2:	4618                	lw	a4,8(a2)
 8a4:	9f2d                	addw	a4,a4,a1
 8a6:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8aa:	6398                	ld	a4,0(a5)
 8ac:	6310                	ld	a2,0(a4)
 8ae:	a83d                	j	8ec <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8b0:	ff852703          	lw	a4,-8(a0)
 8b4:	9f31                	addw	a4,a4,a2
 8b6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8b8:	ff053683          	ld	a3,-16(a0)
 8bc:	a091                	j	900 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8be:	6398                	ld	a4,0(a5)
 8c0:	00e7e463          	bltu	a5,a4,8c8 <free+0x3a>
 8c4:	00e6ea63          	bltu	a3,a4,8d8 <free+0x4a>
{
 8c8:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8ca:	fed7fae3          	bgeu	a5,a3,8be <free+0x30>
 8ce:	6398                	ld	a4,0(a5)
 8d0:	00e6e463          	bltu	a3,a4,8d8 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8d4:	fee7eae3          	bltu	a5,a4,8c8 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8d8:	ff852583          	lw	a1,-8(a0)
 8dc:	6390                	ld	a2,0(a5)
 8de:	02059813          	slli	a6,a1,0x20
 8e2:	01c85713          	srli	a4,a6,0x1c
 8e6:	9736                	add	a4,a4,a3
 8e8:	fae60de3          	beq	a2,a4,8a2 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8ec:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8f0:	4790                	lw	a2,8(a5)
 8f2:	02061593          	slli	a1,a2,0x20
 8f6:	01c5d713          	srli	a4,a1,0x1c
 8fa:	973e                	add	a4,a4,a5
 8fc:	fae68ae3          	beq	a3,a4,8b0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 900:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 902:	00000717          	auipc	a4,0x0
 906:	68f73f23          	sd	a5,1694(a4) # fa0 <freep>
}
 90a:	6422                	ld	s0,8(sp)
 90c:	0141                	addi	sp,sp,16
 90e:	8082                	ret

0000000000000910 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 910:	7139                	addi	sp,sp,-64
 912:	fc06                	sd	ra,56(sp)
 914:	f822                	sd	s0,48(sp)
 916:	f426                	sd	s1,40(sp)
 918:	ec4e                	sd	s3,24(sp)
 91a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 91c:	02051493          	slli	s1,a0,0x20
 920:	9081                	srli	s1,s1,0x20
 922:	04bd                	addi	s1,s1,15
 924:	8091                	srli	s1,s1,0x4
 926:	0014899b          	addiw	s3,s1,1
 92a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 92c:	00000517          	auipc	a0,0x0
 930:	67453503          	ld	a0,1652(a0) # fa0 <freep>
 934:	c915                	beqz	a0,968 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 936:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 938:	4798                	lw	a4,8(a5)
 93a:	08977f63          	bgeu	a4,s1,9d8 <malloc+0xc8>
 93e:	f04a                	sd	s2,32(sp)
 940:	e852                	sd	s4,16(sp)
 942:	e456                	sd	s5,8(sp)
 944:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 946:	8a4e                	mv	s4,s3
 948:	0009871b          	sext.w	a4,s3
 94c:	6685                	lui	a3,0x1
 94e:	00d77363          	bgeu	a4,a3,954 <malloc+0x44>
 952:	6a05                	lui	s4,0x1
 954:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 958:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 95c:	00000917          	auipc	s2,0x0
 960:	64490913          	addi	s2,s2,1604 # fa0 <freep>
  if(p == (char*)-1)
 964:	5afd                	li	s5,-1
 966:	a099                	j	9ac <malloc+0x9c>
 968:	f04a                	sd	s2,32(sp)
 96a:	e852                	sd	s4,16(sp)
 96c:	e456                	sd	s5,8(sp)
 96e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 970:	00000717          	auipc	a4,0x0
 974:	63070713          	addi	a4,a4,1584 # fa0 <freep>
 978:	00000797          	auipc	a5,0x0
 97c:	63078793          	addi	a5,a5,1584 # fa8 <base>
 980:	e31c                	sd	a5,0(a4)
 982:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 984:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 988:	bf7d                	j	946 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 98a:	6398                	ld	a4,0(a5)
 98c:	e118                	sd	a4,0(a0)
 98e:	a08d                	j	9f0 <malloc+0xe0>
  hp->s.size = nu;
 990:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 994:	0541                	addi	a0,a0,16
 996:	00000097          	auipc	ra,0x0
 99a:	ef8080e7          	jalr	-264(ra) # 88e <free>
  return freep;
 99e:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9a2:	c13d                	beqz	a0,a08 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9a4:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9a6:	4798                	lw	a4,8(a5)
 9a8:	02977463          	bgeu	a4,s1,9d0 <malloc+0xc0>
    if(p == freep)
 9ac:	00093703          	ld	a4,0(s2)
 9b0:	853e                	mv	a0,a5
 9b2:	fef719e3          	bne	a4,a5,9a4 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9b6:	8552                	mv	a0,s4
 9b8:	00000097          	auipc	ra,0x0
 9bc:	b62080e7          	jalr	-1182(ra) # 51a <sbrk>
  if(p == (char*)-1)
 9c0:	fd5518e3          	bne	a0,s5,990 <malloc+0x80>
        return 0;
 9c4:	4501                	li	a0,0
 9c6:	7902                	ld	s2,32(sp)
 9c8:	6a42                	ld	s4,16(sp)
 9ca:	6aa2                	ld	s5,8(sp)
 9cc:	6b02                	ld	s6,0(sp)
 9ce:	a03d                	j	9fc <malloc+0xec>
 9d0:	7902                	ld	s2,32(sp)
 9d2:	6a42                	ld	s4,16(sp)
 9d4:	6aa2                	ld	s5,8(sp)
 9d6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9d8:	fae489e3          	beq	s1,a4,98a <malloc+0x7a>
        p->s.size -= nunits;
 9dc:	4137073b          	subw	a4,a4,s3
 9e0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9e2:	02071693          	slli	a3,a4,0x20
 9e6:	01c6d713          	srli	a4,a3,0x1c
 9ea:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ec:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9f0:	00000717          	auipc	a4,0x0
 9f4:	5aa73823          	sd	a0,1456(a4) # fa0 <freep>
      return (void*)(p + 1);
 9f8:	01078513          	addi	a0,a5,16
  }
}
 9fc:	70e2                	ld	ra,56(sp)
 9fe:	7442                	ld	s0,48(sp)
 a00:	74a2                	ld	s1,40(sp)
 a02:	69e2                	ld	s3,24(sp)
 a04:	6121                	addi	sp,sp,64
 a06:	8082                	ret
 a08:	7902                	ld	s2,32(sp)
 a0a:	6a42                	ld	s4,16(sp)
 a0c:	6aa2                	ld	s5,8(sp)
 a0e:	6b02                	ld	s6,0(sp)
 a10:	b7f5                	j	9fc <malloc+0xec>
