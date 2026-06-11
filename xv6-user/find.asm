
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
  82:	9b258593          	addi	a1,a1,-1614 # a30 <malloc+0x108>
  86:	4509                	li	a0,2
  88:	00000097          	auipc	ra,0x0
  8c:	7ba080e7          	jalr	1978(ra) # 842 <fprintf>
        return;
  90:	bfd9                	j	66 <find+0x66>
        fprintf(2, "find: cannot stat %s\n", path);
  92:	864a                	mv	a2,s2
  94:	00001597          	auipc	a1,0x1
  98:	9bc58593          	addi	a1,a1,-1604 # a50 <malloc+0x128>
  9c:	4509                	li	a0,2
  9e:	00000097          	auipc	ra,0x0
  a2:	7a4080e7          	jalr	1956(ra) # 842 <fprintf>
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
  bc:	9b050513          	addi	a0,a0,-1616 # a68 <malloc+0x140>
  c0:	00000097          	auipc	ra,0x0
  c4:	7b0080e7          	jalr	1968(ra) # 870 <printf>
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
 110:	964a8a93          	addi	s5,s5,-1692 # a70 <malloc+0x148>
 114:	00001b97          	auipc	s7,0x1
 118:	964b8b93          	addi	s7,s7,-1692 # a78 <malloc+0x150>
    while (readdir(fd, &de) == 1) {   // 使用 dirent
 11c:	85ca                	mv	a1,s2
 11e:	8526                	mv	a0,s1
 120:	00000097          	auipc	ra,0x0
 124:	414080e7          	jalr	1044(ra) # 534 <readdir>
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
 186:	8e650513          	addi	a0,a0,-1818 # a68 <malloc+0x140>
 18a:	00000097          	auipc	ra,0x0
 18e:	6e6080e7          	jalr	1766(ra) # 870 <printf>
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

00000000000004ee <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4ee:	02100893          	li	a7,33
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4f8:	0ac00893          	li	a7,172
 ecall
 4fc:	00000073          	ecall
 ret
 500:	8082                	ret

0000000000000502 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 502:	1f800893          	li	a7,504
 ecall
 506:	00000073          	ecall
 ret
 50a:	8082                	ret

000000000000050c <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 50c:	1f900893          	li	a7,505
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 516:	1fa00893          	li	a7,506
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 520:	20000893          	li	a7,512
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <dev>:
.global dev
dev:
 li a7, SYS_dev
 52a:	20100893          	li	a7,513
 ecall
 52e:	00000073          	ecall
 ret
 532:	8082                	ret

0000000000000534 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 534:	20200893          	li	a7,514
 ecall
 538:	00000073          	ecall
 ret
 53c:	8082                	ret

000000000000053e <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 53e:	48c5                	li	a7,17
 ecall
 540:	00000073          	ecall
 ret
 544:	8082                	ret

0000000000000546 <remove>:
.global remove
remove:
 li a7, SYS_remove
 546:	1fd00893          	li	a7,509
 ecall
 54a:	00000073          	ecall
 ret
 54e:	8082                	ret

0000000000000550 <trace>:
.global trace
trace:
 li a7, SYS_trace
 550:	1fe00893          	li	a7,510
 ecall
 554:	00000073          	ecall
 ret
 558:	8082                	ret

000000000000055a <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 55a:	1ff00893          	li	a7,511
 ecall
 55e:	00000073          	ecall
 ret
 562:	8082                	ret

0000000000000564 <rename>:
.global rename
rename:
 li a7, SYS_rename
 564:	20300893          	li	a7,515
 ecall
 568:	00000073          	ecall
 ret
 56c:	8082                	ret

000000000000056e <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 56e:	0d200893          	li	a7,210
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <times>:
.global times
times:
 li a7, SYS_times
 578:	09900893          	li	a7,153
 ecall
 57c:	00000073          	ecall
 ret
 580:	8082                	ret

0000000000000582 <uname>:
.global uname
uname:
 li a7, SYS_uname
 582:	0a000893          	li	a7,160
 ecall
 586:	00000073          	ecall
 ret
 58a:	8082                	ret

000000000000058c <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 58c:	19000893          	li	a7,400
 ecall
 590:	00000073          	ecall
 ret
 594:	8082                	ret

0000000000000596 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 596:	19100893          	li	a7,401
 ecall
 59a:	00000073          	ecall
 ret
 59e:	8082                	ret

00000000000005a0 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 5a0:	19200893          	li	a7,402
 ecall
 5a4:	00000073          	ecall
 ret
 5a8:	8082                	ret

00000000000005aa <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5aa:	1101                	addi	sp,sp,-32
 5ac:	ec06                	sd	ra,24(sp)
 5ae:	e822                	sd	s0,16(sp)
 5b0:	1000                	addi	s0,sp,32
 5b2:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5b6:	4605                	li	a2,1
 5b8:	fef40593          	addi	a1,s0,-17
 5bc:	00000097          	auipc	ra,0x0
 5c0:	eda080e7          	jalr	-294(ra) # 496 <write>
}
 5c4:	60e2                	ld	ra,24(sp)
 5c6:	6442                	ld	s0,16(sp)
 5c8:	6105                	addi	sp,sp,32
 5ca:	8082                	ret

