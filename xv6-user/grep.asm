
xv6-user/_grep:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <matchstar>:
  return 0;
}

// matchstar: search for c*re at beginning of text
int matchstar(int c, char *re, char *text)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	e052                	sd	s4,0(sp)
   e:	1800                	addi	s0,sp,48
  10:	892a                	mv	s2,a0
  12:	89ae                	mv	s3,a1
  14:	84b2                	mv	s1,a2
  do{  // a * matches zero or more instances
    if(matchhere(re, text))
      return 1;
  }while(*text!='\0' && (*text++==c || c=='.'));
  16:	02e00a13          	li	s4,46
    if(matchhere(re, text))
  1a:	85a6                	mv	a1,s1
  1c:	854e                	mv	a0,s3
  1e:	00000097          	auipc	ra,0x0
  22:	030080e7          	jalr	48(ra) # 4e <matchhere>
  26:	e919                	bnez	a0,3c <matchstar+0x3c>
  }while(*text!='\0' && (*text++==c || c=='.'));
  28:	0004c783          	lbu	a5,0(s1)
  2c:	cb89                	beqz	a5,3e <matchstar+0x3e>
  2e:	0485                	addi	s1,s1,1
  30:	2781                	sext.w	a5,a5
  32:	ff2784e3          	beq	a5,s2,1a <matchstar+0x1a>
  36:	ff4902e3          	beq	s2,s4,1a <matchstar+0x1a>
  3a:	a011                	j	3e <matchstar+0x3e>
      return 1;
  3c:	4505                	li	a0,1
  return 0;
}
  3e:	70a2                	ld	ra,40(sp)
  40:	7402                	ld	s0,32(sp)
  42:	64e2                	ld	s1,24(sp)
  44:	6942                	ld	s2,16(sp)
  46:	69a2                	ld	s3,8(sp)
  48:	6a02                	ld	s4,0(sp)
  4a:	6145                	addi	sp,sp,48
  4c:	8082                	ret

000000000000004e <matchhere>:
  if(re[0] == '\0')
  4e:	00054703          	lbu	a4,0(a0)
  52:	cb3d                	beqz	a4,c8 <matchhere+0x7a>
{
  54:	1141                	addi	sp,sp,-16
  56:	e406                	sd	ra,8(sp)
  58:	e022                	sd	s0,0(sp)
  5a:	0800                	addi	s0,sp,16
  5c:	87aa                	mv	a5,a0
  if(re[1] == '*')
  5e:	00154683          	lbu	a3,1(a0)
  62:	02a00613          	li	a2,42
  66:	02c68563          	beq	a3,a2,90 <matchhere+0x42>
  if(re[0] == '$' && re[1] == '\0')
  6a:	02400613          	li	a2,36
  6e:	02c70a63          	beq	a4,a2,a2 <matchhere+0x54>
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  72:	0005c683          	lbu	a3,0(a1)
  return 0;
  76:	4501                	li	a0,0
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  78:	ca81                	beqz	a3,88 <matchhere+0x3a>
  7a:	02e00613          	li	a2,46
  7e:	02c70d63          	beq	a4,a2,b8 <matchhere+0x6a>
  return 0;
  82:	4501                	li	a0,0
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  84:	02d70a63          	beq	a4,a3,b8 <matchhere+0x6a>
}
  88:	60a2                	ld	ra,8(sp)
  8a:	6402                	ld	s0,0(sp)
  8c:	0141                	addi	sp,sp,16
  8e:	8082                	ret
    return matchstar(re[0], re+2, text);
  90:	862e                	mv	a2,a1
  92:	00250593          	addi	a1,a0,2
  96:	853a                	mv	a0,a4
  98:	00000097          	auipc	ra,0x0
  9c:	f68080e7          	jalr	-152(ra) # 0 <matchstar>
  a0:	b7e5                	j	88 <matchhere+0x3a>
  if(re[0] == '$' && re[1] == '\0')
  a2:	c691                	beqz	a3,ae <matchhere+0x60>
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  a4:	0005c683          	lbu	a3,0(a1)
  a8:	fee9                	bnez	a3,82 <matchhere+0x34>
  return 0;
  aa:	4501                	li	a0,0
  ac:	bff1                	j	88 <matchhere+0x3a>
    return *text == '\0';
  ae:	0005c503          	lbu	a0,0(a1)
  b2:	00153513          	seqz	a0,a0
  b6:	bfc9                	j	88 <matchhere+0x3a>
    return matchhere(re+1, text+1);
  b8:	0585                	addi	a1,a1,1
  ba:	00178513          	addi	a0,a5,1
  be:	00000097          	auipc	ra,0x0
  c2:	f90080e7          	jalr	-112(ra) # 4e <matchhere>
  c6:	b7c9                	j	88 <matchhere+0x3a>
    return 1;
  c8:	4505                	li	a0,1
}
  ca:	8082                	ret

00000000000000cc <match>:
{
  cc:	1101                	addi	sp,sp,-32
  ce:	ec06                	sd	ra,24(sp)
  d0:	e822                	sd	s0,16(sp)
  d2:	e426                	sd	s1,8(sp)
  d4:	e04a                	sd	s2,0(sp)
  d6:	1000                	addi	s0,sp,32
  d8:	892a                	mv	s2,a0
  da:	84ae                	mv	s1,a1
  if(re[0] == '^')
  dc:	00054703          	lbu	a4,0(a0)
  e0:	05e00793          	li	a5,94
  e4:	00f70e63          	beq	a4,a5,100 <match+0x34>
    if(matchhere(re, text))
  e8:	85a6                	mv	a1,s1
  ea:	854a                	mv	a0,s2
  ec:	00000097          	auipc	ra,0x0
  f0:	f62080e7          	jalr	-158(ra) # 4e <matchhere>
  f4:	ed01                	bnez	a0,10c <match+0x40>
  }while(*text++ != '\0');
  f6:	0485                	addi	s1,s1,1
  f8:	fff4c783          	lbu	a5,-1(s1)
  fc:	f7f5                	bnez	a5,e8 <match+0x1c>
  fe:	a801                	j	10e <match+0x42>
    return matchhere(re+1, text);
 100:	0505                	addi	a0,a0,1
 102:	00000097          	auipc	ra,0x0
 106:	f4c080e7          	jalr	-180(ra) # 4e <matchhere>
 10a:	a011                	j	10e <match+0x42>
      return 1;
 10c:	4505                	li	a0,1
}
 10e:	60e2                	ld	ra,24(sp)
 110:	6442                	ld	s0,16(sp)
 112:	64a2                	ld	s1,8(sp)
 114:	6902                	ld	s2,0(sp)
 116:	6105                	addi	sp,sp,32
 118:	8082                	ret

