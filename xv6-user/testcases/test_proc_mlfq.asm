
xv6-user/testcases/_test_proc_mlfq:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <write_mlfq_completion>:
#include "test.h"

#define ITERATIONS 1000000
#define LOOP 100

void write_mlfq_completion(int id, int init_prio, int final_prio) {
   0:	7115                	addi	sp,sp,-224
   2:	ed86                	sd	ra,216(sp)
   4:	e9a2                	sd	s0,208(sp)
   6:	1180                	addi	s0,sp,224
    char buffer[100]; 
    int pos = 0;
    
    const char prefix[] = "MLFQ Scheduler Process ";
   8:	00001797          	auipc	a5,0x1
   c:	d5878793          	addi	a5,a5,-680 # d60 <malloc+0x102>
  10:	6398                	ld	a4,0(a5)
  12:	f6e43823          	sd	a4,-144(s0)
  16:	6794                	ld	a3,8(a5)
  18:	f6d43c23          	sd	a3,-136(s0)
  1c:	6b9c                	ld	a5,16(a5)
  1e:	f8f43023          	sd	a5,-128(s0)
    for (int i = 0; prefix[i] != '\0'; i++) {
  22:	0ff77713          	zext.b	a4,a4
  26:	c351                	beqz	a4,aa <write_mlfq_completion+0xaa>
  28:	f8840893          	addi	a7,s0,-120
  2c:	f7140693          	addi	a3,s0,-143
  30:	87c6                	mv	a5,a7
        buffer[pos++] = prefix[i];
  32:	00e78023          	sb	a4,0(a5)
    for (int i = 0; prefix[i] != '\0'; i++) {
  36:	0006c703          	lbu	a4,0(a3)
  3a:	883e                	mv	a6,a5
  3c:	0785                	addi	a5,a5,1
  3e:	0685                	addi	a3,a3,1
  40:	fb6d                	bnez	a4,32 <write_mlfq_completion+0x32>
        buffer[pos++] = prefix[i];
  42:	4118083b          	subw	a6,a6,a7
  46:	2805                	addiw	a6,a6,1
    }
    
    int temp = id;
    if (temp == 0) {
  48:	c52d                	beqz	a0,b2 <write_mlfq_completion+0xb2>
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
  4a:	f2040693          	addi	a3,s0,-224
        int num_pos = 0;
  4e:	4701                	li	a4,0
            num_str[num_pos++] = '0' + (temp % 10);
  50:	48a9                	li	a7,10
        while (temp > 0) {
  52:	4e25                	li	t3,9
  54:	04a05d63          	blez	a0,ae <write_mlfq_completion+0xae>
            num_str[num_pos++] = '0' + (temp % 10);
  58:	833a                	mv	t1,a4
  5a:	2705                	addiw	a4,a4,1
  5c:	031567bb          	remw	a5,a0,a7
  60:	0307879b          	addiw	a5,a5,48
  64:	00f68023          	sb	a5,0(a3)
            temp /= 10;
  68:	87aa                	mv	a5,a0
  6a:	0315453b          	divw	a0,a0,a7
        while (temp > 0) {
  6e:	0685                	addi	a3,a3,1
  70:	fefe44e3          	blt	t3,a5,58 <write_mlfq_completion+0x58>
        }
        for (int i = num_pos - 1; i >= 0; i--) {
  74:	0e034b63          	bltz	t1,16a <write_mlfq_completion+0x16a>
  78:	f2040713          	addi	a4,s0,-224
  7c:	971a                	add	a4,a4,t1
  7e:	f8840793          	addi	a5,s0,-120
  82:	97c2                	add	a5,a5,a6
  84:	f8940893          	addi	a7,s0,-119
  88:	98c2                	add	a7,a7,a6
  8a:	02031693          	slli	a3,t1,0x20
  8e:	9281                	srli	a3,a3,0x20
  90:	98b6                	add	a7,a7,a3
            buffer[pos++] = num_str[i];
  92:	00074683          	lbu	a3,0(a4)
  96:	00d78023          	sb	a3,0(a5)
        for (int i = num_pos - 1; i >= 0; i--) {
  9a:	177d                	addi	a4,a4,-1
  9c:	0785                	addi	a5,a5,1
  9e:	ff179ae3          	bne	a5,a7,92 <write_mlfq_completion+0x92>
  a2:	2805                	addiw	a6,a6,1
  a4:	0068053b          	addw	a0,a6,t1
  a8:	a839                	j	c6 <write_mlfq_completion+0xc6>
    int pos = 0;
  aa:	4801                	li	a6,0
  ac:	bf71                	j	48 <write_mlfq_completion+0x48>
        while (temp > 0) {
  ae:	8542                	mv	a0,a6
  b0:	a819                	j	c6 <write_mlfq_completion+0xc6>
        buffer[pos++] = '0';
  b2:	0018051b          	addiw	a0,a6,1
  b6:	ff080793          	addi	a5,a6,-16
  ba:	00878833          	add	a6,a5,s0
  be:	03000793          	li	a5,48
  c2:	f8f80c23          	sb	a5,-104(a6)
        }
    }
    
    const char middle[] = " with initial priority ";
  c6:	00001797          	auipc	a5,0x1
  ca:	cb278793          	addi	a5,a5,-846 # d78 <malloc+0x11a>
  ce:	6398                	ld	a4,0(a5)
  d0:	f4e43c23          	sd	a4,-168(s0)
  d4:	6794                	ld	a3,8(a5)
  d6:	f6d43023          	sd	a3,-160(s0)
  da:	6b9c                	ld	a5,16(a5)
  dc:	f6f43423          	sd	a5,-152(s0)
    for (int i = 0; middle[i] != '\0'; i++) {
  e0:	0ff77713          	zext.b	a4,a4
  e4:	c315                	beqz	a4,108 <write_mlfq_completion+0x108>
  e6:	0015079b          	addiw	a5,a0,1
  ea:	f5940693          	addi	a3,s0,-167
        buffer[pos++] = middle[i];
  ee:	f8840813          	addi	a6,s0,-120
  f2:	00f80533          	add	a0,a6,a5
  f6:	fee50fa3          	sb	a4,-1(a0)
    for (int i = 0; middle[i] != '\0'; i++) {
  fa:	0006c703          	lbu	a4,0(a3)
  fe:	853e                	mv	a0,a5
 100:	0785                	addi	a5,a5,1
 102:	0685                	addi	a3,a3,1
 104:	f77d                	bnez	a4,f2 <write_mlfq_completion+0xf2>
        buffer[pos++] = middle[i];
 106:	2501                	sext.w	a0,a0
    }
    
    temp = init_prio;
    if (temp == 0) {
 108:	c5ad                	beqz	a1,172 <write_mlfq_completion+0x172>
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
 10a:	f2040693          	addi	a3,s0,-224
        int num_pos = 0;
 10e:	4701                	li	a4,0
            num_str[num_pos++] = '0' + (temp % 10);
 110:	4829                	li	a6,10
        while (temp > 0) {
 112:	4325                	li	t1,9
 114:	04b05d63          	blez	a1,16e <write_mlfq_completion+0x16e>
            num_str[num_pos++] = '0' + (temp % 10);
 118:	88ba                	mv	a7,a4
 11a:	2705                	addiw	a4,a4,1
 11c:	0305e7bb          	remw	a5,a1,a6
 120:	0307879b          	addiw	a5,a5,48
 124:	00f68023          	sb	a5,0(a3)
            temp /= 10;
 128:	87ae                	mv	a5,a1
 12a:	0305c5bb          	divw	a1,a1,a6
        while (temp > 0) {
 12e:	0685                	addi	a3,a3,1
 130:	fef344e3          	blt	t1,a5,118 <write_mlfq_completion+0x118>
        }
        for (int i = num_pos - 1; i >= 0; i--) {
 134:	1008c063          	bltz	a7,234 <write_mlfq_completion+0x234>
 138:	f2040713          	addi	a4,s0,-224
 13c:	9746                	add	a4,a4,a7
 13e:	f8840793          	addi	a5,s0,-120
 142:	97aa                	add	a5,a5,a0
 144:	f8940813          	addi	a6,s0,-119
 148:	982a                	add	a6,a6,a0
 14a:	02089693          	slli	a3,a7,0x20
 14e:	9281                	srli	a3,a3,0x20
 150:	9836                	add	a6,a6,a3
            buffer[pos++] = num_str[i];
 152:	00074683          	lbu	a3,0(a4)
 156:	00d78023          	sb	a3,0(a5)
        for (int i = num_pos - 1; i >= 0; i--) {
 15a:	177d                	addi	a4,a4,-1
 15c:	0785                	addi	a5,a5,1
 15e:	ff079ae3          	bne	a5,a6,152 <write_mlfq_completion+0x152>
 162:	2505                	addiw	a0,a0,1
 164:	011505bb          	addw	a1,a0,a7
 168:	a839                	j	186 <write_mlfq_completion+0x186>
        for (int i = num_pos - 1; i >= 0; i--) {
 16a:	8542                	mv	a0,a6
 16c:	bfa9                	j	c6 <write_mlfq_completion+0xc6>
        while (temp > 0) {
 16e:	85aa                	mv	a1,a0
 170:	a819                	j	186 <write_mlfq_completion+0x186>
        buffer[pos++] = '0';
 172:	0015059b          	addiw	a1,a0,1
 176:	ff050793          	addi	a5,a0,-16
 17a:	00878533          	add	a0,a5,s0
 17e:	03000793          	li	a5,48
 182:	f8f50c23          	sb	a5,-104(a0)
        }
    }
    
    const char connector[] = " and final priority ";
 186:	00001797          	auipc	a5,0x1
 18a:	c0a78793          	addi	a5,a5,-1014 # d90 <malloc+0x132>
 18e:	6398                	ld	a4,0(a5)
 190:	6794                	ld	a3,8(a5)
 192:	f4e43023          	sd	a4,-192(s0)
 196:	f4d43423          	sd	a3,-184(s0)
 19a:	4b94                	lw	a3,16(a5)
 19c:	f4d42823          	sw	a3,-176(s0)
 1a0:	0147c783          	lbu	a5,20(a5)
 1a4:	f4f40a23          	sb	a5,-172(s0)
    for (int i = 0; connector[i] != '\0'; i++) {
 1a8:	0ff77713          	zext.b	a4,a4
 1ac:	c315                	beqz	a4,1d0 <write_mlfq_completion+0x1d0>
 1ae:	0015879b          	addiw	a5,a1,1
 1b2:	f4140693          	addi	a3,s0,-191
        buffer[pos++] = connector[i];
 1b6:	f8840513          	addi	a0,s0,-120
 1ba:	00f505b3          	add	a1,a0,a5
 1be:	fee58fa3          	sb	a4,-1(a1)
    for (int i = 0; connector[i] != '\0'; i++) {
 1c2:	0006c703          	lbu	a4,0(a3)
 1c6:	85be                	mv	a1,a5
 1c8:	0785                	addi	a5,a5,1
 1ca:	0685                	addi	a3,a3,1
 1cc:	f77d                	bnez	a4,1ba <write_mlfq_completion+0x1ba>
        buffer[pos++] = connector[i];
 1ce:	2581                	sext.w	a1,a1
    }
    
    temp = final_prio;
    if (temp == 0) {
 1d0:	c635                	beqz	a2,23c <write_mlfq_completion+0x23c>
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
 1d2:	f2040693          	addi	a3,s0,-224
        int num_pos = 0;
 1d6:	4701                	li	a4,0
            num_str[num_pos++] = '0' + (temp % 10);
 1d8:	4529                	li	a0,10
        while (temp > 0) {
 1da:	4325                	li	t1,9
 1dc:	04c05e63          	blez	a2,238 <write_mlfq_completion+0x238>
            num_str[num_pos++] = '0' + (temp % 10);
 1e0:	883a                	mv	a6,a4
 1e2:	2705                	addiw	a4,a4,1
 1e4:	02a667bb          	remw	a5,a2,a0
 1e8:	0307879b          	addiw	a5,a5,48
 1ec:	00f68023          	sb	a5,0(a3)
            temp /= 10;
 1f0:	87b2                	mv	a5,a2
 1f2:	02a6463b          	divw	a2,a2,a0
        while (temp > 0) {
 1f6:	0685                	addi	a3,a3,1
 1f8:	fef344e3          	blt	t1,a5,1e0 <write_mlfq_completion+0x1e0>
        }
        for (int i = num_pos - 1; i >= 0; i--) {
 1fc:	0a084363          	bltz	a6,2a2 <write_mlfq_completion+0x2a2>
 200:	f2040713          	addi	a4,s0,-224
 204:	9742                	add	a4,a4,a6
 206:	f8840793          	addi	a5,s0,-120
 20a:	97ae                	add	a5,a5,a1
 20c:	f8940613          	addi	a2,s0,-119
 210:	962e                	add	a2,a2,a1
 212:	02081693          	slli	a3,a6,0x20
 216:	9281                	srli	a3,a3,0x20
 218:	9636                	add	a2,a2,a3
            buffer[pos++] = num_str[i];
 21a:	00074683          	lbu	a3,0(a4)
 21e:	00d78023          	sb	a3,0(a5)
        for (int i = num_pos - 1; i >= 0; i--) {
 222:	177d                	addi	a4,a4,-1
 224:	0785                	addi	a5,a5,1
 226:	fef61ae3          	bne	a2,a5,21a <write_mlfq_completion+0x21a>
 22a:	0015861b          	addiw	a2,a1,1
 22e:	0106063b          	addw	a2,a2,a6
 232:	a839                	j	250 <write_mlfq_completion+0x250>
        for (int i = num_pos - 1; i >= 0; i--) {
 234:	85aa                	mv	a1,a0
 236:	bf81                	j	186 <write_mlfq_completion+0x186>
        while (temp > 0) {
 238:	862e                	mv	a2,a1
 23a:	a819                	j	250 <write_mlfq_completion+0x250>
        buffer[pos++] = '0';
 23c:	0015861b          	addiw	a2,a1,1
 240:	ff058793          	addi	a5,a1,-16
 244:	008785b3          	add	a1,a5,s0
 248:	03000793          	li	a5,48
 24c:	f8f58c23          	sb	a5,-104(a1)
        }
    }
    
    const char suffix[] = " completed\n";
 250:	00001797          	auipc	a5,0x1
 254:	b6078793          	addi	a5,a5,-1184 # db0 <malloc+0x152>
 258:	6398                	ld	a4,0(a5)
 25a:	f2e43823          	sd	a4,-208(s0)
 25e:	479c                	lw	a5,8(a5)
 260:	f2f42c23          	sw	a5,-200(s0)
    for (int i = 0; suffix[i] != '\0'; i++) {
 264:	0ff77713          	zext.b	a4,a4
 268:	c315                	beqz	a4,28c <write_mlfq_completion+0x28c>
 26a:	0016079b          	addiw	a5,a2,1
 26e:	f3140693          	addi	a3,s0,-207
        buffer[pos++] = suffix[i];
 272:	f8840593          	addi	a1,s0,-120
 276:	00f58633          	add	a2,a1,a5
 27a:	fee60fa3          	sb	a4,-1(a2)
    for (int i = 0; suffix[i] != '\0'; i++) {
 27e:	0006c703          	lbu	a4,0(a3)
 282:	863e                	mv	a2,a5
 284:	0785                	addi	a5,a5,1
 286:	0685                	addi	a3,a3,1
 288:	f77d                	bnez	a4,276 <write_mlfq_completion+0x276>
        buffer[pos++] = suffix[i];
 28a:	2601                	sext.w	a2,a2
    }
    
    write(1, buffer, pos);
 28c:	f8840593          	addi	a1,s0,-120
 290:	4505                	li	a0,1
 292:	00000097          	auipc	ra,0x0
 296:	53a080e7          	jalr	1338(ra) # 7cc <write>
}
 29a:	60ee                	ld	ra,216(sp)
 29c:	644e                	ld	s0,208(sp)
 29e:	612d                	addi	sp,sp,224
 2a0:	8082                	ret
        for (int i = num_pos - 1; i >= 0; i--) {
 2a2:	862e                	mv	a2,a1
 2a4:	b775                	j	250 <write_mlfq_completion+0x250>

00000000000002a6 <cpu_intensive_task>:

void cpu_intensive_task(int id, int priority) {
 2a6:	7179                	addi	sp,sp,-48
 2a8:	f406                	sd	ra,40(sp)
 2aa:	f022                	sd	s0,32(sp)
 2ac:	ec26                	sd	s1,24(sp)
 2ae:	e84a                	sd	s2,16(sp)
 2b0:	1800                	addi	s0,sp,48
 2b2:	84aa                	mv	s1,a0
 2b4:	892e                	mv	s2,a1
    volatile long long count = 0;
 2b6:	fc043c23          	sd	zero,-40(s0)
 2ba:	3e800593          	li	a1,1000
    for(int loop = 0; loop < LOOP*10; loop++) {
        for(int i = 0; i < ITERATIONS; i++) {
 2be:	000f4637          	lui	a2,0xf4
 2c2:	24060613          	addi	a2,a2,576 # f4240 <__global_pointer$+0xf271c>
void cpu_intensive_task(int id, int priority) {
 2c6:	4781                	li	a5,0
            count += (long long)i * (long long) i;
 2c8:	fd843683          	ld	a3,-40(s0)
 2cc:	02f78733          	mul	a4,a5,a5
 2d0:	9736                	add	a4,a4,a3
 2d2:	fce43c23          	sd	a4,-40(s0)
        for(int i = 0; i < ITERATIONS; i++) {
 2d6:	0785                	addi	a5,a5,1
 2d8:	fec798e3          	bne	a5,a2,2c8 <cpu_intensive_task+0x22>
    for(int loop = 0; loop < LOOP*10; loop++) {
 2dc:	35fd                	addiw	a1,a1,-1
 2de:	f5e5                	bnez	a1,2c6 <cpu_intensive_task+0x20>
            if(i % (ITERATIONS/2) == 0) {
                // printf("CPU Process %d (prio %d): iteration %d\n", id, priority, i);
            }
        }
    }
    int final_prio = get_priority();
 2e0:	00000097          	auipc	ra,0x0
 2e4:	5f6080e7          	jalr	1526(ra) # 8d6 <get_priority>
 2e8:	862a                	mv	a2,a0
    write_mlfq_completion(id, priority, final_prio);
 2ea:	85ca                	mv	a1,s2
 2ec:	8526                	mv	a0,s1
 2ee:	00000097          	auipc	ra,0x0
 2f2:	d12080e7          	jalr	-750(ra) # 0 <write_mlfq_completion>
}
 2f6:	70a2                	ld	ra,40(sp)
 2f8:	7402                	ld	s0,32(sp)
 2fa:	64e2                	ld	s1,24(sp)
 2fc:	6942                	ld	s2,16(sp)
 2fe:	6145                	addi	sp,sp,48
 300:	8082                	ret

0000000000000302 <io_intensive_task>:

void io_intensive_task(int id, int priority) {
 302:	7179                	addi	sp,sp,-48
 304:	f406                	sd	ra,40(sp)
 306:	f022                	sd	s0,32(sp)
 308:	ec26                	sd	s1,24(sp)
 30a:	e84a                	sd	s2,16(sp)
 30c:	e44e                	sd	s3,8(sp)
 30e:	1800                	addi	s0,sp,48
 310:	892a                	mv	s2,a0
 312:	89ae                	mv	s3,a1
 314:	44f9                	li	s1,30
    for(int i = 0; i < 30; i++) {
        // printf("IO Process %d (prio %d): iteration %d\n", id, priority, i);
        sleep(1);  // Simulate I/O operation
 316:	4505                	li	a0,1
 318:	00000097          	auipc	ra,0x0
 31c:	52a080e7          	jalr	1322(ra) # 842 <sleep>
    for(int i = 0; i < 30; i++) {
 320:	34fd                	addiw	s1,s1,-1
 322:	f8f5                	bnez	s1,316 <io_intensive_task+0x14>
    }
    int final_prio = get_priority();
 324:	00000097          	auipc	ra,0x0
 328:	5b2080e7          	jalr	1458(ra) # 8d6 <get_priority>
 32c:	862a                	mv	a2,a0
    write_mlfq_completion(id, priority, final_prio);
 32e:	85ce                	mv	a1,s3
 330:	854a                	mv	a0,s2
 332:	00000097          	auipc	ra,0x0
 336:	cce080e7          	jalr	-818(ra) # 0 <write_mlfq_completion>
}
 33a:	70a2                	ld	ra,40(sp)
 33c:	7402                	ld	s0,32(sp)
 33e:	64e2                	ld	s1,24(sp)
 340:	6942                	ld	s2,16(sp)
 342:	69a2                	ld	s3,8(sp)
 344:	6145                	addi	sp,sp,48
 346:	8082                	ret

0000000000000348 <mixed_task>:

void mixed_task(int id, int priority) {
 348:	7139                	addi	sp,sp,-64
 34a:	fc06                	sd	ra,56(sp)
 34c:	f822                	sd	s0,48(sp)
 34e:	f426                	sd	s1,40(sp)
 350:	f04a                	sd	s2,32(sp)
 352:	ec4e                	sd	s3,24(sp)
 354:	e852                	sd	s4,16(sp)
 356:	0080                	addi	s0,sp,64
 358:	89aa                	mv	s3,a0
 35a:	8a2e                	mv	s4,a1
    volatile long long count = 0;
 35c:	fc043423          	sd	zero,-56(s0)
 360:	4951                	li	s2,20
    for(int i = 0; i < 20; i++) {
        // Do some computation
        for(int j = 0; j < ITERATIONS/10; j++) {
 362:	64e1                	lui	s1,0x18
 364:	6a048493          	addi	s1,s1,1696 # 186a0 <__global_pointer$+0x16b7c>
void mixed_task(int id, int priority) {
 368:	4781                	li	a5,0
            count += (long long)j * (long long) j;
 36a:	fc843683          	ld	a3,-56(s0)
 36e:	02f78733          	mul	a4,a5,a5
 372:	9736                	add	a4,a4,a3
 374:	fce43423          	sd	a4,-56(s0)
        for(int j = 0; j < ITERATIONS/10; j++) {
 378:	0785                	addi	a5,a5,1
 37a:	fe9798e3          	bne	a5,s1,36a <mixed_task+0x22>
        }
        // printf("Mixed Process %d (priority %d): iteration %d\n", id, priority, i);
        sleep(1);  // Some I/O
 37e:	4505                	li	a0,1
 380:	00000097          	auipc	ra,0x0
 384:	4c2080e7          	jalr	1218(ra) # 842 <sleep>
    for(int i = 0; i < 20; i++) {
 388:	397d                	addiw	s2,s2,-1
 38a:	fc091fe3          	bnez	s2,368 <mixed_task+0x20>
    }
    int final_prio = get_priority();
 38e:	00000097          	auipc	ra,0x0
 392:	548080e7          	jalr	1352(ra) # 8d6 <get_priority>
 396:	862a                	mv	a2,a0
    write_mlfq_completion(id, priority, final_prio);
 398:	85d2                	mv	a1,s4
 39a:	854e                	mv	a0,s3
 39c:	00000097          	auipc	ra,0x0
 3a0:	c64080e7          	jalr	-924(ra) # 0 <write_mlfq_completion>
}
 3a4:	70e2                	ld	ra,56(sp)
 3a6:	7442                	ld	s0,48(sp)
 3a8:	74a2                	ld	s1,40(sp)
 3aa:	7902                	ld	s2,32(sp)
 3ac:	69e2                	ld	s3,24(sp)
 3ae:	6a42                	ld	s4,16(sp)
 3b0:	6121                	addi	sp,sp,64
 3b2:	8082                	ret

00000000000003b4 <main>:
* and the lowest priority CPU-bound (P1) should complete last.
* CPU-intensive process P1 & P3 will have an ending priority lower than initial, 
* while I/O-intensive process P4 will have an higher priority than the initial one.
*/

int main() {
 3b4:	1141                	addi	sp,sp,-16
 3b6:	e406                	sd	ra,8(sp)
 3b8:	e022                	sd	s0,0(sp)
 3ba:	0800                	addi	s0,sp,16
    printf("Testing MLFQ Scheduler - Basic\n");
 3bc:	00001517          	auipc	a0,0x1
 3c0:	a0450513          	addi	a0,a0,-1532 # dc0 <malloc+0x162>
 3c4:	00000097          	auipc	ra,0x0
 3c8:	7e2080e7          	jalr	2018(ra) # ba6 <printf>

    int pid1, pid2, pid3, pid4, pid5;
    
    // Low priority CPU-bound (may be demoted)
    if((pid1=fork())==0) {
 3cc:	00000097          	auipc	ra,0x0
 3d0:	3ce080e7          	jalr	974(ra) # 79a <fork>
 3d4:	e10d                	bnez	a0,3f6 <main+0x42>
        set_priority(10);   // Lowest priority (largest number)
 3d6:	4529                	li	a0,10
 3d8:	00000097          	auipc	ra,0x0
 3dc:	4f4080e7          	jalr	1268(ra) # 8cc <set_priority>
        cpu_intensive_task(1, 10);
 3e0:	45a9                	li	a1,10
 3e2:	4505                	li	a0,1
 3e4:	00000097          	auipc	ra,0x0
 3e8:	ec2080e7          	jalr	-318(ra) # 2a6 <cpu_intensive_task>
        exit(0);
 3ec:	4501                	li	a0,0
 3ee:	00000097          	auipc	ra,0x0
 3f2:	3b6080e7          	jalr	950(ra) # 7a4 <exit>
    }
    
    // Highest priority I/O-bound (should stay in high queues)
    if((pid2=fork())==0) {
 3f6:	00000097          	auipc	ra,0x0
 3fa:	3a4080e7          	jalr	932(ra) # 79a <fork>
 3fe:	e10d                	bnez	a0,420 <main+0x6c>
        set_priority(1);    // Highest priority (smallest number)
 400:	4505                	li	a0,1
 402:	00000097          	auipc	ra,0x0
 406:	4ca080e7          	jalr	1226(ra) # 8cc <set_priority>
        io_intensive_task(2, 1);
 40a:	4585                	li	a1,1
 40c:	4509                	li	a0,2
 40e:	00000097          	auipc	ra,0x0
 412:	ef4080e7          	jalr	-268(ra) # 302 <io_intensive_task>
        exit(0);
 416:	4501                	li	a0,0
 418:	00000097          	auipc	ra,0x0
 41c:	38c080e7          	jalr	908(ra) # 7a4 <exit>
    }
    
    // High priority CPU-bound (initially high but may be demoted)
    if((pid3=fork())==0) {
 420:	00000097          	auipc	ra,0x0
 424:	37a080e7          	jalr	890(ra) # 79a <fork>
 428:	e10d                	bnez	a0,44a <main+0x96>
        set_priority(2);    // High priority
 42a:	4509                	li	a0,2
 42c:	00000097          	auipc	ra,0x0
 430:	4a0080e7          	jalr	1184(ra) # 8cc <set_priority>
        cpu_intensive_task(3, 2);
 434:	4589                	li	a1,2
 436:	450d                	li	a0,3
 438:	00000097          	auipc	ra,0x0
 43c:	e6e080e7          	jalr	-402(ra) # 2a6 <cpu_intensive_task>
        exit(0);
 440:	4501                	li	a0,0
 442:	00000097          	auipc	ra,0x0
 446:	362080e7          	jalr	866(ra) # 7a4 <exit>
    }
    
    // Medium priority I/O-bound (initially low but may be promoted)
    if((pid4=fork())==0) {
 44a:	00000097          	auipc	ra,0x0
 44e:	350080e7          	jalr	848(ra) # 79a <fork>
 452:	e10d                	bnez	a0,474 <main+0xc0>
        set_priority(5);    // Medium priority
 454:	4515                	li	a0,5
 456:	00000097          	auipc	ra,0x0
 45a:	476080e7          	jalr	1142(ra) # 8cc <set_priority>
        io_intensive_task(4, 5);
 45e:	4595                	li	a1,5
 460:	4511                	li	a0,4
 462:	00000097          	auipc	ra,0x0
 466:	ea0080e7          	jalr	-352(ra) # 302 <io_intensive_task>
        exit(0);
 46a:	4501                	li	a0,0
 46c:	00000097          	auipc	ra,0x0
 470:	338080e7          	jalr	824(ra) # 7a4 <exit>
    }
    
    // High priority mixed workload
    if((pid5=fork())==0) {
 474:	00000097          	auipc	ra,0x0
 478:	326080e7          	jalr	806(ra) # 79a <fork>
 47c:	c539                	beqz	a0,4ca <main+0x116>
        mixed_task(5, 3);
        exit(0);
    }

    for (int i = 0; i < 5; i++) {
        wait(0);
 47e:	4501                	li	a0,0
 480:	00000097          	auipc	ra,0x0
 484:	32e080e7          	jalr	814(ra) # 7ae <wait>
 488:	4501                	li	a0,0
 48a:	00000097          	auipc	ra,0x0
 48e:	324080e7          	jalr	804(ra) # 7ae <wait>
 492:	4501                	li	a0,0
 494:	00000097          	auipc	ra,0x0
 498:	31a080e7          	jalr	794(ra) # 7ae <wait>
 49c:	4501                	li	a0,0
 49e:	00000097          	auipc	ra,0x0
 4a2:	310080e7          	jalr	784(ra) # 7ae <wait>
 4a6:	4501                	li	a0,0
 4a8:	00000097          	auipc	ra,0x0
 4ac:	306080e7          	jalr	774(ra) # 7ae <wait>
    }

    printf("MLFQ with Priorities Test Completed\n");
 4b0:	00001517          	auipc	a0,0x1
 4b4:	93050513          	addi	a0,a0,-1744 # de0 <malloc+0x182>
 4b8:	00000097          	auipc	ra,0x0
 4bc:	6ee080e7          	jalr	1774(ra) # ba6 <printf>
    exit(0);
 4c0:	4501                	li	a0,0
 4c2:	00000097          	auipc	ra,0x0
 4c6:	2e2080e7          	jalr	738(ra) # 7a4 <exit>
        set_priority(3);    // High priority
 4ca:	450d                	li	a0,3
 4cc:	00000097          	auipc	ra,0x0
 4d0:	400080e7          	jalr	1024(ra) # 8cc <set_priority>
        mixed_task(5, 3);
 4d4:	458d                	li	a1,3
 4d6:	4515                	li	a0,5
 4d8:	00000097          	auipc	ra,0x0
 4dc:	e70080e7          	jalr	-400(ra) # 348 <mixed_task>
        exit(0);
 4e0:	4501                	li	a0,0
 4e2:	00000097          	auipc	ra,0x0
 4e6:	2c2080e7          	jalr	706(ra) # 7a4 <exit>

00000000000004ea <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 4ea:	1141                	addi	sp,sp,-16
 4ec:	e422                	sd	s0,8(sp)
 4ee:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 4f0:	87aa                	mv	a5,a0
 4f2:	0585                	addi	a1,a1,1
 4f4:	0785                	addi	a5,a5,1
 4f6:	fff5c703          	lbu	a4,-1(a1)
 4fa:	fee78fa3          	sb	a4,-1(a5)
 4fe:	fb75                	bnez	a4,4f2 <strcpy+0x8>
    ;
  return os;
}
 500:	6422                	ld	s0,8(sp)
 502:	0141                	addi	sp,sp,16
 504:	8082                	ret

0000000000000506 <strcat>:

char*
strcat(char *s, const char *t)
{
 506:	1141                	addi	sp,sp,-16
 508:	e422                	sd	s0,8(sp)
 50a:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 50c:	00054783          	lbu	a5,0(a0)
 510:	c385                	beqz	a5,530 <strcat+0x2a>
 512:	87aa                	mv	a5,a0
    s++;
 514:	0785                	addi	a5,a5,1
  while(*s)
 516:	0007c703          	lbu	a4,0(a5)
 51a:	ff6d                	bnez	a4,514 <strcat+0xe>
  while((*s++ = *t++))
 51c:	0585                	addi	a1,a1,1
 51e:	0785                	addi	a5,a5,1
 520:	fff5c703          	lbu	a4,-1(a1)
 524:	fee78fa3          	sb	a4,-1(a5)
 528:	fb75                	bnez	a4,51c <strcat+0x16>
    ;
  return os;
}
 52a:	6422                	ld	s0,8(sp)
 52c:	0141                	addi	sp,sp,16
 52e:	8082                	ret
  while(*s)
 530:	87aa                	mv	a5,a0
 532:	b7ed                	j	51c <strcat+0x16>

0000000000000534 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 534:	1141                	addi	sp,sp,-16
 536:	e422                	sd	s0,8(sp)
 538:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 53a:	00054783          	lbu	a5,0(a0)
 53e:	cb91                	beqz	a5,552 <strcmp+0x1e>
 540:	0005c703          	lbu	a4,0(a1)
 544:	00f71763          	bne	a4,a5,552 <strcmp+0x1e>
    p++, q++;
 548:	0505                	addi	a0,a0,1
 54a:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 54c:	00054783          	lbu	a5,0(a0)
 550:	fbe5                	bnez	a5,540 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 552:	0005c503          	lbu	a0,0(a1)
}
 556:	40a7853b          	subw	a0,a5,a0
 55a:	6422                	ld	s0,8(sp)
 55c:	0141                	addi	sp,sp,16
 55e:	8082                	ret

0000000000000560 <strlen>:

uint
strlen(const char *s)
{
 560:	1141                	addi	sp,sp,-16
 562:	e422                	sd	s0,8(sp)
 564:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 566:	00054783          	lbu	a5,0(a0)
 56a:	cf91                	beqz	a5,586 <strlen+0x26>
 56c:	0505                	addi	a0,a0,1
 56e:	87aa                	mv	a5,a0
 570:	86be                	mv	a3,a5
 572:	0785                	addi	a5,a5,1
 574:	fff7c703          	lbu	a4,-1(a5)
 578:	ff65                	bnez	a4,570 <strlen+0x10>
 57a:	40a6853b          	subw	a0,a3,a0
 57e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 580:	6422                	ld	s0,8(sp)
 582:	0141                	addi	sp,sp,16
 584:	8082                	ret
  for(n = 0; s[n]; n++)
 586:	4501                	li	a0,0
 588:	bfe5                	j	580 <strlen+0x20>

000000000000058a <memset>:

void*
memset(void *dst, int c, uint n)
{
 58a:	1141                	addi	sp,sp,-16
 58c:	e422                	sd	s0,8(sp)
 58e:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 590:	ca19                	beqz	a2,5a6 <memset+0x1c>
 592:	87aa                	mv	a5,a0
 594:	1602                	slli	a2,a2,0x20
 596:	9201                	srli	a2,a2,0x20
 598:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 59c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 5a0:	0785                	addi	a5,a5,1
 5a2:	fee79de3          	bne	a5,a4,59c <memset+0x12>
  }
  return dst;
}
 5a6:	6422                	ld	s0,8(sp)
 5a8:	0141                	addi	sp,sp,16
 5aa:	8082                	ret

00000000000005ac <strchr>:

char*
strchr(const char *s, char c)
{
 5ac:	1141                	addi	sp,sp,-16
 5ae:	e422                	sd	s0,8(sp)
 5b0:	0800                	addi	s0,sp,16
  for(; *s; s++)
 5b2:	00054783          	lbu	a5,0(a0)
 5b6:	cb99                	beqz	a5,5cc <strchr+0x20>
    if(*s == c)
 5b8:	00f58763          	beq	a1,a5,5c6 <strchr+0x1a>
  for(; *s; s++)
 5bc:	0505                	addi	a0,a0,1
 5be:	00054783          	lbu	a5,0(a0)
 5c2:	fbfd                	bnez	a5,5b8 <strchr+0xc>
      return (char*)s;
  return 0;
 5c4:	4501                	li	a0,0
}
 5c6:	6422                	ld	s0,8(sp)
 5c8:	0141                	addi	sp,sp,16
 5ca:	8082                	ret
  return 0;
 5cc:	4501                	li	a0,0
 5ce:	bfe5                	j	5c6 <strchr+0x1a>

00000000000005d0 <gets>:

char*
gets(char *buf, int max)
{
 5d0:	711d                	addi	sp,sp,-96
 5d2:	ec86                	sd	ra,88(sp)
 5d4:	e8a2                	sd	s0,80(sp)
 5d6:	e4a6                	sd	s1,72(sp)
 5d8:	e0ca                	sd	s2,64(sp)
 5da:	fc4e                	sd	s3,56(sp)
 5dc:	f852                	sd	s4,48(sp)
 5de:	f456                	sd	s5,40(sp)
 5e0:	f05a                	sd	s6,32(sp)
 5e2:	ec5e                	sd	s7,24(sp)
 5e4:	e862                	sd	s8,16(sp)
 5e6:	1080                	addi	s0,sp,96
 5e8:	8baa                	mv	s7,a0
 5ea:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 5ec:	892a                	mv	s2,a0
 5ee:	4481                	li	s1,0
    cc = read(0, &c, 1);
 5f0:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 5f4:	4b29                	li	s6,10
 5f6:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 5f8:	89a6                	mv	s3,s1
 5fa:	2485                	addiw	s1,s1,1
 5fc:	0344d763          	bge	s1,s4,62a <gets+0x5a>
    cc = read(0, &c, 1);
 600:	4605                	li	a2,1
 602:	85d6                	mv	a1,s5
 604:	4501                	li	a0,0
 606:	00000097          	auipc	ra,0x0
 60a:	1bc080e7          	jalr	444(ra) # 7c2 <read>
    if(cc < 1)
 60e:	00a05e63          	blez	a0,62a <gets+0x5a>
    buf[i++] = c;
 612:	faf44783          	lbu	a5,-81(s0)
 616:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 61a:	01678763          	beq	a5,s6,628 <gets+0x58>
 61e:	0905                	addi	s2,s2,1
 620:	fd879ce3          	bne	a5,s8,5f8 <gets+0x28>
    buf[i++] = c;
 624:	89a6                	mv	s3,s1
 626:	a011                	j	62a <gets+0x5a>
 628:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 62a:	99de                	add	s3,s3,s7
 62c:	00098023          	sb	zero,0(s3)
  return buf;
}
 630:	855e                	mv	a0,s7
 632:	60e6                	ld	ra,88(sp)
 634:	6446                	ld	s0,80(sp)
 636:	64a6                	ld	s1,72(sp)
 638:	6906                	ld	s2,64(sp)
 63a:	79e2                	ld	s3,56(sp)
 63c:	7a42                	ld	s4,48(sp)
 63e:	7aa2                	ld	s5,40(sp)
 640:	7b02                	ld	s6,32(sp)
 642:	6be2                	ld	s7,24(sp)
 644:	6c42                	ld	s8,16(sp)
 646:	6125                	addi	sp,sp,96
 648:	8082                	ret

000000000000064a <stat>:

int
stat(const char *n, struct stat *st)
{
 64a:	1101                	addi	sp,sp,-32
 64c:	ec06                	sd	ra,24(sp)
 64e:	e822                	sd	s0,16(sp)
 650:	e04a                	sd	s2,0(sp)
 652:	1000                	addi	s0,sp,32
 654:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 656:	4581                	li	a1,0
 658:	00000097          	auipc	ra,0x0
 65c:	19c080e7          	jalr	412(ra) # 7f4 <open>
  if(fd < 0)
 660:	02054663          	bltz	a0,68c <stat+0x42>
 664:	e426                	sd	s1,8(sp)
 666:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 668:	85ca                	mv	a1,s2
 66a:	00000097          	auipc	ra,0x0
 66e:	194080e7          	jalr	404(ra) # 7fe <fstat>
 672:	892a                	mv	s2,a0
  close(fd);
 674:	8526                	mv	a0,s1
 676:	00000097          	auipc	ra,0x0
 67a:	160080e7          	jalr	352(ra) # 7d6 <close>
  return r;
 67e:	64a2                	ld	s1,8(sp)
}
 680:	854a                	mv	a0,s2
 682:	60e2                	ld	ra,24(sp)
 684:	6442                	ld	s0,16(sp)
 686:	6902                	ld	s2,0(sp)
 688:	6105                	addi	sp,sp,32
 68a:	8082                	ret
    return -1;
 68c:	597d                	li	s2,-1
 68e:	bfcd                	j	680 <stat+0x36>

0000000000000690 <atoi>:

int
atoi(const char *s)
{
 690:	1141                	addi	sp,sp,-16
 692:	e422                	sd	s0,8(sp)
 694:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 696:	00054703          	lbu	a4,0(a0)
 69a:	02d00793          	li	a5,45
  int neg = 1;
 69e:	4585                	li	a1,1
  if (*s == '-') {
 6a0:	04f70363          	beq	a4,a5,6e6 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 6a4:	00054703          	lbu	a4,0(a0)
 6a8:	fd07079b          	addiw	a5,a4,-48
 6ac:	0ff7f793          	zext.b	a5,a5
 6b0:	46a5                	li	a3,9
 6b2:	02f6ed63          	bltu	a3,a5,6ec <atoi+0x5c>
  n = 0;
 6b6:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 6b8:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 6ba:	0505                	addi	a0,a0,1
 6bc:	0026979b          	slliw	a5,a3,0x2
 6c0:	9fb5                	addw	a5,a5,a3
 6c2:	0017979b          	slliw	a5,a5,0x1
 6c6:	9fb9                	addw	a5,a5,a4
 6c8:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 6cc:	00054703          	lbu	a4,0(a0)
 6d0:	fd07079b          	addiw	a5,a4,-48
 6d4:	0ff7f793          	zext.b	a5,a5
 6d8:	fef671e3          	bgeu	a2,a5,6ba <atoi+0x2a>
  return n * neg;
}
 6dc:	02d5853b          	mulw	a0,a1,a3
 6e0:	6422                	ld	s0,8(sp)
 6e2:	0141                	addi	sp,sp,16
 6e4:	8082                	ret
    s++;
 6e6:	0505                	addi	a0,a0,1
    neg = -1;
 6e8:	55fd                	li	a1,-1
 6ea:	bf6d                	j	6a4 <atoi+0x14>
  n = 0;
 6ec:	4681                	li	a3,0
 6ee:	b7fd                	j	6dc <atoi+0x4c>

00000000000006f0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 6f0:	1141                	addi	sp,sp,-16
 6f2:	e422                	sd	s0,8(sp)
 6f4:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 6f6:	02b57463          	bgeu	a0,a1,71e <memmove+0x2e>
    while(n-- > 0)
 6fa:	00c05f63          	blez	a2,718 <memmove+0x28>
 6fe:	1602                	slli	a2,a2,0x20
 700:	9201                	srli	a2,a2,0x20
 702:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 706:	872a                	mv	a4,a0
      *dst++ = *src++;
 708:	0585                	addi	a1,a1,1
 70a:	0705                	addi	a4,a4,1
 70c:	fff5c683          	lbu	a3,-1(a1)
 710:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 714:	fef71ae3          	bne	a4,a5,708 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 718:	6422                	ld	s0,8(sp)
 71a:	0141                	addi	sp,sp,16
 71c:	8082                	ret
    dst += n;
 71e:	00c50733          	add	a4,a0,a2
    src += n;
 722:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 724:	fec05ae3          	blez	a2,718 <memmove+0x28>
 728:	fff6079b          	addiw	a5,a2,-1
 72c:	1782                	slli	a5,a5,0x20
 72e:	9381                	srli	a5,a5,0x20
 730:	fff7c793          	not	a5,a5
 734:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 736:	15fd                	addi	a1,a1,-1
 738:	177d                	addi	a4,a4,-1
 73a:	0005c683          	lbu	a3,0(a1)
 73e:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 742:	fee79ae3          	bne	a5,a4,736 <memmove+0x46>
 746:	bfc9                	j	718 <memmove+0x28>

0000000000000748 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 748:	1141                	addi	sp,sp,-16
 74a:	e422                	sd	s0,8(sp)
 74c:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 74e:	ca05                	beqz	a2,77e <memcmp+0x36>
 750:	fff6069b          	addiw	a3,a2,-1
 754:	1682                	slli	a3,a3,0x20
 756:	9281                	srli	a3,a3,0x20
 758:	0685                	addi	a3,a3,1
 75a:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 75c:	00054783          	lbu	a5,0(a0)
 760:	0005c703          	lbu	a4,0(a1)
 764:	00e79863          	bne	a5,a4,774 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 768:	0505                	addi	a0,a0,1
    p2++;
 76a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 76c:	fed518e3          	bne	a0,a3,75c <memcmp+0x14>
  }
  return 0;
 770:	4501                	li	a0,0
 772:	a019                	j	778 <memcmp+0x30>
      return *p1 - *p2;
 774:	40e7853b          	subw	a0,a5,a4
}
 778:	6422                	ld	s0,8(sp)
 77a:	0141                	addi	sp,sp,16
 77c:	8082                	ret
  return 0;
 77e:	4501                	li	a0,0
 780:	bfe5                	j	778 <memcmp+0x30>

0000000000000782 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 782:	1141                	addi	sp,sp,-16
 784:	e406                	sd	ra,8(sp)
 786:	e022                	sd	s0,0(sp)
 788:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 78a:	00000097          	auipc	ra,0x0
 78e:	f66080e7          	jalr	-154(ra) # 6f0 <memmove>
}
 792:	60a2                	ld	ra,8(sp)
 794:	6402                	ld	s0,0(sp)
 796:	0141                	addi	sp,sp,16
 798:	8082                	ret

000000000000079a <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 79a:	1f500893          	li	a7,501
 ecall
 79e:	00000073          	ecall
 ret
 7a2:	8082                	ret

00000000000007a4 <exit>:
.global exit
exit:
 li a7, SYS_exit
 7a4:	05d00893          	li	a7,93
 ecall
 7a8:	00000073          	ecall
 ret
 7ac:	8082                	ret

00000000000007ae <wait>:
.global wait
wait:
 li a7, SYS_wait
 7ae:	1f600893          	li	a7,502
 ecall
 7b2:	00000073          	ecall
 ret
 7b6:	8082                	ret

00000000000007b8 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 7b8:	03b00893          	li	a7,59
 ecall
 7bc:	00000073          	ecall
 ret
 7c0:	8082                	ret

00000000000007c2 <read>:
.global read
read:
 li a7, SYS_read
 7c2:	03f00893          	li	a7,63
 ecall
 7c6:	00000073          	ecall
 ret
 7ca:	8082                	ret

00000000000007cc <write>:
.global write
write:
 li a7, SYS_write
 7cc:	04000893          	li	a7,64
 ecall
 7d0:	00000073          	ecall
 ret
 7d4:	8082                	ret

00000000000007d6 <close>:
.global close
close:
 li a7, SYS_close
 7d6:	03900893          	li	a7,57
 ecall
 7da:	00000073          	ecall
 ret
 7de:	8082                	ret

00000000000007e0 <kill>:
.global kill
kill:
 li a7, SYS_kill
 7e0:	1f700893          	li	a7,503
 ecall
 7e4:	00000073          	ecall
 ret
 7e8:	8082                	ret

00000000000007ea <exec>:
.global exec
exec:
 li a7, SYS_exec
 7ea:	0dd00893          	li	a7,221
 ecall
 7ee:	00000073          	ecall
 ret
 7f2:	8082                	ret

00000000000007f4 <open>:
.global open
open:
 li a7, SYS_open
 7f4:	1fb00893          	li	a7,507
 ecall
 7f8:	00000073          	ecall
 ret
 7fc:	8082                	ret

00000000000007fe <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 7fe:	05000893          	li	a7,80
 ecall
 802:	00000073          	ecall
 ret
 806:	8082                	ret

0000000000000808 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 808:	1fc00893          	li	a7,508
 ecall
 80c:	00000073          	ecall
 ret
 810:	8082                	ret

0000000000000812 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 812:	03100893          	li	a7,49
 ecall
 816:	00000073          	ecall
 ret
 81a:	8082                	ret

000000000000081c <dup>:
.global dup
dup:
 li a7, SYS_dup
 81c:	48dd                	li	a7,23
 ecall
 81e:	00000073          	ecall
 ret
 822:	8082                	ret

0000000000000824 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 824:	02100893          	li	a7,33
 ecall
 828:	00000073          	ecall
 ret
 82c:	8082                	ret

000000000000082e <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 82e:	0ac00893          	li	a7,172
 ecall
 832:	00000073          	ecall
 ret
 836:	8082                	ret

0000000000000838 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 838:	1f800893          	li	a7,504
 ecall
 83c:	00000073          	ecall
 ret
 840:	8082                	ret

0000000000000842 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 842:	1f900893          	li	a7,505
 ecall
 846:	00000073          	ecall
 ret
 84a:	8082                	ret

000000000000084c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 84c:	1fa00893          	li	a7,506
 ecall
 850:	00000073          	ecall
 ret
 854:	8082                	ret

0000000000000856 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 856:	20000893          	li	a7,512
 ecall
 85a:	00000073          	ecall
 ret
 85e:	8082                	ret

0000000000000860 <dev>:
.global dev
dev:
 li a7, SYS_dev
 860:	20100893          	li	a7,513
 ecall
 864:	00000073          	ecall
 ret
 868:	8082                	ret

000000000000086a <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 86a:	20200893          	li	a7,514
 ecall
 86e:	00000073          	ecall
 ret
 872:	8082                	ret

0000000000000874 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 874:	48c5                	li	a7,17
 ecall
 876:	00000073          	ecall
 ret
 87a:	8082                	ret

000000000000087c <remove>:
.global remove
remove:
 li a7, SYS_remove
 87c:	1fd00893          	li	a7,509
 ecall
 880:	00000073          	ecall
 ret
 884:	8082                	ret

0000000000000886 <trace>:
.global trace
trace:
 li a7, SYS_trace
 886:	1fe00893          	li	a7,510
 ecall
 88a:	00000073          	ecall
 ret
 88e:	8082                	ret

0000000000000890 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 890:	1ff00893          	li	a7,511
 ecall
 894:	00000073          	ecall
 ret
 898:	8082                	ret

000000000000089a <rename>:
.global rename
rename:
 li a7, SYS_rename
 89a:	20300893          	li	a7,515
 ecall
 89e:	00000073          	ecall
 ret
 8a2:	8082                	ret

00000000000008a4 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 8a4:	0d200893          	li	a7,210
 ecall
 8a8:	00000073          	ecall
 ret
 8ac:	8082                	ret

00000000000008ae <times>:
.global times
times:
 li a7, SYS_times
 8ae:	09900893          	li	a7,153
 ecall
 8b2:	00000073          	ecall
 ret
 8b6:	8082                	ret

00000000000008b8 <uname>:
.global uname
uname:
 li a7, SYS_uname
 8b8:	0a000893          	li	a7,160
 ecall
 8bc:	00000073          	ecall
 ret
 8c0:	8082                	ret

00000000000008c2 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 8c2:	19000893          	li	a7,400
 ecall
 8c6:	00000073          	ecall
 ret
 8ca:	8082                	ret

00000000000008cc <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 8cc:	19100893          	li	a7,401
 ecall
 8d0:	00000073          	ecall
 ret
 8d4:	8082                	ret

00000000000008d6 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 8d6:	19200893          	li	a7,402
 ecall
 8da:	00000073          	ecall
 ret
 8de:	8082                	ret

00000000000008e0 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 8e0:	1101                	addi	sp,sp,-32
 8e2:	ec06                	sd	ra,24(sp)
 8e4:	e822                	sd	s0,16(sp)
 8e6:	1000                	addi	s0,sp,32
 8e8:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 8ec:	4605                	li	a2,1
 8ee:	fef40593          	addi	a1,s0,-17
 8f2:	00000097          	auipc	ra,0x0
 8f6:	eda080e7          	jalr	-294(ra) # 7cc <write>
}
 8fa:	60e2                	ld	ra,24(sp)
 8fc:	6442                	ld	s0,16(sp)
 8fe:	6105                	addi	sp,sp,32
 900:	8082                	ret

0000000000000902 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 902:	7139                	addi	sp,sp,-64
 904:	fc06                	sd	ra,56(sp)
 906:	f822                	sd	s0,48(sp)
 908:	f426                	sd	s1,40(sp)
 90a:	ec4e                	sd	s3,24(sp)
 90c:	0080                	addi	s0,sp,64
 90e:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 910:	c299                	beqz	a3,916 <printint+0x14>
 912:	0805c963          	bltz	a1,9a4 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 916:	2581                	sext.w	a1,a1
  neg = 0;
 918:	4881                	li	a7,0
  }

  i = 0;
 91a:	fc040993          	addi	s3,s0,-64
  neg = 0;
 91e:	86ce                	mv	a3,s3
  i = 0;
 920:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 922:	2601                	sext.w	a2,a2
 924:	00000517          	auipc	a0,0x0
 928:	54450513          	addi	a0,a0,1348 # e68 <digits>
 92c:	883a                	mv	a6,a4
 92e:	2705                	addiw	a4,a4,1
 930:	02c5f7bb          	remuw	a5,a1,a2
 934:	1782                	slli	a5,a5,0x20
 936:	9381                	srli	a5,a5,0x20
 938:	97aa                	add	a5,a5,a0
 93a:	0007c783          	lbu	a5,0(a5)
 93e:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 942:	0005879b          	sext.w	a5,a1
 946:	02c5d5bb          	divuw	a1,a1,a2
 94a:	0685                	addi	a3,a3,1
 94c:	fec7f0e3          	bgeu	a5,a2,92c <printint+0x2a>
  if(neg)
 950:	00088c63          	beqz	a7,968 <printint+0x66>
    buf[i++] = '-';
 954:	fd070793          	addi	a5,a4,-48
 958:	00878733          	add	a4,a5,s0
 95c:	02d00793          	li	a5,45
 960:	fef70823          	sb	a5,-16(a4)
 964:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 968:	02e05863          	blez	a4,998 <printint+0x96>
 96c:	f04a                	sd	s2,32(sp)
 96e:	fc040913          	addi	s2,s0,-64
 972:	993a                	add	s2,s2,a4
 974:	19fd                	addi	s3,s3,-1
 976:	99ba                	add	s3,s3,a4
 978:	377d                	addiw	a4,a4,-1
 97a:	1702                	slli	a4,a4,0x20
 97c:	9301                	srli	a4,a4,0x20
 97e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 982:	fff94583          	lbu	a1,-1(s2)
 986:	8526                	mv	a0,s1
 988:	00000097          	auipc	ra,0x0
 98c:	f58080e7          	jalr	-168(ra) # 8e0 <putc>
  while(--i >= 0)
 990:	197d                	addi	s2,s2,-1
 992:	ff3918e3          	bne	s2,s3,982 <printint+0x80>
 996:	7902                	ld	s2,32(sp)
}
 998:	70e2                	ld	ra,56(sp)
 99a:	7442                	ld	s0,48(sp)
 99c:	74a2                	ld	s1,40(sp)
 99e:	69e2                	ld	s3,24(sp)
 9a0:	6121                	addi	sp,sp,64
 9a2:	8082                	ret
    x = -xx;
 9a4:	40b005bb          	negw	a1,a1
    neg = 1;
 9a8:	4885                	li	a7,1
    x = -xx;
 9aa:	bf85                	j	91a <printint+0x18>

00000000000009ac <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 9ac:	715d                	addi	sp,sp,-80
 9ae:	e486                	sd	ra,72(sp)
 9b0:	e0a2                	sd	s0,64(sp)
 9b2:	f84a                	sd	s2,48(sp)
 9b4:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 9b6:	0005c903          	lbu	s2,0(a1)
 9ba:	1a090a63          	beqz	s2,b6e <vprintf+0x1c2>
 9be:	fc26                	sd	s1,56(sp)
 9c0:	f44e                	sd	s3,40(sp)
 9c2:	f052                	sd	s4,32(sp)
 9c4:	ec56                	sd	s5,24(sp)
 9c6:	e85a                	sd	s6,16(sp)
 9c8:	e45e                	sd	s7,8(sp)
 9ca:	8aaa                	mv	s5,a0
 9cc:	8bb2                	mv	s7,a2
 9ce:	00158493          	addi	s1,a1,1
  state = 0;
 9d2:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 9d4:	02500a13          	li	s4,37
 9d8:	4b55                	li	s6,21
 9da:	a839                	j	9f8 <vprintf+0x4c>
        putc(fd, c);
 9dc:	85ca                	mv	a1,s2
 9de:	8556                	mv	a0,s5
 9e0:	00000097          	auipc	ra,0x0
 9e4:	f00080e7          	jalr	-256(ra) # 8e0 <putc>
 9e8:	a019                	j	9ee <vprintf+0x42>
    } else if(state == '%'){
 9ea:	01498d63          	beq	s3,s4,a04 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 9ee:	0485                	addi	s1,s1,1
 9f0:	fff4c903          	lbu	s2,-1(s1)
 9f4:	16090763          	beqz	s2,b62 <vprintf+0x1b6>
    if(state == 0){
 9f8:	fe0999e3          	bnez	s3,9ea <vprintf+0x3e>
      if(c == '%'){
 9fc:	ff4910e3          	bne	s2,s4,9dc <vprintf+0x30>
        state = '%';
 a00:	89d2                	mv	s3,s4
 a02:	b7f5                	j	9ee <vprintf+0x42>
      if(c == 'd'){
 a04:	13490463          	beq	s2,s4,b2c <vprintf+0x180>
 a08:	f9d9079b          	addiw	a5,s2,-99
 a0c:	0ff7f793          	zext.b	a5,a5
 a10:	12fb6763          	bltu	s6,a5,b3e <vprintf+0x192>
 a14:	f9d9079b          	addiw	a5,s2,-99
 a18:	0ff7f713          	zext.b	a4,a5
 a1c:	12eb6163          	bltu	s6,a4,b3e <vprintf+0x192>
 a20:	00271793          	slli	a5,a4,0x2
 a24:	00000717          	auipc	a4,0x0
 a28:	3ec70713          	addi	a4,a4,1004 # e10 <malloc+0x1b2>
 a2c:	97ba                	add	a5,a5,a4
 a2e:	439c                	lw	a5,0(a5)
 a30:	97ba                	add	a5,a5,a4
 a32:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 a34:	008b8913          	addi	s2,s7,8
 a38:	4685                	li	a3,1
 a3a:	4629                	li	a2,10
 a3c:	000ba583          	lw	a1,0(s7)
 a40:	8556                	mv	a0,s5
 a42:	00000097          	auipc	ra,0x0
 a46:	ec0080e7          	jalr	-320(ra) # 902 <printint>
 a4a:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 a4c:	4981                	li	s3,0
 a4e:	b745                	j	9ee <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a50:	008b8913          	addi	s2,s7,8
 a54:	4681                	li	a3,0
 a56:	4629                	li	a2,10
 a58:	000ba583          	lw	a1,0(s7)
 a5c:	8556                	mv	a0,s5
 a5e:	00000097          	auipc	ra,0x0
 a62:	ea4080e7          	jalr	-348(ra) # 902 <printint>
 a66:	8bca                	mv	s7,s2
      state = 0;
 a68:	4981                	li	s3,0
 a6a:	b751                	j	9ee <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 a6c:	008b8913          	addi	s2,s7,8
 a70:	4681                	li	a3,0
 a72:	4641                	li	a2,16
 a74:	000ba583          	lw	a1,0(s7)
 a78:	8556                	mv	a0,s5
 a7a:	00000097          	auipc	ra,0x0
 a7e:	e88080e7          	jalr	-376(ra) # 902 <printint>
 a82:	8bca                	mv	s7,s2
      state = 0;
 a84:	4981                	li	s3,0
 a86:	b7a5                	j	9ee <vprintf+0x42>
 a88:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a8a:	008b8c13          	addi	s8,s7,8
 a8e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a92:	03000593          	li	a1,48
 a96:	8556                	mv	a0,s5
 a98:	00000097          	auipc	ra,0x0
 a9c:	e48080e7          	jalr	-440(ra) # 8e0 <putc>
  putc(fd, 'x');
 aa0:	07800593          	li	a1,120
 aa4:	8556                	mv	a0,s5
 aa6:	00000097          	auipc	ra,0x0
 aaa:	e3a080e7          	jalr	-454(ra) # 8e0 <putc>
 aae:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 ab0:	00000b97          	auipc	s7,0x0
 ab4:	3b8b8b93          	addi	s7,s7,952 # e68 <digits>
 ab8:	03c9d793          	srli	a5,s3,0x3c
 abc:	97de                	add	a5,a5,s7
 abe:	0007c583          	lbu	a1,0(a5)
 ac2:	8556                	mv	a0,s5
 ac4:	00000097          	auipc	ra,0x0
 ac8:	e1c080e7          	jalr	-484(ra) # 8e0 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 acc:	0992                	slli	s3,s3,0x4
 ace:	397d                	addiw	s2,s2,-1
 ad0:	fe0914e3          	bnez	s2,ab8 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 ad4:	8be2                	mv	s7,s8
      state = 0;
 ad6:	4981                	li	s3,0
 ad8:	6c02                	ld	s8,0(sp)
 ada:	bf11                	j	9ee <vprintf+0x42>
        s = va_arg(ap, char*);
 adc:	008b8993          	addi	s3,s7,8
 ae0:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 ae4:	02090163          	beqz	s2,b06 <vprintf+0x15a>
        while(*s != 0){
 ae8:	00094583          	lbu	a1,0(s2)
 aec:	c9a5                	beqz	a1,b5c <vprintf+0x1b0>
          putc(fd, *s);
 aee:	8556                	mv	a0,s5
 af0:	00000097          	auipc	ra,0x0
 af4:	df0080e7          	jalr	-528(ra) # 8e0 <putc>
          s++;
 af8:	0905                	addi	s2,s2,1
        while(*s != 0){
 afa:	00094583          	lbu	a1,0(s2)
 afe:	f9e5                	bnez	a1,aee <vprintf+0x142>
        s = va_arg(ap, char*);
 b00:	8bce                	mv	s7,s3
      state = 0;
 b02:	4981                	li	s3,0
 b04:	b5ed                	j	9ee <vprintf+0x42>
          s = "(null)";
 b06:	00000917          	auipc	s2,0x0
 b0a:	30290913          	addi	s2,s2,770 # e08 <malloc+0x1aa>
        while(*s != 0){
 b0e:	02800593          	li	a1,40
 b12:	bff1                	j	aee <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 b14:	008b8913          	addi	s2,s7,8
 b18:	000bc583          	lbu	a1,0(s7)
 b1c:	8556                	mv	a0,s5
 b1e:	00000097          	auipc	ra,0x0
 b22:	dc2080e7          	jalr	-574(ra) # 8e0 <putc>
 b26:	8bca                	mv	s7,s2
      state = 0;
 b28:	4981                	li	s3,0
 b2a:	b5d1                	j	9ee <vprintf+0x42>
        putc(fd, c);
 b2c:	02500593          	li	a1,37
 b30:	8556                	mv	a0,s5
 b32:	00000097          	auipc	ra,0x0
 b36:	dae080e7          	jalr	-594(ra) # 8e0 <putc>
      state = 0;
 b3a:	4981                	li	s3,0
 b3c:	bd4d                	j	9ee <vprintf+0x42>
        putc(fd, '%');
 b3e:	02500593          	li	a1,37
 b42:	8556                	mv	a0,s5
 b44:	00000097          	auipc	ra,0x0
 b48:	d9c080e7          	jalr	-612(ra) # 8e0 <putc>
        putc(fd, c);
 b4c:	85ca                	mv	a1,s2
 b4e:	8556                	mv	a0,s5
 b50:	00000097          	auipc	ra,0x0
 b54:	d90080e7          	jalr	-624(ra) # 8e0 <putc>
      state = 0;
 b58:	4981                	li	s3,0
 b5a:	bd51                	j	9ee <vprintf+0x42>
        s = va_arg(ap, char*);
 b5c:	8bce                	mv	s7,s3
      state = 0;
 b5e:	4981                	li	s3,0
 b60:	b579                	j	9ee <vprintf+0x42>
 b62:	74e2                	ld	s1,56(sp)
 b64:	79a2                	ld	s3,40(sp)
 b66:	7a02                	ld	s4,32(sp)
 b68:	6ae2                	ld	s5,24(sp)
 b6a:	6b42                	ld	s6,16(sp)
 b6c:	6ba2                	ld	s7,8(sp)
    }
  }
}
 b6e:	60a6                	ld	ra,72(sp)
 b70:	6406                	ld	s0,64(sp)
 b72:	7942                	ld	s2,48(sp)
 b74:	6161                	addi	sp,sp,80
 b76:	8082                	ret

0000000000000b78 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b78:	715d                	addi	sp,sp,-80
 b7a:	ec06                	sd	ra,24(sp)
 b7c:	e822                	sd	s0,16(sp)
 b7e:	1000                	addi	s0,sp,32
 b80:	e010                	sd	a2,0(s0)
 b82:	e414                	sd	a3,8(s0)
 b84:	e818                	sd	a4,16(s0)
 b86:	ec1c                	sd	a5,24(s0)
 b88:	03043023          	sd	a6,32(s0)
 b8c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b90:	8622                	mv	a2,s0
 b92:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b96:	00000097          	auipc	ra,0x0
 b9a:	e16080e7          	jalr	-490(ra) # 9ac <vprintf>
}
 b9e:	60e2                	ld	ra,24(sp)
 ba0:	6442                	ld	s0,16(sp)
 ba2:	6161                	addi	sp,sp,80
 ba4:	8082                	ret

0000000000000ba6 <printf>:

void
printf(const char *fmt, ...)
{
 ba6:	711d                	addi	sp,sp,-96
 ba8:	ec06                	sd	ra,24(sp)
 baa:	e822                	sd	s0,16(sp)
 bac:	1000                	addi	s0,sp,32
 bae:	e40c                	sd	a1,8(s0)
 bb0:	e810                	sd	a2,16(s0)
 bb2:	ec14                	sd	a3,24(s0)
 bb4:	f018                	sd	a4,32(s0)
 bb6:	f41c                	sd	a5,40(s0)
 bb8:	03043823          	sd	a6,48(s0)
 bbc:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 bc0:	00840613          	addi	a2,s0,8
 bc4:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 bc8:	85aa                	mv	a1,a0
 bca:	4505                	li	a0,1
 bcc:	00000097          	auipc	ra,0x0
 bd0:	de0080e7          	jalr	-544(ra) # 9ac <vprintf>
}
 bd4:	60e2                	ld	ra,24(sp)
 bd6:	6442                	ld	s0,16(sp)
 bd8:	6125                	addi	sp,sp,96
 bda:	8082                	ret

0000000000000bdc <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 bdc:	1141                	addi	sp,sp,-16
 bde:	e422                	sd	s0,8(sp)
 be0:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 be2:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 be6:	00000797          	auipc	a5,0x0
 bea:	7427b783          	ld	a5,1858(a5) # 1328 <freep>
 bee:	a02d                	j	c18 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 bf0:	4618                	lw	a4,8(a2)
 bf2:	9f2d                	addw	a4,a4,a1
 bf4:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 bf8:	6398                	ld	a4,0(a5)
 bfa:	6310                	ld	a2,0(a4)
 bfc:	a83d                	j	c3a <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 bfe:	ff852703          	lw	a4,-8(a0)
 c02:	9f31                	addw	a4,a4,a2
 c04:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 c06:	ff053683          	ld	a3,-16(a0)
 c0a:	a091                	j	c4e <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c0c:	6398                	ld	a4,0(a5)
 c0e:	00e7e463          	bltu	a5,a4,c16 <free+0x3a>
 c12:	00e6ea63          	bltu	a3,a4,c26 <free+0x4a>
{
 c16:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c18:	fed7fae3          	bgeu	a5,a3,c0c <free+0x30>
 c1c:	6398                	ld	a4,0(a5)
 c1e:	00e6e463          	bltu	a3,a4,c26 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c22:	fee7eae3          	bltu	a5,a4,c16 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 c26:	ff852583          	lw	a1,-8(a0)
 c2a:	6390                	ld	a2,0(a5)
 c2c:	02059813          	slli	a6,a1,0x20
 c30:	01c85713          	srli	a4,a6,0x1c
 c34:	9736                	add	a4,a4,a3
 c36:	fae60de3          	beq	a2,a4,bf0 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 c3a:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 c3e:	4790                	lw	a2,8(a5)
 c40:	02061593          	slli	a1,a2,0x20
 c44:	01c5d713          	srli	a4,a1,0x1c
 c48:	973e                	add	a4,a4,a5
 c4a:	fae68ae3          	beq	a3,a4,bfe <free+0x22>
    p->s.ptr = bp->s.ptr;
 c4e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c50:	00000717          	auipc	a4,0x0
 c54:	6cf73c23          	sd	a5,1752(a4) # 1328 <freep>
}
 c58:	6422                	ld	s0,8(sp)
 c5a:	0141                	addi	sp,sp,16
 c5c:	8082                	ret

0000000000000c5e <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 c5e:	7139                	addi	sp,sp,-64
 c60:	fc06                	sd	ra,56(sp)
 c62:	f822                	sd	s0,48(sp)
 c64:	f426                	sd	s1,40(sp)
 c66:	ec4e                	sd	s3,24(sp)
 c68:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 c6a:	02051493          	slli	s1,a0,0x20
 c6e:	9081                	srli	s1,s1,0x20
 c70:	04bd                	addi	s1,s1,15
 c72:	8091                	srli	s1,s1,0x4
 c74:	0014899b          	addiw	s3,s1,1
 c78:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 c7a:	00000517          	auipc	a0,0x0
 c7e:	6ae53503          	ld	a0,1710(a0) # 1328 <freep>
 c82:	c915                	beqz	a0,cb6 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 c84:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 c86:	4798                	lw	a4,8(a5)
 c88:	08977f63          	bgeu	a4,s1,d26 <malloc+0xc8>
 c8c:	f04a                	sd	s2,32(sp)
 c8e:	e852                	sd	s4,16(sp)
 c90:	e456                	sd	s5,8(sp)
 c92:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 c94:	8a4e                	mv	s4,s3
 c96:	0009871b          	sext.w	a4,s3
 c9a:	6685                	lui	a3,0x1
 c9c:	00d77363          	bgeu	a4,a3,ca2 <malloc+0x44>
 ca0:	6a05                	lui	s4,0x1
 ca2:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 ca6:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 caa:	00000917          	auipc	s2,0x0
 cae:	67e90913          	addi	s2,s2,1662 # 1328 <freep>
  if(p == (char*)-1)
 cb2:	5afd                	li	s5,-1
 cb4:	a099                	j	cfa <malloc+0x9c>
 cb6:	f04a                	sd	s2,32(sp)
 cb8:	e852                	sd	s4,16(sp)
 cba:	e456                	sd	s5,8(sp)
 cbc:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 cbe:	00000717          	auipc	a4,0x0
 cc2:	66a70713          	addi	a4,a4,1642 # 1328 <freep>
 cc6:	00000797          	auipc	a5,0x0
 cca:	66a78793          	addi	a5,a5,1642 # 1330 <base>
 cce:	e31c                	sd	a5,0(a4)
 cd0:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 cd2:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 cd6:	bf7d                	j	c94 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 cd8:	6398                	ld	a4,0(a5)
 cda:	e118                	sd	a4,0(a0)
 cdc:	a08d                	j	d3e <malloc+0xe0>
  hp->s.size = nu;
 cde:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 ce2:	0541                	addi	a0,a0,16
 ce4:	00000097          	auipc	ra,0x0
 ce8:	ef8080e7          	jalr	-264(ra) # bdc <free>
  return freep;
 cec:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 cf0:	c13d                	beqz	a0,d56 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 cf2:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 cf4:	4798                	lw	a4,8(a5)
 cf6:	02977463          	bgeu	a4,s1,d1e <malloc+0xc0>
    if(p == freep)
 cfa:	00093703          	ld	a4,0(s2)
 cfe:	853e                	mv	a0,a5
 d00:	fef719e3          	bne	a4,a5,cf2 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 d04:	8552                	mv	a0,s4
 d06:	00000097          	auipc	ra,0x0
 d0a:	b32080e7          	jalr	-1230(ra) # 838 <sbrk>
  if(p == (char*)-1)
 d0e:	fd5518e3          	bne	a0,s5,cde <malloc+0x80>
        return 0;
 d12:	4501                	li	a0,0
 d14:	7902                	ld	s2,32(sp)
 d16:	6a42                	ld	s4,16(sp)
 d18:	6aa2                	ld	s5,8(sp)
 d1a:	6b02                	ld	s6,0(sp)
 d1c:	a03d                	j	d4a <malloc+0xec>
 d1e:	7902                	ld	s2,32(sp)
 d20:	6a42                	ld	s4,16(sp)
 d22:	6aa2                	ld	s5,8(sp)
 d24:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 d26:	fae489e3          	beq	s1,a4,cd8 <malloc+0x7a>
        p->s.size -= nunits;
 d2a:	4137073b          	subw	a4,a4,s3
 d2e:	c798                	sw	a4,8(a5)
        p += p->s.size;
 d30:	02071693          	slli	a3,a4,0x20
 d34:	01c6d713          	srli	a4,a3,0x1c
 d38:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d3a:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d3e:	00000717          	auipc	a4,0x0
 d42:	5ea73523          	sd	a0,1514(a4) # 1328 <freep>
      return (void*)(p + 1);
 d46:	01078513          	addi	a0,a5,16
  }
}
 d4a:	70e2                	ld	ra,56(sp)
 d4c:	7442                	ld	s0,48(sp)
 d4e:	74a2                	ld	s1,40(sp)
 d50:	69e2                	ld	s3,24(sp)
 d52:	6121                	addi	sp,sp,64
 d54:	8082                	ret
 d56:	7902                	ld	s2,32(sp)
 d58:	6a42                	ld	s4,16(sp)
 d5a:	6aa2                	ld	s5,8(sp)
 d5c:	6b02                	ld	s6,0(sp)
 d5e:	b7f5                	j	d4a <malloc+0xec>
