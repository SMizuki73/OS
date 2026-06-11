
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
 140:	f5ca8a93          	addi	s5,s5,-164 # 1098 <buf>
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
 1ba:	ee250513          	addi	a0,a0,-286 # 1098 <buf>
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
 25e:	8c658593          	addi	a1,a1,-1850 # b20 <malloc+0x102>
 262:	4509                	li	a0,2
 264:	00000097          	auipc	ra,0x0
 268:	6d4080e7          	jalr	1748(ra) # 938 <fprintf>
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
 294:	8b050513          	addi	a0,a0,-1872 # b40 <malloc+0x122>
 298:	00000097          	auipc	ra,0x0
 29c:	6ce080e7          	jalr	1742(ra) # 966 <printf>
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

00000000000005e4 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 5e4:	02100893          	li	a7,33
 ecall
 5e8:	00000073          	ecall
 ret
 5ec:	8082                	ret

00000000000005ee <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 5ee:	0ac00893          	li	a7,172
 ecall
 5f2:	00000073          	ecall
 ret
 5f6:	8082                	ret

00000000000005f8 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 5f8:	1f800893          	li	a7,504
 ecall
 5fc:	00000073          	ecall
 ret
 600:	8082                	ret

0000000000000602 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 602:	1f900893          	li	a7,505
 ecall
 606:	00000073          	ecall
 ret
 60a:	8082                	ret

000000000000060c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 60c:	1fa00893          	li	a7,506
 ecall
 610:	00000073          	ecall
 ret
 614:	8082                	ret

0000000000000616 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 616:	20000893          	li	a7,512
 ecall
 61a:	00000073          	ecall
 ret
 61e:	8082                	ret

0000000000000620 <dev>:
.global dev
dev:
 li a7, SYS_dev
 620:	20100893          	li	a7,513
 ecall
 624:	00000073          	ecall
 ret
 628:	8082                	ret

000000000000062a <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 62a:	20200893          	li	a7,514
 ecall
 62e:	00000073          	ecall
 ret
 632:	8082                	ret

0000000000000634 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 634:	48c5                	li	a7,17
 ecall
 636:	00000073          	ecall
 ret
 63a:	8082                	ret

000000000000063c <remove>:
.global remove
remove:
 li a7, SYS_remove
 63c:	1fd00893          	li	a7,509
 ecall
 640:	00000073          	ecall
 ret
 644:	8082                	ret

0000000000000646 <trace>:
.global trace
trace:
 li a7, SYS_trace
 646:	1fe00893          	li	a7,510
 ecall
 64a:	00000073          	ecall
 ret
 64e:	8082                	ret

0000000000000650 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 650:	1ff00893          	li	a7,511
 ecall
 654:	00000073          	ecall
 ret
 658:	8082                	ret

000000000000065a <rename>:
.global rename
rename:
 li a7, SYS_rename
 65a:	20300893          	li	a7,515
 ecall
 65e:	00000073          	ecall
 ret
 662:	8082                	ret

0000000000000664 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 664:	0d200893          	li	a7,210
 ecall
 668:	00000073          	ecall
 ret
 66c:	8082                	ret

000000000000066e <times>:
.global times
times:
 li a7, SYS_times
 66e:	09900893          	li	a7,153
 ecall
 672:	00000073          	ecall
 ret
 676:	8082                	ret

0000000000000678 <uname>:
.global uname
uname:
 li a7, SYS_uname
 678:	0a000893          	li	a7,160
 ecall
 67c:	00000073          	ecall
 ret
 680:	8082                	ret

0000000000000682 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 682:	19000893          	li	a7,400
 ecall
 686:	00000073          	ecall
 ret
 68a:	8082                	ret

000000000000068c <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 68c:	19100893          	li	a7,401
 ecall
 690:	00000073          	ecall
 ret
 694:	8082                	ret

