
xv6-user/_find:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <find>:
#include "xv6-user/user.h"


void
find(char *path, char *target)
{
   0:	bd010113          	addi	sp,sp,-1072
   4:	42113423          	sd	ra,1064(sp)
   8:	42813023          	sd	s0,1056(sp)
   c:	41213823          	sd	s2,1040(sp)
  10:	41313423          	sd	s3,1032(sp)
  14:	43010413          	addi	s0,sp,1072
  18:	892a                	mv	s2,a0
  1a:	89ae                	mv	s3,a1
    char buf[512], *p;
    int fd;
    struct dirent de;   // 用于 readdir
    struct stat st;     // 用于 fstat

    if ((fd = open(path, 0)) < 0) {
  1c:	4581                	li	a1,0
  1e:	00000097          	auipc	ra,0x0
  22:	496080e7          	jalr	1174(ra) # 4b4 <open>
  26:	04054b63          	bltz	a0,7c <find+0x7c>
  2a:	40913c23          	sd	s1,1048(sp)
  2e:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }

    if (fstat(fd, &st) < 0) {   // 使用 stat 获取类型
  30:	bd040593          	addi	a1,s0,-1072
  34:	00000097          	auipc	ra,0x0
  38:	488080e7          	jalr	1160(ra) # 4bc <fstat>
  3c:	04054b63          	bltz	a0,92 <find+0x92>
        close(fd);
        return;
    }

    // 不是目录，直接检查名字（但 find 通常只对目录递归，所以可以跳过）
    if (st.type != T_DIR) {
  40:	be042703          	lw	a4,-1056(s0)
  44:	4785                	li	a5,1
  46:	08f70263          	beq	a4,a5,ca <find+0xca>
        // 如果只是普通文件，可以直接比对 target
        // 但按原逻辑，find 可接受目录或文件
        if (strcmp(path, target) == 0)
  4a:	85ce                	mv	a1,s3
  4c:	854a                	mv	a0,s2
  4e:	00000097          	auipc	ra,0x0
  52:	1b0080e7          	jalr	432(ra) # 1fe <strcmp>
  56:	c125                	beqz	a0,b6 <find+0xb6>
            printf("%s\n", path);
        close(fd);
  58:	8526                	mv	a0,s1
  5a:	00000097          	auipc	ra,0x0
  5e:	440080e7          	jalr	1088(ra) # 49a <close>
        return;
  62:	41813483          	ld	s1,1048(sp)
            if (strcmp(de.filename, target) == 0)
                printf("%s\n", buf);
        }
    }
    close(fd);
  66:	42813083          	ld	ra,1064(sp)
  6a:	42013403          	ld	s0,1056(sp)
  6e:	41013903          	ld	s2,1040(sp)
  72:	40813983          	ld	s3,1032(sp)
  76:	43010113          	addi	sp,sp,1072
  7a:	8082                	ret
        fprintf(2, "find: cannot open %s\n", path);
  7c:	864a                	mv	a2,s2
  7e:	00001597          	auipc	a1,0x1
  82:	96258593          	addi	a1,a1,-1694 # 9e0 <malloc+0x102>
  86:	4509                	li	a0,2
  88:	00000097          	auipc	ra,0x0
  8c:	770080e7          	jalr	1904(ra) # 7f8 <fprintf>
        return;
  90:	bfd9                	j	66 <find+0x66>
        fprintf(2, "find: cannot stat %s\n", path);
  92:	864a                	mv	a2,s2
  94:	00001597          	auipc	a1,0x1
  98:	96c58593          	addi	a1,a1,-1684 # a00 <malloc+0x122>
  9c:	4509                	li	a0,2
  9e:	00000097          	auipc	ra,0x0
  a2:	75a080e7          	jalr	1882(ra) # 7f8 <fprintf>
        close(fd);
  a6:	8526                	mv	a0,s1
  a8:	00000097          	auipc	ra,0x0
  ac:	3f2080e7          	jalr	1010(ra) # 49a <close>
        return;
  b0:	41813483          	ld	s1,1048(sp)
  b4:	bf4d                	j	66 <find+0x66>
            printf("%s\n", path);
  b6:	85ca                	mv	a1,s2
  b8:	00001517          	auipc	a0,0x1
  bc:	96050513          	addi	a0,a0,-1696 # a18 <malloc+0x13a>
  c0:	00000097          	auipc	ra,0x0
  c4:	766080e7          	jalr	1894(ra) # 826 <printf>
  c8:	bf41                	j	58 <find+0x58>
  ca:	41413023          	sd	s4,1024(sp)
  ce:	3f513c23          	sd	s5,1016(sp)
  d2:	3f613823          	sd	s6,1008(sp)
  d6:	3f713423          	sd	s7,1000(sp)
    strcpy(buf, path);
  da:	85ca                	mv	a1,s2
  dc:	db040913          	addi	s2,s0,-592
  e0:	854a                	mv	a0,s2
  e2:	00000097          	auipc	ra,0x0
  e6:	0d2080e7          	jalr	210(ra) # 1b4 <strcpy>
    p = buf + strlen(buf);
  ea:	854a                	mv	a0,s2
  ec:	00000097          	auipc	ra,0x0
  f0:	13e080e7          	jalr	318(ra) # 22a <strlen>
  f4:	1502                	slli	a0,a0,0x20
  f6:	9101                	srli	a0,a0,0x20
  f8:	992a                	add	s2,s2,a0
    *p++ = '/';
  fa:	00190b13          	addi	s6,s2,1
  fe:	02f00793          	li	a5,47
 102:	00f90023          	sb	a5,0(s2)
    while (readdir(fd, &de) == 1) {   // 使用 dirent
 106:	c4840913          	addi	s2,s0,-952
 10a:	4a05                	li	s4,1
        if (strcmp(de.filename, ".") == 0 || strcmp(de.filename, "..") == 0)
 10c:	00001a97          	auipc	s5,0x1
 110:	914a8a93          	addi	s5,s5,-1772 # a20 <malloc+0x142>
 114:	00001b97          	auipc	s7,0x1
 118:	914b8b93          	addi	s7,s7,-1772 # a28 <malloc+0x14a>
    while (readdir(fd, &de) == 1) {   // 使用 dirent
 11c:	85ca                	mv	a1,s2
 11e:	8526                	mv	a0,s1
 120:	00000097          	auipc	ra,0x0
 124:	3f0080e7          	jalr	1008(ra) # 510 <readdir>
 128:	07451663          	bne	a0,s4,194 <find+0x194>
        if (strcmp(de.filename, ".") == 0 || strcmp(de.filename, "..") == 0)
 12c:	85d6                	mv	a1,s5
 12e:	854a                	mv	a0,s2
 130:	00000097          	auipc	ra,0x0
 134:	0ce080e7          	jalr	206(ra) # 1fe <strcmp>
 138:	d175                	beqz	a0,11c <find+0x11c>
 13a:	85de                	mv	a1,s7
 13c:	854a                	mv	a0,s2
 13e:	00000097          	auipc	ra,0x0
 142:	0c0080e7          	jalr	192(ra) # 1fe <strcmp>
 146:	d979                	beqz	a0,11c <find+0x11c>
        strcpy(p, de.filename);   // 文件名在 de.filename 中
 148:	c4840593          	addi	a1,s0,-952
 14c:	855a                	mv	a0,s6
 14e:	00000097          	auipc	ra,0x0
 152:	066080e7          	jalr	102(ra) # 1b4 <strcpy>
        if (de.attribute & ATTR_DIRECTORY) {
 156:	d4844783          	lbu	a5,-696(s0)
 15a:	8bc1                	andi	a5,a5,16
 15c:	cb89                	beqz	a5,16e <find+0x16e>
            find(buf, target);
 15e:	85ce                	mv	a1,s3
 160:	db040513          	addi	a0,s0,-592
 164:	00000097          	auipc	ra,0x0
 168:	e9c080e7          	jalr	-356(ra) # 0 <find>
 16c:	bf45                	j	11c <find+0x11c>
            if (strcmp(de.filename, target) == 0)
 16e:	85ce                	mv	a1,s3
 170:	c4840513          	addi	a0,s0,-952
 174:	00000097          	auipc	ra,0x0
 178:	08a080e7          	jalr	138(ra) # 1fe <strcmp>
 17c:	f145                	bnez	a0,11c <find+0x11c>
                printf("%s\n", buf);
 17e:	db040593          	addi	a1,s0,-592
 182:	00001517          	auipc	a0,0x1
 186:	89650513          	addi	a0,a0,-1898 # a18 <malloc+0x13a>
 18a:	00000097          	auipc	ra,0x0
 18e:	69c080e7          	jalr	1692(ra) # 826 <printf>
 192:	b769                	j	11c <find+0x11c>
    close(fd);
 194:	8526                	mv	a0,s1
 196:	00000097          	auipc	ra,0x0
 19a:	304080e7          	jalr	772(ra) # 49a <close>
 19e:	41813483          	ld	s1,1048(sp)
 1a2:	40013a03          	ld	s4,1024(sp)
 1a6:	3f813a83          	ld	s5,1016(sp)
 1aa:	3f013b03          	ld	s6,1008(sp)
 1ae:	3e813b83          	ld	s7,1000(sp)
 1b2:	bd55                	j	66 <find+0x66>

00000000000001b4 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1b4:	1141                	addi	sp,sp,-16
 1b6:	e422                	sd	s0,8(sp)
 1b8:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1ba:	87aa                	mv	a5,a0
 1bc:	0585                	addi	a1,a1,1
 1be:	0785                	addi	a5,a5,1
 1c0:	fff5c703          	lbu	a4,-1(a1)
 1c4:	fee78fa3          	sb	a4,-1(a5)
 1c8:	fb75                	bnez	a4,1bc <strcpy+0x8>
    ;
  return os;
}
 1ca:	6422                	ld	s0,8(sp)
 1cc:	0141                	addi	sp,sp,16
 1ce:	8082                	ret

00000000000001d0 <strcat>:

char*
strcat(char *s, const char *t)
{
 1d0:	1141                	addi	sp,sp,-16
 1d2:	e422                	sd	s0,8(sp)
 1d4:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 1d6:	00054783          	lbu	a5,0(a0)
 1da:	c385                	beqz	a5,1fa <strcat+0x2a>
 1dc:	87aa                	mv	a5,a0
    s++;
 1de:	0785                	addi	a5,a5,1
  while(*s)
 1e0:	0007c703          	lbu	a4,0(a5)
 1e4:	ff6d                	bnez	a4,1de <strcat+0xe>
  while((*s++ = *t++))
 1e6:	0585                	addi	a1,a1,1
 1e8:	0785                	addi	a5,a5,1
 1ea:	fff5c703          	lbu	a4,-1(a1)
 1ee:	fee78fa3          	sb	a4,-1(a5)
 1f2:	fb75                	bnez	a4,1e6 <strcat+0x16>
    ;
  return os;
}
 1f4:	6422                	ld	s0,8(sp)
 1f6:	0141                	addi	sp,sp,16
 1f8:	8082                	ret
  while(*s)
 1fa:	87aa                	mv	a5,a0
 1fc:	b7ed                	j	1e6 <strcat+0x16>

00000000000001fe <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1fe:	1141                	addi	sp,sp,-16
 200:	e422                	sd	s0,8(sp)
 202:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 204:	00054783          	lbu	a5,0(a0)
 208:	cb91                	beqz	a5,21c <strcmp+0x1e>
 20a:	0005c703          	lbu	a4,0(a1)
 20e:	00f71763          	bne	a4,a5,21c <strcmp+0x1e>
    p++, q++;
 212:	0505                	addi	a0,a0,1
 214:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 216:	00054783          	lbu	a5,0(a0)
 21a:	fbe5                	bnez	a5,20a <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 21c:	0005c503          	lbu	a0,0(a1)
}
 220:	40a7853b          	subw	a0,a5,a0
 224:	6422                	ld	s0,8(sp)
 226:	0141                	addi	sp,sp,16
 228:	8082                	ret

000000000000022a <strlen>:

uint
strlen(const char *s)
{
 22a:	1141                	addi	sp,sp,-16
 22c:	e422                	sd	s0,8(sp)
 22e:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 230:	00054783          	lbu	a5,0(a0)
 234:	cf91                	beqz	a5,250 <strlen+0x26>
 236:	0505                	addi	a0,a0,1
 238:	87aa                	mv	a5,a0
 23a:	86be                	mv	a3,a5
 23c:	0785                	addi	a5,a5,1
 23e:	fff7c703          	lbu	a4,-1(a5)
 242:	ff65                	bnez	a4,23a <strlen+0x10>
 244:	40a6853b          	subw	a0,a3,a0
 248:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 24a:	6422                	ld	s0,8(sp)
 24c:	0141                	addi	sp,sp,16
 24e:	8082                	ret
  for(n = 0; s[n]; n++)
 250:	4501                	li	a0,0
 252:	bfe5                	j	24a <strlen+0x20>

0000000000000254 <memset>:

void*
memset(void *dst, int c, uint n)
{
 254:	1141                	addi	sp,sp,-16
 256:	e422                	sd	s0,8(sp)
 258:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 25a:	ca19                	beqz	a2,270 <memset+0x1c>
 25c:	87aa                	mv	a5,a0
 25e:	1602                	slli	a2,a2,0x20
 260:	9201                	srli	a2,a2,0x20
 262:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 266:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 26a:	0785                	addi	a5,a5,1
 26c:	fee79de3          	bne	a5,a4,266 <memset+0x12>
  }
  return dst;
}
 270:	6422                	ld	s0,8(sp)
 272:	0141                	addi	sp,sp,16
 274:	8082                	ret

0000000000000276 <strchr>:

char*
strchr(const char *s, char c)
{
 276:	1141                	addi	sp,sp,-16
 278:	e422                	sd	s0,8(sp)
 27a:	0800                	addi	s0,sp,16
  for(; *s; s++)
 27c:	00054783          	lbu	a5,0(a0)
 280:	cb99                	beqz	a5,296 <strchr+0x20>
    if(*s == c)
 282:	00f58763          	beq	a1,a5,290 <strchr+0x1a>
  for(; *s; s++)
 286:	0505                	addi	a0,a0,1
 288:	00054783          	lbu	a5,0(a0)
 28c:	fbfd                	bnez	a5,282 <strchr+0xc>
      return (char*)s;
  return 0;
 28e:	4501                	li	a0,0
}
 290:	6422                	ld	s0,8(sp)
 292:	0141                	addi	sp,sp,16
 294:	8082                	ret
  return 0;
 296:	4501                	li	a0,0
 298:	bfe5                	j	290 <strchr+0x1a>

000000000000029a <gets>:

char*
gets(char *buf, int max)
{
 29a:	711d                	addi	sp,sp,-96
 29c:	ec86                	sd	ra,88(sp)
 29e:	e8a2                	sd	s0,80(sp)
 2a0:	e4a6                	sd	s1,72(sp)
 2a2:	e0ca                	sd	s2,64(sp)
 2a4:	fc4e                	sd	s3,56(sp)
 2a6:	f852                	sd	s4,48(sp)
 2a8:	f456                	sd	s5,40(sp)
 2aa:	f05a                	sd	s6,32(sp)
 2ac:	ec5e                	sd	s7,24(sp)
 2ae:	e862                	sd	s8,16(sp)
 2b0:	1080                	addi	s0,sp,96
 2b2:	8baa                	mv	s7,a0
 2b4:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2b6:	892a                	mv	s2,a0
 2b8:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2ba:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 2be:	4b29                	li	s6,10
 2c0:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 2c2:	89a6                	mv	s3,s1
 2c4:	2485                	addiw	s1,s1,1
 2c6:	0344d763          	bge	s1,s4,2f4 <gets+0x5a>
    cc = read(0, &c, 1);
 2ca:	4605                	li	a2,1
 2cc:	85d6                	mv	a1,s5
 2ce:	4501                	li	a0,0
 2d0:	00000097          	auipc	ra,0x0
 2d4:	1b6080e7          	jalr	438(ra) # 486 <read>
    if(cc < 1)
 2d8:	00a05e63          	blez	a0,2f4 <gets+0x5a>
    buf[i++] = c;
 2dc:	faf44783          	lbu	a5,-81(s0)
 2e0:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2e4:	01678763          	beq	a5,s6,2f2 <gets+0x58>
 2e8:	0905                	addi	s2,s2,1
 2ea:	fd879ce3          	bne	a5,s8,2c2 <gets+0x28>
    buf[i++] = c;
 2ee:	89a6                	mv	s3,s1
 2f0:	a011                	j	2f4 <gets+0x5a>
 2f2:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2f4:	99de                	add	s3,s3,s7
 2f6:	00098023          	sb	zero,0(s3)
  return buf;
}
 2fa:	855e                	mv	a0,s7
 2fc:	60e6                	ld	ra,88(sp)
 2fe:	6446                	ld	s0,80(sp)
 300:	64a6                	ld	s1,72(sp)
 302:	6906                	ld	s2,64(sp)
 304:	79e2                	ld	s3,56(sp)
 306:	7a42                	ld	s4,48(sp)
 308:	7aa2                	ld	s5,40(sp)
 30a:	7b02                	ld	s6,32(sp)
 30c:	6be2                	ld	s7,24(sp)
 30e:	6c42                	ld	s8,16(sp)
 310:	6125                	addi	sp,sp,96
 312:	8082                	ret

0000000000000314 <stat>:

int
stat(const char *n, struct stat *st)
{
 314:	1101                	addi	sp,sp,-32
 316:	ec06                	sd	ra,24(sp)
 318:	e822                	sd	s0,16(sp)
 31a:	e04a                	sd	s2,0(sp)
 31c:	1000                	addi	s0,sp,32
 31e:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 320:	4581                	li	a1,0
 322:	00000097          	auipc	ra,0x0
 326:	192080e7          	jalr	402(ra) # 4b4 <open>
  if(fd < 0)
 32a:	02054663          	bltz	a0,356 <stat+0x42>
 32e:	e426                	sd	s1,8(sp)
 330:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 332:	85ca                	mv	a1,s2
 334:	00000097          	auipc	ra,0x0
 338:	188080e7          	jalr	392(ra) # 4bc <fstat>
 33c:	892a                	mv	s2,a0
  close(fd);
 33e:	8526                	mv	a0,s1
 340:	00000097          	auipc	ra,0x0
 344:	15a080e7          	jalr	346(ra) # 49a <close>
  return r;
 348:	64a2                	ld	s1,8(sp)
}
 34a:	854a                	mv	a0,s2
 34c:	60e2                	ld	ra,24(sp)
 34e:	6442                	ld	s0,16(sp)
 350:	6902                	ld	s2,0(sp)
 352:	6105                	addi	sp,sp,32
 354:	8082                	ret
    return -1;
 356:	597d                	li	s2,-1
 358:	bfcd                	j	34a <stat+0x36>

000000000000035a <atoi>:

int
atoi(const char *s)
{
 35a:	1141                	addi	sp,sp,-16
 35c:	e422                	sd	s0,8(sp)
 35e:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 360:	00054703          	lbu	a4,0(a0)
 364:	02d00793          	li	a5,45
  int neg = 1;
 368:	4585                	li	a1,1
  if (*s == '-') {
 36a:	04f70363          	beq	a4,a5,3b0 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 36e:	00054703          	lbu	a4,0(a0)
 372:	fd07079b          	addiw	a5,a4,-48
 376:	0ff7f793          	zext.b	a5,a5
 37a:	46a5                	li	a3,9
 37c:	02f6ed63          	bltu	a3,a5,3b6 <atoi+0x5c>
  n = 0;
 380:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 382:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 384:	0505                	addi	a0,a0,1
 386:	0026979b          	slliw	a5,a3,0x2
 38a:	9fb5                	addw	a5,a5,a3
 38c:	0017979b          	slliw	a5,a5,0x1
 390:	9fb9                	addw	a5,a5,a4
 392:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 396:	00054703          	lbu	a4,0(a0)
 39a:	fd07079b          	addiw	a5,a4,-48
 39e:	0ff7f793          	zext.b	a5,a5
 3a2:	fef671e3          	bgeu	a2,a5,384 <atoi+0x2a>
  return n * neg;
}
 3a6:	02d5853b          	mulw	a0,a1,a3
 3aa:	6422                	ld	s0,8(sp)
 3ac:	0141                	addi	sp,sp,16
 3ae:	8082                	ret
    s++;
 3b0:	0505                	addi	a0,a0,1
    neg = -1;
 3b2:	55fd                	li	a1,-1
 3b4:	bf6d                	j	36e <atoi+0x14>
  n = 0;
 3b6:	4681                	li	a3,0
 3b8:	b7fd                	j	3a6 <atoi+0x4c>

00000000000003ba <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3ba:	1141                	addi	sp,sp,-16
 3bc:	e422                	sd	s0,8(sp)
 3be:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3c0:	02b57463          	bgeu	a0,a1,3e8 <memmove+0x2e>
    while(n-- > 0)
 3c4:	00c05f63          	blez	a2,3e2 <memmove+0x28>
 3c8:	1602                	slli	a2,a2,0x20
 3ca:	9201                	srli	a2,a2,0x20
 3cc:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3d0:	872a                	mv	a4,a0
      *dst++ = *src++;
 3d2:	0585                	addi	a1,a1,1
 3d4:	0705                	addi	a4,a4,1
 3d6:	fff5c683          	lbu	a3,-1(a1)
 3da:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3de:	fef71ae3          	bne	a4,a5,3d2 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3e2:	6422                	ld	s0,8(sp)
 3e4:	0141                	addi	sp,sp,16
 3e6:	8082                	ret
    dst += n;
 3e8:	00c50733          	add	a4,a0,a2
    src += n;
 3ec:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3ee:	fec05ae3          	blez	a2,3e2 <memmove+0x28>
 3f2:	fff6079b          	addiw	a5,a2,-1
 3f6:	1782                	slli	a5,a5,0x20
 3f8:	9381                	srli	a5,a5,0x20
 3fa:	fff7c793          	not	a5,a5
 3fe:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 400:	15fd                	addi	a1,a1,-1
 402:	177d                	addi	a4,a4,-1
 404:	0005c683          	lbu	a3,0(a1)
 408:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 40c:	fee79ae3          	bne	a5,a4,400 <memmove+0x46>
 410:	bfc9                	j	3e2 <memmove+0x28>

0000000000000412 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 412:	1141                	addi	sp,sp,-16
 414:	e422                	sd	s0,8(sp)
 416:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 418:	ca05                	beqz	a2,448 <memcmp+0x36>
 41a:	fff6069b          	addiw	a3,a2,-1
 41e:	1682                	slli	a3,a3,0x20
 420:	9281                	srli	a3,a3,0x20
 422:	0685                	addi	a3,a3,1
 424:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 426:	00054783          	lbu	a5,0(a0)
 42a:	0005c703          	lbu	a4,0(a1)
 42e:	00e79863          	bne	a5,a4,43e <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 432:	0505                	addi	a0,a0,1
    p2++;
 434:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 436:	fed518e3          	bne	a0,a3,426 <memcmp+0x14>
  }
  return 0;
 43a:	4501                	li	a0,0
 43c:	a019                	j	442 <memcmp+0x30>
      return *p1 - *p2;
 43e:	40e7853b          	subw	a0,a5,a4
}
 442:	6422                	ld	s0,8(sp)
 444:	0141                	addi	sp,sp,16
 446:	8082                	ret
  return 0;
 448:	4501                	li	a0,0
 44a:	bfe5                	j	442 <memcmp+0x30>

