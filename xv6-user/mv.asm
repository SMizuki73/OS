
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
  20:	9c458593          	addi	a1,a1,-1596 # 9e0 <malloc+0x104>
  24:	4509                	li	a0,2
  26:	00000097          	auipc	ra,0x0
  2a:	7d0080e7          	jalr	2000(ra) # 7f6 <fprintf>
        exit(1);
  2e:	4505                	li	a0,1
  30:	00000097          	auipc	ra,0x0
  34:	43a080e7          	jalr	1082(ra) # 46a <exit>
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
  68:	44e080e7          	jalr	1102(ra) # 4b2 <open>
  6c:	84aa                	mv	s1,a0
    if (fd >= 0) {
  6e:	0e054763          	bltz	a0,15c <main+0x15c>
        struct stat st;
        fstat(fd, &st);
  72:	d5840593          	addi	a1,s0,-680
  76:	00000097          	auipc	ra,0x0
  7a:	444080e7          	jalr	1092(ra) # 4ba <fstat>
        close(fd);
  7e:	8526                	mv	a0,s1
  80:	00000097          	auipc	ra,0x0
  84:	418080e7          	jalr	1048(ra) # 498 <close>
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
  9a:	9aa58593          	addi	a1,a1,-1622 # a40 <malloc+0x164>
  9e:	4509                	li	a0,2
  a0:	00000097          	auipc	ra,0x0
  a4:	756080e7          	jalr	1878(ra) # 7f6 <fprintf>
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
 144:	8c858593          	addi	a1,a1,-1848 # a08 <malloc+0x12c>
 148:	4509                	li	a0,2
 14a:	00000097          	auipc	ra,0x0
 14e:	6ac080e7          	jalr	1708(ra) # 7f6 <fprintf>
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
 16c:	8f050513          	addi	a0,a0,-1808 # a58 <malloc+0x17c>
 170:	00000097          	auipc	ra,0x0
 174:	6b4080e7          	jalr	1716(ra) # 824 <printf>
    if (rename(src, dst) < 0) {
 178:	85ca                	mv	a1,s2
 17a:	8526                	mv	a0,s1
 17c:	00000097          	auipc	ra,0x0
 180:	3bc080e7          	jalr	956(ra) # 538 <rename>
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
 19a:	8da58593          	addi	a1,a1,-1830 # a70 <malloc+0x194>
 19e:	4509                	li	a0,2
 1a0:	00000097          	auipc	ra,0x0
 1a4:	656080e7          	jalr	1622(ra) # 7f6 <fprintf>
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
 324:	192080e7          	jalr	402(ra) # 4b2 <open>
  if(fd < 0)
 328:	02054663          	bltz	a0,354 <stat+0x42>
 32c:	e426                	sd	s1,8(sp)
 32e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 330:	85ca                	mv	a1,s2
 332:	00000097          	auipc	ra,0x0
 336:	188080e7          	jalr	392(ra) # 4ba <fstat>
 33a:	892a                	mv	s2,a0
  close(fd);
 33c:	8526                	mv	a0,s1
 33e:	00000097          	auipc	ra,0x0
 342:	15a080e7          	jalr	346(ra) # 498 <close>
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
 484:	03f00893          	li	a7,63
 ecall
 488:	00000073          	ecall
 ret
 48c:	8082                	ret

000000000000048e <write>:
.global write
write:
 li a7, SYS_write
 48e:	04000893          	li	a7,64
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <close>:
.global close
close:
 li a7, SYS_close
 498:	03900893          	li	a7,57
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4a2:	4899                	li	a7,6
 ecall
 4a4:	00000073          	ecall
 ret
 4a8:	8082                	ret

00000000000004aa <exec>:
.global exec
exec:
 li a7, SYS_exec
 4aa:	489d                	li	a7,7
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <open>:
.global open
open:
 li a7, SYS_open
 4b2:	48bd                	li	a7,15
 ecall
 4b4:	00000073          	ecall
 ret
 4b8:	8082                	ret

00000000000004ba <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4ba:	05000893          	li	a7,80
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4c4:	48d1                	li	a7,20
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4cc:	48a5                	li	a7,9
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4d4:	48a9                	li	a7,10
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4dc:	0ac00893          	li	a7,172
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4e6:	48b1                	li	a7,12
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4ee:	48b5                	li	a7,13
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4f6:	48b9                	li	a7,14
 ecall
 4f8:	00000073          	ecall
 ret
 4fc:	8082                	ret

00000000000004fe <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4fe:	48d9                	li	a7,22
 ecall
 500:	00000073          	ecall
 ret
 504:	8082                	ret

0000000000000506 <dev>:
.global dev
dev:
 li a7, SYS_dev
 506:	48dd                	li	a7,23
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 50e:	48e1                	li	a7,24
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 516:	48c5                	li	a7,17
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <remove>:
.global remove
remove:
 li a7, SYS_remove
 51e:	02300893          	li	a7,35
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <trace>:
.global trace
trace:
 li a7, SYS_trace
 528:	48c9                	li	a7,18
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 530:	48cd                	li	a7,19
 ecall
 532:	00000073          	ecall
 ret
 536:	8082                	ret

0000000000000538 <rename>:
.global rename
rename:
 li a7, SYS_rename
 538:	48e9                	li	a7,26
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 540:	0d200893          	li	a7,210
 ecall
 544:	00000073          	ecall
 ret
 548:	8082                	ret

000000000000054a <times>:
.global times
times:
 li a7, SYS_times
 54a:	09900893          	li	a7,153
 ecall
 54e:	00000073          	ecall
 ret
 552:	8082                	ret

0000000000000554 <uname>:
.global uname
uname:
 li a7, SYS_uname
 554:	0a000893          	li	a7,160
 ecall
 558:	00000073          	ecall
 ret
 55c:	8082                	ret

000000000000055e <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 55e:	1101                	addi	sp,sp,-32
 560:	ec06                	sd	ra,24(sp)
 562:	e822                	sd	s0,16(sp)
 564:	1000                	addi	s0,sp,32
 566:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 56a:	4605                	li	a2,1
 56c:	fef40593          	addi	a1,s0,-17
 570:	00000097          	auipc	ra,0x0
 574:	f1e080e7          	jalr	-226(ra) # 48e <write>
}
 578:	60e2                	ld	ra,24(sp)
 57a:	6442                	ld	s0,16(sp)
 57c:	6105                	addi	sp,sp,32
 57e:	8082                	ret

0000000000000580 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 580:	7139                	addi	sp,sp,-64
 582:	fc06                	sd	ra,56(sp)
 584:	f822                	sd	s0,48(sp)
 586:	f426                	sd	s1,40(sp)
 588:	ec4e                	sd	s3,24(sp)
 58a:	0080                	addi	s0,sp,64
 58c:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 58e:	c299                	beqz	a3,594 <printint+0x14>
 590:	0805c963          	bltz	a1,622 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 594:	2581                	sext.w	a1,a1
  neg = 0;
 596:	4881                	li	a7,0
  }

  i = 0;
 598:	fc040993          	addi	s3,s0,-64
  neg = 0;
 59c:	86ce                	mv	a3,s3
  i = 0;
 59e:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5a0:	2601                	sext.w	a2,a2
 5a2:	00000517          	auipc	a0,0x0
 5a6:	54e50513          	addi	a0,a0,1358 # af0 <digits>
 5aa:	883a                	mv	a6,a4
 5ac:	2705                	addiw	a4,a4,1
 5ae:	02c5f7bb          	remuw	a5,a1,a2
 5b2:	1782                	slli	a5,a5,0x20
 5b4:	9381                	srli	a5,a5,0x20
 5b6:	97aa                	add	a5,a5,a0
 5b8:	0007c783          	lbu	a5,0(a5)
 5bc:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5c0:	0005879b          	sext.w	a5,a1
 5c4:	02c5d5bb          	divuw	a1,a1,a2
 5c8:	0685                	addi	a3,a3,1
 5ca:	fec7f0e3          	bgeu	a5,a2,5aa <printint+0x2a>
  if(neg)
 5ce:	00088c63          	beqz	a7,5e6 <printint+0x66>
    buf[i++] = '-';
 5d2:	fd070793          	addi	a5,a4,-48
 5d6:	00878733          	add	a4,a5,s0
 5da:	02d00793          	li	a5,45
 5de:	fef70823          	sb	a5,-16(a4)
 5e2:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5e6:	02e05863          	blez	a4,616 <printint+0x96>
 5ea:	f04a                	sd	s2,32(sp)
 5ec:	fc040913          	addi	s2,s0,-64
 5f0:	993a                	add	s2,s2,a4
 5f2:	19fd                	addi	s3,s3,-1
 5f4:	99ba                	add	s3,s3,a4
 5f6:	377d                	addiw	a4,a4,-1
 5f8:	1702                	slli	a4,a4,0x20
 5fa:	9301                	srli	a4,a4,0x20
 5fc:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 600:	fff94583          	lbu	a1,-1(s2)
 604:	8526                	mv	a0,s1
 606:	00000097          	auipc	ra,0x0
 60a:	f58080e7          	jalr	-168(ra) # 55e <putc>
  while(--i >= 0)
 60e:	197d                	addi	s2,s2,-1
 610:	ff3918e3          	bne	s2,s3,600 <printint+0x80>
 614:	7902                	ld	s2,32(sp)
}
 616:	70e2                	ld	ra,56(sp)
 618:	7442                	ld	s0,48(sp)
 61a:	74a2                	ld	s1,40(sp)
 61c:	69e2                	ld	s3,24(sp)
 61e:	6121                	addi	sp,sp,64
 620:	8082                	ret
    x = -xx;
 622:	40b005bb          	negw	a1,a1
    neg = 1;
 626:	4885                	li	a7,1
    x = -xx;
 628:	bf85                	j	598 <printint+0x18>

