
xv6-user/testcases/_test_proc_priority:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <task>:
#include "test.h"

#define ITERATIONS 200000
#define LOOP 20

void task(int id) {
   0:	715d                	addi	sp,sp,-80
   2:	e486                	sd	ra,72(sp)
   4:	e0a2                	sd	s0,64(sp)
   6:	0880                	addi	s0,sp,80
    volatile long long count = 0;
   8:	fe043423          	sd	zero,-24(s0)
   c:	45d1                	li	a1,20
    for(int loop = 0; loop < LOOP; loop++) {
        for(int i = 0; i < ITERATIONS; i++) {
   e:	00031637          	lui	a2,0x31
  12:	d4060613          	addi	a2,a2,-704 # 30d40 <__global_pointer$+0x2f66c>
void task(int id) {
  16:	4781                	li	a5,0
            count += (long long)i * (long long) i;
  18:	fe843683          	ld	a3,-24(s0)
  1c:	02f78733          	mul	a4,a5,a5
  20:	9736                	add	a4,a4,a3
  22:	fee43423          	sd	a4,-24(s0)
        for(int i = 0; i < ITERATIONS; i++) {
  26:	0785                	addi	a5,a5,1
  28:	fec798e3          	bne	a5,a2,18 <task+0x18>
    for(int loop = 0; loop < LOOP; loop++) {
  2c:	35fd                	addiw	a1,a1,-1
  2e:	f5e5                	bnez	a1,16 <task+0x16>
  30:	fb040593          	addi	a1,s0,-80
  34:	00001617          	auipc	a2,0x1
  38:	9ad60613          	addi	a2,a2,-1619 # 9e1 <malloc+0x107>
            }
        }
    }

    char buffer[50];
    int pos = 0;
  3c:	4701                	li	a4,0
    const char* parts[] = {"Priority Scheduler Process ", "0", " completed\n"};
    for (int i = 0; parts[0][i] != '\0'; i++) {
  3e:	05000693          	li	a3,80
        buffer[pos++] = parts[0][i];
  42:	87ba                	mv	a5,a4
  44:	2705                	addiw	a4,a4,1
  46:	00d58023          	sb	a3,0(a1)
    for (int i = 0; parts[0][i] != '\0'; i++) {
  4a:	00064683          	lbu	a3,0(a2)
  4e:	0585                	addi	a1,a1,1
  50:	0605                	addi	a2,a2,1
  52:	fae5                	bnez	a3,42 <task+0x42>
    }
    buffer[pos++] = '0' + id;
  54:	1741                	addi	a4,a4,-16
  56:	9722                	add	a4,a4,s0
  58:	0305069b          	addiw	a3,a0,48
  5c:	fcd70023          	sb	a3,-64(a4)
    for (int i = 0; parts[2][i] != '\0'; i++) {
  60:	278d                	addiw	a5,a5,3
  62:	00001697          	auipc	a3,0x1
  66:	99f68693          	addi	a3,a3,-1633 # a01 <malloc+0x127>
  6a:	02000713          	li	a4,32
        buffer[pos++] = parts[2][i];
  6e:	fb040593          	addi	a1,s0,-80
  72:	00f58633          	add	a2,a1,a5
  76:	fee60fa3          	sb	a4,-1(a2)
    for (int i = 0; parts[2][i] != '\0'; i++) {
  7a:	0006c703          	lbu	a4,0(a3)
  7e:	863e                	mv	a2,a5
  80:	0785                	addi	a5,a5,1
  82:	0685                	addi	a3,a3,1
  84:	f77d                	bnez	a4,72 <task+0x72>
    }

    write(1, buffer, pos);
  86:	2601                	sext.w	a2,a2
  88:	fb040593          	addi	a1,s0,-80
  8c:	4505                	li	a0,1
  8e:	00000097          	auipc	ra,0x0
  92:	3ba080e7          	jalr	954(ra) # 448 <write>
}
  96:	60a6                	ld	ra,72(sp)
  98:	6406                	ld	s0,64(sp)
  9a:	6161                	addi	sp,sp,80
  9c:	8082                	ret

000000000000009e <main>:
* The judge program will check the appearance and order of `Process {\d} completed`
* to make sure you have implemented the priority algorithm with different priorities.
*/


int main() {
  9e:	1141                	addi	sp,sp,-16
  a0:	e406                	sd	ra,8(sp)
  a2:	e022                	sd	s0,0(sp)
  a4:	0800                	addi	s0,sp,16
    printf("Testing Priority Scheduler - Basic\n");
  a6:	00001517          	auipc	a0,0x1
  aa:	96a50513          	addi	a0,a0,-1686 # a10 <malloc+0x136>
  ae:	00000097          	auipc	ra,0x0
  b2:	774080e7          	jalr	1908(ra) # 822 <printf>

    int pid1, pid2, pid3;
    if((pid1=fork())==0) {
  b6:	00000097          	auipc	ra,0x0
  ba:	360080e7          	jalr	864(ra) # 416 <fork>
  be:	e105                	bnez	a0,de <main+0x40>
        set_priority(10);   // highest one
  c0:	4529                	li	a0,10
  c2:	00000097          	auipc	ra,0x0
  c6:	486080e7          	jalr	1158(ra) # 548 <set_priority>
        task(1);
  ca:	4505                	li	a0,1
  cc:	00000097          	auipc	ra,0x0
  d0:	f34080e7          	jalr	-204(ra) # 0 <task>
        exit(0);
  d4:	4501                	li	a0,0
  d6:	00000097          	auipc	ra,0x0
  da:	34a080e7          	jalr	842(ra) # 420 <exit>
    }
    if((pid2=fork())==0) {
  de:	00000097          	auipc	ra,0x0
  e2:	338080e7          	jalr	824(ra) # 416 <fork>
  e6:	e105                	bnez	a0,106 <main+0x68>
        set_priority(20);
  e8:	4551                	li	a0,20
  ea:	00000097          	auipc	ra,0x0
  ee:	45e080e7          	jalr	1118(ra) # 548 <set_priority>
        task(2);
  f2:	4509                	li	a0,2
  f4:	00000097          	auipc	ra,0x0
  f8:	f0c080e7          	jalr	-244(ra) # 0 <task>
        exit(0);
  fc:	4501                	li	a0,0
  fe:	00000097          	auipc	ra,0x0
 102:	322080e7          	jalr	802(ra) # 420 <exit>
    }
    if((pid3=fork())==0) {
 106:	00000097          	auipc	ra,0x0
 10a:	310080e7          	jalr	784(ra) # 416 <fork>
 10e:	e105                	bnez	a0,12e <main+0x90>
        set_priority(30);
 110:	4579                	li	a0,30
 112:	00000097          	auipc	ra,0x0
 116:	436080e7          	jalr	1078(ra) # 548 <set_priority>
        task(3);
 11a:	450d                	li	a0,3
 11c:	00000097          	auipc	ra,0x0
 120:	ee4080e7          	jalr	-284(ra) # 0 <task>
        exit(0);
 124:	4501                	li	a0,0
 126:	00000097          	auipc	ra,0x0
 12a:	2fa080e7          	jalr	762(ra) # 420 <exit>
    }
    wait(0);
 12e:	4501                	li	a0,0
 130:	00000097          	auipc	ra,0x0
 134:	2fa080e7          	jalr	762(ra) # 42a <wait>
    wait(0);
 138:	4501                	li	a0,0
 13a:	00000097          	auipc	ra,0x0
 13e:	2f0080e7          	jalr	752(ra) # 42a <wait>
    wait(0);
 142:	4501                	li	a0,0
 144:	00000097          	auipc	ra,0x0
 148:	2e6080e7          	jalr	742(ra) # 42a <wait>

    printf("Priority Basic Test Completed\n");
 14c:	00001517          	auipc	a0,0x1
 150:	8ec50513          	addi	a0,a0,-1812 # a38 <malloc+0x15e>
 154:	00000097          	auipc	ra,0x0
 158:	6ce080e7          	jalr	1742(ra) # 822 <printf>
    exit(0);
 15c:	4501                	li	a0,0
 15e:	00000097          	auipc	ra,0x0
 162:	2c2080e7          	jalr	706(ra) # 420 <exit>

0000000000000166 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 166:	1141                	addi	sp,sp,-16
 168:	e422                	sd	s0,8(sp)
 16a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 16c:	87aa                	mv	a5,a0
 16e:	0585                	addi	a1,a1,1
 170:	0785                	addi	a5,a5,1
 172:	fff5c703          	lbu	a4,-1(a1)
 176:	fee78fa3          	sb	a4,-1(a5)
 17a:	fb75                	bnez	a4,16e <strcpy+0x8>
    ;
  return os;
}
 17c:	6422                	ld	s0,8(sp)
 17e:	0141                	addi	sp,sp,16
 180:	8082                	ret

0000000000000182 <strcat>:

char*
strcat(char *s, const char *t)
{
 182:	1141                	addi	sp,sp,-16
 184:	e422                	sd	s0,8(sp)
 186:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 188:	00054783          	lbu	a5,0(a0)
 18c:	c385                	beqz	a5,1ac <strcat+0x2a>
 18e:	87aa                	mv	a5,a0
    s++;
 190:	0785                	addi	a5,a5,1
  while(*s)
 192:	0007c703          	lbu	a4,0(a5)
 196:	ff6d                	bnez	a4,190 <strcat+0xe>
  while((*s++ = *t++))
 198:	0585                	addi	a1,a1,1
 19a:	0785                	addi	a5,a5,1
 19c:	fff5c703          	lbu	a4,-1(a1)
 1a0:	fee78fa3          	sb	a4,-1(a5)
 1a4:	fb75                	bnez	a4,198 <strcat+0x16>
    ;
  return os;
}
 1a6:	6422                	ld	s0,8(sp)
 1a8:	0141                	addi	sp,sp,16
 1aa:	8082                	ret
  while(*s)
 1ac:	87aa                	mv	a5,a0
 1ae:	b7ed                	j	198 <strcat+0x16>

00000000000001b0 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 1b0:	1141                	addi	sp,sp,-16
 1b2:	e422                	sd	s0,8(sp)
 1b4:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1b6:	00054783          	lbu	a5,0(a0)
 1ba:	cb91                	beqz	a5,1ce <strcmp+0x1e>
 1bc:	0005c703          	lbu	a4,0(a1)
 1c0:	00f71763          	bne	a4,a5,1ce <strcmp+0x1e>
    p++, q++;
 1c4:	0505                	addi	a0,a0,1
 1c6:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 1c8:	00054783          	lbu	a5,0(a0)
 1cc:	fbe5                	bnez	a5,1bc <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 1ce:	0005c503          	lbu	a0,0(a1)
}
 1d2:	40a7853b          	subw	a0,a5,a0
 1d6:	6422                	ld	s0,8(sp)
 1d8:	0141                	addi	sp,sp,16
 1da:	8082                	ret

00000000000001dc <strlen>:

uint
strlen(const char *s)
{
 1dc:	1141                	addi	sp,sp,-16
 1de:	e422                	sd	s0,8(sp)
 1e0:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1e2:	00054783          	lbu	a5,0(a0)
 1e6:	cf91                	beqz	a5,202 <strlen+0x26>
 1e8:	0505                	addi	a0,a0,1
 1ea:	87aa                	mv	a5,a0
 1ec:	86be                	mv	a3,a5
 1ee:	0785                	addi	a5,a5,1
 1f0:	fff7c703          	lbu	a4,-1(a5)
 1f4:	ff65                	bnez	a4,1ec <strlen+0x10>
 1f6:	40a6853b          	subw	a0,a3,a0
 1fa:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 1fc:	6422                	ld	s0,8(sp)
 1fe:	0141                	addi	sp,sp,16
 200:	8082                	ret
  for(n = 0; s[n]; n++)
 202:	4501                	li	a0,0
 204:	bfe5                	j	1fc <strlen+0x20>

0000000000000206 <memset>:

void*
memset(void *dst, int c, uint n)
{
 206:	1141                	addi	sp,sp,-16
 208:	e422                	sd	s0,8(sp)
 20a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 20c:	ca19                	beqz	a2,222 <memset+0x1c>
 20e:	87aa                	mv	a5,a0
 210:	1602                	slli	a2,a2,0x20
 212:	9201                	srli	a2,a2,0x20
 214:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 218:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 21c:	0785                	addi	a5,a5,1
 21e:	fee79de3          	bne	a5,a4,218 <memset+0x12>
  }
  return dst;
}
 222:	6422                	ld	s0,8(sp)
 224:	0141                	addi	sp,sp,16
 226:	8082                	ret

0000000000000228 <strchr>:

char*
strchr(const char *s, char c)
{
 228:	1141                	addi	sp,sp,-16
 22a:	e422                	sd	s0,8(sp)
 22c:	0800                	addi	s0,sp,16
  for(; *s; s++)
 22e:	00054783          	lbu	a5,0(a0)
 232:	cb99                	beqz	a5,248 <strchr+0x20>
    if(*s == c)
 234:	00f58763          	beq	a1,a5,242 <strchr+0x1a>
  for(; *s; s++)
 238:	0505                	addi	a0,a0,1
 23a:	00054783          	lbu	a5,0(a0)
 23e:	fbfd                	bnez	a5,234 <strchr+0xc>
      return (char*)s;
  return 0;
 240:	4501                	li	a0,0
}
 242:	6422                	ld	s0,8(sp)
 244:	0141                	addi	sp,sp,16
 246:	8082                	ret
  return 0;
 248:	4501                	li	a0,0
 24a:	bfe5                	j	242 <strchr+0x1a>

000000000000024c <gets>:

char*
gets(char *buf, int max)
{
 24c:	711d                	addi	sp,sp,-96
 24e:	ec86                	sd	ra,88(sp)
 250:	e8a2                	sd	s0,80(sp)
 252:	e4a6                	sd	s1,72(sp)
 254:	e0ca                	sd	s2,64(sp)
 256:	fc4e                	sd	s3,56(sp)
 258:	f852                	sd	s4,48(sp)
 25a:	f456                	sd	s5,40(sp)
 25c:	f05a                	sd	s6,32(sp)
 25e:	ec5e                	sd	s7,24(sp)
 260:	e862                	sd	s8,16(sp)
 262:	1080                	addi	s0,sp,96
 264:	8baa                	mv	s7,a0
 266:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 268:	892a                	mv	s2,a0
 26a:	4481                	li	s1,0
    cc = read(0, &c, 1);
 26c:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 270:	4b29                	li	s6,10
 272:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 274:	89a6                	mv	s3,s1
 276:	2485                	addiw	s1,s1,1
 278:	0344d763          	bge	s1,s4,2a6 <gets+0x5a>
    cc = read(0, &c, 1);
 27c:	4605                	li	a2,1
 27e:	85d6                	mv	a1,s5
 280:	4501                	li	a0,0
 282:	00000097          	auipc	ra,0x0
 286:	1bc080e7          	jalr	444(ra) # 43e <read>
    if(cc < 1)
 28a:	00a05e63          	blez	a0,2a6 <gets+0x5a>
    buf[i++] = c;
 28e:	faf44783          	lbu	a5,-81(s0)
 292:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 296:	01678763          	beq	a5,s6,2a4 <gets+0x58>
 29a:	0905                	addi	s2,s2,1
 29c:	fd879ce3          	bne	a5,s8,274 <gets+0x28>
    buf[i++] = c;
 2a0:	89a6                	mv	s3,s1
 2a2:	a011                	j	2a6 <gets+0x5a>
 2a4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 2a6:	99de                	add	s3,s3,s7
 2a8:	00098023          	sb	zero,0(s3)
  return buf;
}
 2ac:	855e                	mv	a0,s7
 2ae:	60e6                	ld	ra,88(sp)
 2b0:	6446                	ld	s0,80(sp)
 2b2:	64a6                	ld	s1,72(sp)
 2b4:	6906                	ld	s2,64(sp)
 2b6:	79e2                	ld	s3,56(sp)
 2b8:	7a42                	ld	s4,48(sp)
 2ba:	7aa2                	ld	s5,40(sp)
 2bc:	7b02                	ld	s6,32(sp)
 2be:	6be2                	ld	s7,24(sp)
 2c0:	6c42                	ld	s8,16(sp)
 2c2:	6125                	addi	sp,sp,96
 2c4:	8082                	ret

00000000000002c6 <stat>:

int
stat(const char *n, struct stat *st)
{
 2c6:	1101                	addi	sp,sp,-32
 2c8:	ec06                	sd	ra,24(sp)
 2ca:	e822                	sd	s0,16(sp)
 2cc:	e04a                	sd	s2,0(sp)
 2ce:	1000                	addi	s0,sp,32
 2d0:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 2d2:	4581                	li	a1,0
 2d4:	00000097          	auipc	ra,0x0
 2d8:	19c080e7          	jalr	412(ra) # 470 <open>
  if(fd < 0)
 2dc:	02054663          	bltz	a0,308 <stat+0x42>
 2e0:	e426                	sd	s1,8(sp)
 2e2:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2e4:	85ca                	mv	a1,s2
 2e6:	00000097          	auipc	ra,0x0
 2ea:	194080e7          	jalr	404(ra) # 47a <fstat>
 2ee:	892a                	mv	s2,a0
  close(fd);
 2f0:	8526                	mv	a0,s1
 2f2:	00000097          	auipc	ra,0x0
 2f6:	160080e7          	jalr	352(ra) # 452 <close>
  return r;
 2fa:	64a2                	ld	s1,8(sp)
}
 2fc:	854a                	mv	a0,s2
 2fe:	60e2                	ld	ra,24(sp)
 300:	6442                	ld	s0,16(sp)
 302:	6902                	ld	s2,0(sp)
 304:	6105                	addi	sp,sp,32
 306:	8082                	ret
    return -1;
 308:	597d                	li	s2,-1
 30a:	bfcd                	j	2fc <stat+0x36>

000000000000030c <atoi>:

int
atoi(const char *s)
{
 30c:	1141                	addi	sp,sp,-16
 30e:	e422                	sd	s0,8(sp)
 310:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 312:	00054703          	lbu	a4,0(a0)
 316:	02d00793          	li	a5,45
  int neg = 1;
 31a:	4585                	li	a1,1
  if (*s == '-') {
 31c:	04f70363          	beq	a4,a5,362 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 320:	00054703          	lbu	a4,0(a0)
 324:	fd07079b          	addiw	a5,a4,-48
 328:	0ff7f793          	zext.b	a5,a5
 32c:	46a5                	li	a3,9
 32e:	02f6ed63          	bltu	a3,a5,368 <atoi+0x5c>
  n = 0;
 332:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 334:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 336:	0505                	addi	a0,a0,1
 338:	0026979b          	slliw	a5,a3,0x2
 33c:	9fb5                	addw	a5,a5,a3
 33e:	0017979b          	slliw	a5,a5,0x1
 342:	9fb9                	addw	a5,a5,a4
 344:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 348:	00054703          	lbu	a4,0(a0)
 34c:	fd07079b          	addiw	a5,a4,-48
 350:	0ff7f793          	zext.b	a5,a5
 354:	fef671e3          	bgeu	a2,a5,336 <atoi+0x2a>
  return n * neg;
}
 358:	02d5853b          	mulw	a0,a1,a3
 35c:	6422                	ld	s0,8(sp)
 35e:	0141                	addi	sp,sp,16
 360:	8082                	ret
    s++;
 362:	0505                	addi	a0,a0,1
    neg = -1;
 364:	55fd                	li	a1,-1
 366:	bf6d                	j	320 <atoi+0x14>
  n = 0;
 368:	4681                	li	a3,0
 36a:	b7fd                	j	358 <atoi+0x4c>

000000000000036c <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 36c:	1141                	addi	sp,sp,-16
 36e:	e422                	sd	s0,8(sp)
 370:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 372:	02b57463          	bgeu	a0,a1,39a <memmove+0x2e>
    while(n-- > 0)
 376:	00c05f63          	blez	a2,394 <memmove+0x28>
 37a:	1602                	slli	a2,a2,0x20
 37c:	9201                	srli	a2,a2,0x20
 37e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 382:	872a                	mv	a4,a0
      *dst++ = *src++;
 384:	0585                	addi	a1,a1,1
 386:	0705                	addi	a4,a4,1
 388:	fff5c683          	lbu	a3,-1(a1)
 38c:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 390:	fef71ae3          	bne	a4,a5,384 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 394:	6422                	ld	s0,8(sp)
 396:	0141                	addi	sp,sp,16
 398:	8082                	ret
    dst += n;
 39a:	00c50733          	add	a4,a0,a2
    src += n;
 39e:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3a0:	fec05ae3          	blez	a2,394 <memmove+0x28>
 3a4:	fff6079b          	addiw	a5,a2,-1
 3a8:	1782                	slli	a5,a5,0x20
 3aa:	9381                	srli	a5,a5,0x20
 3ac:	fff7c793          	not	a5,a5
 3b0:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3b2:	15fd                	addi	a1,a1,-1
 3b4:	177d                	addi	a4,a4,-1
 3b6:	0005c683          	lbu	a3,0(a1)
 3ba:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 3be:	fee79ae3          	bne	a5,a4,3b2 <memmove+0x46>
 3c2:	bfc9                	j	394 <memmove+0x28>

00000000000003c4 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 3c4:	1141                	addi	sp,sp,-16
 3c6:	e422                	sd	s0,8(sp)
 3c8:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 3ca:	ca05                	beqz	a2,3fa <memcmp+0x36>
 3cc:	fff6069b          	addiw	a3,a2,-1
 3d0:	1682                	slli	a3,a3,0x20
 3d2:	9281                	srli	a3,a3,0x20
 3d4:	0685                	addi	a3,a3,1
 3d6:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 3d8:	00054783          	lbu	a5,0(a0)
 3dc:	0005c703          	lbu	a4,0(a1)
 3e0:	00e79863          	bne	a5,a4,3f0 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 3e4:	0505                	addi	a0,a0,1
    p2++;
 3e6:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3e8:	fed518e3          	bne	a0,a3,3d8 <memcmp+0x14>
  }
  return 0;
 3ec:	4501                	li	a0,0
 3ee:	a019                	j	3f4 <memcmp+0x30>
      return *p1 - *p2;
 3f0:	40e7853b          	subw	a0,a5,a4
}
 3f4:	6422                	ld	s0,8(sp)
 3f6:	0141                	addi	sp,sp,16
 3f8:	8082                	ret
  return 0;
 3fa:	4501                	li	a0,0
 3fc:	bfe5                	j	3f4 <memcmp+0x30>

00000000000003fe <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3fe:	1141                	addi	sp,sp,-16
 400:	e406                	sd	ra,8(sp)
 402:	e022                	sd	s0,0(sp)
 404:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 406:	00000097          	auipc	ra,0x0
 40a:	f66080e7          	jalr	-154(ra) # 36c <memmove>
}
 40e:	60a2                	ld	ra,8(sp)
 410:	6402                	ld	s0,0(sp)
 412:	0141                	addi	sp,sp,16
 414:	8082                	ret

0000000000000416 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 416:	1f500893          	li	a7,501
 ecall
 41a:	00000073          	ecall
 ret
 41e:	8082                	ret

0000000000000420 <exit>:
.global exit
exit:
 li a7, SYS_exit
 420:	05d00893          	li	a7,93
 ecall
 424:	00000073          	ecall
 ret
 428:	8082                	ret

000000000000042a <wait>:
.global wait
wait:
 li a7, SYS_wait
 42a:	1f600893          	li	a7,502
 ecall
 42e:	00000073          	ecall
 ret
 432:	8082                	ret

0000000000000434 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 434:	03b00893          	li	a7,59
 ecall
 438:	00000073          	ecall
 ret
 43c:	8082                	ret

000000000000043e <read>:
.global read
read:
 li a7, SYS_read
 43e:	03f00893          	li	a7,63
 ecall
 442:	00000073          	ecall
 ret
 446:	8082                	ret

0000000000000448 <write>:
.global write
write:
 li a7, SYS_write
 448:	04000893          	li	a7,64
 ecall
 44c:	00000073          	ecall
 ret
 450:	8082                	ret

0000000000000452 <close>:
.global close
close:
 li a7, SYS_close
 452:	03900893          	li	a7,57
 ecall
 456:	00000073          	ecall
 ret
 45a:	8082                	ret

000000000000045c <kill>:
.global kill
kill:
 li a7, SYS_kill
 45c:	1f700893          	li	a7,503
 ecall
 460:	00000073          	ecall
 ret
 464:	8082                	ret

0000000000000466 <exec>:
.global exec
exec:
 li a7, SYS_exec
 466:	0dd00893          	li	a7,221
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <open>:
.global open
open:
 li a7, SYS_open
 470:	1fb00893          	li	a7,507
 ecall
 474:	00000073          	ecall
 ret
 478:	8082                	ret

000000000000047a <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 47a:	05000893          	li	a7,80
 ecall
 47e:	00000073          	ecall
 ret
 482:	8082                	ret

0000000000000484 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 484:	1fc00893          	li	a7,508
 ecall
 488:	00000073          	ecall
 ret
 48c:	8082                	ret

000000000000048e <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 48e:	03100893          	li	a7,49
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <dup>:
.global dup
dup:
 li a7, SYS_dup
 498:	48dd                	li	a7,23
 ecall
 49a:	00000073          	ecall
 ret
 49e:	8082                	ret

00000000000004a0 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 4a0:	02100893          	li	a7,33
 ecall
 4a4:	00000073          	ecall
 ret
 4a8:	8082                	ret

00000000000004aa <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4aa:	0ac00893          	li	a7,172
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4b4:	1f800893          	li	a7,504
 ecall
 4b8:	00000073          	ecall
 ret
 4bc:	8082                	ret

00000000000004be <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 4be:	1f900893          	li	a7,505
 ecall
 4c2:	00000073          	ecall
 ret
 4c6:	8082                	ret

00000000000004c8 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4c8:	1fa00893          	li	a7,506
 ecall
 4cc:	00000073          	ecall
 ret
 4d0:	8082                	ret

00000000000004d2 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 4d2:	20000893          	li	a7,512
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <dev>:
.global dev
dev:
 li a7, SYS_dev
 4dc:	20100893          	li	a7,513
 ecall
 4e0:	00000073          	ecall
 ret
 4e4:	8082                	ret

00000000000004e6 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 4e6:	20200893          	li	a7,514
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 4f0:	48c5                	li	a7,17
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <remove>:
.global remove
remove:
 li a7, SYS_remove
 4f8:	1fd00893          	li	a7,509
 ecall
 4fc:	00000073          	ecall
 ret
 500:	8082                	ret

0000000000000502 <trace>:
.global trace
trace:
 li a7, SYS_trace
 502:	1fe00893          	li	a7,510
 ecall
 506:	00000073          	ecall
 ret
 50a:	8082                	ret

000000000000050c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 50c:	1ff00893          	li	a7,511
 ecall
 510:	00000073          	ecall
 ret
 514:	8082                	ret

0000000000000516 <rename>:
.global rename
rename:
 li a7, SYS_rename
 516:	20300893          	li	a7,515
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 520:	0d200893          	li	a7,210
 ecall
 524:	00000073          	ecall
 ret
 528:	8082                	ret

000000000000052a <times>:
.global times
times:
 li a7, SYS_times
 52a:	09900893          	li	a7,153
 ecall
 52e:	00000073          	ecall
 ret
 532:	8082                	ret

0000000000000534 <uname>:
.global uname
uname:
 li a7, SYS_uname
 534:	0a000893          	li	a7,160
 ecall
 538:	00000073          	ecall
 ret
 53c:	8082                	ret

000000000000053e <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 53e:	19000893          	li	a7,400
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 548:	19100893          	li	a7,401
 ecall
 54c:	00000073          	ecall
 ret
 550:	8082                	ret

0000000000000552 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 552:	19200893          	li	a7,402
 ecall
 556:	00000073          	ecall
 ret
 55a:	8082                	ret

000000000000055c <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 55c:	1101                	addi	sp,sp,-32
 55e:	ec06                	sd	ra,24(sp)
 560:	e822                	sd	s0,16(sp)
 562:	1000                	addi	s0,sp,32
 564:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 568:	4605                	li	a2,1
 56a:	fef40593          	addi	a1,s0,-17
 56e:	00000097          	auipc	ra,0x0
 572:	eda080e7          	jalr	-294(ra) # 448 <write>
}
 576:	60e2                	ld	ra,24(sp)
 578:	6442                	ld	s0,16(sp)
 57a:	6105                	addi	sp,sp,32
 57c:	8082                	ret

