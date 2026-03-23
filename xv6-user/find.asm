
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
  1a:	4e6080e7          	jalr	1254(ra) # 4fc <open>
  1e:	02054c63          	bltz	a0,56 <find+0x56>
  22:	f4a6                	sd	s1,104(sp)
  24:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }
    if (fstat(fd, &st) < 0) {
  26:	f8840593          	addi	a1,s0,-120
  2a:	00000097          	auipc	ra,0x0
  2e:	4da080e7          	jalr	1242(ra) # 504 <fstat>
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
  46:	4a2080e7          	jalr	1186(ra) # 4e4 <close>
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
  62:	9ca58593          	addi	a1,a1,-1590 # a28 <malloc+0x108>
  66:	4509                	li	a0,2
  68:	00000097          	auipc	ra,0x0
  6c:	7d2080e7          	jalr	2002(ra) # 83a <fprintf>
        return;
  70:	bff1                	j	4c <find+0x4c>
        fprintf(2, "find: cannot stat %s\n", path);
  72:	00001617          	auipc	a2,0x1
  76:	efe60613          	addi	a2,a2,-258 # f70 <path>
  7a:	00001597          	auipc	a1,0x1
  7e:	9ce58593          	addi	a1,a1,-1586 # a48 <malloc+0x128>
  82:	4509                	li	a0,2
  84:	00000097          	auipc	ra,0x0
  88:	7b6080e7          	jalr	1974(ra) # 83a <fprintf>
        close(fd);
  8c:	8526                	mv	a0,s1
  8e:	00000097          	auipc	ra,0x0
  92:	456080e7          	jalr	1110(ra) # 4e4 <close>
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
  fe:	97ea8a93          	addi	s5,s5,-1666 # a78 <malloc+0x158>
 102:	00001b17          	auipc	s6,0x1
 106:	97eb0b13          	addi	s6,s6,-1666 # a80 <malloc+0x160>
    while (readdir(fd, &st)) {
 10a:	85d2                	mv	a1,s4
 10c:	8526                	mv	a0,s1
 10e:	00000097          	auipc	ra,0x0
 112:	448080e7          	jalr	1096(ra) # 556 <readdir>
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
 15e:	90658593          	addi	a1,a1,-1786 # a60 <malloc+0x140>
 162:	4509                	li	a0,2
 164:	00000097          	auipc	ra,0x0
 168:	6d6080e7          	jalr	1750(ra) # 83a <fprintf>
        close(fd);
 16c:	8526                	mv	a0,s1
 16e:	00000097          	auipc	ra,0x0
 172:	376080e7          	jalr	886(ra) # 4e4 <close>
        return;
 176:	74a6                	ld	s1,104(sp)
 178:	bdd1                	j	4c <find+0x4c>
            fprintf(1, "%s\n", path);
 17a:	00001617          	auipc	a2,0x1
 17e:	df660613          	addi	a2,a2,-522 # f70 <path>
 182:	00001597          	auipc	a1,0x1
 186:	90658593          	addi	a1,a1,-1786 # a88 <malloc+0x168>
 18a:	4505                	li	a0,1
 18c:	00000097          	auipc	ra,0x0
 190:	6ae080e7          	jalr	1710(ra) # 83a <fprintf>
 194:	bf6d                	j	14e <find+0x14e>
    close(fd);
 196:	8526                	mv	a0,s1
 198:	00000097          	auipc	ra,0x0
 19c:	34c080e7          	jalr	844(ra) # 4e4 <close>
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
 1c0:	8d458593          	addi	a1,a1,-1836 # a90 <malloc+0x170>
 1c4:	4509                	li	a0,2
 1c6:	00000097          	auipc	ra,0x0
 1ca:	674080e7          	jalr	1652(ra) # 83a <fprintf>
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
 322:	1b4080e7          	jalr	436(ra) # 4d2 <read>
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
 374:	18c080e7          	jalr	396(ra) # 4fc <open>
  if(fd < 0)
 378:	02054663          	bltz	a0,3a4 <stat+0x42>
 37c:	e426                	sd	s1,8(sp)
 37e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 380:	85ca                	mv	a1,s2
 382:	00000097          	auipc	ra,0x0
 386:	182080e7          	jalr	386(ra) # 504 <fstat>
 38a:	892a                	mv	s2,a0
  close(fd);
 38c:	8526                	mv	a0,s1
 38e:	00000097          	auipc	ra,0x0
 392:	156080e7          	jalr	342(ra) # 4e4 <close>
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
 4ba:	4889                	li	a7,2
 ecall
 4bc:	00000073          	ecall
 ret
 4c0:	8082                	ret

00000000000004c2 <wait>:
.global wait
wait:
 li a7, SYS_wait
 4c2:	488d                	li	a7,3
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4ca:	4891                	li	a7,4
 ecall
 4cc:	00000073          	ecall
 ret
 4d0:	8082                	ret

00000000000004d2 <read>:
.global read
read:
 li a7, SYS_read
 4d2:	4895                	li	a7,5
 ecall
 4d4:	00000073          	ecall
 ret
 4d8:	8082                	ret

00000000000004da <write>:
.global write
write:
 li a7, SYS_write
 4da:	04000893          	li	a7,64
 ecall
 4de:	00000073          	ecall
 ret
 4e2:	8082                	ret

00000000000004e4 <close>:
.global close
close:
 li a7, SYS_close
 4e4:	48d5                	li	a7,21
 ecall
 4e6:	00000073          	ecall
 ret
 4ea:	8082                	ret

00000000000004ec <kill>:
.global kill
kill:
 li a7, SYS_kill
 4ec:	4899                	li	a7,6
 ecall
 4ee:	00000073          	ecall
 ret
 4f2:	8082                	ret

00000000000004f4 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4f4:	489d                	li	a7,7
 ecall
 4f6:	00000073          	ecall
 ret
 4fa:	8082                	ret

00000000000004fc <open>:
.global open
open:
 li a7, SYS_open
 4fc:	48bd                	li	a7,15
 ecall
 4fe:	00000073          	ecall
 ret
 502:	8082                	ret

0000000000000504 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 504:	48a1                	li	a7,8
 ecall
 506:	00000073          	ecall
 ret
 50a:	8082                	ret

000000000000050c <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 50c:	48d1                	li	a7,20
 ecall
 50e:	00000073          	ecall
 ret
 512:	8082                	ret

0000000000000514 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 514:	48a5                	li	a7,9
 ecall
 516:	00000073          	ecall
 ret
 51a:	8082                	ret

000000000000051c <dup>:
.global dup
dup:
 li a7, SYS_dup
 51c:	48a9                	li	a7,10
 ecall
 51e:	00000073          	ecall
 ret
 522:	8082                	ret

0000000000000524 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 524:	0ac00893          	li	a7,172
 ecall
 528:	00000073          	ecall
 ret
 52c:	8082                	ret

000000000000052e <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 52e:	48b1                	li	a7,12
 ecall
 530:	00000073          	ecall
 ret
 534:	8082                	ret

0000000000000536 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 536:	48b5                	li	a7,13
 ecall
 538:	00000073          	ecall
 ret
 53c:	8082                	ret

000000000000053e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 53e:	48b9                	li	a7,14
 ecall
 540:	00000073          	ecall
 ret
 544:	8082                	ret

0000000000000546 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 546:	48d9                	li	a7,22
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <dev>:
.global dev
dev:
 li a7, SYS_dev
 54e:	48dd                	li	a7,23
 ecall
 550:	00000073          	ecall
 ret
 554:	8082                	ret

0000000000000556 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 556:	48e1                	li	a7,24
 ecall
 558:	00000073          	ecall
 ret
 55c:	8082                	ret

000000000000055e <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 55e:	48c5                	li	a7,17
 ecall
 560:	00000073          	ecall
 ret
 564:	8082                	ret

0000000000000566 <remove>:
.global remove
remove:
 li a7, SYS_remove
 566:	48c5                	li	a7,17
 ecall
 568:	00000073          	ecall
 ret
 56c:	8082                	ret

000000000000056e <trace>:
.global trace
trace:
 li a7, SYS_trace
 56e:	48c9                	li	a7,18
 ecall
 570:	00000073          	ecall
 ret
 574:	8082                	ret

0000000000000576 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 576:	48cd                	li	a7,19
 ecall
 578:	00000073          	ecall
 ret
 57c:	8082                	ret

000000000000057e <rename>:
.global rename
rename:
 li a7, SYS_rename
 57e:	48e9                	li	a7,26
 ecall
 580:	00000073          	ecall
 ret
 584:	8082                	ret

0000000000000586 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 586:	48ed                	li	a7,27
 ecall
 588:	00000073          	ecall
 ret
 58c:	8082                	ret

000000000000058e <times>:
.global times
times:
 li a7, SYS_times
 58e:	09900893          	li	a7,153
 ecall
 592:	00000073          	ecall
 ret
 596:	8082                	ret

0000000000000598 <uname>:
.global uname
uname:
 li a7, SYS_uname
 598:	0a000893          	li	a7,160
 ecall
 59c:	00000073          	ecall
 ret
 5a0:	8082                	ret

00000000000005a2 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5a2:	1101                	addi	sp,sp,-32
 5a4:	ec06                	sd	ra,24(sp)
 5a6:	e822                	sd	s0,16(sp)
 5a8:	1000                	addi	s0,sp,32
 5aa:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5ae:	4605                	li	a2,1
 5b0:	fef40593          	addi	a1,s0,-17
 5b4:	00000097          	auipc	ra,0x0
 5b8:	f26080e7          	jalr	-218(ra) # 4da <write>
}
 5bc:	60e2                	ld	ra,24(sp)
 5be:	6442                	ld	s0,16(sp)
 5c0:	6105                	addi	sp,sp,32
 5c2:	8082                	ret

00000000000005c4 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5c4:	7139                	addi	sp,sp,-64
 5c6:	fc06                	sd	ra,56(sp)
 5c8:	f822                	sd	s0,48(sp)
 5ca:	f426                	sd	s1,40(sp)
 5cc:	ec4e                	sd	s3,24(sp)
 5ce:	0080                	addi	s0,sp,64
 5d0:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5d2:	c299                	beqz	a3,5d8 <printint+0x14>
 5d4:	0805c963          	bltz	a1,666 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5d8:	2581                	sext.w	a1,a1
  neg = 0;
 5da:	4881                	li	a7,0
  }

  i = 0;
 5dc:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5e0:	86ce                	mv	a3,s3
  i = 0;
 5e2:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5e4:	2601                	sext.w	a2,a2
 5e6:	00000517          	auipc	a0,0x0
 5ea:	52a50513          	addi	a0,a0,1322 # b10 <digits>
 5ee:	883a                	mv	a6,a4
 5f0:	2705                	addiw	a4,a4,1
 5f2:	02c5f7bb          	remuw	a5,a1,a2
 5f6:	1782                	slli	a5,a5,0x20
 5f8:	9381                	srli	a5,a5,0x20
 5fa:	97aa                	add	a5,a5,a0
 5fc:	0007c783          	lbu	a5,0(a5)
 600:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 604:	0005879b          	sext.w	a5,a1
 608:	02c5d5bb          	divuw	a1,a1,a2
 60c:	0685                	addi	a3,a3,1
 60e:	fec7f0e3          	bgeu	a5,a2,5ee <printint+0x2a>
  if(neg)
 612:	00088c63          	beqz	a7,62a <printint+0x66>
    buf[i++] = '-';
 616:	fd070793          	addi	a5,a4,-48
 61a:	00878733          	add	a4,a5,s0
 61e:	02d00793          	li	a5,45
 622:	fef70823          	sb	a5,-16(a4)
 626:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 62a:	02e05863          	blez	a4,65a <printint+0x96>
 62e:	f04a                	sd	s2,32(sp)
 630:	fc040913          	addi	s2,s0,-64
 634:	993a                	add	s2,s2,a4
 636:	19fd                	addi	s3,s3,-1
 638:	99ba                	add	s3,s3,a4
 63a:	377d                	addiw	a4,a4,-1
 63c:	1702                	slli	a4,a4,0x20
 63e:	9301                	srli	a4,a4,0x20
 640:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 644:	fff94583          	lbu	a1,-1(s2)
 648:	8526                	mv	a0,s1
 64a:	00000097          	auipc	ra,0x0
 64e:	f58080e7          	jalr	-168(ra) # 5a2 <putc>
  while(--i >= 0)
 652:	197d                	addi	s2,s2,-1
 654:	ff3918e3          	bne	s2,s3,644 <printint+0x80>
 658:	7902                	ld	s2,32(sp)
}
 65a:	70e2                	ld	ra,56(sp)
 65c:	7442                	ld	s0,48(sp)
 65e:	74a2                	ld	s1,40(sp)
 660:	69e2                	ld	s3,24(sp)
 662:	6121                	addi	sp,sp,64
 664:	8082                	ret
    x = -xx;
 666:	40b005bb          	negw	a1,a1
    neg = 1;
 66a:	4885                	li	a7,1
    x = -xx;
 66c:	bf85                	j	5dc <printint+0x18>

