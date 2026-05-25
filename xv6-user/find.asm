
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
  22:	4e2080e7          	jalr	1250(ra) # 500 <open>
  26:	04054b63          	bltz	a0,7c <find+0x7c>
  2a:	40913c23          	sd	s1,1048(sp)
  2e:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        return;
    }

    if (fstat(fd, &st) < 0) {   // 使用 stat 获取类型
  30:	bd040593          	addi	a1,s0,-1072
  34:	00000097          	auipc	ra,0x0
  38:	4d6080e7          	jalr	1238(ra) # 50a <fstat>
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
  52:	1f2080e7          	jalr	498(ra) # 240 <strcmp>
  56:	c125                	beqz	a0,b6 <find+0xb6>
            printf("%s\n", path);
        close(fd);
  58:	8526                	mv	a0,s1
  5a:	00000097          	auipc	ra,0x0
  5e:	488080e7          	jalr	1160(ra) # 4e2 <close>
        return;
  62:	41813483          	ld	s1,1048(sp)
            if (strcmp(de.filename, target) == 0)
                printf("%s\n", buf);
        }
    }
    close(fd);
}
  66:	42813083          	ld	ra,1064(sp)
  6a:	42013403          	ld	s0,1056(sp)
  6e:	41013903          	ld	s2,1040(sp)
  72:	40813983          	ld	s3,1032(sp)
  76:	43010113          	addi	sp,sp,1072
  7a:	8082                	ret
        fprintf(2, "find: cannot open %s\n", path);
  7c:	864a                	mv	a2,s2
  7e:	00001597          	auipc	a1,0x1
  82:	9f258593          	addi	a1,a1,-1550 # a70 <malloc+0x106>
  86:	4509                	li	a0,2
  88:	00000097          	auipc	ra,0x0
  8c:	7fc080e7          	jalr	2044(ra) # 884 <fprintf>
        return;
  90:	bfd9                	j	66 <find+0x66>
        fprintf(2, "find: cannot stat %s\n", path);
  92:	864a                	mv	a2,s2
  94:	00001597          	auipc	a1,0x1
  98:	9fc58593          	addi	a1,a1,-1540 # a90 <malloc+0x126>
  9c:	4509                	li	a0,2
  9e:	00000097          	auipc	ra,0x0
  a2:	7e6080e7          	jalr	2022(ra) # 884 <fprintf>
        close(fd);
  a6:	8526                	mv	a0,s1
  a8:	00000097          	auipc	ra,0x0
  ac:	43a080e7          	jalr	1082(ra) # 4e2 <close>
        return;
  b0:	41813483          	ld	s1,1048(sp)
  b4:	bf4d                	j	66 <find+0x66>
            printf("%s\n", path);
  b6:	85ca                	mv	a1,s2
  b8:	00001517          	auipc	a0,0x1
  bc:	9f050513          	addi	a0,a0,-1552 # aa8 <malloc+0x13e>
  c0:	00000097          	auipc	ra,0x0
  c4:	7f2080e7          	jalr	2034(ra) # 8b2 <printf>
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
  e6:	114080e7          	jalr	276(ra) # 1f6 <strcpy>
    p = buf + strlen(buf);
  ea:	854a                	mv	a0,s2
  ec:	00000097          	auipc	ra,0x0
  f0:	180080e7          	jalr	384(ra) # 26c <strlen>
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
 110:	9a4a8a93          	addi	s5,s5,-1628 # ab0 <malloc+0x146>
 114:	00001b97          	auipc	s7,0x1
 118:	9a4b8b93          	addi	s7,s7,-1628 # ab8 <malloc+0x14e>
    while (readdir(fd, &de) == 1) {   // 使用 dirent
 11c:	85ca                	mv	a1,s2
 11e:	8526                	mv	a0,s1
 120:	00000097          	auipc	ra,0x0
 124:	456080e7          	jalr	1110(ra) # 576 <readdir>
 128:	07451663          	bne	a0,s4,194 <find+0x194>
        if (strcmp(de.filename, ".") == 0 || strcmp(de.filename, "..") == 0)
 12c:	85d6                	mv	a1,s5
 12e:	854a                	mv	a0,s2
 130:	00000097          	auipc	ra,0x0
 134:	110080e7          	jalr	272(ra) # 240 <strcmp>
 138:	d175                	beqz	a0,11c <find+0x11c>
 13a:	85de                	mv	a1,s7
 13c:	854a                	mv	a0,s2
 13e:	00000097          	auipc	ra,0x0
 142:	102080e7          	jalr	258(ra) # 240 <strcmp>
 146:	d979                	beqz	a0,11c <find+0x11c>
        strcpy(p, de.filename);   // 文件名在 de.filename 中
 148:	c4840593          	addi	a1,s0,-952
 14c:	855a                	mv	a0,s6
 14e:	00000097          	auipc	ra,0x0
 152:	0a8080e7          	jalr	168(ra) # 1f6 <strcpy>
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
 178:	0cc080e7          	jalr	204(ra) # 240 <strcmp>
 17c:	f145                	bnez	a0,11c <find+0x11c>
                printf("%s\n", buf);
 17e:	db040593          	addi	a1,s0,-592
 182:	00001517          	auipc	a0,0x1
 186:	92650513          	addi	a0,a0,-1754 # aa8 <malloc+0x13e>
 18a:	00000097          	auipc	ra,0x0
 18e:	728080e7          	jalr	1832(ra) # 8b2 <printf>
 192:	b769                	j	11c <find+0x11c>
    close(fd);
 194:	8526                	mv	a0,s1
 196:	00000097          	auipc	ra,0x0
 19a:	34c080e7          	jalr	844(ra) # 4e2 <close>
 19e:	41813483          	ld	s1,1048(sp)
 1a2:	40013a03          	ld	s4,1024(sp)
 1a6:	3f813a83          	ld	s5,1016(sp)
 1aa:	3f013b03          	ld	s6,1008(sp)
 1ae:	3e813b83          	ld	s7,1000(sp)
 1b2:	bd55                	j	66 <find+0x66>

00000000000001b4 <main>:

int
  main(int argc, char *argv[])
  {
 1b4:	1141                	addi	sp,sp,-16
 1b6:	e406                	sd	ra,8(sp)
 1b8:	e022                	sd	s0,0(sp)
 1ba:	0800                	addi	s0,sp,16
      if (argc != 3) {
 1bc:	470d                	li	a4,3
 1be:	02e50063          	beq	a0,a4,1de <main+0x2a>
          fprintf(2, "usage: find path target\n");
 1c2:	00001597          	auipc	a1,0x1
 1c6:	8fe58593          	addi	a1,a1,-1794 # ac0 <malloc+0x156>
 1ca:	4509                	li	a0,2
 1cc:	00000097          	auipc	ra,0x0
 1d0:	6b8080e7          	jalr	1720(ra) # 884 <fprintf>
          exit(1);
 1d4:	4505                	li	a0,1
 1d6:	00000097          	auipc	ra,0x0
 1da:	2da080e7          	jalr	730(ra) # 4b0 <exit>
 1de:	87ae                	mv	a5,a1
      }
      find(argv[1], argv[2]);
 1e0:	698c                	ld	a1,16(a1)
 1e2:	6788                	ld	a0,8(a5)
 1e4:	00000097          	auipc	ra,0x0
 1e8:	e1c080e7          	jalr	-484(ra) # 0 <find>
      exit(0);
 1ec:	4501                	li	a0,0
 1ee:	00000097          	auipc	ra,0x0
 1f2:	2c2080e7          	jalr	706(ra) # 4b0 <exit>

00000000000001f6 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 1f6:	1141                	addi	sp,sp,-16
 1f8:	e422                	sd	s0,8(sp)
 1fa:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1fc:	87aa                	mv	a5,a0
 1fe:	0585                	addi	a1,a1,1
 200:	0785                	addi	a5,a5,1
 202:	fff5c703          	lbu	a4,-1(a1)
 206:	fee78fa3          	sb	a4,-1(a5)
 20a:	fb75                	bnez	a4,1fe <strcpy+0x8>
    ;
  return os;
}
 20c:	6422                	ld	s0,8(sp)
 20e:	0141                	addi	sp,sp,16
 210:	8082                	ret

0000000000000212 <strcat>:

char*
strcat(char *s, const char *t)
{
 212:	1141                	addi	sp,sp,-16
 214:	e422                	sd	s0,8(sp)
 216:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 218:	00054783          	lbu	a5,0(a0)
 21c:	c385                	beqz	a5,23c <strcat+0x2a>
 21e:	87aa                	mv	a5,a0
    s++;
 220:	0785                	addi	a5,a5,1
  while(*s)
 222:	0007c703          	lbu	a4,0(a5)
 226:	ff6d                	bnez	a4,220 <strcat+0xe>
  while((*s++ = *t++))
 228:	0585                	addi	a1,a1,1
 22a:	0785                	addi	a5,a5,1
 22c:	fff5c703          	lbu	a4,-1(a1)
 230:	fee78fa3          	sb	a4,-1(a5)
 234:	fb75                	bnez	a4,228 <strcat+0x16>
    ;
  return os;
}
 236:	6422                	ld	s0,8(sp)
 238:	0141                	addi	sp,sp,16
 23a:	8082                	ret
  while(*s)
 23c:	87aa                	mv	a5,a0
 23e:	b7ed                	j	228 <strcat+0x16>

0000000000000240 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 240:	1141                	addi	sp,sp,-16
 242:	e422                	sd	s0,8(sp)
 244:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 246:	00054783          	lbu	a5,0(a0)
 24a:	cb91                	beqz	a5,25e <strcmp+0x1e>
 24c:	0005c703          	lbu	a4,0(a1)
 250:	00f71763          	bne	a4,a5,25e <strcmp+0x1e>
    p++, q++;
 254:	0505                	addi	a0,a0,1
 256:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 258:	00054783          	lbu	a5,0(a0)
 25c:	fbe5                	bnez	a5,24c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 25e:	0005c503          	lbu	a0,0(a1)
}
 262:	40a7853b          	subw	a0,a5,a0
 266:	6422                	ld	s0,8(sp)
 268:	0141                	addi	sp,sp,16
 26a:	8082                	ret

