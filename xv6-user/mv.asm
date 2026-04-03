
xv6-user/_mv:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/include/fcntl.h"
#include "kernel/include/param.h"
#include "xv6-user/user.h"

int main(int argc, char *argv[])
{
   0:	d9010113          	addi	sp,sp,-624
   4:	26113423          	sd	ra,616(sp)
   8:	26813023          	sd	s0,608(sp)
   c:	1c80                	addi	s0,sp,624
    if (argc < 3) {
   e:	4789                	li	a5,2
  10:	02a7c463          	blt	a5,a0,38 <main+0x38>
  14:	24913c23          	sd	s1,600(sp)
  18:	25213823          	sd	s2,592(sp)
        fprintf(2, "Usage: mv old_name new_name\n");
  1c:	00001597          	auipc	a1,0x1
  20:	9bc58593          	addi	a1,a1,-1604 # 9d8 <malloc+0x102>
  24:	4509                	li	a0,2
  26:	00000097          	auipc	ra,0x0
  2a:	7ca080e7          	jalr	1994(ra) # 7f0 <fprintf>
        exit(1);
  2e:	4505                	li	a0,1
  30:	00000097          	auipc	ra,0x0
  34:	43a080e7          	jalr	1082(ra) # 46a <exit>
  38:	24913c23          	sd	s1,600(sp)
  3c:	25213823          	sd	s2,592(sp)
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
  68:	44a080e7          	jalr	1098(ra) # 4ae <open>
  6c:	84aa                	mv	s1,a0
    if (fd >= 0) {
  6e:	0e054763          	bltz	a0,15c <main+0x15c>
        struct stat st;
        fstat(fd, &st);
  72:	d9840593          	addi	a1,s0,-616
  76:	00000097          	auipc	ra,0x0
  7a:	440080e7          	jalr	1088(ra) # 4b6 <fstat>
        close(fd);
  7e:	8526                	mv	a0,s1
  80:	00000097          	auipc	ra,0x0
  84:	416080e7          	jalr	1046(ra) # 496 <close>
        if (st.type == T_DIR) {
  88:	dc041703          	lh	a4,-576(s0)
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
  9a:	9a258593          	addi	a1,a1,-1630 # a38 <malloc+0x162>
  9e:	4509                	li	a0,2
  a0:	00000097          	auipc	ra,0x0
  a4:	750080e7          	jalr	1872(ra) # 7f0 <fprintf>
            exit(-1);
  a8:	557d                	li	a0,-1
  aa:	00000097          	auipc	ra,0x0
  ae:	3c0080e7          	jalr	960(ra) # 46a <exit>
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
 144:	8c058593          	addi	a1,a1,-1856 # a00 <malloc+0x12a>
 148:	4509                	li	a0,2
 14a:	00000097          	auipc	ra,0x0
 14e:	6a6080e7          	jalr	1702(ra) # 7f0 <fprintf>
                    exit(-1);
 152:	557d                	li	a0,-1
 154:	00000097          	auipc	ra,0x0
 158:	316080e7          	jalr	790(ra) # 46a <exit>
        }
    }
    printf("moving [%s] to [%s]\n", src, dst);
 15c:	dd040913          	addi	s2,s0,-560
 160:	864a                	mv	a2,s2
 162:	ed840493          	addi	s1,s0,-296
 166:	85a6                	mv	a1,s1
 168:	00001517          	auipc	a0,0x1
 16c:	8e850513          	addi	a0,a0,-1816 # a50 <malloc+0x17a>
 170:	00000097          	auipc	ra,0x0
 174:	6ae080e7          	jalr	1710(ra) # 81e <printf>
    if (rename(src, dst) < 0) {
 178:	85ca                	mv	a1,s2
 17a:	8526                	mv	a0,s1
 17c:	00000097          	auipc	ra,0x0
 180:	3b6080e7          	jalr	950(ra) # 532 <rename>
 184:	00054763          	bltz	a0,192 <main+0x192>
        fprintf(2, "mv: fail to rename %s to %s!\n", src, dst);
        exit(-1);
    }
    exit(0);
 188:	4501                	li	a0,0
 18a:	00000097          	auipc	ra,0x0
 18e:	2e0080e7          	jalr	736(ra) # 46a <exit>
        fprintf(2, "mv: fail to rename %s to %s!\n", src, dst);
 192:	86ca                	mv	a3,s2
 194:	8626                	mv	a2,s1
 196:	00001597          	auipc	a1,0x1
 19a:	8d258593          	addi	a1,a1,-1838 # a68 <malloc+0x192>
 19e:	4509                	li	a0,2
 1a0:	00000097          	auipc	ra,0x0
 1a4:	650080e7          	jalr	1616(ra) # 7f0 <fprintf>
        exit(-1);
 1a8:	557d                	li	a0,-1
 1aa:	00000097          	auipc	ra,0x0
 1ae:	2c0080e7          	jalr	704(ra) # 46a <exit>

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
 2d2:	1b6080e7          	jalr	438(ra) # 484 <read>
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
 324:	18e080e7          	jalr	398(ra) # 4ae <open>
  if(fd < 0)
 328:	02054663          	bltz	a0,354 <stat+0x42>
 32c:	e426                	sd	s1,8(sp)
 32e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 330:	85ca                	mv	a1,s2
 332:	00000097          	auipc	ra,0x0
 336:	184080e7          	jalr	388(ra) # 4b6 <fstat>
 33a:	892a                	mv	s2,a0
  close(fd);
 33c:	8526                	mv	a0,s1
 33e:	00000097          	auipc	ra,0x0
 342:	158080e7          	jalr	344(ra) # 496 <close>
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
 462:	4885                	li	a7,1
 ecall
 464:	00000073          	ecall
 ret
 468:	8082                	ret

000000000000046a <exit>:
.global exit
exit:
 li a7, SYS_exit
 46a:	05d00893          	li	a7,93
 ecall
 46e:	00000073          	ecall
 ret
 472:	8082                	ret

0000000000000474 <wait>:
.global wait
wait:
 li a7, SYS_wait
 474:	488d                	li	a7,3
 ecall
 476:	00000073          	ecall
 ret
 47a:	8082                	ret

000000000000047c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 47c:	4891                	li	a7,4
 ecall
 47e:	00000073          	ecall
 ret
 482:	8082                	ret

0000000000000484 <read>:
.global read
read:
 li a7, SYS_read
 484:	4895                	li	a7,5
 ecall
 486:	00000073          	ecall
 ret
 48a:	8082                	ret

000000000000048c <write>:
.global write
write:
 li a7, SYS_write
 48c:	04000893          	li	a7,64
 ecall
 490:	00000073          	ecall
 ret
 494:	8082                	ret

0000000000000496 <close>:
.global close
close:
 li a7, SYS_close
 496:	48d5                	li	a7,21
 ecall
 498:	00000073          	ecall
 ret
 49c:	8082                	ret

000000000000049e <kill>:
.global kill
kill:
 li a7, SYS_kill
 49e:	4899                	li	a7,6
 ecall
 4a0:	00000073          	ecall
 ret
 4a4:	8082                	ret

00000000000004a6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4a6:	489d                	li	a7,7
 ecall
 4a8:	00000073          	ecall
 ret
 4ac:	8082                	ret

00000000000004ae <open>:
.global open
open:
 li a7, SYS_open
 4ae:	48bd                	li	a7,15
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4b6:	48a1                	li	a7,8
 ecall
 4b8:	00000073          	ecall
 ret
 4bc:	8082                	ret

00000000000004be <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4be:	48d1                	li	a7,20
 ecall
 4c0:	00000073          	ecall
 ret
 4c4:	8082                	ret

00000000000004c6 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4c6:	48a5                	li	a7,9
 ecall
 4c8:	00000073          	ecall
 ret
 4cc:	8082                	ret

00000000000004ce <dup>:
.global dup
dup:
 li a7, SYS_dup
 4ce:	48a9                	li	a7,10
 ecall
 4d0:	00000073          	ecall
 ret
 4d4:	8082                	ret

00000000000004d6 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4d6:	0ac00893          	li	a7,172
 ecall
 4da:	00000073          	ecall
 ret
 4de:	8082                	ret

00000000000004e0 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4e0:	48b1                	li	a7,12
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4e8:	48b5                	li	a7,13
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4f0:	48b9                	li	a7,14
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4f8:	48d9                	li	a7,22
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <dev>:
.global dev
dev:
 li a7, SYS_dev
 500:	48dd                	li	a7,23
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 508:	48e1                	li	a7,24
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 510:	48c5                	li	a7,17
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <remove>:
.global remove
remove:
 li a7, SYS_remove
 518:	02300893          	li	a7,35
 ecall
 51c:	00000073          	ecall
 ret
 520:	8082                	ret

0000000000000522 <trace>:
.global trace
trace:
 li a7, SYS_trace
 522:	48c9                	li	a7,18
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 52a:	48cd                	li	a7,19
 ecall
 52c:	00000073          	ecall
 ret
 530:	8082                	ret

0000000000000532 <rename>:
.global rename
rename:
 li a7, SYS_rename
 532:	48e9                	li	a7,26
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 53a:	0d200893          	li	a7,210
 ecall
 53e:	00000073          	ecall
 ret
 542:	8082                	ret

0000000000000544 <times>:
.global times
times:
 li a7, SYS_times
 544:	09900893          	li	a7,153
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <uname>:
.global uname
uname:
 li a7, SYS_uname
 54e:	0a000893          	li	a7,160
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 558:	1101                	addi	sp,sp,-32
 55a:	ec06                	sd	ra,24(sp)
 55c:	e822                	sd	s0,16(sp)
 55e:	1000                	addi	s0,sp,32
 560:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 564:	4605                	li	a2,1
 566:	fef40593          	addi	a1,s0,-17
 56a:	00000097          	auipc	ra,0x0
 56e:	f22080e7          	jalr	-222(ra) # 48c <write>
}
 572:	60e2                	ld	ra,24(sp)
 574:	6442                	ld	s0,16(sp)
 576:	6105                	addi	sp,sp,32
 578:	8082                	ret

000000000000057a <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 57a:	7139                	addi	sp,sp,-64
 57c:	fc06                	sd	ra,56(sp)
 57e:	f822                	sd	s0,48(sp)
 580:	f426                	sd	s1,40(sp)
 582:	ec4e                	sd	s3,24(sp)
 584:	0080                	addi	s0,sp,64
 586:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 588:	c299                	beqz	a3,58e <printint+0x14>
 58a:	0805c963          	bltz	a1,61c <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 58e:	2581                	sext.w	a1,a1
  neg = 0;
 590:	4881                	li	a7,0
  }

  i = 0;
 592:	fc040993          	addi	s3,s0,-64
  neg = 0;
 596:	86ce                	mv	a3,s3
  i = 0;
 598:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 59a:	2601                	sext.w	a2,a2
 59c:	00000517          	auipc	a0,0x0
 5a0:	54c50513          	addi	a0,a0,1356 # ae8 <digits>
 5a4:	883a                	mv	a6,a4
 5a6:	2705                	addiw	a4,a4,1
 5a8:	02c5f7bb          	remuw	a5,a1,a2
 5ac:	1782                	slli	a5,a5,0x20
 5ae:	9381                	srli	a5,a5,0x20
 5b0:	97aa                	add	a5,a5,a0
 5b2:	0007c783          	lbu	a5,0(a5)
 5b6:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5ba:	0005879b          	sext.w	a5,a1
 5be:	02c5d5bb          	divuw	a1,a1,a2
 5c2:	0685                	addi	a3,a3,1
 5c4:	fec7f0e3          	bgeu	a5,a2,5a4 <printint+0x2a>
  if(neg)
 5c8:	00088c63          	beqz	a7,5e0 <printint+0x66>
    buf[i++] = '-';
 5cc:	fd070793          	addi	a5,a4,-48
 5d0:	00878733          	add	a4,a5,s0
 5d4:	02d00793          	li	a5,45
 5d8:	fef70823          	sb	a5,-16(a4)
 5dc:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5e0:	02e05863          	blez	a4,610 <printint+0x96>
 5e4:	f04a                	sd	s2,32(sp)
 5e6:	fc040913          	addi	s2,s0,-64
 5ea:	993a                	add	s2,s2,a4
 5ec:	19fd                	addi	s3,s3,-1
 5ee:	99ba                	add	s3,s3,a4
 5f0:	377d                	addiw	a4,a4,-1
 5f2:	1702                	slli	a4,a4,0x20
 5f4:	9301                	srli	a4,a4,0x20
 5f6:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5fa:	fff94583          	lbu	a1,-1(s2)
 5fe:	8526                	mv	a0,s1
 600:	00000097          	auipc	ra,0x0
 604:	f58080e7          	jalr	-168(ra) # 558 <putc>
  while(--i >= 0)
 608:	197d                	addi	s2,s2,-1
 60a:	ff3918e3          	bne	s2,s3,5fa <printint+0x80>
 60e:	7902                	ld	s2,32(sp)
}
 610:	70e2                	ld	ra,56(sp)
 612:	7442                	ld	s0,48(sp)
 614:	74a2                	ld	s1,40(sp)
 616:	69e2                	ld	s3,24(sp)
 618:	6121                	addi	sp,sp,64
 61a:	8082                	ret
    x = -xx;
 61c:	40b005bb          	negw	a1,a1
    neg = 1;
 620:	4885                	li	a7,1
    x = -xx;
 622:	bf85                	j	592 <printint+0x18>