000000000000066e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 66e:	715d                	addi	sp,sp,-80
 670:	e486                	sd	ra,72(sp)
 672:	e0a2                	sd	s0,64(sp)
 674:	f84a                	sd	s2,48(sp)
 676:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 678:	0005c903          	lbu	s2,0(a1)
 67c:	1a090a63          	beqz	s2,830 <vprintf+0x1c2>
 680:	fc26                	sd	s1,56(sp)
 682:	f44e                	sd	s3,40(sp)
 684:	f052                	sd	s4,32(sp)
 686:	ec56                	sd	s5,24(sp)
 688:	e85a                	sd	s6,16(sp)
 68a:	e45e                	sd	s7,8(sp)
 68c:	8aaa                	mv	s5,a0
 68e:	8bb2                	mv	s7,a2
 690:	00158493          	addi	s1,a1,1
  state = 0;
 694:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 696:	02500a13          	li	s4,37
 69a:	4b55                	li	s6,21
 69c:	a839                	j	6ba <vprintf+0x4c>
        putc(fd, c);
 69e:	85ca                	mv	a1,s2
 6a0:	8556                	mv	a0,s5
 6a2:	00000097          	auipc	ra,0x0
 6a6:	f00080e7          	jalr	-256(ra) # 5a2 <putc>
 6aa:	a019                	j	6b0 <vprintf+0x42>
    } else if(state == '%'){
 6ac:	01498d63          	beq	s3,s4,6c6 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6b0:	0485                	addi	s1,s1,1
 6b2:	fff4c903          	lbu	s2,-1(s1)
 6b6:	16090763          	beqz	s2,824 <vprintf+0x1b6>
    if(state == 0){
 6ba:	fe0999e3          	bnez	s3,6ac <vprintf+0x3e>
      if(c == '%'){
 6be:	ff4910e3          	bne	s2,s4,69e <vprintf+0x30>
        state = '%';
 6c2:	89d2                	mv	s3,s4
 6c4:	b7f5                	j	6b0 <vprintf+0x42>
      if(c == 'd'){
 6c6:	13490463          	beq	s2,s4,7ee <vprintf+0x180>
 6ca:	f9d9079b          	addiw	a5,s2,-99
 6ce:	0ff7f793          	zext.b	a5,a5
 6d2:	12fb6763          	bltu	s6,a5,800 <vprintf+0x192>
 6d6:	f9d9079b          	addiw	a5,s2,-99
 6da:	0ff7f713          	zext.b	a4,a5
 6de:	12eb6163          	bltu	s6,a4,800 <vprintf+0x192>
 6e2:	00271793          	slli	a5,a4,0x2
 6e6:	00000717          	auipc	a4,0x0
 6ea:	3d270713          	addi	a4,a4,978 # ab8 <malloc+0x198>
 6ee:	97ba                	add	a5,a5,a4
 6f0:	439c                	lw	a5,0(a5)
 6f2:	97ba                	add	a5,a5,a4
 6f4:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6f6:	008b8913          	addi	s2,s7,8
 6fa:	4685                	li	a3,1
 6fc:	4629                	li	a2,10
 6fe:	000ba583          	lw	a1,0(s7)
 702:	8556                	mv	a0,s5
 704:	00000097          	auipc	ra,0x0
 708:	ec0080e7          	jalr	-320(ra) # 5c4 <printint>
 70c:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 70e:	4981                	li	s3,0
 710:	b745                	j	6b0 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 712:	008b8913          	addi	s2,s7,8
 716:	4681                	li	a3,0
 718:	4629                	li	a2,10
 71a:	000ba583          	lw	a1,0(s7)
 71e:	8556                	mv	a0,s5
 720:	00000097          	auipc	ra,0x0
 724:	ea4080e7          	jalr	-348(ra) # 5c4 <printint>
 728:	8bca                	mv	s7,s2
      state = 0;
 72a:	4981                	li	s3,0
 72c:	b751                	j	6b0 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 72e:	008b8913          	addi	s2,s7,8
 732:	4681                	li	a3,0
 734:	4641                	li	a2,16
 736:	000ba583          	lw	a1,0(s7)
 73a:	8556                	mv	a0,s5
 73c:	00000097          	auipc	ra,0x0
 740:	e88080e7          	jalr	-376(ra) # 5c4 <printint>
 744:	8bca                	mv	s7,s2
      state = 0;
 746:	4981                	li	s3,0
 748:	b7a5                	j	6b0 <vprintf+0x42>
 74a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 74c:	008b8c13          	addi	s8,s7,8
 750:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 754:	03000593          	li	a1,48
 758:	8556                	mv	a0,s5
 75a:	00000097          	auipc	ra,0x0
 75e:	e48080e7          	jalr	-440(ra) # 5a2 <putc>
  putc(fd, 'x');
 762:	07800593          	li	a1,120
 766:	8556                	mv	a0,s5
 768:	00000097          	auipc	ra,0x0
 76c:	e3a080e7          	jalr	-454(ra) # 5a2 <putc>
 770:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 772:	00000b97          	auipc	s7,0x0
 776:	39eb8b93          	addi	s7,s7,926 # b10 <digits>
 77a:	03c9d793          	srli	a5,s3,0x3c
 77e:	97de                	add	a5,a5,s7
 780:	0007c583          	lbu	a1,0(a5)
 784:	8556                	mv	a0,s5
 786:	00000097          	auipc	ra,0x0
 78a:	e1c080e7          	jalr	-484(ra) # 5a2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 78e:	0992                	slli	s3,s3,0x4
 790:	397d                	addiw	s2,s2,-1
 792:	fe0914e3          	bnez	s2,77a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 796:	8be2                	mv	s7,s8
      state = 0;
 798:	4981                	li	s3,0
 79a:	6c02                	ld	s8,0(sp)
 79c:	bf11                	j	6b0 <vprintf+0x42>
        s = va_arg(ap, char*);
 79e:	008b8993          	addi	s3,s7,8
 7a2:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7a6:	02090163          	beqz	s2,7c8 <vprintf+0x15a>
        while(*s != 0){
 7aa:	00094583          	lbu	a1,0(s2)
 7ae:	c9a5                	beqz	a1,81e <vprintf+0x1b0>
          putc(fd, *s);
 7b0:	8556                	mv	a0,s5
 7b2:	00000097          	auipc	ra,0x0
 7b6:	df0080e7          	jalr	-528(ra) # 5a2 <putc>
          s++;
 7ba:	0905                	addi	s2,s2,1
        while(*s != 0){
 7bc:	00094583          	lbu	a1,0(s2)
 7c0:	f9e5                	bnez	a1,7b0 <vprintf+0x142>
        s = va_arg(ap, char*);
 7c2:	8bce                	mv	s7,s3
      state = 0;
 7c4:	4981                	li	s3,0
 7c6:	b5ed                	j	6b0 <vprintf+0x42>
          s = "(null)";
 7c8:	00000917          	auipc	s2,0x0
 7cc:	2e890913          	addi	s2,s2,744 # ab0 <malloc+0x190>
        while(*s != 0){
 7d0:	02800593          	li	a1,40
 7d4:	bff1                	j	7b0 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7d6:	008b8913          	addi	s2,s7,8
 7da:	000bc583          	lbu	a1,0(s7)
 7de:	8556                	mv	a0,s5
 7e0:	00000097          	auipc	ra,0x0
 7e4:	dc2080e7          	jalr	-574(ra) # 5a2 <putc>
 7e8:	8bca                	mv	s7,s2
      state = 0;
 7ea:	4981                	li	s3,0
 7ec:	b5d1                	j	6b0 <vprintf+0x42>
        putc(fd, c);
 7ee:	02500593          	li	a1,37
 7f2:	8556                	mv	a0,s5
 7f4:	00000097          	auipc	ra,0x0
 7f8:	dae080e7          	jalr	-594(ra) # 5a2 <putc>
      state = 0;
 7fc:	4981                	li	s3,0
 7fe:	bd4d                	j	6b0 <vprintf+0x42>
        putc(fd, '%');
 800:	02500593          	li	a1,37
 804:	8556                	mv	a0,s5
 806:	00000097          	auipc	ra,0x0
 80a:	d9c080e7          	jalr	-612(ra) # 5a2 <putc>
        putc(fd, c);
 80e:	85ca                	mv	a1,s2
 810:	8556                	mv	a0,s5
 812:	00000097          	auipc	ra,0x0
 816:	d90080e7          	jalr	-624(ra) # 5a2 <putc>
      state = 0;
 81a:	4981                	li	s3,0
 81c:	bd51                	j	6b0 <vprintf+0x42>
        s = va_arg(ap, char*);
 81e:	8bce                	mv	s7,s3
      state = 0;
 820:	4981                	li	s3,0
 822:	b579                	j	6b0 <vprintf+0x42>
 824:	74e2                	ld	s1,56(sp)
 826:	79a2                	ld	s3,40(sp)
 828:	7a02                	ld	s4,32(sp)
 82a:	6ae2                	ld	s5,24(sp)
 82c:	6b42                	ld	s6,16(sp)
 82e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 830:	60a6                	ld	ra,72(sp)
 832:	6406                	ld	s0,64(sp)
 834:	7942                	ld	s2,48(sp)
 836:	6161                	addi	sp,sp,80
 838:	8082                	ret

000000000000083a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 83a:	715d                	addi	sp,sp,-80
 83c:	ec06                	sd	ra,24(sp)
 83e:	e822                	sd	s0,16(sp)
 840:	1000                	addi	s0,sp,32
 842:	e010                	sd	a2,0(s0)
 844:	e414                	sd	a3,8(s0)
 846:	e818                	sd	a4,16(s0)
 848:	ec1c                	sd	a5,24(s0)
 84a:	03043023          	sd	a6,32(s0)
 84e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 852:	8622                	mv	a2,s0
 854:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 858:	00000097          	auipc	ra,0x0
 85c:	e16080e7          	jalr	-490(ra) # 66e <vprintf>
}
 860:	60e2                	ld	ra,24(sp)
 862:	6442                	ld	s0,16(sp)
 864:	6161                	addi	sp,sp,80
 866:	8082                	ret

0000000000000868 <printf>:

void
printf(const char *fmt, ...)
{
 868:	711d                	addi	sp,sp,-96
 86a:	ec06                	sd	ra,24(sp)
 86c:	e822                	sd	s0,16(sp)
 86e:	1000                	addi	s0,sp,32
 870:	e40c                	sd	a1,8(s0)
 872:	e810                	sd	a2,16(s0)
 874:	ec14                	sd	a3,24(s0)
 876:	f018                	sd	a4,32(s0)
 878:	f41c                	sd	a5,40(s0)
 87a:	03043823          	sd	a6,48(s0)
 87e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 882:	00840613          	addi	a2,s0,8
 886:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 88a:	85aa                	mv	a1,a0
 88c:	4505                	li	a0,1
 88e:	00000097          	auipc	ra,0x0
 892:	de0080e7          	jalr	-544(ra) # 66e <vprintf>
}
 896:	60e2                	ld	ra,24(sp)
 898:	6442                	ld	s0,16(sp)
 89a:	6125                	addi	sp,sp,96
 89c:	8082                	ret

000000000000089e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 89e:	1141                	addi	sp,sp,-16
 8a0:	e422                	sd	s0,8(sp)
 8a2:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8a4:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8a8:	00001797          	auipc	a5,0x1
 8ac:	8c87b783          	ld	a5,-1848(a5) # 1170 <freep>
 8b0:	a02d                	j	8da <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8b2:	4618                	lw	a4,8(a2)
 8b4:	9f2d                	addw	a4,a4,a1
 8b6:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8ba:	6398                	ld	a4,0(a5)
 8bc:	6310                	ld	a2,0(a4)
 8be:	a83d                	j	8fc <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8c0:	ff852703          	lw	a4,-8(a0)
 8c4:	9f31                	addw	a4,a4,a2
 8c6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8c8:	ff053683          	ld	a3,-16(a0)
 8cc:	a091                	j	910 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ce:	6398                	ld	a4,0(a5)
 8d0:	00e7e463          	bltu	a5,a4,8d8 <free+0x3a>
 8d4:	00e6ea63          	bltu	a3,a4,8e8 <free+0x4a>
{
 8d8:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8da:	fed7fae3          	bgeu	a5,a3,8ce <free+0x30>
 8de:	6398                	ld	a4,0(a5)
 8e0:	00e6e463          	bltu	a3,a4,8e8 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8e4:	fee7eae3          	bltu	a5,a4,8d8 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8e8:	ff852583          	lw	a1,-8(a0)
 8ec:	6390                	ld	a2,0(a5)
 8ee:	02059813          	slli	a6,a1,0x20
 8f2:	01c85713          	srli	a4,a6,0x1c
 8f6:	9736                	add	a4,a4,a3
 8f8:	fae60de3          	beq	a2,a4,8b2 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8fc:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 900:	4790                	lw	a2,8(a5)
 902:	02061593          	slli	a1,a2,0x20
 906:	01c5d713          	srli	a4,a1,0x1c
 90a:	973e                	add	a4,a4,a5
 90c:	fae68ae3          	beq	a3,a4,8c0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 910:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 912:	00001717          	auipc	a4,0x1
 916:	84f73f23          	sd	a5,-1954(a4) # 1170 <freep>
}
 91a:	6422                	ld	s0,8(sp)
 91c:	0141                	addi	sp,sp,16
 91e:	8082                	ret

0000000000000920 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 920:	7139                	addi	sp,sp,-64
 922:	fc06                	sd	ra,56(sp)
 924:	f822                	sd	s0,48(sp)
 926:	f426                	sd	s1,40(sp)
 928:	ec4e                	sd	s3,24(sp)
 92a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 92c:	02051493          	slli	s1,a0,0x20
 930:	9081                	srli	s1,s1,0x20
 932:	04bd                	addi	s1,s1,15
 934:	8091                	srli	s1,s1,0x4
 936:	0014899b          	addiw	s3,s1,1
 93a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 93c:	00001517          	auipc	a0,0x1
 940:	83453503          	ld	a0,-1996(a0) # 1170 <freep>
 944:	c915                	beqz	a0,978 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 946:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 948:	4798                	lw	a4,8(a5)
 94a:	08977f63          	bgeu	a4,s1,9e8 <malloc+0xc8>
 94e:	f04a                	sd	s2,32(sp)
 950:	e852                	sd	s4,16(sp)
 952:	e456                	sd	s5,8(sp)
 954:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 956:	8a4e                	mv	s4,s3
 958:	0009871b          	sext.w	a4,s3
 95c:	6685                	lui	a3,0x1
 95e:	00d77363          	bgeu	a4,a3,964 <malloc+0x44>
 962:	6a05                	lui	s4,0x1
 964:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 968:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 96c:	00001917          	auipc	s2,0x1
 970:	80490913          	addi	s2,s2,-2044 # 1170 <freep>
  if(p == (char*)-1)
 974:	5afd                	li	s5,-1
 976:	a099                	j	9bc <malloc+0x9c>
 978:	f04a                	sd	s2,32(sp)
 97a:	e852                	sd	s4,16(sp)
 97c:	e456                	sd	s5,8(sp)
 97e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 980:	00000717          	auipc	a4,0x0
 984:	7f070713          	addi	a4,a4,2032 # 1170 <freep>
 988:	00000797          	auipc	a5,0x0
 98c:	7f078793          	addi	a5,a5,2032 # 1178 <base>
 990:	e31c                	sd	a5,0(a4)
 992:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 994:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 998:	bf7d                	j	956 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 99a:	6398                	ld	a4,0(a5)
 99c:	e118                	sd	a4,0(a0)
 99e:	a08d                	j	a00 <malloc+0xe0>
  hp->s.size = nu;
 9a0:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9a4:	0541                	addi	a0,a0,16
 9a6:	00000097          	auipc	ra,0x0
 9aa:	ef8080e7          	jalr	-264(ra) # 89e <free>
  return freep;
 9ae:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9b2:	c13d                	beqz	a0,a18 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9b4:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9b6:	4798                	lw	a4,8(a5)
 9b8:	02977463          	bgeu	a4,s1,9e0 <malloc+0xc0>
    if(p == freep)
 9bc:	00093703          	ld	a4,0(s2)
 9c0:	853e                	mv	a0,a5
 9c2:	fef719e3          	bne	a4,a5,9b4 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9c6:	8552                	mv	a0,s4
 9c8:	00000097          	auipc	ra,0x0
 9cc:	b66080e7          	jalr	-1178(ra) # 52e <sbrk>
  if(p == (char*)-1)
 9d0:	fd5518e3          	bne	a0,s5,9a0 <malloc+0x80>
        return 0;
 9d4:	4501                	li	a0,0
 9d6:	7902                	ld	s2,32(sp)
 9d8:	6a42                	ld	s4,16(sp)
 9da:	6aa2                	ld	s5,8(sp)
 9dc:	6b02                	ld	s6,0(sp)
 9de:	a03d                	j	a0c <malloc+0xec>
 9e0:	7902                	ld	s2,32(sp)
 9e2:	6a42                	ld	s4,16(sp)
 9e4:	6aa2                	ld	s5,8(sp)
 9e6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9e8:	fae489e3          	beq	s1,a4,99a <malloc+0x7a>
        p->s.size -= nunits;
 9ec:	4137073b          	subw	a4,a4,s3
 9f0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9f2:	02071693          	slli	a3,a4,0x20
 9f6:	01c6d713          	srli	a4,a3,0x1c
 9fa:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9fc:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a00:	00000717          	auipc	a4,0x0
 a04:	76a73823          	sd	a0,1904(a4) # 1170 <freep>
      return (void*)(p + 1);
 a08:	01078513          	addi	a0,a5,16
  }
}
 a0c:	70e2                	ld	ra,56(sp)
 a0e:	7442                	ld	s0,48(sp)
 a10:	74a2                	ld	s1,40(sp)
 a12:	69e2                	ld	s3,24(sp)
 a14:	6121                	addi	sp,sp,64
 a16:	8082                	ret
 a18:	7902                	ld	s2,32(sp)
 a1a:	6a42                	ld	s4,16(sp)
 a1c:	6aa2                	ld	s5,8(sp)
 a1e:	6b02                	ld	s6,0(sp)
 a20:	b7f5                	j	a0c <malloc+0xec>