00000000000005cc <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 5cc:	7139                	addi	sp,sp,-64
 5ce:	fc06                	sd	ra,56(sp)
 5d0:	f822                	sd	s0,48(sp)
 5d2:	f426                	sd	s1,40(sp)
 5d4:	ec4e                	sd	s3,24(sp)
 5d6:	0080                	addi	s0,sp,64
 5d8:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5da:	c299                	beqz	a3,5e0 <printint+0x14>
 5dc:	0805c963          	bltz	a1,66e <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 5e0:	2581                	sext.w	a1,a1
  neg = 0;
 5e2:	4881                	li	a7,0
  }

  i = 0;
 5e4:	fc040993          	addi	s3,s0,-64
  neg = 0;
 5e8:	86ce                	mv	a3,s3
  i = 0;
 5ea:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 5ec:	2601                	sext.w	a2,a2
 5ee:	00000517          	auipc	a0,0x0
 5f2:	4f250513          	addi	a0,a0,1266 # ae0 <digits>
 5f6:	883a                	mv	a6,a4
 5f8:	2705                	addiw	a4,a4,1
 5fa:	02c5f7bb          	remuw	a5,a1,a2
 5fe:	1782                	slli	a5,a5,0x20
 600:	9381                	srli	a5,a5,0x20
 602:	97aa                	add	a5,a5,a0
 604:	0007c783          	lbu	a5,0(a5)
 608:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 60c:	0005879b          	sext.w	a5,a1
 610:	02c5d5bb          	divuw	a1,a1,a2
 614:	0685                	addi	a3,a3,1
 616:	fec7f0e3          	bgeu	a5,a2,5f6 <printint+0x2a>
  if(neg)
 61a:	00088c63          	beqz	a7,632 <printint+0x66>
    buf[i++] = '-';
 61e:	fd070793          	addi	a5,a4,-48
 622:	00878733          	add	a4,a5,s0
 626:	02d00793          	li	a5,45
 62a:	fef70823          	sb	a5,-16(a4)
 62e:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 632:	02e05863          	blez	a4,662 <printint+0x96>
 636:	f04a                	sd	s2,32(sp)
 638:	fc040913          	addi	s2,s0,-64
 63c:	993a                	add	s2,s2,a4
 63e:	19fd                	addi	s3,s3,-1
 640:	99ba                	add	s3,s3,a4
 642:	377d                	addiw	a4,a4,-1
 644:	1702                	slli	a4,a4,0x20
 646:	9301                	srli	a4,a4,0x20
 648:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 64c:	fff94583          	lbu	a1,-1(s2)
 650:	8526                	mv	a0,s1
 652:	00000097          	auipc	ra,0x0
 656:	f58080e7          	jalr	-168(ra) # 5aa <putc>
  while(--i >= 0)
 65a:	197d                	addi	s2,s2,-1
 65c:	ff3918e3          	bne	s2,s3,64c <printint+0x80>
 660:	7902                	ld	s2,32(sp)
}
 662:	70e2                	ld	ra,56(sp)
 664:	7442                	ld	s0,48(sp)
 666:	74a2                	ld	s1,40(sp)
 668:	69e2                	ld	s3,24(sp)
 66a:	6121                	addi	sp,sp,64
 66c:	8082                	ret
    x = -xx;
 66e:	40b005bb          	negw	a1,a1
    neg = 1;
 672:	4885                	li	a7,1
    x = -xx;
 674:	bf85                	j	5e4 <printint+0x18>

