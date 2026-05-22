
xv6-user/testcases/_test_proc_rr:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <task>:
#include "test.h"

#define ITERATIONS 1000000
#define LOOP 100

void task(int id) {
   0:	715d                	addi	sp,sp,-80
   2:	e486                	sd	ra,72(sp)
   4:	e0a2                	sd	s0,64(sp)
   6:	0880                	addi	s0,sp,80
    volatile long long count = 0;
   8:	fe043423          	sd	zero,-24(s0)
   c:	06400593          	li	a1,100
    for(int loop = 0; loop < LOOP; loop++) {
        for(int i = 0; i < ITERATIONS; i++) {
  10:	000f4637          	lui	a2,0xf4
  14:	24060613          	addi	a2,a2,576 # f4240 <__global_pointer$+0xf2b74>
void task(int id) {
  18:	4781                	li	a5,0
            count += (long long)i * (long long) i;
  1a:	fe843683          	ld	a3,-24(s0)
  1e:	02f78733          	mul	a4,a5,a5
  22:	9736                	add	a4,a4,a3
  24:	fee43423          	sd	a4,-24(s0)
        for(int i = 0; i < ITERATIONS; i++) {
  28:	0785                	addi	a5,a5,1
  2a:	fec798e3          	bne	a5,a2,1a <task+0x1a>
    for(int loop = 0; loop < LOOP; loop++) {
  2e:	35fd                	addiw	a1,a1,-1
  30:	f5e5                	bnez	a1,18 <task+0x18>
  32:	fb040593          	addi	a1,s0,-80
  36:	00001617          	auipc	a2,0x1
  3a:	9ab60613          	addi	a2,a2,-1621 # 9e1 <malloc+0x105>
            }
        }
    }

    char buffer[50];
    int pos = 0;
  3e:	4701                	li	a4,0
    const char* parts[] = {"RR Scheduler Process ", "0", " completed\n"};
    for (int i = 0; parts[0][i] != '\0'; i++) {
  40:	05200693          	li	a3,82
        buffer[pos++] = parts[0][i];
  44:	87ba                	mv	a5,a4
  46:	2705                	addiw	a4,a4,1
  48:	00d58023          	sb	a3,0(a1)
    for (int i = 0; parts[0][i] != '\0'; i++) {
  4c:	00064683          	lbu	a3,0(a2)
  50:	0585                	addi	a1,a1,1
  52:	0605                	addi	a2,a2,1
  54:	fae5                	bnez	a3,44 <task+0x44>
    }
    buffer[pos++] = '0' + id;
  56:	1741                	addi	a4,a4,-16
  58:	9722                	add	a4,a4,s0
  5a:	0305069b          	addiw	a3,a0,48
  5e:	fcd70023          	sb	a3,-64(a4)
    for (int i = 0; parts[2][i] != '\0'; i++) {
  62:	278d                	addiw	a5,a5,3
  64:	00001697          	auipc	a3,0x1
  68:	99d68693          	addi	a3,a3,-1635 # a01 <malloc+0x125>
  6c:	02000713          	li	a4,32
        buffer[pos++] = parts[2][i];
  70:	fb040593          	addi	a1,s0,-80
  74:	00f58633          	add	a2,a1,a5
  78:	fee60fa3          	sb	a4,-1(a2)
    for (int i = 0; parts[2][i] != '\0'; i++) {
  7c:	0006c703          	lbu	a4,0(a3)
  80:	863e                	mv	a2,a5
  82:	0785                	addi	a5,a5,1
  84:	0685                	addi	a3,a3,1
  86:	f77d                	bnez	a4,74 <task+0x74>
    }

    write(1, buffer, pos);
  88:	2601                	sext.w	a2,a2
  8a:	fb040593          	addi	a1,s0,-80
  8e:	4505                	li	a0,1
  90:	00000097          	auipc	ra,0x0
  94:	3ba080e7          	jalr	954(ra) # 44a <write>
}
  98:	60a6                	ld	ra,72(sp)
  9a:	6406                	ld	s0,64(sp)
  9c:	6161                	addi	sp,sp,80
  9e:	8082                	ret

00000000000000a0 <main>:
* P3 will finish the job first, then P2, and P1 is the last.
* The judge program will check the appearance and order of `Process {\d} completed`
* to make sure you have implemented the Round-Robin algorithm with given timeslice.
*/

int main() {
  a0:	1141                	addi	sp,sp,-16
  a2:	e406                	sd	ra,8(sp)
  a4:	e022                	sd	s0,0(sp)
  a6:	0800                	addi	s0,sp,16
    printf("Testing RR Scheduler - Basic\n");
  a8:	00001517          	auipc	a0,0x1
  ac:	96850513          	addi	a0,a0,-1688 # a10 <malloc+0x134>
  b0:	00000097          	auipc	ra,0x0
  b4:	774080e7          	jalr	1908(ra) # 824 <printf>

    int pid1, pid2, pid3;
    if((pid1=fork())==0) {
  b8:	00000097          	auipc	ra,0x0
  bc:	360080e7          	jalr	864(ra) # 418 <fork>
  c0:	e105                	bnez	a0,e0 <main+0x40>
        set_timeslice(1);
  c2:	4505                	li	a0,1
  c4:	00000097          	auipc	ra,0x0
  c8:	47c080e7          	jalr	1148(ra) # 540 <set_timeslice>
        task(1);
  cc:	4505                	li	a0,1
  ce:	00000097          	auipc	ra,0x0
  d2:	f32080e7          	jalr	-206(ra) # 0 <task>
        exit(0);
  d6:	4501                	li	a0,0
  d8:	00000097          	auipc	ra,0x0
  dc:	34a080e7          	jalr	842(ra) # 422 <exit>
    }
    if((pid2=fork())==0) {
  e0:	00000097          	auipc	ra,0x0
  e4:	338080e7          	jalr	824(ra) # 418 <fork>
  e8:	e105                	bnez	a0,108 <main+0x68>
        set_timeslice(2);
  ea:	4509                	li	a0,2
  ec:	00000097          	auipc	ra,0x0
  f0:	454080e7          	jalr	1108(ra) # 540 <set_timeslice>
        task(2);
  f4:	4509                	li	a0,2
  f6:	00000097          	auipc	ra,0x0
  fa:	f0a080e7          	jalr	-246(ra) # 0 <task>
        exit(0);
  fe:	4501                	li	a0,0
 100:	00000097          	auipc	ra,0x0
 104:	322080e7          	jalr	802(ra) # 422 <exit>
    }
    if((pid3=fork())==0) {
 108:	00000097          	auipc	ra,0x0
 10c:	310080e7          	jalr	784(ra) # 418 <fork>
 110:	e105                	bnez	a0,130 <main+0x90>
        set_timeslice(3);
 112:	450d                	li	a0,3
 114:	00000097          	auipc	ra,0x0
 118:	42c080e7          	jalr	1068(ra) # 540 <set_timeslice>
        task(3);
 11c:	450d                	li	a0,3
 11e:	00000097          	auipc	ra,0x0
 122:	ee2080e7          	jalr	-286(ra) # 0 <task>
        exit(0);
 126:	4501                	li	a0,0
 128:	00000097          	auipc	ra,0x0
 12c:	2fa080e7          	jalr	762(ra) # 422 <exit>
    }
    wait(0);
 130:	4501                	li	a0,0
 132:	00000097          	auipc	ra,0x0
 136:	2fa080e7          	jalr	762(ra) # 42c <wait>
    wait(0);
 13a:	4501                	li	a0,0
 13c:	00000097          	auipc	ra,0x0
 140:	2f0080e7          	jalr	752(ra) # 42c <wait>
    wait(0);
 144:	4501                	li	a0,0
 146:	00000097          	auipc	ra,0x0
 14a:	2e6080e7          	jalr	742(ra) # 42c <wait>

    printf("RR Basic Test Completed\n");
 14e:	00001517          	auipc	a0,0x1
 152:	8e250513          	addi	a0,a0,-1822 # a30 <malloc+0x154>
 156:	00000097          	auipc	ra,0x0
 15a:	6ce080e7          	jalr	1742(ra) # 824 <printf>
    exit(0);
 15e:	4501                	li	a0,0
 160:	00000097          	auipc	ra,0x0
 164:	2c2080e7          	jalr	706(ra) # 422 <exit>

0000000000000168 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 168:	1141                	addi	sp,sp,-16
 16a:	e422                	sd	s0,8(sp)
 16c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 16e:	87aa                	mv	a5,a0
 170:	0585                	addi	a1,a1,1
 172:	0785                	addi	a5,a5,1
 174:	fff5c703          	lbu	a4,-1(a1)
 178:	fee78fa3          	sb	a4,-1(a5)
 17c:	fb75                	bnez	a4,170 <strcpy+0x8>
    ;
  return os;
}
 17e:	6422                	ld	s0,8(sp)
 180:	0141                	addi	sp,sp,16
 182:	8082                	ret

0000000000000184 <strcat>:

char*
strcat(char *s, const char *t)
{
 184:	1141                	addi	sp,sp,-16
 186:	e422                	sd	s0,8(sp)
 188:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 18a:	00054783          	lbu	a5,0(a0)
 18e:	c385                	beqz	a5,1ae <strcat+0x2a>
 190:	87aa                	mv	a5,a0
    s++;
 192:	0785                	addi	a5,a5,1
  while(*s)
 194:	0007c703          	lbu	a4,0(a5)
 198:	ff6d                	bnez	a4,192 <strcat+0xe>
  while((*s++ = *t++))
 19a:	0585                	addi	a1,a1,1
 19c:	0785                	addi	a5,a5,1
 19e:	fff5c703          	lbu	a4,-1(a1)
 1a2:	fee78fa3          	sb	a4,-1(a5)
 1a6:	fb75                	bnez	a4,19a <strcat+0x16>
    ;
  return os;
}
 1a8:	6422                	ld	s0,8(sp)
 1aa:	0141                	addi	sp,sp,16
 1ac:	8082                	ret
  while(*s)
 1ae:	87aa                	mv	a5,a0
 1b0:	b7ed                	j	19a <strcat+0x16>

00000000000001b2 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1b2:	1141                	addi	sp,sp,-16
 1b4:	e422                	sd	s0,8(sp)
 1b6:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1b8:	00054783          	lbu	a5,0(a0)
 1bc:	cb91                	beqz	a5,1d0 <strcmp+0x1e>
 1be:	0005c703          	lbu	a4,0(a1)
 1c2:	00f71763          	bne	a4,a5,1d0 <strcmp+0x1e>
    p++, q++;
 1c6:	0505                	addi	a0,a0,1
 1c8:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 1ca:	00054783          	lbu	a5,0(a0)
 1ce:	fbe5                	bnez	a5,1be <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 1d0:	0005c503          	lbu	a0,0(a1)
}
 1d4:	40a7853b          	subw	a0,a5,a0
 1d8:	6422                	ld	s0,8(sp)
 1da:	0141                	addi	sp,sp,16
 1dc:	8082                	ret

00000000000001de <strlen>:

uint
strlen(const char *s)
{
 1de:	1141                	addi	sp,sp,-16
 1e0:	e422                	sd	s0,8(sp)
 1e2:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1e4:	00054783          	lbu	a5,0(a0)
 1e8:	cf91                	beqz	a5,204 <strlen+0x26>
 1ea:	0505                	addi	a0,a0,1
 1ec:	87aa                	mv	a5,a0
 1ee:	86be                	mv	a3,a5
 1f0:	0785                	addi	a5,a5,1
 1f2:	fff7c703          	lbu	a4,-1(a5)
 1f6:	ff65                	bnez	a4,1ee <strlen+0x10>
 1f8:	40a6853b          	subw	a0,a3,a0
 1fc:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 1fe:	6422                	ld	s0,8(sp)
 200:	0141                	addi	sp,sp,16
 202:	8082                	ret
  for(n = 0; s[n]; n++)
 204:	4501                	li	a0,0
 206:	bfe5                	j	1fe <strlen+0x20>

0000000000000208 <memset>:

void*
memset(void *dst, int c, uint n)
{
 208:	1141                	addi	sp,sp,-16
 20a:	e422                	sd	s0,8(sp)
 20c:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 20e:	ca19                	beqz	a2,224 <memset+0x1c>
 210:	87aa                	mv	a5,a0
 212:	1602                	slli	a2,a2,0x20
 214:	9201                	srli	a2,a2,0x20
 216:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 21a:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 21e:	0785                	addi	a5,a5,1
 220:	fee79de3          	bne	a5,a4,21a <memset+0x12>
  }
  return dst;
}
 224:	6422                	ld	s0,8(sp)
 226:	0141                	addi	sp,sp,16
 228:	8082                	ret

000000000000022a <strchr>:

char*
strchr(const char *s, char c)
{
 22a:	1141                	addi	sp,sp,-16
 22c:	e422                	sd	s0,8(sp)
 22e:	0800                	addi	s0,sp,16
  for(; *s; s++)
 230:	00054783          	lbu	a5,0(a0)
 234:	cb99                	beqz	a5,24a <strchr+0x20>
    if(*s == c)
 236:	00f58763          	beq	a1,a5,244 <strchr+0x1a>
  for(; *s; s++)
 23a:	0505                	addi	a0,a0,1
 23c:	00054783          	lbu	a5,0(a0)
 240:	fbfd                	bnez	a5,236 <strchr+0xc>
      return (char*)s;
  return 0;
 242:	4501                	li	a0,0
}
 244:	6422                	ld	s0,8(sp)
 246:	0141                	addi	sp,sp,16
 248:	8082                	ret
  return 0;
 24a:	4501                	li	a0,0
 24c:	bfe5                	j	244 <strchr+0x1a>

000000000000024e <gets>:

char*
gets(char *buf, int max)
{
 24e:	711d                	addi	sp,sp,-96
 250:	ec86                	sd	ra,88(sp)
 252:	e8a2                	sd	s0,80(sp)
 254:	e4a6                	sd	s1,72(sp)
 256:	e0ca                	sd	s2,64(sp)
 258:	fc4e                	sd	s3,56(sp)
 25a:	f852                	sd	s4,48(sp)
 25c:	f456                	sd	s5,40(sp)
 25e:	f05a                	sd	s6,32(sp)
 260:	ec5e                	sd	s7,24(sp)
 262:	e862                	sd	s8,16(sp)
 264:	1080                	addi	s0,sp,96
 266:	8baa                	mv	s7,a0
 268:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 26a:	892a                	mv	s2,a0
 26c:	4481                	li	s1,0
    cc = read(0, &c, 1);
 26e:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 272:	4b29                	li	s6,10
 274:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 276:	89a6                	mv	s3,s1
 278:	2485                	addiw	s1,s1,1
 27a:	0344d763          	bge	s1,s4,2a8 <gets+0x5a>
    cc = read(0, &c, 1);
 27e:	4605                	li	a2,1
 280:	85d6                	mv	a1,s5
 282:	4501                	li	a0,0
 284:	00000097          	auipc	ra,0x0
 288:	1bc080e7          	jalr	444(ra) # 440 <read>
    if(cc < 1)
 28c:	00a05e63          	blez	a0,2a8 <gets+0x5a>
    buf[i++] = c;
 290:	faf44783          	lbu	a5,-81(s0)
 294:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 298:	01678763          	beq	a5,s6,2a6 <gets+0x58>
 29c:	0905                	addi	s2,s2,1
 29e:	fd879ce3          	bne	a5,s8,276 <gets+0x28>
    buf[i++] = c;
 2a2:	89a6                	mv	s3,s1
 2a4:	a011                	j	2a8 <gets+0x5a>
 2a6:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2a8:	99de                	add	s3,s3,s7
 2aa:	00098023          	sb	zero,0(s3)
  return buf;
}
 2ae:	855e                	mv	a0,s7
 2b0:	60e6                	ld	ra,88(sp)
 2b2:	6446                	ld	s0,80(sp)
 2b4:	64a6                	ld	s1,72(sp)
 2b6:	6906                	ld	s2,64(sp)
 2b8:	79e2                	ld	s3,56(sp)
 2ba:	7a42                	ld	s4,48(sp)
 2bc:	7aa2                	ld	s5,40(sp)
 2be:	7b02                	ld	s6,32(sp)
 2c0:	6be2                	ld	s7,24(sp)
 2c2:	6c42                	ld	s8,16(sp)
 2c4:	6125                	addi	sp,sp,96
 2c6:	8082                	ret

00000000000002c8 <stat>:

int
stat(const char *n, struct stat *st)
{
 2c8:	1101                	addi	sp,sp,-32
 2ca:	ec06                	sd	ra,24(sp)
 2cc:	e822                	sd	s0,16(sp)
 2ce:	e04a                	sd	s2,0(sp)
 2d0:	1000                	addi	s0,sp,32
 2d2:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 2d4:	4581                	li	a1,0
 2d6:	00000097          	auipc	ra,0x0
 2da:	19c080e7          	jalr	412(ra) # 472 <open>
  if(fd < 0)
 2de:	02054663          	bltz	a0,30a <stat+0x42>
 2e2:	e426                	sd	s1,8(sp)
 2e4:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2e6:	85ca                	mv	a1,s2
 2e8:	00000097          	auipc	ra,0x0
 2ec:	194080e7          	jalr	404(ra) # 47c <fstat>
 2f0:	892a                	mv	s2,a0
  close(fd);
 2f2:	8526                	mv	a0,s1
 2f4:	00000097          	auipc	ra,0x0
 2f8:	160080e7          	jalr	352(ra) # 454 <close>
  return r;
 2fc:	64a2                	ld	s1,8(sp)
}
 2fe:	854a                	mv	a0,s2
 300:	60e2                	ld	ra,24(sp)
 302:	6442                	ld	s0,16(sp)
 304:	6902                	ld	s2,0(sp)
 306:	6105                	addi	sp,sp,32
 308:	8082                	ret
    return -1;
 30a:	597d                	li	s2,-1
 30c:	bfcd                	j	2fe <stat+0x36>

000000000000030e <atoi>:

int
atoi(const char *s)
{
 30e:	1141                	addi	sp,sp,-16
 310:	e422                	sd	s0,8(sp)
 312:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 314:	00054703          	lbu	a4,0(a0)
 318:	02d00793          	li	a5,45
  int neg = 1;
 31c:	4585                	li	a1,1
  if (*s == '-') {
 31e:	04f70363          	beq	a4,a5,364 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 322:	00054703          	lbu	a4,0(a0)
 326:	fd07079b          	addiw	a5,a4,-48
 32a:	0ff7f793          	zext.b	a5,a5
 32e:	46a5                	li	a3,9
 330:	02f6ed63          	bltu	a3,a5,36a <atoi+0x5c>
  n = 0;
 334:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 336:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 338:	0505                	addi	a0,a0,1
 33a:	0026979b          	slliw	a5,a3,0x2
 33e:	9fb5                	addw	a5,a5,a3
 340:	0017979b          	slliw	a5,a5,0x1
 344:	9fb9                	addw	a5,a5,a4
 346:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 34a:	00054703          	lbu	a4,0(a0)
 34e:	fd07079b          	addiw	a5,a4,-48
 352:	0ff7f793          	zext.b	a5,a5
 356:	fef671e3          	bgeu	a2,a5,338 <atoi+0x2a>
  return n * neg;
}
 35a:	02d5853b          	mulw	a0,a1,a3
 35e:	6422                	ld	s0,8(sp)
 360:	0141                	addi	sp,sp,16
 362:	8082                	ret
    s++;
 364:	0505                	addi	a0,a0,1
    neg = -1;
 366:	55fd                	li	a1,-1
 368:	bf6d                	j	322 <atoi+0x14>
  n = 0;
 36a:	4681                	li	a3,0
 36c:	b7fd                	j	35a <atoi+0x4c>

000000000000036e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 36e:	1141                	addi	sp,sp,-16
 370:	e422                	sd	s0,8(sp)
 372:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 374:	02b57463          	bgeu	a0,a1,39c <memmove+0x2e>
    while(n-- > 0)
 378:	00c05f63          	blez	a2,396 <memmove+0x28>
 37c:	1602                	slli	a2,a2,0x20
 37e:	9201                	srli	a2,a2,0x20
 380:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 384:	872a                	mv	a4,a0
      *dst++ = *src++;
 386:	0585                	addi	a1,a1,1
 388:	0705                	addi	a4,a4,1
 38a:	fff5c683          	lbu	a3,-1(a1)
 38e:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 392:	fef71ae3          	bne	a4,a5,386 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 396:	6422                	ld	s0,8(sp)
 398:	0141                	addi	sp,sp,16
 39a:	8082                	ret
    dst += n;
 39c:	00c50733          	add	a4,a0,a2
    src += n;
 3a0:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3a2:	fec05ae3          	blez	a2,396 <memmove+0x28>
 3a6:	fff6079b          	addiw	a5,a2,-1
 3aa:	1782                	slli	a5,a5,0x20
 3ac:	9381                	srli	a5,a5,0x20
 3ae:	fff7c793          	not	a5,a5
 3b2:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3b4:	15fd                	addi	a1,a1,-1
 3b6:	177d                	addi	a4,a4,-1
 3b8:	0005c683          	lbu	a3,0(a1)
 3bc:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 3c0:	fee79ae3          	bne	a5,a4,3b4 <memmove+0x46>
 3c4:	bfc9                	j	396 <memmove+0x28>

00000000000003c6 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 3c6:	1141                	addi	sp,sp,-16
 3c8:	e422                	sd	s0,8(sp)
 3ca:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 3cc:	ca05                	beqz	a2,3fc <memcmp+0x36>
 3ce:	fff6069b          	addiw	a3,a2,-1
 3d2:	1682                	slli	a3,a3,0x20
 3d4:	9281                	srli	a3,a3,0x20
 3d6:	0685                	addi	a3,a3,1
 3d8:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 3da:	00054783          	lbu	a5,0(a0)
 3de:	0005c703          	lbu	a4,0(a1)
 3e2:	00e79863          	bne	a5,a4,3f2 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 3e6:	0505                	addi	a0,a0,1
    p2++;
 3e8:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3ea:	fed518e3          	bne	a0,a3,3da <memcmp+0x14>
  }
  return 0;
 3ee:	4501                	li	a0,0
 3f0:	a019                	j	3f6 <memcmp+0x30>
      return *p1 - *p2;
 3f2:	40e7853b          	subw	a0,a5,a4
}
 3f6:	6422                	ld	s0,8(sp)
 3f8:	0141                	addi	sp,sp,16
 3fa:	8082                	ret
  return 0;
 3fc:	4501                	li	a0,0
 3fe:	bfe5                	j	3f6 <memcmp+0x30>

0000000000000400 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 400:	1141                	addi	sp,sp,-16
 402:	e406                	sd	ra,8(sp)
 404:	e022                	sd	s0,0(sp)
 406:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 408:	00000097          	auipc	ra,0x0
 40c:	f66080e7          	jalr	-154(ra) # 36e <memmove>
}
 410:	60a2                	ld	ra,8(sp)
 412:	6402                	ld	s0,0(sp)
 414:	0141                	addi	sp,sp,16
 416:	8082                	ret

0000000000000418 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 418:	1f500893          	li	a7,501
 ecall
 41c:	00000073          	ecall
 ret
 420:	8082                	ret

0000000000000422 <exit>:
.global exit
exit:
 li a7, SYS_exit
 422:	05d00893          	li	a7,93
 ecall
 426:	00000073          	ecall
 ret
 42a:	8082                	ret

000000000000042c <wait>:
.global wait
wait:
 li a7, SYS_wait
 42c:	1f600893          	li	a7,502
 ecall
 430:	00000073          	ecall
 ret
 434:	8082                	ret

0000000000000436 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 436:	03b00893          	li	a7,59
 ecall
 43a:	00000073          	ecall
 ret
 43e:	8082                	ret

0000000000000440 <read>:
.global read
read:
 li a7, SYS_read
 440:	03f00893          	li	a7,63
 ecall
 444:	00000073          	ecall
 ret
 448:	8082                	ret

000000000000044a <write>:
.global write
write:
 li a7, SYS_write
 44a:	04000893          	li	a7,64
 ecall
 44e:	00000073          	ecall
 ret
 452:	8082                	ret

0000000000000454 <close>:
.global close
close:
 li a7, SYS_close
 454:	03900893          	li	a7,57
 ecall
 458:	00000073          	ecall
 ret
 45c:	8082                	ret

000000000000045e <kill>:
.global kill
kill:
 li a7, SYS_kill
 45e:	1f700893          	li	a7,503
 ecall
 462:	00000073          	ecall
 ret
 466:	8082                	ret

0000000000000468 <exec>:
.global exec
exec:
 li a7, SYS_exec
 468:	0dd00893          	li	a7,221
 ecall
 46c:	00000073          	ecall
 ret
 470:	8082                	ret

0000000000000472 <open>:
.global open
open:
 li a7, SYS_open
 472:	1fb00893          	li	a7,507
 ecall
 476:	00000073          	ecall
 ret
 47a:	8082                	ret

000000000000047c <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 47c:	05000893          	li	a7,80
 ecall
 480:	00000073          	ecall
 ret
 484:	8082                	ret

0000000000000486 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 486:	1fc00893          	li	a7,508
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 490:	03100893          	li	a7,49
 ecall
 494:	00000073          	ecall
 ret
 498:	8082                	ret

000000000000049a <dup>:
.global dup
dup:
 li a7, SYS_dup
 49a:	48dd                	li	a7,23
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4a2:	02100893          	li	a7,33
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4ac:	0ac00893          	li	a7,172
 ecall
 4b0:	00000073          	ecall
 ret
 4b4:	8082                	ret

00000000000004b6 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4b6:	1f800893          	li	a7,504
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4c0:	1f900893          	li	a7,505
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4ca:	1fa00893          	li	a7,506
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4d4:	20000893          	li	a7,512
 ecall
 4d8:	00000073          	ecall
 ret
 4dc:	8082                	ret

00000000000004de <dev>:
.global dev
dev:
 li a7, SYS_dev
 4de:	20100893          	li	a7,513
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 4e8:	20200893          	li	a7,514
 ecall
 4ec:	00000073          	ecall
 ret
 4f0:	8082                	ret

00000000000004f2 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 4f2:	48c5                	li	a7,17
 ecall
 4f4:	00000073          	ecall
 ret
 4f8:	8082                	ret

00000000000004fa <remove>:
.global remove
remove:
 li a7, SYS_remove
 4fa:	1fd00893          	li	a7,509
 ecall
 4fe:	00000073          	ecall
 ret
 502:	8082                	ret

0000000000000504 <trace>:
.global trace
trace:
 li a7, SYS_trace
 504:	1fe00893          	li	a7,510
 ecall
 508:	00000073          	ecall
 ret
 50c:	8082                	ret

000000000000050e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 50e:	1ff00893          	li	a7,511
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <rename>:
.global rename
rename:
 li a7, SYS_rename
 518:	20300893          	li	a7,515
 ecall
 51c:	00000073          	ecall
 ret
 520:	8082                	ret

0000000000000522 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 522:	0d200893          	li	a7,210
 ecall
 526:	00000073          	ecall
 ret
 52a:	8082                	ret

000000000000052c <times>:
.global times
times:
 li a7, SYS_times
 52c:	09900893          	li	a7,153
 ecall
 530:	00000073          	ecall
 ret
 534:	8082                	ret

0000000000000536 <uname>:
.global uname
uname:
 li a7, SYS_uname
 536:	0a000893          	li	a7,160
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 540:	19000893          	li	a7,400
 ecall
 544:	00000073          	ecall
 ret
 548:	8082                	ret

000000000000054a <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 54a:	19100893          	li	a7,401
 ecall
 54e:	00000073          	ecall
 ret
 552:	8082                	ret

0000000000000554 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 554:	19200893          	li	a7,402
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
 574:	eda080e7          	jalr	-294(ra) # 44a <write>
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
 5a6:	50e50513          	addi	a0,a0,1294 # ab0 <digits>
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
 6a6:	3b670713          	addi	a4,a4,950 # a58 <malloc+0x17c>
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
 732:	382b8b93          	addi	s7,s7,898 # ab0 <digits>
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
 788:	2cc90913          	addi	s2,s2,716 # a50 <malloc+0x174>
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
 868:	66c7b783          	ld	a5,1644(a5) # ed0 <freep>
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
 8d2:	60f73123          	sd	a5,1538(a4) # ed0 <freep>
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
 8fc:	5d853503          	ld	a0,1496(a0) # ed0 <freep>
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
 92c:	5a890913          	addi	s2,s2,1448 # ed0 <freep>
  if(p == (char*)-1)
 930:	5afd                	li	s5,-1
 932:	a099                	j	978 <malloc+0x9c>
 934:	f04a                	sd	s2,32(sp)
 936:	e852                	sd	s4,16(sp)
 938:	e456                	sd	s5,8(sp)
 93a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 93c:	00000717          	auipc	a4,0x0
 940:	59470713          	addi	a4,a4,1428 # ed0 <freep>
 944:	00000797          	auipc	a5,0x0
 948:	59478793          	addi	a5,a5,1428 # ed8 <base>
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
 988:	b32080e7          	jalr	-1230(ra) # 4b6 <sbrk>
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
 9c0:	50a73a23          	sd	a0,1300(a4) # ed0 <freep>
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