0000000000000696 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 696:	19200893          	li	a7,402
 ecall
 69a:	00000073          	ecall
 ret
 69e:	8082                	ret

00000000000006a0 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 6a0:	1101                	addi	sp,sp,-32
 6a2:	ec06                	sd	ra,24(sp)
 6a4:	e822                	sd	s0,16(sp)
 6a6:	1000                	addi	s0,sp,32
 6a8:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 6ac:	4605                	li	a2,1
 6ae:	fef40593          	addi	a1,s0,-17
 6b2:	00000097          	auipc	ra,0x0
 6b6:	eda080e7          	jalr	-294(ra) # 58c <write>
}
 6ba:	60e2                	ld	ra,24(sp)
 6bc:	6442                	ld	s0,16(sp)
 6be:	6105                	addi	sp,sp,32
 6c0:	8082                	ret

00000000000006c2 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 6c2:	7139                	addi	sp,sp,-64
 6c4:	fc06                	sd	ra,56(sp)
 6c6:	f822                	sd	s0,48(sp)
 6c8:	f426                	sd	s1,40(sp)
 6ca:	ec4e                	sd	s3,24(sp)
 6cc:	0080                	addi	s0,sp,64
 6ce:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 6d0:	c299                	beqz	a3,6d6 <printint+0x14>
 6d2:	0805c963          	bltz	a1,764 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 6d6:	2581                	sext.w	a1,a1
  neg = 0;
 6d8:	4881                	li	a7,0
  }

  i = 0;
 6da:	fc040993          	addi	s3,s0,-64
  neg = 0;
 6de:	86ce                	mv	a3,s3
  i = 0;
 6e0:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 6e2:	2601                	sext.w	a2,a2
 6e4:	00000517          	auipc	a0,0x0
 6e8:	4d450513          	addi	a0,a0,1236 # bb8 <digits>
 6ec:	883a                	mv	a6,a4
 6ee:	2705                	addiw	a4,a4,1
 6f0:	02c5f7bb          	remuw	a5,a1,a2
 6f4:	1782                	slli	a5,a5,0x20
 6f6:	9381                	srli	a5,a5,0x20
 6f8:	97aa                	add	a5,a5,a0
 6fa:	0007c783          	lbu	a5,0(a5)
 6fe:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 702:	0005879b          	sext.w	a5,a1
 706:	02c5d5bb          	divuw	a1,a1,a2
 70a:	0685                	addi	a3,a3,1
 70c:	fec7f0e3          	bgeu	a5,a2,6ec <printint+0x2a>
  if(neg)
 710:	00088c63          	beqz	a7,728 <printint+0x66>
    buf[i++] = '-';
 714:	fd070793          	addi	a5,a4,-48
 718:	00878733          	add	a4,a5,s0
 71c:	02d00793          	li	a5,45
 720:	fef70823          	sb	a5,-16(a4)
 724:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 728:	02e05863          	blez	a4,758 <printint+0x96>
 72c:	f04a                	sd	s2,32(sp)
 72e:	fc040913          	addi	s2,s0,-64
 732:	993a                	add	s2,s2,a4
 734:	19fd                	addi	s3,s3,-1
 736:	99ba                	add	s3,s3,a4
 738:	377d                	addiw	a4,a4,-1
 73a:	1702                	slli	a4,a4,0x20
 73c:	9301                	srli	a4,a4,0x20
 73e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 742:	fff94583          	lbu	a1,-1(s2)
 746:	8526                	mv	a0,s1
 748:	00000097          	auipc	ra,0x0
 74c:	f58080e7          	jalr	-168(ra) # 6a0 <putc>
  while(--i >= 0)
 750:	197d                	addi	s2,s2,-1
 752:	ff3918e3          	bne	s2,s3,742 <printint+0x80>
 756:	7902                	ld	s2,32(sp)
}
 758:	70e2                	ld	ra,56(sp)
 75a:	7442                	ld	s0,48(sp)
 75c:	74a2                	ld	s1,40(sp)
 75e:	69e2                	ld	s3,24(sp)
 760:	6121                	addi	sp,sp,64
 762:	8082                	ret
    x = -xx;
 764:	40b005bb          	negw	a1,a1
    neg = 1;
 768:	4885                	li	a7,1
    x = -xx;
 76a:	bf85                	j	6da <printint+0x18>