0000000000000676 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 676:	715d                	addi	sp,sp,-80
 678:	e486                	sd	ra,72(sp)
 67a:	e0a2                	sd	s0,64(sp)
 67c:	f84a                	sd	s2,48(sp)
 67e:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 680:	0005c903          	lbu	s2,0(a1)
 684:	1a090a63          	beqz	s2,838 <vprintf+0x1c2>
 688:	fc26                	sd	s1,56(sp)
 68a:	f44e                	sd	s3,40(sp)
 68c:	f052                	sd	s4,32(sp)
 68e:	ec56                	sd	s5,24(sp)
 690:	e85a                	sd	s6,16(sp)
 692:	e45e                	sd	s7,8(sp)
 694:	8aaa                	mv	s5,a0
 696:	8bb2                	mv	s7,a2
 698:	00158493          	addi	s1,a1,1
  state = 0;
 69c:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 69e:	02500a13          	li	s4,37
 6a2:	4b55                	li	s6,21
 6a4:	a839                	j	6c2 <vprintf+0x4c>
        putc(fd, c);
 6a6:	85ca                	mv	a1,s2
 6a8:	8556                	mv	a0,s5
 6aa:	00000097          	auipc	ra,0x0
 6ae:	f00080e7          	jalr	-256(ra) # 5aa <putc>
 6b2:	a019                	j	6b8 <vprintf+0x42>
    } else if(state == '%'){
 6b4:	01498d63          	beq	s3,s4,6ce <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6b8:	0485                	addi	s1,s1,1
 6ba:	fff4c903          	lbu	s2,-1(s1)
 6be:	16090763          	beqz	s2,82c <vprintf+0x1b6>
    if(state == 0){
 6c2:	fe0999e3          	bnez	s3,6b4 <vprintf+0x3e>
      if(c == '%'){
 6c6:	ff4910e3          	bne	s2,s4,6a6 <vprintf+0x30>
        state = '%';
 6ca:	89d2                	mv	s3,s4
 6cc:	b7f5                	j	6b8 <vprintf+0x42>
      if(c == 'd'){
 6ce:	13490463          	beq	s2,s4,7f6 <vprintf+0x180>
 6d2:	f9d9079b          	addiw	a5,s2,-99
 6d6:	0ff7f793          	zext.b	a5,a5
 6da:	12fb6763          	bltu	s6,a5,808 <vprintf+0x192>
 6de:	f9d9079b          	addiw	a5,s2,-99
 6e2:	0ff7f713          	zext.b	a4,a5
 6e6:	12eb6163          	bltu	s6,a4,808 <vprintf+0x192>
 6ea:	00271793          	slli	a5,a4,0x2
 6ee:	00000717          	auipc	a4,0x0
 6f2:	39a70713          	addi	a4,a4,922 # a88 <malloc+0x160>
 6f6:	97ba                	add	a5,a5,a4
 6f8:	439c                	lw	a5,0(a5)
 6fa:	97ba                	add	a5,a5,a4
 6fc:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6fe:	008b8913          	addi	s2,s7,8
 702:	4685                	li	a3,1
 704:	4629                	li	a2,10
 706:	000ba583          	lw	a1,0(s7)
 70a:	8556                	mv	a0,s5
 70c:	00000097          	auipc	ra,0x0
 710:	ec0080e7          	jalr	-320(ra) # 5cc <printint>
 714:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 716:	4981                	li	s3,0
 718:	b745                	j	6b8 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 71a:	008b8913          	addi	s2,s7,8
 71e:	4681                	li	a3,0
 720:	4629                	li	a2,10
 722:	000ba583          	lw	a1,0(s7)
 726:	8556                	mv	a0,s5
 728:	00000097          	auipc	ra,0x0
 72c:	ea4080e7          	jalr	-348(ra) # 5cc <printint>
 730:	8bca                	mv	s7,s2
      state = 0;
 732:	4981                	li	s3,0
 734:	b751                	j	6b8 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 736:	008b8913          	addi	s2,s7,8
 73a:	4681                	li	a3,0
 73c:	4641                	li	a2,16
 73e:	000ba583          	lw	a1,0(s7)
 742:	8556                	mv	a0,s5
 744:	00000097          	auipc	ra,0x0
 748:	e88080e7          	jalr	-376(ra) # 5cc <printint>
 74c:	8bca                	mv	s7,s2
      state = 0;
 74e:	4981                	li	s3,0
 750:	b7a5                	j	6b8 <vprintf+0x42>
 752:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 754:	008b8c13          	addi	s8,s7,8
 758:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 75c:	03000593          	li	a1,48
 760:	8556                	mv	a0,s5
 762:	00000097          	auipc	ra,0x0
 766:	e48080e7          	jalr	-440(ra) # 5aa <putc>
  putc(fd, 'x');
 76a:	07800593          	li	a1,120
 76e:	8556                	mv	a0,s5
 770:	00000097          	auipc	ra,0x0
 774:	e3a080e7          	jalr	-454(ra) # 5aa <putc>
 778:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 77a:	00000b97          	auipc	s7,0x0
 77e:	366b8b93          	addi	s7,s7,870 # ae0 <digits>
 782:	03c9d793          	srli	a5,s3,0x3c
 786:	97de                	add	a5,a5,s7
 788:	0007c583          	lbu	a1,0(a5)
 78c:	8556                	mv	a0,s5
 78e:	00000097          	auipc	ra,0x0
 792:	e1c080e7          	jalr	-484(ra) # 5aa <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 796:	0992                	slli	s3,s3,0x4
 798:	397d                	addiw	s2,s2,-1
 79a:	fe0914e3          	bnez	s2,782 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 79e:	8be2                	mv	s7,s8
      state = 0;
 7a0:	4981                	li	s3,0
 7a2:	6c02                	ld	s8,0(sp)
 7a4:	bf11                	j	6b8 <vprintf+0x42>
        s = va_arg(ap, char*);
 7a6:	008b8993          	addi	s3,s7,8
 7aa:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7ae:	02090163          	beqz	s2,7d0 <vprintf+0x15a>
        while(*s != 0){
 7b2:	00094583          	lbu	a1,0(s2)
 7b6:	c9a5                	beqz	a1,826 <vprintf+0x1b0>
          putc(fd, *s);
 7b8:	8556                	mv	a0,s5
 7ba:	00000097          	auipc	ra,0x0
 7be:	df0080e7          	jalr	-528(ra) # 5aa <putc>
          s++;
 7c2:	0905                	addi	s2,s2,1
        while(*s != 0){
 7c4:	00094583          	lbu	a1,0(s2)
 7c8:	f9e5                	bnez	a1,7b8 <vprintf+0x142>
        s = va_arg(ap, char*);
 7ca:	8bce                	mv	s7,s3
      state = 0;
 7cc:	4981                	li	s3,0
 7ce:	b5ed                	j	6b8 <vprintf+0x42>
          s = "(null)";
 7d0:	00000917          	auipc	s2,0x0
 7d4:	2b090913          	addi	s2,s2,688 # a80 <malloc+0x158>
        while(*s != 0){
 7d8:	02800593          	li	a1,40
 7dc:	bff1                	j	7b8 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 7de:	008b8913          	addi	s2,s7,8
 7e2:	000bc583          	lbu	a1,0(s7)
 7e6:	8556                	mv	a0,s5
 7e8:	00000097          	auipc	ra,0x0
 7ec:	dc2080e7          	jalr	-574(ra) # 5aa <putc>
 7f0:	8bca                	mv	s7,s2
      state = 0;
 7f2:	4981                	li	s3,0
 7f4:	b5d1                	j	6b8 <vprintf+0x42>
        putc(fd, c);
 7f6:	02500593          	li	a1,37
 7fa:	8556                	mv	a0,s5
 7fc:	00000097          	auipc	ra,0x0
 800:	dae080e7          	jalr	-594(ra) # 5aa <putc>
      state = 0;
 804:	4981                	li	s3,0
 806:	bd4d                	j	6b8 <vprintf+0x42>
        putc(fd, '%');
 808:	02500593          	li	a1,37
 80c:	8556                	mv	a0,s5
 80e:	00000097          	auipc	ra,0x0
 812:	d9c080e7          	jalr	-612(ra) # 5aa <putc>
        putc(fd, c);
 816:	85ca                	mv	a1,s2
 818:	8556                	mv	a0,s5
 81a:	00000097          	auipc	ra,0x0
 81e:	d90080e7          	jalr	-624(ra) # 5aa <putc>
      state = 0;
 822:	4981                	li	s3,0
 824:	bd51                	j	6b8 <vprintf+0x42>
        s = va_arg(ap, char*);
 826:	8bce                	mv	s7,s3
      state = 0;
 828:	4981                	li	s3,0
 82a:	b579                	j	6b8 <vprintf+0x42>
 82c:	74e2                	ld	s1,56(sp)
 82e:	79a2                	ld	s3,40(sp)
 830:	7a02                	ld	s4,32(sp)
 832:	6ae2                	ld	s5,24(sp)
 834:	6b42                	ld	s6,16(sp)
 836:	6ba2                	ld	s7,8(sp)
    }
  }
}
 838:	60a6                	ld	ra,72(sp)
 83a:	6406                	ld	s0,64(sp)
 83c:	7942                	ld	s2,48(sp)
 83e:	6161                	addi	sp,sp,80
 840:	8082                	ret

0000000000000842 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 842:	715d                	addi	sp,sp,-80
 844:	ec06                	sd	ra,24(sp)
 846:	e822                	sd	s0,16(sp)
 848:	1000                	addi	s0,sp,32
 84a:	e010                	sd	a2,0(s0)
 84c:	e414                	sd	a3,8(s0)
 84e:	e818                	sd	a4,16(s0)
 850:	ec1c                	sd	a5,24(s0)
 852:	03043023          	sd	a6,32(s0)
 856:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 85a:	8622                	mv	a2,s0
 85c:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 860:	00000097          	auipc	ra,0x0
 864:	e16080e7          	jalr	-490(ra) # 676 <vprintf>
}
 868:	60e2                	ld	ra,24(sp)
 86a:	6442                	ld	s0,16(sp)
 86c:	6161                	addi	sp,sp,80
 86e:	8082                	ret

0000000000000870 <printf>:

void
printf(const char *fmt, ...)
{
 870:	711d                	addi	sp,sp,-96
 872:	ec06                	sd	ra,24(sp)
 874:	e822                	sd	s0,16(sp)
 876:	1000                	addi	s0,sp,32
 878:	e40c                	sd	a1,8(s0)
 87a:	e810                	sd	a2,16(s0)
 87c:	ec14                	sd	a3,24(s0)
 87e:	f018                	sd	a4,32(s0)
 880:	f41c                	sd	a5,40(s0)
 882:	03043823          	sd	a6,48(s0)
 886:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 88a:	00840613          	addi	a2,s0,8
 88e:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 892:	85aa                	mv	a1,a0
 894:	4505                	li	a0,1
 896:	00000097          	auipc	ra,0x0
 89a:	de0080e7          	jalr	-544(ra) # 676 <vprintf>
}
 89e:	60e2                	ld	ra,24(sp)
 8a0:	6442                	ld	s0,16(sp)
 8a2:	6125                	addi	sp,sp,96
 8a4:	8082                	ret

00000000000008a6 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8a6:	1141                	addi	sp,sp,-16
 8a8:	e422                	sd	s0,8(sp)
 8aa:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8ac:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8b0:	00000797          	auipc	a5,0x0
 8b4:	6607b783          	ld	a5,1632(a5) # f10 <freep>
 8b8:	a02d                	j	8e2 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8ba:	4618                	lw	a4,8(a2)
 8bc:	9f2d                	addw	a4,a4,a1
 8be:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8c2:	6398                	ld	a4,0(a5)
 8c4:	6310                	ld	a2,0(a4)
 8c6:	a83d                	j	904 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8c8:	ff852703          	lw	a4,-8(a0)
 8cc:	9f31                	addw	a4,a4,a2
 8ce:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8d0:	ff053683          	ld	a3,-16(a0)
 8d4:	a091                	j	918 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8d6:	6398                	ld	a4,0(a5)
 8d8:	00e7e463          	bltu	a5,a4,8e0 <free+0x3a>
 8dc:	00e6ea63          	bltu	a3,a4,8f0 <free+0x4a>
{
 8e0:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8e2:	fed7fae3          	bgeu	a5,a3,8d6 <free+0x30>
 8e6:	6398                	ld	a4,0(a5)
 8e8:	00e6e463          	bltu	a3,a4,8f0 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ec:	fee7eae3          	bltu	a5,a4,8e0 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8f0:	ff852583          	lw	a1,-8(a0)
 8f4:	6390                	ld	a2,0(a5)
 8f6:	02059813          	slli	a6,a1,0x20
 8fa:	01c85713          	srli	a4,a6,0x1c
 8fe:	9736                	add	a4,a4,a3
 900:	fae60de3          	beq	a2,a4,8ba <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 904:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 908:	4790                	lw	a2,8(a5)
 90a:	02061593          	slli	a1,a2,0x20
 90e:	01c5d713          	srli	a4,a1,0x1c
 912:	973e                	add	a4,a4,a5
 914:	fae68ae3          	beq	a3,a4,8c8 <free+0x22>
    p->s.ptr = bp->s.ptr;
 918:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 91a:	00000717          	auipc	a4,0x0
 91e:	5ef73b23          	sd	a5,1526(a4) # f10 <freep>
}
 922:	6422                	ld	s0,8(sp)
 924:	0141                	addi	sp,sp,16
 926:	8082                	ret

0000000000000928 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 928:	7139                	addi	sp,sp,-64
 92a:	fc06                	sd	ra,56(sp)
 92c:	f822                	sd	s0,48(sp)
 92e:	f426                	sd	s1,40(sp)
 930:	ec4e                	sd	s3,24(sp)
 932:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 934:	02051493          	slli	s1,a0,0x20
 938:	9081                	srli	s1,s1,0x20
 93a:	04bd                	addi	s1,s1,15
 93c:	8091                	srli	s1,s1,0x4
 93e:	0014899b          	addiw	s3,s1,1
 942:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 944:	00000517          	auipc	a0,0x0
 948:	5cc53503          	ld	a0,1484(a0) # f10 <freep>
 94c:	c915                	beqz	a0,980 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 94e:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 950:	4798                	lw	a4,8(a5)
 952:	08977f63          	bgeu	a4,s1,9f0 <malloc+0xc8>
 956:	f04a                	sd	s2,32(sp)
 958:	e852                	sd	s4,16(sp)
 95a:	e456                	sd	s5,8(sp)
 95c:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 95e:	8a4e                	mv	s4,s3
 960:	0009871b          	sext.w	a4,s3
 964:	6685                	lui	a3,0x1
 966:	00d77363          	bgeu	a4,a3,96c <malloc+0x44>
 96a:	6a05                	lui	s4,0x1
 96c:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 970:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 974:	00000917          	auipc	s2,0x0
 978:	59c90913          	addi	s2,s2,1436 # f10 <freep>
  if(p == (char*)-1)
 97c:	5afd                	li	s5,-1
 97e:	a099                	j	9c4 <malloc+0x9c>
 980:	f04a                	sd	s2,32(sp)
 982:	e852                	sd	s4,16(sp)
 984:	e456                	sd	s5,8(sp)
 986:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 988:	00000717          	auipc	a4,0x0
 98c:	58870713          	addi	a4,a4,1416 # f10 <freep>
 990:	00000797          	auipc	a5,0x0
 994:	58878793          	addi	a5,a5,1416 # f18 <base>
 998:	e31c                	sd	a5,0(a4)
 99a:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 99c:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 9a0:	bf7d                	j	95e <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 9a2:	6398                	ld	a4,0(a5)
 9a4:	e118                	sd	a4,0(a0)
 9a6:	a08d                	j	a08 <malloc+0xe0>
  hp->s.size = nu;
 9a8:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9ac:	0541                	addi	a0,a0,16
 9ae:	00000097          	auipc	ra,0x0
 9b2:	ef8080e7          	jalr	-264(ra) # 8a6 <free>
  return freep;
 9b6:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9ba:	c13d                	beqz	a0,a20 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9bc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9be:	4798                	lw	a4,8(a5)
 9c0:	02977463          	bgeu	a4,s1,9e8 <malloc+0xc0>
    if(p == freep)
 9c4:	00093703          	ld	a4,0(s2)
 9c8:	853e                	mv	a0,a5
 9ca:	fef719e3          	bne	a4,a5,9bc <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 9ce:	8552                	mv	a0,s4
 9d0:	00000097          	auipc	ra,0x0
 9d4:	b32080e7          	jalr	-1230(ra) # 502 <sbrk>
  if(p == (char*)-1)
 9d8:	fd5518e3          	bne	a0,s5,9a8 <malloc+0x80>
        return 0;
 9dc:	4501                	li	a0,0
 9de:	7902                	ld	s2,32(sp)
 9e0:	6a42                	ld	s4,16(sp)
 9e2:	6aa2                	ld	s5,8(sp)
 9e4:	6b02                	ld	s6,0(sp)
 9e6:	a03d                	j	a14 <malloc+0xec>
 9e8:	7902                	ld	s2,32(sp)
 9ea:	6a42                	ld	s4,16(sp)
 9ec:	6aa2                	ld	s5,8(sp)
 9ee:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9f0:	fae489e3          	beq	s1,a4,9a2 <malloc+0x7a>
        p->s.size -= nunits;
 9f4:	4137073b          	subw	a4,a4,s3
 9f8:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9fa:	02071693          	slli	a3,a4,0x20
 9fe:	01c6d713          	srli	a4,a3,0x1c
 a02:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a04:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a08:	00000717          	auipc	a4,0x0
 a0c:	50a73423          	sd	a0,1288(a4) # f10 <freep>
      return (void*)(p + 1);
 a10:	01078513          	addi	a0,a5,16
  }
}
 a14:	70e2                	ld	ra,56(sp)
 a16:	7442                	ld	s0,48(sp)
 a18:	74a2                	ld	s1,40(sp)
 a1a:	69e2                	ld	s3,24(sp)
 a1c:	6121                	addi	sp,sp,64
 a1e:	8082                	ret
 a20:	7902                	ld	s2,32(sp)
 a22:	6a42                	ld	s4,16(sp)
 a24:	6aa2                	ld	s5,8(sp)
 a26:	6b02                	ld	s6,0(sp)
 a28:	b7f5                	j	a14 <malloc+0xec>
