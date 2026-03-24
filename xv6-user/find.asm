
xv6-user/_find:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <find>:
#include "xv6-user/user.h"

static char path[512];

void find(char *filename)
{
   0:	7119                	addi	sp,sp,-128
   2:	fc86                	sd	ra,120(sp)
   4:	f8a2                	sd	s0,112(sp)
   6:	ecce                	sd	s3,88(sp)
   8:	0100                	addi	s0,sp,128
   a:	89aa                	mv	s3,a0
    int fd;
    struct stat st;
    if ((fd = open(path, O_RDONLY)) < 0) {
   c:	4581                	li	a1,0
   e:	00001517          	auipc	a0,0x1
  12:	f6250513          	addi	a0,a0,-158 # f70 <path>
  16:	00000097          	auipc	ra,0x0
  1a:	4e8080e7          	jalr	1256(ra) # 4fe <open>
  1e:	02054c63          	bltz	a0,56 <find+0x56>
  22:	f4a6                	sd	s1,104(sp)
  24:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }
    if (fstat(fd, &st) < 0) {
  26:	f8840593          	addi	a1,s0,-120
  2a:	00000097          	auipc	ra,0x0
  2e:	4dc080e7          	jalr	1244(ra) # 506 <fstat>
  32:	04054063          	bltz	a0,72 <find+0x72>
        fprintf(2, "find: cannot stat %s\n", path);
        close(fd);
        return;
    }
    if (st.type != T_DIR) {
  36:	fb041703          	lh	a4,-80(s0)
  3a:	4785                	li	a5,1
  3c:	04f70f63          	beq	a4,a5,9a <find+0x9a>
        close(fd);
  40:	8526                	mv	a0,s1
  42:	00000097          	auipc	ra,0x0
  46:	4a4080e7          	jalr	1188(ra) # 4e6 <close>
        return;
  4a:	74a6                	ld	s1,104(sp)
        }
        find(filename);
    }
    close(fd);
    return;
}
  4c:	70e6                	ld	ra,120(sp)
  4e:	7446                	ld	s0,112(sp)
  50:	69e6                	ld	s3,88(sp)
  52:	6109                	addi	sp,sp,128
  54:	8082                	ret
        fprintf(2, "find: cannot open %s\n", path);
  56:	00001617          	auipc	a2,0x1
  5a:	f1a60613          	addi	a2,a2,-230 # f70 <path>
  5e:	00001597          	auipc	a1,0x1
  62:	9ca58593          	addi	a1,a1,-1590 # a28 <malloc+0x106>
  66:	4509                	li	a0,2
  68:	00000097          	auipc	ra,0x0
  6c:	7d4080e7          	jalr	2004(ra) # 83c <fprintf>
        return;
  70:	bff1                	j	4c <find+0x4c>
        fprintf(2, "find: cannot stat %s\n", path);
  72:	00001617          	auipc	a2,0x1
  76:	efe60613          	addi	a2,a2,-258 # f70 <path>
  7a:	00001597          	auipc	a1,0x1
  7e:	9ce58593          	addi	a1,a1,-1586 # a48 <malloc+0x126>
  82:	4509                	li	a0,2
  84:	00000097          	auipc	ra,0x0
  88:	7b8080e7          	jalr	1976(ra) # 83c <fprintf>
        close(fd);
  8c:	8526                	mv	a0,s1
  8e:	00000097          	auipc	ra,0x0
  92:	458080e7          	jalr	1112(ra) # 4e6 <close>
        return;
  96:	74a6                	ld	s1,104(sp)
  98:	bf55                	j	4c <find+0x4c>
    if (strlen(path) + 255 + 2 > sizeof(path)) {
  9a:	00001517          	auipc	a0,0x1
  9e:	ed650513          	addi	a0,a0,-298 # f70 <path>
  a2:	00000097          	auipc	ra,0x0
  a6:	1d6080e7          	jalr	470(ra) # 278 <strlen>
  aa:	1015051b          	addiw	a0,a0,257
  ae:	20000793          	li	a5,512
  b2:	0aa7e463          	bltu	a5,a0,15a <find+0x15a>
  b6:	f0ca                	sd	s2,96(sp)
  b8:	e8d2                	sd	s4,80(sp)
  ba:	e4d6                	sd	s5,72(sp)
  bc:	e0da                	sd	s6,64(sp)
    char *p = path + strlen(path) - 1;
  be:	00001917          	auipc	s2,0x1
  c2:	eb290913          	addi	s2,s2,-334 # f70 <path>
  c6:	854a                	mv	a0,s2
  c8:	00000097          	auipc	ra,0x0
  cc:	1b0080e7          	jalr	432(ra) # 278 <strlen>
  d0:	1502                	slli	a0,a0,0x20
  d2:	9101                	srli	a0,a0,0x20
  d4:	fff50793          	addi	a5,a0,-1
  d8:	993e                	add	s2,s2,a5
    if (*p != '/') {
  da:	00094703          	lbu	a4,0(s2)
  de:	02f00793          	li	a5,47
  e2:	00f70963          	beq	a4,a5,f4 <find+0xf4>
        *++p = '/';
  e6:	00f900a3          	sb	a5,1(s2)
  ea:	00001917          	auipc	s2,0x1
  ee:	e8690913          	addi	s2,s2,-378 # f70 <path>
  f2:	992a                	add	s2,s2,a0
    p++;
  f4:	0905                	addi	s2,s2,1
    while (readdir(fd, &st)) {
  f6:	f8840a13          	addi	s4,s0,-120
        if (strcmp(p, ".") == 0 || strcmp(p, "..") == 0) {
  fa:	00001a97          	auipc	s5,0x1
  fe:	97ea8a93          	addi	s5,s5,-1666 # a78 <malloc+0x156>
 102:	00001b17          	auipc	s6,0x1
 106:	97eb0b13          	addi	s6,s6,-1666 # a80 <malloc+0x15e>
    while (readdir(fd, &st)) {
 10a:	85d2                	mv	a1,s4
 10c:	8526                	mv	a0,s1
 10e:	00000097          	auipc	ra,0x0
 112:	44a080e7          	jalr	1098(ra) # 558 <readdir>
 116:	c141                	beqz	a0,196 <find+0x196>
        strcpy(p, st.name);
 118:	85d2                	mv	a1,s4
 11a:	854a                	mv	a0,s2
 11c:	00000097          	auipc	ra,0x0
 120:	0e6080e7          	jalr	230(ra) # 202 <strcpy>
        if (strcmp(p, ".") == 0 || strcmp(p, "..") == 0) {
 124:	85d6                	mv	a1,s5
 126:	854a                	mv	a0,s2
 128:	00000097          	auipc	ra,0x0
 12c:	124080e7          	jalr	292(ra) # 24c <strcmp>
 130:	dd69                	beqz	a0,10a <find+0x10a>
 132:	85da                	mv	a1,s6
 134:	854a                	mv	a0,s2
 136:	00000097          	auipc	ra,0x0
 13a:	116080e7          	jalr	278(ra) # 24c <strcmp>
 13e:	d571                	beqz	a0,10a <find+0x10a>
        if (strcmp(p, filename) == 0) {
 140:	85ce                	mv	a1,s3
 142:	854a                	mv	a0,s2
 144:	00000097          	auipc	ra,0x0
 148:	108080e7          	jalr	264(ra) # 24c <strcmp>
 14c:	c51d                	beqz	a0,17a <find+0x17a>
        find(filename);
 14e:	854e                	mv	a0,s3
 150:	00000097          	auipc	ra,0x0
 154:	eb0080e7          	jalr	-336(ra) # 0 <find>
 158:	bf4d                	j	10a <find+0x10a>
        fprintf(2, "find: path too long\n");
 15a:	00001597          	auipc	a1,0x1
 15e:	90658593          	addi	a1,a1,-1786 # a60 <malloc+0x13e>
 162:	4509                	li	a0,2
 164:	00000097          	auipc	ra,0x0
 168:	6d8080e7          	jalr	1752(ra) # 83c <fprintf>
        close(fd);
 16c:	8526                	mv	a0,s1
 16e:	00000097          	auipc	ra,0x0
 172:	378080e7          	jalr	888(ra) # 4e6 <close>
        return;
 176:	74a6                	ld	s1,104(sp)
 178:	bdd1                	j	4c <find+0x4c>
            fprintf(1, "%s\n", path);
 17a:	00001617          	auipc	a2,0x1
 17e:	df660613          	addi	a2,a2,-522 # f70 <path>
 182:	00001597          	auipc	a1,0x1
 186:	90658593          	addi	a1,a1,-1786 # a88 <malloc+0x166>
 18a:	4505                	li	a0,1
 18c:	00000097          	auipc	ra,0x0
 190:	6b0080e7          	jalr	1712(ra) # 83c <fprintf>
 194:	bf6d                	j	14e <find+0x14e>
    close(fd);
 196:	8526                	mv	a0,s1
 198:	00000097          	auipc	ra,0x0
 19c:	34e080e7          	jalr	846(ra) # 4e6 <close>
 1a0:	74a6                	ld	s1,104(sp)
 1a2:	7906                	ld	s2,96(sp)
 1a4:	6a46                	ld	s4,80(sp)
 1a6:	6aa6                	ld	s5,72(sp)
 1a8:	6b06                	ld	s6,64(sp)
    return;
 1aa:	b54d                	j	4c <find+0x4c>

00000000000001ac <main>:


int main(int argc, char *argv[])
{
 1ac:	1101                	addi	sp,sp,-32
 1ae:	ec06                	sd	ra,24(sp)
 1b0:	e822                	sd	s0,16(sp)
 1b2:	1000                	addi	s0,sp,32
    if (argc < 3) {
 1b4:	4789                	li	a5,2
 1b6:	02a7c163          	blt	a5,a0,1d8 <main+0x2c>
 1ba:	e426                	sd	s1,8(sp)
        fprintf(2, "Usage: find DIR FILENAME\n");
 1bc:	00001597          	auipc	a1,0x1
 1c0:	8d458593          	addi	a1,a1,-1836 # a90 <malloc+0x16e>
 1c4:	4509                	li	a0,2
 1c6:	00000097          	auipc	ra,0x0
 1ca:	676080e7          	jalr	1654(ra) # 83c <fprintf>
        exit(0);
 1ce:	4501                	li	a0,0
 1d0:	00000097          	auipc	ra,0x0
 1d4:	2ea080e7          	jalr	746(ra) # 4ba <exit>
 1d8:	e426                	sd	s1,8(sp)
 1da:	84ae                	mv	s1,a1
    } else {
        strcpy(path, argv[1]);
 1dc:	658c                	ld	a1,8(a1)
 1de:	00001517          	auipc	a0,0x1
 1e2:	d9250513          	addi	a0,a0,-622 # f70 <path>
 1e6:	00000097          	auipc	ra,0x0
 1ea:	01c080e7          	jalr	28(ra) # 202 <strcpy>
        find(argv[2]);
 1ee:	6888                	ld	a0,16(s1)
 1f0:	00000097          	auipc	ra,0x0
 1f4:	e10080e7          	jalr	-496(ra) # 0 <find>
    }
    exit(0);
 1f8:	4501                	li	a0,0
 1fa:	00000097          	auipc	ra,0x0
 1fe:	2c0080e7          	jalr	704(ra) # 4ba <exit>

0000000000000202 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 202:	1141                	addi	sp,sp,-16
 204:	e422                	sd	s0,8(sp)
 206:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 208:	87aa                	mv	a5,a0
 20a:	0585                	addi	a1,a1,1
 20c:	0785                	addi	a5,a5,1
 20e:	fff5c703          	lbu	a4,-1(a1)
 212:	fee78fa3          	sb	a4,-1(a5)
 216:	fb75                	bnez	a4,20a <strcpy+0x8>
    ;
  return os;
}
 218:	6422                	ld	s0,8(sp)
 21a:	0141                	addi	sp,sp,16
 21c:	8082                	ret

000000000000021e <strcat>:

char*
strcat(char *s, const char *t)
{
 21e:	1141                	addi	sp,sp,-16
 220:	e422                	sd	s0,8(sp)
 222:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 224:	00054783          	lbu	a5,0(a0)
 228:	c385                	beqz	a5,248 <strcat+0x2a>
 22a:	87aa                	mv	a5,a0
    s++;
 22c:	0785                	addi	a5,a5,1
  while(*s)
 22e:	0007c703          	lbu	a4,0(a5)
 232:	ff6d                	bnez	a4,22c <strcat+0xe>
  while((*s++ = *t++))
 234:	0585                	addi	a1,a1,1
 236:	0785                	addi	a5,a5,1
 238:	fff5c703          	lbu	a4,-1(a1)
 23c:	fee78fa3          	sb	a4,-1(a5)
 240:	fb75                	bnez	a4,234 <strcat+0x16>
    ;
  return os;
}
 242:	6422                	ld	s0,8(sp)
 244:	0141                	addi	sp,sp,16
 246:	8082                	ret
  while(*s)
 248:	87aa                	mv	a5,a0
 24a:	b7ed                	j	234 <strcat+0x16>

000000000000024c <strcmp>:


int
strcmp(const char *p, const char *q)
{
 24c:	1141                	addi	sp,sp,-16
 24e:	e422                	sd	s0,8(sp)
 250:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 252:	00054783          	lbu	a5,0(a0)
 256:	cb91                	beqz	a5,26a <strcmp+0x1e>
 258:	0005c703          	lbu	a4,0(a1)
 25c:	00f71763          	bne	a4,a5,26a <strcmp+0x1e>
    p++, q++;
 260:	0505                	addi	a0,a0,1
 262:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 264:	00054783          	lbu	a5,0(a0)
 268:	fbe5                	bnez	a5,258 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 26a:	0005c503          	lbu	a0,0(a1)
}
 26e:	40a7853b          	subw	a0,a5,a0
 272:	6422                	ld	s0,8(sp)
 274:	0141                	addi	sp,sp,16
 276:	8082                	ret

0000000000000278 <strlen>:

uint
strlen(const char *s)
{
 278:	1141                	addi	sp,sp,-16
 27a:	e422                	sd	s0,8(sp)
 27c:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 27e:	00054783          	lbu	a5,0(a0)
 282:	cf91                	beqz	a5,29e <strlen+0x26>
 284:	0505                	addi	a0,a0,1
 286:	87aa                	mv	a5,a0
 288:	86be                	mv	a3,a5
 28a:	0785                	addi	a5,a5,1
 28c:	fff7c703          	lbu	a4,-1(a5)
 290:	ff65                	bnez	a4,288 <strlen+0x10>
 292:	40a6853b          	subw	a0,a3,a0
 296:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 298:	6422                	ld	s0,8(sp)
 29a:	0141                	addi	sp,sp,16
 29c:	8082                	ret
  for(n = 0; s[n]; n++)
 29e:	4501                	li	a0,0
 2a0:	bfe5                	j	298 <strlen+0x20>

00000000000002a2 <memset>:

void*
memset(void *dst, int c, uint n)
{
 2a2:	1141                	addi	sp,sp,-16
 2a4:	e422                	sd	s0,8(sp)
 2a6:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2a8:	ca19                	beqz	a2,2be <memset+0x1c>
 2aa:	87aa                	mv	a5,a0
 2ac:	1602                	slli	a2,a2,0x20
 2ae:	9201                	srli	a2,a2,0x20
 2b0:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2b4:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2b8:	0785                	addi	a5,a5,1
 2ba:	fee79de3          	bne	a5,a4,2b4 <memset+0x12>
  }
  return dst;
}
 2be:	6422                	ld	s0,8(sp)
 2c0:	0141                	addi	sp,sp,16
 2c2:	8082                	ret

00000000000002c4 <strchr>:

char*
strchr(const char *s, char c)
{
 2c4:	1141                	addi	sp,sp,-16
 2c6:	e422                	sd	s0,8(sp)
 2c8:	0800                	addi	s0,sp,16
  for(; *s; s++)
 2ca:	00054783          	lbu	a5,0(a0)
 2ce:	cb99                	beqz	a5,2e4 <strchr+0x20>
    if(*s == c)
 2d0:	00f58763          	beq	a1,a5,2de <strchr+0x1a>
  for(; *s; s++)
 2d4:	0505                	addi	a0,a0,1
 2d6:	00054783          	lbu	a5,0(a0)
 2da:	fbfd                	bnez	a5,2d0 <strchr+0xc>
      return (char*)s;
  return 0;
 2dc:	4501                	li	a0,0
}
 2de:	6422                	ld	s0,8(sp)
 2e0:	0141                	addi	sp,sp,16
 2e2:	8082                	ret
  return 0;
 2e4:	4501                	li	a0,0
 2e6:	bfe5                	j	2de <strchr+0x1a>

00000000000002e8 <gets>:

char*
gets(char *buf, int max)
{
 2e8:	711d                	addi	sp,sp,-96
 2ea:	ec86                	sd	ra,88(sp)
 2ec:	e8a2                	sd	s0,80(sp)
 2ee:	e4a6                	sd	s1,72(sp)
 2f0:	e0ca                	sd	s2,64(sp)
 2f2:	fc4e                	sd	s3,56(sp)
 2f4:	f852                	sd	s4,48(sp)
 2f6:	f456                	sd	s5,40(sp)
 2f8:	f05a                	sd	s6,32(sp)
 2fa:	ec5e                	sd	s7,24(sp)
 2fc:	e862                	sd	s8,16(sp)
 2fe:	1080                	addi	s0,sp,96
 300:	8baa                	mv	s7,a0
 302:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 304:	892a                	mv	s2,a0
 306:	4481                	li	s1,0
    cc = read(0, &c, 1);
 308:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 30c:	4b29                	li	s6,10
 30e:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 310:	89a6                	mv	s3,s1
 312:	2485                	addiw	s1,s1,1
 314:	0344d763          	bge	s1,s4,342 <gets+0x5a>
    cc = read(0, &c, 1);
 318:	4605                	li	a2,1
 31a:	85d6                	mv	a1,s5
 31c:	4501                	li	a0,0
 31e:	00000097          	auipc	ra,0x0
 322:	1b6080e7          	jalr	438(ra) # 4d4 <read>
    if(cc < 1)
 326:	00a05e63          	blez	a0,342 <gets+0x5a>
    buf[i++] = c;
 32a:	faf44783          	lbu	a5,-81(s0)
 32e:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 332:	01678763          	beq	a5,s6,340 <gets+0x58>
 336:	0905                	addi	s2,s2,1
 338:	fd879ce3          	bne	a5,s8,310 <gets+0x28>
    buf[i++] = c;
 33c:	89a6                	mv	s3,s1
 33e:	a011                	j	342 <gets+0x5a>
 340:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 342:	99de                	add	s3,s3,s7
 344:	00098023          	sb	zero,0(s3)
  return buf;
}
 348:	855e                	mv	a0,s7
 34a:	60e6                	ld	ra,88(sp)
 34c:	6446                	ld	s0,80(sp)
 34e:	64a6                	ld	s1,72(sp)
 350:	6906                	ld	s2,64(sp)
 352:	79e2                	ld	s3,56(sp)
 354:	7a42                	ld	s4,48(sp)
 356:	7aa2                	ld	s5,40(sp)
 358:	7b02                	ld	s6,32(sp)
 35a:	6be2                	ld	s7,24(sp)
 35c:	6c42                	ld	s8,16(sp)
 35e:	6125                	addi	sp,sp,96
 360:	8082                	ret

0000000000000362 <stat>:

int
stat(const char *n, struct stat *st)
{
 362:	1101                	addi	sp,sp,-32
 364:	ec06                	sd	ra,24(sp)
 366:	e822                	sd	s0,16(sp)
 368:	e04a                	sd	s2,0(sp)
 36a:	1000                	addi	s0,sp,32
 36c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 36e:	4581                	li	a1,0
 370:	00000097          	auipc	ra,0x0
 374:	18e080e7          	jalr	398(ra) # 4fe <open>
  if(fd < 0)
 378:	02054663          	bltz	a0,3a4 <stat+0x42>
 37c:	e426                	sd	s1,8(sp)
 37e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 380:	85ca                	mv	a1,s2
 382:	00000097          	auipc	ra,0x0
 386:	184080e7          	jalr	388(ra) # 506 <fstat>
 38a:	892a                	mv	s2,a0
  close(fd);
 38c:	8526                	mv	a0,s1
 38e:	00000097          	auipc	ra,0x0
 392:	158080e7          	jalr	344(ra) # 4e6 <close>
  return r;
 396:	64a2                	ld	s1,8(sp)
}
 398:	854a                	mv	a0,s2
 39a:	60e2                	ld	ra,24(sp)
 39c:	6442                	ld	s0,16(sp)
 39e:	6902                	ld	s2,0(sp)
 3a0:	6105                	addi	sp,sp,32
 3a2:	8082                	ret
    return -1;
 3a4:	597d                	li	s2,-1
 3a6:	bfcd                	j	398 <stat+0x36>

00000000000003a8 <atoi>:

int
atoi(const char *s)
{
 3a8:	1141                	addi	sp,sp,-16
 3aa:	e422                	sd	s0,8(sp)
 3ac:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 3ae:	00054703          	lbu	a4,0(a0)
 3b2:	02d00793          	li	a5,45
  int neg = 1;
 3b6:	4585                	li	a1,1
  if (*s == '-') {
 3b8:	04f70363          	beq	a4,a5,3fe <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 3bc:	00054703          	lbu	a4,0(a0)
 3c0:	fd07079b          	addiw	a5,a4,-48
 3c4:	0ff7f793          	zext.b	a5,a5
 3c8:	46a5                	li	a3,9
 3ca:	02f6ed63          	bltu	a3,a5,404 <atoi+0x5c>
  n = 0;
 3ce:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 3d0:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 3d2:	0505                	addi	a0,a0,1
 3d4:	0026979b          	slliw	a5,a3,0x2
 3d8:	9fb5                	addw	a5,a5,a3
 3da:	0017979b          	slliw	a5,a5,0x1
 3de:	9fb9                	addw	a5,a5,a4
 3e0:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 3e4:	00054703          	lbu	a4,0(a0)
 3e8:	fd07079b          	addiw	a5,a4,-48
 3ec:	0ff7f793          	zext.b	a5,a5
 3f0:	fef671e3          	bgeu	a2,a5,3d2 <atoi+0x2a>
  return n * neg;
}
 3f4:	02d5853b          	mulw	a0,a1,a3
 3f8:	6422                	ld	s0,8(sp)
 3fa:	0141                	addi	sp,sp,16
 3fc:	8082                	ret
    s++;
 3fe:	0505                	addi	a0,a0,1
    neg = -1;
 400:	55fd                	li	a1,-1
 402:	bf6d                	j	3bc <atoi+0x14>
  n = 0;
 404:	4681                	li	a3,0
 406:	b7fd                	j	3f4 <atoi+0x4c>

0000000000000408 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 408:	1141                	addi	sp,sp,-16
 40a:	e422                	sd	s0,8(sp)
 40c:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 40e:	02b57463          	bgeu	a0,a1,436 <memmove+0x2e>
    while(n-- > 0)
 412:	00c05f63          	blez	a2,430 <memmove+0x28>
 416:	1602                	slli	a2,a2,0x20
 418:	9201                	srli	a2,a2,0x20
 41a:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 41e:	872a                	mv	a4,a0
      *dst++ = *src++;
 420:	0585                	addi	a1,a1,1
 422:	0705                	addi	a4,a4,1
 424:	fff5c683          	lbu	a3,-1(a1)
 428:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 42c:	fef71ae3          	bne	a4,a5,420 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 430:	6422                	ld	s0,8(sp)
 432:	0141                	addi	sp,sp,16
 434:	8082                	ret
    dst += n;
 436:	00c50733          	add	a4,a0,a2
    src += n;
 43a:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 43c:	fec05ae3          	blez	a2,430 <memmove+0x28>
 440:	fff6079b          	addiw	a5,a2,-1
 444:	1782                	slli	a5,a5,0x20
 446:	9381                	srli	a5,a5,0x20
 448:	fff7c793          	not	a5,a5
 44c:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 44e:	15fd                	addi	a1,a1,-1
 450:	177d                	addi	a4,a4,-1
 452:	0005c683          	lbu	a3,0(a1)
 456:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 45a:	fee79ae3          	bne	a5,a4,44e <memmove+0x46>
 45e:	bfc9                	j	430 <memmove+0x28>

0000000000000460 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 460:	1141                	addi	sp,sp,-16
 462:	e422                	sd	s0,8(sp)
 464:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 466:	ca05                	beqz	a2,496 <memcmp+0x36>
 468:	fff6069b          	addiw	a3,a2,-1
 46c:	1682                	slli	a3,a3,0x20
 46e:	9281                	srli	a3,a3,0x20
 470:	0685                	addi	a3,a3,1
 472:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 474:	00054783          	lbu	a5,0(a0)
 478:	0005c703          	lbu	a4,0(a1)
 47c:	00e79863          	bne	a5,a4,48c <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 480:	0505                	addi	a0,a0,1
    p2++;
 482:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 484:	fed518e3          	bne	a0,a3,474 <memcmp+0x14>
  }
  return 0;
 488:	4501                	li	a0,0
 48a:	a019                	j	490 <memcmp+0x30>
      return *p1 - *p2;
 48c:	40e7853b          	subw	a0,a5,a4
}
 490:	6422                	ld	s0,8(sp)
 492:	0141                	addi	sp,sp,16
 494:	8082                	ret
  return 0;
 496:	4501                	li	a0,0
 498:	bfe5                	j	490 <memcmp+0x30>

000000000000049a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 49a:	1141                	addi	sp,sp,-16
 49c:	e406                	sd	ra,8(sp)
 49e:	e022                	sd	s0,0(sp)
 4a0:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 4a2:	00000097          	auipc	ra,0x0
 4a6:	f66080e7          	jalr	-154(ra) # 408 <memmove>
}
 4aa:	60a2                	ld	ra,8(sp)
 4ac:	6402                	ld	s0,0(sp)
 4ae:	0141                	addi	sp,sp,16
 4b0:	8082                	ret

00000000000004b2 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 4b2:	4885                	li	a7,1
 ecall
 4b4:	00000073          	ecall
 ret
 4b8:	8082                	ret

00000000000004ba <exit>:
.global exit
exit:
 li a7, SYS_exit
 4ba:	05d00893          	li	a7,93
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <wait>:
.global wait
wait:
 li a7, SYS_wait
 4c4:	488d                	li	a7,3
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4cc:	4891                	li	a7,4
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <read>:
.global read
read:
 li a7, SYS_read
 4d4:	4895                	li	a7,5
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <write>:
.global write
write:
 li a7, SYS_write
 4dc:	04000893          	li	a7,64
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <close>:
.global close
close:
 li a7, SYS_close
 4e6:	48d5                	li	a7,21
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <kill>:
.global kill
kill:
 li a7, SYS_kill
 4ee:	4899                	li	a7,6
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4f6:	489d                	li	a7,7
 ecall
 4f8:	00000073          	ecall
 ret
 4fc:	8082                	ret

00000000000004fe <open>:
.global open
open:
 li a7, SYS_open
 4fe:	48bd                	li	a7,15
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 506:	48a1                	li	a7,8
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 50e:	48d1                	li	a7,20
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 516:	48a5                	li	a7,9
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <dup>:
.global dup
dup:
 li a7, SYS_dup
 51e:	48a9                	li	a7,10
 ecall
 520:	00000073          	ecall
 ret
 524:	8082                	ret

0000000000000526 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 526:	0ac00893          	li	a7,172
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 530:	48b1                	li	a7,12
 ecall
 532:	00000073          	ecall
 ret
 536:	8082                	ret

0000000000000538 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 538:	48b5                	li	a7,13
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 540:	48b9                	li	a7,14
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 548:	48d9                	li	a7,22
 ecall
 54a:	00000073          	ecall
 ret
 54e:	8082                	ret

0000000000000550 <dev>:
.global dev
dev:
 li a7, SYS_dev
 550:	48dd                	li	a7,23
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 558:	48e1                	li	a7,24
 ecall
 55a:	00000073          	ecall
 ret
 55e:	8082                	ret

0000000000000560 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 560:	48c5                	li	a7,17
 ecall
 562:	00000073          	ecall
 ret
 566:	8082                	ret

0000000000000568 <remove>:
.global remove
remove:
 li a7, SYS_remove
 568:	48c5                	li	a7,17
 ecall
 56a:	00000073          	ecall
 ret
 56e:	8082                	ret

0000000000000570 <trace>:
.global trace
trace:
 li a7, SYS_trace
 570:	48c9                	li	a7,18
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 578:	48cd                	li	a7,19
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <rename>:
.global rename
rename:
 li a7, SYS_rename
 580:	48e9                	li	a7,26
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 588:	48ed                	li	a7,27
 ecall
 58a:	00000073          	ecall
 ret
 58e:	8082                	ret

0000000000000590 <times>:
.global times
times:
 li a7, SYS_times
 590:	09900893          	li	a7,153
 ecall
 594:	00000073          	ecall
 ret
 598:	8082                	ret

000000000000059a <uname>:
.global uname
uname:
 li a7, SYS_uname
 59a:	0a000893          	li	a7,160
 ecall
 59e:	00000073          	ecall
 ret
 5a2:	8082                	ret

00000000000005a4 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5a4:	1101                	addi	sp,sp,-32
 5a6:	ec06                	sd	ra,24(sp)
 5a8:	e822                	sd	s0,16(sp)
 5aa:	1000                	addi	s0,sp,32
 5ac:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5b0:	4605                	li	a2,1
 5b2:	fef40593          	addi	a1,s0,-17
 5b6:	00000097          	auipc	ra,0x0
 5ba:	f26080e7          	jalr	-218(ra) # 4dc <write>
}
 5be:	60e2                	ld	ra,24(sp)
 5c0:	6442                	ld	s0,16(sp)
 5c2:	6105                	addi	sp,sp,32
 5c4:	8082                	ret

00000000000005c6 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5c6:	7139                	addi	sp,sp,-64
 5c8:	fc06                	sd	ra,56(sp)
 5ca:	f822                	sd	s0,48(sp)
 5cc:	f426                	sd	s1,40(sp)
 5ce:	ec4e                	sd	s3,24(sp)
 5d0:	0080                	addi	s0,sp,64
 5d2:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5d4:	c299                	beqz	a3,5da <printint+0x14>
 5d6:	0805c963          	bltz	a1,668 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5da:	2581                	sext.w	a1,a1
  neg = 0;
 5dc:	4881                	li	a7,0
  }

  i = 0;
 5de:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5e2:	86ce                	mv	a3,s3
  i = 0;
 5e4:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5e6:	2601                	sext.w	a2,a2
 5e8:	00000517          	auipc	a0,0x0
 5ec:	52850513          	addi	a0,a0,1320 # b10 <digits>
 5f0:	883a                	mv	a6,a4
 5f2:	2705                	addiw	a4,a4,1
 5f4:	02c5f7bb          	remuw	a5,a1,a2
 5f8:	1782                	slli	a5,a5,0x20
 5fa:	9381                	srli	a5,a5,0x20
 5fc:	97aa                	add	a5,a5,a0
 5fe:	0007c783          	lbu	a5,0(a5)
 602:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 606:	0005879b          	sext.w	a5,a1
 60a:	02c5d5bb          	divuw	a1,a1,a2
 60e:	0685                	addi	a3,a3,1
 610:	fec7f0e3          	bgeu	a5,a2,5f0 <printint+0x2a>
  if(neg)
 614:	00088c63          	beqz	a7,62c <printint+0x66>
    buf[i++] = '-';
 618:	fd070793          	addi	a5,a4,-48
 61c:	00878733          	add	a4,a5,s0
 620:	02d00793          	li	a5,45
 624:	fef70823          	sb	a5,-16(a4)
 628:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 62c:	02e05863          	blez	a4,65c <printint+0x96>
 630:	f04a                	sd	s2,32(sp)
 632:	fc040913          	addi	s2,s0,-64
 636:	993a                	add	s2,s2,a4
 638:	19fd                	addi	s3,s3,-1
 63a:	99ba                	add	s3,s3,a4
 63c:	377d                	addiw	a4,a4,-1
 63e:	1702                	slli	a4,a4,0x20
 640:	9301                	srli	a4,a4,0x20
 642:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 646:	fff94583          	lbu	a1,-1(s2)
 64a:	8526                	mv	a0,s1
 64c:	00000097          	auipc	ra,0x0
 650:	f58080e7          	jalr	-168(ra) # 5a4 <putc>
  while(--i >= 0)
 654:	197d                	addi	s2,s2,-1
 656:	ff3918e3          	bne	s2,s3,646 <printint+0x80>
 65a:	7902                	ld	s2,32(sp)
}
 65c:	70e2                	ld	ra,56(sp)
 65e:	7442                	ld	s0,48(sp)
 660:	74a2                	ld	s1,40(sp)
 662:	69e2                	ld	s3,24(sp)
 664:	6121                	addi	sp,sp,64
 666:	8082                	ret
    x = -xx;
 668:	40b005bb          	negw	a1,a1
    neg = 1;
 66c:	4885                	li	a7,1
    x = -xx;
 66e:	bf85                	j	5de <printint+0x18>

0000000000000670 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 670:	715d                	addi	sp,sp,-80
 672:	e486                	sd	ra,72(sp)
 674:	e0a2                	sd	s0,64(sp)
 676:	f84a                	sd	s2,48(sp)
 678:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 67a:	0005c903          	lbu	s2,0(a1)
 67e:	1a090a63          	beqz	s2,832 <vprintf+0x1c2>
 682:	fc26                	sd	s1,56(sp)
 684:	f44e                	sd	s3,40(sp)
 686:	f052                	sd	s4,32(sp)
 688:	ec56                	sd	s5,24(sp)
 68a:	e85a                	sd	s6,16(sp)
 68c:	e45e                	sd	s7,8(sp)
 68e:	8aaa                	mv	s5,a0
 690:	8bb2                	mv	s7,a2
 692:	00158493          	addi	s1,a1,1
  state = 0;
 696:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 698:	02500a13          	li	s4,37
 69c:	4b55                	li	s6,21
 69e:	a839                	j	6bc <vprintf+0x4c>
        putc(fd, c);
 6a0:	85ca                	mv	a1,s2
 6a2:	8556                	mv	a0,s5
 6a4:	00000097          	auipc	ra,0x0
 6a8:	f00080e7          	jalr	-256(ra) # 5a4 <putc>
 6ac:	a019                	j	6b2 <vprintf+0x42>
    } else if(state == '%'){
 6ae:	01498d63          	beq	s3,s4,6c8 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6b2:	0485                	addi	s1,s1,1
 6b4:	fff4c903          	lbu	s2,-1(s1)
 6b8:	16090763          	beqz	s2,826 <vprintf+0x1b6>
    if(state == 0){
 6bc:	fe0999e3          	bnez	s3,6ae <vprintf+0x3e>
      if(c == '%'){
 6c0:	ff4910e3          	bne	s2,s4,6a0 <vprintf+0x30>
        state = '%';
 6c4:	89d2                	mv	s3,s4
 6c6:	b7f5                	j	6b2 <vprintf+0x42>
      if(c == 'd'){
 6c8:	13490463          	beq	s2,s4,7f0 <vprintf+0x180>
 6cc:	f9d9079b          	addiw	a5,s2,-99
 6d0:	0ff7f793          	zext.b	a5,a5
 6d4:	12fb6763          	bltu	s6,a5,802 <vprintf+0x192>
 6d8:	f9d9079b          	addiw	a5,s2,-99
 6dc:	0ff7f713          	zext.b	a4,a5
 6e0:	12eb6163          	bltu	s6,a4,802 <vprintf+0x192>
 6e4:	00271793          	slli	a5,a4,0x2
 6e8:	00000717          	auipc	a4,0x0
 6ec:	3d070713          	addi	a4,a4,976 # ab8 <malloc+0x196>
 6f0:	97ba                	add	a5,a5,a4
 6f2:	439c                	lw	a5,0(a5)
 6f4:	97ba                	add	a5,a5,a4
 6f6:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6f8:	008b8913          	addi	s2,s7,8
 6fc:	4685                	li	a3,1
 6fe:	4629                	li	a2,10
 700:	000ba583          	lw	a1,0(s7)
 704:	8556                	mv	a0,s5
 706:	00000097          	auipc	ra,0x0
 70a:	ec0080e7          	jalr	-320(ra) # 5c6 <printint>
 70e:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 710:	4981                	li	s3,0
 712:	b745                	j	6b2 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 714:	008b8913          	addi	s2,s7,8
 718:	4681                	li	a3,0
 71a:	4629                	li	a2,10
 71c:	000ba583          	lw	a1,0(s7)
 720:	8556                	mv	a0,s5
 722:	00000097          	auipc	ra,0x0
 726:	ea4080e7          	jalr	-348(ra) # 5c6 <printint>
 72a:	8bca                	mv	s7,s2
      state = 0;
 72c:	4981                	li	s3,0
 72e:	b751                	j	6b2 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 730:	008b8913          	addi	s2,s7,8
 734:	4681                	li	a3,0
 736:	4641                	li	a2,16
 738:	000ba583          	lw	a1,0(s7)
 73c:	8556                	mv	a0,s5
 73e:	00000097          	auipc	ra,0x0
 742:	e88080e7          	jalr	-376(ra) # 5c6 <printint>
 746:	8bca                	mv	s7,s2
      state = 0;
 748:	4981                	li	s3,0
 74a:	b7a5                	j	6b2 <vprintf+0x42>
 74c:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 74e:	008b8c13          	addi	s8,s7,8
 752:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 756:	03000593          	li	a1,48
 75a:	8556                	mv	a0,s5
 75c:	00000097          	auipc	ra,0x0
 760:	e48080e7          	jalr	-440(ra) # 5a4 <putc>
  putc(fd, 'x');
 764:	07800593          	li	a1,120
 768:	8556                	mv	a0,s5
 76a:	00000097          	auipc	ra,0x0
 76e:	e3a080e7          	jalr	-454(ra) # 5a4 <putc>
 772:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 774:	00000b97          	auipc	s7,0x0
 778:	39cb8b93          	addi	s7,s7,924 # b10 <digits>
 77c:	03c9d793          	srli	a5,s3,0x3c
 780:	97de                	add	a5,a5,s7
 782:	0007c583          	lbu	a1,0(a5)
 786:	8556                	mv	a0,s5
 788:	00000097          	auipc	ra,0x0
 78c:	e1c080e7          	jalr	-484(ra) # 5a4 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 790:	0992                	slli	s3,s3,0x4
 792:	397d                	addiw	s2,s2,-1
 794:	fe0914e3          	bnez	s2,77c <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 798:	8be2                	mv	s7,s8
      state = 0;
 79a:	4981                	li	s3,0
 79c:	6c02                	ld	s8,0(sp)
 79e:	bf11                	j	6b2 <vprintf+0x42>
        s = va_arg(ap, char*);
 7a0:	008b8993          	addi	s3,s7,8
 7a4:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7a8:	02090163          	beqz	s2,7ca <vprintf+0x15a>
        while(*s != 0){
 7ac:	00094583          	lbu	a1,0(s2)
 7b0:	c9a5                	beqz	a1,820 <vprintf+0x1b0>
          putc(fd, *s);
 7b2:	8556                	mv	a0,s5
 7b4:	00000097          	auipc	ra,0x0
 7b8:	df0080e7          	jalr	-528(ra) # 5a4 <putc>
          s++;
 7bc:	0905                	addi	s2,s2,1
        while(*s != 0){
 7be:	00094583          	lbu	a1,0(s2)
 7c2:	f9e5                	bnez	a1,7b2 <vprintf+0x142>
        s = va_arg(ap, char*);
 7c4:	8bce                	mv	s7,s3
      state = 0;
 7c6:	4981                	li	s3,0
 7c8:	b5ed                	j	6b2 <vprintf+0x42>
          s = "(null)";
 7ca:	00000917          	auipc	s2,0x0
 7ce:	2e690913          	addi	s2,s2,742 # ab0 <malloc+0x18e>
        while(*s != 0){
 7d2:	02800593          	li	a1,40
 7d6:	bff1                	j	7b2 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7d8:	008b8913          	addi	s2,s7,8
 7dc:	000bc583          	lbu	a1,0(s7)
 7e0:	8556                	mv	a0,s5
 7e2:	00000097          	auipc	ra,0x0
 7e6:	dc2080e7          	jalr	-574(ra) # 5a4 <putc>
 7ea:	8bca                	mv	s7,s2
      state = 0;
 7ec:	4981                	li	s3,0
 7ee:	b5d1                	j	6b2 <vprintf+0x42>
        putc(fd, c);
 7f0:	02500593          	li	a1,37
 7f4:	8556                	mv	a0,s5
 7f6:	00000097          	auipc	ra,0x0
 7fa:	dae080e7          	jalr	-594(ra) # 5a4 <putc>
      state = 0;
 7fe:	4981                	li	s3,0
 800:	bd4d                	j	6b2 <vprintf+0x42>
        putc(fd, '%');
 802:	02500593          	li	a1,37
 806:	8556                	mv	a0,s5
 808:	00000097          	auipc	ra,0x0
 80c:	d9c080e7          	jalr	-612(ra) # 5a4 <putc>
        putc(fd, c);
 810:	85ca                	mv	a1,s2
 812:	8556                	mv	a0,s5
 814:	00000097          	auipc	ra,0x0
 818:	d90080e7          	jalr	-624(ra) # 5a4 <putc>
      state = 0;
 81c:	4981                	li	s3,0
 81e:	bd51                	j	6b2 <vprintf+0x42>
        s = va_arg(ap, char*);
 820:	8bce                	mv	s7,s3
      state = 0;
 822:	4981                	li	s3,0
 824:	b579                	j	6b2 <vprintf+0x42>
 826:	74e2                	ld	s1,56(sp)
 828:	79a2                	ld	s3,40(sp)
 82a:	7a02                	ld	s4,32(sp)
 82c:	6ae2                	ld	s5,24(sp)
 82e:	6b42                	ld	s6,16(sp)
 830:	6ba2                	ld	s7,8(sp)
    }
  }
}
 832:	60a6                	ld	ra,72(sp)
 834:	6406                	ld	s0,64(sp)
 836:	7942                	ld	s2,48(sp)
 838:	6161                	addi	sp,sp,80
 83a:	8082                	ret

000000000000083c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 83c:	715d                	addi	sp,sp,-80
 83e:	ec06                	sd	ra,24(sp)
 840:	e822                	sd	s0,16(sp)
 842:	1000                	addi	s0,sp,32
 844:	e010                	sd	a2,0(s0)
 846:	e414                	sd	a3,8(s0)
 848:	e818                	sd	a4,16(s0)
 84a:	ec1c                	sd	a5,24(s0)
 84c:	03043023          	sd	a6,32(s0)
 850:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 854:	8622                	mv	a2,s0
 856:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 85a:	00000097          	auipc	ra,0x0
 85e:	e16080e7          	jalr	-490(ra) # 670 <vprintf>
}
 862:	60e2                	ld	ra,24(sp)
 864:	6442                	ld	s0,16(sp)
 866:	6161                	addi	sp,sp,80
 868:	8082                	ret

000000000000086a <printf>:

void
printf(const char *fmt, ...)
{
 86a:	711d                	addi	sp,sp,-96
 86c:	ec06                	sd	ra,24(sp)
 86e:	e822                	sd	s0,16(sp)
 870:	1000                	addi	s0,sp,32
 872:	e40c                	sd	a1,8(s0)
 874:	e810                	sd	a2,16(s0)
 876:	ec14                	sd	a3,24(s0)
 878:	f018                	sd	a4,32(s0)
 87a:	f41c                	sd	a5,40(s0)
 87c:	03043823          	sd	a6,48(s0)
 880:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 884:	00840613          	addi	a2,s0,8
 888:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 88c:	85aa                	mv	a1,a0
 88e:	4505                	li	a0,1
 890:	00000097          	auipc	ra,0x0
 894:	de0080e7          	jalr	-544(ra) # 670 <vprintf>
}
 898:	60e2                	ld	ra,24(sp)
 89a:	6442                	ld	s0,16(sp)
 89c:	6125                	addi	sp,sp,96
 89e:	8082                	ret

00000000000008a0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8a0:	1141                	addi	sp,sp,-16
 8a2:	e422                	sd	s0,8(sp)
 8a4:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8a6:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8aa:	00001797          	auipc	a5,0x1
 8ae:	8c67b783          	ld	a5,-1850(a5) # 1170 <freep>
 8b2:	a02d                	j	8dc <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8b4:	4618                	lw	a4,8(a2)
 8b6:	9f2d                	addw	a4,a4,a1
 8b8:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8bc:	6398                	ld	a4,0(a5)
 8be:	6310                	ld	a2,0(a4)
 8c0:	a83d                	j	8fe <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8c2:	ff852703          	lw	a4,-8(a0)
 8c6:	9f31                	addw	a4,a4,a2
 8c8:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8ca:	ff053683          	ld	a3,-16(a0)
 8ce:	a091                	j	912 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8d0:	6398                	ld	a4,0(a5)
 8d2:	00e7e463          	bltu	a5,a4,8da <free+0x3a>
 8d6:	00e6ea63          	bltu	a3,a4,8ea <free+0x4a>
{
 8da:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8dc:	fed7fae3          	bgeu	a5,a3,8d0 <free+0x30>
 8e0:	6398                	ld	a4,0(a5)
 8e2:	00e6e463          	bltu	a3,a4,8ea <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8e6:	fee7eae3          	bltu	a5,a4,8da <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8ea:	ff852583          	lw	a1,-8(a0)
 8ee:	6390                	ld	a2,0(a5)
 8f0:	02059813          	slli	a6,a1,0x20
 8f4:	01c85713          	srli	a4,a6,0x1c
 8f8:	9736                	add	a4,a4,a3
 8fa:	fae60de3          	beq	a2,a4,8b4 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8fe:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 902:	4790                	lw	a2,8(a5)
 904:	02061593          	slli	a1,a2,0x20
 908:	01c5d713          	srli	a4,a1,0x1c
 90c:	973e                	add	a4,a4,a5
 90e:	fae68ae3          	beq	a3,a4,8c2 <free+0x22>
    p->s.ptr = bp->s.ptr;
 912:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 914:	00001717          	auipc	a4,0x1
 918:	84f73e23          	sd	a5,-1956(a4) # 1170 <freep>
}
 91c:	6422                	ld	s0,8(sp)
 91e:	0141                	addi	sp,sp,16
 920:	8082                	ret

0000000000000922 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 922:	7139                	addi	sp,sp,-64
 924:	fc06                	sd	ra,56(sp)
 926:	f822                	sd	s0,48(sp)
 928:	f426                	sd	s1,40(sp)
 92a:	ec4e                	sd	s3,24(sp)
 92c:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 92e:	02051493          	slli	s1,a0,0x20
 932:	9081                	srli	s1,s1,0x20
 934:	04bd                	addi	s1,s1,15
 936:	8091                	srli	s1,s1,0x4
 938:	0014899b          	addiw	s3,s1,1
 93c:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 93e:	00001517          	auipc	a0,0x1
 942:	83253503          	ld	a0,-1998(a0) # 1170 <freep>
 946:	c915                	beqz	a0,97a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 948:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 94a:	4798                	lw	a4,8(a5)
 94c:	08977f63          	bgeu	a4,s1,9ea <malloc+0xc8>
 950:	f04a                	sd	s2,32(sp)
 952:	e852                	sd	s4,16(sp)
 954:	e456                	sd	s5,8(sp)
 956:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 958:	8a4e                	mv	s4,s3
 95a:	0009871b          	sext.w	a4,s3
 95e:	6685                	lui	a3,0x1
 960:	00d77363          	bgeu	a4,a3,966 <malloc+0x44>
 964:	6a05                	lui	s4,0x1
 966:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 96a:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 96e:	00001917          	auipc	s2,0x1
 972:	80290913          	addi	s2,s2,-2046 # 1170 <freep>
  if(p == (char*)-1)
 976:	5afd                	li	s5,-1
 978:	a099                	j	9be <malloc+0x9c>
 97a:	f04a                	sd	s2,32(sp)
 97c:	e852                	sd	s4,16(sp)
 97e:	e456                	sd	s5,8(sp)
 980:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 982:	00000717          	auipc	a4,0x0
 986:	7ee70713          	addi	a4,a4,2030 # 1170 <freep>
 98a:	00000797          	auipc	a5,0x0
 98e:	7ee78793          	addi	a5,a5,2030 # 1178 <base>
 992:	e31c                	sd	a5,0(a4)
 994:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 996:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 99a:	bf7d                	j	958 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 99c:	6398                	ld	a4,0(a5)
 99e:	e118                	sd	a4,0(a0)
 9a0:	a08d                	j	a02 <malloc+0xe0>
  hp->s.size = nu;
 9a2:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9a6:	0541                	addi	a0,a0,16
 9a8:	00000097          	auipc	ra,0x0
 9ac:	ef8080e7          	jalr	-264(ra) # 8a0 <free>
  return freep;
 9b0:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9b4:	c13d                	beqz	a0,a1a <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9b6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9b8:	4798                	lw	a4,8(a5)
 9ba:	02977463          	bgeu	a4,s1,9e2 <malloc+0xc0>
    if(p == freep)
 9be:	00093703          	ld	a4,0(s2)
 9c2:	853e                	mv	a0,a5
 9c4:	fef719e3          	bne	a4,a5,9b6 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9c8:	8552                	mv	a0,s4
 9ca:	00000097          	auipc	ra,0x0
 9ce:	b66080e7          	jalr	-1178(ra) # 530 <sbrk>
  if(p == (char*)-1)
 9d2:	fd5518e3          	bne	a0,s5,9a2 <malloc+0x80>
        return 0;
 9d6:	4501                	li	a0,0
 9d8:	7902                	ld	s2,32(sp)
 9da:	6a42                	ld	s4,16(sp)
 9dc:	6aa2                	ld	s5,8(sp)
 9de:	6b02                	ld	s6,0(sp)
 9e0:	a03d                	j	a0e <malloc+0xec>
 9e2:	7902                	ld	s2,32(sp)
 9e4:	6a42                	ld	s4,16(sp)
 9e6:	6aa2                	ld	s5,8(sp)
 9e8:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9ea:	fae489e3          	beq	s1,a4,99c <malloc+0x7a>
        p->s.size -= nunits;
 9ee:	4137073b          	subw	a4,a4,s3
 9f2:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9f4:	02071693          	slli	a3,a4,0x20
 9f8:	01c6d713          	srli	a4,a3,0x1c
 9fc:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9fe:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a02:	00000717          	auipc	a4,0x0
 a06:	76a73723          	sd	a0,1902(a4) # 1170 <freep>
      return (void*)(p + 1);
 a0a:	01078513          	addi	a0,a5,16
  }
}
 a0e:	70e2                	ld	ra,56(sp)
 a10:	7442                	ld	s0,48(sp)
 a12:	74a2                	ld	s1,40(sp)
 a14:	69e2                	ld	s3,24(sp)
 a16:	6121                	addi	sp,sp,64
 a18:	8082                	ret
 a1a:	7902                	ld	s2,32(sp)
 a1c:	6a42                	ld	s4,16(sp)
 a1e:	6aa2                	ld	s5,8(sp)
 a20:	6b02                	ld	s6,0(sp)
 a22:	b7f5                	j	a0e <malloc+0xec>
