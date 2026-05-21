
xv6-user/_mv:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/include/fcntl.h"
#include "kernel/include/param.h"
#include "xv6-user/user.h"

int main(int argc, char *argv[])
{
   0:	d5010113          	addi	sp,sp,-688
   4:	2a113423          	sd	ra,680(sp)
   8:	2a813023          	sd	s0,672(sp)
   c:	1d00                	addi	s0,sp,688
    if (argc < 3) {
   e:	4789                	li	a5,2
  10:	02a7c463          	blt	a5,a0,38 <main+0x38>
  14:	28913c23          	sd	s1,664(sp)
  18:	29213823          	sd	s2,656(sp)
        fprintf(2, "Usage: mv old_name new_name\n");
  1c:	00001597          	auipc	a1,0x1
  20:	9e458593          	addi	a1,a1,-1564 # a00 <malloc+0x102>
  24:	4509                	li	a0,2
  26:	00000097          	auipc	ra,0x0
  2a:	7f2080e7          	jalr	2034(ra) # 818 <fprintf>
        exit(1);
  2e:	4505                	li	a0,1
  30:	00000097          	auipc	ra,0x0
  34:	43c080e7          	jalr	1084(ra) # 46c <exit>
  38:	28913c23          	sd	s1,664(sp)
  3c:	29213823          	sd	s2,656(sp)
  40:	84ae                	mv	s1,a1
    }

    char src[MAXPATH];
    char dst[MAXPATH];
    strcpy(src, argv[1]);
  42:	658c                	ld	a1,8(a1)
  44:	ed840513          	addi	a0,s0,-296
  48:	00000097          	auipc	ra,0x0
  4c:	16a080e7          	jalr	362(ra) # 1b2 <strcpy>
    strcpy(dst, argv[2]);
  50:	688c                	ld	a1,16(s1)
  52:	dd040493          	addi	s1,s0,-560
  56:	8526                	mv	a0,s1
  58:	00000097          	auipc	ra,0x0
  5c:	15a080e7          	jalr	346(ra) # 1b2 <strcpy>
    int fd = open(dst, O_RDONLY);
  60:	4581                	li	a1,0
  62:	8526                	mv	a0,s1
  64:	00000097          	auipc	ra,0x0
  68:	458080e7          	jalr	1112(ra) # 4bc <open>
  6c:	84aa                	mv	s1,a0
    if (fd >= 0) {
  6e:	0e054763          	bltz	a0,15c <main+0x15c>
        struct stat st;
        fstat(fd, &st);
  72:	d5840593          	addi	a1,s0,-680
  76:	00000097          	auipc	ra,0x0
  7a:	450080e7          	jalr	1104(ra) # 4c6 <fstat>
        close(fd);
  7e:	8526                	mv	a0,s1
  80:	00000097          	auipc	ra,0x0
  84:	41e080e7          	jalr	1054(ra) # 49e <close>
        if (st.type == T_DIR) {
  88:	d6842703          	lw	a4,-664(s0)
  8c:	4785                	li	a5,1
  8e:	02f70263          	beq	a4,a5,b2 <main+0xb2>
                    fprintf(2, "mv: fail! final dst path too long (exceed MAX=%d)!\n", MAXPATH);
                    exit(-1);
                }
            }
        } else {
            fprintf(2, "mv: fail! %s exists!\n", dst);
  92:	dd040613          	addi	a2,s0,-560
  96:	00001597          	auipc	a1,0x1
  9a:	9ca58593          	addi	a1,a1,-1590 # a60 <malloc+0x162>
  9e:	4509                	li	a0,2
  a0:	00000097          	auipc	ra,0x0
  a4:	778080e7          	jalr	1912(ra) # 818 <fprintf>
            exit(-1);
  a8:	557d                	li	a0,-1
  aa:	00000097          	auipc	ra,0x0
  ae:	3c2080e7          	jalr	962(ra) # 46c <exit>
            for (ps = src + strlen(src) - 1; ps >= src; ps--) { // trim '/' in tail
  b2:	ed840493          	addi	s1,s0,-296
  b6:	8526                	mv	a0,s1
  b8:	00000097          	auipc	ra,0x0
  bc:	170080e7          	jalr	368(ra) # 228 <strlen>
  c0:	02051793          	slli	a5,a0,0x20
  c4:	9381                	srli	a5,a5,0x20
  c6:	17fd                	addi	a5,a5,-1
  c8:	97a6                	add	a5,a5,s1
  ca:	0297ec63          	bltu	a5,s1,102 <main+0x102>
                if (*ps != '/') {
  ce:	02f00693          	li	a3,47
            for (ps = src + strlen(src) - 1; ps >= src; ps--) { // trim '/' in tail
  d2:	8626                	mv	a2,s1
                if (*ps != '/') {
  d4:	0007c703          	lbu	a4,0(a5)
  d8:	00d71663          	bne	a4,a3,e4 <main+0xe4>
            for (ps = src + strlen(src) - 1; ps >= src; ps--) { // trim '/' in tail
  dc:	17fd                	addi	a5,a5,-1
  de:	fec7fbe3          	bgeu	a5,a2,d4 <main+0xd4>
  e2:	a005                	j	102 <main+0x102>
                    *(ps + 1) = '\0';
  e4:	000780a3          	sb	zero,1(a5)
            for (; ps >= src && *ps != '/'; ps--);
  e8:	02f00693          	li	a3,47
  ec:	ed840613          	addi	a2,s0,-296
  f0:	00c7e963          	bltu	a5,a2,102 <main+0x102>
  f4:	0007c703          	lbu	a4,0(a5)
  f8:	00d70563          	beq	a4,a3,102 <main+0x102>
  fc:	17fd                	addi	a5,a5,-1
  fe:	fec7fbe3          	bgeu	a5,a2,f4 <main+0xf4>
            ps++;
 102:	00178493          	addi	s1,a5,1
            pd = dst + strlen(dst);
 106:	dd040913          	addi	s2,s0,-560
 10a:	854a                	mv	a0,s2
 10c:	00000097          	auipc	ra,0x0
 110:	11c080e7          	jalr	284(ra) # 228 <strlen>
 114:	1502                	slli	a0,a0,0x20
 116:	9101                	srli	a0,a0,0x20
 118:	992a                	add	s2,s2,a0
            *pd++ = '/';
 11a:	00190793          	addi	a5,s2,1
 11e:	02f00713          	li	a4,47
 122:	00e90023          	sb	a4,0(s2)
                if (pd >= dst + MAXPATH) {
 126:	ed440693          	addi	a3,s0,-300
            while (*ps) {
 12a:	0004c703          	lbu	a4,0(s1)
 12e:	c71d                	beqz	a4,15c <main+0x15c>
                *pd++ = *ps++;
 130:	0485                	addi	s1,s1,1
 132:	0785                	addi	a5,a5,1
 134:	fee78fa3          	sb	a4,-1(a5)
                if (pd >= dst + MAXPATH) {
 138:	fed7e9e3          	bltu	a5,a3,12a <main+0x12a>
                    fprintf(2, "mv: fail! final dst path too long (exceed MAX=%d)!\n", MAXPATH);
 13c:	10400613          	li	a2,260
 140:	00001597          	auipc	a1,0x1
 144:	8e858593          	addi	a1,a1,-1816 # a28 <malloc+0x12a>
 148:	4509                	li	a0,2
 14a:	00000097          	auipc	ra,0x0
 14e:	6ce080e7          	jalr	1742(ra) # 818 <fprintf>
                    exit(-1);
 152:	557d                	li	a0,-1
 154:	00000097          	auipc	ra,0x0
 158:	318080e7          	jalr	792(ra) # 46c <exit>
        }
    }
    printf("moving [%s] to [%s]\n", src, dst);
 15c:	dd040913          	addi	s2,s0,-560
 160:	864a                	mv	a2,s2
 162:	ed840493          	addi	s1,s0,-296
 166:	85a6                	mv	a1,s1
 168:	00001517          	auipc	a0,0x1
 16c:	91050513          	addi	a0,a0,-1776 # a78 <malloc+0x17a>
 170:	00000097          	auipc	ra,0x0
 174:	6d6080e7          	jalr	1750(ra) # 846 <printf>
    if (rename(src, dst) < 0) {
 178:	85ca                	mv	a1,s2
 17a:	8526                	mv	a0,s1
 17c:	00000097          	auipc	ra,0x0
 180:	3dc080e7          	jalr	988(ra) # 558 <rename>
 184:	00054763          	bltz	a0,192 <main+0x192>
        fprintf(2, "mv: fail to rename %s to %s!\n", src, dst);
        exit(-1);
    }
    exit(0);
 188:	4501                	li	a0,0
 18a:	00000097          	auipc	ra,0x0
 18e:	2e2080e7          	jalr	738(ra) # 46c <exit>
        fprintf(2, "mv: fail to rename %s to %s!\n", src, dst);
 192:	86ca                	mv	a3,s2
 194:	8626                	mv	a2,s1
 196:	00001597          	auipc	a1,0x1
 19a:	8fa58593          	addi	a1,a1,-1798 # a90 <malloc+0x192>
 19e:	4509                	li	a0,2
 1a0:	00000097          	auipc	ra,0x0
 1a4:	678080e7          	jalr	1656(ra) # 818 <fprintf>
        exit(-1);
 1a8:	557d                	li	a0,-1
 1aa:	00000097          	auipc	ra,0x0
 1ae:	2c2080e7          	jalr	706(ra) # 46c <exit>

00000000000001b2 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1b2:	1141                	addi	sp,sp,-16
 1b4:	e422                	sd	s0,8(sp)
 1b6:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1b8:	87aa                	mv	a5,a0
 1ba:	0585                	addi	a1,a1,1
 1bc:	0785                	addi	a5,a5,1
 1be:	fff5c703          	lbu	a4,-1(a1)
 1c2:	fee78fa3          	sb	a4,-1(a5)
 1c6:	fb75                	bnez	a4,1ba <strcpy+0x8>
    ;
  return os;
}
 1c8:	6422                	ld	s0,8(sp)
 1ca:	0141                	addi	sp,sp,16
 1cc:	8082                	ret

00000000000001ce <strcat>:

char*
strcat(char *s, const char *t)
{
 1ce:	1141                	addi	sp,sp,-16
 1d0:	e422                	sd	s0,8(sp)
 1d2:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1d4:	00054783          	lbu	a5,0(a0)
 1d8:	c385                	beqz	a5,1f8 <strcat+0x2a>
 1da:	87aa                	mv	a5,a0
    s++;
 1dc:	0785                	addi	a5,a5,1
  while(*s)
 1de:	0007c703          	lbu	a4,0(a5)
 1e2:	ff6d                	bnez	a4,1dc <strcat+0xe>
  while((*s++ = *t++))
 1e4:	0585                	addi	a1,a1,1
 1e6:	0785                	addi	a5,a5,1
 1e8:	fff5c703          	lbu	a4,-1(a1)
 1ec:	fee78fa3          	sb	a4,-1(a5)
 1f0:	fb75                	bnez	a4,1e4 <strcat+0x16>
    ;
  return os;
}
 1f2:	6422                	ld	s0,8(sp)
 1f4:	0141                	addi	sp,sp,16
 1f6:	8082                	ret
  while(*s)
 1f8:	87aa                	mv	a5,a0
 1fa:	b7ed                	j	1e4 <strcat+0x16>

00000000000001fc <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1fc:	1141                	addi	sp,sp,-16
 1fe:	e422                	sd	s0,8(sp)
 200:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 202:	00054783          	lbu	a5,0(a0)
 206:	cb91                	beqz	a5,21a <strcmp+0x1e>
 208:	0005c703          	lbu	a4,0(a1)
 20c:	00f71763          	bne	a4,a5,21a <strcmp+0x1e>
    p++, q++;
 210:	0505                	addi	a0,a0,1
 212:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 214:	00054783          	lbu	a5,0(a0)
 218:	fbe5                	bnez	a5,208 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 21a:	0005c503          	lbu	a0,0(a1)
}
 21e:	40a7853b          	subw	a0,a5,a0
 222:	6422                	ld	s0,8(sp)
 224:	0141                	addi	sp,sp,16
 226:	8082                	ret

0000000000000228 <strlen>:

uint
strlen(const char *s)
{
 228:	1141                	addi	sp,sp,-16
 22a:	e422                	sd	s0,8(sp)
 22c:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 22e:	00054783          	lbu	a5,0(a0)
 232:	cf91                	beqz	a5,24e <strlen+0x26>
 234:	0505                	addi	a0,a0,1
 236:	87aa                	mv	a5,a0
 238:	86be                	mv	a3,a5
 23a:	0785                	addi	a5,a5,1
 23c:	fff7c703          	lbu	a4,-1(a5)
 240:	ff65                	bnez	a4,238 <strlen+0x10>
 242:	40a6853b          	subw	a0,a3,a0
 246:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 248:	6422                	ld	s0,8(sp)
 24a:	0141                	addi	sp,sp,16
 24c:	8082                	ret
  for(n = 0; s[n]; n++)
 24e:	4501                	li	a0,0
 250:	bfe5                	j	248 <strlen+0x20>

0000000000000252 <memset>:

void*
memset(void *dst, int c, uint n)
{
 252:	1141                	addi	sp,sp,-16
 254:	e422                	sd	s0,8(sp)
 256:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 258:	ca19                	beqz	a2,26e <memset+0x1c>
 25a:	87aa                	mv	a5,a0
 25c:	1602                	slli	a2,a2,0x20
 25e:	9201                	srli	a2,a2,0x20
 260:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 264:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 268:	0785                	addi	a5,a5,1
 26a:	fee79de3          	bne	a5,a4,264 <memset+0x12>
  }
  return dst;
}
 26e:	6422                	ld	s0,8(sp)
 270:	0141                	addi	sp,sp,16
 272:	8082                	ret

0000000000000274 <strchr>:

char*
strchr(const char *s, char c)
{
 274:	1141                	addi	sp,sp,-16
 276:	e422                	sd	s0,8(sp)
 278:	0800                	addi	s0,sp,16
  for(; *s; s++)
 27a:	00054783          	lbu	a5,0(a0)
 27e:	cb99                	beqz	a5,294 <strchr+0x20>
    if(*s == c)
 280:	00f58763          	beq	a1,a5,28e <strchr+0x1a>
  for(; *s; s++)
 284:	0505                	addi	a0,a0,1
 286:	00054783          	lbu	a5,0(a0)
 28a:	fbfd                	bnez	a5,280 <strchr+0xc>
      return (char*)s;
  return 0;
 28c:	4501                	li	a0,0
}
 28e:	6422                	ld	s0,8(sp)
 290:	0141                	addi	sp,sp,16
 292:	8082                	ret
  return 0;
 294:	4501                	li	a0,0
 296:	bfe5                	j	28e <strchr+0x1a>

0000000000000298 <gets>:

char*
gets(char *buf, int max)
{
 298:	711d                	addi	sp,sp,-96
 29a:	ec86                	sd	ra,88(sp)
 29c:	e8a2                	sd	s0,80(sp)
 29e:	e4a6                	sd	s1,72(sp)
 2a0:	e0ca                	sd	s2,64(sp)
 2a2:	fc4e                	sd	s3,56(sp)
 2a4:	f852                	sd	s4,48(sp)
 2a6:	f456                	sd	s5,40(sp)
 2a8:	f05a                	sd	s6,32(sp)
 2aa:	ec5e                	sd	s7,24(sp)
 2ac:	e862                	sd	s8,16(sp)
 2ae:	1080                	addi	s0,sp,96
 2b0:	8baa                	mv	s7,a0
 2b2:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2b4:	892a                	mv	s2,a0
 2b6:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2b8:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2bc:	4b29                	li	s6,10
 2be:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2c0:	89a6                	mv	s3,s1
 2c2:	2485                	addiw	s1,s1,1
 2c4:	0344d763          	bge	s1,s4,2f2 <gets+0x5a>
    cc = read(0, &c, 1);
 2c8:	4605                	li	a2,1
 2ca:	85d6                	mv	a1,s5
 2cc:	4501                	li	a0,0
 2ce:	00000097          	auipc	ra,0x0
 2d2:	1bc080e7          	jalr	444(ra) # 48a <read>
    if(cc < 1)
 2d6:	00a05e63          	blez	a0,2f2 <gets+0x5a>
    buf[i++] = c;
 2da:	faf44783          	lbu	a5,-81(s0)
 2de:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2e2:	01678763          	beq	a5,s6,2f0 <gets+0x58>
 2e6:	0905                	addi	s2,s2,1
 2e8:	fd879ce3          	bne	a5,s8,2c0 <gets+0x28>
    buf[i++] = c;
 2ec:	89a6                	mv	s3,s1
 2ee:	a011                	j	2f2 <gets+0x5a>
 2f0:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2f2:	99de                	add	s3,s3,s7
 2f4:	00098023          	sb	zero,0(s3)
  return buf;
}
 2f8:	855e                	mv	a0,s7
 2fa:	60e6                	ld	ra,88(sp)
 2fc:	6446                	ld	s0,80(sp)
 2fe:	64a6                	ld	s1,72(sp)
 300:	6906                	ld	s2,64(sp)
 302:	79e2                	ld	s3,56(sp)
 304:	7a42                	ld	s4,48(sp)
 306:	7aa2                	ld	s5,40(sp)
 308:	7b02                	ld	s6,32(sp)
 30a:	6be2                	ld	s7,24(sp)
 30c:	6c42                	ld	s8,16(sp)
 30e:	6125                	addi	sp,sp,96
 310:	8082                	ret

0000000000000312 <stat>:

int
stat(const char *n, struct stat *st)
{
 312:	1101                	addi	sp,sp,-32
 314:	ec06                	sd	ra,24(sp)
 316:	e822                	sd	s0,16(sp)
 318:	e04a                	sd	s2,0(sp)
 31a:	1000                	addi	s0,sp,32
 31c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 31e:	4581                	li	a1,0
 320:	00000097          	auipc	ra,0x0
 324:	19c080e7          	jalr	412(ra) # 4bc <open>
  if(fd < 0)
 328:	02054663          	bltz	a0,354 <stat+0x42>
 32c:	e426                	sd	s1,8(sp)
 32e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 330:	85ca                	mv	a1,s2
 332:	00000097          	auipc	ra,0x0
 336:	194080e7          	jalr	404(ra) # 4c6 <fstat>
 33a:	892a                	mv	s2,a0
  close(fd);
 33c:	8526                	mv	a0,s1
 33e:	00000097          	auipc	ra,0x0
 342:	160080e7          	jalr	352(ra) # 49e <close>
  return r;
 346:	64a2                	ld	s1,8(sp)
}
 348:	854a                	mv	a0,s2
 34a:	60e2                	ld	ra,24(sp)
 34c:	6442                	ld	s0,16(sp)
 34e:	6902                	ld	s2,0(sp)
 350:	6105                	addi	sp,sp,32
 352:	8082                	ret
    return -1;
 354:	597d                	li	s2,-1
 356:	bfcd                	j	348 <stat+0x36>

0000000000000358 <atoi>:

int
atoi(const char *s)
{
 358:	1141                	addi	sp,sp,-16
 35a:	e422                	sd	s0,8(sp)
 35c:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 35e:	00054703          	lbu	a4,0(a0)
 362:	02d00793          	li	a5,45
  int neg = 1;
 366:	4585                	li	a1,1
  if (*s == '-') {
 368:	04f70363          	beq	a4,a5,3ae <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 36c:	00054703          	lbu	a4,0(a0)
 370:	fd07079b          	addiw	a5,a4,-48
 374:	0ff7f793          	zext.b	a5,a5
 378:	46a5                	li	a3,9
 37a:	02f6ed63          	bltu	a3,a5,3b4 <atoi+0x5c>
  n = 0;
 37e:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 380:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 382:	0505                	addi	a0,a0,1
 384:	0026979b          	slliw	a5,a3,0x2
 388:	9fb5                	addw	a5,a5,a3
 38a:	0017979b          	slliw	a5,a5,0x1
 38e:	9fb9                	addw	a5,a5,a4
 390:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 394:	00054703          	lbu	a4,0(a0)
 398:	fd07079b          	addiw	a5,a4,-48
 39c:	0ff7f793          	zext.b	a5,a5
 3a0:	fef671e3          	bgeu	a2,a5,382 <atoi+0x2a>
  return n * neg;
}
 3a4:	02d5853b          	mulw	a0,a1,a3
 3a8:	6422                	ld	s0,8(sp)
 3aa:	0141                	addi	sp,sp,16
 3ac:	8082                	ret
    s++;
 3ae:	0505                	addi	a0,a0,1
    neg = -1;
 3b0:	55fd                	li	a1,-1
 3b2:	bf6d                	j	36c <atoi+0x14>
  n = 0;
 3b4:	4681                	li	a3,0
 3b6:	b7fd                	j	3a4 <atoi+0x4c>

00000000000003b8 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3b8:	1141                	addi	sp,sp,-16
 3ba:	e422                	sd	s0,8(sp)
 3bc:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3be:	02b57463          	bgeu	a0,a1,3e6 <memmove+0x2e>
    while(n-- > 0)
 3c2:	00c05f63          	blez	a2,3e0 <memmove+0x28>
 3c6:	1602                	slli	a2,a2,0x20
 3c8:	9201                	srli	a2,a2,0x20
 3ca:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3ce:	872a                	mv	a4,a0
      *dst++ = *src++;
 3d0:	0585                	addi	a1,a1,1
 3d2:	0705                	addi	a4,a4,1
 3d4:	fff5c683          	lbu	a3,-1(a1)
 3d8:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3dc:	fef71ae3          	bne	a4,a5,3d0 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3e0:	6422                	ld	s0,8(sp)
 3e2:	0141                	addi	sp,sp,16
 3e4:	8082                	ret
    dst += n;
 3e6:	00c50733          	add	a4,a0,a2
    src += n;
 3ea:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3ec:	fec05ae3          	blez	a2,3e0 <memmove+0x28>
 3f0:	fff6079b          	addiw	a5,a2,-1
 3f4:	1782                	slli	a5,a5,0x20
 3f6:	9381                	srli	a5,a5,0x20
 3f8:	fff7c793          	not	a5,a5
 3fc:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3fe:	15fd                	addi	a1,a1,-1
 400:	177d                	addi	a4,a4,-1
 402:	0005c683          	lbu	a3,0(a1)
 406:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 40a:	fee79ae3          	bne	a5,a4,3fe <memmove+0x46>
 40e:	bfc9                	j	3e0 <memmove+0x28>

0000000000000410 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 410:	1141                	addi	sp,sp,-16
 412:	e422                	sd	s0,8(sp)
 414:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 416:	ca05                	beqz	a2,446 <memcmp+0x36>
 418:	fff6069b          	addiw	a3,a2,-1
 41c:	1682                	slli	a3,a3,0x20
 41e:	9281                	srli	a3,a3,0x20
 420:	0685                	addi	a3,a3,1
 422:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 424:	00054783          	lbu	a5,0(a0)
 428:	0005c703          	lbu	a4,0(a1)
 42c:	00e79863          	bne	a5,a4,43c <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 430:	0505                	addi	a0,a0,1
    p2++;
 432:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 434:	fed518e3          	bne	a0,a3,424 <memcmp+0x14>
  }
  return 0;
 438:	4501                	li	a0,0
 43a:	a019                	j	440 <memcmp+0x30>
      return *p1 - *p2;
 43c:	40e7853b          	subw	a0,a5,a4
}
 440:	6422                	ld	s0,8(sp)
 442:	0141                	addi	sp,sp,16
 444:	8082                	ret
  return 0;
 446:	4501                	li	a0,0
 448:	bfe5                	j	440 <memcmp+0x30>

000000000000044a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 44a:	1141                	addi	sp,sp,-16
 44c:	e406                	sd	ra,8(sp)
 44e:	e022                	sd	s0,0(sp)
 450:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 452:	00000097          	auipc	ra,0x0
 456:	f66080e7          	jalr	-154(ra) # 3b8 <memmove>
}
 45a:	60a2                	ld	ra,8(sp)
 45c:	6402                	ld	s0,0(sp)
 45e:	0141                	addi	sp,sp,16
 460:	8082                	ret

0000000000000462 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 462:	1f500893          	li	a7,501
 ecall
 466:	00000073          	ecall
 ret
 46a:	8082                	ret

000000000000046c <exit>:
.global exit
exit:
 li a7, SYS_exit
 46c:	05d00893          	li	a7,93
 ecall
 470:	00000073          	ecall
 ret
 474:	8082                	ret

0000000000000476 <wait>:
.global wait
wait:
 li a7, SYS_wait
 476:	1f600893          	li	a7,502
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 480:	03b00893          	li	a7,59
 ecall
 484:	00000073          	ecall
 ret
 488:	8082                	ret

000000000000048a <read>:
.global read
read:
 li a7, SYS_read
 48a:	03f00893          	li	a7,63
 ecall
 48e:	00000073          	ecall
 ret
 492:	8082                	ret

0000000000000494 <write>:
.global write
write:
 li a7, SYS_write
 494:	04000893          	li	a7,64
 ecall
 498:	00000073          	ecall
 ret
 49c:	8082                	ret

000000000000049e <close>:
.global close
close:
 li a7, SYS_close
 49e:	03900893          	li	a7,57
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4a8:	1f700893          	li	a7,503
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4b2:	0dd00893          	li	a7,221
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <open>:
.global open
open:
 li a7, SYS_open
 4bc:	1fb00893          	li	a7,507
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4c6:	05000893          	li	a7,80
 ecall
 4ca:	00000073          	ecall
 ret
 4ce:	8082                	ret

00000000000004d0 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4d0:	1fc00893          	li	a7,508
 ecall
 4d4:	00000073          	ecall
 ret
 4d8:	8082                	ret

00000000000004da <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4da:	03100893          	li	a7,49
 ecall
 4de:	00000073          	ecall
 ret
 4e2:	8082                	ret

00000000000004e4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4e4:	48dd                	li	a7,23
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

0000000000000580 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 580:	1101                	addi	sp,sp,-32
 582:	ec06                	sd	ra,24(sp)
 584:	e822                	sd	s0,16(sp)
 586:	1000                	addi	s0,sp,32
 588:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 58c:	4605                	li	a2,1
 58e:	fef40593          	addi	a1,s0,-17
 592:	00000097          	auipc	ra,0x0
 596:	f02080e7          	jalr	-254(ra) # 494 <write>
}
 59a:	60e2                	ld	ra,24(sp)
 59c:	6442                	ld	s0,16(sp)
 59e:	6105                	addi	sp,sp,32
 5a0:	8082                	ret

00000000000005a2 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5a2:	7139                	addi	sp,sp,-64
 5a4:	fc06                	sd	ra,56(sp)
 5a6:	f822                	sd	s0,48(sp)
 5a8:	f426                	sd	s1,40(sp)
 5aa:	ec4e                	sd	s3,24(sp)
 5ac:	0080                	addi	s0,sp,64
 5ae:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5b0:	c299                	beqz	a3,5b6 <printint+0x14>
 5b2:	0805c963          	bltz	a1,644 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5b6:	2581                	sext.w	a1,a1
  neg = 0;
 5b8:	4881                	li	a7,0
  }

  i = 0;
 5ba:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5be:	86ce                	mv	a3,s3
  i = 0;
 5c0:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5c2:	2601                	sext.w	a2,a2
 5c4:	00000517          	auipc	a0,0x0
 5c8:	54c50513          	addi	a0,a0,1356 # b10 <digits>
 5cc:	883a                	mv	a6,a4
 5ce:	2705                	addiw	a4,a4,1
 5d0:	02c5f7bb          	remuw	a5,a1,a2
 5d4:	1782                	slli	a5,a5,0x20
 5d6:	9381                	srli	a5,a5,0x20
 5d8:	97aa                	add	a5,a5,a0
 5da:	0007c783          	lbu	a5,0(a5)
 5de:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5e2:	0005879b          	sext.w	a5,a1
 5e6:	02c5d5bb          	divuw	a1,a1,a2
 5ea:	0685                	addi	a3,a3,1
 5ec:	fec7f0e3          	bgeu	a5,a2,5cc <printint+0x2a>
  if(neg)
 5f0:	00088c63          	beqz	a7,608 <printint+0x66>
    buf[i++] = '-';
 5f4:	fd070793          	addi	a5,a4,-48
 5f8:	00878733          	add	a4,a5,s0
 5fc:	02d00793          	li	a5,45
 600:	fef70823          	sb	a5,-16(a4)
 604:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 608:	02e05863          	blez	a4,638 <printint+0x96>
 60c:	f04a                	sd	s2,32(sp)
 60e:	fc040913          	addi	s2,s0,-64
 612:	993a                	add	s2,s2,a4
 614:	19fd                	addi	s3,s3,-1
 616:	99ba                	add	s3,s3,a4
 618:	377d                	addiw	a4,a4,-1
 61a:	1702                	slli	a4,a4,0x20
 61c:	9301                	srli	a4,a4,0x20
 61e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 622:	fff94583          	lbu	a1,-1(s2)
 626:	8526                	mv	a0,s1
 628:	00000097          	auipc	ra,0x0
 62c:	f58080e7          	jalr	-168(ra) # 580 <putc>
  while(--i >= 0)
 630:	197d                	addi	s2,s2,-1
 632:	ff3918e3          	bne	s2,s3,622 <printint+0x80>
 636:	7902                	ld	s2,32(sp)
}
 638:	70e2                	ld	ra,56(sp)
 63a:	7442                	ld	s0,48(sp)
 63c:	74a2                	ld	s1,40(sp)
 63e:	69e2                	ld	s3,24(sp)
 640:	6121                	addi	sp,sp,64
 642:	8082                	ret
    x = -xx;
 644:	40b005bb          	negw	a1,a1
    neg = 1;
 648:	4885                	li	a7,1
    x = -xx;
 64a:	bf85                	j	5ba <printint+0x18>

