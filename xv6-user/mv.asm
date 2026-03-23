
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
  20:	9bc58593          	addi	a1,a1,-1604 # 9d8 <malloc+0x108>
  24:	4509                	li	a0,2
  26:	00000097          	auipc	ra,0x0
  2a:	7c4080e7          	jalr	1988(ra) # 7ea <fprintf>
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
  68:	448080e7          	jalr	1096(ra) # 4ac <open>
  6c:	84aa                	mv	s1,a0
    if (fd >= 0) {
  6e:	0e054763          	bltz	a0,15c <main+0x15c>
        struct stat st;
        fstat(fd, &st);
  72:	d9840593          	addi	a1,s0,-616
  76:	00000097          	auipc	ra,0x0
  7a:	43e080e7          	jalr	1086(ra) # 4b4 <fstat>
        close(fd);
  7e:	8526                	mv	a0,s1
  80:	00000097          	auipc	ra,0x0
  84:	414080e7          	jalr	1044(ra) # 494 <close>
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
  9a:	9a258593          	addi	a1,a1,-1630 # a38 <malloc+0x168>
  9e:	4509                	li	a0,2
  a0:	00000097          	auipc	ra,0x0
  a4:	74a080e7          	jalr	1866(ra) # 7ea <fprintf>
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
 144:	8c058593          	addi	a1,a1,-1856 # a00 <malloc+0x130>
 148:	4509                	li	a0,2
 14a:	00000097          	auipc	ra,0x0
 14e:	6a0080e7          	jalr	1696(ra) # 7ea <fprintf>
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
 16c:	8e850513          	addi	a0,a0,-1816 # a50 <malloc+0x180>
 170:	00000097          	auipc	ra,0x0
 174:	6a8080e7          	jalr	1704(ra) # 818 <printf>
    if (rename(src, dst) < 0) {
 178:	85ca                	mv	a1,s2
 17a:	8526                	mv	a0,s1
 17c:	00000097          	auipc	ra,0x0
 180:	3b2080e7          	jalr	946(ra) # 52e <rename>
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
 19a:	8d258593          	addi	a1,a1,-1838 # a68 <malloc+0x198>
 19e:	4509                	li	a0,2
 1a0:	00000097          	auipc	ra,0x0
 1a4:	64a080e7          	jalr	1610(ra) # 7ea <fprintf>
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
 2d2:	1b4080e7          	jalr	436(ra) # 482 <read>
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
 324:	18c080e7          	jalr	396(ra) # 4ac <open>
  if(fd < 0)
 328:	02054663          	bltz	a0,354 <stat+0x42>
 32c:	e426                	sd	s1,8(sp)
 32e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 330:	85ca                	mv	a1,s2
 332:	00000097          	auipc	ra,0x0
 336:	182080e7          	jalr	386(ra) # 4b4 <fstat>
 33a:	892a                	mv	s2,a0
  close(fd);
 33c:	8526                	mv	a0,s1
 33e:	00000097          	auipc	ra,0x0
 342:	156080e7          	jalr	342(ra) # 494 <close>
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
 46a:	4889                	li	a7,2
 ecall
 46c:	00000073          	ecall
 ret
 470:	8082                	ret

0000000000000472 <wait>:
.global wait
wait:
 li a7, SYS_wait
 472:	488d                	li	a7,3
 ecall
 474:	00000073          	ecall
 ret
 478:	8082                	ret

000000000000047a <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 47a:	4891                	li	a7,4
 ecall
 47c:	00000073          	ecall
 ret
 480:	8082                	ret

0000000000000482 <read>:
.global read
read:
 li a7, SYS_read
 482:	4895                	li	a7,5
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
 494:	48d5                	li	a7,21
 ecall
 496:	00000073          	ecall
 ret
 49a:	8082                	ret

000000000000049c <kill>:
.global kill
kill:
 li a7, SYS_kill
 49c:	4899                	li	a7,6
 ecall
 49e:	00000073          	ecall
 ret
 4a2:	8082                	ret

00000000000004a4 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4a4:	489d                	li	a7,7
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <open>:
.global open
open:
 li a7, SYS_open
 4ac:	48bd                	li	a7,15
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4b4:	48a1                	li	a7,8
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4bc:	48d1                	li	a7,20
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4c4:	48a5                	li	a7,9
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <dup>:
.global dup
dup:
 li a7, SYS_dup
 4cc:	48a9                	li	a7,10
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4d4:	0ac00893          	li	a7,172
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4de:	48b1                	li	a7,12
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4e6:	48b5                	li	a7,13
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4ee:	48b9                	li	a7,14
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4f6:	48d9                	li	a7,22
 ecall
 4f8:	00000073          	ecall
 ret
 4fc:	8082                	ret

00000000000004fe <dev>:
.global dev
dev:
 li a7, SYS_dev
 4fe:	48dd                	li	a7,23
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 506:	48e1                	li	a7,24
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 50e:	48c5                	li	a7,17
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <remove>:
.global remove
remove:
 li a7, SYS_remove
 516:	48c5                	li	a7,17
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <trace>:
.global trace
trace:
 li a7, SYS_trace
 51e:	48c9                	li	a7,18
 ecall
 520:	00000073          	ecall
 ret
 524:	8082                	ret

0000000000000526 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 526:	48cd                	li	a7,19
 ecall
 528:	00000073          	ecall
 ret
 52c:	8082                	ret

000000000000052e <rename>:
.global rename
rename:
 li a7, SYS_rename
 52e:	48e9                	li	a7,26
 ecall
 530:	00000073          	ecall
 ret
 534:	8082                	ret

0000000000000536 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 536:	48ed                	li	a7,27
 ecall
 538:	00000073          	ecall
 ret
 53c:	8082                	ret

000000000000053e <times>:
.global times
times:
 li a7, SYS_times
 53e:	09900893          	li	a7,153
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <uname>:
.global uname
uname:
 li a7, SYS_uname
 548:	0a000893          	li	a7,160
 ecall
 54c:	00000073          	ecall
 ret
 550:	8082                	ret

0000000000000552 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 552:	1101                	addi	sp,sp,-32
 554:	ec06                	sd	ra,24(sp)
 556:	e822                	sd	s0,16(sp)
 558:	1000                	addi	s0,sp,32
 55a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 55e:	4605                	li	a2,1
 560:	fef40593          	addi	a1,s0,-17
 564:	00000097          	auipc	ra,0x0
 568:	f26080e7          	jalr	-218(ra) # 48a <write>
}
 56c:	60e2                	ld	ra,24(sp)
 56e:	6442                	ld	s0,16(sp)
 570:	6105                	addi	sp,sp,32
 572:	8082                	ret

0000000000000574 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 574:	7139                	addi	sp,sp,-64
 576:	fc06                	sd	ra,56(sp)
 578:	f822                	sd	s0,48(sp)
 57a:	f426                	sd	s1,40(sp)
 57c:	ec4e                	sd	s3,24(sp)
 57e:	0080                	addi	s0,sp,64
 580:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 582:	c299                	beqz	a3,588 <printint+0x14>
 584:	0805c963          	bltz	a1,616 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 588:	2581                	sext.w	a1,a1
  neg = 0;
 58a:	4881                	li	a7,0
  }

  i = 0;
 58c:	fc040993          	addi	s3,s0,-64
  neg = 0;
 590:	86ce                	mv	a3,s3
  i = 0;
 592:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 594:	2601                	sext.w	a2,a2
 596:	00000517          	auipc	a0,0x0
 59a:	55250513          	addi	a0,a0,1362 # ae8 <digits>
 59e:	883a                	mv	a6,a4
 5a0:	2705                	addiw	a4,a4,1
 5a2:	02c5f7bb          	remuw	a5,a1,a2
 5a6:	1782                	slli	a5,a5,0x20
 5a8:	9381                	srli	a5,a5,0x20
 5aa:	97aa                	add	a5,a5,a0
 5ac:	0007c783          	lbu	a5,0(a5)
 5b0:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5b4:	0005879b          	sext.w	a5,a1
 5b8:	02c5d5bb          	divuw	a1,a1,a2
 5bc:	0685                	addi	a3,a3,1
 5be:	fec7f0e3          	bgeu	a5,a2,59e <printint+0x2a>
  if(neg)
 5c2:	00088c63          	beqz	a7,5da <printint+0x66>
    buf[i++] = '-';
 5c6:	fd070793          	addi	a5,a4,-48
 5ca:	00878733          	add	a4,a5,s0
 5ce:	02d00793          	li	a5,45
 5d2:	fef70823          	sb	a5,-16(a4)
 5d6:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5da:	02e05863          	blez	a4,60a <printint+0x96>
 5de:	f04a                	sd	s2,32(sp)
 5e0:	fc040913          	addi	s2,s0,-64
 5e4:	993a                	add	s2,s2,a4
 5e6:	19fd                	addi	s3,s3,-1
 5e8:	99ba                	add	s3,s3,a4
 5ea:	377d                	addiw	a4,a4,-1
 5ec:	1702                	slli	a4,a4,0x20
 5ee:	9301                	srli	a4,a4,0x20
 5f0:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5f4:	fff94583          	lbu	a1,-1(s2)
 5f8:	8526                	mv	a0,s1
 5fa:	00000097          	auipc	ra,0x0
 5fe:	f58080e7          	jalr	-168(ra) # 552 <putc>
  while(--i >= 0)
 602:	197d                	addi	s2,s2,-1
 604:	ff3918e3          	bne	s2,s3,5f4 <printint+0x80>
 608:	7902                	ld	s2,32(sp)
}
 60a:	70e2                	ld	ra,56(sp)
 60c:	7442                	ld	s0,48(sp)
 60e:	74a2                	ld	s1,40(sp)
 610:	69e2                	ld	s3,24(sp)
 612:	6121                	addi	sp,sp,64
 614:	8082                	ret
    x = -xx;
 616:	40b005bb          	negw	a1,a1
    neg = 1;
 61a:	4885                	li	a7,1
    x = -xx;
 61c:	bf85                	j	58c <printint+0x18>

