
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
  7a:	99a78793          	addi	a5,a5,-1638 # a10 <malloc+0x102>
  7e:	f8f43423          	sd	a5,-120(s0)
  82:	00001797          	auipc	a5,0x1
  86:	99e78793          	addi	a5,a5,-1634 # a20 <malloc+0x112>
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
  c8:	994a0a13          	addi	s4,s4,-1644 # a58 <malloc+0x14a>
  cc:	a095                	j	130 <ls+0xca>
    fprintf(2, "ls: cannot open %s\n", path);
  ce:	864a                	mv	a2,s2
  d0:	00001597          	auipc	a1,0x1
  d4:	95858593          	addi	a1,a1,-1704 # a28 <malloc+0x11a>
  d8:	4509                	li	a0,2
  da:	00000097          	auipc	ra,0x0
  de:	74e080e7          	jalr	1870(ra) # 828 <fprintf>
    return;
  e2:	a0bd                	j	150 <ls+0xea>
    fprintf(2, "ls: cannot stat %s\n", path);
  e4:	864a                	mv	a2,s2
  e6:	00001597          	auipc	a1,0x1
  ea:	95a58593          	addi	a1,a1,-1702 # a40 <malloc+0x132>
  ee:	4509                	li	a0,2
  f0:	00000097          	auipc	ra,0x0
  f4:	738080e7          	jalr	1848(ra) # 828 <fprintf>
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
 12c:	72e080e7          	jalr	1838(ra) # 856 <printf>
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
 180:	8ec50513          	addi	a0,a0,-1812 # a68 <malloc+0x15a>
 184:	00000097          	auipc	ra,0x0
 188:	6d2080e7          	jalr	1746(ra) # 856 <printf>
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
 1d6:	8a650513          	addi	a0,a0,-1882 # a78 <malloc+0x16a>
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
 572:	0d200893          	li	a7,210
 ecall
 576:	00000073          	ecall
 ret
 57a:	8082                	ret

000000000000057c <times>:
.global times
times:
 li a7, SYS_times
 57c:	09900893          	li	a7,153
 ecall
 580:	00000073          	ecall
 ret
 584:	8082                	ret

0000000000000586 <uname>:
.global uname
uname:
 li a7, SYS_uname
 586:	0a000893          	li	a7,160
 ecall
 58a:	00000073          	ecall
 ret
 58e:	8082                	ret

0000000000000590 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 590:	1101                	addi	sp,sp,-32
 592:	ec06                	sd	ra,24(sp)
 594:	e822                	sd	s0,16(sp)
 596:	1000                	addi	s0,sp,32
 598:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 59c:	4605                	li	a2,1
 59e:	fef40593          	addi	a1,s0,-17
 5a2:	00000097          	auipc	ra,0x0
 5a6:	f24080e7          	jalr	-220(ra) # 4c6 <write>
}
 5aa:	60e2                	ld	ra,24(sp)
 5ac:	6442                	ld	s0,16(sp)
 5ae:	6105                	addi	sp,sp,32
 5b0:	8082                	ret