000000000000026c <strlen>:

uint
strlen(const char *s)
{
 26c:	1141                	addi	sp,sp,-16
 26e:	e422                	sd	s0,8(sp)
 270:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 272:	00054783          	lbu	a5,0(a0)
 276:	cf91                	beqz	a5,292 <strlen+0x26>
 278:	0505                	addi	a0,a0,1
 27a:	87aa                	mv	a5,a0
 27c:	86be                	mv	a3,a5
 27e:	0785                	addi	a5,a5,1
 280:	fff7c703          	lbu	a4,-1(a5)
 284:	ff65                	bnez	a4,27c <strlen+0x10>
 286:	40a6853b          	subw	a0,a3,a0
 28a:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 28c:	6422                	ld	s0,8(sp)
 28e:	0141                	addi	sp,sp,16
 290:	8082                	ret
  for(n = 0; s[n]; n++)
 292:	4501                	li	a0,0
 294:	bfe5                	j	28c <strlen+0x20>

0000000000000296 <memset>:

void*
memset(void *dst, int c, uint n)
{
 296:	1141                	addi	sp,sp,-16
 298:	e422                	sd	s0,8(sp)
 29a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 29c:	ca19                	beqz	a2,2b2 <memset+0x1c>
 29e:	87aa                	mv	a5,a0
 2a0:	1602                	slli	a2,a2,0x20
 2a2:	9201                	srli	a2,a2,0x20
 2a4:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2a8:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2ac:	0785                	addi	a5,a5,1
 2ae:	fee79de3          	bne	a5,a4,2a8 <memset+0x12>
  }
  return dst;
}
 2b2:	6422                	ld	s0,8(sp)
 2b4:	0141                	addi	sp,sp,16
 2b6:	8082                	ret

00000000000002b8 <strchr>:

char*
strchr(const char *s, char c)
{
 2b8:	1141                	addi	sp,sp,-16
 2ba:	e422                	sd	s0,8(sp)
 2bc:	0800                	addi	s0,sp,16
  for(; *s; s++)
 2be:	00054783          	lbu	a5,0(a0)
 2c2:	cb99                	beqz	a5,2d8 <strchr+0x20>
    if(*s == c)
 2c4:	00f58763          	beq	a1,a5,2d2 <strchr+0x1a>
  for(; *s; s++)
 2c8:	0505                	addi	a0,a0,1
 2ca:	00054783          	lbu	a5,0(a0)
 2ce:	fbfd                	bnez	a5,2c4 <strchr+0xc>
      return (char*)s;
  return 0;
 2d0:	4501                	li	a0,0
}
 2d2:	6422                	ld	s0,8(sp)
 2d4:	0141                	addi	sp,sp,16
 2d6:	8082                	ret
  return 0;
 2d8:	4501                	li	a0,0
 2da:	bfe5                	j	2d2 <strchr+0x1a>