000000000000044c <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 44c:	1141                	addi	sp,sp,-16
 44e:	e406                	sd	ra,8(sp)
 450:	e022                	sd	s0,0(sp)
 452:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 454:	00000097          	auipc	ra,0x0
 458:	f66080e7          	jalr	-154(ra) # 3ba <memmove>
}
 45c:	60a2                	ld	ra,8(sp)
 45e:	6402                	ld	s0,0(sp)
 460:	0141                	addi	sp,sp,16
 462:	8082                	ret

0000000000000464 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 464:	4885                	li	a7,1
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
 476:	488d                	li	a7,3
 ecall
 478:	00000073          	ecall
 ret
 47c:	8082                	ret

000000000000047e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 47e:	4891                	li	a7,4
 ecall
 480:	00000073          	ecall
 ret
 484:	8082                	ret

0000000000000486 <read>:
.global read
read:
 li a7, SYS_read
 486:	03f00893          	li	a7,63
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <write>:
.global write
write:
 li a7, SYS_write
 490:	04000893          	li	a7,64
 ecall
 494:	00000073          	ecall
 ret
 498:	8082                	ret

000000000000049a <close>:
.global close
close:
 li a7, SYS_close
 49a:	03900893          	li	a7,57
 ecall
 49e:	00000073          	ecall
 ret
 4a2:	8082                	ret