000000000000076c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 76c:	715d                	addi	sp,sp,-80
 76e:	e486                	sd	ra,72(sp)
 770:	e0a2                	sd	s0,64(sp)
 772:	f84a                	sd	s2,48(sp)
 774:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 776:	0005c903          	lbu	s2,0(a1)
 77a:	1a090a63          	beqz	s2,92e <vprintf+0x1c2>
 77e:	fc26                	sd	s1,56(sp)
 780:	f44e                	sd	s3,40(sp)
 782:	f052                	sd	s4,32(sp)
 784:	ec56                	sd	s5,24(sp)
 786:	e85a                	sd	s6,16(sp)
 788:	e45e                	sd	s7,8(sp)
 78a:	8aaa                	mv	s5,a0
 78c:	8bb2                	mv	s7,a2
 78e:	00158493          	addi	s1,a1,1
  state = 0;
 792:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 794:	02500a13          	li	s4,37
 798:	4b55                	li	s6,21
 79a:	a839                	j	7b8 <vprintf+0x4c>
        putc(fd, c);
 79c:	85ca                	mv	a1,s2
 79e:	8556                	mv	a0,s5
 7a0:	00000097          	auipc	ra,0x0
 7a4:	f00080e7          	jalr	-256(ra) # 6a0 <putc>
 7a8:	a019                	j	7ae <vprintf+0x42>
    } else if(state == '%'){
 7aa:	01498d63          	beq	s3,s4,7c4 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 7ae:	0485                	addi	s1,s1,1
 7b0:	fff4c903          	lbu	s2,-1(s1)
 7b4:	16090763          	beqz	s2,922 <vprintf+0x1b6>
    if(state == 0){
 7b8:	fe0999e3          	bnez	s3,7aa <vprintf+0x3e>
      if(c == '%'){
 7bc:	ff4910e3          	bne	s2,s4,79c <vprintf+0x30>
        state = '%';
 7c0:	89d2                	mv	s3,s4
 7c2:	b7f5                	j	7ae <vprintf+0x42>
      if(c == 'd'){
 7c4:	13490463          	beq	s2,s4,8ec <vprintf+0x180>
 7c8:	f9d9079b          	addiw	a5,s2,-99
 7cc:	0ff7f793          	zext.b	a5,a5
 7d0:	12fb6763          	bltu	s6,a5,8fe <vprintf+0x192>
 7d4:	f9d9079b          	addiw	a5,s2,-99
 7d8:	0ff7f713          	zext.b	a4,a5
 7dc:	12eb6163          	bltu	s6,a4,8fe <vprintf+0x192>
 7e0:	00271793          	slli	a5,a4,0x2
 7e4:	00000717          	auipc	a4,0x0
 7e8:	37c70713          	addi	a4,a4,892 # b60 <malloc+0x142>
 7ec:	97ba                	add	a5,a5,a4
 7ee:	439c                	lw	a5,0(a5)
 7f0:	97ba                	add	a5,a5,a4
 7f2:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 7f4:	008b8913          	addi	s2,s7,8
 7f8:	4685                	li	a3,1
 7fa:	4629                	li	a2,10
 7fc:	000ba583          	lw	a1,0(s7)
 800:	8556                	mv	a0,s5
 802:	00000097          	auipc	ra,0x0
 806:	ec0080e7          	jalr	-320(ra) # 6c2 <printint>
 80a:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 80c:	4981                	li	s3,0
 80e:	b745                	j	7ae <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 810:	008b8913          	addi	s2,s7,8
 814:	4681                	li	a3,0
 816:	4629                	li	a2,10
 818:	000ba583          	lw	a1,0(s7)
 81c:	8556                	mv	a0,s5
 81e:	00000097          	auipc	ra,0x0
 822:	ea4080e7          	jalr	-348(ra) # 6c2 <printint>
 826:	8bca                	mv	s7,s2
      state = 0;
 828:	4981                	li	s3,0
 82a:	b751                	j	7ae <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 82c:	008b8913          	addi	s2,s7,8
 830:	4681                	li	a3,0
 832:	4641                	li	a2,16
 834:	000ba583          	lw	a1,0(s7)
 838:	8556                	mv	a0,s5
 83a:	00000097          	auipc	ra,0x0
 83e:	e88080e7          	jalr	-376(ra) # 6c2 <printint>
 842:	8bca                	mv	s7,s2
      state = 0;
 844:	4981                	li	s3,0
 846:	b7a5                	j	7ae <vprintf+0x42>
 848:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 84a:	008b8c13          	addi	s8,s7,8
 84e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 852:	03000593          	li	a1,48
 856:	8556                	mv	a0,s5
 858:	00000097          	auipc	ra,0x0
 85c:	e48080e7          	jalr	-440(ra) # 6a0 <putc>
  putc(fd, 'x');
 860:	07800593          	li	a1,120
 864:	8556                	mv	a0,s5
 866:	00000097          	auipc	ra,0x0
 86a:	e3a080e7          	jalr	-454(ra) # 6a0 <putc>
 86e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 870:	00000b97          	auipc	s7,0x0
 874:	348b8b93          	addi	s7,s7,840 # bb8 <digits>
 878:	03c9d793          	srli	a5,s3,0x3c
 87c:	97de                	add	a5,a5,s7
 87e:	0007c583          	lbu	a1,0(a5)
 882:	8556                	mv	a0,s5
 884:	00000097          	auipc	ra,0x0
 888:	e1c080e7          	jalr	-484(ra) # 6a0 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 88c:	0992                	slli	s3,s3,0x4
 88e:	397d                	addiw	s2,s2,-1
 890:	fe0914e3          	bnez	s2,878 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 894:	8be2                	mv	s7,s8
      state = 0;
 896:	4981                	li	s3,0
 898:	6c02                	ld	s8,0(sp)
 89a:	bf11                	j	7ae <vprintf+0x42>
        s = va_arg(ap, char*);
 89c:	008b8993          	addi	s3,s7,8
 8a0:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 8a4:	02090163          	beqz	s2,8c6 <vprintf+0x15a>
        while(*s != 0){
 8a8:	00094583          	lbu	a1,0(s2)
 8ac:	c9a5                	beqz	a1,91c <vprintf+0x1b0>
          putc(fd, *s);
 8ae:	8556                	mv	a0,s5
 8b0:	00000097          	auipc	ra,0x0
 8b4:	df0080e7          	jalr	-528(ra) # 6a0 <putc>
          s++;
 8b8:	0905                	addi	s2,s2,1
        while(*s != 0){
 8ba:	00094583          	lbu	a1,0(s2)
 8be:	f9e5                	bnez	a1,8ae <vprintf+0x142>
        s = va_arg(ap, char*);
 8c0:	8bce                	mv	s7,s3
      state = 0;
 8c2:	4981                	li	s3,0
 8c4:	b5ed                	j	7ae <vprintf+0x42>
          s = "(null)";
 8c6:	00000917          	auipc	s2,0x0
 8ca:	29290913          	addi	s2,s2,658 # b58 <malloc+0x13a>
        while(*s != 0){
 8ce:	02800593          	li	a1,40
 8d2:	bff1                	j	8ae <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 8d4:	008b8913          	addi	s2,s7,8
 8d8:	000bc583          	lbu	a1,0(s7)
 8dc:	8556                	mv	a0,s5
 8de:	00000097          	auipc	ra,0x0
 8e2:	dc2080e7          	jalr	-574(ra) # 6a0 <putc>
 8e6:	8bca                	mv	s7,s2
      state = 0;
 8e8:	4981                	li	s3,0
 8ea:	b5d1                	j	7ae <vprintf+0x42>
        putc(fd, c);
 8ec:	02500593          	li	a1,37
 8f0:	8556                	mv	a0,s5
 8f2:	00000097          	auipc	ra,0x0
 8f6:	dae080e7          	jalr	-594(ra) # 6a0 <putc>
      state = 0;
 8fa:	4981                	li	s3,0
 8fc:	bd4d                	j	7ae <vprintf+0x42>
        putc(fd, '%');
 8fe:	02500593          	li	a1,37
 902:	8556                	mv	a0,s5
 904:	00000097          	auipc	ra,0x0
 908:	d9c080e7          	jalr	-612(ra) # 6a0 <putc>
        putc(fd, c);
 90c:	85ca                	mv	a1,s2
 90e:	8556                	mv	a0,s5
 910:	00000097          	auipc	ra,0x0
 914:	d90080e7          	jalr	-624(ra) # 6a0 <putc>
      state = 0;
 918:	4981                	li	s3,0
 91a:	bd51                	j	7ae <vprintf+0x42>
        s = va_arg(ap, char*);
 91c:	8bce                	mv	s7,s3
      state = 0;
 91e:	4981                	li	s3,0
 920:	b579                	j	7ae <vprintf+0x42>
 922:	74e2                	ld	s1,56(sp)
 924:	79a2                	ld	s3,40(sp)
 926:	7a02                	ld	s4,32(sp)
 928:	6ae2                	ld	s5,24(sp)
 92a:	6b42                	ld	s6,16(sp)
 92c:	6ba2                	ld	s7,8(sp)
    }
  }
}
 92e:	60a6                	ld	ra,72(sp)
 930:	6406                	ld	s0,64(sp)
 932:	7942                	ld	s2,48(sp)
 934:	6161                	addi	sp,sp,80
 936:	8082                	ret

0000000000000938 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 938:	715d                	addi	sp,sp,-80
 93a:	ec06                	sd	ra,24(sp)
 93c:	e822                	sd	s0,16(sp)
 93e:	1000                	addi	s0,sp,32
 940:	e010                	sd	a2,0(s0)
 942:	e414                	sd	a3,8(s0)
 944:	e818                	sd	a4,16(s0)
 946:	ec1c                	sd	a5,24(s0)
 948:	03043023          	sd	a6,32(s0)
 94c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 950:	8622                	mv	a2,s0
 952:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 956:	00000097          	auipc	ra,0x0
 95a:	e16080e7          	jalr	-490(ra) # 76c <vprintf>
}
 95e:	60e2                	ld	ra,24(sp)
 960:	6442                	ld	s0,16(sp)
 962:	6161                	addi	sp,sp,80
 964:	8082                	ret

0000000000000966 <printf>:

void
printf(const char *fmt, ...)
{
 966:	711d                	addi	sp,sp,-96
 968:	ec06                	sd	ra,24(sp)
 96a:	e822                	sd	s0,16(sp)
 96c:	1000                	addi	s0,sp,32
 96e:	e40c                	sd	a1,8(s0)
 970:	e810                	sd	a2,16(s0)
 972:	ec14                	sd	a3,24(s0)
 974:	f018                	sd	a4,32(s0)
 976:	f41c                	sd	a5,40(s0)
 978:	03043823          	sd	a6,48(s0)
 97c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 980:	00840613          	addi	a2,s0,8
 984:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 988:	85aa                	mv	a1,a0
 98a:	4505                	li	a0,1
 98c:	00000097          	auipc	ra,0x0
 990:	de0080e7          	jalr	-544(ra) # 76c <vprintf>
}
 994:	60e2                	ld	ra,24(sp)
 996:	6442                	ld	s0,16(sp)
 998:	6125                	addi	sp,sp,96
 99a:	8082                	ret

000000000000099c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 99c:	1141                	addi	sp,sp,-16
 99e:	e422                	sd	s0,8(sp)
 9a0:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 9a2:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9a6:	00001797          	auipc	a5,0x1
 9aa:	af27b783          	ld	a5,-1294(a5) # 1498 <freep>
 9ae:	a02d                	j	9d8 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 9b0:	4618                	lw	a4,8(a2)
 9b2:	9f2d                	addw	a4,a4,a1
 9b4:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 9b8:	6398                	ld	a4,0(a5)
 9ba:	6310                	ld	a2,0(a4)
 9bc:	a83d                	j	9fa <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 9be:	ff852703          	lw	a4,-8(a0)
 9c2:	9f31                	addw	a4,a4,a2
 9c4:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 9c6:	ff053683          	ld	a3,-16(a0)
 9ca:	a091                	j	a0e <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9cc:	6398                	ld	a4,0(a5)
 9ce:	00e7e463          	bltu	a5,a4,9d6 <free+0x3a>
 9d2:	00e6ea63          	bltu	a3,a4,9e6 <free+0x4a>
{
 9d6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9d8:	fed7fae3          	bgeu	a5,a3,9cc <free+0x30>
 9dc:	6398                	ld	a4,0(a5)
 9de:	00e6e463          	bltu	a3,a4,9e6 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9e2:	fee7eae3          	bltu	a5,a4,9d6 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 9e6:	ff852583          	lw	a1,-8(a0)
 9ea:	6390                	ld	a2,0(a5)
 9ec:	02059813          	slli	a6,a1,0x20
 9f0:	01c85713          	srli	a4,a6,0x1c
 9f4:	9736                	add	a4,a4,a3
 9f6:	fae60de3          	beq	a2,a4,9b0 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 9fa:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 9fe:	4790                	lw	a2,8(a5)
 a00:	02061593          	slli	a1,a2,0x20
 a04:	01c5d713          	srli	a4,a1,0x1c
 a08:	973e                	add	a4,a4,a5
 a0a:	fae68ae3          	beq	a3,a4,9be <free+0x22>
    p->s.ptr = bp->s.ptr;
 a0e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 a10:	00001717          	auipc	a4,0x1
 a14:	a8f73423          	sd	a5,-1400(a4) # 1498 <freep>
}
 a18:	6422                	ld	s0,8(sp)
 a1a:	0141                	addi	sp,sp,16
 a1c:	8082                	ret

0000000000000a1e <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 a1e:	7139                	addi	sp,sp,-64
 a20:	fc06                	sd	ra,56(sp)
 a22:	f822                	sd	s0,48(sp)
 a24:	f426                	sd	s1,40(sp)
 a26:	ec4e                	sd	s3,24(sp)
 a28:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a2a:	02051493          	slli	s1,a0,0x20
 a2e:	9081                	srli	s1,s1,0x20
 a30:	04bd                	addi	s1,s1,15
 a32:	8091                	srli	s1,s1,0x4
 a34:	0014899b          	addiw	s3,s1,1
 a38:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 a3a:	00001517          	auipc	a0,0x1
 a3e:	a5e53503          	ld	a0,-1442(a0) # 1498 <freep>
 a42:	c915                	beqz	a0,a76 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a44:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a46:	4798                	lw	a4,8(a5)
 a48:	08977f63          	bgeu	a4,s1,ae6 <malloc+0xc8>
 a4c:	f04a                	sd	s2,32(sp)
 a4e:	e852                	sd	s4,16(sp)
 a50:	e456                	sd	s5,8(sp)
 a52:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 a54:	8a4e                	mv	s4,s3
 a56:	0009871b          	sext.w	a4,s3
 a5a:	6685                	lui	a3,0x1
 a5c:	00d77363          	bgeu	a4,a3,a62 <malloc+0x44>
 a60:	6a05                	lui	s4,0x1
 a62:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a66:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a6a:	00001917          	auipc	s2,0x1
 a6e:	a2e90913          	addi	s2,s2,-1490 # 1498 <freep>
  if(p == (char*)-1)
 a72:	5afd                	li	s5,-1
 a74:	a099                	j	aba <malloc+0x9c>
 a76:	f04a                	sd	s2,32(sp)
 a78:	e852                	sd	s4,16(sp)
 a7a:	e456                	sd	s5,8(sp)
 a7c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 a7e:	00001717          	auipc	a4,0x1
 a82:	a1a70713          	addi	a4,a4,-1510 # 1498 <freep>
 a86:	00001797          	auipc	a5,0x1
 a8a:	a1a78793          	addi	a5,a5,-1510 # 14a0 <base>
 a8e:	e31c                	sd	a5,0(a4)
 a90:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 a92:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 a96:	bf7d                	j	a54 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 a98:	6398                	ld	a4,0(a5)
 a9a:	e118                	sd	a4,0(a0)
 a9c:	a08d                	j	afe <malloc+0xe0>
  hp->s.size = nu;
 a9e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 aa2:	0541                	addi	a0,a0,16
 aa4:	00000097          	auipc	ra,0x0
 aa8:	ef8080e7          	jalr	-264(ra) # 99c <free>
  return freep;
 aac:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 ab0:	c13d                	beqz	a0,b16 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 ab2:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 ab4:	4798                	lw	a4,8(a5)
 ab6:	02977463          	bgeu	a4,s1,ade <malloc+0xc0>
    if(p == freep)
 aba:	00093703          	ld	a4,0(s2)
 abe:	853e                	mv	a0,a5
 ac0:	fef719e3          	bne	a4,a5,ab2 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 ac4:	8552                	mv	a0,s4
 ac6:	00000097          	auipc	ra,0x0
 aca:	b32080e7          	jalr	-1230(ra) # 5f8 <sbrk>
  if(p == (char*)-1)
 ace:	fd5518e3          	bne	a0,s5,a9e <malloc+0x80>
        return 0;
 ad2:	4501                	li	a0,0
 ad4:	7902                	ld	s2,32(sp)
 ad6:	6a42                	ld	s4,16(sp)
 ad8:	6aa2                	ld	s5,8(sp)
 ada:	6b02                	ld	s6,0(sp)
 adc:	a03d                	j	b0a <malloc+0xec>
 ade:	7902                	ld	s2,32(sp)
 ae0:	6a42                	ld	s4,16(sp)
 ae2:	6aa2                	ld	s5,8(sp)
 ae4:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 ae6:	fae489e3          	beq	s1,a4,a98 <malloc+0x7a>
        p->s.size -= nunits;
 aea:	4137073b          	subw	a4,a4,s3
 aee:	c798                	sw	a4,8(a5)
        p += p->s.size;
 af0:	02071693          	slli	a3,a4,0x20
 af4:	01c6d713          	srli	a4,a3,0x1c
 af8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 afa:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 afe:	00001717          	auipc	a4,0x1
 b02:	98a73d23          	sd	a0,-1638(a4) # 1498 <freep>
      return (void*)(p + 1);
 b06:	01078513          	addi	a0,a5,16
  }
}
 b0a:	70e2                	ld	ra,56(sp)
 b0c:	7442                	ld	s0,48(sp)
 b0e:	74a2                	ld	s1,40(sp)
 b10:	69e2                	ld	s3,24(sp)
 b12:	6121                	addi	sp,sp,64
 b14:	8082                	ret
 b16:	7902                	ld	s2,32(sp)
 b18:	6a42                	ld	s4,16(sp)
 b1a:	6aa2                	ld	s5,8(sp)
 b1c:	6b02                	ld	s6,0(sp)
 b1e:	b7f5                	j	b0a <malloc+0xec>
