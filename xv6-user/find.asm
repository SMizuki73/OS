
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
  22:	4a0080e7          	jalr	1184(ra) # 4be <open>
  26:	04054b63          	bltz	a0,7c <find+0x7c>
  2a:	40913c23          	sd	s1,1048(sp)
  2e:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }

    if (fstat(fd, &st) < 0) {   // 使用 stat 获取类型
  30:	bd040593          	addi	a1,s0,-1072
  34:	00000097          	auipc	ra,0x0
  38:	494080e7          	jalr	1172(ra) # 4c8 <fstat>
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
  5e:	446080e7          	jalr	1094(ra) # 4a0 <close>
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
  82:	98a58593          	addi	a1,a1,-1654 # a08 <malloc+0x108>
  86:	4509                	li	a0,2
  88:	00000097          	auipc	ra,0x0
  8c:	792080e7          	jalr	1938(ra) # 81a <fprintf>
        return;
  90:	bfd9                	j	66 <find+0x66>
        fprintf(2, "find: cannot stat %s\n", path);
  92:	864a                	mv	a2,s2
  94:	00001597          	auipc	a1,0x1
  98:	99458593          	addi	a1,a1,-1644 # a28 <malloc+0x128>
  9c:	4509                	li	a0,2
  9e:	00000097          	auipc	ra,0x0
  a2:	77c080e7          	jalr	1916(ra) # 81a <fprintf>
        close(fd);
  a6:	8526                	mv	a0,s1
  a8:	00000097          	auipc	ra,0x0
  ac:	3f8080e7          	jalr	1016(ra) # 4a0 <close>
        return;
  b0:	41813483          	ld	s1,1048(sp)
  b4:	bf4d                	j	66 <find+0x66>
            printf("%s\n", path);
  b6:	85ca                	mv	a1,s2
  b8:	00001517          	auipc	a0,0x1
  bc:	98850513          	addi	a0,a0,-1656 # a40 <malloc+0x140>
  c0:	00000097          	auipc	ra,0x0
  c4:	788080e7          	jalr	1928(ra) # 848 <printf>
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
 110:	93ca8a93          	addi	s5,s5,-1732 # a48 <malloc+0x148>
 114:	00001b97          	auipc	s7,0x1
 118:	93cb8b93          	addi	s7,s7,-1732 # a50 <malloc+0x150>
    while (readdir(fd, &de) == 1) {   // 使用 dirent
 11c:	85ca                	mv	a1,s2
 11e:	8526                	mv	a0,s1
 120:	00000097          	auipc	ra,0x0
 124:	40a080e7          	jalr	1034(ra) # 52a <readdir>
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
 186:	8be50513          	addi	a0,a0,-1858 # a40 <malloc+0x140>
 18a:	00000097          	auipc	ra,0x0
 18e:	6be080e7          	jalr	1726(ra) # 848 <printf>
 192:	b769                	j	11c <find+0x11c>
    close(fd);
 194:	8526                	mv	a0,s1
 196:	00000097          	auipc	ra,0x0
 19a:	30a080e7          	jalr	778(ra) # 4a0 <close>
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
 2d4:	1bc080e7          	jalr	444(ra) # 48c <read>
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
 326:	19c080e7          	jalr	412(ra) # 4be <open>
  if(fd < 0)
 32a:	02054663          	bltz	a0,356 <stat+0x42>
 32e:	e426                	sd	s1,8(sp)
 330:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 332:	85ca                	mv	a1,s2
 334:	00000097          	auipc	ra,0x0
 338:	194080e7          	jalr	404(ra) # 4c8 <fstat>
 33c:	892a                	mv	s2,a0
  close(fd);
 33e:	8526                	mv	a0,s1
 340:	00000097          	auipc	ra,0x0
 344:	160080e7          	jalr	352(ra) # 4a0 <close>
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
 464:	1f500893          	li	a7,501
 ecall
 468:	00000073          	ecall
 ret
 46c:	8082                	ret

000000000000046e <exit>:
.global exit
exit:
 li a7, SYS_exit
 46e:	05d00893          	li	a7,93
 ecall
 472:	00000073          	ecall
 ret
 476:	8082                	ret

0000000000000478 <wait>:
.global wait
wait:
 li a7, SYS_wait
 478:	1f600893          	li	a7,502
 ecall
 47c:	00000073          	ecall
 ret
 480:	8082                	ret

0000000000000482 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 482:	03b00893          	li	a7,59
 ecall
 486:	00000073          	ecall
 ret
 48a:	8082                	ret

000000000000048c <read>:
.global read
read:
 li a7, SYS_read
 48c:	03f00893          	li	a7,63
 ecall
 490:	00000073          	ecall
 ret
 494:	8082                	ret

0000000000000496 <write>:
.global write
write:
 li a7, SYS_write
 496:	04000893          	li	a7,64
 ecall
 49a:	00000073          	ecall
 ret
 49e:	8082                	ret

00000000000004a0 <close>:
.global close
close:
 li a7, SYS_close
 4a0:	03900893          	li	a7,57
 ecall
 4a4:	00000073          	ecall
 ret
 4a8:	8082                	ret

00000000000004aa <kill>:
.global kill
kill:
 li a7, SYS_kill
 4aa:	1f700893          	li	a7,503
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4b4:	0dd00893          	li	a7,221
 ecall
 4b8:	00000073          	ecall
 ret
 4bc:	8082                	ret

00000000000004be <open>:
.global open
open:
 li a7, SYS_open
 4be:	1fb00893          	li	a7,507
 ecall
 4c2:	00000073          	ecall
 ret
 4c6:	8082                	ret

00000000000004c8 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4c8:	05000893          	li	a7,80
 ecall
 4cc:	00000073          	ecall
 ret
 4d0:	8082                	ret

00000000000004d2 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4d2:	1fc00893          	li	a7,508
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4dc:	03100893          	li	a7,49
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4e6:	48dd                	li	a7,23
 ecall
 4e8:	00000073          	ecall
 ret
 4ec:	8082                	ret

00000000000004ee <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4ee:	0ac00893          	li	a7,172
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4f8:	1f800893          	li	a7,504
 ecall
 4fc:	00000073          	ecall
 ret
 500:	8082                	ret

0000000000000502 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 502:	1f900893          	li	a7,505
 ecall
 506:	00000073          	ecall
 ret
 50a:	8082                	ret

000000000000050c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 50c:	1fa00893          	li	a7,506
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 516:	20000893          	li	a7,512
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <dev>:
.global dev
dev:
 li a7, SYS_dev
 520:	20100893          	li	a7,513
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 52a:	20200893          	li	a7,514
 ecall
 52e:	00000073          	ecall
 ret
 532:	8082                	ret

0000000000000534 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 534:	48c5                	li	a7,17
 ecall
 536:	00000073          	ecall
 ret
 53a:	8082                	ret

000000000000053c <remove>:
.global remove
remove:
 li a7, SYS_remove
 53c:	1fd00893          	li	a7,509
 ecall
 540:	00000073          	ecall
 ret
 544:	8082                	ret

0000000000000546 <trace>:
.global trace
trace:
 li a7, SYS_trace
 546:	1fe00893          	li	a7,510
 ecall
 54a:	00000073          	ecall
 ret
 54e:	8082                	ret

0000000000000550 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 550:	1ff00893          	li	a7,511
 ecall
 554:	00000073          	ecall
 ret
 558:	8082                	ret

000000000000055a <rename>:
.global rename
rename:
 li a7, SYS_rename
 55a:	20300893          	li	a7,515
 ecall
 55e:	00000073          	ecall
 ret
 562:	8082                	ret

0000000000000564 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 564:	0d200893          	li	a7,210
 ecall
 568:	00000073          	ecall
 ret
 56c:	8082                	ret

000000000000056e <times>:
.global times
times:
 li a7, SYS_times
 56e:	09900893          	li	a7,153
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <uname>:
.global uname
uname:
 li a7, SYS_uname
 578:	0a000893          	li	a7,160
 ecall
 57c:	00000073          	ecall
 ret
 580:	8082                	ret

0000000000000582 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 582:	1101                	addi	sp,sp,-32
 584:	ec06                	sd	ra,24(sp)
 586:	e822                	sd	s0,16(sp)
 588:	1000                	addi	s0,sp,32
 58a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 58e:	4605                	li	a2,1
 590:	fef40593          	addi	a1,s0,-17
 594:	00000097          	auipc	ra,0x0
 598:	f02080e7          	jalr	-254(ra) # 496 <write>
}
 59c:	60e2                	ld	ra,24(sp)
 59e:	6442                	ld	s0,16(sp)
 5a0:	6105                	addi	sp,sp,32
 5a2:	8082                	ret

00000000000005a4 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5a4:	7139                	addi	sp,sp,-64
 5a6:	fc06                	sd	ra,56(sp)
 5a8:	f822                	sd	s0,48(sp)
 5aa:	f426                	sd	s1,40(sp)
 5ac:	ec4e                	sd	s3,24(sp)
 5ae:	0080                	addi	s0,sp,64
 5b0:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5b2:	c299                	beqz	a3,5b8 <printint+0x14>
 5b4:	0805c963          	bltz	a1,646 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5b8:	2581                	sext.w	a1,a1
  neg = 0;
 5ba:	4881                	li	a7,0
  }

  i = 0;
 5bc:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5c0:	86ce                	mv	a3,s3
  i = 0;
 5c2:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5c4:	2601                	sext.w	a2,a2
 5c6:	00000517          	auipc	a0,0x0
 5ca:	4f250513          	addi	a0,a0,1266 # ab8 <digits>
 5ce:	883a                	mv	a6,a4
 5d0:	2705                	addiw	a4,a4,1
 5d2:	02c5f7bb          	remuw	a5,a1,a2
 5d6:	1782                	slli	a5,a5,0x20
 5d8:	9381                	srli	a5,a5,0x20
 5da:	97aa                	add	a5,a5,a0
 5dc:	0007c783          	lbu	a5,0(a5)
 5e0:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5e4:	0005879b          	sext.w	a5,a1
 5e8:	02c5d5bb          	divuw	a1,a1,a2
 5ec:	0685                	addi	a3,a3,1
 5ee:	fec7f0e3          	bgeu	a5,a2,5ce <printint+0x2a>
  if(neg)
 5f2:	00088c63          	beqz	a7,60a <printint+0x66>
    buf[i++] = '-';
 5f6:	fd070793          	addi	a5,a4,-48
 5fa:	00878733          	add	a4,a5,s0
 5fe:	02d00793          	li	a5,45
 602:	fef70823          	sb	a5,-16(a4)
 606:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 60a:	02e05863          	blez	a4,63a <printint+0x96>
 60e:	f04a                	sd	s2,32(sp)
 610:	fc040913          	addi	s2,s0,-64
 614:	993a                	add	s2,s2,a4
 616:	19fd                	addi	s3,s3,-1
 618:	99ba                	add	s3,s3,a4
 61a:	377d                	addiw	a4,a4,-1
 61c:	1702                	slli	a4,a4,0x20
 61e:	9301                	srli	a4,a4,0x20
 620:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 624:	fff94583          	lbu	a1,-1(s2)
 628:	8526                	mv	a0,s1
 62a:	00000097          	auipc	ra,0x0
 62e:	f58080e7          	jalr	-168(ra) # 582 <putc>
  while(--i >= 0)
 632:	197d                	addi	s2,s2,-1
 634:	ff3918e3          	bne	s2,s3,624 <printint+0x80>
 638:	7902                	ld	s2,32(sp)
}
 63a:	70e2                	ld	ra,56(sp)
 63c:	7442                	ld	s0,48(sp)
 63e:	74a2                	ld	s1,40(sp)
 640:	69e2                	ld	s3,24(sp)
 642:	6121                	addi	sp,sp,64
 644:	8082                	ret
    x = -xx;
 646:	40b005bb          	negw	a1,a1
    neg = 1;
 64a:	4885                	li	a7,1
    x = -xx;
 64c:	bf85                	j	5bc <printint+0x18>