000000000000057e <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 57e:	7139                	addi	sp,sp,-64
 580:	fc06                	sd	ra,56(sp)
 582:	f822                	sd	s0,48(sp)
 584:	f426                	sd	s1,40(sp)
 586:	ec4e                	sd	s3,24(sp)
 588:	0080                	addi	s0,sp,64
 58a:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 58c:	c299                	beqz	a3,592 <printint+0x14>
 58e:	0805c963          	bltz	a1,620 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 592:	2581                	sext.w	a1,a1
  neg = 0;
 594:	4881                	li	a7,0
  }

  i = 0;
 596:	fc040993          	addi	s3,s0,-64
  neg = 0;
 59a:	86ce                	mv	a3,s3
  i = 0;
 59c:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 59e:	2601                	sext.w	a2,a2
 5a0:	00000517          	auipc	a0,0x0
 5a4:	51850513          	addi	a0,a0,1304 # ab8 <digits>
 5a8:	883a                	mv	a6,a4
 5aa:	2705                	addiw	a4,a4,1
 5ac:	02c5f7bb          	remuw	a5,a1,a2
 5b0:	1782                	slli	a5,a5,0x20
 5b2:	9381                	srli	a5,a5,0x20
 5b4:	97aa                	add	a5,a5,a0
 5b6:	0007c783          	lbu	a5,0(a5)
 5ba:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 5be:	0005879b          	sext.w	a5,a1
 5c2:	02c5d5bb          	divuw	a1,a1,a2
 5c6:	0685                	addi	a3,a3,1
 5c8:	fec7f0e3          	bgeu	a5,a2,5a8 <printint+0x2a>
  if(neg)
 5cc:	00088c63          	beqz	a7,5e4 <printint+0x66>
    buf[i++] = '-';
 5d0:	fd070793          	addi	a5,a4,-48
 5d4:	00878733          	add	a4,a5,s0
 5d8:	02d00793          	li	a5,45
 5dc:	fef70823          	sb	a5,-16(a4)
 5e0:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 5e4:	02e05863          	blez	a4,614 <printint+0x96>
 5e8:	f04a                	sd	s2,32(sp)
 5ea:	fc040913          	addi	s2,s0,-64
 5ee:	993a                	add	s2,s2,a4
 5f0:	19fd                	addi	s3,s3,-1
 5f2:	99ba                	add	s3,s3,a4
 5f4:	377d                	addiw	a4,a4,-1
 5f6:	1702                	slli	a4,a4,0x20
 5f8:	9301                	srli	a4,a4,0x20
 5fa:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5fe:	fff94583          	lbu	a1,-1(s2)
 602:	8526                	mv	a0,s1
 604:	00000097          	auipc	ra,0x0
 608:	f58080e7          	jalr	-168(ra) # 55c <putc>
  while(--i >= 0)
 60c:	197d                	addi	s2,s2,-1
 60e:	ff3918e3          	bne	s2,s3,5fe <printint+0x80>
 612:	7902                	ld	s2,32(sp)
}
 614:	70e2                	ld	ra,56(sp)
 616:	7442                	ld	s0,48(sp)
 618:	74a2                	ld	s1,40(sp)
 61a:	69e2                	ld	s3,24(sp)
 61c:	6121                	addi	sp,sp,64
 61e:	8082                	ret
    x = -xx;
 620:	40b005bb          	negw	a1,a1
    neg = 1;
 624:	4885                	li	a7,1
    x = -xx;
 626:	bf85                	j	596 <printint+0x18>