00000000000002dc <gets>:

char*
gets(char *buf, int max)
{
 2dc:	711d                	addi	sp,sp,-96
 2de:	ec86                	sd	ra,88(sp)
 2e0:	e8a2                	sd	s0,80(sp)
 2e2:	e4a6                	sd	s1,72(sp)
 2e4:	e0ca                	sd	s2,64(sp)
 2e6:	fc4e                	sd	s3,56(sp)
 2e8:	f852                	sd	s4,48(sp)
 2ea:	f456                	sd	s5,40(sp)
 2ec:	f05a                	sd	s6,32(sp)
 2ee:	ec5e                	sd	s7,24(sp)
 2f0:	e862                	sd	s8,16(sp)
 2f2:	1080                	addi	s0,sp,96
 2f4:	8baa                	mv	s7,a0
 2f6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 2f8:	892a                	mv	s2,a0
 2fa:	4481                	li	s1,0
    cc = read(0, &c, 1);
 2fc:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 300:	4b29                	li	s6,10
 302:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 304:	89a6                	mv	s3,s1
 306:	2485                	addiw	s1,s1,1
 308:	0344d763          	bge	s1,s4,336 <gets+0x5a>
    cc = read(0, &c, 1);
 30c:	4605                	li	a2,1
 30e:	85d6                	mv	a1,s5
 310:	4501                	li	a0,0
 312:	00000097          	auipc	ra,0x0
 316:	1bc080e7          	jalr	444(ra) # 4ce <read>
    if(cc < 1)
 31a:	00a05e63          	blez	a0,336 <gets+0x5a>
    buf[i++] = c;
 31e:	faf44783          	lbu	a5,-81(s0)
 322:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 326:	01678763          	beq	a5,s6,334 <gets+0x58>
 32a:	0905                	addi	s2,s2,1
 32c:	fd879ce3          	bne	a5,s8,304 <gets+0x28>
    buf[i++] = c;
 330:	89a6                	mv	s3,s1
 332:	a011                	j	336 <gets+0x5a>
 334:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 336:	99de                	add	s3,s3,s7
 338:	00098023          	sb	zero,0(s3)
  return buf;
}
 33c:	855e                	mv	a0,s7
 33e:	60e6                	ld	ra,88(sp)
 340:	6446                	ld	s0,80(sp)
 342:	64a6                	ld	s1,72(sp)
 344:	6906                	ld	s2,64(sp)
 346:	79e2                	ld	s3,56(sp)
 348:	7a42                	ld	s4,48(sp)
 34a:	7aa2                	ld	s5,40(sp)
 34c:	7b02                	ld	s6,32(sp)
 34e:	6be2                	ld	s7,24(sp)
 350:	6c42                	ld	s8,16(sp)
 352:	6125                	addi	sp,sp,96
 354:	8082                	ret

0000000000000356 <stat>:

int
stat(const char *n, struct stat *st)
{
 356:	1101                	addi	sp,sp,-32
 358:	ec06                	sd	ra,24(sp)
 35a:	e822                	sd	s0,16(sp)
 35c:	e04a                	sd	s2,0(sp)
 35e:	1000                	addi	s0,sp,32
 360:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 362:	4581                	li	a1,0
 364:	00000097          	auipc	ra,0x0
 368:	19c080e7          	jalr	412(ra) # 500 <open>
  if(fd < 0)
 36c:	02054663          	bltz	a0,398 <stat+0x42>
 370:	e426                	sd	s1,8(sp)
 372:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 374:	85ca                	mv	a1,s2
 376:	00000097          	auipc	ra,0x0
 37a:	194080e7          	jalr	404(ra) # 50a <fstat>
 37e:	892a                	mv	s2,a0
  close(fd);
 380:	8526                	mv	a0,s1
 382:	00000097          	auipc	ra,0x0
 386:	160080e7          	jalr	352(ra) # 4e2 <close>
  return r;
 38a:	64a2                	ld	s1,8(sp)
}
 38c:	854a                	mv	a0,s2
 38e:	60e2                	ld	ra,24(sp)
 390:	6442                	ld	s0,16(sp)
 392:	6902                	ld	s2,0(sp)
 394:	6105                	addi	sp,sp,32
 396:	8082                	ret
    return -1;
 398:	597d                	li	s2,-1
 39a:	bfcd                	j	38c <stat+0x36>

000000000000039c <atoi>:

