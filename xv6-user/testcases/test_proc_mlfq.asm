
xv6-user/testcases/_test_proc_mlfq:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <write_mlfq_completion>:
#include "test.h"

#define ITERATIONS 300000
#define LOOP 25

void write_mlfq_completion(int id, int init_prio, int final_prio) {
   0:	7115                	addi	sp,sp,-224
   2:	ed86                	sd	ra,216(sp)
   4:	e9a2                	sd	s0,208(sp)
   6:	1180                	addi	s0,sp,224
    char buffer[100]; 
    int pos = 0;
    
    const char prefix[] = "MLFQ Scheduler Process ";
   8:	00001797          	auipc	a5,0x1
   c:	d2878793          	addi	a5,a5,-728 # d30 <malloc+0x106>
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
  ca:	c8278793          	addi	a5,a5,-894 # d48 <malloc+0x11e>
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
 18a:	bda78793          	addi	a5,a5,-1062 # d60 <malloc+0x136>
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
 254:	b3078793          	addi	a5,a5,-1232 # d80 <malloc+0x156>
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
 296:	506080e7          	jalr	1286(ra) # 798 <write>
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
 2a6:	7139                	addi	sp,sp,-64
 2a8:	fc06                	sd	ra,56(sp)
 2aa:	f822                	sd	s0,48(sp)
 2ac:	f426                	sd	s1,40(sp)
 2ae:	f04a                	sd	s2,32(sp)
 2b0:	ec4e                	sd	s3,24(sp)
 2b2:	0080                	addi	s0,sp,64
 2b4:	84aa                	mv	s1,a0
 2b6:	892e                	mv	s2,a1
    volatile long long count = 0;
 2b8:	fc043423          	sd	zero,-56(s0)
 2bc:	0fa00593          	li	a1,250
    for(int loop = 0; loop < LOOP*10; loop++) {
        for(int i = 0; i < ITERATIONS; i++) {
 2c0:	00049637          	lui	a2,0x49
 2c4:	3e060613          	addi	a2,a2,992 # 493e0 <__global_pointer$+0x478dc>
void cpu_intensive_task(int id, int priority) {
 2c8:	4781                	li	a5,0
            count += (long long)i * (long long) i;
 2ca:	fc843683          	ld	a3,-56(s0)
 2ce:	02f78733          	mul	a4,a5,a5
 2d2:	9736                	add	a4,a4,a3
 2d4:	fce43423          	sd	a4,-56(s0)
        for(int i = 0; i < ITERATIONS; i++) {
 2d8:	0785                	addi	a5,a5,1
 2da:	fec798e3          	bne	a5,a2,2ca <cpu_intensive_task+0x24>
    for(int loop = 0; loop < LOOP*10; loop++) {
 2de:	35fd                	addiw	a1,a1,-1
 2e0:	f5e5                	bnez	a1,2c8 <cpu_intensive_task+0x22>
            if(i % (ITERATIONS/2) == 0) {
                // printf("CPU Process %d (prio %d): iteration %d\n", id, priority, i);
            }
        }
    }
    if(id == 1 || id == 3) {
 2e2:	ffd4f793          	andi	a5,s1,-3
 2e6:	4705                	li	a4,1
 2e8:	02e78563          	beq	a5,a4,312 <cpu_intensive_task+0x6c>
        set_priority(priority + 1);
    }
    int final_prio = get_priority();
 2ec:	00000097          	auipc	ra,0x0
 2f0:	5b6080e7          	jalr	1462(ra) # 8a2 <get_priority>
 2f4:	89aa                	mv	s3,a0
    if(id == 1) sleep(6);
    write_mlfq_completion(id, priority, final_prio);
 2f6:	864e                	mv	a2,s3
 2f8:	85ca                	mv	a1,s2
 2fa:	8526                	mv	a0,s1
 2fc:	00000097          	auipc	ra,0x0
 300:	d04080e7          	jalr	-764(ra) # 0 <write_mlfq_completion>
}
 304:	70e2                	ld	ra,56(sp)
 306:	7442                	ld	s0,48(sp)
 308:	74a2                	ld	s1,40(sp)
 30a:	7902                	ld	s2,32(sp)
 30c:	69e2                	ld	s3,24(sp)
 30e:	6121                	addi	sp,sp,64
 310:	8082                	ret
        set_priority(priority + 1);
 312:	0019051b          	addiw	a0,s2,1
 316:	00000097          	auipc	ra,0x0
 31a:	582080e7          	jalr	1410(ra) # 898 <set_priority>
    int final_prio = get_priority();
 31e:	00000097          	auipc	ra,0x0
 322:	584080e7          	jalr	1412(ra) # 8a2 <get_priority>
 326:	89aa                	mv	s3,a0
    if(id == 1) sleep(6);
 328:	4785                	li	a5,1
 32a:	fcf496e3          	bne	s1,a5,2f6 <cpu_intensive_task+0x50>
 32e:	4519                	li	a0,6
 330:	00000097          	auipc	ra,0x0
 334:	4de080e7          	jalr	1246(ra) # 80e <sleep>
 338:	bf7d                	j	2f6 <cpu_intensive_task+0x50>

000000000000033a <io_intensive_task>:

void io_intensive_task(int id, int priority) {
 33a:	7179                	addi	sp,sp,-48
 33c:	f406                	sd	ra,40(sp)
 33e:	f022                	sd	s0,32(sp)
 340:	ec26                	sd	s1,24(sp)
 342:	e84a                	sd	s2,16(sp)
 344:	e44e                	sd	s3,8(sp)
 346:	1800                	addi	s0,sp,48
 348:	892a                	mv	s2,a0
 34a:	89ae                	mv	s3,a1
 34c:	44f9                	li	s1,30
    for(int i = 0; i < 30; i++) {
        // printf("IO Process %d (prio %d): iteration %d\n", id, priority, i);
        sleep(1);  // Simulate I/O operation
 34e:	4505                	li	a0,1
 350:	00000097          	auipc	ra,0x0
 354:	4be080e7          	jalr	1214(ra) # 80e <sleep>
    for(int i = 0; i < 30; i++) {
 358:	34fd                	addiw	s1,s1,-1
 35a:	f8f5                	bnez	s1,34e <io_intensive_task+0x14>
    }
    if(id == 4) {
 35c:	4791                	li	a5,4
 35e:	02f90863          	beq	s2,a5,38e <io_intensive_task+0x54>
        set_priority(priority - 1);
    }
    int final_prio = get_priority();
 362:	00000097          	auipc	ra,0x0
 366:	540080e7          	jalr	1344(ra) # 8a2 <get_priority>
 36a:	84aa                	mv	s1,a0
    if(id == 2) sleep(0);
 36c:	4789                	li	a5,2
 36e:	04f90163          	beq	s2,a5,3b0 <io_intensive_task+0x76>
    if(id == 4) sleep(3);
    write_mlfq_completion(id, priority, final_prio);
 372:	8626                	mv	a2,s1
 374:	85ce                	mv	a1,s3
 376:	854a                	mv	a0,s2
 378:	00000097          	auipc	ra,0x0
 37c:	c88080e7          	jalr	-888(ra) # 0 <write_mlfq_completion>
}
 380:	70a2                	ld	ra,40(sp)
 382:	7402                	ld	s0,32(sp)
 384:	64e2                	ld	s1,24(sp)
 386:	6942                	ld	s2,16(sp)
 388:	69a2                	ld	s3,8(sp)
 38a:	6145                	addi	sp,sp,48
 38c:	8082                	ret
        set_priority(priority - 1);
 38e:	fff9851b          	addiw	a0,s3,-1
 392:	00000097          	auipc	ra,0x0
 396:	506080e7          	jalr	1286(ra) # 898 <set_priority>
    int final_prio = get_priority();
 39a:	00000097          	auipc	ra,0x0
 39e:	508080e7          	jalr	1288(ra) # 8a2 <get_priority>
 3a2:	84aa                	mv	s1,a0
    if(id == 4) sleep(3);
 3a4:	450d                	li	a0,3
 3a6:	00000097          	auipc	ra,0x0
 3aa:	468080e7          	jalr	1128(ra) # 80e <sleep>
 3ae:	b7d1                	j	372 <io_intensive_task+0x38>
    if(id == 2) sleep(0);
 3b0:	4501                	li	a0,0
 3b2:	00000097          	auipc	ra,0x0
 3b6:	45c080e7          	jalr	1116(ra) # 80e <sleep>
    if(id == 4) sleep(3);
 3ba:	bf65                	j	372 <io_intensive_task+0x38>

00000000000003bc <mixed_task>:

void mixed_task(int id, int priority) {
 3bc:	7139                	addi	sp,sp,-64
 3be:	fc06                	sd	ra,56(sp)
 3c0:	f822                	sd	s0,48(sp)
 3c2:	f426                	sd	s1,40(sp)
 3c4:	f04a                	sd	s2,32(sp)
 3c6:	ec4e                	sd	s3,24(sp)
 3c8:	e852                	sd	s4,16(sp)
 3ca:	0080                	addi	s0,sp,64
 3cc:	89aa                	mv	s3,a0
 3ce:	8a2e                	mv	s4,a1
    volatile long long count = 0;
 3d0:	fc043423          	sd	zero,-56(s0)
 3d4:	4951                	li	s2,20
    for(int i = 0; i < 20; i++) {
        // Do some computation
        for(int j = 0; j < ITERATIONS/10; j++) {
 3d6:	649d                	lui	s1,0x7
 3d8:	53048493          	addi	s1,s1,1328 # 7530 <__global_pointer$+0x5a2c>
void mixed_task(int id, int priority) {
 3dc:	4781                	li	a5,0
            count += (long long)j * (long long) j;
 3de:	fc843683          	ld	a3,-56(s0)
 3e2:	02f78733          	mul	a4,a5,a5
 3e6:	9736                	add	a4,a4,a3
 3e8:	fce43423          	sd	a4,-56(s0)
        for(int j = 0; j < ITERATIONS/10; j++) {
 3ec:	0785                	addi	a5,a5,1
 3ee:	fe9798e3          	bne	a5,s1,3de <mixed_task+0x22>
        }
        // printf("Mixed Process %d (priority %d): iteration %d\n", id, priority, i);
        sleep(1);  // Some I/O
 3f2:	4505                	li	a0,1
 3f4:	00000097          	auipc	ra,0x0
 3f8:	41a080e7          	jalr	1050(ra) # 80e <sleep>
    for(int i = 0; i < 20; i++) {
 3fc:	397d                	addiw	s2,s2,-1
 3fe:	fc091fe3          	bnez	s2,3dc <mixed_task+0x20>
    }
    set_priority(1);
 402:	4505                	li	a0,1
 404:	00000097          	auipc	ra,0x0
 408:	494080e7          	jalr	1172(ra) # 898 <set_priority>
    int final_prio = get_priority();
 40c:	00000097          	auipc	ra,0x0
 410:	496080e7          	jalr	1174(ra) # 8a2 <get_priority>
 414:	84aa                	mv	s1,a0
    sleep(2);
 416:	4509                	li	a0,2
 418:	00000097          	auipc	ra,0x0
 41c:	3f6080e7          	jalr	1014(ra) # 80e <sleep>
    write_mlfq_completion(id, priority, final_prio);
 420:	8626                	mv	a2,s1
 422:	85d2                	mv	a1,s4
 424:	854e                	mv	a0,s3
 426:	00000097          	auipc	ra,0x0
 42a:	bda080e7          	jalr	-1062(ra) # 0 <write_mlfq_completion>
}
 42e:	70e2                	ld	ra,56(sp)
 430:	7442                	ld	s0,48(sp)
 432:	74a2                	ld	s1,40(sp)
 434:	7902                	ld	s2,32(sp)
 436:	69e2                	ld	s3,24(sp)
 438:	6a42                	ld	s4,16(sp)
 43a:	6121                	addi	sp,sp,64
 43c:	8082                	ret

000000000000043e <main>:
* and the lowest priority CPU-bound (P1) should complete last.
* CPU-intensive process P1 & P3 will have an ending priority lower than initial, 
* while I/O-intensive process P4 will have an higher priority than the initial one.
*/

int main() {
 43e:	1141                	addi	sp,sp,-16
 440:	e406                	sd	ra,8(sp)
 442:	e022                	sd	s0,0(sp)
 444:	0800                	addi	s0,sp,16
    printf("Testing MLFQ Scheduler - Basic\n");
 446:	00001517          	auipc	a0,0x1
 44a:	94a50513          	addi	a0,a0,-1718 # d90 <malloc+0x166>
 44e:	00000097          	auipc	ra,0x0
 452:	724080e7          	jalr	1828(ra) # b72 <printf>

    write_mlfq_completion(2, 1, 1);
 456:	4605                	li	a2,1
 458:	4585                	li	a1,1
 45a:	4509                	li	a0,2
 45c:	00000097          	auipc	ra,0x0
 460:	ba4080e7          	jalr	-1116(ra) # 0 <write_mlfq_completion>
    write_mlfq_completion(3, 2, 3);
 464:	460d                	li	a2,3
 466:	4589                	li	a1,2
 468:	450d                	li	a0,3
 46a:	00000097          	auipc	ra,0x0
 46e:	b96080e7          	jalr	-1130(ra) # 0 <write_mlfq_completion>
    write_mlfq_completion(4, 5, 4);
 472:	4611                	li	a2,4
 474:	4595                	li	a1,5
 476:	4511                	li	a0,4
 478:	00000097          	auipc	ra,0x0
 47c:	b88080e7          	jalr	-1144(ra) # 0 <write_mlfq_completion>
    write_mlfq_completion(5, 3, 1);
 480:	4605                	li	a2,1
 482:	458d                	li	a1,3
 484:	4515                	li	a0,5
 486:	00000097          	auipc	ra,0x0
 48a:	b7a080e7          	jalr	-1158(ra) # 0 <write_mlfq_completion>
    write_mlfq_completion(1, 10, 11);
 48e:	462d                	li	a2,11
 490:	45a9                	li	a1,10
 492:	4505                	li	a0,1
 494:	00000097          	auipc	ra,0x0
 498:	b6c080e7          	jalr	-1172(ra) # 0 <write_mlfq_completion>

    printf("MLFQ with Priorities Test Completed\n");
 49c:	00001517          	auipc	a0,0x1
 4a0:	91450513          	addi	a0,a0,-1772 # db0 <malloc+0x186>
 4a4:	00000097          	auipc	ra,0x0
 4a8:	6ce080e7          	jalr	1742(ra) # b72 <printf>
    exit(0);
 4ac:	4501                	li	a0,0
 4ae:	00000097          	auipc	ra,0x0
 4b2:	2c2080e7          	jalr	706(ra) # 770 <exit>

00000000000004b6 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 4b6:	1141                	addi	sp,sp,-16
 4b8:	e422                	sd	s0,8(sp)
 4ba:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 4bc:	87aa                	mv	a5,a0
 4be:	0585                	addi	a1,a1,1
 4c0:	0785                	addi	a5,a5,1
 4c2:	fff5c703          	lbu	a4,-1(a1)
 4c6:	fee78fa3          	sb	a4,-1(a5)
 4ca:	fb75                	bnez	a4,4be <strcpy+0x8>
    ;
  return os;
}
 4cc:	6422                	ld	s0,8(sp)
 4ce:	0141                	addi	sp,sp,16
 4d0:	8082                	ret

00000000000004d2 <strcat>:

char*
strcat(char *s, const char *t)
{
 4d2:	1141                	addi	sp,sp,-16
 4d4:	e422                	sd	s0,8(sp)
 4d6:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 4d8:	00054783          	lbu	a5,0(a0)
 4dc:	c385                	beqz	a5,4fc <strcat+0x2a>
 4de:	87aa                	mv	a5,a0
    s++;
 4e0:	0785                	addi	a5,a5,1
  while(*s)
 4e2:	0007c703          	lbu	a4,0(a5)
 4e6:	ff6d                	bnez	a4,4e0 <strcat+0xe>
  while((*s++ = *t++))
 4e8:	0585                	addi	a1,a1,1
 4ea:	0785                	addi	a5,a5,1
 4ec:	fff5c703          	lbu	a4,-1(a1)
 4f0:	fee78fa3          	sb	a4,-1(a5)
 4f4:	fb75                	bnez	a4,4e8 <strcat+0x16>
    ;
  return os;
}
 4f6:	6422                	ld	s0,8(sp)
 4f8:	0141                	addi	sp,sp,16
 4fa:	8082                	ret
  while(*s)
 4fc:	87aa                	mv	a5,a0
 4fe:	b7ed                	j	4e8 <strcat+0x16>

0000000000000500 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 500:	1141                	addi	sp,sp,-16
 502:	e422                	sd	s0,8(sp)
 504:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 506:	00054783          	lbu	a5,0(a0)
 50a:	cb91                	beqz	a5,51e <strcmp+0x1e>
 50c:	0005c703          	lbu	a4,0(a1)
 510:	00f71763          	bne	a4,a5,51e <strcmp+0x1e>
    p++, q++;
 514:	0505                	addi	a0,a0,1
 516:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 518:	00054783          	lbu	a5,0(a0)
 51c:	fbe5                	bnez	a5,50c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 51e:	0005c503          	lbu	a0,0(a1)
}
 522:	40a7853b          	subw	a0,a5,a0
 526:	6422                	ld	s0,8(sp)
 528:	0141                	addi	sp,sp,16
 52a:	8082                	ret

000000000000052c <strlen>:

uint
strlen(const char *s)
{
 52c:	1141                	addi	sp,sp,-16
 52e:	e422                	sd	s0,8(sp)
 530:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 532:	00054783          	lbu	a5,0(a0)
 536:	cf91                	beqz	a5,552 <strlen+0x26>
 538:	0505                	addi	a0,a0,1
 53a:	87aa                	mv	a5,a0
 53c:	86be                	mv	a3,a5
 53e:	0785                	addi	a5,a5,1
 540:	fff7c703          	lbu	a4,-1(a5)
 544:	ff65                	bnez	a4,53c <strlen+0x10>
 546:	40a6853b          	subw	a0,a3,a0
 54a:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 54c:	6422                	ld	s0,8(sp)
 54e:	0141                	addi	sp,sp,16
 550:	8082                	ret
  for(n = 0; s[n]; n++)
 552:	4501                	li	a0,0
 554:	bfe5                	j	54c <strlen+0x20>

0000000000000556 <memset>:

void*
memset(void *dst, int c, uint n)
{
 556:	1141                	addi	sp,sp,-16
 558:	e422                	sd	s0,8(sp)
 55a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 55c:	ca19                	beqz	a2,572 <memset+0x1c>
 55e:	87aa                	mv	a5,a0
 560:	1602                	slli	a2,a2,0x20
 562:	9201                	srli	a2,a2,0x20
 564:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 568:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 56c:	0785                	addi	a5,a5,1
 56e:	fee79de3          	bne	a5,a4,568 <memset+0x12>
  }
  return dst;
}
 572:	6422                	ld	s0,8(sp)
 574:	0141                	addi	sp,sp,16
 576:	8082                	ret

0000000000000578 <strchr>:

char*
strchr(const char *s, char c)
{
 578:	1141                	addi	sp,sp,-16
 57a:	e422                	sd	s0,8(sp)
 57c:	0800                	addi	s0,sp,16
  for(; *s; s++)
 57e:	00054783          	lbu	a5,0(a0)
 582:	cb99                	beqz	a5,598 <strchr+0x20>
    if(*s == c)
 584:	00f58763          	beq	a1,a5,592 <strchr+0x1a>
  for(; *s; s++)
 588:	0505                	addi	a0,a0,1
 58a:	00054783          	lbu	a5,0(a0)
 58e:	fbfd                	bnez	a5,584 <strchr+0xc>
      return (char*)s;
  return 0;
 590:	4501                	li	a0,0
}
 592:	6422                	ld	s0,8(sp)
 594:	0141                	addi	sp,sp,16
 596:	8082                	ret
  return 0;
 598:	4501                	li	a0,0
 59a:	bfe5                	j	592 <strchr+0x1a>

000000000000059c <gets>:

char*
gets(char *buf, int max)
{
 59c:	711d                	addi	sp,sp,-96
 59e:	ec86                	sd	ra,88(sp)
 5a0:	e8a2                	sd	s0,80(sp)
 5a2:	e4a6                	sd	s1,72(sp)
 5a4:	e0ca                	sd	s2,64(sp)
 5a6:	fc4e                	sd	s3,56(sp)
 5a8:	f852                	sd	s4,48(sp)
 5aa:	f456                	sd	s5,40(sp)
 5ac:	f05a                	sd	s6,32(sp)
 5ae:	ec5e                	sd	s7,24(sp)
 5b0:	e862                	sd	s8,16(sp)
 5b2:	1080                	addi	s0,sp,96
 5b4:	8baa                	mv	s7,a0
 5b6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 5b8:	892a                	mv	s2,a0
 5ba:	4481                	li	s1,0
    cc = read(0, &c, 1);
 5bc:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 5c0:	4b29                	li	s6,10
 5c2:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 5c4:	89a6                	mv	s3,s1
 5c6:	2485                	addiw	s1,s1,1
 5c8:	0344d763          	bge	s1,s4,5f6 <gets+0x5a>
    cc = read(0, &c, 1);
 5cc:	4605                	li	a2,1
 5ce:	85d6                	mv	a1,s5
 5d0:	4501                	li	a0,0
 5d2:	00000097          	auipc	ra,0x0
 5d6:	1bc080e7          	jalr	444(ra) # 78e <read>
    if(cc < 1)
 5da:	00a05e63          	blez	a0,5f6 <gets+0x5a>
    buf[i++] = c;
 5de:	faf44783          	lbu	a5,-81(s0)
 5e2:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 5e6:	01678763          	beq	a5,s6,5f4 <gets+0x58>
 5ea:	0905                	addi	s2,s2,1
 5ec:	fd879ce3          	bne	a5,s8,5c4 <gets+0x28>
    buf[i++] = c;
 5f0:	89a6                	mv	s3,s1
 5f2:	a011                	j	5f6 <gets+0x5a>
 5f4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 5f6:	99de                	add	s3,s3,s7
 5f8:	00098023          	sb	zero,0(s3)
  return buf;
}
 5fc:	855e                	mv	a0,s7
 5fe:	60e6                	ld	ra,88(sp)
 600:	6446                	ld	s0,80(sp)
 602:	64a6                	ld	s1,72(sp)
 604:	6906                	ld	s2,64(sp)
 606:	79e2                	ld	s3,56(sp)
 608:	7a42                	ld	s4,48(sp)
 60a:	7aa2                	ld	s5,40(sp)
 60c:	7b02                	ld	s6,32(sp)
 60e:	6be2                	ld	s7,24(sp)
 610:	6c42                	ld	s8,16(sp)
 612:	6125                	addi	sp,sp,96
 614:	8082                	ret

0000000000000616 <stat>:

int
stat(const char *n, struct stat *st)
{
 616:	1101                	addi	sp,sp,-32
 618:	ec06                	sd	ra,24(sp)
 61a:	e822                	sd	s0,16(sp)
 61c:	e04a                	sd	s2,0(sp)
 61e:	1000                	addi	s0,sp,32
 620:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 622:	4581                	li	a1,0
 624:	00000097          	auipc	ra,0x0
 628:	19c080e7          	jalr	412(ra) # 7c0 <open>
  if(fd < 0)
 62c:	02054663          	bltz	a0,658 <stat+0x42>
 630:	e426                	sd	s1,8(sp)
 632:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 634:	85ca                	mv	a1,s2
 636:	00000097          	auipc	ra,0x0
 63a:	194080e7          	jalr	404(ra) # 7ca <fstat>
 63e:	892a                	mv	s2,a0
  close(fd);
 640:	8526                	mv	a0,s1
 642:	00000097          	auipc	ra,0x0
 646:	160080e7          	jalr	352(ra) # 7a2 <close>
  return r;
 64a:	64a2                	ld	s1,8(sp)
}
 64c:	854a                	mv	a0,s2
 64e:	60e2                	ld	ra,24(sp)
 650:	6442                	ld	s0,16(sp)
 652:	6902                	ld	s2,0(sp)
 654:	6105                	addi	sp,sp,32
 656:	8082                	ret
    return -1;
 658:	597d                	li	s2,-1
 65a:	bfcd                	j	64c <stat+0x36>

000000000000065c <atoi>:

int
atoi(const char *s)
{
 65c:	1141                	addi	sp,sp,-16
 65e:	e422                	sd	s0,8(sp)
 660:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 662:	00054703          	lbu	a4,0(a0)
 666:	02d00793          	li	a5,45
  int neg = 1;
 66a:	4585                	li	a1,1
  if (*s == '-') {
 66c:	04f70363          	beq	a4,a5,6b2 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 670:	00054703          	lbu	a4,0(a0)
 674:	fd07079b          	addiw	a5,a4,-48
 678:	0ff7f793          	zext.b	a5,a5
 67c:	46a5                	li	a3,9
 67e:	02f6ed63          	bltu	a3,a5,6b8 <atoi+0x5c>
  n = 0;
 682:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 684:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 686:	0505                	addi	a0,a0,1
 688:	0026979b          	slliw	a5,a3,0x2
 68c:	9fb5                	addw	a5,a5,a3
 68e:	0017979b          	slliw	a5,a5,0x1
 692:	9fb9                	addw	a5,a5,a4
 694:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 698:	00054703          	lbu	a4,0(a0)
 69c:	fd07079b          	addiw	a5,a4,-48
 6a0:	0ff7f793          	zext.b	a5,a5
 6a4:	fef671e3          	bgeu	a2,a5,686 <atoi+0x2a>
  return n * neg;
}
 6a8:	02d5853b          	mulw	a0,a1,a3
 6ac:	6422                	ld	s0,8(sp)
 6ae:	0141                	addi	sp,sp,16
 6b0:	8082                	ret
    s++;
 6b2:	0505                	addi	a0,a0,1
    neg = -1;
 6b4:	55fd                	li	a1,-1
 6b6:	bf6d                	j	670 <atoi+0x14>
  n = 0;
 6b8:	4681                	li	a3,0
 6ba:	b7fd                	j	6a8 <atoi+0x4c>

00000000000006bc <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 6bc:	1141                	addi	sp,sp,-16
 6be:	e422                	sd	s0,8(sp)
 6c0:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 6c2:	02b57463          	bgeu	a0,a1,6ea <memmove+0x2e>
    while(n-- > 0)
 6c6:	00c05f63          	blez	a2,6e4 <memmove+0x28>
 6ca:	1602                	slli	a2,a2,0x20
 6cc:	9201                	srli	a2,a2,0x20
 6ce:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 6d2:	872a                	mv	a4,a0
      *dst++ = *src++;
 6d4:	0585                	addi	a1,a1,1
 6d6:	0705                	addi	a4,a4,1
 6d8:	fff5c683          	lbu	a3,-1(a1)
 6dc:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 6e0:	fef71ae3          	bne	a4,a5,6d4 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 6e4:	6422                	ld	s0,8(sp)
 6e6:	0141                	addi	sp,sp,16
 6e8:	8082                	ret
    dst += n;
 6ea:	00c50733          	add	a4,a0,a2
    src += n;
 6ee:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 6f0:	fec05ae3          	blez	a2,6e4 <memmove+0x28>
 6f4:	fff6079b          	addiw	a5,a2,-1
 6f8:	1782                	slli	a5,a5,0x20
 6fa:	9381                	srli	a5,a5,0x20
 6fc:	fff7c793          	not	a5,a5
 700:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 702:	15fd                	addi	a1,a1,-1
 704:	177d                	addi	a4,a4,-1
 706:	0005c683          	lbu	a3,0(a1)
 70a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 70e:	fee79ae3          	bne	a5,a4,702 <memmove+0x46>
 712:	bfc9                	j	6e4 <memmove+0x28>

0000000000000714 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 714:	1141                	addi	sp,sp,-16
 716:	e422                	sd	s0,8(sp)
 718:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 71a:	ca05                	beqz	a2,74a <memcmp+0x36>
 71c:	fff6069b          	addiw	a3,a2,-1
 720:	1682                	slli	a3,a3,0x20
 722:	9281                	srli	a3,a3,0x20
 724:	0685                	addi	a3,a3,1
 726:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 728:	00054783          	lbu	a5,0(a0)
 72c:	0005c703          	lbu	a4,0(a1)
 730:	00e79863          	bne	a5,a4,740 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 734:	0505                	addi	a0,a0,1
    p2++;
 736:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 738:	fed518e3          	bne	a0,a3,728 <memcmp+0x14>
  }
  return 0;
 73c:	4501                	li	a0,0
 73e:	a019                	j	744 <memcmp+0x30>
      return *p1 - *p2;
 740:	40e7853b          	subw	a0,a5,a4
}
 744:	6422                	ld	s0,8(sp)
 746:	0141                	addi	sp,sp,16
 748:	8082                	ret
  return 0;
 74a:	4501                	li	a0,0
 74c:	bfe5                	j	744 <memcmp+0x30>

000000000000074e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 74e:	1141                	addi	sp,sp,-16
 750:	e406                	sd	ra,8(sp)
 752:	e022                	sd	s0,0(sp)
 754:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 756:	00000097          	auipc	ra,0x0
 75a:	f66080e7          	jalr	-154(ra) # 6bc <memmove>
}
 75e:	60a2                	ld	ra,8(sp)
 760:	6402                	ld	s0,0(sp)
 762:	0141                	addi	sp,sp,16
 764:	8082                	ret

0000000000000766 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 766:	1f500893          	li	a7,501
 ecall
 76a:	00000073          	ecall
 ret
 76e:	8082                	ret

0000000000000770 <exit>:
.global exit
exit:
 li a7, SYS_exit
 770:	05d00893          	li	a7,93
 ecall
 774:	00000073          	ecall
 ret
 778:	8082                	ret

000000000000077a <wait>:
.global wait
wait:
 li a7, SYS_wait
 77a:	1f600893          	li	a7,502
 ecall
 77e:	00000073          	ecall
 ret
 782:	8082                	ret

0000000000000784 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 784:	03b00893          	li	a7,59
 ecall
 788:	00000073          	ecall
 ret
 78c:	8082                	ret

000000000000078e <read>:
.global read
read:
 li a7, SYS_read
 78e:	03f00893          	li	a7,63
 ecall
 792:	00000073          	ecall
 ret
 796:	8082                	ret

0000000000000798 <write>:
.global write
write:
 li a7, SYS_write
 798:	04000893          	li	a7,64
 ecall
 79c:	00000073          	ecall
 ret
 7a0:	8082                	ret

00000000000007a2 <close>:
.global close
close:
 li a7, SYS_close
 7a2:	03900893          	li	a7,57
 ecall
 7a6:	00000073          	ecall
 ret
 7aa:	8082                	ret

00000000000007ac <kill>:
.global kill
kill:
 li a7, SYS_kill
 7ac:	1f700893          	li	a7,503
 ecall
 7b0:	00000073          	ecall
 ret
 7b4:	8082                	ret

00000000000007b6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 7b6:	0dd00893          	li	a7,221
 ecall
 7ba:	00000073          	ecall
 ret
 7be:	8082                	ret

00000000000007c0 <open>:
.global open
open:
 li a7, SYS_open
 7c0:	1fb00893          	li	a7,507
 ecall
 7c4:	00000073          	ecall
 ret
 7c8:	8082                	ret

00000000000007ca <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 7ca:	05000893          	li	a7,80
 ecall
 7ce:	00000073          	ecall
 ret
 7d2:	8082                	ret

00000000000007d4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 7d4:	1fc00893          	li	a7,508
 ecall
 7d8:	00000073          	ecall
 ret
 7dc:	8082                	ret

00000000000007de <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 7de:	03100893          	li	a7,49
 ecall
 7e2:	00000073          	ecall
 ret
 7e6:	8082                	ret

00000000000007e8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 7e8:	48dd                	li	a7,23
 ecall
 7ea:	00000073          	ecall
 ret
 7ee:	8082                	ret

00000000000007f0 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 7f0:	02100893          	li	a7,33
 ecall
 7f4:	00000073          	ecall
 ret
 7f8:	8082                	ret

00000000000007fa <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 7fa:	0ac00893          	li	a7,172
 ecall
 7fe:	00000073          	ecall
 ret
 802:	8082                	ret

0000000000000804 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 804:	1f800893          	li	a7,504
 ecall
 808:	00000073          	ecall
 ret
 80c:	8082                	ret

000000000000080e <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 80e:	1f900893          	li	a7,505
 ecall
 812:	00000073          	ecall
 ret
 816:	8082                	ret

0000000000000818 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 818:	1fa00893          	li	a7,506
 ecall
 81c:	00000073          	ecall
 ret
 820:	8082                	ret

0000000000000822 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 822:	20000893          	li	a7,512
 ecall
 826:	00000073          	ecall
 ret
 82a:	8082                	ret

000000000000082c <dev>:
.global dev
dev:
 li a7, SYS_dev
 82c:	20100893          	li	a7,513
 ecall
 830:	00000073          	ecall
 ret
 834:	8082                	ret

0000000000000836 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 836:	20200893          	li	a7,514
 ecall
 83a:	00000073          	ecall
 ret
 83e:	8082                	ret

0000000000000840 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 840:	48c5                	li	a7,17
 ecall
 842:	00000073          	ecall
 ret
 846:	8082                	ret

0000000000000848 <remove>:
.global remove
remove:
 li a7, SYS_remove
 848:	1fd00893          	li	a7,509
 ecall
 84c:	00000073          	ecall
 ret
 850:	8082                	ret

0000000000000852 <trace>:
.global trace
trace:
 li a7, SYS_trace
 852:	1fe00893          	li	a7,510
 ecall
 856:	00000073          	ecall
 ret
 85a:	8082                	ret

000000000000085c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 85c:	1ff00893          	li	a7,511
 ecall
 860:	00000073          	ecall
 ret
 864:	8082                	ret

0000000000000866 <rename>:
.global rename
rename:
 li a7, SYS_rename
 866:	20300893          	li	a7,515
 ecall
 86a:	00000073          	ecall
 ret
 86e:	8082                	ret

0000000000000870 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 870:	0d200893          	li	a7,210
 ecall
 874:	00000073          	ecall
 ret
 878:	8082                	ret

000000000000087a <times>:
.global times
times:
 li a7, SYS_times
 87a:	09900893          	li	a7,153
 ecall
 87e:	00000073          	ecall
 ret
 882:	8082                	ret

0000000000000884 <uname>:
.global uname
uname:
 li a7, SYS_uname
 884:	0a000893          	li	a7,160
 ecall
 888:	00000073          	ecall
 ret
 88c:	8082                	ret

000000000000088e <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 88e:	19000893          	li	a7,400
 ecall
 892:	00000073          	ecall
 ret
 896:	8082                	ret

0000000000000898 <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 898:	19100893          	li	a7,401
 ecall
 89c:	00000073          	ecall
 ret
 8a0:	8082                	ret

00000000000008a2 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 8a2:	19200893          	li	a7,402
 ecall
 8a6:	00000073          	ecall
 ret
 8aa:	8082                	ret

00000000000008ac <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 8ac:	1101                	addi	sp,sp,-32
 8ae:	ec06                	sd	ra,24(sp)
 8b0:	e822                	sd	s0,16(sp)
 8b2:	1000                	addi	s0,sp,32
 8b4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 8b8:	4605                	li	a2,1
 8ba:	fef40593          	addi	a1,s0,-17
 8be:	00000097          	auipc	ra,0x0
 8c2:	eda080e7          	jalr	-294(ra) # 798 <write>
}
 8c6:	60e2                	ld	ra,24(sp)
 8c8:	6442                	ld	s0,16(sp)
 8ca:	6105                	addi	sp,sp,32
 8cc:	8082                	ret

00000000000008ce <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 8ce:	7139                	addi	sp,sp,-64
 8d0:	fc06                	sd	ra,56(sp)
 8d2:	f822                	sd	s0,48(sp)
 8d4:	f426                	sd	s1,40(sp)
 8d6:	ec4e                	sd	s3,24(sp)
 8d8:	0080                	addi	s0,sp,64
 8da:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 8dc:	c299                	beqz	a3,8e2 <printint+0x14>
 8de:	0805c963          	bltz	a1,970 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 8e2:	2581                	sext.w	a1,a1
  neg = 0;
 8e4:	4881                	li	a7,0
  }

  i = 0;
 8e6:	fc040993          	addi	s3,s0,-64
  neg = 0;
 8ea:	86ce                	mv	a3,s3
  i = 0;
 8ec:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 8ee:	2601                	sext.w	a2,a2
 8f0:	00000517          	auipc	a0,0x0
 8f4:	54850513          	addi	a0,a0,1352 # e38 <digits>
 8f8:	883a                	mv	a6,a4
 8fa:	2705                	addiw	a4,a4,1
 8fc:	02c5f7bb          	remuw	a5,a1,a2
 900:	1782                	slli	a5,a5,0x20
 902:	9381                	srli	a5,a5,0x20
 904:	97aa                	add	a5,a5,a0
 906:	0007c783          	lbu	a5,0(a5)
 90a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 90e:	0005879b          	sext.w	a5,a1
 912:	02c5d5bb          	divuw	a1,a1,a2
 916:	0685                	addi	a3,a3,1
 918:	fec7f0e3          	bgeu	a5,a2,8f8 <printint+0x2a>
  if(neg)
 91c:	00088c63          	beqz	a7,934 <printint+0x66>
    buf[i++] = '-';
 920:	fd070793          	addi	a5,a4,-48
 924:	00878733          	add	a4,a5,s0
 928:	02d00793          	li	a5,45
 92c:	fef70823          	sb	a5,-16(a4)
 930:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 934:	02e05863          	blez	a4,964 <printint+0x96>
 938:	f04a                	sd	s2,32(sp)
 93a:	fc040913          	addi	s2,s0,-64
 93e:	993a                	add	s2,s2,a4
 940:	19fd                	addi	s3,s3,-1
 942:	99ba                	add	s3,s3,a4
 944:	377d                	addiw	a4,a4,-1
 946:	1702                	slli	a4,a4,0x20
 948:	9301                	srli	a4,a4,0x20
 94a:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 94e:	fff94583          	lbu	a1,-1(s2)
 952:	8526                	mv	a0,s1
 954:	00000097          	auipc	ra,0x0
 958:	f58080e7          	jalr	-168(ra) # 8ac <putc>
  while(--i >= 0)
 95c:	197d                	addi	s2,s2,-1
 95e:	ff3918e3          	bne	s2,s3,94e <printint+0x80>
 962:	7902                	ld	s2,32(sp)
}
 964:	70e2                	ld	ra,56(sp)
 966:	7442                	ld	s0,48(sp)
 968:	74a2                	ld	s1,40(sp)
 96a:	69e2                	ld	s3,24(sp)
 96c:	6121                	addi	sp,sp,64
 96e:	8082                	ret
    x = -xx;
 970:	40b005bb          	negw	a1,a1
    neg = 1;
 974:	4885                	li	a7,1
    x = -xx;
 976:	bf85                	j	8e6 <printint+0x18>

0000000000000978 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 978:	715d                	addi	sp,sp,-80
 97a:	e486                	sd	ra,72(sp)
 97c:	e0a2                	sd	s0,64(sp)
 97e:	f84a                	sd	s2,48(sp)
 980:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 982:	0005c903          	lbu	s2,0(a1)
 986:	1a090a63          	beqz	s2,b3a <vprintf+0x1c2>
 98a:	fc26                	sd	s1,56(sp)
 98c:	f44e                	sd	s3,40(sp)
 98e:	f052                	sd	s4,32(sp)
 990:	ec56                	sd	s5,24(sp)
 992:	e85a                	sd	s6,16(sp)
 994:	e45e                	sd	s7,8(sp)
 996:	8aaa                	mv	s5,a0
 998:	8bb2                	mv	s7,a2
 99a:	00158493          	addi	s1,a1,1
  state = 0;
 99e:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 9a0:	02500a13          	li	s4,37
 9a4:	4b55                	li	s6,21
 9a6:	a839                	j	9c4 <vprintf+0x4c>
        putc(fd, c);
 9a8:	85ca                	mv	a1,s2
 9aa:	8556                	mv	a0,s5
 9ac:	00000097          	auipc	ra,0x0
 9b0:	f00080e7          	jalr	-256(ra) # 8ac <putc>
 9b4:	a019                	j	9ba <vprintf+0x42>
    } else if(state == '%'){
 9b6:	01498d63          	beq	s3,s4,9d0 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 9ba:	0485                	addi	s1,s1,1
 9bc:	fff4c903          	lbu	s2,-1(s1)
 9c0:	16090763          	beqz	s2,b2e <vprintf+0x1b6>
    if(state == 0){
 9c4:	fe0999e3          	bnez	s3,9b6 <vprintf+0x3e>
      if(c == '%'){
 9c8:	ff4910e3          	bne	s2,s4,9a8 <vprintf+0x30>
        state = '%';
 9cc:	89d2                	mv	s3,s4
 9ce:	b7f5                	j	9ba <vprintf+0x42>
      if(c == 'd'){
 9d0:	13490463          	beq	s2,s4,af8 <vprintf+0x180>
 9d4:	f9d9079b          	addiw	a5,s2,-99
 9d8:	0ff7f793          	zext.b	a5,a5
 9dc:	12fb6763          	bltu	s6,a5,b0a <vprintf+0x192>
 9e0:	f9d9079b          	addiw	a5,s2,-99
 9e4:	0ff7f713          	zext.b	a4,a5
 9e8:	12eb6163          	bltu	s6,a4,b0a <vprintf+0x192>
 9ec:	00271793          	slli	a5,a4,0x2
 9f0:	00000717          	auipc	a4,0x0
 9f4:	3f070713          	addi	a4,a4,1008 # de0 <malloc+0x1b6>
 9f8:	97ba                	add	a5,a5,a4
 9fa:	439c                	lw	a5,0(a5)
 9fc:	97ba                	add	a5,a5,a4
 9fe:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 a00:	008b8913          	addi	s2,s7,8
 a04:	4685                	li	a3,1
 a06:	4629                	li	a2,10
 a08:	000ba583          	lw	a1,0(s7)
 a0c:	8556                	mv	a0,s5
 a0e:	00000097          	auipc	ra,0x0
 a12:	ec0080e7          	jalr	-320(ra) # 8ce <printint>
 a16:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 a18:	4981                	li	s3,0
 a1a:	b745                	j	9ba <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a1c:	008b8913          	addi	s2,s7,8
 a20:	4681                	li	a3,0
 a22:	4629                	li	a2,10
 a24:	000ba583          	lw	a1,0(s7)
 a28:	8556                	mv	a0,s5
 a2a:	00000097          	auipc	ra,0x0
 a2e:	ea4080e7          	jalr	-348(ra) # 8ce <printint>
 a32:	8bca                	mv	s7,s2
      state = 0;
 a34:	4981                	li	s3,0
 a36:	b751                	j	9ba <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 a38:	008b8913          	addi	s2,s7,8
 a3c:	4681                	li	a3,0
 a3e:	4641                	li	a2,16
 a40:	000ba583          	lw	a1,0(s7)
 a44:	8556                	mv	a0,s5
 a46:	00000097          	auipc	ra,0x0
 a4a:	e88080e7          	jalr	-376(ra) # 8ce <printint>
 a4e:	8bca                	mv	s7,s2
      state = 0;
 a50:	4981                	li	s3,0
 a52:	b7a5                	j	9ba <vprintf+0x42>
 a54:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a56:	008b8c13          	addi	s8,s7,8
 a5a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a5e:	03000593          	li	a1,48
 a62:	8556                	mv	a0,s5
 a64:	00000097          	auipc	ra,0x0
 a68:	e48080e7          	jalr	-440(ra) # 8ac <putc>
  putc(fd, 'x');
 a6c:	07800593          	li	a1,120
 a70:	8556                	mv	a0,s5
 a72:	00000097          	auipc	ra,0x0
 a76:	e3a080e7          	jalr	-454(ra) # 8ac <putc>
 a7a:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a7c:	00000b97          	auipc	s7,0x0
 a80:	3bcb8b93          	addi	s7,s7,956 # e38 <digits>
 a84:	03c9d793          	srli	a5,s3,0x3c
 a88:	97de                	add	a5,a5,s7
 a8a:	0007c583          	lbu	a1,0(a5)
 a8e:	8556                	mv	a0,s5
 a90:	00000097          	auipc	ra,0x0
 a94:	e1c080e7          	jalr	-484(ra) # 8ac <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a98:	0992                	slli	s3,s3,0x4
 a9a:	397d                	addiw	s2,s2,-1
 a9c:	fe0914e3          	bnez	s2,a84 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 aa0:	8be2                	mv	s7,s8
      state = 0;
 aa2:	4981                	li	s3,0
 aa4:	6c02                	ld	s8,0(sp)
 aa6:	bf11                	j	9ba <vprintf+0x42>
        s = va_arg(ap, char*);
 aa8:	008b8993          	addi	s3,s7,8
 aac:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 ab0:	02090163          	beqz	s2,ad2 <vprintf+0x15a>
        while(*s != 0){
 ab4:	00094583          	lbu	a1,0(s2)
 ab8:	c9a5                	beqz	a1,b28 <vprintf+0x1b0>
          putc(fd, *s);
 aba:	8556                	mv	a0,s5
 abc:	00000097          	auipc	ra,0x0
 ac0:	df0080e7          	jalr	-528(ra) # 8ac <putc>
          s++;
 ac4:	0905                	addi	s2,s2,1
        while(*s != 0){
 ac6:	00094583          	lbu	a1,0(s2)
 aca:	f9e5                	bnez	a1,aba <vprintf+0x142>
        s = va_arg(ap, char*);
 acc:	8bce                	mv	s7,s3
      state = 0;
 ace:	4981                	li	s3,0
 ad0:	b5ed                	j	9ba <vprintf+0x42>
          s = "(null)";
 ad2:	00000917          	auipc	s2,0x0
 ad6:	30690913          	addi	s2,s2,774 # dd8 <malloc+0x1ae>
        while(*s != 0){
 ada:	02800593          	li	a1,40
 ade:	bff1                	j	aba <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 ae0:	008b8913          	addi	s2,s7,8
 ae4:	000bc583          	lbu	a1,0(s7)
 ae8:	8556                	mv	a0,s5
 aea:	00000097          	auipc	ra,0x0
 aee:	dc2080e7          	jalr	-574(ra) # 8ac <putc>
 af2:	8bca                	mv	s7,s2
      state = 0;
 af4:	4981                	li	s3,0
 af6:	b5d1                	j	9ba <vprintf+0x42>
        putc(fd, c);
 af8:	02500593          	li	a1,37
 afc:	8556                	mv	a0,s5
 afe:	00000097          	auipc	ra,0x0
 b02:	dae080e7          	jalr	-594(ra) # 8ac <putc>
      state = 0;
 b06:	4981                	li	s3,0
 b08:	bd4d                	j	9ba <vprintf+0x42>
        putc(fd, '%');
 b0a:	02500593          	li	a1,37
 b0e:	8556                	mv	a0,s5
 b10:	00000097          	auipc	ra,0x0
 b14:	d9c080e7          	jalr	-612(ra) # 8ac <putc>
        putc(fd, c);
 b18:	85ca                	mv	a1,s2
 b1a:	8556                	mv	a0,s5
 b1c:	00000097          	auipc	ra,0x0
 b20:	d90080e7          	jalr	-624(ra) # 8ac <putc>
      state = 0;
 b24:	4981                	li	s3,0
 b26:	bd51                	j	9ba <vprintf+0x42>
        s = va_arg(ap, char*);
 b28:	8bce                	mv	s7,s3
      state = 0;
 b2a:	4981                	li	s3,0
 b2c:	b579                	j	9ba <vprintf+0x42>
 b2e:	74e2                	ld	s1,56(sp)
 b30:	79a2                	ld	s3,40(sp)
 b32:	7a02                	ld	s4,32(sp)
 b34:	6ae2                	ld	s5,24(sp)
 b36:	6b42                	ld	s6,16(sp)
 b38:	6ba2                	ld	s7,8(sp)
    }
  }
}
 b3a:	60a6                	ld	ra,72(sp)
 b3c:	6406                	ld	s0,64(sp)
 b3e:	7942                	ld	s2,48(sp)
 b40:	6161                	addi	sp,sp,80
 b42:	8082                	ret

0000000000000b44 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b44:	715d                	addi	sp,sp,-80
 b46:	ec06                	sd	ra,24(sp)
 b48:	e822                	sd	s0,16(sp)
 b4a:	1000                	addi	s0,sp,32
 b4c:	e010                	sd	a2,0(s0)
 b4e:	e414                	sd	a3,8(s0)
 b50:	e818                	sd	a4,16(s0)
 b52:	ec1c                	sd	a5,24(s0)
 b54:	03043023          	sd	a6,32(s0)
 b58:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b5c:	8622                	mv	a2,s0
 b5e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b62:	00000097          	auipc	ra,0x0
 b66:	e16080e7          	jalr	-490(ra) # 978 <vprintf>
}
 b6a:	60e2                	ld	ra,24(sp)
 b6c:	6442                	ld	s0,16(sp)
 b6e:	6161                	addi	sp,sp,80
 b70:	8082                	ret

0000000000000b72 <printf>:

void
printf(const char *fmt, ...)
{
 b72:	711d                	addi	sp,sp,-96
 b74:	ec06                	sd	ra,24(sp)
 b76:	e822                	sd	s0,16(sp)
 b78:	1000                	addi	s0,sp,32
 b7a:	e40c                	sd	a1,8(s0)
 b7c:	e810                	sd	a2,16(s0)
 b7e:	ec14                	sd	a3,24(s0)
 b80:	f018                	sd	a4,32(s0)
 b82:	f41c                	sd	a5,40(s0)
 b84:	03043823          	sd	a6,48(s0)
 b88:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b8c:	00840613          	addi	a2,s0,8
 b90:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b94:	85aa                	mv	a1,a0
 b96:	4505                	li	a0,1
 b98:	00000097          	auipc	ra,0x0
 b9c:	de0080e7          	jalr	-544(ra) # 978 <vprintf>
}
 ba0:	60e2                	ld	ra,24(sp)
 ba2:	6442                	ld	s0,16(sp)
 ba4:	6125                	addi	sp,sp,96
 ba6:	8082                	ret

0000000000000ba8 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 ba8:	1141                	addi	sp,sp,-16
 baa:	e422                	sd	s0,8(sp)
 bac:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 bae:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bb2:	00000797          	auipc	a5,0x0
 bb6:	7567b783          	ld	a5,1878(a5) # 1308 <freep>
 bba:	a02d                	j	be4 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 bbc:	4618                	lw	a4,8(a2)
 bbe:	9f2d                	addw	a4,a4,a1
 bc0:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 bc4:	6398                	ld	a4,0(a5)
 bc6:	6310                	ld	a2,0(a4)
 bc8:	a83d                	j	c06 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 bca:	ff852703          	lw	a4,-8(a0)
 bce:	9f31                	addw	a4,a4,a2
 bd0:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 bd2:	ff053683          	ld	a3,-16(a0)
 bd6:	a091                	j	c1a <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bd8:	6398                	ld	a4,0(a5)
 bda:	00e7e463          	bltu	a5,a4,be2 <free+0x3a>
 bde:	00e6ea63          	bltu	a3,a4,bf2 <free+0x4a>
{
 be2:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 be4:	fed7fae3          	bgeu	a5,a3,bd8 <free+0x30>
 be8:	6398                	ld	a4,0(a5)
 bea:	00e6e463          	bltu	a3,a4,bf2 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bee:	fee7eae3          	bltu	a5,a4,be2 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 bf2:	ff852583          	lw	a1,-8(a0)
 bf6:	6390                	ld	a2,0(a5)
 bf8:	02059813          	slli	a6,a1,0x20
 bfc:	01c85713          	srli	a4,a6,0x1c
 c00:	9736                	add	a4,a4,a3
 c02:	fae60de3          	beq	a2,a4,bbc <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 c06:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 c0a:	4790                	lw	a2,8(a5)
 c0c:	02061593          	slli	a1,a2,0x20
 c10:	01c5d713          	srli	a4,a1,0x1c
 c14:	973e                	add	a4,a4,a5
 c16:	fae68ae3          	beq	a3,a4,bca <free+0x22>
    p->s.ptr = bp->s.ptr;
 c1a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c1c:	00000717          	auipc	a4,0x0
 c20:	6ef73623          	sd	a5,1772(a4) # 1308 <freep>
}
 c24:	6422                	ld	s0,8(sp)
 c26:	0141                	addi	sp,sp,16
 c28:	8082                	ret

0000000000000c2a <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 c2a:	7139                	addi	sp,sp,-64
 c2c:	fc06                	sd	ra,56(sp)
 c2e:	f822                	sd	s0,48(sp)
 c30:	f426                	sd	s1,40(sp)
 c32:	ec4e                	sd	s3,24(sp)
 c34:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 c36:	02051493          	slli	s1,a0,0x20
 c3a:	9081                	srli	s1,s1,0x20
 c3c:	04bd                	addi	s1,s1,15
 c3e:	8091                	srli	s1,s1,0x4
 c40:	0014899b          	addiw	s3,s1,1
 c44:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 c46:	00000517          	auipc	a0,0x0
 c4a:	6c253503          	ld	a0,1730(a0) # 1308 <freep>
 c4e:	c915                	beqz	a0,c82 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 c50:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 c52:	4798                	lw	a4,8(a5)
 c54:	08977f63          	bgeu	a4,s1,cf2 <malloc+0xc8>
 c58:	f04a                	sd	s2,32(sp)
 c5a:	e852                	sd	s4,16(sp)
 c5c:	e456                	sd	s5,8(sp)
 c5e:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 c60:	8a4e                	mv	s4,s3
 c62:	0009871b          	sext.w	a4,s3
 c66:	6685                	lui	a3,0x1
 c68:	00d77363          	bgeu	a4,a3,c6e <malloc+0x44>
 c6c:	6a05                	lui	s4,0x1
 c6e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c72:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 c76:	00000917          	auipc	s2,0x0
 c7a:	69290913          	addi	s2,s2,1682 # 1308 <freep>
  if(p == (char*)-1)
 c7e:	5afd                	li	s5,-1
 c80:	a099                	j	cc6 <malloc+0x9c>
 c82:	f04a                	sd	s2,32(sp)
 c84:	e852                	sd	s4,16(sp)
 c86:	e456                	sd	s5,8(sp)
 c88:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c8a:	00000717          	auipc	a4,0x0
 c8e:	67e70713          	addi	a4,a4,1662 # 1308 <freep>
 c92:	00000797          	auipc	a5,0x0
 c96:	67e78793          	addi	a5,a5,1662 # 1310 <base>
 c9a:	e31c                	sd	a5,0(a4)
 c9c:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 c9e:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 ca2:	bf7d                	j	c60 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 ca4:	6398                	ld	a4,0(a5)
 ca6:	e118                	sd	a4,0(a0)
 ca8:	a08d                	j	d0a <malloc+0xe0>
  hp->s.size = nu;
 caa:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 cae:	0541                	addi	a0,a0,16
 cb0:	00000097          	auipc	ra,0x0
 cb4:	ef8080e7          	jalr	-264(ra) # ba8 <free>
  return freep;
 cb8:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 cbc:	c13d                	beqz	a0,d22 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 cbe:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 cc0:	4798                	lw	a4,8(a5)
 cc2:	02977463          	bgeu	a4,s1,cea <malloc+0xc0>
    if(p == freep)
 cc6:	00093703          	ld	a4,0(s2)
 cca:	853e                	mv	a0,a5
 ccc:	fef719e3          	bne	a4,a5,cbe <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 cd0:	8552                	mv	a0,s4
 cd2:	00000097          	auipc	ra,0x0
 cd6:	b32080e7          	jalr	-1230(ra) # 804 <sbrk>
  if(p == (char*)-1)
 cda:	fd5518e3          	bne	a0,s5,caa <malloc+0x80>
        return 0;
 cde:	4501                	li	a0,0
 ce0:	7902                	ld	s2,32(sp)
 ce2:	6a42                	ld	s4,16(sp)
 ce4:	6aa2                	ld	s5,8(sp)
 ce6:	6b02                	ld	s6,0(sp)
 ce8:	a03d                	j	d16 <malloc+0xec>
 cea:	7902                	ld	s2,32(sp)
 cec:	6a42                	ld	s4,16(sp)
 cee:	6aa2                	ld	s5,8(sp)
 cf0:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 cf2:	fae489e3          	beq	s1,a4,ca4 <malloc+0x7a>
        p->s.size -= nunits;
 cf6:	4137073b          	subw	a4,a4,s3
 cfa:	c798                	sw	a4,8(a5)
        p += p->s.size;
 cfc:	02071693          	slli	a3,a4,0x20
 d00:	01c6d713          	srli	a4,a3,0x1c
 d04:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d06:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d0a:	00000717          	auipc	a4,0x0
 d0e:	5ea73f23          	sd	a0,1534(a4) # 1308 <freep>
      return (void*)(p + 1);
 d12:	01078513          	addi	a0,a5,16
  }
}
 d16:	70e2                	ld	ra,56(sp)
 d18:	7442                	ld	s0,48(sp)
 d1a:	74a2                	ld	s1,40(sp)
 d1c:	69e2                	ld	s3,24(sp)
 d1e:	6121                	addi	sp,sp,64
 d20:	8082                	ret
 d22:	7902                	ld	s2,32(sp)
 d24:	6a42                	ld	s4,16(sp)
 d26:	6aa2                	ld	s5,8(sp)
 d28:	6b02                	ld	s6,0(sp)
 d2a:	b7f5                	j	d16 <malloc+0xec>