00000000000005b2 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5b2:	7139                	addi	sp,sp,-64
 5b4:	fc06                	sd	ra,56(sp)
 5b6:	f822                	sd	s0,48(sp)
 5b8:	f426                	sd	s1,40(sp)
 5ba:	ec4e                	sd	s3,24(sp)
 5bc:	0080                	addi	s0,sp,64
 5be:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5c0:	c299                	beqz	a3,5c6 <printint+0x14>
 5c2:	0805c963          	bltz	a1,654 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5c6:	2581                	sext.w	a1,a1
  neg = 0;
 5c8:	4881                	li	a7,0
  }

  i = 0;
 5ca:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5ce:	86ce                	mv	a3,s3
  i = 0;
 5d0:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5d2:	2601                	sext.w	a2,a2
 5d4:	00000517          	auipc	a0,0x0
 5d8:	50c50513          	addi	a0,a0,1292 # ae0 <digits>
 5dc:	883a                	mv	a6,a4
 5de:	2705                	addiw	a4,a4,1
 5e0:	02c5f7bb          	remuw	a5,a1,a2
 5e4:	1782                	slli	a5,a5,0x20
 5e6:	9381                	srli	a5,a5,0x20
 5e8:	97aa                	add	a5,a5,a0
 5ea:	0007c783          	lbu	a5,0(a5)
 5ee:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5f2:	0005879b          	sext.w	a5,a1
 5f6:	02c5d5bb          	divuw	a1,a1,a2
 5fa:	0685                	addi	a3,a3,1
 5fc:	fec7f0e3          	bgeu	a5,a2,5dc <printint+0x2a>
  if(neg)
 600:	00088c63          	beqz	a7,618 <printint+0x66>
    buf[i++] = '-';
 604:	fd070793          	addi	a5,a4,-48
 608:	00878733          	add	a4,a5,s0
 60c:	02d00793          	li	a5,45
 610:	fef70823          	sb	a5,-16(a4)
 614:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 618:	02e05863          	blez	a4,648 <printint+0x96>
 61c:	f04a                	sd	s2,32(sp)
 61e:	fc040913          	addi	s2,s0,-64
 622:	993a                	add	s2,s2,a4
 624:	19fd                	addi	s3,s3,-1
 626:	99ba                	add	s3,s3,a4
 628:	377d                	addiw	a4,a4,-1
 62a:	1702                	slli	a4,a4,0x20
 62c:	9301                	srli	a4,a4,0x20
 62e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 632:	fff94583          	lbu	a1,-1(s2)
 636:	8526                	mv	a0,s1
 638:	00000097          	auipc	ra,0x0
 63c:	f58080e7          	jalr	-168(ra) # 590 <putc>
  while(--i >= 0)
 640:	197d                	addi	s2,s2,-1
 642:	ff3918e3          	bne	s2,s3,632 <printint+0x80>
 646:	7902                	ld	s2,32(sp)
}
 648:	70e2                	ld	ra,56(sp)
 64a:	7442                	ld	s0,48(sp)
 64c:	74a2                	ld	s1,40(sp)
 64e:	69e2                	ld	s3,24(sp)
 650:	6121                	addi	sp,sp,64
 652:	8082                	ret
    x = -xx;
 654:	40b005bb          	negw	a1,a1
    neg = 1;
 658:	4885                	li	a7,1
    x = -xx;
 65a:	bf85                	j	5ca <printint+0x18>