int
atoi(const char *s)
{
 39c:	1141                	addi	sp,sp,-16
 39e:	e422                	sd	s0,8(sp)
 3a0:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 3a2:	00054703          	lbu	a4,0(a0)
 3a6:	02d00793          	li	a5,45
  int neg = 1;
 3aa:	4585                	li	a1,1
  if (*s == '-') {
 3ac:	04f70363          	beq	a4,a5,3f2 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 3b0:	00054703          	lbu	a4,0(a0)
 3b4:	fd07079b          	addiw	a5,a4,-48
 3b8:	0ff7f793          	zext.b	a5,a5
 3bc:	46a5                	li	a3,9
 3be:	02f6ed63          	bltu	a3,a5,3f8 <atoi+0x5c>
  n = 0;
 3c2:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 3c4:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 3c6:	0505                	addi	a0,a0,1
 3c8:	0026979b          	slliw	a5,a3,0x2
 3cc:	9fb5                	addw	a5,a5,a3
 3ce:	0017979b          	slliw	a5,a5,0x1
 3d2:	9fb9                	addw	a5,a5,a4
 3d4:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 3d8:	00054703          	lbu	a4,0(a0)
 3dc:	fd07079b          	addiw	a5,a4,-48
 3e0:	0ff7f793          	zext.b	a5,a5
 3e4:	fef671e3          	bgeu	a2,a5,3c6 <atoi+0x2a>
  return n * neg;
}
 3e8:	02d5853b          	mulw	a0,a1,a3
 3ec:	6422                	ld	s0,8(sp)
 3ee:	0141                	addi	sp,sp,16
 3f0:	8082                	ret
    s++;
 3f2:	0505                	addi	a0,a0,1
    neg = -1;
 3f4:	55fd                	li	a1,-1
 3f6:	bf6d                	j	3b0 <atoi+0x14>
  n = 0;
 3f8:	4681                	li	a3,0
 3fa:	b7fd                	j	3e8 <atoi+0x4c>

00000000000003fc <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3fc:	1141                	addi	sp,sp,-16
 3fe:	e422                	sd	s0,8(sp)
 400:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 402:	02b57463          	bgeu	a0,a1,42a <memmove+0x2e>
    while(n-- > 0)
 406:	00c05f63          	blez	a2,424 <memmove+0x28>
 40a:	1602                	slli	a2,a2,0x20
 40c:	9201                	srli	a2,a2,0x20
 40e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 412:	872a                	mv	a4,a0
      *dst++ = *src++;
 414:	0585                	addi	a1,a1,1
 416:	0705                	addi	a4,a4,1
 418:	fff5c683          	lbu	a3,-1(a1)
 41c:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 420:	fef71ae3          	bne	a4,a5,414 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 424:	6422                	ld	s0,8(sp)
 426:	0141                	addi	sp,sp,16
 428:	8082                	ret
    dst += n;
 42a:	00c50733          	add	a4,a0,a2
    src += n;
 42e:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 430:	fec05ae3          	blez	a2,424 <memmove+0x28>
 434:	fff6079b          	addiw	a5,a2,-1
 438:	1782                	slli	a5,a5,0x20
 43a:	9381                	srli	a5,a5,0x20
 43c:	fff7c793          	not	a5,a5
 440:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 442:	15fd                	addi	a1,a1,-1
 444:	177d                	addi	a4,a4,-1
 446:	0005c683          	lbu	a3,0(a1)
 44a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 44e:	fee79ae3          	bne	a5,a4,442 <memmove+0x46>
 452:	bfc9                	j	424 <memmove+0x28>

0000000000000454 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 454:	1141                	addi	sp,sp,-16
 456:	e422                	sd	s0,8(sp)
 458:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 45a:	ca05                	beqz	a2,48a <memcmp+0x36>
 45c:	fff6069b          	addiw	a3,a2,-1
 460:	1682                	slli	a3,a3,0x20
 462:	9281                	srli	a3,a3,0x20
 464:	0685                	addi	a3,a3,1
 466:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 468:	00054783          	lbu	a5,0(a0)
 46c:	0005c703          	lbu	a4,0(a1)
 470:	00e79863          	bne	a5,a4,480 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 474:	0505                	addi	a0,a0,1
    p2++;
 476:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 478:	fed518e3          	bne	a0,a3,468 <memcmp+0x14>
  }
  return 0;
 47c:	4501                	li	a0,0
 47e:	a019                	j	484 <memcmp+0x30>
      return *p1 - *p2;
 480:	40e7853b          	subw	a0,a5,a4
}
 484:	6422                	ld	s0,8(sp)
 486:	0141                	addi	sp,sp,16
 488:	8082                	ret
  return 0;
 48a:	4501                	li	a0,0
 48c:	bfe5                	j	484 <memcmp+0x30>

000000000000048e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 48e:	1141                	addi	sp,sp,-16
 490:	e406                	sd	ra,8(sp)
 492:	e022                	sd	s0,0(sp)
 494:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 496:	00000097          	auipc	ra,0x0
 49a:	f66080e7          	jalr	-154(ra) # 3fc <memmove>
}
 49e:	60a2                	ld	ra,8(sp)
 4a0:	6402                	ld	s0,0(sp)
 4a2:	0141                	addi	sp,sp,16
 4a4:	8082                	ret

00000000000004a6 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 4a6:	1f500893          	li	a7,501
 ecall
 4aa:	00000073          	ecall
 ret
 4ae:	8082                	ret

00000000000004b0 <exit>:
.global exit
exit:
 li a7, SYS_exit
 4b0:	05d00893          	li	a7,93
 ecall
 4b4:	00000073          	ecall
 ret
 4b8:	8082                	ret

00000000000004ba <wait>:
.global wait
wait:
 li a7, SYS_wait
 4ba:	1f600893          	li	a7,502
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 4c4:	03b00893          	li	a7,59
 ecall
 4c8:	00000073          	ecall
 ret
 4cc:	8082                	ret

00000000000004ce <read>:
.global read
read:
 li a7, SYS_read
 4ce:	03f00893          	li	a7,63
 ecall
 4d2:	00000073          	ecall
 ret
 4d6:	8082                	ret

00000000000004d8 <write>:
.global write
write:
 li a7, SYS_write
 4d8:	04000893          	li	a7,64
 ecall
 4dc:	00000073          	ecall
 ret
 4e0:	8082                	ret

00000000000004e2 <close>:
.global close
close:
 li a7, SYS_close
 4e2:	03900893          	li	a7,57
 ecall
 4e6:	00000073          	ecall
 ret
 4ea:	8082                	ret

00000000000004ec <kill>:
.global kill
kill:
 li a7, SYS_kill
 4ec:	1f700893          	li	a7,503
 ecall
 4f0:	00000073          	ecall
 ret
 4f4:	8082                	ret

00000000000004f6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4f6:	0dd00893          	li	a7,221
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <open>:
.global open
open:
 li a7, SYS_open
 500:	1fb00893          	li	a7,507
 ecall
 504:	00000073          	ecall
 ret
 508:	8082                	ret

000000000000050a <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 50a:	05000893          	li	a7,80
 ecall
 50e:	00000073          	ecall
 ret
 512:	8082                	ret

0000000000000514 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 514:	1fc00893          	li	a7,508
 ecall
 518:	00000073          	ecall
 ret
 51c:	8082                	ret

000000000000051e <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 51e:	03100893          	li	a7,49
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <dup>:
.global dup
dup:
 li a7, SYS_dup
 528:	48dd                	li	a7,23
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 530:	02100893          	li	a7,33
 ecall
 534:	00000073          	ecall
 ret
 538:	8082                	ret

000000000000053a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 53a:	0ac00893          	li	a7,172
 ecall
 53e:	00000073          	ecall
 ret
 542:	8082                	ret

0000000000000544 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 544:	1f800893          	li	a7,504
 ecall
 548:	00000073          	ecall
 ret
 54c:	8082                	ret