00000000000004a4 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4a4:	4899                	li	a7,6
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <exec>:
.global exec
exec:
 li a7, SYS_exec
 4ac:	489d                	li	a7,7
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <open>:
.global open
open:
 li a7, SYS_open
 4b4:	48bd                	li	a7,15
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
 4c6:	48d1                	li	a7,20
 ecall
 4c8:	00000073          	ecall
 ret
 4cc:	8082                	ret

00000000000004ce <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4ce:	48a5                	li	a7,9
 ecall
 4d0:	00000073          	ecall
 ret
 4d4:	8082                	ret

00000000000004d6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4d6:	48a9                	li	a7,10
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4de:	0ac00893          	li	a7,172
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4e8:	48b1                	li	a7,12
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4f0:	48b5                	li	a7,13
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4f8:	48b9                	li	a7,14
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 500:	48d9                	li	a7,22
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <dev>:
.global dev
dev:
 li a7, SYS_dev
 508:	48dd                	li	a7,23
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 510:	48e1                	li	a7,24
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 518:	48c5                	li	a7,17
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <remove>:
.global remove
remove:
 li a7, SYS_remove
 520:	02300893          	li	a7,35
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <trace>:
.global trace
trace:
 li a7, SYS_trace
 52a:	48c9                	li	a7,18
 ecall
 52c:	00000073          	ecall
 ret
 530:	8082                	ret