000000000000011a <grep>:
{
 11a:	715d                	addi	sp,sp,-80
 11c:	e486                	sd	ra,72(sp)
 11e:	e0a2                	sd	s0,64(sp)
 120:	fc26                	sd	s1,56(sp)
 122:	f84a                	sd	s2,48(sp)
 124:	f44e                	sd	s3,40(sp)
 126:	f052                	sd	s4,32(sp)
 128:	ec56                	sd	s5,24(sp)
 12a:	e85a                	sd	s6,16(sp)
 12c:	e45e                	sd	s7,8(sp)
 12e:	e062                	sd	s8,0(sp)
 130:	0880                	addi	s0,sp,80
 132:	89aa                	mv	s3,a0
 134:	8b2e                	mv	s6,a1
  m = 0;
 136:	4a01                	li	s4,0
  while((n = read(fd, buf+m, sizeof(buf)-m-1)) > 0){
 138:	3ff00b93          	li	s7,1023
 13c:	00001a97          	auipc	s5,0x1
 140:	f34a8a93          	addi	s5,s5,-204 # 1070 <buf>
 144:	a0a1                	j	18c <grep+0x72>
      p = q+1;
 146:	00148913          	addi	s2,s1,1
    while((q = strchr(p, '\n')) != 0){
 14a:	45a9                	li	a1,10
 14c:	854a                	mv	a0,s2
 14e:	00000097          	auipc	ra,0x0
 152:	21e080e7          	jalr	542(ra) # 36c <strchr>
 156:	84aa                	mv	s1,a0
 158:	c905                	beqz	a0,188 <grep+0x6e>
      *q = 0;
 15a:	00048023          	sb	zero,0(s1)
      if(match(pattern, p)){
 15e:	85ca                	mv	a1,s2
 160:	854e                	mv	a0,s3
 162:	00000097          	auipc	ra,0x0
 166:	f6a080e7          	jalr	-150(ra) # cc <match>
 16a:	dd71                	beqz	a0,146 <grep+0x2c>
        *q = '\n';
 16c:	47a9                	li	a5,10
 16e:	00f48023          	sb	a5,0(s1)
        write(1, p, q+1 - p);
 172:	00148613          	addi	a2,s1,1
 176:	4126063b          	subw	a2,a2,s2
 17a:	85ca                	mv	a1,s2
 17c:	4505                	li	a0,1
 17e:	00000097          	auipc	ra,0x0
 182:	40e080e7          	jalr	1038(ra) # 58c <write>
 186:	b7c1                	j	146 <grep+0x2c>
    if(m > 0){
 188:	03404763          	bgtz	s4,1b6 <grep+0x9c>
  while((n = read(fd, buf+m, sizeof(buf)-m-1)) > 0){
 18c:	414b863b          	subw	a2,s7,s4
 190:	014a85b3          	add	a1,s5,s4
 194:	855a                	mv	a0,s6
 196:	00000097          	auipc	ra,0x0
 19a:	3ec080e7          	jalr	1004(ra) # 582 <read>
 19e:	02a05b63          	blez	a0,1d4 <grep+0xba>
    m += n;
 1a2:	00aa0c3b          	addw	s8,s4,a0
 1a6:	000c0a1b          	sext.w	s4,s8
    buf[m] = '\0';
 1aa:	014a87b3          	add	a5,s5,s4
 1ae:	00078023          	sb	zero,0(a5)
    p = buf;
 1b2:	8956                	mv	s2,s5
    while((q = strchr(p, '\n')) != 0){
 1b4:	bf59                	j	14a <grep+0x30>
      m -= p - buf;
 1b6:	00001517          	auipc	a0,0x1
 1ba:	eba50513          	addi	a0,a0,-326 # 1070 <buf>
 1be:	40a90a33          	sub	s4,s2,a0
 1c2:	414c0a3b          	subw	s4,s8,s4
      memmove(buf, p, m);
 1c6:	8652                	mv	a2,s4
 1c8:	85ca                	mv	a1,s2
 1ca:	00000097          	auipc	ra,0x0
 1ce:	2e6080e7          	jalr	742(ra) # 4b0 <memmove>
 1d2:	bf6d                	j	18c <grep+0x72>
}
 1d4:	60a6                	ld	ra,72(sp)
 1d6:	6406                	ld	s0,64(sp)
 1d8:	74e2                	ld	s1,56(sp)
 1da:	7942                	ld	s2,48(sp)
 1dc:	79a2                	ld	s3,40(sp)
 1de:	7a02                	ld	s4,32(sp)
 1e0:	6ae2                	ld	s5,24(sp)
 1e2:	6b42                	ld	s6,16(sp)
 1e4:	6ba2                	ld	s7,8(sp)
 1e6:	6c02                	ld	s8,0(sp)
 1e8:	6161                	addi	sp,sp,80
 1ea:	8082                	ret

00000000000001ec <main>:
{
 1ec:	7179                	addi	sp,sp,-48
 1ee:	f406                	sd	ra,40(sp)
 1f0:	f022                	sd	s0,32(sp)
 1f2:	ec26                	sd	s1,24(sp)
 1f4:	e84a                	sd	s2,16(sp)
 1f6:	e44e                	sd	s3,8(sp)
 1f8:	e052                	sd	s4,0(sp)
 1fa:	1800                	addi	s0,sp,48
  if(argc <= 1){
 1fc:	4785                	li	a5,1
 1fe:	04a7de63          	bge	a5,a0,25a <main+0x6e>
  pattern = argv[1];
 202:	0085ba03          	ld	s4,8(a1)
  if(argc <= 2){
 206:	4789                	li	a5,2
 208:	06a7d763          	bge	a5,a0,276 <main+0x8a>
 20c:	01058913          	addi	s2,a1,16
 210:	ffd5099b          	addiw	s3,a0,-3
 214:	02099793          	slli	a5,s3,0x20
 218:	01d7d993          	srli	s3,a5,0x1d
 21c:	05e1                	addi	a1,a1,24
 21e:	99ae                	add	s3,s3,a1
    if((fd = open(argv[i], 0)) < 0){
 220:	4581                	li	a1,0
 222:	00093503          	ld	a0,0(s2)
 226:	00000097          	auipc	ra,0x0
 22a:	38e080e7          	jalr	910(ra) # 5b4 <open>
 22e:	84aa                	mv	s1,a0
 230:	04054e63          	bltz	a0,28c <main+0xa0>
    grep(pattern, fd);
 234:	85aa                	mv	a1,a0
 236:	8552                	mv	a0,s4
 238:	00000097          	auipc	ra,0x0
 23c:	ee2080e7          	jalr	-286(ra) # 11a <grep>
    close(fd);
 240:	8526                	mv	a0,s1
 242:	00000097          	auipc	ra,0x0
 246:	354080e7          	jalr	852(ra) # 596 <close>
  for(i = 2; i < argc; i++){
 24a:	0921                	addi	s2,s2,8
 24c:	fd391ae3          	bne	s2,s3,220 <main+0x34>
  exit(0);
 250:	4501                	li	a0,0
 252:	00000097          	auipc	ra,0x0
 256:	312080e7          	jalr	786(ra) # 564 <exit>
    fprintf(2, "usage: grep pattern [file ...]\n");
 25a:	00001597          	auipc	a1,0x1
 25e:	89e58593          	addi	a1,a1,-1890 # af8 <malloc+0x102>
 262:	4509                	li	a0,2
 264:	00000097          	auipc	ra,0x0
 268:	6ac080e7          	jalr	1708(ra) # 910 <fprintf>
    exit(1);
 26c:	4505                	li	a0,1
 26e:	00000097          	auipc	ra,0x0
 272:	2f6080e7          	jalr	758(ra) # 564 <exit>
    grep(pattern, 0);
 276:	4581                	li	a1,0
 278:	8552                	mv	a0,s4
 27a:	00000097          	auipc	ra,0x0
 27e:	ea0080e7          	jalr	-352(ra) # 11a <grep>
    exit(0);
 282:	4501                	li	a0,0
 284:	00000097          	auipc	ra,0x0
 288:	2e0080e7          	jalr	736(ra) # 564 <exit>
      printf("grep: cannot open %s\n", argv[i]);
 28c:	00093583          	ld	a1,0(s2)
 290:	00001517          	auipc	a0,0x1
 294:	88850513          	addi	a0,a0,-1912 # b18 <malloc+0x122>
 298:	00000097          	auipc	ra,0x0
 29c:	6a6080e7          	jalr	1702(ra) # 93e <printf>
      exit(1);
 2a0:	4505                	li	a0,1
 2a2:	00000097          	auipc	ra,0x0
 2a6:	2c2080e7          	jalr	706(ra) # 564 <exit>

00000000000002aa <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 2aa:	1141                	addi	sp,sp,-16
 2ac:	e422                	sd	s0,8(sp)
 2ae:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 2b0:	87aa                	mv	a5,a0
 2b2:	0585                	addi	a1,a1,1
 2b4:	0785                	addi	a5,a5,1
 2b6:	fff5c703          	lbu	a4,-1(a1)
 2ba:	fee78fa3          	sb	a4,-1(a5)
 2be:	fb75                	bnez	a4,2b2 <strcpy+0x8>
    ;
  return os;
}
 2c0:	6422                	ld	s0,8(sp)
 2c2:	0141                	addi	sp,sp,16
 2c4:	8082                	ret

00000000000002c6 <strcat>:

char*
strcat(char *s, const char *t)
{
 2c6:	1141                	addi	sp,sp,-16
 2c8:	e422                	sd	s0,8(sp)
 2ca:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 2cc:	00054783          	lbu	a5,0(a0)
 2d0:	c385                	beqz	a5,2f0 <strcat+0x2a>
 2d2:	87aa                	mv	a5,a0
    s++;
 2d4:	0785                	addi	a5,a5,1
  while(*s)
 2d6:	0007c703          	lbu	a4,0(a5)
 2da:	ff6d                	bnez	a4,2d4 <strcat+0xe>
  while((*s++ = *t++))
 2dc:	0585                	addi	a1,a1,1
 2de:	0785                	addi	a5,a5,1
 2e0:	fff5c703          	lbu	a4,-1(a1)
 2e4:	fee78fa3          	sb	a4,-1(a5)
 2e8:	fb75                	bnez	a4,2dc <strcat+0x16>
    ;
  return os;
}
 2ea:	6422                	ld	s0,8(sp)
 2ec:	0141                	addi	sp,sp,16
 2ee:	8082                	ret
  while(*s)
 2f0:	87aa                	mv	a5,a0
 2f2:	b7ed                	j	2dc <strcat+0x16>

00000000000002f4 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 2f4:	1141                	addi	sp,sp,-16
 2f6:	e422                	sd	s0,8(sp)
 2f8:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 2fa:	00054783          	lbu	a5,0(a0)
 2fe:	cb91                	beqz	a5,312 <strcmp+0x1e>
 300:	0005c703          	lbu	a4,0(a1)
 304:	00f71763          	bne	a4,a5,312 <strcmp+0x1e>
    p++, q++;
 308:	0505                	addi	a0,a0,1
 30a:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 30c:	00054783          	lbu	a5,0(a0)
 310:	fbe5                	bnez	a5,300 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 312:	0005c503          	lbu	a0,0(a1)
}
 316:	40a7853b          	subw	a0,a5,a0
 31a:	6422                	ld	s0,8(sp)
 31c:	0141                	addi	sp,sp,16
 31e:	8082                	ret

0000000000000320 <strlen>:

uint
strlen(const char *s)
{
 320:	1141                	addi	sp,sp,-16
 322:	e422                	sd	s0,8(sp)
 324:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 326:	00054783          	lbu	a5,0(a0)
 32a:	cf91                	beqz	a5,346 <strlen+0x26>
 32c:	0505                	addi	a0,a0,1
 32e:	87aa                	mv	a5,a0
 330:	86be                	mv	a3,a5
 332:	0785                	addi	a5,a5,1
 334:	fff7c703          	lbu	a4,-1(a5)
 338:	ff65                	bnez	a4,330 <strlen+0x10>
 33a:	40a6853b          	subw	a0,a3,a0
 33e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 340:	6422                	ld	s0,8(sp)
 342:	0141                	addi	sp,sp,16
 344:	8082                	ret
  for(n = 0; s[n]; n++)
 346:	4501                	li	a0,0
 348:	bfe5                	j	340 <strlen+0x20>

000000000000034a <memset>:

void*
memset(void *dst, int c, uint n)
{
 34a:	1141                	addi	sp,sp,-16
 34c:	e422                	sd	s0,8(sp)
 34e:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 350:	ca19                	beqz	a2,366 <memset+0x1c>
 352:	87aa                	mv	a5,a0
 354:	1602                	slli	a2,a2,0x20
 356:	9201                	srli	a2,a2,0x20
 358:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 35c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 360:	0785                	addi	a5,a5,1
 362:	fee79de3          	bne	a5,a4,35c <memset+0x12>
  }
  return dst;
}
 366:	6422                	ld	s0,8(sp)
 368:	0141                	addi	sp,sp,16
 36a:	8082                	ret

000000000000036c <strchr>:

char*
strchr(const char *s, char c)
{
 36c:	1141                	addi	sp,sp,-16
 36e:	e422                	sd	s0,8(sp)
 370:	0800                	addi	s0,sp,16
  for(; *s; s++)
 372:	00054783          	lbu	a5,0(a0)
 376:	cb99                	beqz	a5,38c <strchr+0x20>
    if(*s == c)
 378:	00f58763          	beq	a1,a5,386 <strchr+0x1a>
  for(; *s; s++)
 37c:	0505                	addi	a0,a0,1
 37e:	00054783          	lbu	a5,0(a0)
 382:	fbfd                	bnez	a5,378 <strchr+0xc>
      return (char*)s;
  return 0;
 384:	4501                	li	a0,0
}
 386:	6422                	ld	s0,8(sp)
 388:	0141                	addi	sp,sp,16
 38a:	8082                	ret
  return 0;
 38c:	4501                	li	a0,0
 38e:	bfe5                	j	386 <strchr+0x1a>

0000000000000390 <gets>:

char*
gets(char *buf, int max)
{
 390:	711d                	addi	sp,sp,-96
 392:	ec86                	sd	ra,88(sp)
 394:	e8a2                	sd	s0,80(sp)
 396:	e4a6                	sd	s1,72(sp)
 398:	e0ca                	sd	s2,64(sp)
 39a:	fc4e                	sd	s3,56(sp)
 39c:	f852                	sd	s4,48(sp)
 39e:	f456                	sd	s5,40(sp)
 3a0:	f05a                	sd	s6,32(sp)
 3a2:	ec5e                	sd	s7,24(sp)
 3a4:	e862                	sd	s8,16(sp)
 3a6:	1080                	addi	s0,sp,96
 3a8:	8baa                	mv	s7,a0
 3aa:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 3ac:	892a                	mv	s2,a0
 3ae:	4481                	li	s1,0
    cc = read(0, &c, 1);
 3b0:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 3b4:	4b29                	li	s6,10
 3b6:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 3b8:	89a6                	mv	s3,s1
 3ba:	2485                	addiw	s1,s1,1
 3bc:	0344d763          	bge	s1,s4,3ea <gets+0x5a>
    cc = read(0, &c, 1);
 3c0:	4605                	li	a2,1
 3c2:	85d6                	mv	a1,s5
 3c4:	4501                	li	a0,0
 3c6:	00000097          	auipc	ra,0x0
 3ca:	1bc080e7          	jalr	444(ra) # 582 <read>
    if(cc < 1)
 3ce:	00a05e63          	blez	a0,3ea <gets+0x5a>
    buf[i++] = c;
 3d2:	faf44783          	lbu	a5,-81(s0)
 3d6:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 3da:	01678763          	beq	a5,s6,3e8 <gets+0x58>
 3de:	0905                	addi	s2,s2,1
 3e0:	fd879ce3          	bne	a5,s8,3b8 <gets+0x28>
    buf[i++] = c;
 3e4:	89a6                	mv	s3,s1
 3e6:	a011                	j	3ea <gets+0x5a>
 3e8:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 3ea:	99de                	add	s3,s3,s7
 3ec:	00098023          	sb	zero,0(s3)
  return buf;
}
 3f0:	855e                	mv	a0,s7
 3f2:	60e6                	ld	ra,88(sp)
 3f4:	6446                	ld	s0,80(sp)
 3f6:	64a6                	ld	s1,72(sp)
 3f8:	6906                	ld	s2,64(sp)
 3fa:	79e2                	ld	s3,56(sp)
 3fc:	7a42                	ld	s4,48(sp)
 3fe:	7aa2                	ld	s5,40(sp)
 400:	7b02                	ld	s6,32(sp)
 402:	6be2                	ld	s7,24(sp)
 404:	6c42                	ld	s8,16(sp)
 406:	6125                	addi	sp,sp,96
 408:	8082                	ret

000000000000040a <stat>:

int
stat(const char *n, struct stat *st)
{
 40a:	1101                	addi	sp,sp,-32
 40c:	ec06                	sd	ra,24(sp)
 40e:	e822                	sd	s0,16(sp)
 410:	e04a                	sd	s2,0(sp)
 412:	1000                	addi	s0,sp,32
 414:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 416:	4581                	li	a1,0
 418:	00000097          	auipc	ra,0x0
 41c:	19c080e7          	jalr	412(ra) # 5b4 <open>
  if(fd < 0)
 420:	02054663          	bltz	a0,44c <stat+0x42>
 424:	e426                	sd	s1,8(sp)
 426:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 428:	85ca                	mv	a1,s2
 42a:	00000097          	auipc	ra,0x0
 42e:	194080e7          	jalr	404(ra) # 5be <fstat>
 432:	892a                	mv	s2,a0
  close(fd);
 434:	8526                	mv	a0,s1
 436:	00000097          	auipc	ra,0x0
 43a:	160080e7          	jalr	352(ra) # 596 <close>
  return r;
 43e:	64a2                	ld	s1,8(sp)
}
 440:	854a                	mv	a0,s2
 442:	60e2                	ld	ra,24(sp)
 444:	6442                	ld	s0,16(sp)
 446:	6902                	ld	s2,0(sp)
 448:	6105                	addi	sp,sp,32
 44a:	8082                	ret
    return -1;
 44c:	597d                	li	s2,-1
 44e:	bfcd                	j	440 <stat+0x36>

0000000000000450 <atoi>:

int
atoi(const char *s)
{
 450:	1141                	addi	sp,sp,-16
 452:	e422                	sd	s0,8(sp)
 454:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 456:	00054703          	lbu	a4,0(a0)
 45a:	02d00793          	li	a5,45
  int neg = 1;
 45e:	4585                	li	a1,1
  if (*s == '-') {
 460:	04f70363          	beq	a4,a5,4a6 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 464:	00054703          	lbu	a4,0(a0)
 468:	fd07079b          	addiw	a5,a4,-48
 46c:	0ff7f793          	zext.b	a5,a5
 470:	46a5                	li	a3,9
 472:	02f6ed63          	bltu	a3,a5,4ac <atoi+0x5c>
  n = 0;
 476:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 478:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 47a:	0505                	addi	a0,a0,1
 47c:	0026979b          	slliw	a5,a3,0x2
 480:	9fb5                	addw	a5,a5,a3
 482:	0017979b          	slliw	a5,a5,0x1
 486:	9fb9                	addw	a5,a5,a4
 488:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 48c:	00054703          	lbu	a4,0(a0)
 490:	fd07079b          	addiw	a5,a4,-48
 494:	0ff7f793          	zext.b	a5,a5
 498:	fef671e3          	bgeu	a2,a5,47a <atoi+0x2a>
  return n * neg;
}
 49c:	02d5853b          	mulw	a0,a1,a3
 4a0:	6422                	ld	s0,8(sp)
 4a2:	0141                	addi	sp,sp,16
 4a4:	8082                	ret
    s++;
 4a6:	0505                	addi	a0,a0,1
    neg = -1;
 4a8:	55fd                	li	a1,-1
 4aa:	bf6d                	j	464 <atoi+0x14>
  n = 0;
 4ac:	4681                	li	a3,0
 4ae:	b7fd                	j	49c <atoi+0x4c>

00000000000004b0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 4b0:	1141                	addi	sp,sp,-16
 4b2:	e422                	sd	s0,8(sp)
 4b4:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 4b6:	02b57463          	bgeu	a0,a1,4de <memmove+0x2e>
    while(n-- > 0)
 4ba:	00c05f63          	blez	a2,4d8 <memmove+0x28>
 4be:	1602                	slli	a2,a2,0x20
 4c0:	9201                	srli	a2,a2,0x20
 4c2:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 4c6:	872a                	mv	a4,a0
      *dst++ = *src++;
 4c8:	0585                	addi	a1,a1,1
 4ca:	0705                	addi	a4,a4,1
 4cc:	fff5c683          	lbu	a3,-1(a1)
 4d0:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 4d4:	fef71ae3          	bne	a4,a5,4c8 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 4d8:	6422                	ld	s0,8(sp)
 4da:	0141                	addi	sp,sp,16
 4dc:	8082                	ret
    dst += n;
 4de:	00c50733          	add	a4,a0,a2
    src += n;
 4e2:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 4e4:	fec05ae3          	blez	a2,4d8 <memmove+0x28>
 4e8:	fff6079b          	addiw	a5,a2,-1
 4ec:	1782                	slli	a5,a5,0x20
 4ee:	9381                	srli	a5,a5,0x20
 4f0:	fff7c793          	not	a5,a5
 4f4:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 4f6:	15fd                	addi	a1,a1,-1
 4f8:	177d                	addi	a4,a4,-1
 4fa:	0005c683          	lbu	a3,0(a1)
 4fe:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 502:	fee79ae3          	bne	a5,a4,4f6 <memmove+0x46>
 506:	bfc9                	j	4d8 <memmove+0x28>

0000000000000508 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 508:	1141                	addi	sp,sp,-16
 50a:	e422                	sd	s0,8(sp)
 50c:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 50e:	ca05                	beqz	a2,53e <memcmp+0x36>
 510:	fff6069b          	addiw	a3,a2,-1
 514:	1682                	slli	a3,a3,0x20
 516:	9281                	srli	a3,a3,0x20
 518:	0685                	addi	a3,a3,1
 51a:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 51c:	00054783          	lbu	a5,0(a0)
 520:	0005c703          	lbu	a4,0(a1)
 524:	00e79863          	bne	a5,a4,534 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 528:	0505                	addi	a0,a0,1
    p2++;
 52a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 52c:	fed518e3          	bne	a0,a3,51c <memcmp+0x14>
  }
  return 0;
 530:	4501                	li	a0,0
 532:	a019                	j	538 <memcmp+0x30>
      return *p1 - *p2;
 534:	40e7853b          	subw	a0,a5,a4
}
 538:	6422                	ld	s0,8(sp)
 53a:	0141                	addi	sp,sp,16
 53c:	8082                	ret
  return 0;
 53e:	4501                	li	a0,0
 540:	bfe5                	j	538 <memcmp+0x30>

0000000000000542 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 542:	1141                	addi	sp,sp,-16
 544:	e406                	sd	ra,8(sp)
 546:	e022                	sd	s0,0(sp)
 548:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 54a:	00000097          	auipc	ra,0x0
 54e:	f66080e7          	jalr	-154(ra) # 4b0 <memmove>
}
 552:	60a2                	ld	ra,8(sp)
 554:	6402                	ld	s0,0(sp)
 556:	0141                	addi	sp,sp,16
 558:	8082                	ret

000000000000055a <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 55a:	1f500893          	li	a7,501
 ecall
 55e:	00000073          	ecall
 ret
 562:	8082                	ret

0000000000000564 <exit>:
.global exit
exit:
 li a7, SYS_exit
 564:	05d00893          	li	a7,93
 ecall
 568:	00000073          	ecall
 ret
 56c:	8082                	ret

000000000000056e <wait>:
.global wait
wait:
 li a7, SYS_wait
 56e:	1f600893          	li	a7,502
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 578:	03b00893          	li	a7,59
 ecall
 57c:	00000073          	ecall
 ret
 580:	8082                	ret

0000000000000582 <read>:
.global read
read:
 li a7, SYS_read
 582:	03f00893          	li	a7,63
 ecall
 586:	00000073          	ecall
 ret
 58a:	8082                	ret

000000000000058c <write>:
.global write
write:
 li a7, SYS_write
 58c:	04000893          	li	a7,64
 ecall
 590:	00000073          	ecall
 ret
 594:	8082                	ret

0000000000000596 <close>:
.global close
close:
 li a7, SYS_close
 596:	03900893          	li	a7,57
 ecall
 59a:	00000073          	ecall
 ret
 59e:	8082                	ret

00000000000005a0 <kill>:
.global kill
kill:
 li a7, SYS_kill
 5a0:	1f700893          	li	a7,503
 ecall
 5a4:	00000073          	ecall
 ret
 5a8:	8082                	ret

00000000000005aa <exec>:
.global exec
exec:
 li a7, SYS_exec
 5aa:	0dd00893          	li	a7,221
 ecall
 5ae:	00000073          	ecall
 ret
 5b2:	8082                	ret

00000000000005b4 <open>:
.global open
open:
 li a7, SYS_open
 5b4:	1fb00893          	li	a7,507
 ecall
 5b8:	00000073          	ecall
 ret
 5bc:	8082                	ret

00000000000005be <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 5be:	05000893          	li	a7,80
 ecall
 5c2:	00000073          	ecall
 ret
 5c6:	8082                	ret

00000000000005c8 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 5c8:	1fc00893          	li	a7,508
 ecall
 5cc:	00000073          	ecall
 ret
 5d0:	8082                	ret

00000000000005d2 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 5d2:	03100893          	li	a7,49
 ecall
 5d6:	00000073          	ecall
 ret
 5da:	8082                	ret

00000000000005dc <dup>:
.global dup
dup:
 li a7, SYS_dup
 5dc:	48dd                	li	a7,23
 ecall
 5de:	00000073          	ecall
 ret
 5e2:	8082                	ret

00000000000005e4 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 5e4:	0ac00893          	li	a7,172
 ecall
 5e8:	00000073          	ecall
 ret
 5ec:	8082                	ret

00000000000005ee <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 5ee:	1f800893          	li	a7,504
 ecall
 5f2:	00000073          	ecall
 ret
 5f6:	8082                	ret

00000000000005f8 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 5f8:	1f900893          	li	a7,505
 ecall
 5fc:	00000073          	ecall
 ret
 600:	8082                	ret

0000000000000602 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 602:	1fa00893          	li	a7,506
 ecall
 606:	00000073          	ecall
 ret
 60a:	8082                	ret

000000000000060c <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 60c:	20000893          	li	a7,512
 ecall
 610:	00000073          	ecall
 ret
 614:	8082                	ret

0000000000000616 <dev>:
.global dev
dev:
 li a7, SYS_dev
 616:	20100893          	li	a7,513
 ecall
 61a:	00000073          	ecall
 ret
 61e:	8082                	ret

0000000000000620 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 620:	20200893          	li	a7,514
 ecall
 624:	00000073          	ecall
 ret
 628:	8082                	ret

000000000000062a <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 62a:	48c5                	li	a7,17
 ecall
 62c:	00000073          	ecall
 ret
 630:	8082                	ret

0000000000000632 <remove>:
.global remove
remove:
 li a7, SYS_remove
 632:	1fd00893          	li	a7,509
 ecall
 636:	00000073          	ecall
 ret
 63a:	8082                	ret

000000000000063c <trace>:
.global trace
trace:
 li a7, SYS_trace
 63c:	1fe00893          	li	a7,510
 ecall
 640:	00000073          	ecall
 ret
 644:	8082                	ret

0000000000000646 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 646:	1ff00893          	li	a7,511
 ecall
 64a:	00000073          	ecall
 ret
 64e:	8082                	ret

0000000000000650 <rename>:
.global rename
rename:
 li a7, SYS_rename
 650:	20300893          	li	a7,515
 ecall
 654:	00000073          	ecall
 ret
 658:	8082                	ret

000000000000065a <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 65a:	0d200893          	li	a7,210
 ecall
 65e:	00000073          	ecall
 ret
 662:	8082                	ret

0000000000000664 <times>:
.global times
times:
 li a7, SYS_times
 664:	09900893          	li	a7,153
 ecall
 668:	00000073          	ecall
 ret
 66c:	8082                	ret

000000000000066e <uname>:
.global uname
uname:
 li a7, SYS_uname
 66e:	0a000893          	li	a7,160
 ecall
 672:	00000073          	ecall
 ret
 676:	8082                	ret

0000000000000678 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 678:	1101                	addi	sp,sp,-32
 67a:	ec06                	sd	ra,24(sp)
 67c:	e822                	sd	s0,16(sp)
 67e:	1000                	addi	s0,sp,32
 680:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 684:	4605                	li	a2,1
 686:	fef40593          	addi	a1,s0,-17
 68a:	00000097          	auipc	ra,0x0
 68e:	f02080e7          	jalr	-254(ra) # 58c <write>
}
 692:	60e2                	ld	ra,24(sp)
 694:	6442                	ld	s0,16(sp)
 696:	6105                	addi	sp,sp,32
 698:	8082                	ret

000000000000069a <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 69a:	7139                	addi	sp,sp,-64
 69c:	fc06                	sd	ra,56(sp)
 69e:	f822                	sd	s0,48(sp)
 6a0:	f426                	sd	s1,40(sp)
 6a2:	ec4e                	sd	s3,24(sp)
 6a4:	0080                	addi	s0,sp,64
 6a6:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 6a8:	c299                	beqz	a3,6ae <printint+0x14>
 6aa:	0805c963          	bltz	a1,73c <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 6ae:	2581                	sext.w	a1,a1
  neg = 0;
 6b0:	4881                	li	a7,0
  }

  i = 0;
 6b2:	fc040993          	addi	s3,s0,-64
  neg = 0;
 6b6:	86ce                	mv	a3,s3
  i = 0;
 6b8:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 6ba:	2601                	sext.w	a2,a2
 6bc:	00000517          	auipc	a0,0x0
 6c0:	4d450513          	addi	a0,a0,1236 # b90 <digits>
 6c4:	883a                	mv	a6,a4
 6c6:	2705                	addiw	a4,a4,1
 6c8:	02c5f7bb          	remuw	a5,a1,a2
 6cc:	1782                	slli	a5,a5,0x20
 6ce:	9381                	srli	a5,a5,0x20
 6d0:	97aa                	add	a5,a5,a0
 6d2:	0007c783          	lbu	a5,0(a5)
 6d6:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 6da:	0005879b          	sext.w	a5,a1
 6de:	02c5d5bb          	divuw	a1,a1,a2
 6e2:	0685                	addi	a3,a3,1
 6e4:	fec7f0e3          	bgeu	a5,a2,6c4 <printint+0x2a>
  if(neg)
 6e8:	00088c63          	beqz	a7,700 <printint+0x66>
    buf[i++] = '-';
 6ec:	fd070793          	addi	a5,a4,-48
 6f0:	00878733          	add	a4,a5,s0
 6f4:	02d00793          	li	a5,45
 6f8:	fef70823          	sb	a5,-16(a4)
 6fc:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 700:	02e05863          	blez	a4,730 <printint+0x96>
 704:	f04a                	sd	s2,32(sp)
 706:	fc040913          	addi	s2,s0,-64
 70a:	993a                	add	s2,s2,a4
 70c:	19fd                	addi	s3,s3,-1
 70e:	99ba                	add	s3,s3,a4
 710:	377d                	addiw	a4,a4,-1
 712:	1702                	slli	a4,a4,0x20
 714:	9301                	srli	a4,a4,0x20
 716:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 71a:	fff94583          	lbu	a1,-1(s2)
 71e:	8526                	mv	a0,s1
 720:	00000097          	auipc	ra,0x0
 724:	f58080e7          	jalr	-168(ra) # 678 <putc>
  while(--i >= 0)
 728:	197d                	addi	s2,s2,-1
 72a:	ff3918e3          	bne	s2,s3,71a <printint+0x80>
 72e:	7902                	ld	s2,32(sp)
}
 730:	70e2                	ld	ra,56(sp)
 732:	7442                	ld	s0,48(sp)
 734:	74a2                	ld	s1,40(sp)
 736:	69e2                	ld	s3,24(sp)
 738:	6121                	addi	sp,sp,64
 73a:	8082                	ret
    x = -xx;
 73c:	40b005bb          	negw	a1,a1
    neg = 1;
 740:	4885                	li	a7,1
    x = -xx;
 742:	bf85                	j	6b2 <printint+0x18>

0000000000000744 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 744:	715d                	addi	sp,sp,-80
 746:	e486                	sd	ra,72(sp)
 748:	e0a2                	sd	s0,64(sp)
 74a:	f84a                	sd	s2,48(sp)
 74c:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 74e:	0005c903          	lbu	s2,0(a1)
 752:	1a090a63          	beqz	s2,906 <vprintf+0x1c2>
 756:	fc26                	sd	s1,56(sp)
 758:	f44e                	sd	s3,40(sp)
 75a:	f052                	sd	s4,32(sp)
 75c:	ec56                	sd	s5,24(sp)
 75e:	e85a                	sd	s6,16(sp)
 760:	e45e                	sd	s7,8(sp)
 762:	8aaa                	mv	s5,a0
 764:	8bb2                	mv	s7,a2
 766:	00158493          	addi	s1,a1,1
  state = 0;
 76a:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 76c:	02500a13          	li	s4,37
 770:	4b55                	li	s6,21
 772:	a839                	j	790 <vprintf+0x4c>
        putc(fd, c);
 774:	85ca                	mv	a1,s2
 776:	8556                	mv	a0,s5
 778:	00000097          	auipc	ra,0x0
 77c:	f00080e7          	jalr	-256(ra) # 678 <putc>
 780:	a019                	j	786 <vprintf+0x42>
    } else if(state == '%'){
 782:	01498d63          	beq	s3,s4,79c <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 786:	0485                	addi	s1,s1,1
 788:	fff4c903          	lbu	s2,-1(s1)
 78c:	16090763          	beqz	s2,8fa <vprintf+0x1b6>
    if(state == 0){
 790:	fe0999e3          	bnez	s3,782 <vprintf+0x3e>
      if(c == '%'){
 794:	ff4910e3          	bne	s2,s4,774 <vprintf+0x30>
        state = '%';
 798:	89d2                	mv	s3,s4
 79a:	b7f5                	j	786 <vprintf+0x42>
      if(c == 'd'){
 79c:	13490463          	beq	s2,s4,8c4 <vprintf+0x180>
 7a0:	f9d9079b          	addiw	a5,s2,-99
 7a4:	0ff7f793          	zext.b	a5,a5
 7a8:	12fb6763          	bltu	s6,a5,8d6 <vprintf+0x192>
 7ac:	f9d9079b          	addiw	a5,s2,-99
 7b0:	0ff7f713          	zext.b	a4,a5
 7b4:	12eb6163          	bltu	s6,a4,8d6 <vprintf+0x192>
 7b8:	00271793          	slli	a5,a4,0x2
 7bc:	00000717          	auipc	a4,0x0
 7c0:	37c70713          	addi	a4,a4,892 # b38 <malloc+0x142>
 7c4:	97ba                	add	a5,a5,a4
 7c6:	439c                	lw	a5,0(a5)
 7c8:	97ba                	add	a5,a5,a4
 7ca:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 7cc:	008b8913          	addi	s2,s7,8
 7d0:	4685                	li	a3,1
 7d2:	4629                	li	a2,10
 7d4:	000ba583          	lw	a1,0(s7)
 7d8:	8556                	mv	a0,s5
 7da:	00000097          	auipc	ra,0x0
 7de:	ec0080e7          	jalr	-320(ra) # 69a <printint>
 7e2:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 7e4:	4981                	li	s3,0
 7e6:	b745                	j	786 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 7e8:	008b8913          	addi	s2,s7,8
 7ec:	4681                	li	a3,0
 7ee:	4629                	li	a2,10
 7f0:	000ba583          	lw	a1,0(s7)
 7f4:	8556                	mv	a0,s5
 7f6:	00000097          	auipc	ra,0x0
 7fa:	ea4080e7          	jalr	-348(ra) # 69a <printint>
 7fe:	8bca                	mv	s7,s2
      state = 0;
 800:	4981                	li	s3,0
 802:	b751                	j	786 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 804:	008b8913          	addi	s2,s7,8
 808:	4681                	li	a3,0
 80a:	4641                	li	a2,16
 80c:	000ba583          	lw	a1,0(s7)
 810:	8556                	mv	a0,s5
 812:	00000097          	auipc	ra,0x0
 816:	e88080e7          	jalr	-376(ra) # 69a <printint>
 81a:	8bca                	mv	s7,s2
      state = 0;
 81c:	4981                	li	s3,0
 81e:	b7a5                	j	786 <vprintf+0x42>
 820:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 822:	008b8c13          	addi	s8,s7,8
 826:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 82a:	03000593          	li	a1,48
 82e:	8556                	mv	a0,s5
 830:	00000097          	auipc	ra,0x0
 834:	e48080e7          	jalr	-440(ra) # 678 <putc>
  putc(fd, 'x');
 838:	07800593          	li	a1,120
 83c:	8556                	mv	a0,s5
 83e:	00000097          	auipc	ra,0x0
 842:	e3a080e7          	jalr	-454(ra) # 678 <putc>
 846:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 848:	00000b97          	auipc	s7,0x0
 84c:	348b8b93          	addi	s7,s7,840 # b90 <digits>
 850:	03c9d793          	srli	a5,s3,0x3c
 854:	97de                	add	a5,a5,s7
 856:	0007c583          	lbu	a1,0(a5)
 85a:	8556                	mv	a0,s5
 85c:	00000097          	auipc	ra,0x0
 860:	e1c080e7          	jalr	-484(ra) # 678 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 864:	0992                	slli	s3,s3,0x4
 866:	397d                	addiw	s2,s2,-1
 868:	fe0914e3          	bnez	s2,850 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 86c:	8be2                	mv	s7,s8
      state = 0;
 86e:	4981                	li	s3,0
 870:	6c02                	ld	s8,0(sp)
 872:	bf11                	j	786 <vprintf+0x42>
        s = va_arg(ap, char*);
 874:	008b8993          	addi	s3,s7,8
 878:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 87c:	02090163          	beqz	s2,89e <vprintf+0x15a>
        while(*s != 0){
 880:	00094583          	lbu	a1,0(s2)
 884:	c9a5                	beqz	a1,8f4 <vprintf+0x1b0>
          putc(fd, *s);
 886:	8556                	mv	a0,s5
 888:	00000097          	auipc	ra,0x0
 88c:	df0080e7          	jalr	-528(ra) # 678 <putc>
          s++;
 890:	0905                	addi	s2,s2,1
        while(*s != 0){
 892:	00094583          	lbu	a1,0(s2)
 896:	f9e5                	bnez	a1,886 <vprintf+0x142>
        s = va_arg(ap, char*);
 898:	8bce                	mv	s7,s3
      state = 0;
 89a:	4981                	li	s3,0
 89c:	b5ed                	j	786 <vprintf+0x42>
          s = "(null)";
 89e:	00000917          	auipc	s2,0x0
 8a2:	29290913          	addi	s2,s2,658 # b30 <malloc+0x13a>
        while(*s != 0){
 8a6:	02800593          	li	a1,40
 8aa:	bff1                	j	886 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 8ac:	008b8913          	addi	s2,s7,8
 8b0:	000bc583          	lbu	a1,0(s7)
 8b4:	8556                	mv	a0,s5
 8b6:	00000097          	auipc	ra,0x0
 8ba:	dc2080e7          	jalr	-574(ra) # 678 <putc>
 8be:	8bca                	mv	s7,s2
      state = 0;
 8c0:	4981                	li	s3,0
 8c2:	b5d1                	j	786 <vprintf+0x42>
        putc(fd, c);
 8c4:	02500593          	li	a1,37
 8c8:	8556                	mv	a0,s5
 8ca:	00000097          	auipc	ra,0x0
 8ce:	dae080e7          	jalr	-594(ra) # 678 <putc>
      state = 0;
 8d2:	4981                	li	s3,0
 8d4:	bd4d                	j	786 <vprintf+0x42>
        putc(fd, '%');
 8d6:	02500593          	li	a1,37
 8da:	8556                	mv	a0,s5
 8dc:	00000097          	auipc	ra,0x0
 8e0:	d9c080e7          	jalr	-612(ra) # 678 <putc>
        putc(fd, c);
 8e4:	85ca                	mv	a1,s2
 8e6:	8556                	mv	a0,s5
 8e8:	00000097          	auipc	ra,0x0
 8ec:	d90080e7          	jalr	-624(ra) # 678 <putc>
      state = 0;
 8f0:	4981                	li	s3,0
 8f2:	bd51                	j	786 <vprintf+0x42>
        s = va_arg(ap, char*);
 8f4:	8bce                	mv	s7,s3
      state = 0;
 8f6:	4981                	li	s3,0
 8f8:	b579                	j	786 <vprintf+0x42>
 8fa:	74e2                	ld	s1,56(sp)
 8fc:	79a2                	ld	s3,40(sp)
 8fe:	7a02                	ld	s4,32(sp)
 900:	6ae2                	ld	s5,24(sp)
 902:	6b42                	ld	s6,16(sp)
 904:	6ba2                	ld	s7,8(sp)
    }
  }
}
 906:	60a6                	ld	ra,72(sp)
 908:	6406                	ld	s0,64(sp)
 90a:	7942                	ld	s2,48(sp)
 90c:	6161                	addi	sp,sp,80
 90e:	8082                	ret

0000000000000910 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 910:	715d                	addi	sp,sp,-80
 912:	ec06                	sd	ra,24(sp)
 914:	e822                	sd	s0,16(sp)
 916:	1000                	addi	s0,sp,32
 918:	e010                	sd	a2,0(s0)
 91a:	e414                	sd	a3,8(s0)
 91c:	e818                	sd	a4,16(s0)
 91e:	ec1c                	sd	a5,24(s0)
 920:	03043023          	sd	a6,32(s0)
 924:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 928:	8622                	mv	a2,s0
 92a:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 92e:	00000097          	auipc	ra,0x0
 932:	e16080e7          	jalr	-490(ra) # 744 <vprintf>
}
 936:	60e2                	ld	ra,24(sp)
 938:	6442                	ld	s0,16(sp)
 93a:	6161                	addi	sp,sp,80
 93c:	8082                	ret

000000000000093e <printf>:

void
printf(const char *fmt, ...)
{
 93e:	711d                	addi	sp,sp,-96
 940:	ec06                	sd	ra,24(sp)
 942:	e822                	sd	s0,16(sp)
 944:	1000                	addi	s0,sp,32
 946:	e40c                	sd	a1,8(s0)
 948:	e810                	sd	a2,16(s0)
 94a:	ec14                	sd	a3,24(s0)
 94c:	f018                	sd	a4,32(s0)
 94e:	f41c                	sd	a5,40(s0)
 950:	03043823          	sd	a6,48(s0)
 954:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 958:	00840613          	addi	a2,s0,8
 95c:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 960:	85aa                	mv	a1,a0
 962:	4505                	li	a0,1
 964:	00000097          	auipc	ra,0x0
 968:	de0080e7          	jalr	-544(ra) # 744 <vprintf>
}
 96c:	60e2                	ld	ra,24(sp)
 96e:	6442                	ld	s0,16(sp)
 970:	6125                	addi	sp,sp,96
 972:	8082                	ret

0000000000000974 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 974:	1141                	addi	sp,sp,-16
 976:	e422                	sd	s0,8(sp)
 978:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 97a:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 97e:	00001797          	auipc	a5,0x1
 982:	af27b783          	ld	a5,-1294(a5) # 1470 <freep>
 986:	a02d                	j	9b0 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 988:	4618                	lw	a4,8(a2)
 98a:	9f2d                	addw	a4,a4,a1
 98c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 990:	6398                	ld	a4,0(a5)
 992:	6310                	ld	a2,0(a4)
 994:	a83d                	j	9d2 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 996:	ff852703          	lw	a4,-8(a0)
 99a:	9f31                	addw	a4,a4,a2
 99c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 99e:	ff053683          	ld	a3,-16(a0)
 9a2:	a091                	j	9e6 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9a4:	6398                	ld	a4,0(a5)
 9a6:	00e7e463          	bltu	a5,a4,9ae <free+0x3a>
 9aa:	00e6ea63          	bltu	a3,a4,9be <free+0x4a>
{
 9ae:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9b0:	fed7fae3          	bgeu	a5,a3,9a4 <free+0x30>
 9b4:	6398                	ld	a4,0(a5)
 9b6:	00e6e463          	bltu	a3,a4,9be <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9ba:	fee7eae3          	bltu	a5,a4,9ae <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 9be:	ff852583          	lw	a1,-8(a0)
 9c2:	6390                	ld	a2,0(a5)
 9c4:	02059813          	slli	a6,a1,0x20
 9c8:	01c85713          	srli	a4,a6,0x1c
 9cc:	9736                	add	a4,a4,a3
 9ce:	fae60de3          	beq	a2,a4,988 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 9d2:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 9d6:	4790                	lw	a2,8(a5)
 9d8:	02061593          	slli	a1,a2,0x20
 9dc:	01c5d713          	srli	a4,a1,0x1c
 9e0:	973e                	add	a4,a4,a5
 9e2:	fae68ae3          	beq	a3,a4,996 <free+0x22>
    p->s.ptr = bp->s.ptr;
 9e6:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 9e8:	00001717          	auipc	a4,0x1
 9ec:	a8f73423          	sd	a5,-1400(a4) # 1470 <freep>
}
 9f0:	6422                	ld	s0,8(sp)
 9f2:	0141                	addi	sp,sp,16
 9f4:	8082                	ret

00000000000009f6 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 9f6:	7139                	addi	sp,sp,-64
 9f8:	fc06                	sd	ra,56(sp)
 9fa:	f822                	sd	s0,48(sp)
 9fc:	f426                	sd	s1,40(sp)
 9fe:	ec4e                	sd	s3,24(sp)
 a00:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a02:	02051493          	slli	s1,a0,0x20
 a06:	9081                	srli	s1,s1,0x20
 a08:	04bd                	addi	s1,s1,15
 a0a:	8091                	srli	s1,s1,0x4
 a0c:	0014899b          	addiw	s3,s1,1
 a10:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 a12:	00001517          	auipc	a0,0x1
 a16:	a5e53503          	ld	a0,-1442(a0) # 1470 <freep>
 a1a:	c915                	beqz	a0,a4e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a1c:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a1e:	4798                	lw	a4,8(a5)
 a20:	08977f63          	bgeu	a4,s1,abe <malloc+0xc8>
 a24:	f04a                	sd	s2,32(sp)
 a26:	e852                	sd	s4,16(sp)
 a28:	e456                	sd	s5,8(sp)
 a2a:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 a2c:	8a4e                	mv	s4,s3
 a2e:	0009871b          	sext.w	a4,s3
 a32:	6685                	lui	a3,0x1
 a34:	00d77363          	bgeu	a4,a3,a3a <malloc+0x44>
 a38:	6a05                	lui	s4,0x1
 a3a:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a3e:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a42:	00001917          	auipc	s2,0x1
 a46:	a2e90913          	addi	s2,s2,-1490 # 1470 <freep>
  if(p == (char*)-1)
 a4a:	5afd                	li	s5,-1
 a4c:	a099                	j	a92 <malloc+0x9c>
 a4e:	f04a                	sd	s2,32(sp)
 a50:	e852                	sd	s4,16(sp)
 a52:	e456                	sd	s5,8(sp)
 a54:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 a56:	00001717          	auipc	a4,0x1
 a5a:	a1a70713          	addi	a4,a4,-1510 # 1470 <freep>
 a5e:	00001797          	auipc	a5,0x1
 a62:	a1a78793          	addi	a5,a5,-1510 # 1478 <base>
 a66:	e31c                	sd	a5,0(a4)
 a68:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 a6a:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 a6e:	bf7d                	j	a2c <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 a70:	6398                	ld	a4,0(a5)
 a72:	e118                	sd	a4,0(a0)
 a74:	a08d                	j	ad6 <malloc+0xe0>
  hp->s.size = nu;
 a76:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 a7a:	0541                	addi	a0,a0,16
 a7c:	00000097          	auipc	ra,0x0
 a80:	ef8080e7          	jalr	-264(ra) # 974 <free>
  return freep;
 a84:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 a88:	c13d                	beqz	a0,aee <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a8a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a8c:	4798                	lw	a4,8(a5)
 a8e:	02977463          	bgeu	a4,s1,ab6 <malloc+0xc0>
    if(p == freep)
 a92:	00093703          	ld	a4,0(s2)
 a96:	853e                	mv	a0,a5
 a98:	fef719e3          	bne	a4,a5,a8a <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 a9c:	8552                	mv	a0,s4
 a9e:	00000097          	auipc	ra,0x0
 aa2:	b50080e7          	jalr	-1200(ra) # 5ee <sbrk>
  if(p == (char*)-1)
 aa6:	fd5518e3          	bne	a0,s5,a76 <malloc+0x80>
        return 0;
 aaa:	4501                	li	a0,0
 aac:	7902                	ld	s2,32(sp)
 aae:	6a42                	ld	s4,16(sp)
 ab0:	6aa2                	ld	s5,8(sp)
 ab2:	6b02                	ld	s6,0(sp)
 ab4:	a03d                	j	ae2 <malloc+0xec>
 ab6:	7902                	ld	s2,32(sp)
 ab8:	6a42                	ld	s4,16(sp)
 aba:	6aa2                	ld	s5,8(sp)
 abc:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 abe:	fae489e3          	beq	s1,a4,a70 <malloc+0x7a>
        p->s.size -= nunits;
 ac2:	4137073b          	subw	a4,a4,s3
 ac6:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ac8:	02071693          	slli	a3,a4,0x20
 acc:	01c6d713          	srli	a4,a3,0x1c
 ad0:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 ad2:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 ad6:	00001717          	auipc	a4,0x1
 ada:	98a73d23          	sd	a0,-1638(a4) # 1470 <freep>
      return (void*)(p + 1);
 ade:	01078513          	addi	a0,a5,16
  }
}
 ae2:	70e2                	ld	ra,56(sp)
 ae4:	7442                	ld	s0,48(sp)
 ae6:	74a2                	ld	s1,40(sp)
 ae8:	69e2                	ld	s3,24(sp)
 aea:	6121                	addi	sp,sp,64
 aec:	8082                	ret
 aee:	7902                	ld	s2,32(sp)
 af0:	6a42                	ld	s4,16(sp)
 af2:	6aa2                	ld	s5,8(sp)
 af4:	6b02                	ld	s6,0(sp)
 af6:	b7f5                	j	ae2 <malloc+0xec>
