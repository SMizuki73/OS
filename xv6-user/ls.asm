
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
  34:	f4098993          	addi	s3,s3,-192 # f70 <buf.0>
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
  7a:	99a78793          	addi	a5,a5,-1638 # a10 <malloc+0x104>
  7e:	f8f43423          	sd	a5,-120(s0)
  82:	00001797          	auipc	a5,0x1
  86:	99e78793          	addi	a5,a5,-1634 # a20 <malloc+0x114>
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
  c8:	994a0a13          	addi	s4,s4,-1644 # a58 <malloc+0x14c>
  cc:	a095                	j	130 <ls+0xca>
    fprintf(2, "ls: cannot open %s\n", path);
  ce:	864a                	mv	a2,s2
  d0:	00001597          	auipc	a1,0x1
  d4:	95858593          	addi	a1,a1,-1704 # a28 <malloc+0x11c>
  d8:	4509                	li	a0,2
  da:	00000097          	auipc	ra,0x0
  de:	74c080e7          	jalr	1868(ra) # 826 <fprintf>
    return;
  e2:	a0bd                	j	150 <ls+0xea>
    fprintf(2, "ls: cannot stat %s\n", path);
  e4:	864a                	mv	a2,s2
  e6:	00001597          	auipc	a1,0x1
  ea:	95a58593          	addi	a1,a1,-1702 # a40 <malloc+0x134>
  ee:	4509                	li	a0,2
  f0:	00000097          	auipc	ra,0x0
  f4:	736080e7          	jalr	1846(ra) # 826 <fprintf>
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
 12c:	72c080e7          	jalr	1836(ra) # 854 <printf>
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
 180:	8ec50513          	addi	a0,a0,-1812 # a68 <malloc+0x15c>
 184:	00000097          	auipc	ra,0x0
 188:	6d0080e7          	jalr	1744(ra) # 854 <printf>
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
 1d6:	8a650513          	addi	a0,a0,-1882 # a78 <malloc+0x16c>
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
 552:	48c5                	li	a7,17
 ecall
 554:	00000073          	ecall
 ret
 558:	8082                	ret

000000000000055a <trace>:
.global trace
trace:
 li a7, SYS_trace
 55a:	48c9                	li	a7,18
 ecall
 55c:	00000073          	ecall
 ret
 560:	8082                	ret

0000000000000562 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 562:	48cd                	li	a7,19
 ecall
 564:	00000073          	ecall
 ret
 568:	8082                	ret

000000000000056a <rename>:
.global rename
rename:
 li a7, SYS_rename
 56a:	48e9                	li	a7,26
 ecall
 56c:	00000073          	ecall
 ret
 570:	8082                	ret

0000000000000572 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 572:	48ed                	li	a7,27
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

000000000000058e <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 58e:	1101                	addi	sp,sp,-32
 590:	ec06                	sd	ra,24(sp)
 592:	e822                	sd	s0,16(sp)
 594:	1000                	addi	s0,sp,32
 596:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 59a:	4605                	li	a2,1
 59c:	fef40593          	addi	a1,s0,-17
 5a0:	00000097          	auipc	ra,0x0
 5a4:	f26080e7          	jalr	-218(ra) # 4c6 <write>
}
 5a8:	60e2                	ld	ra,24(sp)
 5aa:	6442                	ld	s0,16(sp)
 5ac:	6105                	addi	sp,sp,32
 5ae:	8082                	ret