0000000000000532 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 532:	48cd                	li	a7,19
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <rename>:
.global rename
rename:
 li a7, SYS_rename
 53a:	48e9                	li	a7,26
 ecall
 53c:	00000073          	ecall
 ret
 540:	8082                	ret

0000000000000542 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 542:	0d200893          	li	a7,210
 ecall
 546:	00000073          	ecall
 ret
 54a:	8082                	ret

000000000000054c <times>:
.global times
times:
 li a7, SYS_times
 54c:	09900893          	li	a7,153
 ecall
 550:	00000073          	ecall
 ret
 554:	8082                	ret

0000000000000556 <uname>:
.global uname
uname:
 li a7, SYS_uname
 556:	0a000893          	li	a7,160
 ecall
 55a:	00000073          	ecall
 ret
 55e:	8082                	ret

0000000000000560 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 560:	1101                	addi	sp,sp,-32
 562:	ec06                	sd	ra,24(sp)
 564:	e822                	sd	s0,16(sp)
 566:	1000                	addi	s0,sp,32
 568:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 56c:	4605                	li	a2,1
 56e:	fef40593          	addi	a1,s0,-17
 572:	00000097          	auipc	ra,0x0
 576:	f1e080e7          	jalr	-226(ra) # 490 <write>
}
 57a:	60e2                	ld	ra,24(sp)
 57c:	6442                	ld	s0,16(sp)
 57e:	6105                	addi	sp,sp,32
 580:	8082                	ret