0000000000000624 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 624:	715d                	addi	sp,sp,-80
 626:	e486                	sd	ra,72(sp)
 628:	e0a2                	sd	s0,64(sp)
 62a:	f84a                	sd	s2,48(sp)
 62c:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 62e:	0005c903          	lbu	s2,0(a1)
 632:	1a090a63          	beqz	s2,7e6 <vprintf+0x1c2>
 636:	fc26                	sd	s1,56(sp)
 638:	f44e                	sd	s3,40(sp)
 63a:	f052                	sd	s4,32(sp)
 63c:	ec56                	sd	s5,24(sp)
 63e:	e85a                	sd	s6,16(sp)
 640:	e45e                	sd	s7,8(sp)
 642:	8aaa                	mv	s5,a0
 644:	8bb2                	mv	s7,a2
 646:	00158493          	addi	s1,a1,1
  state = 0;
 64a:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 64c:	02500a13          	li	s4,37
 650:	4b55                	li	s6,21
 652:	a839                	j	670 <vprintf+0x4c>
        putc(fd, c);
 654:	85ca                	mv	a1,s2
 656:	8556                	mv	a0,s5
 658:	00000097          	auipc	ra,0x0
 65c:	f00080e7          	jalr	-256(ra) # 558 <putc>
 660:	a019                	j	666 <vprintf+0x42>
    } else if(state == '%'){
 662:	01498d63          	beq	s3,s4,67c <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 666:	0485                	addi	s1,s1,1
 668:	fff4c903          	lbu	s2,-1(s1)
 66c:	16090763          	beqz	s2,7da <vprintf+0x1b6>
    if(state == 0){
 670:	fe0999e3          	bnez	s3,662 <vprintf+0x3e>
      if(c == '%'){
 674:	ff4910e3          	bne	s2,s4,654 <vprintf+0x30>
        state = '%';
 678:	89d2                	mv	s3,s4
 67a:	b7f5                	j	666 <vprintf+0x42>
      if(c == 'd'){
 67c:	13490463          	beq	s2,s4,7a4 <vprintf+0x180>
 680:	f9d9079b          	addiw	a5,s2,-99
 684:	0ff7f793          	zext.b	a5,a5
 688:	12fb6763          	bltu	s6,a5,7b6 <vprintf+0x192>
 68c:	f9d9079b          	addiw	a5,s2,-99
 690:	0ff7f713          	zext.b	a4,a5
 694:	12eb6163          	bltu	s6,a4,7b6 <vprintf+0x192>
 698:	00271793          	slli	a5,a4,0x2
 69c:	00000717          	auipc	a4,0x0
 6a0:	3f470713          	addi	a4,a4,1012 # a90 <malloc+0x1ba>
 6a4:	97ba                	add	a5,a5,a4
 6a6:	439c                	lw	a5,0(a5)
 6a8:	97ba                	add	a5,a5,a4
 6aa:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6ac:	008b8913          	addi	s2,s7,8
 6b0:	4685                	li	a3,1
 6b2:	4629                	li	a2,10
 6b4:	000ba583          	lw	a1,0(s7)
 6b8:	8556                	mv	a0,s5
 6ba:	00000097          	auipc	ra,0x0
 6be:	ec0080e7          	jalr	-320(ra) # 57a <printint>
 6c2:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6c4:	4981                	li	s3,0
 6c6:	b745                	j	666 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6c8:	008b8913          	addi	s2,s7,8
 6cc:	4681                	li	a3,0
 6ce:	4629                	li	a2,10
 6d0:	000ba583          	lw	a1,0(s7)
 6d4:	8556                	mv	a0,s5
 6d6:	00000097          	auipc	ra,0x0
 6da:	ea4080e7          	jalr	-348(ra) # 57a <printint>
 6de:	8bca                	mv	s7,s2
      state = 0;
 6e0:	4981                	li	s3,0
 6e2:	b751                	j	666 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6e4:	008b8913          	addi	s2,s7,8
 6e8:	4681                	li	a3,0
 6ea:	4641                	li	a2,16
 6ec:	000ba583          	lw	a1,0(s7)
 6f0:	8556                	mv	a0,s5
 6f2:	00000097          	auipc	ra,0x0
 6f6:	e88080e7          	jalr	-376(ra) # 57a <printint>
 6fa:	8bca                	mv	s7,s2
      state = 0;
 6fc:	4981                	li	s3,0
 6fe:	b7a5                	j	666 <vprintf+0x42>
 700:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 702:	008b8c13          	addi	s8,s7,8
 706:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 70a:	03000593          	li	a1,48
 70e:	8556                	mv	a0,s5
 710:	00000097          	auipc	ra,0x0
 714:	e48080e7          	jalr	-440(ra) # 558 <putc>
  putc(fd, 'x');
 718:	07800593          	li	a1,120
 71c:	8556                	mv	a0,s5
 71e:	00000097          	auipc	ra,0x0
 722:	e3a080e7          	jalr	-454(ra) # 558 <putc>
 726:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 728:	00000b97          	auipc	s7,0x0
 72c:	3c0b8b93          	addi	s7,s7,960 # ae8 <digits>
 730:	03c9d793          	srli	a5,s3,0x3c
 734:	97de                	add	a5,a5,s7
 736:	0007c583          	lbu	a1,0(a5)
 73a:	8556                	mv	a0,s5
 73c:	00000097          	auipc	ra,0x0
 740:	e1c080e7          	jalr	-484(ra) # 558 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 744:	0992                	slli	s3,s3,0x4
 746:	397d                	addiw	s2,s2,-1
 748:	fe0914e3          	bnez	s2,730 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 74c:	8be2                	mv	s7,s8
      state = 0;
 74e:	4981                	li	s3,0
 750:	6c02                	ld	s8,0(sp)
 752:	bf11                	j	666 <vprintf+0x42>
        s = va_arg(ap, char*);
 754:	008b8993          	addi	s3,s7,8
 758:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 75c:	02090163          	beqz	s2,77e <vprintf+0x15a>
        while(*s != 0){
 760:	00094583          	lbu	a1,0(s2)
 764:	c9a5                	beqz	a1,7d4 <vprintf+0x1b0>
          putc(fd, *s);
 766:	8556                	mv	a0,s5
 768:	00000097          	auipc	ra,0x0
 76c:	df0080e7          	jalr	-528(ra) # 558 <putc>
          s++;
 770:	0905                	addi	s2,s2,1
        while(*s != 0){
 772:	00094583          	lbu	a1,0(s2)
 776:	f9e5                	bnez	a1,766 <vprintf+0x142>
        s = va_arg(ap, char*);
 778:	8bce                	mv	s7,s3
      state = 0;
 77a:	4981                	li	s3,0
 77c:	b5ed                	j	666 <vprintf+0x42>
          s = "(null)";
 77e:	00000917          	auipc	s2,0x0
 782:	30a90913          	addi	s2,s2,778 # a88 <malloc+0x1b2>
        while(*s != 0){
 786:	02800593          	li	a1,40
 78a:	bff1                	j	766 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 78c:	008b8913          	addi	s2,s7,8
 790:	000bc583          	lbu	a1,0(s7)
 794:	8556                	mv	a0,s5
 796:	00000097          	auipc	ra,0x0
 79a:	dc2080e7          	jalr	-574(ra) # 558 <putc>
 79e:	8bca                	mv	s7,s2
      state = 0;
 7a0:	4981                	li	s3,0
 7a2:	b5d1                	j	666 <vprintf+0x42>
        putc(fd, c);
 7a4:	02500593          	li	a1,37
 7a8:	8556                	mv	a0,s5
 7aa:	00000097          	auipc	ra,0x0
 7ae:	dae080e7          	jalr	-594(ra) # 558 <putc>
      state = 0;
 7b2:	4981                	li	s3,0
 7b4:	bd4d                	j	666 <vprintf+0x42>
        putc(fd, '%');
 7b6:	02500593          	li	a1,37
 7ba:	8556                	mv	a0,s5
 7bc:	00000097          	auipc	ra,0x0
 7c0:	d9c080e7          	jalr	-612(ra) # 558 <putc>
        putc(fd, c);
 7c4:	85ca                	mv	a1,s2
 7c6:	8556                	mv	a0,s5
 7c8:	00000097          	auipc	ra,0x0
 7cc:	d90080e7          	jalr	-624(ra) # 558 <putc>
      state = 0;
 7d0:	4981                	li	s3,0
 7d2:	bd51                	j	666 <vprintf+0x42>
        s = va_arg(ap, char*);
 7d4:	8bce                	mv	s7,s3
      state = 0;
 7d6:	4981                	li	s3,0
 7d8:	b579                	j	666 <vprintf+0x42>
 7da:	74e2                	ld	s1,56(sp)
 7dc:	79a2                	ld	s3,40(sp)
 7de:	7a02                	ld	s4,32(sp)
 7e0:	6ae2                	ld	s5,24(sp)
 7e2:	6b42                	ld	s6,16(sp)
 7e4:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7e6:	60a6                	ld	ra,72(sp)
 7e8:	6406                	ld	s0,64(sp)
 7ea:	7942                	ld	s2,48(sp)
 7ec:	6161                	addi	sp,sp,80
 7ee:	8082                	ret

00000000000007f0 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7f0:	715d                	addi	sp,sp,-80
 7f2:	ec06                	sd	ra,24(sp)
 7f4:	e822                	sd	s0,16(sp)
 7f6:	1000                	addi	s0,sp,32
 7f8:	e010                	sd	a2,0(s0)
 7fa:	e414                	sd	a3,8(s0)
 7fc:	e818                	sd	a4,16(s0)
 7fe:	ec1c                	sd	a5,24(s0)
 800:	03043023          	sd	a6,32(s0)
 804:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 808:	8622                	mv	a2,s0
 80a:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 80e:	00000097          	auipc	ra,0x0
 812:	e16080e7          	jalr	-490(ra) # 624 <vprintf>
}
 816:	60e2                	ld	ra,24(sp)
 818:	6442                	ld	s0,16(sp)
 81a:	6161                	addi	sp,sp,80
 81c:	8082                	ret

000000000000081e <printf>:

void
printf(const char *fmt, ...)
{
 81e:	711d                	addi	sp,sp,-96
 820:	ec06                	sd	ra,24(sp)
 822:	e822                	sd	s0,16(sp)
 824:	1000                	addi	s0,sp,32
 826:	e40c                	sd	a1,8(s0)
 828:	e810                	sd	a2,16(s0)
 82a:	ec14                	sd	a3,24(s0)
 82c:	f018                	sd	a4,32(s0)
 82e:	f41c                	sd	a5,40(s0)
 830:	03043823          	sd	a6,48(s0)
 834:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 838:	00840613          	addi	a2,s0,8
 83c:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 840:	85aa                	mv	a1,a0
 842:	4505                	li	a0,1
 844:	00000097          	auipc	ra,0x0
 848:	de0080e7          	jalr	-544(ra) # 624 <vprintf>
}
 84c:	60e2                	ld	ra,24(sp)
 84e:	6442                	ld	s0,16(sp)
 850:	6125                	addi	sp,sp,96
 852:	8082                	ret

0000000000000854 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 854:	1141                	addi	sp,sp,-16
 856:	e422                	sd	s0,8(sp)
 858:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 85a:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 85e:	00000797          	auipc	a5,0x0
 862:	68a7b783          	ld	a5,1674(a5) # ee8 <freep>
 866:	a02d                	j	890 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 868:	4618                	lw	a4,8(a2)
 86a:	9f2d                	addw	a4,a4,a1
 86c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 870:	6398                	ld	a4,0(a5)
 872:	6310                	ld	a2,0(a4)
 874:	a83d                	j	8b2 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 876:	ff852703          	lw	a4,-8(a0)
 87a:	9f31                	addw	a4,a4,a2
 87c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 87e:	ff053683          	ld	a3,-16(a0)
 882:	a091                	j	8c6 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 884:	6398                	ld	a4,0(a5)
 886:	00e7e463          	bltu	a5,a4,88e <free+0x3a>
 88a:	00e6ea63          	bltu	a3,a4,89e <free+0x4a>
{
 88e:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 890:	fed7fae3          	bgeu	a5,a3,884 <free+0x30>
 894:	6398                	ld	a4,0(a5)
 896:	00e6e463          	bltu	a3,a4,89e <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 89a:	fee7eae3          	bltu	a5,a4,88e <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 89e:	ff852583          	lw	a1,-8(a0)
 8a2:	6390                	ld	a2,0(a5)
 8a4:	02059813          	slli	a6,a1,0x20
 8a8:	01c85713          	srli	a4,a6,0x1c
 8ac:	9736                	add	a4,a4,a3
 8ae:	fae60de3          	beq	a2,a4,868 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8b2:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8b6:	4790                	lw	a2,8(a5)
 8b8:	02061593          	slli	a1,a2,0x20
 8bc:	01c5d713          	srli	a4,a1,0x1c
 8c0:	973e                	add	a4,a4,a5
 8c2:	fae68ae3          	beq	a3,a4,876 <free+0x22>
    p->s.ptr = bp->s.ptr;
 8c6:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8c8:	00000717          	auipc	a4,0x0
 8cc:	62f73023          	sd	a5,1568(a4) # ee8 <freep>
}
 8d0:	6422                	ld	s0,8(sp)
 8d2:	0141                	addi	sp,sp,16
 8d4:	8082                	ret

00000000000008d6 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8d6:	7139                	addi	sp,sp,-64
 8d8:	fc06                	sd	ra,56(sp)
 8da:	f822                	sd	s0,48(sp)
 8dc:	f426                	sd	s1,40(sp)
 8de:	ec4e                	sd	s3,24(sp)
 8e0:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8e2:	02051493          	slli	s1,a0,0x20
 8e6:	9081                	srli	s1,s1,0x20
 8e8:	04bd                	addi	s1,s1,15
 8ea:	8091                	srli	s1,s1,0x4
 8ec:	0014899b          	addiw	s3,s1,1
 8f0:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8f2:	00000517          	auipc	a0,0x0
 8f6:	5f653503          	ld	a0,1526(a0) # ee8 <freep>
 8fa:	c915                	beqz	a0,92e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8fc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8fe:	4798                	lw	a4,8(a5)
 900:	08977f63          	bgeu	a4,s1,99e <malloc+0xc8>
 904:	f04a                	sd	s2,32(sp)
 906:	e852                	sd	s4,16(sp)
 908:	e456                	sd	s5,8(sp)
 90a:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 90c:	8a4e                	mv	s4,s3
 90e:	0009871b          	sext.w	a4,s3
 912:	6685                	lui	a3,0x1
 914:	00d77363          	bgeu	a4,a3,91a <malloc+0x44>
 918:	6a05                	lui	s4,0x1
 91a:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 91e:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 922:	00000917          	auipc	s2,0x0
 926:	5c690913          	addi	s2,s2,1478 # ee8 <freep>
  if(p == (char*)-1)
 92a:	5afd                	li	s5,-1
 92c:	a099                	j	972 <malloc+0x9c>
 92e:	f04a                	sd	s2,32(sp)
 930:	e852                	sd	s4,16(sp)
 932:	e456                	sd	s5,8(sp)
 934:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 936:	00000717          	auipc	a4,0x0
 93a:	5b270713          	addi	a4,a4,1458 # ee8 <freep>
 93e:	00000797          	auipc	a5,0x0
 942:	5b278793          	addi	a5,a5,1458 # ef0 <base>
 946:	e31c                	sd	a5,0(a4)
 948:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 94a:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 94e:	bf7d                	j	90c <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 950:	6398                	ld	a4,0(a5)
 952:	e118                	sd	a4,0(a0)
 954:	a08d                	j	9b6 <malloc+0xe0>
  hp->s.size = nu;
 956:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 95a:	0541                	addi	a0,a0,16
 95c:	00000097          	auipc	ra,0x0
 960:	ef8080e7          	jalr	-264(ra) # 854 <free>
  return freep;
 964:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 968:	c13d                	beqz	a0,9ce <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 96a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 96c:	4798                	lw	a4,8(a5)
 96e:	02977463          	bgeu	a4,s1,996 <malloc+0xc0>
    if(p == freep)
 972:	00093703          	ld	a4,0(s2)
 976:	853e                	mv	a0,a5
 978:	fef719e3          	bne	a4,a5,96a <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 97c:	8552                	mv	a0,s4
 97e:	00000097          	auipc	ra,0x0
 982:	b62080e7          	jalr	-1182(ra) # 4e0 <sbrk>
  if(p == (char*)-1)
 986:	fd5518e3          	bne	a0,s5,956 <malloc+0x80>
        return 0;
 98a:	4501                	li	a0,0
 98c:	7902                	ld	s2,32(sp)
 98e:	6a42                	ld	s4,16(sp)
 990:	6aa2                	ld	s5,8(sp)
 992:	6b02                	ld	s6,0(sp)
 994:	a03d                	j	9c2 <malloc+0xec>
 996:	7902                	ld	s2,32(sp)
 998:	6a42                	ld	s4,16(sp)
 99a:	6aa2                	ld	s5,8(sp)
 99c:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 99e:	fae489e3          	beq	s1,a4,950 <malloc+0x7a>
        p->s.size -= nunits;
 9a2:	4137073b          	subw	a4,a4,s3
 9a6:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9a8:	02071693          	slli	a3,a4,0x20
 9ac:	01c6d713          	srli	a4,a3,0x1c
 9b0:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9b2:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9b6:	00000717          	auipc	a4,0x0
 9ba:	52a73923          	sd	a0,1330(a4) # ee8 <freep>
      return (void*)(p + 1);
 9be:	01078513          	addi	a0,a5,16
  }
}
 9c2:	70e2                	ld	ra,56(sp)
 9c4:	7442                	ld	s0,48(sp)
 9c6:	74a2                	ld	s1,40(sp)
 9c8:	69e2                	ld	s3,24(sp)
 9ca:	6121                	addi	sp,sp,64
 9cc:	8082                	ret
 9ce:	7902                	ld	s2,32(sp)
 9d0:	6a42                	ld	s4,16(sp)
 9d2:	6aa2                	ld	s5,8(sp)
 9d4:	6b02                	ld	s6,0(sp)
 9d6:	b7f5                	j	9c2 <malloc+0xec>