00000000000005b0 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5b0:	7139                	addi	sp,sp,-64
 5b2:	fc06                	sd	ra,56(sp)
 5b4:	f822                	sd	s0,48(sp)
 5b6:	f426                	sd	s1,40(sp)
 5b8:	ec4e                	sd	s3,24(sp)
 5ba:	0080                	addi	s0,sp,64
 5bc:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5be:	c299                	beqz	a3,5c4 <printint+0x14>
 5c0:	0805c963          	bltz	a1,652 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5c4:	2581                	sext.w	a1,a1
  neg = 0;
 5c6:	4881                	li	a7,0
  }

  i = 0;
 5c8:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5cc:	86ce                	mv	a3,s3
  i = 0;
 5ce:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5d0:	2601                	sext.w	a2,a2
 5d2:	00000517          	auipc	a0,0x0
 5d6:	50e50513          	addi	a0,a0,1294 # ae0 <digits>
 5da:	883a                	mv	a6,a4
 5dc:	2705                	addiw	a4,a4,1
 5de:	02c5f7bb          	remuw	a5,a1,a2
 5e2:	1782                	slli	a5,a5,0x20
 5e4:	9381                	srli	a5,a5,0x20
 5e6:	97aa                	add	a5,a5,a0
 5e8:	0007c783          	lbu	a5,0(a5)
 5ec:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5f0:	0005879b          	sext.w	a5,a1
 5f4:	02c5d5bb          	divuw	a1,a1,a2
 5f8:	0685                	addi	a3,a3,1
 5fa:	fec7f0e3          	bgeu	a5,a2,5da <printint+0x2a>
  if(neg)
 5fe:	00088c63          	beqz	a7,616 <printint+0x66>
    buf[i++] = '-';
 602:	fd070793          	addi	a5,a4,-48
 606:	00878733          	add	a4,a5,s0
 60a:	02d00793          	li	a5,45
 60e:	fef70823          	sb	a5,-16(a4)
 612:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 616:	02e05863          	blez	a4,646 <printint+0x96>
 61a:	f04a                	sd	s2,32(sp)
 61c:	fc040913          	addi	s2,s0,-64
 620:	993a                	add	s2,s2,a4
 622:	19fd                	addi	s3,s3,-1
 624:	99ba                	add	s3,s3,a4
 626:	377d                	addiw	a4,a4,-1
 628:	1702                	slli	a4,a4,0x20
 62a:	9301                	srli	a4,a4,0x20
 62c:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 630:	fff94583          	lbu	a1,-1(s2)
 634:	8526                	mv	a0,s1
 636:	00000097          	auipc	ra,0x0
 63a:	f58080e7          	jalr	-168(ra) # 58e <putc>
  while(--i >= 0)
 63e:	197d                	addi	s2,s2,-1
 640:	ff3918e3          	bne	s2,s3,630 <printint+0x80>
 644:	7902                	ld	s2,32(sp)
}
 646:	70e2                	ld	ra,56(sp)
 648:	7442                	ld	s0,48(sp)
 64a:	74a2                	ld	s1,40(sp)
 64c:	69e2                	ld	s3,24(sp)
 64e:	6121                	addi	sp,sp,64
 650:	8082                	ret
    x = -xx;
 652:	40b005bb          	negw	a1,a1
    neg = 1;
 656:	4885                	li	a7,1
    x = -xx;
 658:	bf85                	j	5c8 <printint+0x18>