000000000000062a <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 62a:	715d                	addi	sp,sp,-80
 62c:	e486                	sd	ra,72(sp)
 62e:	e0a2                	sd	s0,64(sp)
 630:	f84a                	sd	s2,48(sp)
 632:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 634:	0005c903          	lbu	s2,0(a1)
 638:	1a090a63          	beqz	s2,7ec <vprintf+0x1c2>
 63c:	fc26                	sd	s1,56(sp)
 63e:	f44e                	sd	s3,40(sp)
 640:	f052                	sd	s4,32(sp)
 642:	ec56                	sd	s5,24(sp)
 644:	e85a                	sd	s6,16(sp)
 646:	e45e                	sd	s7,8(sp)
 648:	8aaa                	mv	s5,a0
 64a:	8bb2                	mv	s7,a2
 64c:	00158493          	addi	s1,a1,1
  state = 0;
 650:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 652:	02500a13          	li	s4,37
 656:	4b55                	li	s6,21
 658:	a839                	j	676 <vprintf+0x4c>
        putc(fd, c);
 65a:	85ca                	mv	a1,s2
 65c:	8556                	mv	a0,s5
 65e:	00000097          	auipc	ra,0x0
 662:	f00080e7          	jalr	-256(ra) # 55e <putc>
 666:	a019                	j	66c <vprintf+0x42>
    } else if(state == '%'){
 668:	01498d63          	beq	s3,s4,682 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 66c:	0485                	addi	s1,s1,1
 66e:	fff4c903          	lbu	s2,-1(s1)
 672:	16090763          	beqz	s2,7e0 <vprintf+0x1b6>
    if(state == 0){
 676:	fe0999e3          	bnez	s3,668 <vprintf+0x3e>
      if(c == '%'){
 67a:	ff4910e3          	bne	s2,s4,65a <vprintf+0x30>
        state = '%';
 67e:	89d2                	mv	s3,s4
 680:	b7f5                	j	66c <vprintf+0x42>
      if(c == 'd'){
 682:	13490463          	beq	s2,s4,7aa <vprintf+0x180>
 686:	f9d9079b          	addiw	a5,s2,-99
 68a:	0ff7f793          	zext.b	a5,a5
 68e:	12fb6763          	bltu	s6,a5,7bc <vprintf+0x192>
 692:	f9d9079b          	addiw	a5,s2,-99
 696:	0ff7f713          	zext.b	a4,a5
 69a:	12eb6163          	bltu	s6,a4,7bc <vprintf+0x192>
 69e:	00271793          	slli	a5,a4,0x2
 6a2:	00000717          	auipc	a4,0x0
 6a6:	3f670713          	addi	a4,a4,1014 # a98 <malloc+0x1bc>
 6aa:	97ba                	add	a5,a5,a4
 6ac:	439c                	lw	a5,0(a5)
 6ae:	97ba                	add	a5,a5,a4
 6b0:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6b2:	008b8913          	addi	s2,s7,8
 6b6:	4685                	li	a3,1
 6b8:	4629                	li	a2,10
 6ba:	000ba583          	lw	a1,0(s7)
 6be:	8556                	mv	a0,s5
 6c0:	00000097          	auipc	ra,0x0
 6c4:	ec0080e7          	jalr	-320(ra) # 580 <printint>
 6c8:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6ca:	4981                	li	s3,0
 6cc:	b745                	j	66c <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6ce:	008b8913          	addi	s2,s7,8
 6d2:	4681                	li	a3,0
 6d4:	4629                	li	a2,10
 6d6:	000ba583          	lw	a1,0(s7)
 6da:	8556                	mv	a0,s5
 6dc:	00000097          	auipc	ra,0x0
 6e0:	ea4080e7          	jalr	-348(ra) # 580 <printint>
 6e4:	8bca                	mv	s7,s2
      state = 0;
 6e6:	4981                	li	s3,0
 6e8:	b751                	j	66c <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6ea:	008b8913          	addi	s2,s7,8
 6ee:	4681                	li	a3,0
 6f0:	4641                	li	a2,16
 6f2:	000ba583          	lw	a1,0(s7)
 6f6:	8556                	mv	a0,s5
 6f8:	00000097          	auipc	ra,0x0
 6fc:	e88080e7          	jalr	-376(ra) # 580 <printint>
 700:	8bca                	mv	s7,s2
      state = 0;
 702:	4981                	li	s3,0
 704:	b7a5                	j	66c <vprintf+0x42>
 706:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 708:	008b8c13          	addi	s8,s7,8
 70c:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 710:	03000593          	li	a1,48
 714:	8556                	mv	a0,s5
 716:	00000097          	auipc	ra,0x0
 71a:	e48080e7          	jalr	-440(ra) # 55e <putc>
  putc(fd, 'x');
 71e:	07800593          	li	a1,120
 722:	8556                	mv	a0,s5
 724:	00000097          	auipc	ra,0x0
 728:	e3a080e7          	jalr	-454(ra) # 55e <putc>
 72c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 72e:	00000b97          	auipc	s7,0x0
 732:	3c2b8b93          	addi	s7,s7,962 # af0 <digits>
 736:	03c9d793          	srli	a5,s3,0x3c
 73a:	97de                	add	a5,a5,s7
 73c:	0007c583          	lbu	a1,0(a5)
 740:	8556                	mv	a0,s5
 742:	00000097          	auipc	ra,0x0
 746:	e1c080e7          	jalr	-484(ra) # 55e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 74a:	0992                	slli	s3,s3,0x4
 74c:	397d                	addiw	s2,s2,-1
 74e:	fe0914e3          	bnez	s2,736 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 752:	8be2                	mv	s7,s8
      state = 0;
 754:	4981                	li	s3,0
 756:	6c02                	ld	s8,0(sp)
 758:	bf11                	j	66c <vprintf+0x42>
        s = va_arg(ap, char*);
 75a:	008b8993          	addi	s3,s7,8
 75e:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 762:	02090163          	beqz	s2,784 <vprintf+0x15a>
        while(*s != 0){
 766:	00094583          	lbu	a1,0(s2)
 76a:	c9a5                	beqz	a1,7da <vprintf+0x1b0>
          putc(fd, *s);
 76c:	8556                	mv	a0,s5
 76e:	00000097          	auipc	ra,0x0
 772:	df0080e7          	jalr	-528(ra) # 55e <putc>
          s++;
 776:	0905                	addi	s2,s2,1
        while(*s != 0){
 778:	00094583          	lbu	a1,0(s2)
 77c:	f9e5                	bnez	a1,76c <vprintf+0x142>
        s = va_arg(ap, char*);
 77e:	8bce                	mv	s7,s3
      state = 0;
 780:	4981                	li	s3,0
 782:	b5ed                	j	66c <vprintf+0x42>
          s = "(null)";
 784:	00000917          	auipc	s2,0x0
 788:	30c90913          	addi	s2,s2,780 # a90 <malloc+0x1b4>
        while(*s != 0){
 78c:	02800593          	li	a1,40
 790:	bff1                	j	76c <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 792:	008b8913          	addi	s2,s7,8
 796:	000bc583          	lbu	a1,0(s7)
 79a:	8556                	mv	a0,s5
 79c:	00000097          	auipc	ra,0x0
 7a0:	dc2080e7          	jalr	-574(ra) # 55e <putc>
 7a4:	8bca                	mv	s7,s2
      state = 0;
 7a6:	4981                	li	s3,0
 7a8:	b5d1                	j	66c <vprintf+0x42>
        putc(fd, c);
 7aa:	02500593          	li	a1,37
 7ae:	8556                	mv	a0,s5
 7b0:	00000097          	auipc	ra,0x0
 7b4:	dae080e7          	jalr	-594(ra) # 55e <putc>
      state = 0;
 7b8:	4981                	li	s3,0
 7ba:	bd4d                	j	66c <vprintf+0x42>
        putc(fd, '%');
 7bc:	02500593          	li	a1,37
 7c0:	8556                	mv	a0,s5
 7c2:	00000097          	auipc	ra,0x0
 7c6:	d9c080e7          	jalr	-612(ra) # 55e <putc>
        putc(fd, c);
 7ca:	85ca                	mv	a1,s2
 7cc:	8556                	mv	a0,s5
 7ce:	00000097          	auipc	ra,0x0
 7d2:	d90080e7          	jalr	-624(ra) # 55e <putc>
      state = 0;
 7d6:	4981                	li	s3,0
 7d8:	bd51                	j	66c <vprintf+0x42>
        s = va_arg(ap, char*);
 7da:	8bce                	mv	s7,s3
      state = 0;
 7dc:	4981                	li	s3,0
 7de:	b579                	j	66c <vprintf+0x42>
 7e0:	74e2                	ld	s1,56(sp)
 7e2:	79a2                	ld	s3,40(sp)
 7e4:	7a02                	ld	s4,32(sp)
 7e6:	6ae2                	ld	s5,24(sp)
 7e8:	6b42                	ld	s6,16(sp)
 7ea:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7ec:	60a6                	ld	ra,72(sp)
 7ee:	6406                	ld	s0,64(sp)
 7f0:	7942                	ld	s2,48(sp)
 7f2:	6161                	addi	sp,sp,80
 7f4:	8082                	ret

00000000000007f6 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7f6:	715d                	addi	sp,sp,-80
 7f8:	ec06                	sd	ra,24(sp)
 7fa:	e822                	sd	s0,16(sp)
 7fc:	1000                	addi	s0,sp,32
 7fe:	e010                	sd	a2,0(s0)
 800:	e414                	sd	a3,8(s0)
 802:	e818                	sd	a4,16(s0)
 804:	ec1c                	sd	a5,24(s0)
 806:	03043023          	sd	a6,32(s0)
 80a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 80e:	8622                	mv	a2,s0
 810:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 814:	00000097          	auipc	ra,0x0
 818:	e16080e7          	jalr	-490(ra) # 62a <vprintf>
}
 81c:	60e2                	ld	ra,24(sp)
 81e:	6442                	ld	s0,16(sp)
 820:	6161                	addi	sp,sp,80
 822:	8082                	ret

0000000000000824 <printf>:

void
printf(const char *fmt, ...)
{
 824:	711d                	addi	sp,sp,-96
 826:	ec06                	sd	ra,24(sp)
 828:	e822                	sd	s0,16(sp)
 82a:	1000                	addi	s0,sp,32
 82c:	e40c                	sd	a1,8(s0)
 82e:	e810                	sd	a2,16(s0)
 830:	ec14                	sd	a3,24(s0)
 832:	f018                	sd	a4,32(s0)
 834:	f41c                	sd	a5,40(s0)
 836:	03043823          	sd	a6,48(s0)
 83a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 83e:	00840613          	addi	a2,s0,8
 842:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 846:	85aa                	mv	a1,a0
 848:	4505                	li	a0,1
 84a:	00000097          	auipc	ra,0x0
 84e:	de0080e7          	jalr	-544(ra) # 62a <vprintf>
}
 852:	60e2                	ld	ra,24(sp)
 854:	6442                	ld	s0,16(sp)
 856:	6125                	addi	sp,sp,96
 858:	8082                	ret

000000000000085a <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 85a:	1141                	addi	sp,sp,-16
 85c:	e422                	sd	s0,8(sp)
 85e:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 860:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 864:	00000797          	auipc	a5,0x0
 868:	68c7b783          	ld	a5,1676(a5) # ef0 <freep>
 86c:	a02d                	j	896 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 86e:	4618                	lw	a4,8(a2)
 870:	9f2d                	addw	a4,a4,a1
 872:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 876:	6398                	ld	a4,0(a5)
 878:	6310                	ld	a2,0(a4)
 87a:	a83d                	j	8b8 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 87c:	ff852703          	lw	a4,-8(a0)
 880:	9f31                	addw	a4,a4,a2
 882:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 884:	ff053683          	ld	a3,-16(a0)
 888:	a091                	j	8cc <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 88a:	6398                	ld	a4,0(a5)
 88c:	00e7e463          	bltu	a5,a4,894 <free+0x3a>
 890:	00e6ea63          	bltu	a3,a4,8a4 <free+0x4a>
{
 894:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 896:	fed7fae3          	bgeu	a5,a3,88a <free+0x30>
 89a:	6398                	ld	a4,0(a5)
 89c:	00e6e463          	bltu	a3,a4,8a4 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8a0:	fee7eae3          	bltu	a5,a4,894 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8a4:	ff852583          	lw	a1,-8(a0)
 8a8:	6390                	ld	a2,0(a5)
 8aa:	02059813          	slli	a6,a1,0x20
 8ae:	01c85713          	srli	a4,a6,0x1c
 8b2:	9736                	add	a4,a4,a3
 8b4:	fae60de3          	beq	a2,a4,86e <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8b8:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8bc:	4790                	lw	a2,8(a5)
 8be:	02061593          	slli	a1,a2,0x20
 8c2:	01c5d713          	srli	a4,a1,0x1c
 8c6:	973e                	add	a4,a4,a5
 8c8:	fae68ae3          	beq	a3,a4,87c <free+0x22>
    p->s.ptr = bp->s.ptr;
 8cc:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8ce:	00000717          	auipc	a4,0x0
 8d2:	62f73123          	sd	a5,1570(a4) # ef0 <freep>
}
 8d6:	6422                	ld	s0,8(sp)
 8d8:	0141                	addi	sp,sp,16
 8da:	8082                	ret

00000000000008dc <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8dc:	7139                	addi	sp,sp,-64
 8de:	fc06                	sd	ra,56(sp)
 8e0:	f822                	sd	s0,48(sp)
 8e2:	f426                	sd	s1,40(sp)
 8e4:	ec4e                	sd	s3,24(sp)
 8e6:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8e8:	02051493          	slli	s1,a0,0x20
 8ec:	9081                	srli	s1,s1,0x20
 8ee:	04bd                	addi	s1,s1,15
 8f0:	8091                	srli	s1,s1,0x4
 8f2:	0014899b          	addiw	s3,s1,1
 8f6:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8f8:	00000517          	auipc	a0,0x0
 8fc:	5f853503          	ld	a0,1528(a0) # ef0 <freep>
 900:	c915                	beqz	a0,934 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 902:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 904:	4798                	lw	a4,8(a5)
 906:	08977f63          	bgeu	a4,s1,9a4 <malloc+0xc8>
 90a:	f04a                	sd	s2,32(sp)
 90c:	e852                	sd	s4,16(sp)
 90e:	e456                	sd	s5,8(sp)
 910:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 912:	8a4e                	mv	s4,s3
 914:	0009871b          	sext.w	a4,s3
 918:	6685                	lui	a3,0x1
 91a:	00d77363          	bgeu	a4,a3,920 <malloc+0x44>
 91e:	6a05                	lui	s4,0x1
 920:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 924:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 928:	00000917          	auipc	s2,0x0
 92c:	5c890913          	addi	s2,s2,1480 # ef0 <freep>
  if(p == (char*)-1)
 930:	5afd                	li	s5,-1
 932:	a099                	j	978 <malloc+0x9c>
 934:	f04a                	sd	s2,32(sp)
 936:	e852                	sd	s4,16(sp)
 938:	e456                	sd	s5,8(sp)
 93a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 93c:	00000717          	auipc	a4,0x0
 940:	5b470713          	addi	a4,a4,1460 # ef0 <freep>
 944:	00000797          	auipc	a5,0x0
 948:	5b478793          	addi	a5,a5,1460 # ef8 <base>
 94c:	e31c                	sd	a5,0(a4)
 94e:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 950:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 954:	bf7d                	j	912 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 956:	6398                	ld	a4,0(a5)
 958:	e118                	sd	a4,0(a0)
 95a:	a08d                	j	9bc <malloc+0xe0>
  hp->s.size = nu;
 95c:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 960:	0541                	addi	a0,a0,16
 962:	00000097          	auipc	ra,0x0
 966:	ef8080e7          	jalr	-264(ra) # 85a <free>
  return freep;
 96a:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 96e:	c13d                	beqz	a0,9d4 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 970:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 972:	4798                	lw	a4,8(a5)
 974:	02977463          	bgeu	a4,s1,99c <malloc+0xc0>
    if(p == freep)
 978:	00093703          	ld	a4,0(s2)
 97c:	853e                	mv	a0,a5
 97e:	fef719e3          	bne	a4,a5,970 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 982:	8552                	mv	a0,s4
 984:	00000097          	auipc	ra,0x0
 988:	b62080e7          	jalr	-1182(ra) # 4e6 <sbrk>
  if(p == (char*)-1)
 98c:	fd5518e3          	bne	a0,s5,95c <malloc+0x80>
        return 0;
 990:	4501                	li	a0,0
 992:	7902                	ld	s2,32(sp)
 994:	6a42                	ld	s4,16(sp)
 996:	6aa2                	ld	s5,8(sp)
 998:	6b02                	ld	s6,0(sp)
 99a:	a03d                	j	9c8 <malloc+0xec>
 99c:	7902                	ld	s2,32(sp)
 99e:	6a42                	ld	s4,16(sp)
 9a0:	6aa2                	ld	s5,8(sp)
 9a2:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9a4:	fae489e3          	beq	s1,a4,956 <malloc+0x7a>
        p->s.size -= nunits;
 9a8:	4137073b          	subw	a4,a4,s3
 9ac:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9ae:	02071693          	slli	a3,a4,0x20
 9b2:	01c6d713          	srli	a4,a3,0x1c
 9b6:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9b8:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9bc:	00000717          	auipc	a4,0x0
 9c0:	52a73a23          	sd	a0,1332(a4) # ef0 <freep>
      return (void*)(p + 1);
 9c4:	01078513          	addi	a0,a5,16
  }
}
 9c8:	70e2                	ld	ra,56(sp)
 9ca:	7442                	ld	s0,48(sp)
 9cc:	74a2                	ld	s1,40(sp)
 9ce:	69e2                	ld	s3,24(sp)
 9d0:	6121                	addi	sp,sp,64
 9d2:	8082                	ret
 9d4:	7902                	ld	s2,32(sp)
 9d6:	6a42                	ld	s4,16(sp)
 9d8:	6aa2                	ld	s5,8(sp)
 9da:	6b02                	ld	s6,0(sp)
 9dc:	b7f5                	j	9c8 <malloc+0xec>