000000000000064e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 64e:	715d                	addi	sp,sp,-80
 650:	e486                	sd	ra,72(sp)
 652:	e0a2                	sd	s0,64(sp)
 654:	f84a                	sd	s2,48(sp)
 656:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 658:	0005c903          	lbu	s2,0(a1)
 65c:	1a090a63          	beqz	s2,810 <vprintf+0x1c2>
 660:	fc26                	sd	s1,56(sp)
 662:	f44e                	sd	s3,40(sp)
 664:	f052                	sd	s4,32(sp)
 666:	ec56                	sd	s5,24(sp)
 668:	e85a                	sd	s6,16(sp)
 66a:	e45e                	sd	s7,8(sp)
 66c:	8aaa                	mv	s5,a0
 66e:	8bb2                	mv	s7,a2
 670:	00158493          	addi	s1,a1,1
  state = 0;
 674:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 676:	02500a13          	li	s4,37
 67a:	4b55                	li	s6,21
 67c:	a839                	j	69a <vprintf+0x4c>
        putc(fd, c);
 67e:	85ca                	mv	a1,s2
 680:	8556                	mv	a0,s5
 682:	00000097          	auipc	ra,0x0
 686:	f00080e7          	jalr	-256(ra) # 582 <putc>
 68a:	a019                	j	690 <vprintf+0x42>
    } else if(state == '%'){
 68c:	01498d63          	beq	s3,s4,6a6 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 690:	0485                	addi	s1,s1,1
 692:	fff4c903          	lbu	s2,-1(s1)
 696:	16090763          	beqz	s2,804 <vprintf+0x1b6>
    if(state == 0){
 69a:	fe0999e3          	bnez	s3,68c <vprintf+0x3e>
      if(c == '%'){
 69e:	ff4910e3          	bne	s2,s4,67e <vprintf+0x30>
        state = '%';
 6a2:	89d2                	mv	s3,s4
 6a4:	b7f5                	j	690 <vprintf+0x42>
      if(c == 'd'){
 6a6:	13490463          	beq	s2,s4,7ce <vprintf+0x180>
 6aa:	f9d9079b          	addiw	a5,s2,-99
 6ae:	0ff7f793          	zext.b	a5,a5
 6b2:	12fb6763          	bltu	s6,a5,7e0 <vprintf+0x192>
 6b6:	f9d9079b          	addiw	a5,s2,-99
 6ba:	0ff7f713          	zext.b	a4,a5
 6be:	12eb6163          	bltu	s6,a4,7e0 <vprintf+0x192>
 6c2:	00271793          	slli	a5,a4,0x2
 6c6:	00000717          	auipc	a4,0x0
 6ca:	39a70713          	addi	a4,a4,922 # a60 <malloc+0x160>
 6ce:	97ba                	add	a5,a5,a4
 6d0:	439c                	lw	a5,0(a5)
 6d2:	97ba                	add	a5,a5,a4
 6d4:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6d6:	008b8913          	addi	s2,s7,8
 6da:	4685                	li	a3,1
 6dc:	4629                	li	a2,10
 6de:	000ba583          	lw	a1,0(s7)
 6e2:	8556                	mv	a0,s5
 6e4:	00000097          	auipc	ra,0x0
 6e8:	ec0080e7          	jalr	-320(ra) # 5a4 <printint>
 6ec:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6ee:	4981                	li	s3,0
 6f0:	b745                	j	690 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6f2:	008b8913          	addi	s2,s7,8
 6f6:	4681                	li	a3,0
 6f8:	4629                	li	a2,10
 6fa:	000ba583          	lw	a1,0(s7)
 6fe:	8556                	mv	a0,s5
 700:	00000097          	auipc	ra,0x0
 704:	ea4080e7          	jalr	-348(ra) # 5a4 <printint>
 708:	8bca                	mv	s7,s2
      state = 0;
 70a:	4981                	li	s3,0
 70c:	b751                	j	690 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 70e:	008b8913          	addi	s2,s7,8
 712:	4681                	li	a3,0
 714:	4641                	li	a2,16
 716:	000ba583          	lw	a1,0(s7)
 71a:	8556                	mv	a0,s5
 71c:	00000097          	auipc	ra,0x0
 720:	e88080e7          	jalr	-376(ra) # 5a4 <printint>
 724:	8bca                	mv	s7,s2
      state = 0;
 726:	4981                	li	s3,0
 728:	b7a5                	j	690 <vprintf+0x42>
 72a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 72c:	008b8c13          	addi	s8,s7,8
 730:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 734:	03000593          	li	a1,48
 738:	8556                	mv	a0,s5
 73a:	00000097          	auipc	ra,0x0
 73e:	e48080e7          	jalr	-440(ra) # 582 <putc>
  putc(fd, 'x');
 742:	07800593          	li	a1,120
 746:	8556                	mv	a0,s5
 748:	00000097          	auipc	ra,0x0
 74c:	e3a080e7          	jalr	-454(ra) # 582 <putc>
 750:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 752:	00000b97          	auipc	s7,0x0
 756:	366b8b93          	addi	s7,s7,870 # ab8 <digits>
 75a:	03c9d793          	srli	a5,s3,0x3c
 75e:	97de                	add	a5,a5,s7
 760:	0007c583          	lbu	a1,0(a5)
 764:	8556                	mv	a0,s5
 766:	00000097          	auipc	ra,0x0
 76a:	e1c080e7          	jalr	-484(ra) # 582 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 76e:	0992                	slli	s3,s3,0x4
 770:	397d                	addiw	s2,s2,-1
 772:	fe0914e3          	bnez	s2,75a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 776:	8be2                	mv	s7,s8
      state = 0;
 778:	4981                	li	s3,0
 77a:	6c02                	ld	s8,0(sp)
 77c:	bf11                	j	690 <vprintf+0x42>
        s = va_arg(ap, char*);
 77e:	008b8993          	addi	s3,s7,8
 782:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 786:	02090163          	beqz	s2,7a8 <vprintf+0x15a>
        while(*s != 0){
 78a:	00094583          	lbu	a1,0(s2)
 78e:	c9a5                	beqz	a1,7fe <vprintf+0x1b0>
          putc(fd, *s);
 790:	8556                	mv	a0,s5
 792:	00000097          	auipc	ra,0x0
 796:	df0080e7          	jalr	-528(ra) # 582 <putc>
          s++;
 79a:	0905                	addi	s2,s2,1
        while(*s != 0){
 79c:	00094583          	lbu	a1,0(s2)
 7a0:	f9e5                	bnez	a1,790 <vprintf+0x142>
        s = va_arg(ap, char*);
 7a2:	8bce                	mv	s7,s3
      state = 0;
 7a4:	4981                	li	s3,0
 7a6:	b5ed                	j	690 <vprintf+0x42>
          s = "(null)";
 7a8:	00000917          	auipc	s2,0x0
 7ac:	2b090913          	addi	s2,s2,688 # a58 <malloc+0x158>
        while(*s != 0){
 7b0:	02800593          	li	a1,40
 7b4:	bff1                	j	790 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7b6:	008b8913          	addi	s2,s7,8
 7ba:	000bc583          	lbu	a1,0(s7)
 7be:	8556                	mv	a0,s5
 7c0:	00000097          	auipc	ra,0x0
 7c4:	dc2080e7          	jalr	-574(ra) # 582 <putc>
 7c8:	8bca                	mv	s7,s2
      state = 0;
 7ca:	4981                	li	s3,0
 7cc:	b5d1                	j	690 <vprintf+0x42>
        putc(fd, c);
 7ce:	02500593          	li	a1,37
 7d2:	8556                	mv	a0,s5
 7d4:	00000097          	auipc	ra,0x0
 7d8:	dae080e7          	jalr	-594(ra) # 582 <putc>
      state = 0;
 7dc:	4981                	li	s3,0
 7de:	bd4d                	j	690 <vprintf+0x42>
        putc(fd, '%');
 7e0:	02500593          	li	a1,37
 7e4:	8556                	mv	a0,s5
 7e6:	00000097          	auipc	ra,0x0
 7ea:	d9c080e7          	jalr	-612(ra) # 582 <putc>
        putc(fd, c);
 7ee:	85ca                	mv	a1,s2
 7f0:	8556                	mv	a0,s5
 7f2:	00000097          	auipc	ra,0x0
 7f6:	d90080e7          	jalr	-624(ra) # 582 <putc>
      state = 0;
 7fa:	4981                	li	s3,0
 7fc:	bd51                	j	690 <vprintf+0x42>
        s = va_arg(ap, char*);
 7fe:	8bce                	mv	s7,s3
      state = 0;
 800:	4981                	li	s3,0
 802:	b579                	j	690 <vprintf+0x42>
 804:	74e2                	ld	s1,56(sp)
 806:	79a2                	ld	s3,40(sp)
 808:	7a02                	ld	s4,32(sp)
 80a:	6ae2                	ld	s5,24(sp)
 80c:	6b42                	ld	s6,16(sp)
 80e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 810:	60a6                	ld	ra,72(sp)
 812:	6406                	ld	s0,64(sp)
 814:	7942                	ld	s2,48(sp)
 816:	6161                	addi	sp,sp,80
 818:	8082                	ret

000000000000081a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 81a:	715d                	addi	sp,sp,-80
 81c:	ec06                	sd	ra,24(sp)
 81e:	e822                	sd	s0,16(sp)
 820:	1000                	addi	s0,sp,32
 822:	e010                	sd	a2,0(s0)
 824:	e414                	sd	a3,8(s0)
 826:	e818                	sd	a4,16(s0)
 828:	ec1c                	sd	a5,24(s0)
 82a:	03043023          	sd	a6,32(s0)
 82e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 832:	8622                	mv	a2,s0
 834:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 838:	00000097          	auipc	ra,0x0
 83c:	e16080e7          	jalr	-490(ra) # 64e <vprintf>
}
 840:	60e2                	ld	ra,24(sp)
 842:	6442                	ld	s0,16(sp)
 844:	6161                	addi	sp,sp,80
 846:	8082                	ret

0000000000000848 <printf>:

void
printf(const char *fmt, ...)
{
 848:	711d                	addi	sp,sp,-96
 84a:	ec06                	sd	ra,24(sp)
 84c:	e822                	sd	s0,16(sp)
 84e:	1000                	addi	s0,sp,32
 850:	e40c                	sd	a1,8(s0)
 852:	e810                	sd	a2,16(s0)
 854:	ec14                	sd	a3,24(s0)
 856:	f018                	sd	a4,32(s0)
 858:	f41c                	sd	a5,40(s0)
 85a:	03043823          	sd	a6,48(s0)
 85e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 862:	00840613          	addi	a2,s0,8
 866:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 86a:	85aa                	mv	a1,a0
 86c:	4505                	li	a0,1
 86e:	00000097          	auipc	ra,0x0
 872:	de0080e7          	jalr	-544(ra) # 64e <vprintf>
}
 876:	60e2                	ld	ra,24(sp)
 878:	6442                	ld	s0,16(sp)
 87a:	6125                	addi	sp,sp,96
 87c:	8082                	ret

000000000000087e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 87e:	1141                	addi	sp,sp,-16
 880:	e422                	sd	s0,8(sp)
 882:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 884:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 888:	00000797          	auipc	a5,0x0
 88c:	6607b783          	ld	a5,1632(a5) # ee8 <freep>
 890:	a02d                	j	8ba <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 892:	4618                	lw	a4,8(a2)
 894:	9f2d                	addw	a4,a4,a1
 896:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 89a:	6398                	ld	a4,0(a5)
 89c:	6310                	ld	a2,0(a4)
 89e:	a83d                	j	8dc <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8a0:	ff852703          	lw	a4,-8(a0)
 8a4:	9f31                	addw	a4,a4,a2
 8a6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8a8:	ff053683          	ld	a3,-16(a0)
 8ac:	a091                	j	8f0 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ae:	6398                	ld	a4,0(a5)
 8b0:	00e7e463          	bltu	a5,a4,8b8 <free+0x3a>
 8b4:	00e6ea63          	bltu	a3,a4,8c8 <free+0x4a>
{
 8b8:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8ba:	fed7fae3          	bgeu	a5,a3,8ae <free+0x30>
 8be:	6398                	ld	a4,0(a5)
 8c0:	00e6e463          	bltu	a3,a4,8c8 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8c4:	fee7eae3          	bltu	a5,a4,8b8 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8c8:	ff852583          	lw	a1,-8(a0)
 8cc:	6390                	ld	a2,0(a5)
 8ce:	02059813          	slli	a6,a1,0x20
 8d2:	01c85713          	srli	a4,a6,0x1c
 8d6:	9736                	add	a4,a4,a3
 8d8:	fae60de3          	beq	a2,a4,892 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8dc:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8e0:	4790                	lw	a2,8(a5)
 8e2:	02061593          	slli	a1,a2,0x20
 8e6:	01c5d713          	srli	a4,a1,0x1c
 8ea:	973e                	add	a4,a4,a5
 8ec:	fae68ae3          	beq	a3,a4,8a0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 8f0:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8f2:	00000717          	auipc	a4,0x0
 8f6:	5ef73b23          	sd	a5,1526(a4) # ee8 <freep>
}
 8fa:	6422                	ld	s0,8(sp)
 8fc:	0141                	addi	sp,sp,16
 8fe:	8082                	ret

0000000000000900 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 900:	7139                	addi	sp,sp,-64
 902:	fc06                	sd	ra,56(sp)
 904:	f822                	sd	s0,48(sp)
 906:	f426                	sd	s1,40(sp)
 908:	ec4e                	sd	s3,24(sp)
 90a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 90c:	02051493          	slli	s1,a0,0x20
 910:	9081                	srli	s1,s1,0x20
 912:	04bd                	addi	s1,s1,15
 914:	8091                	srli	s1,s1,0x4
 916:	0014899b          	addiw	s3,s1,1
 91a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 91c:	00000517          	auipc	a0,0x0
 920:	5cc53503          	ld	a0,1484(a0) # ee8 <freep>
 924:	c915                	beqz	a0,958 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 926:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 928:	4798                	lw	a4,8(a5)
 92a:	08977f63          	bgeu	a4,s1,9c8 <malloc+0xc8>
 92e:	f04a                	sd	s2,32(sp)
 930:	e852                	sd	s4,16(sp)
 932:	e456                	sd	s5,8(sp)
 934:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 936:	8a4e                	mv	s4,s3
 938:	0009871b          	sext.w	a4,s3
 93c:	6685                	lui	a3,0x1
 93e:	00d77363          	bgeu	a4,a3,944 <malloc+0x44>
 942:	6a05                	lui	s4,0x1
 944:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 948:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 94c:	00000917          	auipc	s2,0x0
 950:	59c90913          	addi	s2,s2,1436 # ee8 <freep>
  if(p == (char*)-1)
 954:	5afd                	li	s5,-1
 956:	a099                	j	99c <malloc+0x9c>
 958:	f04a                	sd	s2,32(sp)
 95a:	e852                	sd	s4,16(sp)
 95c:	e456                	sd	s5,8(sp)
 95e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 960:	00000717          	auipc	a4,0x0
 964:	58870713          	addi	a4,a4,1416 # ee8 <freep>
 968:	00000797          	auipc	a5,0x0
 96c:	58878793          	addi	a5,a5,1416 # ef0 <base>
 970:	e31c                	sd	a5,0(a4)
 972:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 974:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 978:	bf7d                	j	936 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 97a:	6398                	ld	a4,0(a5)
 97c:	e118                	sd	a4,0(a0)
 97e:	a08d                	j	9e0 <malloc+0xe0>
  hp->s.size = nu;
 980:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 984:	0541                	addi	a0,a0,16
 986:	00000097          	auipc	ra,0x0
 98a:	ef8080e7          	jalr	-264(ra) # 87e <free>
  return freep;
 98e:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 992:	c13d                	beqz	a0,9f8 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 994:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 996:	4798                	lw	a4,8(a5)
 998:	02977463          	bgeu	a4,s1,9c0 <malloc+0xc0>
    if(p == freep)
 99c:	00093703          	ld	a4,0(s2)
 9a0:	853e                	mv	a0,a5
 9a2:	fef719e3          	bne	a4,a5,994 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9a6:	8552                	mv	a0,s4
 9a8:	00000097          	auipc	ra,0x0
 9ac:	b50080e7          	jalr	-1200(ra) # 4f8 <sbrk>
  if(p == (char*)-1)
 9b0:	fd5518e3          	bne	a0,s5,980 <malloc+0x80>
        return 0;
 9b4:	4501                	li	a0,0
 9b6:	7902                	ld	s2,32(sp)
 9b8:	6a42                	ld	s4,16(sp)
 9ba:	6aa2                	ld	s5,8(sp)
 9bc:	6b02                	ld	s6,0(sp)
 9be:	a03d                	j	9ec <malloc+0xec>
 9c0:	7902                	ld	s2,32(sp)
 9c2:	6a42                	ld	s4,16(sp)
 9c4:	6aa2                	ld	s5,8(sp)
 9c6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9c8:	fae489e3          	beq	s1,a4,97a <malloc+0x7a>
        p->s.size -= nunits;
 9cc:	4137073b          	subw	a4,a4,s3
 9d0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9d2:	02071693          	slli	a3,a4,0x20
 9d6:	01c6d713          	srli	a4,a3,0x1c
 9da:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9dc:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9e0:	00000717          	auipc	a4,0x0
 9e4:	50a73423          	sd	a0,1288(a4) # ee8 <freep>
      return (void*)(p + 1);
 9e8:	01078513          	addi	a0,a5,16
  }
}
 9ec:	70e2                	ld	ra,56(sp)
 9ee:	7442                	ld	s0,48(sp)
 9f0:	74a2                	ld	s1,40(sp)
 9f2:	69e2                	ld	s3,24(sp)
 9f4:	6121                	addi	sp,sp,64
 9f6:	8082                	ret
 9f8:	7902                	ld	s2,32(sp)
 9fa:	6a42                	ld	s4,16(sp)
 9fc:	6aa2                	ld	s5,8(sp)
 9fe:	6b02                	ld	s6,0(sp)
 a00:	b7f5                	j	9ec <malloc+0xec>