000000000000054e <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 54e:	1f900893          	li	a7,505
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 558:	1fa00893          	li	a7,506
 ecall
 55c:	00000073          	ecall
 ret
 560:	8082                	ret

0000000000000562 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 562:	20000893          	li	a7,512
 ecall
 566:	00000073          	ecall
 ret
 56a:	8082                	ret

000000000000056c <dev>:
.global dev
dev:
 li a7, SYS_dev
 56c:	20100893          	li	a7,513
 ecall
 570:	00000073          	ecall
 ret
 574:	8082                	ret

0000000000000576 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 576:	20200893          	li	a7,514
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 580:	48c5                	li	a7,17
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <remove>:
.global remove
remove:
 li a7, SYS_remove
 588:	1fd00893          	li	a7,509
 ecall
 58c:	00000073          	ecall
 ret
 590:	8082                	ret

0000000000000592 <trace>:
.global trace
trace:
 li a7, SYS_trace
 592:	1fe00893          	li	a7,510
 ecall
 596:	00000073          	ecall
 ret
 59a:	8082                	ret

000000000000059c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 59c:	1ff00893          	li	a7,511
 ecall
 5a0:	00000073          	ecall
 ret
 5a4:	8082                	ret

00000000000005a6 <rename>:
.global rename
rename:
 li a7, SYS_rename
 5a6:	20300893          	li	a7,515
 ecall
 5aa:	00000073          	ecall
 ret
 5ae:	8082                	ret

00000000000005b0 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 5b0:	0d200893          	li	a7,210
 ecall
 5b4:	00000073          	ecall
 ret
 5b8:	8082                	ret

00000000000005ba <times>:
.global times
times:
 li a7, SYS_times
 5ba:	09900893          	li	a7,153
 ecall
 5be:	00000073          	ecall
 ret
 5c2:	8082                	ret

00000000000005c4 <uname>:
.global uname
uname:
 li a7, SYS_uname
 5c4:	0a000893          	li	a7,160
 ecall
 5c8:	00000073          	ecall
 ret
 5cc:	8082                	ret

00000000000005ce <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 5ce:	19000893          	li	a7,400
 ecall
 5d2:	00000073          	ecall
 ret
 5d6:	8082                	ret

00000000000005d8 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 5d8:	19100893          	li	a7,401
 ecall
 5dc:	00000073          	ecall
 ret
 5e0:	8082                	ret

00000000000005e2 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 5e2:	19200893          	li	a7,402
 ecall
 5e6:	00000073          	ecall
 ret
 5ea:	8082                	ret

00000000000005ec <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5ec:	1101                	addi	sp,sp,-32
 5ee:	ec06                	sd	ra,24(sp)
 5f0:	e822                	sd	s0,16(sp)
 5f2:	1000                	addi	s0,sp,32
 5f4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5f8:	4605                	li	a2,1
 5fa:	fef40593          	addi	a1,s0,-17
 5fe:	00000097          	auipc	ra,0x0
 602:	eda080e7          	jalr	-294(ra) # 4d8 <write>
}
 606:	60e2                	ld	ra,24(sp)
 608:	6442                	ld	s0,16(sp)
 60a:	6105                	addi	sp,sp,32
 60c:	8082                	ret

000000000000060e <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 60e:	7139                	addi	sp,sp,-64
 610:	fc06                	sd	ra,56(sp)
 612:	f822                	sd	s0,48(sp)
 614:	f426                	sd	s1,40(sp)
 616:	ec4e                	sd	s3,24(sp)
 618:	0080                	addi	s0,sp,64
 61a:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 61c:	c299                	beqz	a3,622 <printint+0x14>
 61e:	0805c963          	bltz	a1,6b0 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 622:	2581                	sext.w	a1,a1
  neg = 0;
 624:	4881                	li	a7,0
  }

  i = 0;
 626:	fc040993          	addi	s3,s0,-64
  neg = 0;
 62a:	86ce                	mv	a3,s3
  i = 0;
 62c:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 62e:	2601                	sext.w	a2,a2
 630:	00000517          	auipc	a0,0x0
 634:	51050513          	addi	a0,a0,1296 # b40 <digits>
 638:	883a                	mv	a6,a4
 63a:	2705                	addiw	a4,a4,1
 63c:	02c5f7bb          	remuw	a5,a1,a2
 640:	1782                	slli	a5,a5,0x20
 642:	9381                	srli	a5,a5,0x20
 644:	97aa                	add	a5,a5,a0
 646:	0007c783          	lbu	a5,0(a5)
 64a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 64e:	0005879b          	sext.w	a5,a1
 652:	02c5d5bb          	divuw	a1,a1,a2
 656:	0685                	addi	a3,a3,1
 658:	fec7f0e3          	bgeu	a5,a2,638 <printint+0x2a>
  if(neg)
 65c:	00088c63          	beqz	a7,674 <printint+0x66>
    buf[i++] = '-';
 660:	fd070793          	addi	a5,a4,-48
 664:	00878733          	add	a4,a5,s0
 668:	02d00793          	li	a5,45
 66c:	fef70823          	sb	a5,-16(a4)
 670:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 674:	02e05863          	blez	a4,6a4 <printint+0x96>
 678:	f04a                	sd	s2,32(sp)
 67a:	fc040913          	addi	s2,s0,-64
 67e:	993a                	add	s2,s2,a4
 680:	19fd                	addi	s3,s3,-1
 682:	99ba                	add	s3,s3,a4
 684:	377d                	addiw	a4,a4,-1
 686:	1702                	slli	a4,a4,0x20
 688:	9301                	srli	a4,a4,0x20
 68a:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 68e:	fff94583          	lbu	a1,-1(s2)
 692:	8526                	mv	a0,s1
 694:	00000097          	auipc	ra,0x0
 698:	f58080e7          	jalr	-168(ra) # 5ec <putc>
  while(--i >= 0)
 69c:	197d                	addi	s2,s2,-1
 69e:	ff3918e3          	bne	s2,s3,68e <printint+0x80>
 6a2:	7902                	ld	s2,32(sp)
}
 6a4:	70e2                	ld	ra,56(sp)
 6a6:	7442                	ld	s0,48(sp)
 6a8:	74a2                	ld	s1,40(sp)
 6aa:	69e2                	ld	s3,24(sp)
 6ac:	6121                	addi	sp,sp,64
 6ae:	8082                	ret
    x = -xx;
 6b0:	40b005bb          	negw	a1,a1
    neg = 1;
 6b4:	4885                	li	a7,1
    x = -xx;
 6b6:	bf85                	j	626 <printint+0x18>