0000000000000628 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 628:	715d                	addi	sp,sp,-80
 62a:	e486                	sd	ra,72(sp)
 62c:	e0a2                	sd	s0,64(sp)
 62e:	f84a                	sd	s2,48(sp)
 630:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 632:	0005c903          	lbu	s2,0(a1)
 636:	1a090a63          	beqz	s2,7ea <vprintf+0x1c2>
 63a:	fc26                	sd	s1,56(sp)
 63c:	f44e                	sd	s3,40(sp)
 63e:	f052                	sd	s4,32(sp)
 640:	ec56                	sd	s5,24(sp)
 642:	e85a                	sd	s6,16(sp)
 644:	e45e                	sd	s7,8(sp)
 646:	8aaa                	mv	s5,a0
 648:	8bb2                	mv	s7,a2
 64a:	00158493          	addi	s1,a1,1
  state = 0;
 64e:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 650:	02500a13          	li	s4,37
 654:	4b55                	li	s6,21
 656:	a839                	j	674 <vprintf+0x4c>
        putc(fd, c);
 658:	85ca                	mv	a1,s2
 65a:	8556                	mv	a0,s5
 65c:	00000097          	auipc	ra,0x0
 660:	f00080e7          	jalr	-256(ra) # 55c <putc>
 664:	a019                	j	66a <vprintf+0x42>
    } else if(state == '%'){
 666:	01498d63          	beq	s3,s4,680 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 66a:	0485                	addi	s1,s1,1
 66c:	fff4c903          	lbu	s2,-1(s1)
 670:	16090763          	beqz	s2,7de <vprintf+0x1b6>
    if(state == 0){
 674:	fe0999e3          	bnez	s3,666 <vprintf+0x3e>
      if(c == '%'){
 678:	ff4910e3          	bne	s2,s4,658 <vprintf+0x30>
        state = '%';
 67c:	89d2                	mv	s3,s4
 67e:	b7f5                	j	66a <vprintf+0x42>
      if(c == 'd'){
 680:	13490463          	beq	s2,s4,7a8 <vprintf+0x180>
 684:	f9d9079b          	addiw	a5,s2,-99
 688:	0ff7f793          	zext.b	a5,a5
 68c:	12fb6763          	bltu	s6,a5,7ba <vprintf+0x192>
 690:	f9d9079b          	addiw	a5,s2,-99
 694:	0ff7f713          	zext.b	a4,a5
 698:	12eb6163          	bltu	s6,a4,7ba <vprintf+0x192>
 69c:	00271793          	slli	a5,a4,0x2
 6a0:	00000717          	auipc	a4,0x0
 6a4:	3c070713          	addi	a4,a4,960 # a60 <malloc+0x186>
 6a8:	97ba                	add	a5,a5,a4
 6aa:	439c                	lw	a5,0(a5)
 6ac:	97ba                	add	a5,a5,a4
 6ae:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 6b0:	008b8913          	addi	s2,s7,8
 6b4:	4685                	li	a3,1
 6b6:	4629                	li	a2,10
 6b8:	000ba583          	lw	a1,0(s7)
 6bc:	8556                	mv	a0,s5
 6be:	00000097          	auipc	ra,0x0
 6c2:	ec0080e7          	jalr	-320(ra) # 57e <printint>
 6c6:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 6c8:	4981                	li	s3,0
 6ca:	b745                	j	66a <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6cc:	008b8913          	addi	s2,s7,8
 6d0:	4681                	li	a3,0
 6d2:	4629                	li	a2,10
 6d4:	000ba583          	lw	a1,0(s7)
 6d8:	8556                	mv	a0,s5
 6da:	00000097          	auipc	ra,0x0
 6de:	ea4080e7          	jalr	-348(ra) # 57e <printint>
 6e2:	8bca                	mv	s7,s2
      state = 0;
 6e4:	4981                	li	s3,0
 6e6:	b751                	j	66a <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 6e8:	008b8913          	addi	s2,s7,8
 6ec:	4681                	li	a3,0
 6ee:	4641                	li	a2,16
 6f0:	000ba583          	lw	a1,0(s7)
 6f4:	8556                	mv	a0,s5
 6f6:	00000097          	auipc	ra,0x0
 6fa:	e88080e7          	jalr	-376(ra) # 57e <printint>
 6fe:	8bca                	mv	s7,s2
      state = 0;
 700:	4981                	li	s3,0
 702:	b7a5                	j	66a <vprintf+0x42>
 704:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 706:	008b8c13          	addi	s8,s7,8
 70a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 70e:	03000593          	li	a1,48
 712:	8556                	mv	a0,s5
 714:	00000097          	auipc	ra,0x0
 718:	e48080e7          	jalr	-440(ra) # 55c <putc>
  putc(fd, 'x');
 71c:	07800593          	li	a1,120
 720:	8556                	mv	a0,s5
 722:	00000097          	auipc	ra,0x0
 726:	e3a080e7          	jalr	-454(ra) # 55c <putc>
 72a:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 72c:	00000b97          	auipc	s7,0x0
 730:	38cb8b93          	addi	s7,s7,908 # ab8 <digits>
 734:	03c9d793          	srli	a5,s3,0x3c
 738:	97de                	add	a5,a5,s7
 73a:	0007c583          	lbu	a1,0(a5)
 73e:	8556                	mv	a0,s5
 740:	00000097          	auipc	ra,0x0
 744:	e1c080e7          	jalr	-484(ra) # 55c <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 748:	0992                	slli	s3,s3,0x4
 74a:	397d                	addiw	s2,s2,-1
 74c:	fe0914e3          	bnez	s2,734 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 750:	8be2                	mv	s7,s8
      state = 0;
 752:	4981                	li	s3,0
 754:	6c02                	ld	s8,0(sp)
 756:	bf11                	j	66a <vprintf+0x42>
        s = va_arg(ap, char*);
 758:	008b8993          	addi	s3,s7,8
 75c:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 760:	02090163          	beqz	s2,782 <vprintf+0x15a>
        while(*s != 0){
 764:	00094583          	lbu	a1,0(s2)
 768:	c9a5                	beqz	a1,7d8 <vprintf+0x1b0>
          putc(fd, *s);
 76a:	8556                	mv	a0,s5
 76c:	00000097          	auipc	ra,0x0
 770:	df0080e7          	jalr	-528(ra) # 55c <putc>
          s++;
 774:	0905                	addi	s2,s2,1
        while(*s != 0){
 776:	00094583          	lbu	a1,0(s2)
 77a:	f9e5                	bnez	a1,76a <vprintf+0x142>
        s = va_arg(ap, char*);
 77c:	8bce                	mv	s7,s3
      state = 0;
 77e:	4981                	li	s3,0
 780:	b5ed                	j	66a <vprintf+0x42>
          s = "(null)";
 782:	00000917          	auipc	s2,0x0
 786:	2d690913          	addi	s2,s2,726 # a58 <malloc+0x17e>
        while(*s != 0){
 78a:	02800593          	li	a1,40
 78e:	bff1                	j	76a <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 790:	008b8913          	addi	s2,s7,8
 794:	000bc583          	lbu	a1,0(s7)
 798:	8556                	mv	a0,s5
 79a:	00000097          	auipc	ra,0x0
 79e:	dc2080e7          	jalr	-574(ra) # 55c <putc>
 7a2:	8bca                	mv	s7,s2
      state = 0;
 7a4:	4981                	li	s3,0
 7a6:	b5d1                	j	66a <vprintf+0x42>
        putc(fd, c);
 7a8:	02500593          	li	a1,37
 7ac:	8556                	mv	a0,s5
 7ae:	00000097          	auipc	ra,0x0
 7b2:	dae080e7          	jalr	-594(ra) # 55c <putc>
      state = 0;
 7b6:	4981                	li	s3,0
 7b8:	bd4d                	j	66a <vprintf+0x42>
        putc(fd, '%');
 7ba:	02500593          	li	a1,37
 7be:	8556                	mv	a0,s5
 7c0:	00000097          	auipc	ra,0x0
 7c4:	d9c080e7          	jalr	-612(ra) # 55c <putc>
        putc(fd, c);
 7c8:	85ca                	mv	a1,s2
 7ca:	8556                	mv	a0,s5
 7cc:	00000097          	auipc	ra,0x0
 7d0:	d90080e7          	jalr	-624(ra) # 55c <putc>
      state = 0;
 7d4:	4981                	li	s3,0
 7d6:	bd51                	j	66a <vprintf+0x42>
        s = va_arg(ap, char*);
 7d8:	8bce                	mv	s7,s3
      state = 0;
 7da:	4981                	li	s3,0
 7dc:	b579                	j	66a <vprintf+0x42>
 7de:	74e2                	ld	s1,56(sp)
 7e0:	79a2                	ld	s3,40(sp)
 7e2:	7a02                	ld	s4,32(sp)
 7e4:	6ae2                	ld	s5,24(sp)
 7e6:	6b42                	ld	s6,16(sp)
 7e8:	6ba2                	ld	s7,8(sp)
    }
  }
}
 7ea:	60a6                	ld	ra,72(sp)
 7ec:	6406                	ld	s0,64(sp)
 7ee:	7942                	ld	s2,48(sp)
 7f0:	6161                	addi	sp,sp,80
 7f2:	8082                	ret

00000000000007f4 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7f4:	715d                	addi	sp,sp,-80
 7f6:	ec06                	sd	ra,24(sp)
 7f8:	e822                	sd	s0,16(sp)
 7fa:	1000                	addi	s0,sp,32
 7fc:	e010                	sd	a2,0(s0)
 7fe:	e414                	sd	a3,8(s0)
 800:	e818                	sd	a4,16(s0)
 802:	ec1c                	sd	a5,24(s0)
 804:	03043023          	sd	a6,32(s0)
 808:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 80c:	8622                	mv	a2,s0
 80e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 812:	00000097          	auipc	ra,0x0
 816:	e16080e7          	jalr	-490(ra) # 628 <vprintf>
}
 81a:	60e2                	ld	ra,24(sp)
 81c:	6442                	ld	s0,16(sp)
 81e:	6161                	addi	sp,sp,80
 820:	8082                	ret

0000000000000822 <printf>:

void
printf(const char *fmt, ...)
{
 822:	711d                	addi	sp,sp,-96
 824:	ec06                	sd	ra,24(sp)
 826:	e822                	sd	s0,16(sp)
 828:	1000                	addi	s0,sp,32
 82a:	e40c                	sd	a1,8(s0)
 82c:	e810                	sd	a2,16(s0)
 82e:	ec14                	sd	a3,24(s0)
 830:	f018                	sd	a4,32(s0)
 832:	f41c                	sd	a5,40(s0)
 834:	03043823          	sd	a6,48(s0)
 838:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 83c:	00840613          	addi	a2,s0,8
 840:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 844:	85aa                	mv	a1,a0
 846:	4505                	li	a0,1
 848:	00000097          	auipc	ra,0x0
 84c:	de0080e7          	jalr	-544(ra) # 628 <vprintf>
}
 850:	60e2                	ld	ra,24(sp)
 852:	6442                	ld	s0,16(sp)
 854:	6125                	addi	sp,sp,96
 856:	8082                	ret

0000000000000858 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 858:	1141                	addi	sp,sp,-16
 85a:	e422                	sd	s0,8(sp)
 85c:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 85e:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 862:	00000797          	auipc	a5,0x0
 866:	6767b783          	ld	a5,1654(a5) # ed8 <freep>
 86a:	a02d                	j	894 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 86c:	4618                	lw	a4,8(a2)
 86e:	9f2d                	addw	a4,a4,a1
 870:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 874:	6398                	ld	a4,0(a5)
 876:	6310                	ld	a2,0(a4)
 878:	a83d                	j	8b6 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 87a:	ff852703          	lw	a4,-8(a0)
 87e:	9f31                	addw	a4,a4,a2
 880:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 882:	ff053683          	ld	a3,-16(a0)
 886:	a091                	j	8ca <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 888:	6398                	ld	a4,0(a5)
 88a:	00e7e463          	bltu	a5,a4,892 <free+0x3a>
 88e:	00e6ea63          	bltu	a3,a4,8a2 <free+0x4a>
{
 892:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 894:	fed7fae3          	bgeu	a5,a3,888 <free+0x30>
 898:	6398                	ld	a4,0(a5)
 89a:	00e6e463          	bltu	a3,a4,8a2 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 89e:	fee7eae3          	bltu	a5,a4,892 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 8a2:	ff852583          	lw	a1,-8(a0)
 8a6:	6390                	ld	a2,0(a5)
 8a8:	02059813          	slli	a6,a1,0x20
 8ac:	01c85713          	srli	a4,a6,0x1c
 8b0:	9736                	add	a4,a4,a3
 8b2:	fae60de3          	beq	a2,a4,86c <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 8b6:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 8ba:	4790                	lw	a2,8(a5)
 8bc:	02061593          	slli	a1,a2,0x20
 8c0:	01c5d713          	srli	a4,a1,0x1c
 8c4:	973e                	add	a4,a4,a5
 8c6:	fae68ae3          	beq	a3,a4,87a <free+0x22>
    p->s.ptr = bp->s.ptr;
 8ca:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8cc:	00000717          	auipc	a4,0x0
 8d0:	60f73623          	sd	a5,1548(a4) # ed8 <freep>
}
 8d4:	6422                	ld	s0,8(sp)
 8d6:	0141                	addi	sp,sp,16
 8d8:	8082                	ret

00000000000008da <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8da:	7139                	addi	sp,sp,-64
 8dc:	fc06                	sd	ra,56(sp)
 8de:	f822                	sd	s0,48(sp)
 8e0:	f426                	sd	s1,40(sp)
 8e2:	ec4e                	sd	s3,24(sp)
 8e4:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8e6:	02051493          	slli	s1,a0,0x20
 8ea:	9081                	srli	s1,s1,0x20
 8ec:	04bd                	addi	s1,s1,15
 8ee:	8091                	srli	s1,s1,0x4
 8f0:	0014899b          	addiw	s3,s1,1
 8f4:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 8f6:	00000517          	auipc	a0,0x0
 8fa:	5e253503          	ld	a0,1506(a0) # ed8 <freep>
 8fe:	c915                	beqz	a0,932 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 900:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 902:	4798                	lw	a4,8(a5)
 904:	08977f63          	bgeu	a4,s1,9a2 <malloc+0xc8>
 908:	f04a                	sd	s2,32(sp)
 90a:	e852                	sd	s4,16(sp)
 90c:	e456                	sd	s5,8(sp)
 90e:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 910:	8a4e                	mv	s4,s3
 912:	0009871b          	sext.w	a4,s3
 916:	6685                	lui	a3,0x1
 918:	00d77363          	bgeu	a4,a3,91e <malloc+0x44>
 91c:	6a05                	lui	s4,0x1
 91e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 922:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 926:	00000917          	auipc	s2,0x0
 92a:	5b290913          	addi	s2,s2,1458 # ed8 <freep>
  if(p == (char*)-1)
 92e:	5afd                	li	s5,-1
 930:	a099                	j	976 <malloc+0x9c>
 932:	f04a                	sd	s2,32(sp)
 934:	e852                	sd	s4,16(sp)
 936:	e456                	sd	s5,8(sp)
 938:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 93a:	00000717          	auipc	a4,0x0
 93e:	59e70713          	addi	a4,a4,1438 # ed8 <freep>
 942:	00000797          	auipc	a5,0x0
 946:	59e78793          	addi	a5,a5,1438 # ee0 <base>
 94a:	e31c                	sd	a5,0(a4)
 94c:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 94e:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 952:	bf7d                	j	910 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 954:	6398                	ld	a4,0(a5)
 956:	e118                	sd	a4,0(a0)
 958:	a08d                	j	9ba <malloc+0xe0>
  hp->s.size = nu;
 95a:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 95e:	0541                	addi	a0,a0,16
 960:	00000097          	auipc	ra,0x0
 964:	ef8080e7          	jalr	-264(ra) # 858 <free>
  return freep;
 968:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 96c:	c13d                	beqz	a0,9d2 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 96e:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 970:	4798                	lw	a4,8(a5)
 972:	02977463          	bgeu	a4,s1,99a <malloc+0xc0>
    if(p == freep)
 976:	00093703          	ld	a4,0(s2)
 97a:	853e                	mv	a0,a5
 97c:	fef719e3          	bne	a4,a5,96e <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 980:	8552                	mv	a0,s4
 982:	00000097          	auipc	ra,0x0
 986:	b32080e7          	jalr	-1230(ra) # 4b4 <sbrk>
  if(p == (char*)-1)
 98a:	fd5518e3          	bne	a0,s5,95a <malloc+0x80>
        return 0;
 98e:	4501                	li	a0,0
 990:	7902                	ld	s2,32(sp)
 992:	6a42                	ld	s4,16(sp)
 994:	6aa2                	ld	s5,8(sp)
 996:	6b02                	ld	s6,0(sp)
 998:	a03d                	j	9c6 <malloc+0xec>
 99a:	7902                	ld	s2,32(sp)
 99c:	6a42                	ld	s4,16(sp)
 99e:	6aa2                	ld	s5,8(sp)
 9a0:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 9a2:	fae489e3          	beq	s1,a4,954 <malloc+0x7a>
        p->s.size -= nunits;
 9a6:	4137073b          	subw	a4,a4,s3
 9aa:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9ac:	02071693          	slli	a3,a4,0x20
 9b0:	01c6d713          	srli	a4,a3,0x1c
 9b4:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9b6:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9ba:	00000717          	auipc	a4,0x0
 9be:	50a73f23          	sd	a0,1310(a4) # ed8 <freep>
      return (void*)(p + 1);
 9c2:	01078513          	addi	a0,a5,16
  }
}
 9c6:	70e2                	ld	ra,56(sp)
 9c8:	7442                	ld	s0,48(sp)
 9ca:	74a2                	ld	s1,40(sp)
 9cc:	69e2                	ld	s3,24(sp)
 9ce:	6121                	addi	sp,sp,64
 9d0:	8082                	ret
 9d2:	7902                	ld	s2,32(sp)
 9d4:	6a42                	ld	s4,16(sp)
 9d6:	6aa2                	ld	s5,8(sp)
 9d8:	6b02                	ld	s6,0(sp)
 9da:	b7f5                	j	9c6 <malloc+0xec>