0000000000000582 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 582:	7139                	addi	sp,sp,-64
 584:	fc06                	sd	ra,56(sp)
 586:	f822                	sd	s0,48(sp)
 588:	f426                	sd	s1,40(sp)
 58a:	ec4e                	sd	s3,24(sp)
 58c:	0080                	addi	s0,sp,64
 58e:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 590:	c299                	beqz	a3,596 <printint+0x14>
 592:	0805c963          	bltz	a1,624 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 596:	2581                	sext.w	a1,a1
  neg = 0;
 598:	4881                	li	a7,0
  }

  i = 0;
 59a:	fc040993          	addi	s3,s0,-64
  neg = 0;
 59e:	86ce                	mv	a3,s3
  i = 0;
 5a0:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5a2:	2601                	sext.w	a2,a2
 5a4:	00000517          	auipc	a0,0x0
 5a8:	4ec50513          	addi	a0,a0,1260 # a90 <digits>
 5ac:	883a                	mv	a6,a4
 5ae:	2705                	addiw	a4,a4,1
 5b0:	02c5f7bb          	remuw	a5,a1,a2
 5b4:	1782                	slli	a5,a5,0x20
 5b6:	9381                	srli	a5,a5,0x20
 5b8:	97aa                	add	a5,a5,a0
 5ba:	0007c783          	lbu	a5,0(a5)
 5be:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5c2:	0005879b          	sext.w	a5,a1
 5c6:	02c5d5bb          	divuw	a1,a1,a2
 5ca:	0685                	addi	a3,a3,1
 5cc:	fec7f0e3          	bgeu	a5,a2,5ac <printint+0x2a>
  if(neg)
 5d0:	00088c63          	beqz	a7,5e8 <printint+0x66>
    buf[i++] = '-';
 5d4:	fd070793          	addi	a5,a4,-48
 5d8:	00878733          	add	a4,a5,s0
 5dc:	02d00793          	li	a5,45
 5e0:	fef70823          	sb	a5,-16(a4)
 5e4:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5e8:	02e05863          	blez	a4,618 <printint+0x96>
 5ec:	f04a                	sd	s2,32(sp)
 5ee:	fc040913          	addi	s2,s0,-64
 5f2:	993a                	add	s2,s2,a4
 5f4:	19fd                	addi	s3,s3,-1
 5f6:	99ba                	add	s3,s3,a4
 5f8:	377d                	addiw	a4,a4,-1
 5fa:	1702                	slli	a4,a4,0x20
 5fc:	9301                	srli	a4,a4,0x20
 5fe:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 602:	fff94583          	lbu	a1,-1(s2)
 606:	8526                	mv	a0,s1
 608:	00000097          	auipc	ra,0x0
 60c:	f58080e7          	jalr	-168(ra) # 560 <putc>
  while(--i >= 0)
 610:	197d                	addi	s2,s2,-1
 612:	ff3918e3          	bne	s2,s3,602 <printint+0x80>
 616:	7902                	ld	s2,32(sp)
}
 618:	70e2                	ld	ra,56(sp)
 61a:	7442                	ld	s0,48(sp)
 61c:	74a2                	ld	s1,40(sp)
 61e:	69e2                	ld	s3,24(sp)
 620:	6121                	addi	sp,sp,64
 622:	8082                	ret
    x = -xx;
 624:	40b005bb          	negw	a1,a1
    neg = 1;
 628:	4885                	li	a7,1
    x = -xx;
 62a:	bf85                	j	59a <printint+0x18>