00000000000006b8 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 6b8:	715d                	addi	sp,sp,-80
 6ba:	e486                	sd	ra,72(sp)
 6bc:	e0a2                	sd	s0,64(sp)
 6be:	f84a                	sd	s2,48(sp)
 6c0:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 6c2:	0005c903          	lbu	s2,0(a1)
 6c6:	1a090a63          	beqz	s2,87a <vprintf+0x1c2>
 6ca:	fc26                	sd	s1,56(sp)
 6cc:	f44e                	sd	s3,40(sp)
 6ce:	f052                	sd	s4,32(sp)
 6d0:	ec56                	sd	s5,24(sp)
 6d2:	e85a                	sd	s6,16(sp)
 6d4:	e45e                	sd	s7,8(sp)
 6d6:	8aaa                	mv	s5,a0
 6d8:	8bb2                	mv	s7,a2
 6da:	00158493          	addi	s1,a1,1
  state = 0;
 6de:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 6e0:	02500a13          	li	s4,37
 6e4:	4b55                	li	s6,21
 6e6:	a839                	j	704 <vprintf+0x4c>
        putc(fd, c);
 6e8:	85ca                	mv	a1,s2
 6ea:	8556                	mv	a0,s5
 6ec:	00000097          	auipc	ra,0x0
 6f0:	f00080e7          	jalr	-256(ra) # 5ec <putc>
 6f4:	a019                	j	6fa <vprintf+0x42>
    } else if(state == '%'){
 6f6:	01498d63          	beq	s3,s4,710 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 6fa:	0485                	addi	s1,s1,1
 6fc:	fff4c903          	lbu	s2,-1(s1)
 700:	16090763          	beqz	s2,86e <vprintf+0x1b6>
    if(state == 0){
 704:	fe0999e3          	bnez	s3,6f6 <vprintf+0x3e>
      if(c == '%'){
 708:	ff4910e3          	bne	s2,s4,6e8 <vprintf+0x30>
        state = '%';
 70c:	89d2                	mv	s3,s4
 70e:	b7f5                	j	6fa <vprintf+0x42>
      if(c == 'd'){
 710:	13490463          	beq	s2,s4,838 <vprintf+0x180>
 714:	f9d9079b          	addiw	a5,s2,-99
 718:	0ff7f793          	zext.b	a5,a5
 71c:	12fb6763          	bltu	s6,a5,84a <vprintf+0x192>
 720:	f9d9079b          	addiw	a5,s2,-99
 724:	0ff7f713          	zext.b	a4,a5
 728:	12eb6163          	bltu	s6,a4,84a <vprintf+0x192>
 72c:	00271793          	slli	a5,a4,0x2
 730:	00000717          	auipc	a4,0x0
 734:	3b870713          	addi	a4,a4,952 # ae8 <malloc+0x17e>
 738:	97ba                	add	a5,a5,a4
 73a:	439c                	lw	a5,0(a5)
 73c:	97ba                	add	a5,a5,a4
 73e:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 740:	008b8913          	addi	s2,s7,8
 744:	4685                	li	a3,1
 746:	4629                	li	a2,10
 748:	000ba583          	lw	a1,0(s7)
 74c:	8556                	mv	a0,s5
 74e:	00000097          	auipc	ra,0x0
 752:	ec0080e7          	jalr	-320(ra) # 60e <printint>
 756:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 758:	4981                	li	s3,0
 75a:	b745                	j	6fa <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 75c:	008b8913          	addi	s2,s7,8
 760:	4681                	li	a3,0
 762:	4629                	li	a2,10
 764:	000ba583          	lw	a1,0(s7)
 768:	8556                	mv	a0,s5
 76a:	00000097          	auipc	ra,0x0
 76e:	ea4080e7          	jalr	-348(ra) # 60e <printint>
 772:	8bca                	mv	s7,s2
      state = 0;
 774:	4981                	li	s3,0
 776:	b751                	j	6fa <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 778:	008b8913          	addi	s2,s7,8
 77c:	4681                	li	a3,0
 77e:	4641                	li	a2,16
 780:	000ba583          	lw	a1,0(s7)
 784:	8556                	mv	a0,s5
 786:	00000097          	auipc	ra,0x0
 78a:	e88080e7          	jalr	-376(ra) # 60e <printint>
 78e:	8bca                	mv	s7,s2
      state = 0;
 790:	4981                	li	s3,0
 792:	b7a5                	j	6fa <vprintf+0x42>
 794:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 796:	008b8c13          	addi	s8,s7,8
 79a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 79e:	03000593          	li	a1,48
 7a2:	8556                	mv	a0,s5
 7a4:	00000097          	auipc	ra,0x0
 7a8:	e48080e7          	jalr	-440(ra) # 5ec <putc>
  putc(fd, 'x');
 7ac:	07800593          	li	a1,120
 7b0:	8556                	mv	a0,s5
 7b2:	00000097          	auipc	ra,0x0
 7b6:	e3a080e7          	jalr	-454(ra) # 5ec <putc>
 7ba:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 7bc:	00000b97          	auipc	s7,0x0
 7c0:	384b8b93          	addi	s7,s7,900 # b40 <digits>
 7c4:	03c9d793          	srli	a5,s3,0x3c
 7c8:	97de                	add	a5,a5,s7
 7ca:	0007c583          	lbu	a1,0(a5)
 7ce:	8556                	mv	a0,s5
 7d0:	00000097          	auipc	ra,0x0
 7d4:	e1c080e7          	jalr	-484(ra) # 5ec <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7d8:	0992                	slli	s3,s3,0x4
 7da:	397d                	addiw	s2,s2,-1
 7dc:	fe0914e3          	bnez	s2,7c4 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 7e0:	8be2                	mv	s7,s8
      state = 0;
 7e2:	4981                	li	s3,0
 7e4:	6c02                	ld	s8,0(sp)
 7e6:	bf11                	j	6fa <vprintf+0x42>
        s = va_arg(ap, char*);
 7e8:	008b8993          	addi	s3,s7,8
 7ec:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 7f0:	02090163          	beqz	s2,812 <vprintf+0x15a>
        while(*s != 0){
 7f4:	00094583          	lbu	a1,0(s2)
 7f8:	c9a5                	beqz	a1,868 <vprintf+0x1b0>
          putc(fd, *s);
 7fa:	8556                	mv	a0,s5
 7fc:	00000097          	auipc	ra,0x0
 800:	df0080e7          	jalr	-528(ra) # 5ec <putc>
          s++;
 804:	0905                	addi	s2,s2,1
        while(*s != 0){
 806:	00094583          	lbu	a1,0(s2)
 80a:	f9e5                	bnez	a1,7fa <vprintf+0x142>
        s = va_arg(ap, char*);
 80c:	8bce                	mv	s7,s3
      state = 0;
 80e:	4981                	li	s3,0
 810:	b5ed                	j	6fa <vprintf+0x42>
          s = "(null)";
 812:	00000917          	auipc	s2,0x0
 816:	2ce90913          	addi	s2,s2,718 # ae0 <malloc+0x176>
        while(*s != 0){
 81a:	02800593          	li	a1,40
 81e:	bff1                	j	7fa <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 820:	008b8913          	addi	s2,s7,8
 824:	000bc583          	lbu	a1,0(s7)
 828:	8556                	mv	a0,s5
 82a:	00000097          	auipc	ra,0x0
 82e:	dc2080e7          	jalr	-574(ra) # 5ec <putc>
 832:	8bca                	mv	s7,s2
      state = 0;
 834:	4981                	li	s3,0
 836:	b5d1                	j	6fa <vprintf+0x42>
        putc(fd, c);
 838:	02500593          	li	a1,37
 83c:	8556                	mv	a0,s5
 83e:	00000097          	auipc	ra,0x0
 842:	dae080e7          	jalr	-594(ra) # 5ec <putc>
      state = 0;
 846:	4981                	li	s3,0
 848:	bd4d                	j	6fa <vprintf+0x42>
        putc(fd, '%');
 84a:	02500593          	li	a1,37
 84e:	8556                	mv	a0,s5
 850:	00000097          	auipc	ra,0x0
 854:	d9c080e7          	jalr	-612(ra) # 5ec <putc>
        putc(fd, c);
 858:	85ca                	mv	a1,s2
 85a:	8556                	mv	a0,s5
 85c:	00000097          	auipc	ra,0x0
 860:	d90080e7          	jalr	-624(ra) # 5ec <putc>
      state = 0;
 864:	4981                	li	s3,0
 866:	bd51                	j	6fa <vprintf+0x42>
        s = va_arg(ap, char*);
 868:	8bce                	mv	s7,s3
      state = 0;
 86a:	4981                	li	s3,0
 86c:	b579                	j	6fa <vprintf+0x42>
 86e:	74e2                	ld	s1,56(sp)
 870:	79a2                	ld	s3,40(sp)
 872:	7a02                	ld	s4,32(sp)
 874:	6ae2                	ld	s5,24(sp)
 876:	6b42                	ld	s6,16(sp)
 878:	6ba2                	ld	s7,8(sp)
    }
  }
}
 87a:	60a6                	ld	ra,72(sp)
 87c:	6406                	ld	s0,64(sp)
 87e:	7942                	ld	s2,48(sp)
 880:	6161                	addi	sp,sp,80
 882:	8082                	ret

0000000000000884 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 884:	715d                	addi	sp,sp,-80
 886:	ec06                	sd	ra,24(sp)
 888:	e822                	sd	s0,16(sp)
 88a:	1000                	addi	s0,sp,32
 88c:	e010                	sd	a2,0(s0)
 88e:	e414                	sd	a3,8(s0)
 890:	e818                	sd	a4,16(s0)
 892:	ec1c                	sd	a5,24(s0)
 894:	03043023          	sd	a6,32(s0)
 898:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 89c:	8622                	mv	a2,s0
 89e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 8a2:	00000097          	auipc	ra,0x0
 8a6:	e16080e7          	jalr	-490(ra) # 6b8 <vprintf>
}
 8aa:	60e2                	ld	ra,24(sp)
 8ac:	6442                	ld	s0,16(sp)
 8ae:	6161                	addi	sp,sp,80
 8b0:	8082                	ret

00000000000008b2 <printf>:

void
printf(const char *fmt, ...)
{
 8b2:	711d                	addi	sp,sp,-96
 8b4:	ec06                	sd	ra,24(sp)
 8b6:	e822                	sd	s0,16(sp)
 8b8:	1000                	addi	s0,sp,32
 8ba:	e40c                	sd	a1,8(s0)
 8bc:	e810                	sd	a2,16(s0)
 8be:	ec14                	sd	a3,24(s0)
 8c0:	f018                	sd	a4,32(s0)
 8c2:	f41c                	sd	a5,40(s0)
 8c4:	03043823          	sd	a6,48(s0)
 8c8:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8cc:	00840613          	addi	a2,s0,8
 8d0:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8d4:	85aa                	mv	a1,a0
 8d6:	4505                	li	a0,1
 8d8:	00000097          	auipc	ra,0x0
 8dc:	de0080e7          	jalr	-544(ra) # 6b8 <vprintf>
}
 8e0:	60e2                	ld	ra,24(sp)
 8e2:	6442                	ld	s0,16(sp)
 8e4:	6125                	addi	sp,sp,96
 8e6:	8082                	ret

00000000000008e8 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8e8:	1141                	addi	sp,sp,-16
 8ea:	e422                	sd	s0,8(sp)
 8ec:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8ee:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8f2:	00000797          	auipc	a5,0x0
 8f6:	69e7b783          	ld	a5,1694(a5) # f90 <freep>
 8fa:	a02d                	j	924 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8fc:	4618                	lw	a4,8(a2)
 8fe:	9f2d                	addw	a4,a4,a1
 900:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 904:	6398                	ld	a4,0(a5)
 906:	6310                	ld	a2,0(a4)
 908:	a83d                	j	946 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 90a:	ff852703          	lw	a4,-8(a0)
 90e:	9f31                	addw	a4,a4,a2
 910:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 912:	ff053683          	ld	a3,-16(a0)
 916:	a091                	j	95a <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 918:	6398                	ld	a4,0(a5)
 91a:	00e7e463          	bltu	a5,a4,922 <free+0x3a>
 91e:	00e6ea63          	bltu	a3,a4,932 <free+0x4a>
{
 922:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 924:	fed7fae3          	bgeu	a5,a3,918 <free+0x30>
 928:	6398                	ld	a4,0(a5)
 92a:	00e6e463          	bltu	a3,a4,932 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 92e:	fee7eae3          	bltu	a5,a4,922 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 932:	ff852583          	lw	a1,-8(a0)
 936:	6390                	ld	a2,0(a5)
 938:	02059813          	slli	a6,a1,0x20
 93c:	01c85713          	srli	a4,a6,0x1c
 940:	9736                	add	a4,a4,a3
 942:	fae60de3          	beq	a2,a4,8fc <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 946:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 94a:	4790                	lw	a2,8(a5)
 94c:	02061593          	slli	a1,a2,0x20
 950:	01c5d713          	srli	a4,a1,0x1c
 954:	973e                	add	a4,a4,a5
 956:	fae68ae3          	beq	a3,a4,90a <free+0x22>
    p->s.ptr = bp->s.ptr;
 95a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 95c:	00000717          	auipc	a4,0x0
 960:	62f73a23          	sd	a5,1588(a4) # f90 <freep>
}
 964:	6422                	ld	s0,8(sp)
 966:	0141                	addi	sp,sp,16
 968:	8082                	ret

000000000000096a <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 96a:	7139                	addi	sp,sp,-64
 96c:	fc06                	sd	ra,56(sp)
 96e:	f822                	sd	s0,48(sp)
 970:	f426                	sd	s1,40(sp)
 972:	ec4e                	sd	s3,24(sp)
 974:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 976:	02051493          	slli	s1,a0,0x20
 97a:	9081                	srli	s1,s1,0x20
 97c:	04bd                	addi	s1,s1,15
 97e:	8091                	srli	s1,s1,0x4
 980:	0014899b          	addiw	s3,s1,1
 984:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 986:	00000517          	auipc	a0,0x0
 98a:	60a53503          	ld	a0,1546(a0) # f90 <freep>
 98e:	c915                	beqz	a0,9c2 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 990:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 992:	4798                	lw	a4,8(a5)
 994:	08977f63          	bgeu	a4,s1,a32 <malloc+0xc8>
 998:	f04a                	sd	s2,32(sp)
 99a:	e852                	sd	s4,16(sp)
 99c:	e456                	sd	s5,8(sp)
 99e:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 9a0:	8a4e                	mv	s4,s3
 9a2:	0009871b          	sext.w	a4,s3
 9a6:	6685                	lui	a3,0x1
 9a8:	00d77363          	bgeu	a4,a3,9ae <malloc+0x44>
 9ac:	6a05                	lui	s4,0x1
 9ae:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 9b2:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 9b6:	00000917          	auipc	s2,0x0
 9ba:	5da90913          	addi	s2,s2,1498 # f90 <freep>
  if(p == (char*)-1)
 9be:	5afd                	li	s5,-1
 9c0:	a099                	j	a06 <malloc+0x9c>
 9c2:	f04a                	sd	s2,32(sp)
 9c4:	e852                	sd	s4,16(sp)
 9c6:	e456                	sd	s5,8(sp)
 9c8:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 9ca:	00000717          	auipc	a4,0x0
 9ce:	5c670713          	addi	a4,a4,1478 # f90 <freep>
 9d2:	00000797          	auipc	a5,0x0
 9d6:	5c678793          	addi	a5,a5,1478 # f98 <base>
 9da:	e31c                	sd	a5,0(a4)
 9dc:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 9de:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 9e2:	bf7d                	j	9a0 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 9e4:	6398                	ld	a4,0(a5)
 9e6:	e118                	sd	a4,0(a0)
 9e8:	a08d                	j	a4a <malloc+0xe0>
  hp->s.size = nu;
 9ea:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9ee:	0541                	addi	a0,a0,16
 9f0:	00000097          	auipc	ra,0x0
 9f4:	ef8080e7          	jalr	-264(ra) # 8e8 <free>
  return freep;
 9f8:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9fc:	c13d                	beqz	a0,a62 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9fe:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a00:	4798                	lw	a4,8(a5)
 a02:	02977463          	bgeu	a4,s1,a2a <malloc+0xc0>
    if(p == freep)
 a06:	00093703          	ld	a4,0(s2)
 a0a:	853e                	mv	a0,a5
 a0c:	fef719e3          	bne	a4,a5,9fe <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 a10:	8552                	mv	a0,s4
 a12:	00000097          	auipc	ra,0x0
 a16:	b32080e7          	jalr	-1230(ra) # 544 <sbrk>
  if(p == (char*)-1)
 a1a:	fd5518e3          	bne	a0,s5,9ea <malloc+0x80>
        return 0;
 a1e:	4501                	li	a0,0
 a20:	7902                	ld	s2,32(sp)
 a22:	6a42                	ld	s4,16(sp)
 a24:	6aa2                	ld	s5,8(sp)
 a26:	6b02                	ld	s6,0(sp)
 a28:	a03d                	j	a56 <malloc+0xec>
 a2a:	7902                	ld	s2,32(sp)
 a2c:	6a42                	ld	s4,16(sp)
 a2e:	6aa2                	ld	s5,8(sp)
 a30:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 a32:	fae489e3          	beq	s1,a4,9e4 <malloc+0x7a>
        p->s.size -= nunits;
 a36:	4137073b          	subw	a4,a4,s3
 a3a:	c798                	sw	a4,8(a5)
        p += p->s.size;
 a3c:	02071693          	slli	a3,a4,0x20
 a40:	01c6d713          	srli	a4,a3,0x1c
 a44:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a46:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a4a:	00000717          	auipc	a4,0x0
 a4e:	54a73323          	sd	a0,1350(a4) # f90 <freep>
      return (void*)(p + 1);
 a52:	01078513          	addi	a0,a5,16
  }
}
 a56:	70e2                	ld	ra,56(sp)
 a58:	7442                	ld	s0,48(sp)
 a5a:	74a2                	ld	s1,40(sp)
 a5c:	69e2                	ld	s3,24(sp)
 a5e:	6121                	addi	sp,sp,64
 a60:	8082                	ret
 a62:	7902                	ld	s2,32(sp)
 a64:	6a42                	ld	s4,16(sp)
 a66:	6aa2                	ld	s5,8(sp)
 a68:	6b02                	ld	s6,0(sp)
 a6a:	b7f5                	j	a56 <malloc+0xec>