000000000000064c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 64c:	715d                	addi	sp,sp,-80
 64e:	e486                	sd	ra,72(sp)
 650:	e0a2                	sd	s0,64(sp)
 652:	f84a                	sd	s2,48(sp)
 654:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 656:	0005c903          	lbu	s2,0(a1)
 65a:	1a090a63          	beqz	s2,80e <vprintf+0x1c2>
 65e:	fc26                	sd	s1,56(sp)
 660:	f44e                	sd	s3,40(sp)
 662:	f052                	sd	s4,32(sp)
 664:	ec56                	sd	s5,24(sp)
 666:	e85a                	sd	s6,16(sp)
 668:	e45e                	sd	s7,8(sp)
 66a:	8aaa                	mv	s5,a0
 66c:	8bb2                	mv	s7,a2
 66e:	00158493          	addi	s1,a1,1
  state = 0;
 672:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 674:	02500a13          	li	s4,37
 678:	4b55                	li	s6,21
 67a:	a839                	j	698 <vprintf+0x4c>
        putc(fd, c);
 67c:	85ca                	mv	a1,s2
 67e:	8556                	mv	a0,s5
 680:	00000097          	auipc	ra,0x0
 684:	f00080e7          	jalr	-256(ra) # 580 <putc>
 688:	a019                	j	68e <vprintf+0x42>
    } else if(state == '%'){
 68a:	01498d63          	beq	s3,s4,6a4 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 68e:	0485                	addi	s1,s1,1
 690:	fff4c903          	lbu	s2,-1(s1)
 694:	16090763          	beqz	s2,802 <vprintf+0x1b6>
    if(state == 0){
 698:	fe0999e3          	bnez	s3,68a <vprintf+0x3e>
      if(c == '%'){
 69c:	ff4910e3          	bne	s2,s4,67c <vprintf+0x30>
        state = '%';
 6a0:	89d2                	mv	s3,s4
 6a2:	b7f5                	j	68e <vprintf+0x42>
      if(c == 'd'){
 6a4:	13490463          	beq	s2,s4,7cc <vprintf+0x180>
 6a8:	f9d9079b          	addiw	a5,s2,-99
 6ac:	0ff7f793          	zext.b	a5,a5
 6b0:	12fb6763          	bltu	s6,a5,7de <vprintf+0x192>
 6b4:	f9d9079b          	addiw	a5,s2,-99
 6b8:	0ff7f713          	zext.b	a4,a5
 6bc:	12eb6163          	bltu	s6,a4,7de <vprintf+0x192>
 6c0:	00271793          	slli	a5,a4,0x2
 6c4:	00000717          	auipc	a4,0x0
 6c8:	3f470713          	addi	a4,a4,1012 # ab8 <malloc+0x1ba>
 6cc:	97ba                	add	a5,a5,a4
 6ce:	439c                	lw	a5,0(a5)
 6d0:	97ba                	add	a5,a5,a4
 6d2:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6d4:	008b8913          	addi	s2,s7,8
 6d8:	4685                	li	a3,1
 6da:	4629                	li	a2,10
 6dc:	000ba583          	lw	a1,0(s7)
 6e0:	8556                	mv	a0,s5
 6e2:	00000097          	auipc	ra,0x0
 6e6:	ec0080e7          	jalr	-320(ra) # 5a2 <printint>
 6ea:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6ec:	4981                	li	s3,0
 6ee:	b745                	j	68e <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6f0:	008b8913          	addi	s2,s7,8
 6f4:	4681                	li	a3,0
 6f6:	4629                	li	a2,10
 6f8:	000ba583          	lw	a1,0(s7)
 6fc:	8556                	mv	a0,s5
 6fe:	00000097          	auipc	ra,0x0
 702:	ea4080e7          	jalr	-348(ra) # 5a2 <printint>
 706:	8bca                	mv	s7,s2
      state = 0;
 708:	4981                	li	s3,0
 70a:	b751                	j	68e <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 70c:	008b8913          	addi	s2,s7,8
 710:	4681                	li	a3,0
 712:	4641                	li	a2,16
 714:	000ba583          	lw	a1,0(s7)
 718:	8556                	mv	a0,s5
 71a:	00000097          	auipc	ra,0x0
 71e:	e88080e7          	jalr	-376(ra) # 5a2 <printint>
 722:	8bca                	mv	s7,s2
      state = 0;
 724:	4981                	li	s3,0
 726:	b7a5                	j	68e <vprintf+0x42>
 728:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 72a:	008b8c13          	addi	s8,s7,8
 72e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 732:	03000593          	li	a1,48
 736:	8556                	mv	a0,s5
 738:	00000097          	auipc	ra,0x0
 73c:	e48080e7          	jalr	-440(ra) # 580 <putc>
  putc(fd, 'x');
 740:	07800593          	li	a1,120
 744:	8556                	mv	a0,s5
 746:	00000097          	auipc	ra,0x0
 74a:	e3a080e7          	jalr	-454(ra) # 580 <putc>
 74e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 750:	00000b97          	auipc	s7,0x0
 754:	3c0b8b93          	addi	s7,s7,960 # b10 <digits>
 758:	03c9d793          	srli	a5,s3,0x3c
 75c:	97de                	add	a5,a5,s7
 75e:	0007c583          	lbu	a1,0(a5)
 762:	8556                	mv	a0,s5
 764:	00000097          	auipc	ra,0x0
 768:	e1c080e7          	jalr	-484(ra) # 580 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 76c:	0992                	slli	s3,s3,0x4
 76e:	397d                	addiw	s2,s2,-1
 770:	fe0914e3          	bnez	s2,758 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 774:	8be2                	mv	s7,s8
      state = 0;
 776:	4981                	li	s3,0
 778:	6c02                	ld	s8,0(sp)
 77a:	bf11                	j	68e <vprintf+0x42>
        s = va_arg(ap, char*);
 77c:	008b8993          	addi	s3,s7,8
 780:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 784:	02090163          	beqz	s2,7a6 <vprintf+0x15a>
        while(*s != 0){
 788:	00094583          	lbu	a1,0(s2)
 78c:	c9a5                	beqz	a1,7fc <vprintf+0x1b0>
          putc(fd, *s);
 78e:	8556                	mv	a0,s5
 790:	00000097          	auipc	ra,0x0
 794:	df0080e7          	jalr	-528(ra) # 580 <putc>
          s++;
 798:	0905                	addi	s2,s2,1
        while(*s != 0){
 79a:	00094583          	lbu	a1,0(s2)
 79e:	f9e5                	bnez	a1,78e <vprintf+0x142>
        s = va_arg(ap, char*);
 7a0:	8bce                	mv	s7,s3
      state = 0;
 7a2:	4981                	li	s3,0
 7a4:	b5ed                	j	68e <vprintf+0x42>
          s = "(null)";
 7a6:	00000917          	auipc	s2,0x0
 7aa:	30a90913          	addi	s2,s2,778 # ab0 <malloc+0x1b2>
        while(*s != 0){
 7ae:	02800593          	li	a1,40
 7b2:	bff1                	j	78e <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7b4:	008b8913          	addi	s2,s7,8
 7b8:	000bc583          	lbu	a1,0(s7)
 7bc:	8556                	mv	a0,s5
 7be:	00000097          	auipc	ra,0x0
 7c2:	dc2080e7          	jalr	-574(ra) # 580 <putc>
 7c6:	8bca                	mv	s7,s2
      state = 0;
 7c8:	4981                	li	s3,0
 7ca:	b5d1                	j	68e <vprintf+0x42>
        putc(fd, c);
 7cc:	02500593          	li	a1,37
 7d0:	8556                	mv	a0,s5
 7d2:	00000097          	auipc	ra,0x0
 7d6:	dae080e7          	jalr	-594(ra) # 580 <putc>
      state = 0;
 7da:	4981                	li	s3,0
 7dc:	bd4d                	j	68e <vprintf+0x42>
        putc(fd, '%');
 7de:	02500593          	li	a1,37
 7e2:	8556                	mv	a0,s5
 7e4:	00000097          	auipc	ra,0x0
 7e8:	d9c080e7          	jalr	-612(ra) # 580 <putc>
        putc(fd, c);
 7ec:	85ca                	mv	a1,s2
 7ee:	8556                	mv	a0,s5
 7f0:	00000097          	auipc	ra,0x0
 7f4:	d90080e7          	jalr	-624(ra) # 580 <putc>
      state = 0;
 7f8:	4981                	li	s3,0
 7fa:	bd51                	j	68e <vprintf+0x42>
        s = va_arg(ap, char*);
 7fc:	8bce                	mv	s7,s3
      state = 0;
 7fe:	4981                	li	s3,0
 800:	b579                	j	68e <vprintf+0x42>
 802:	74e2                	ld	s1,56(sp)
 804:	79a2                	ld	s3,40(sp)
 806:	7a02                	ld	s4,32(sp)
 808:	6ae2                	ld	s5,24(sp)
 80a:	6b42                	ld	s6,16(sp)
 80c:	6ba2                	ld	s7,8(sp)
    }
  }
}
 80e:	60a6                	ld	ra,72(sp)
 810:	6406                	ld	s0,64(sp)
 812:	7942                	ld	s2,48(sp)
 814:	6161                	addi	sp,sp,80
 816:	8082                	ret

0000000000000818 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 818:	715d                	addi	sp,sp,-80
 81a:	ec06                	sd	ra,24(sp)
 81c:	e822                	sd	s0,16(sp)
 81e:	1000                	addi	s0,sp,32
 820:	e010                	sd	a2,0(s0)
 822:	e414                	sd	a3,8(s0)
 824:	e818                	sd	a4,16(s0)
 826:	ec1c                	sd	a5,24(s0)
 828:	03043023          	sd	a6,32(s0)
 82c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 830:	8622                	mv	a2,s0
 832:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 836:	00000097          	auipc	ra,0x0
 83a:	e16080e7          	jalr	-490(ra) # 64c <vprintf>
}
 83e:	60e2                	ld	ra,24(sp)
 840:	6442                	ld	s0,16(sp)
 842:	6161                	addi	sp,sp,80
 844:	8082                	ret

0000000000000846 <printf>:

void
printf(const char *fmt, ...)
{
 846:	711d                	addi	sp,sp,-96
 848:	ec06                	sd	ra,24(sp)
 84a:	e822                	sd	s0,16(sp)
 84c:	1000                	addi	s0,sp,32
 84e:	e40c                	sd	a1,8(s0)
 850:	e810                	sd	a2,16(s0)
 852:	ec14                	sd	a3,24(s0)
 854:	f018                	sd	a4,32(s0)
 856:	f41c                	sd	a5,40(s0)
 858:	03043823          	sd	a6,48(s0)
 85c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 860:	00840613          	addi	a2,s0,8
 864:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 868:	85aa                	mv	a1,a0
 86a:	4505                	li	a0,1
 86c:	00000097          	auipc	ra,0x0
 870:	de0080e7          	jalr	-544(ra) # 64c <vprintf>
}
 874:	60e2                	ld	ra,24(sp)
 876:	6442                	ld	s0,16(sp)
 878:	6125                	addi	sp,sp,96
 87a:	8082                	ret

000000000000087c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 87c:	1141                	addi	sp,sp,-16
 87e:	e422                	sd	s0,8(sp)
 880:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 882:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 886:	00000797          	auipc	a5,0x0
 88a:	68a7b783          	ld	a5,1674(a5) # f10 <freep>
 88e:	a02d                	j	8b8 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 890:	4618                	lw	a4,8(a2)
 892:	9f2d                	addw	a4,a4,a1
 894:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 898:	6398                	ld	a4,0(a5)
 89a:	6310                	ld	a2,0(a4)
 89c:	a83d                	j	8da <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 89e:	ff852703          	lw	a4,-8(a0)
 8a2:	9f31                	addw	a4,a4,a2
 8a4:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8a6:	ff053683          	ld	a3,-16(a0)
 8aa:	a091                	j	8ee <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ac:	6398                	ld	a4,0(a5)
 8ae:	00e7e463          	bltu	a5,a4,8b6 <free+0x3a>
 8b2:	00e6ea63          	bltu	a3,a4,8c6 <free+0x4a>
{
 8b6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8b8:	fed7fae3          	bgeu	a5,a3,8ac <free+0x30>
 8bc:	6398                	ld	a4,0(a5)
 8be:	00e6e463          	bltu	a3,a4,8c6 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8c2:	fee7eae3          	bltu	a5,a4,8b6 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8c6:	ff852583          	lw	a1,-8(a0)
 8ca:	6390                	ld	a2,0(a5)
 8cc:	02059813          	slli	a6,a1,0x20
 8d0:	01c85713          	srli	a4,a6,0x1c
 8d4:	9736                	add	a4,a4,a3
 8d6:	fae60de3          	beq	a2,a4,890 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8da:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8de:	4790                	lw	a2,8(a5)
 8e0:	02061593          	slli	a1,a2,0x20
 8e4:	01c5d713          	srli	a4,a1,0x1c
 8e8:	973e                	add	a4,a4,a5
 8ea:	fae68ae3          	beq	a3,a4,89e <free+0x22>
    p->s.ptr = bp->s.ptr;
 8ee:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8f0:	00000717          	auipc	a4,0x0
 8f4:	62f73023          	sd	a5,1568(a4) # f10 <freep>
}
 8f8:	6422                	ld	s0,8(sp)
 8fa:	0141                	addi	sp,sp,16
 8fc:	8082                	ret

00000000000008fe <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8fe:	7139                	addi	sp,sp,-64
 900:	fc06                	sd	ra,56(sp)
 902:	f822                	sd	s0,48(sp)
 904:	f426                	sd	s1,40(sp)
 906:	ec4e                	sd	s3,24(sp)
 908:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 90a:	02051493          	slli	s1,a0,0x20
 90e:	9081                	srli	s1,s1,0x20
 910:	04bd                	addi	s1,s1,15
 912:	8091                	srli	s1,s1,0x4
 914:	0014899b          	addiw	s3,s1,1
 918:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 91a:	00000517          	auipc	a0,0x0
 91e:	5f653503          	ld	a0,1526(a0) # f10 <freep>
 922:	c915                	beqz	a0,956 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 924:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 926:	4798                	lw	a4,8(a5)
 928:	08977f63          	bgeu	a4,s1,9c6 <malloc+0xc8>
 92c:	f04a                	sd	s2,32(sp)
 92e:	e852                	sd	s4,16(sp)
 930:	e456                	sd	s5,8(sp)
 932:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 934:	8a4e                	mv	s4,s3
 936:	0009871b          	sext.w	a4,s3
 93a:	6685                	lui	a3,0x1
 93c:	00d77363          	bgeu	a4,a3,942 <malloc+0x44>
 940:	6a05                	lui	s4,0x1
 942:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 946:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 94a:	00000917          	auipc	s2,0x0
 94e:	5c690913          	addi	s2,s2,1478 # f10 <freep>
  if(p == (char*)-1)
 952:	5afd                	li	s5,-1
 954:	a099                	j	99a <malloc+0x9c>
 956:	f04a                	sd	s2,32(sp)
 958:	e852                	sd	s4,16(sp)
 95a:	e456                	sd	s5,8(sp)
 95c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 95e:	00000717          	auipc	a4,0x0
 962:	5b270713          	addi	a4,a4,1458 # f10 <freep>
 966:	00000797          	auipc	a5,0x0
 96a:	5b278793          	addi	a5,a5,1458 # f18 <base>
 96e:	e31c                	sd	a5,0(a4)
 970:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 972:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 976:	bf7d                	j	934 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 978:	6398                	ld	a4,0(a5)
 97a:	e118                	sd	a4,0(a0)
 97c:	a08d                	j	9de <malloc+0xe0>
  hp->s.size = nu;
 97e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 982:	0541                	addi	a0,a0,16
 984:	00000097          	auipc	ra,0x0
 988:	ef8080e7          	jalr	-264(ra) # 87c <free>
  return freep;
 98c:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 990:	c13d                	beqz	a0,9f6 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 992:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 994:	4798                	lw	a4,8(a5)
 996:	02977463          	bgeu	a4,s1,9be <malloc+0xc0>
    if(p == freep)
 99a:	00093703          	ld	a4,0(s2)
 99e:	853e                	mv	a0,a5
 9a0:	fef719e3          	bne	a4,a5,992 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9a4:	8552                	mv	a0,s4
 9a6:	00000097          	auipc	ra,0x0
 9aa:	b50080e7          	jalr	-1200(ra) # 4f6 <sbrk>
  if(p == (char*)-1)
 9ae:	fd5518e3          	bne	a0,s5,97e <malloc+0x80>
        return 0;
 9b2:	4501                	li	a0,0
 9b4:	7902                	ld	s2,32(sp)
 9b6:	6a42                	ld	s4,16(sp)
 9b8:	6aa2                	ld	s5,8(sp)
 9ba:	6b02                	ld	s6,0(sp)
 9bc:	a03d                	j	9ea <malloc+0xec>
 9be:	7902                	ld	s2,32(sp)
 9c0:	6a42                	ld	s4,16(sp)
 9c2:	6aa2                	ld	s5,8(sp)
 9c4:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9c6:	fae489e3          	beq	s1,a4,978 <malloc+0x7a>
        p->s.size -= nunits;
 9ca:	4137073b          	subw	a4,a4,s3
 9ce:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9d0:	02071693          	slli	a3,a4,0x20
 9d4:	01c6d713          	srli	a4,a3,0x1c
 9d8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9da:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9de:	00000717          	auipc	a4,0x0
 9e2:	52a73923          	sd	a0,1330(a4) # f10 <freep>
      return (void*)(p + 1);
 9e6:	01078513          	addi	a0,a5,16
  }
}
 9ea:	70e2                	ld	ra,56(sp)
 9ec:	7442                	ld	s0,48(sp)
 9ee:	74a2                	ld	s1,40(sp)
 9f0:	69e2                	ld	s3,24(sp)
 9f2:	6121                	addi	sp,sp,64
 9f4:	8082                	ret
 9f6:	7902                	ld	s2,32(sp)
 9f8:	6a42                	ld	s4,16(sp)
 9fa:	6aa2                	ld	s5,8(sp)
 9fc:	6b02                	ld	s6,0(sp)
 9fe:	b7f5                	j	9ea <malloc+0xec>