000000000000065c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 65c:	715d                	addi	sp,sp,-80
 65e:	e486                	sd	ra,72(sp)
 660:	e0a2                	sd	s0,64(sp)
 662:	f84a                	sd	s2,48(sp)
 664:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 666:	0005c903          	lbu	s2,0(a1)
 66a:	1a090a63          	beqz	s2,81e <vprintf+0x1c2>
 66e:	fc26                	sd	s1,56(sp)
 670:	f44e                	sd	s3,40(sp)
 672:	f052                	sd	s4,32(sp)
 674:	ec56                	sd	s5,24(sp)
 676:	e85a                	sd	s6,16(sp)
 678:	e45e                	sd	s7,8(sp)
 67a:	8aaa                	mv	s5,a0
 67c:	8bb2                	mv	s7,a2
 67e:	00158493          	addi	s1,a1,1
  state = 0;
 682:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 684:	02500a13          	li	s4,37
 688:	4b55                	li	s6,21
 68a:	a839                	j	6a8 <vprintf+0x4c>
        putc(fd, c);
 68c:	85ca                	mv	a1,s2
 68e:	8556                	mv	a0,s5
 690:	00000097          	auipc	ra,0x0
 694:	f00080e7          	jalr	-256(ra) # 590 <putc>
 698:	a019                	j	69e <vprintf+0x42>
    } else if(state == '%'){
 69a:	01498d63          	beq	s3,s4,6b4 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 69e:	0485                	addi	s1,s1,1
 6a0:	fff4c903          	lbu	s2,-1(s1)
 6a4:	16090763          	beqz	s2,812 <vprintf+0x1b6>
    if(state == 0){
 6a8:	fe0999e3          	bnez	s3,69a <vprintf+0x3e>
      if(c == '%'){
 6ac:	ff4910e3          	bne	s2,s4,68c <vprintf+0x30>
        state = '%';
 6b0:	89d2                	mv	s3,s4
 6b2:	b7f5                	j	69e <vprintf+0x42>
      if(c == 'd'){
 6b4:	13490463          	beq	s2,s4,7dc <vprintf+0x180>
 6b8:	f9d9079b          	addiw	a5,s2,-99
 6bc:	0ff7f793          	zext.b	a5,a5
 6c0:	12fb6763          	bltu	s6,a5,7ee <vprintf+0x192>
 6c4:	f9d9079b          	addiw	a5,s2,-99
 6c8:	0ff7f713          	zext.b	a4,a5
 6cc:	12eb6163          	bltu	s6,a4,7ee <vprintf+0x192>
 6d0:	00271793          	slli	a5,a4,0x2
 6d4:	00000717          	auipc	a4,0x0
 6d8:	3b470713          	addi	a4,a4,948 # a88 <malloc+0x17a>
 6dc:	97ba                	add	a5,a5,a4
 6de:	439c                	lw	a5,0(a5)
 6e0:	97ba                	add	a5,a5,a4
 6e2:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6e4:	008b8913          	addi	s2,s7,8
 6e8:	4685                	li	a3,1
 6ea:	4629                	li	a2,10
 6ec:	000ba583          	lw	a1,0(s7)
 6f0:	8556                	mv	a0,s5
 6f2:	00000097          	auipc	ra,0x0
 6f6:	ec0080e7          	jalr	-320(ra) # 5b2 <printint>
 6fa:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6fc:	4981                	li	s3,0
 6fe:	b745                	j	69e <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 700:	008b8913          	addi	s2,s7,8
 704:	4681                	li	a3,0
 706:	4629                	li	a2,10
 708:	000ba583          	lw	a1,0(s7)
 70c:	8556                	mv	a0,s5
 70e:	00000097          	auipc	ra,0x0
 712:	ea4080e7          	jalr	-348(ra) # 5b2 <printint>
 716:	8bca                	mv	s7,s2
      state = 0;
 718:	4981                	li	s3,0
 71a:	b751                	j	69e <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 71c:	008b8913          	addi	s2,s7,8
 720:	4681                	li	a3,0
 722:	4641                	li	a2,16
 724:	000ba583          	lw	a1,0(s7)
 728:	8556                	mv	a0,s5
 72a:	00000097          	auipc	ra,0x0
 72e:	e88080e7          	jalr	-376(ra) # 5b2 <printint>
 732:	8bca                	mv	s7,s2
      state = 0;
 734:	4981                	li	s3,0
 736:	b7a5                	j	69e <vprintf+0x42>
 738:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 73a:	008b8c13          	addi	s8,s7,8
 73e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 742:	03000593          	li	a1,48
 746:	8556                	mv	a0,s5
 748:	00000097          	auipc	ra,0x0
 74c:	e48080e7          	jalr	-440(ra) # 590 <putc>
  putc(fd, 'x');
 750:	07800593          	li	a1,120
 754:	8556                	mv	a0,s5
 756:	00000097          	auipc	ra,0x0
 75a:	e3a080e7          	jalr	-454(ra) # 590 <putc>
 75e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 760:	00000b97          	auipc	s7,0x0
 764:	380b8b93          	addi	s7,s7,896 # ae0 <digits>
 768:	03c9d793          	srli	a5,s3,0x3c
 76c:	97de                	add	a5,a5,s7
 76e:	0007c583          	lbu	a1,0(a5)
 772:	8556                	mv	a0,s5
 774:	00000097          	auipc	ra,0x0
 778:	e1c080e7          	jalr	-484(ra) # 590 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 77c:	0992                	slli	s3,s3,0x4
 77e:	397d                	addiw	s2,s2,-1
 780:	fe0914e3          	bnez	s2,768 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 784:	8be2                	mv	s7,s8
      state = 0;
 786:	4981                	li	s3,0
 788:	6c02                	ld	s8,0(sp)
 78a:	bf11                	j	69e <vprintf+0x42>
        s = va_arg(ap, char*);
 78c:	008b8993          	addi	s3,s7,8
 790:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 794:	02090163          	beqz	s2,7b6 <vprintf+0x15a>
        while(*s != 0){
 798:	00094583          	lbu	a1,0(s2)
 79c:	c9a5                	beqz	a1,80c <vprintf+0x1b0>
          putc(fd, *s);
 79e:	8556                	mv	a0,s5
 7a0:	00000097          	auipc	ra,0x0
 7a4:	df0080e7          	jalr	-528(ra) # 590 <putc>
          s++;
 7a8:	0905                	addi	s2,s2,1
        while(*s != 0){
 7aa:	00094583          	lbu	a1,0(s2)
 7ae:	f9e5                	bnez	a1,79e <vprintf+0x142>
        s = va_arg(ap, char*);
 7b0:	8bce                	mv	s7,s3
      state = 0;
 7b2:	4981                	li	s3,0
 7b4:	b5ed                	j	69e <vprintf+0x42>
          s = "(null)";
 7b6:	00000917          	auipc	s2,0x0
 7ba:	2ca90913          	addi	s2,s2,714 # a80 <malloc+0x172>
        while(*s != 0){
 7be:	02800593          	li	a1,40
 7c2:	bff1                	j	79e <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7c4:	008b8913          	addi	s2,s7,8
 7c8:	000bc583          	lbu	a1,0(s7)
 7cc:	8556                	mv	a0,s5
 7ce:	00000097          	auipc	ra,0x0
 7d2:	dc2080e7          	jalr	-574(ra) # 590 <putc>
 7d6:	8bca                	mv	s7,s2
      state = 0;
 7d8:	4981                	li	s3,0
 7da:	b5d1                	j	69e <vprintf+0x42>
        putc(fd, c);
 7dc:	02500593          	li	a1,37
 7e0:	8556                	mv	a0,s5
 7e2:	00000097          	auipc	ra,0x0
 7e6:	dae080e7          	jalr	-594(ra) # 590 <putc>
      state = 0;
 7ea:	4981                	li	s3,0
 7ec:	bd4d                	j	69e <vprintf+0x42>
        putc(fd, '%');
 7ee:	02500593          	li	a1,37
 7f2:	8556                	mv	a0,s5
 7f4:	00000097          	auipc	ra,0x0
 7f8:	d9c080e7          	jalr	-612(ra) # 590 <putc>
        putc(fd, c);
 7fc:	85ca                	mv	a1,s2
 7fe:	8556                	mv	a0,s5
 800:	00000097          	auipc	ra,0x0
 804:	d90080e7          	jalr	-624(ra) # 590 <putc>
      state = 0;
 808:	4981                	li	s3,0
 80a:	bd51                	j	69e <vprintf+0x42>
        s = va_arg(ap, char*);
 80c:	8bce                	mv	s7,s3
      state = 0;
 80e:	4981                	li	s3,0
 810:	b579                	j	69e <vprintf+0x42>
 812:	74e2                	ld	s1,56(sp)
 814:	79a2                	ld	s3,40(sp)
 816:	7a02                	ld	s4,32(sp)
 818:	6ae2                	ld	s5,24(sp)
 81a:	6b42                	ld	s6,16(sp)
 81c:	6ba2                	ld	s7,8(sp)
    }
  }
}
 81e:	60a6                	ld	ra,72(sp)
 820:	6406                	ld	s0,64(sp)
 822:	7942                	ld	s2,48(sp)
 824:	6161                	addi	sp,sp,80
 826:	8082                	ret

0000000000000828 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 828:	715d                	addi	sp,sp,-80
 82a:	ec06                	sd	ra,24(sp)
 82c:	e822                	sd	s0,16(sp)
 82e:	1000                	addi	s0,sp,32
 830:	e010                	sd	a2,0(s0)
 832:	e414                	sd	a3,8(s0)
 834:	e818                	sd	a4,16(s0)
 836:	ec1c                	sd	a5,24(s0)
 838:	03043023          	sd	a6,32(s0)
 83c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 840:	8622                	mv	a2,s0
 842:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 846:	00000097          	auipc	ra,0x0
 84a:	e16080e7          	jalr	-490(ra) # 65c <vprintf>
}
 84e:	60e2                	ld	ra,24(sp)
 850:	6442                	ld	s0,16(sp)
 852:	6161                	addi	sp,sp,80
 854:	8082                	ret

0000000000000856 <printf>:

void
printf(const char *fmt, ...)
{
 856:	711d                	addi	sp,sp,-96
 858:	ec06                	sd	ra,24(sp)
 85a:	e822                	sd	s0,16(sp)
 85c:	1000                	addi	s0,sp,32
 85e:	e40c                	sd	a1,8(s0)
 860:	e810                	sd	a2,16(s0)
 862:	ec14                	sd	a3,24(s0)
 864:	f018                	sd	a4,32(s0)
 866:	f41c                	sd	a5,40(s0)
 868:	03043823          	sd	a6,48(s0)
 86c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 870:	00840613          	addi	a2,s0,8
 874:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 878:	85aa                	mv	a1,a0
 87a:	4505                	li	a0,1
 87c:	00000097          	auipc	ra,0x0
 880:	de0080e7          	jalr	-544(ra) # 65c <vprintf>
}
 884:	60e2                	ld	ra,24(sp)
 886:	6442                	ld	s0,16(sp)
 888:	6125                	addi	sp,sp,96
 88a:	8082                	ret

000000000000088c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 88c:	1141                	addi	sp,sp,-16
 88e:	e422                	sd	s0,8(sp)
 890:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 892:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 896:	00000797          	auipc	a5,0x0
 89a:	7027b783          	ld	a5,1794(a5) # f98 <freep>
 89e:	a02d                	j	8c8 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8a0:	4618                	lw	a4,8(a2)
 8a2:	9f2d                	addw	a4,a4,a1
 8a4:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8a8:	6398                	ld	a4,0(a5)
 8aa:	6310                	ld	a2,0(a4)
 8ac:	a83d                	j	8ea <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8ae:	ff852703          	lw	a4,-8(a0)
 8b2:	9f31                	addw	a4,a4,a2
 8b4:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8b6:	ff053683          	ld	a3,-16(a0)
 8ba:	a091                	j	8fe <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8bc:	6398                	ld	a4,0(a5)
 8be:	00e7e463          	bltu	a5,a4,8c6 <free+0x3a>
 8c2:	00e6ea63          	bltu	a3,a4,8d6 <free+0x4a>
{
 8c6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8c8:	fed7fae3          	bgeu	a5,a3,8bc <free+0x30>
 8cc:	6398                	ld	a4,0(a5)
 8ce:	00e6e463          	bltu	a3,a4,8d6 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8d2:	fee7eae3          	bltu	a5,a4,8c6 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8d6:	ff852583          	lw	a1,-8(a0)
 8da:	6390                	ld	a2,0(a5)
 8dc:	02059813          	slli	a6,a1,0x20
 8e0:	01c85713          	srli	a4,a6,0x1c
 8e4:	9736                	add	a4,a4,a3
 8e6:	fae60de3          	beq	a2,a4,8a0 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8ea:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8ee:	4790                	lw	a2,8(a5)
 8f0:	02061593          	slli	a1,a2,0x20
 8f4:	01c5d713          	srli	a4,a1,0x1c
 8f8:	973e                	add	a4,a4,a5
 8fa:	fae68ae3          	beq	a3,a4,8ae <free+0x22>
    p->s.ptr = bp->s.ptr;
 8fe:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 900:	00000717          	auipc	a4,0x0
 904:	68f73c23          	sd	a5,1688(a4) # f98 <freep>
}
 908:	6422                	ld	s0,8(sp)
 90a:	0141                	addi	sp,sp,16
 90c:	8082                	ret

000000000000090e <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 90e:	7139                	addi	sp,sp,-64
 910:	fc06                	sd	ra,56(sp)
 912:	f822                	sd	s0,48(sp)
 914:	f426                	sd	s1,40(sp)
 916:	ec4e                	sd	s3,24(sp)
 918:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 91a:	02051493          	slli	s1,a0,0x20
 91e:	9081                	srli	s1,s1,0x20
 920:	04bd                	addi	s1,s1,15
 922:	8091                	srli	s1,s1,0x4
 924:	0014899b          	addiw	s3,s1,1
 928:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 92a:	00000517          	auipc	a0,0x0
 92e:	66e53503          	ld	a0,1646(a0) # f98 <freep>
 932:	c915                	beqz	a0,966 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 934:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 936:	4798                	lw	a4,8(a5)
 938:	08977f63          	bgeu	a4,s1,9d6 <malloc+0xc8>
 93c:	f04a                	sd	s2,32(sp)
 93e:	e852                	sd	s4,16(sp)
 940:	e456                	sd	s5,8(sp)
 942:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 944:	8a4e                	mv	s4,s3
 946:	0009871b          	sext.w	a4,s3
 94a:	6685                	lui	a3,0x1
 94c:	00d77363          	bgeu	a4,a3,952 <malloc+0x44>
 950:	6a05                	lui	s4,0x1
 952:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 956:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 95a:	00000917          	auipc	s2,0x0
 95e:	63e90913          	addi	s2,s2,1598 # f98 <freep>
  if(p == (char*)-1)
 962:	5afd                	li	s5,-1
 964:	a099                	j	9aa <malloc+0x9c>
 966:	f04a                	sd	s2,32(sp)
 968:	e852                	sd	s4,16(sp)
 96a:	e456                	sd	s5,8(sp)
 96c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 96e:	00000717          	auipc	a4,0x0
 972:	62a70713          	addi	a4,a4,1578 # f98 <freep>
 976:	00000797          	auipc	a5,0x0
 97a:	62a78793          	addi	a5,a5,1578 # fa0 <base>
 97e:	e31c                	sd	a5,0(a4)
 980:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 982:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 986:	bf7d                	j	944 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 988:	6398                	ld	a4,0(a5)
 98a:	e118                	sd	a4,0(a0)
 98c:	a08d                	j	9ee <malloc+0xe0>
  hp->s.size = nu;
 98e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 992:	0541                	addi	a0,a0,16
 994:	00000097          	auipc	ra,0x0
 998:	ef8080e7          	jalr	-264(ra) # 88c <free>
  return freep;
 99c:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9a0:	c13d                	beqz	a0,a06 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9a2:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9a4:	4798                	lw	a4,8(a5)
 9a6:	02977463          	bgeu	a4,s1,9ce <malloc+0xc0>
    if(p == freep)
 9aa:	00093703          	ld	a4,0(s2)
 9ae:	853e                	mv	a0,a5
 9b0:	fef719e3          	bne	a4,a5,9a2 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9b4:	8552                	mv	a0,s4
 9b6:	00000097          	auipc	ra,0x0
 9ba:	b64080e7          	jalr	-1180(ra) # 51a <sbrk>
  if(p == (char*)-1)
 9be:	fd5518e3          	bne	a0,s5,98e <malloc+0x80>
        return 0;
 9c2:	4501                	li	a0,0
 9c4:	7902                	ld	s2,32(sp)
 9c6:	6a42                	ld	s4,16(sp)
 9c8:	6aa2                	ld	s5,8(sp)
 9ca:	6b02                	ld	s6,0(sp)
 9cc:	a03d                	j	9fa <malloc+0xec>
 9ce:	7902                	ld	s2,32(sp)
 9d0:	6a42                	ld	s4,16(sp)
 9d2:	6aa2                	ld	s5,8(sp)
 9d4:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9d6:	fae489e3          	beq	s1,a4,988 <malloc+0x7a>
        p->s.size -= nunits;
 9da:	4137073b          	subw	a4,a4,s3
 9de:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9e0:	02071693          	slli	a3,a4,0x20
 9e4:	01c6d713          	srli	a4,a3,0x1c
 9e8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ea:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9ee:	00000717          	auipc	a4,0x0
 9f2:	5aa73523          	sd	a0,1450(a4) # f98 <freep>
      return (void*)(p + 1);
 9f6:	01078513          	addi	a0,a5,16
  }
}
 9fa:	70e2                	ld	ra,56(sp)
 9fc:	7442                	ld	s0,48(sp)
 9fe:	74a2                	ld	s1,40(sp)
 a00:	69e2                	ld	s3,24(sp)
 a02:	6121                	addi	sp,sp,64
 a04:	8082                	ret
 a06:	7902                	ld	s2,32(sp)
 a08:	6a42                	ld	s4,16(sp)
 a0a:	6aa2                	ld	s5,8(sp)
 a0c:	6b02                	ld	s6,0(sp)
 a0e:	b7f5                	j	9fa <malloc+0xec>