000000000000062c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 62c:	715d                	addi	sp,sp,-80
 62e:	e486                	sd	ra,72(sp)
 630:	e0a2                	sd	s0,64(sp)
 632:	f84a                	sd	s2,48(sp)
 634:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 636:	0005c903          	lbu	s2,0(a1)
 63a:	1a090a63          	beqz	s2,7ee <vprintf+0x1c2>
 63e:	fc26                	sd	s1,56(sp)
 640:	f44e                	sd	s3,40(sp)
 642:	f052                	sd	s4,32(sp)
 644:	ec56                	sd	s5,24(sp)
 646:	e85a                	sd	s6,16(sp)
 648:	e45e                	sd	s7,8(sp)
 64a:	8aaa                	mv	s5,a0
 64c:	8bb2                	mv	s7,a2
 64e:	00158493          	addi	s1,a1,1
  state = 0;
 652:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 654:	02500a13          	li	s4,37
 658:	4b55                	li	s6,21
 65a:	a839                	j	678 <vprintf+0x4c>
        putc(fd, c);
 65c:	85ca                	mv	a1,s2
 65e:	8556                	mv	a0,s5
 660:	00000097          	auipc	ra,0x0
 664:	f00080e7          	jalr	-256(ra) # 560 <putc>
 668:	a019                	j	66e <vprintf+0x42>
    } else if(state == '%'){
 66a:	01498d63          	beq	s3,s4,684 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 66e:	0485                	addi	s1,s1,1
 670:	fff4c903          	lbu	s2,-1(s1)
 674:	16090763          	beqz	s2,7e2 <vprintf+0x1b6>
    if(state == 0){
 678:	fe0999e3          	bnez	s3,66a <vprintf+0x3e>
      if(c == '%'){
 67c:	ff4910e3          	bne	s2,s4,65c <vprintf+0x30>
        state = '%';
 680:	89d2                	mv	s3,s4
 682:	b7f5                	j	66e <vprintf+0x42>
      if(c == 'd'){
 684:	13490463          	beq	s2,s4,7ac <vprintf+0x180>
 688:	f9d9079b          	addiw	a5,s2,-99
 68c:	0ff7f793          	zext.b	a5,a5
 690:	12fb6763          	bltu	s6,a5,7be <vprintf+0x192>
 694:	f9d9079b          	addiw	a5,s2,-99
 698:	0ff7f713          	zext.b	a4,a5
 69c:	12eb6163          	bltu	s6,a4,7be <vprintf+0x192>
 6a0:	00271793          	slli	a5,a4,0x2
 6a4:	00000717          	auipc	a4,0x0
 6a8:	39470713          	addi	a4,a4,916 # a38 <malloc+0x15a>
 6ac:	97ba                	add	a5,a5,a4
 6ae:	439c                	lw	a5,0(a5)
 6b0:	97ba                	add	a5,a5,a4
 6b2:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6b4:	008b8913          	addi	s2,s7,8
 6b8:	4685                	li	a3,1
 6ba:	4629                	li	a2,10
 6bc:	000ba583          	lw	a1,0(s7)
 6c0:	8556                	mv	a0,s5
 6c2:	00000097          	auipc	ra,0x0
 6c6:	ec0080e7          	jalr	-320(ra) # 582 <printint>
 6ca:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6cc:	4981                	li	s3,0
 6ce:	b745                	j	66e <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6d0:	008b8913          	addi	s2,s7,8
 6d4:	4681                	li	a3,0
 6d6:	4629                	li	a2,10
 6d8:	000ba583          	lw	a1,0(s7)
 6dc:	8556                	mv	a0,s5
 6de:	00000097          	auipc	ra,0x0
 6e2:	ea4080e7          	jalr	-348(ra) # 582 <printint>
 6e6:	8bca                	mv	s7,s2
      state = 0;
 6e8:	4981                	li	s3,0
 6ea:	b751                	j	66e <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6ec:	008b8913          	addi	s2,s7,8
 6f0:	4681                	li	a3,0
 6f2:	4641                	li	a2,16
 6f4:	000ba583          	lw	a1,0(s7)
 6f8:	8556                	mv	a0,s5
 6fa:	00000097          	auipc	ra,0x0
 6fe:	e88080e7          	jalr	-376(ra) # 582 <printint>
 702:	8bca                	mv	s7,s2
      state = 0;
 704:	4981                	li	s3,0
 706:	b7a5                	j	66e <vprintf+0x42>
 708:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 70a:	008b8c13          	addi	s8,s7,8
 70e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 712:	03000593          	li	a1,48
 716:	8556                	mv	a0,s5
 718:	00000097          	auipc	ra,0x0
 71c:	e48080e7          	jalr	-440(ra) # 560 <putc>
  putc(fd, 'x');
 720:	07800593          	li	a1,120
 724:	8556                	mv	a0,s5
 726:	00000097          	auipc	ra,0x0
 72a:	e3a080e7          	jalr	-454(ra) # 560 <putc>
 72e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 730:	00000b97          	auipc	s7,0x0
 734:	360b8b93          	addi	s7,s7,864 # a90 <digits>
 738:	03c9d793          	srli	a5,s3,0x3c
 73c:	97de                	add	a5,a5,s7
 73e:	0007c583          	lbu	a1,0(a5)
 742:	8556                	mv	a0,s5
 744:	00000097          	auipc	ra,0x0
 748:	e1c080e7          	jalr	-484(ra) # 560 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 74c:	0992                	slli	s3,s3,0x4
 74e:	397d                	addiw	s2,s2,-1
 750:	fe0914e3          	bnez	s2,738 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 754:	8be2                	mv	s7,s8
      state = 0;
 756:	4981                	li	s3,0
 758:	6c02                	ld	s8,0(sp)
 75a:	bf11                	j	66e <vprintf+0x42>
        s = va_arg(ap, char*);
 75c:	008b8993          	addi	s3,s7,8
 760:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 764:	02090163          	beqz	s2,786 <vprintf+0x15a>
        while(*s != 0){
 768:	00094583          	lbu	a1,0(s2)
 76c:	c9a5                	beqz	a1,7dc <vprintf+0x1b0>
          putc(fd, *s);
 76e:	8556                	mv	a0,s5
 770:	00000097          	auipc	ra,0x0
 774:	df0080e7          	jalr	-528(ra) # 560 <putc>
          s++;
 778:	0905                	addi	s2,s2,1
        while(*s != 0){
 77a:	00094583          	lbu	a1,0(s2)
 77e:	f9e5                	bnez	a1,76e <vprintf+0x142>
        s = va_arg(ap, char*);
 780:	8bce                	mv	s7,s3
      state = 0;
 782:	4981                	li	s3,0
 784:	b5ed                	j	66e <vprintf+0x42>
          s = "(null)";
 786:	00000917          	auipc	s2,0x0
 78a:	2aa90913          	addi	s2,s2,682 # a30 <malloc+0x152>
        while(*s != 0){
 78e:	02800593          	li	a1,40
 792:	bff1                	j	76e <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 794:	008b8913          	addi	s2,s7,8
 798:	000bc583          	lbu	a1,0(s7)
 79c:	8556                	mv	a0,s5
 79e:	00000097          	auipc	ra,0x0
 7a2:	dc2080e7          	jalr	-574(ra) # 560 <putc>
 7a6:	8bca                	mv	s7,s2
      state = 0;
 7a8:	4981                	li	s3,0
 7aa:	b5d1                	j	66e <vprintf+0x42>
        putc(fd, c);
 7ac:	02500593          	li	a1,37
 7b0:	8556                	mv	a0,s5
 7b2:	00000097          	auipc	ra,0x0
 7b6:	dae080e7          	jalr	-594(ra) # 560 <putc>
      state = 0;
 7ba:	4981                	li	s3,0
 7bc:	bd4d                	j	66e <vprintf+0x42>
        putc(fd, '%');
 7be:	02500593          	li	a1,37
 7c2:	8556                	mv	a0,s5
 7c4:	00000097          	auipc	ra,0x0
 7c8:	d9c080e7          	jalr	-612(ra) # 560 <putc>
        putc(fd, c);
 7cc:	85ca                	mv	a1,s2
 7ce:	8556                	mv	a0,s5
 7d0:	00000097          	auipc	ra,0x0
 7d4:	d90080e7          	jalr	-624(ra) # 560 <putc>
      state = 0;
 7d8:	4981                	li	s3,0
 7da:	bd51                	j	66e <vprintf+0x42>
        s = va_arg(ap, char*);
 7dc:	8bce                	mv	s7,s3
      state = 0;
 7de:	4981                	li	s3,0
 7e0:	b579                	j	66e <vprintf+0x42>
 7e2:	74e2                	ld	s1,56(sp)
 7e4:	79a2                	ld	s3,40(sp)
 7e6:	7a02                	ld	s4,32(sp)
 7e8:	6ae2                	ld	s5,24(sp)
 7ea:	6b42                	ld	s6,16(sp)
 7ec:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7ee:	60a6                	ld	ra,72(sp)
 7f0:	6406                	ld	s0,64(sp)
 7f2:	7942                	ld	s2,48(sp)
 7f4:	6161                	addi	sp,sp,80
 7f6:	8082                	ret

00000000000007f8 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7f8:	715d                	addi	sp,sp,-80
 7fa:	ec06                	sd	ra,24(sp)
 7fc:	e822                	sd	s0,16(sp)
 7fe:	1000                	addi	s0,sp,32
 800:	e010                	sd	a2,0(s0)
 802:	e414                	sd	a3,8(s0)
 804:	e818                	sd	a4,16(s0)
 806:	ec1c                	sd	a5,24(s0)
 808:	03043023          	sd	a6,32(s0)
 80c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 810:	8622                	mv	a2,s0
 812:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 816:	00000097          	auipc	ra,0x0
 81a:	e16080e7          	jalr	-490(ra) # 62c <vprintf>
}
 81e:	60e2                	ld	ra,24(sp)
 820:	6442                	ld	s0,16(sp)
 822:	6161                	addi	sp,sp,80
 824:	8082                	ret

0000000000000826 <printf>:

void
printf(const char *fmt, ...)
{
 826:	711d                	addi	sp,sp,-96
 828:	ec06                	sd	ra,24(sp)
 82a:	e822                	sd	s0,16(sp)
 82c:	1000                	addi	s0,sp,32
 82e:	e40c                	sd	a1,8(s0)
 830:	e810                	sd	a2,16(s0)
 832:	ec14                	sd	a3,24(s0)
 834:	f018                	sd	a4,32(s0)
 836:	f41c                	sd	a5,40(s0)
 838:	03043823          	sd	a6,48(s0)
 83c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 840:	00840613          	addi	a2,s0,8
 844:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 848:	85aa                	mv	a1,a0
 84a:	4505                	li	a0,1
 84c:	00000097          	auipc	ra,0x0
 850:	de0080e7          	jalr	-544(ra) # 62c <vprintf>
}
 854:	60e2                	ld	ra,24(sp)
 856:	6442                	ld	s0,16(sp)
 858:	6125                	addi	sp,sp,96
 85a:	8082                	ret

000000000000085c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 85c:	1141                	addi	sp,sp,-16
 85e:	e422                	sd	s0,8(sp)
 860:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 862:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 866:	00000797          	auipc	a5,0x0
 86a:	65a7b783          	ld	a5,1626(a5) # ec0 <freep>
 86e:	a02d                	j	898 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 870:	4618                	lw	a4,8(a2)
 872:	9f2d                	addw	a4,a4,a1
 874:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 878:	6398                	ld	a4,0(a5)
 87a:	6310                	ld	a2,0(a4)
 87c:	a83d                	j	8ba <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 87e:	ff852703          	lw	a4,-8(a0)
 882:	9f31                	addw	a4,a4,a2
 884:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 886:	ff053683          	ld	a3,-16(a0)
 88a:	a091                	j	8ce <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 88c:	6398                	ld	a4,0(a5)
 88e:	00e7e463          	bltu	a5,a4,896 <free+0x3a>
 892:	00e6ea63          	bltu	a3,a4,8a6 <free+0x4a>
{
 896:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 898:	fed7fae3          	bgeu	a5,a3,88c <free+0x30>
 89c:	6398                	ld	a4,0(a5)
 89e:	00e6e463          	bltu	a3,a4,8a6 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8a2:	fee7eae3          	bltu	a5,a4,896 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8a6:	ff852583          	lw	a1,-8(a0)
 8aa:	6390                	ld	a2,0(a5)
 8ac:	02059813          	slli	a6,a1,0x20
 8b0:	01c85713          	srli	a4,a6,0x1c
 8b4:	9736                	add	a4,a4,a3
 8b6:	fae60de3          	beq	a2,a4,870 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8ba:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8be:	4790                	lw	a2,8(a5)
 8c0:	02061593          	slli	a1,a2,0x20
 8c4:	01c5d713          	srli	a4,a1,0x1c
 8c8:	973e                	add	a4,a4,a5
 8ca:	fae68ae3          	beq	a3,a4,87e <free+0x22>
    p->s.ptr = bp->s.ptr;
 8ce:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8d0:	00000717          	auipc	a4,0x0
 8d4:	5ef73823          	sd	a5,1520(a4) # ec0 <freep>
}
 8d8:	6422                	ld	s0,8(sp)
 8da:	0141                	addi	sp,sp,16
 8dc:	8082                	ret

00000000000008de <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8de:	7139                	addi	sp,sp,-64
 8e0:	fc06                	sd	ra,56(sp)
 8e2:	f822                	sd	s0,48(sp)
 8e4:	f426                	sd	s1,40(sp)
 8e6:	ec4e                	sd	s3,24(sp)
 8e8:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8ea:	02051493          	slli	s1,a0,0x20
 8ee:	9081                	srli	s1,s1,0x20
 8f0:	04bd                	addi	s1,s1,15
 8f2:	8091                	srli	s1,s1,0x4
 8f4:	0014899b          	addiw	s3,s1,1
 8f8:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8fa:	00000517          	auipc	a0,0x0
 8fe:	5c653503          	ld	a0,1478(a0) # ec0 <freep>
 902:	c915                	beqz	a0,936 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 904:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 906:	4798                	lw	a4,8(a5)
 908:	08977f63          	bgeu	a4,s1,9a6 <malloc+0xc8>
 90c:	f04a                	sd	s2,32(sp)
 90e:	e852                	sd	s4,16(sp)
 910:	e456                	sd	s5,8(sp)
 912:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 914:	8a4e                	mv	s4,s3
 916:	0009871b          	sext.w	a4,s3
 91a:	6685                	lui	a3,0x1
 91c:	00d77363          	bgeu	a4,a3,922 <malloc+0x44>
 920:	6a05                	lui	s4,0x1
 922:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 926:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 92a:	00000917          	auipc	s2,0x0
 92e:	59690913          	addi	s2,s2,1430 # ec0 <freep>
  if(p == (char*)-1)
 932:	5afd                	li	s5,-1
 934:	a099                	j	97a <malloc+0x9c>
 936:	f04a                	sd	s2,32(sp)
 938:	e852                	sd	s4,16(sp)
 93a:	e456                	sd	s5,8(sp)
 93c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 93e:	00000717          	auipc	a4,0x0
 942:	58270713          	addi	a4,a4,1410 # ec0 <freep>
 946:	00000797          	auipc	a5,0x0
 94a:	58278793          	addi	a5,a5,1410 # ec8 <base>
 94e:	e31c                	sd	a5,0(a4)
 950:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 952:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 956:	bf7d                	j	914 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 958:	6398                	ld	a4,0(a5)
 95a:	e118                	sd	a4,0(a0)
 95c:	a08d                	j	9be <malloc+0xe0>
  hp->s.size = nu;
 95e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 962:	0541                	addi	a0,a0,16
 964:	00000097          	auipc	ra,0x0
 968:	ef8080e7          	jalr	-264(ra) # 85c <free>
  return freep;
 96c:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 970:	c13d                	beqz	a0,9d6 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 972:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 974:	4798                	lw	a4,8(a5)
 976:	02977463          	bgeu	a4,s1,99e <malloc+0xc0>
    if(p == freep)
 97a:	00093703          	ld	a4,0(s2)
 97e:	853e                	mv	a0,a5
 980:	fef719e3          	bne	a4,a5,972 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 984:	8552                	mv	a0,s4
 986:	00000097          	auipc	ra,0x0
 98a:	b62080e7          	jalr	-1182(ra) # 4e8 <sbrk>
  if(p == (char*)-1)
 98e:	fd5518e3          	bne	a0,s5,95e <malloc+0x80>
        return 0;
 992:	4501                	li	a0,0
 994:	7902                	ld	s2,32(sp)
 996:	6a42                	ld	s4,16(sp)
 998:	6aa2                	ld	s5,8(sp)
 99a:	6b02                	ld	s6,0(sp)
 99c:	a03d                	j	9ca <malloc+0xec>
 99e:	7902                	ld	s2,32(sp)
 9a0:	6a42                	ld	s4,16(sp)
 9a2:	6aa2                	ld	s5,8(sp)
 9a4:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9a6:	fae489e3          	beq	s1,a4,958 <malloc+0x7a>
        p->s.size -= nunits;
 9aa:	4137073b          	subw	a4,a4,s3
 9ae:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9b0:	02071693          	slli	a3,a4,0x20
 9b4:	01c6d713          	srli	a4,a3,0x1c
 9b8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9ba:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9be:	00000717          	auipc	a4,0x0
 9c2:	50a73123          	sd	a0,1282(a4) # ec0 <freep>
      return (void*)(p + 1);
 9c6:	01078513          	addi	a0,a5,16
  }
}
 9ca:	70e2                	ld	ra,56(sp)
 9cc:	7442                	ld	s0,48(sp)
 9ce:	74a2                	ld	s1,40(sp)
 9d0:	69e2                	ld	s3,24(sp)
 9d2:	6121                	addi	sp,sp,64
 9d4:	8082                	ret
 9d6:	7902                	ld	s2,32(sp)
 9d8:	6a42                	ld	s4,16(sp)
 9da:	6aa2                	ld	s5,8(sp)
 9dc:	6b02                	ld	s6,0(sp)
 9de:	b7f5                	j	9ca <malloc+0xec>