000000000000061e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 61e:	715d                	addi	sp,sp,-80
 620:	e486                	sd	ra,72(sp)
 622:	e0a2                	sd	s0,64(sp)
 624:	f84a                	sd	s2,48(sp)
 626:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 628:	0005c903          	lbu	s2,0(a1)
 62c:	1a090a63          	beqz	s2,7e0 <vprintf+0x1c2>
 630:	fc26                	sd	s1,56(sp)
 632:	f44e                	sd	s3,40(sp)
 634:	f052                	sd	s4,32(sp)
 636:	ec56                	sd	s5,24(sp)
 638:	e85a                	sd	s6,16(sp)
 63a:	e45e                	sd	s7,8(sp)
 63c:	8aaa                	mv	s5,a0
 63e:	8bb2                	mv	s7,a2
 640:	00158493          	addi	s1,a1,1
  state = 0;
 644:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 646:	02500a13          	li	s4,37
 64a:	4b55                	li	s6,21
 64c:	a839                	j	66a <vprintf+0x4c>
        putc(fd, c);
 64e:	85ca                	mv	a1,s2
 650:	8556                	mv	a0,s5
 652:	00000097          	auipc	ra,0x0
 656:	f00080e7          	jalr	-256(ra) # 552 <putc>
 65a:	a019                	j	660 <vprintf+0x42>
    } else if(state == '%'){
 65c:	01498d63          	beq	s3,s4,676 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 660:	0485                	addi	s1,s1,1
 662:	fff4c903          	lbu	s2,-1(s1)
 666:	16090763          	beqz	s2,7d4 <vprintf+0x1b6>
    if(state == 0){
 66a:	fe0999e3          	bnez	s3,65c <vprintf+0x3e>
      if(c == '%'){
 66e:	ff4910e3          	bne	s2,s4,64e <vprintf+0x30>
        state = '%';
 672:	89d2                	mv	s3,s4
 674:	b7f5                	j	660 <vprintf+0x42>
      if(c == 'd'){
 676:	13490463          	beq	s2,s4,79e <vprintf+0x180>
 67a:	f9d9079b          	addiw	a5,s2,-99
 67e:	0ff7f793          	zext.b	a5,a5
 682:	12fb6763          	bltu	s6,a5,7b0 <vprintf+0x192>
 686:	f9d9079b          	addiw	a5,s2,-99
 68a:	0ff7f713          	zext.b	a4,a5
 68e:	12eb6163          	bltu	s6,a4,7b0 <vprintf+0x192>
 692:	00271793          	slli	a5,a4,0x2
 696:	00000717          	auipc	a4,0x0
 69a:	3fa70713          	addi	a4,a4,1018 # a90 <malloc+0x1c0>
 69e:	97ba                	add	a5,a5,a4
 6a0:	439c                	lw	a5,0(a5)
 6a2:	97ba                	add	a5,a5,a4
 6a4:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6a6:	008b8913          	addi	s2,s7,8
 6aa:	4685                	li	a3,1
 6ac:	4629                	li	a2,10
 6ae:	000ba583          	lw	a1,0(s7)
 6b2:	8556                	mv	a0,s5
 6b4:	00000097          	auipc	ra,0x0
 6b8:	ec0080e7          	jalr	-320(ra) # 574 <printint>
 6bc:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6be:	4981                	li	s3,0
 6c0:	b745                	j	660 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6c2:	008b8913          	addi	s2,s7,8
 6c6:	4681                	li	a3,0
 6c8:	4629                	li	a2,10
 6ca:	000ba583          	lw	a1,0(s7)
 6ce:	8556                	mv	a0,s5
 6d0:	00000097          	auipc	ra,0x0
 6d4:	ea4080e7          	jalr	-348(ra) # 574 <printint>
 6d8:	8bca                	mv	s7,s2
      state = 0;
 6da:	4981                	li	s3,0
 6dc:	b751                	j	660 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6de:	008b8913          	addi	s2,s7,8
 6e2:	4681                	li	a3,0
 6e4:	4641                	li	a2,16
 6e6:	000ba583          	lw	a1,0(s7)
 6ea:	8556                	mv	a0,s5
 6ec:	00000097          	auipc	ra,0x0
 6f0:	e88080e7          	jalr	-376(ra) # 574 <printint>
 6f4:	8bca                	mv	s7,s2
      state = 0;
 6f6:	4981                	li	s3,0
 6f8:	b7a5                	j	660 <vprintf+0x42>
 6fa:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 6fc:	008b8c13          	addi	s8,s7,8
 700:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 704:	03000593          	li	a1,48
 708:	8556                	mv	a0,s5
 70a:	00000097          	auipc	ra,0x0
 70e:	e48080e7          	jalr	-440(ra) # 552 <putc>
  putc(fd, 'x');
 712:	07800593          	li	a1,120
 716:	8556                	mv	a0,s5
 718:	00000097          	auipc	ra,0x0
 71c:	e3a080e7          	jalr	-454(ra) # 552 <putc>
 720:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 722:	00000b97          	auipc	s7,0x0
 726:	3c6b8b93          	addi	s7,s7,966 # ae8 <digits>
 72a:	03c9d793          	srli	a5,s3,0x3c
 72e:	97de                	add	a5,a5,s7
 730:	0007c583          	lbu	a1,0(a5)
 734:	8556                	mv	a0,s5
 736:	00000097          	auipc	ra,0x0
 73a:	e1c080e7          	jalr	-484(ra) # 552 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 73e:	0992                	slli	s3,s3,0x4
 740:	397d                	addiw	s2,s2,-1
 742:	fe0914e3          	bnez	s2,72a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 746:	8be2                	mv	s7,s8
      state = 0;
 748:	4981                	li	s3,0
 74a:	6c02                	ld	s8,0(sp)
 74c:	bf11                	j	660 <vprintf+0x42>
        s = va_arg(ap, char*);
 74e:	008b8993          	addi	s3,s7,8
 752:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 756:	02090163          	beqz	s2,778 <vprintf+0x15a>
        while(*s != 0){
 75a:	00094583          	lbu	a1,0(s2)
 75e:	c9a5                	beqz	a1,7ce <vprintf+0x1b0>
          putc(fd, *s);
 760:	8556                	mv	a0,s5
 762:	00000097          	auipc	ra,0x0
 766:	df0080e7          	jalr	-528(ra) # 552 <putc>
          s++;
 76a:	0905                	addi	s2,s2,1
        while(*s != 0){
 76c:	00094583          	lbu	a1,0(s2)
 770:	f9e5                	bnez	a1,760 <vprintf+0x142>
        s = va_arg(ap, char*);
 772:	8bce                	mv	s7,s3
      state = 0;
 774:	4981                	li	s3,0
 776:	b5ed                	j	660 <vprintf+0x42>
          s = "(null)";
 778:	00000917          	auipc	s2,0x0
 77c:	31090913          	addi	s2,s2,784 # a88 <malloc+0x1b8>
        while(*s != 0){
 780:	02800593          	li	a1,40
 784:	bff1                	j	760 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 786:	008b8913          	addi	s2,s7,8
 78a:	000bc583          	lbu	a1,0(s7)
 78e:	8556                	mv	a0,s5
 790:	00000097          	auipc	ra,0x0
 794:	dc2080e7          	jalr	-574(ra) # 552 <putc>
 798:	8bca                	mv	s7,s2
      state = 0;
 79a:	4981                	li	s3,0
 79c:	b5d1                	j	660 <vprintf+0x42>
        putc(fd, c);
 79e:	02500593          	li	a1,37
 7a2:	8556                	mv	a0,s5
 7a4:	00000097          	auipc	ra,0x0
 7a8:	dae080e7          	jalr	-594(ra) # 552 <putc>
      state = 0;
 7ac:	4981                	li	s3,0
 7ae:	bd4d                	j	660 <vprintf+0x42>
        putc(fd, '%');
 7b0:	02500593          	li	a1,37
 7b4:	8556                	mv	a0,s5
 7b6:	00000097          	auipc	ra,0x0
 7ba:	d9c080e7          	jalr	-612(ra) # 552 <putc>
        putc(fd, c);
 7be:	85ca                	mv	a1,s2
 7c0:	8556                	mv	a0,s5
 7c2:	00000097          	auipc	ra,0x0
 7c6:	d90080e7          	jalr	-624(ra) # 552 <putc>
      state = 0;
 7ca:	4981                	li	s3,0
 7cc:	bd51                	j	660 <vprintf+0x42>
        s = va_arg(ap, char*);
 7ce:	8bce                	mv	s7,s3
      state = 0;
 7d0:	4981                	li	s3,0
 7d2:	b579                	j	660 <vprintf+0x42>
 7d4:	74e2                	ld	s1,56(sp)
 7d6:	79a2                	ld	s3,40(sp)
 7d8:	7a02                	ld	s4,32(sp)
 7da:	6ae2                	ld	s5,24(sp)
 7dc:	6b42                	ld	s6,16(sp)
 7de:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7e0:	60a6                	ld	ra,72(sp)
 7e2:	6406                	ld	s0,64(sp)
 7e4:	7942                	ld	s2,48(sp)
 7e6:	6161                	addi	sp,sp,80
 7e8:	8082                	ret

00000000000007ea <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7ea:	715d                	addi	sp,sp,-80
 7ec:	ec06                	sd	ra,24(sp)
 7ee:	e822                	sd	s0,16(sp)
 7f0:	1000                	addi	s0,sp,32
 7f2:	e010                	sd	a2,0(s0)
 7f4:	e414                	sd	a3,8(s0)
 7f6:	e818                	sd	a4,16(s0)
 7f8:	ec1c                	sd	a5,24(s0)
 7fa:	03043023          	sd	a6,32(s0)
 7fe:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 802:	8622                	mv	a2,s0
 804:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 808:	00000097          	auipc	ra,0x0
 80c:	e16080e7          	jalr	-490(ra) # 61e <vprintf>
}
 810:	60e2                	ld	ra,24(sp)
 812:	6442                	ld	s0,16(sp)
 814:	6161                	addi	sp,sp,80
 816:	8082                	ret

0000000000000818 <printf>:

void
printf(const char *fmt, ...)
{
 818:	711d                	addi	sp,sp,-96
 81a:	ec06                	sd	ra,24(sp)
 81c:	e822                	sd	s0,16(sp)
 81e:	1000                	addi	s0,sp,32
 820:	e40c                	sd	a1,8(s0)
 822:	e810                	sd	a2,16(s0)
 824:	ec14                	sd	a3,24(s0)
 826:	f018                	sd	a4,32(s0)
 828:	f41c                	sd	a5,40(s0)
 82a:	03043823          	sd	a6,48(s0)
 82e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 832:	00840613          	addi	a2,s0,8
 836:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 83a:	85aa                	mv	a1,a0
 83c:	4505                	li	a0,1
 83e:	00000097          	auipc	ra,0x0
 842:	de0080e7          	jalr	-544(ra) # 61e <vprintf>
}
 846:	60e2                	ld	ra,24(sp)
 848:	6442                	ld	s0,16(sp)
 84a:	6125                	addi	sp,sp,96
 84c:	8082                	ret

000000000000084e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 84e:	1141                	addi	sp,sp,-16
 850:	e422                	sd	s0,8(sp)
 852:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 854:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 858:	00000797          	auipc	a5,0x0
 85c:	6907b783          	ld	a5,1680(a5) # ee8 <freep>
 860:	a02d                	j	88a <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 862:	4618                	lw	a4,8(a2)
 864:	9f2d                	addw	a4,a4,a1
 866:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 86a:	6398                	ld	a4,0(a5)
 86c:	6310                	ld	a2,0(a4)
 86e:	a83d                	j	8ac <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 870:	ff852703          	lw	a4,-8(a0)
 874:	9f31                	addw	a4,a4,a2
 876:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 878:	ff053683          	ld	a3,-16(a0)
 87c:	a091                	j	8c0 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 87e:	6398                	ld	a4,0(a5)
 880:	00e7e463          	bltu	a5,a4,888 <free+0x3a>
 884:	00e6ea63          	bltu	a3,a4,898 <free+0x4a>
{
 888:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 88a:	fed7fae3          	bgeu	a5,a3,87e <free+0x30>
 88e:	6398                	ld	a4,0(a5)
 890:	00e6e463          	bltu	a3,a4,898 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 894:	fee7eae3          	bltu	a5,a4,888 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 898:	ff852583          	lw	a1,-8(a0)
 89c:	6390                	ld	a2,0(a5)
 89e:	02059813          	slli	a6,a1,0x20
 8a2:	01c85713          	srli	a4,a6,0x1c
 8a6:	9736                	add	a4,a4,a3
 8a8:	fae60de3          	beq	a2,a4,862 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8ac:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8b0:	4790                	lw	a2,8(a5)
 8b2:	02061593          	slli	a1,a2,0x20
 8b6:	01c5d713          	srli	a4,a1,0x1c
 8ba:	973e                	add	a4,a4,a5
 8bc:	fae68ae3          	beq	a3,a4,870 <free+0x22>
    p->s.ptr = bp->s.ptr;
 8c0:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8c2:	00000717          	auipc	a4,0x0
 8c6:	62f73323          	sd	a5,1574(a4) # ee8 <freep>
}
 8ca:	6422                	ld	s0,8(sp)
 8cc:	0141                	addi	sp,sp,16
 8ce:	8082                	ret

00000000000008d0 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8d0:	7139                	addi	sp,sp,-64
 8d2:	fc06                	sd	ra,56(sp)
 8d4:	f822                	sd	s0,48(sp)
 8d6:	f426                	sd	s1,40(sp)
 8d8:	ec4e                	sd	s3,24(sp)
 8da:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8dc:	02051493          	slli	s1,a0,0x20
 8e0:	9081                	srli	s1,s1,0x20
 8e2:	04bd                	addi	s1,s1,15
 8e4:	8091                	srli	s1,s1,0x4
 8e6:	0014899b          	addiw	s3,s1,1
 8ea:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8ec:	00000517          	auipc	a0,0x0
 8f0:	5fc53503          	ld	a0,1532(a0) # ee8 <freep>
 8f4:	c915                	beqz	a0,928 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8f6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8f8:	4798                	lw	a4,8(a5)
 8fa:	08977f63          	bgeu	a4,s1,998 <malloc+0xc8>
 8fe:	f04a                	sd	s2,32(sp)
 900:	e852                	sd	s4,16(sp)
 902:	e456                	sd	s5,8(sp)
 904:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 906:	8a4e                	mv	s4,s3
 908:	0009871b          	sext.w	a4,s3
 90c:	6685                	lui	a3,0x1
 90e:	00d77363          	bgeu	a4,a3,914 <malloc+0x44>
 912:	6a05                	lui	s4,0x1
 914:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 918:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 91c:	00000917          	auipc	s2,0x0
 920:	5cc90913          	addi	s2,s2,1484 # ee8 <freep>
  if(p == (char*)-1)
 924:	5afd                	li	s5,-1
 926:	a099                	j	96c <malloc+0x9c>
 928:	f04a                	sd	s2,32(sp)
 92a:	e852                	sd	s4,16(sp)
 92c:	e456                	sd	s5,8(sp)
 92e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 930:	00000717          	auipc	a4,0x0
 934:	5b870713          	addi	a4,a4,1464 # ee8 <freep>
 938:	00000797          	auipc	a5,0x0
 93c:	5b878793          	addi	a5,a5,1464 # ef0 <base>
 940:	e31c                	sd	a5,0(a4)
 942:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 944:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 948:	bf7d                	j	906 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 94a:	6398                	ld	a4,0(a5)
 94c:	e118                	sd	a4,0(a0)
 94e:	a08d                	j	9b0 <malloc+0xe0>
  hp->s.size = nu;
 950:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 954:	0541                	addi	a0,a0,16
 956:	00000097          	auipc	ra,0x0
 95a:	ef8080e7          	jalr	-264(ra) # 84e <free>
  return freep;
 95e:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 962:	c13d                	beqz	a0,9c8 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 964:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 966:	4798                	lw	a4,8(a5)
 968:	02977463          	bgeu	a4,s1,990 <malloc+0xc0>
    if(p == freep)
 96c:	00093703          	ld	a4,0(s2)
 970:	853e                	mv	a0,a5
 972:	fef719e3          	bne	a4,a5,964 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 976:	8552                	mv	a0,s4
 978:	00000097          	auipc	ra,0x0
 97c:	b66080e7          	jalr	-1178(ra) # 4de <sbrk>
  if(p == (char*)-1)
 980:	fd5518e3          	bne	a0,s5,950 <malloc+0x80>
        return 0;
 984:	4501                	li	a0,0
 986:	7902                	ld	s2,32(sp)
 988:	6a42                	ld	s4,16(sp)
 98a:	6aa2                	ld	s5,8(sp)
 98c:	6b02                	ld	s6,0(sp)
 98e:	a03d                	j	9bc <malloc+0xec>
 990:	7902                	ld	s2,32(sp)
 992:	6a42                	ld	s4,16(sp)
 994:	6aa2                	ld	s5,8(sp)
 996:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 998:	fae489e3          	beq	s1,a4,94a <malloc+0x7a>
        p->s.size -= nunits;
 99c:	4137073b          	subw	a4,a4,s3
 9a0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9a2:	02071693          	slli	a3,a4,0x20
 9a6:	01c6d713          	srli	a4,a3,0x1c
 9aa:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ac:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9b0:	00000717          	auipc	a4,0x0
 9b4:	52a73c23          	sd	a0,1336(a4) # ee8 <freep>
      return (void*)(p + 1);
 9b8:	01078513          	addi	a0,a5,16
  }
}
 9bc:	70e2                	ld	ra,56(sp)
 9be:	7442                	ld	s0,48(sp)
 9c0:	74a2                	ld	s1,40(sp)
 9c2:	69e2                	ld	s3,24(sp)
 9c4:	6121                	addi	sp,sp,64
 9c6:	8082                	ret
 9c8:	7902                	ld	s2,32(sp)
 9ca:	6a42                	ld	s4,16(sp)
 9cc:	6aa2                	ld	s5,8(sp)
 9ce:	6b02                	ld	s6,0(sp)
 9d0:	b7f5                	j	9bc <malloc+0xec>