000000000000065a <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 65a:	715d                	addi	sp,sp,-80
 65c:	e486                	sd	ra,72(sp)
 65e:	e0a2                	sd	s0,64(sp)
 660:	f84a                	sd	s2,48(sp)
 662:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 664:	0005c903          	lbu	s2,0(a1)
 668:	1a090a63          	beqz	s2,81c <vprintf+0x1c2>
 66c:	fc26                	sd	s1,56(sp)
 66e:	f44e                	sd	s3,40(sp)
 670:	f052                	sd	s4,32(sp)
 672:	ec56                	sd	s5,24(sp)
 674:	e85a                	sd	s6,16(sp)
 676:	e45e                	sd	s7,8(sp)
 678:	8aaa                	mv	s5,a0
 67a:	8bb2                	mv	s7,a2
 67c:	00158493          	addi	s1,a1,1
  state = 0;
 680:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 682:	02500a13          	li	s4,37
 686:	4b55                	li	s6,21
 688:	a839                	j	6a6 <vprintf+0x4c>
        putc(fd, c);
 68a:	85ca                	mv	a1,s2
 68c:	8556                	mv	a0,s5
 68e:	00000097          	auipc	ra,0x0
 692:	f00080e7          	jalr	-256(ra) # 58e <putc>
 696:	a019                	j	69c <vprintf+0x42>
    } else if(state == '%'){
 698:	01498d63          	beq	s3,s4,6b2 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 69c:	0485                	addi	s1,s1,1
 69e:	fff4c903          	lbu	s2,-1(s1)
 6a2:	16090763          	beqz	s2,810 <vprintf+0x1b6>
    if(state == 0){
 6a6:	fe0999e3          	bnez	s3,698 <vprintf+0x3e>
      if(c == '%'){
 6aa:	ff4910e3          	bne	s2,s4,68a <vprintf+0x30>
        state = '%';
 6ae:	89d2                	mv	s3,s4
 6b0:	b7f5                	j	69c <vprintf+0x42>
      if(c == 'd'){
 6b2:	13490463          	beq	s2,s4,7da <vprintf+0x180>
 6b6:	f9d9079b          	addiw	a5,s2,-99
 6ba:	0ff7f793          	zext.b	a5,a5
 6be:	12fb6763          	bltu	s6,a5,7ec <vprintf+0x192>
 6c2:	f9d9079b          	addiw	a5,s2,-99
 6c6:	0ff7f713          	zext.b	a4,a5
 6ca:	12eb6163          	bltu	s6,a4,7ec <vprintf+0x192>
 6ce:	00271793          	slli	a5,a4,0x2
 6d2:	00000717          	auipc	a4,0x0
 6d6:	3b670713          	addi	a4,a4,950 # a88 <malloc+0x17c>
 6da:	97ba                	add	a5,a5,a4
 6dc:	439c                	lw	a5,0(a5)
 6de:	97ba                	add	a5,a5,a4
 6e0:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6e2:	008b8913          	addi	s2,s7,8
 6e6:	4685                	li	a3,1
 6e8:	4629                	li	a2,10
 6ea:	000ba583          	lw	a1,0(s7)
 6ee:	8556                	mv	a0,s5
 6f0:	00000097          	auipc	ra,0x0
 6f4:	ec0080e7          	jalr	-320(ra) # 5b0 <printint>
 6f8:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6fa:	4981                	li	s3,0
 6fc:	b745                	j	69c <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6fe:	008b8913          	addi	s2,s7,8
 702:	4681                	li	a3,0
 704:	4629                	li	a2,10
 706:	000ba583          	lw	a1,0(s7)
 70a:	8556                	mv	a0,s5
 70c:	00000097          	auipc	ra,0x0
 710:	ea4080e7          	jalr	-348(ra) # 5b0 <printint>
 714:	8bca                	mv	s7,s2
      state = 0;
 716:	4981                	li	s3,0
 718:	b751                	j	69c <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 71a:	008b8913          	addi	s2,s7,8
 71e:	4681                	li	a3,0
 720:	4641                	li	a2,16
 722:	000ba583          	lw	a1,0(s7)
 726:	8556                	mv	a0,s5
 728:	00000097          	auipc	ra,0x0
 72c:	e88080e7          	jalr	-376(ra) # 5b0 <printint>
 730:	8bca                	mv	s7,s2
      state = 0;
 732:	4981                	li	s3,0
 734:	b7a5                	j	69c <vprintf+0x42>
 736:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 738:	008b8c13          	addi	s8,s7,8
 73c:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 740:	03000593          	li	a1,48
 744:	8556                	mv	a0,s5
 746:	00000097          	auipc	ra,0x0
 74a:	e48080e7          	jalr	-440(ra) # 58e <putc>
  putc(fd, 'x');
 74e:	07800593          	li	a1,120
 752:	8556                	mv	a0,s5
 754:	00000097          	auipc	ra,0x0
 758:	e3a080e7          	jalr	-454(ra) # 58e <putc>
 75c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 75e:	00000b97          	auipc	s7,0x0
 762:	382b8b93          	addi	s7,s7,898 # ae0 <digits>
 766:	03c9d793          	srli	a5,s3,0x3c
 76a:	97de                	add	a5,a5,s7
 76c:	0007c583          	lbu	a1,0(a5)
 770:	8556                	mv	a0,s5
 772:	00000097          	auipc	ra,0x0
 776:	e1c080e7          	jalr	-484(ra) # 58e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 77a:	0992                	slli	s3,s3,0x4
 77c:	397d                	addiw	s2,s2,-1
 77e:	fe0914e3          	bnez	s2,766 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 782:	8be2                	mv	s7,s8
      state = 0;
 784:	4981                	li	s3,0
 786:	6c02                	ld	s8,0(sp)
 788:	bf11                	j	69c <vprintf+0x42>
        s = va_arg(ap, char*);
 78a:	008b8993          	addi	s3,s7,8
 78e:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 792:	02090163          	beqz	s2,7b4 <vprintf+0x15a>
        while(*s != 0){
 796:	00094583          	lbu	a1,0(s2)
 79a:	c9a5                	beqz	a1,80a <vprintf+0x1b0>
          putc(fd, *s);
 79c:	8556                	mv	a0,s5
 79e:	00000097          	auipc	ra,0x0
 7a2:	df0080e7          	jalr	-528(ra) # 58e <putc>
          s++;
 7a6:	0905                	addi	s2,s2,1
        while(*s != 0){
 7a8:	00094583          	lbu	a1,0(s2)
 7ac:	f9e5                	bnez	a1,79c <vprintf+0x142>
        s = va_arg(ap, char*);
 7ae:	8bce                	mv	s7,s3
      state = 0;
 7b0:	4981                	li	s3,0
 7b2:	b5ed                	j	69c <vprintf+0x42>
          s = "(null)";
 7b4:	00000917          	auipc	s2,0x0
 7b8:	2cc90913          	addi	s2,s2,716 # a80 <malloc+0x174>
        while(*s != 0){
 7bc:	02800593          	li	a1,40
 7c0:	bff1                	j	79c <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7c2:	008b8913          	addi	s2,s7,8
 7c6:	000bc583          	lbu	a1,0(s7)
 7ca:	8556                	mv	a0,s5
 7cc:	00000097          	auipc	ra,0x0
 7d0:	dc2080e7          	jalr	-574(ra) # 58e <putc>
 7d4:	8bca                	mv	s7,s2
      state = 0;
 7d6:	4981                	li	s3,0
 7d8:	b5d1                	j	69c <vprintf+0x42>
        putc(fd, c);
 7da:	02500593          	li	a1,37
 7de:	8556                	mv	a0,s5
 7e0:	00000097          	auipc	ra,0x0
 7e4:	dae080e7          	jalr	-594(ra) # 58e <putc>
      state = 0;
 7e8:	4981                	li	s3,0
 7ea:	bd4d                	j	69c <vprintf+0x42>
        putc(fd, '%');
 7ec:	02500593          	li	a1,37
 7f0:	8556                	mv	a0,s5
 7f2:	00000097          	auipc	ra,0x0
 7f6:	d9c080e7          	jalr	-612(ra) # 58e <putc>
        putc(fd, c);
 7fa:	85ca                	mv	a1,s2
 7fc:	8556                	mv	a0,s5
 7fe:	00000097          	auipc	ra,0x0
 802:	d90080e7          	jalr	-624(ra) # 58e <putc>
      state = 0;
 806:	4981                	li	s3,0
 808:	bd51                	j	69c <vprintf+0x42>
        s = va_arg(ap, char*);
 80a:	8bce                	mv	s7,s3
      state = 0;
 80c:	4981                	li	s3,0
 80e:	b579                	j	69c <vprintf+0x42>
 810:	74e2                	ld	s1,56(sp)
 812:	79a2                	ld	s3,40(sp)
 814:	7a02                	ld	s4,32(sp)
 816:	6ae2                	ld	s5,24(sp)
 818:	6b42                	ld	s6,16(sp)
 81a:	6ba2                	ld	s7,8(sp)
    }
  }
}
 81c:	60a6                	ld	ra,72(sp)
 81e:	6406                	ld	s0,64(sp)
 820:	7942                	ld	s2,48(sp)
 822:	6161                	addi	sp,sp,80
 824:	8082                	ret

0000000000000826 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 826:	715d                	addi	sp,sp,-80
 828:	ec06                	sd	ra,24(sp)
 82a:	e822                	sd	s0,16(sp)
 82c:	1000                	addi	s0,sp,32
 82e:	e010                	sd	a2,0(s0)
 830:	e414                	sd	a3,8(s0)
 832:	e818                	sd	a4,16(s0)
 834:	ec1c                	sd	a5,24(s0)
 836:	03043023          	sd	a6,32(s0)
 83a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 83e:	8622                	mv	a2,s0
 840:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 844:	00000097          	auipc	ra,0x0
 848:	e16080e7          	jalr	-490(ra) # 65a <vprintf>
}
 84c:	60e2                	ld	ra,24(sp)
 84e:	6442                	ld	s0,16(sp)
 850:	6161                	addi	sp,sp,80
 852:	8082                	ret

0000000000000854 <printf>:

void
printf(const char *fmt, ...)
{
 854:	711d                	addi	sp,sp,-96
 856:	ec06                	sd	ra,24(sp)
 858:	e822                	sd	s0,16(sp)
 85a:	1000                	addi	s0,sp,32
 85c:	e40c                	sd	a1,8(s0)
 85e:	e810                	sd	a2,16(s0)
 860:	ec14                	sd	a3,24(s0)
 862:	f018                	sd	a4,32(s0)
 864:	f41c                	sd	a5,40(s0)
 866:	03043823          	sd	a6,48(s0)
 86a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 86e:	00840613          	addi	a2,s0,8
 872:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 876:	85aa                	mv	a1,a0
 878:	4505                	li	a0,1
 87a:	00000097          	auipc	ra,0x0
 87e:	de0080e7          	jalr	-544(ra) # 65a <vprintf>
}
 882:	60e2                	ld	ra,24(sp)
 884:	6442                	ld	s0,16(sp)
 886:	6125                	addi	sp,sp,96
 888:	8082                	ret

000000000000088a <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 88a:	1141                	addi	sp,sp,-16
 88c:	e422                	sd	s0,8(sp)
 88e:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 890:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 894:	00000797          	auipc	a5,0x0
 898:	7047b783          	ld	a5,1796(a5) # f98 <freep>
 89c:	a02d                	j	8c6 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 89e:	4618                	lw	a4,8(a2)
 8a0:	9f2d                	addw	a4,a4,a1
 8a2:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8a6:	6398                	ld	a4,0(a5)
 8a8:	6310                	ld	a2,0(a4)
 8aa:	a83d                	j	8e8 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8ac:	ff852703          	lw	a4,-8(a0)
 8b0:	9f31                	addw	a4,a4,a2
 8b2:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8b4:	ff053683          	ld	a3,-16(a0)
 8b8:	a091                	j	8fc <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ba:	6398                	ld	a4,0(a5)
 8bc:	00e7e463          	bltu	a5,a4,8c4 <free+0x3a>
 8c0:	00e6ea63          	bltu	a3,a4,8d4 <free+0x4a>
{
 8c4:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8c6:	fed7fae3          	bgeu	a5,a3,8ba <free+0x30>
 8ca:	6398                	ld	a4,0(a5)
 8cc:	00e6e463          	bltu	a3,a4,8d4 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8d0:	fee7eae3          	bltu	a5,a4,8c4 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8d4:	ff852583          	lw	a1,-8(a0)
 8d8:	6390                	ld	a2,0(a5)
 8da:	02059813          	slli	a6,a1,0x20
 8de:	01c85713          	srli	a4,a6,0x1c
 8e2:	9736                	add	a4,a4,a3
 8e4:	fae60de3          	beq	a2,a4,89e <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8e8:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8ec:	4790                	lw	a2,8(a5)
 8ee:	02061593          	slli	a1,a2,0x20
 8f2:	01c5d713          	srli	a4,a1,0x1c
 8f6:	973e                	add	a4,a4,a5
 8f8:	fae68ae3          	beq	a3,a4,8ac <free+0x22>
    p->s.ptr = bp->s.ptr;
 8fc:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8fe:	00000717          	auipc	a4,0x0
 902:	68f73d23          	sd	a5,1690(a4) # f98 <freep>
}
 906:	6422                	ld	s0,8(sp)
 908:	0141                	addi	sp,sp,16
 90a:	8082                	ret

000000000000090c <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 90c:	7139                	addi	sp,sp,-64
 90e:	fc06                	sd	ra,56(sp)
 910:	f822                	sd	s0,48(sp)
 912:	f426                	sd	s1,40(sp)
 914:	ec4e                	sd	s3,24(sp)
 916:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 918:	02051493          	slli	s1,a0,0x20
 91c:	9081                	srli	s1,s1,0x20
 91e:	04bd                	addi	s1,s1,15
 920:	8091                	srli	s1,s1,0x4
 922:	0014899b          	addiw	s3,s1,1
 926:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 928:	00000517          	auipc	a0,0x0
 92c:	67053503          	ld	a0,1648(a0) # f98 <freep>
 930:	c915                	beqz	a0,964 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 932:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 934:	4798                	lw	a4,8(a5)
 936:	08977f63          	bgeu	a4,s1,9d4 <malloc+0xc8>
 93a:	f04a                	sd	s2,32(sp)
 93c:	e852                	sd	s4,16(sp)
 93e:	e456                	sd	s5,8(sp)
 940:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 942:	8a4e                	mv	s4,s3
 944:	0009871b          	sext.w	a4,s3
 948:	6685                	lui	a3,0x1
 94a:	00d77363          	bgeu	a4,a3,950 <malloc+0x44>
 94e:	6a05                	lui	s4,0x1
 950:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 954:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 958:	00000917          	auipc	s2,0x0
 95c:	64090913          	addi	s2,s2,1600 # f98 <freep>
  if(p == (char*)-1)
 960:	5afd                	li	s5,-1
 962:	a099                	j	9a8 <malloc+0x9c>
 964:	f04a                	sd	s2,32(sp)
 966:	e852                	sd	s4,16(sp)
 968:	e456                	sd	s5,8(sp)
 96a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 96c:	00000717          	auipc	a4,0x0
 970:	62c70713          	addi	a4,a4,1580 # f98 <freep>
 974:	00000797          	auipc	a5,0x0
 978:	62c78793          	addi	a5,a5,1580 # fa0 <base>
 97c:	e31c                	sd	a5,0(a4)
 97e:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 980:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 984:	bf7d                	j	942 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 986:	6398                	ld	a4,0(a5)
 988:	e118                	sd	a4,0(a0)
 98a:	a08d                	j	9ec <malloc+0xe0>
  hp->s.size = nu;
 98c:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 990:	0541                	addi	a0,a0,16
 992:	00000097          	auipc	ra,0x0
 996:	ef8080e7          	jalr	-264(ra) # 88a <free>
  return freep;
 99a:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 99e:	c13d                	beqz	a0,a04 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9a0:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9a2:	4798                	lw	a4,8(a5)
 9a4:	02977463          	bgeu	a4,s1,9cc <malloc+0xc0>
    if(p == freep)
 9a8:	00093703          	ld	a4,0(s2)
 9ac:	853e                	mv	a0,a5
 9ae:	fef719e3          	bne	a4,a5,9a0 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9b2:	8552                	mv	a0,s4
 9b4:	00000097          	auipc	ra,0x0
 9b8:	b66080e7          	jalr	-1178(ra) # 51a <sbrk>
  if(p == (char*)-1)
 9bc:	fd5518e3          	bne	a0,s5,98c <malloc+0x80>
        return 0;
 9c0:	4501                	li	a0,0
 9c2:	7902                	ld	s2,32(sp)
 9c4:	6a42                	ld	s4,16(sp)
 9c6:	6aa2                	ld	s5,8(sp)
 9c8:	6b02                	ld	s6,0(sp)
 9ca:	a03d                	j	9f8 <malloc+0xec>
 9cc:	7902                	ld	s2,32(sp)
 9ce:	6a42                	ld	s4,16(sp)
 9d0:	6aa2                	ld	s5,8(sp)
 9d2:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9d4:	fae489e3          	beq	s1,a4,986 <malloc+0x7a>
        p->s.size -= nunits;
 9d8:	4137073b          	subw	a4,a4,s3
 9dc:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9de:	02071693          	slli	a3,a4,0x20
 9e2:	01c6d713          	srli	a4,a3,0x1c
 9e6:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9e8:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9ec:	00000717          	auipc	a4,0x0
 9f0:	5aa73623          	sd	a0,1452(a4) # f98 <freep>
      return (void*)(p + 1);
 9f4:	01078513          	addi	a0,a5,16
  }
}
 9f8:	70e2                	ld	ra,56(sp)
 9fa:	7442                	ld	s0,48(sp)
 9fc:	74a2                	ld	s1,40(sp)
 9fe:	69e2                	ld	s3,24(sp)
 a00:	6121                	addi	sp,sp,64
 a02:	8082                	ret
 a04:	7902                	ld	s2,32(sp)
 a06:	6a42                	ld	s4,16(sp)
 a08:	6aa2                	ld	s5,8(sp)
 a0a:	6b02                	ld	s6,0(sp)
 a0c:	b7f5                	j	9f8 <malloc+0xec>
