
xv6-user/testcases/_judger:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <simple_strcmp>:
    int finish_priority;
} priorities;

priorities mlfq_info[MAX_PROCESSES];

int simple_strcmp(const char* s1, const char* s2, int n) {
   0:	1141                	addi	sp,sp,-16
   2:	e422                	sd	s0,8(sp)
   4:	0800                	addi	s0,sp,16
    for (int i = 0; i < n; i++) {
   6:	02c05163          	blez	a2,28 <simple_strcmp+0x28>
   a:	87aa                	mv	a5,a0
   c:	9532                	add	a0,a0,a2
        if (s1[i] != s2[i]) return 1;
   e:	0007c703          	lbu	a4,0(a5)
  12:	0005c683          	lbu	a3,0(a1)
  16:	00e69b63          	bne	a3,a4,2c <simple_strcmp+0x2c>
        if (s1[i] == '\0') return 1;
  1a:	cf09                	beqz	a4,34 <simple_strcmp+0x34>
    for (int i = 0; i < n; i++) {
  1c:	0785                	addi	a5,a5,1
  1e:	0585                	addi	a1,a1,1
  20:	fea797e3          	bne	a5,a0,e <simple_strcmp+0xe>
    }
    return 0;
  24:	4501                	li	a0,0
  26:	a021                	j	2e <simple_strcmp+0x2e>
  28:	4501                	li	a0,0
  2a:	a011                	j	2e <simple_strcmp+0x2e>
        if (s1[i] != s2[i]) return 1;
  2c:	4505                	li	a0,1
}
  2e:	6422                	ld	s0,8(sp)
  30:	0141                	addi	sp,sp,16
  32:	8082                	ret
        if (s1[i] == '\0') return 1;
  34:	4505                	li	a0,1
  36:	bfe5                	j	2e <simple_strcmp+0x2e>

0000000000000038 <extract_id>:

int extract_id(const char* str, const int max_length) {
  38:	7139                	addi	sp,sp,-64
  3a:	fc06                	sd	ra,56(sp)
  3c:	f822                	sd	s0,48(sp)
  3e:	e852                	sd	s4,16(sp)
  40:	e456                	sd	s5,8(sp)
  42:	0080                	addi	s0,sp,64
  44:	8a2a                	mv	s4,a0
  46:	8aae                	mv	s5,a1
    const char* pattern = "Process ";
    int pattern_len = strlen(pattern);
  48:	00001517          	auipc	a0,0x1
  4c:	ec050513          	addi	a0,a0,-320 # f08 <malloc+0x108>
  50:	00000097          	auipc	ra,0x0
  54:	6b2080e7          	jalr	1714(ra) # 702 <strlen>
    
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
  58:	000a4783          	lbu	a5,0(s4)
  5c:	cbd1                	beqz	a5,f0 <extract_id+0xb8>
  5e:	ec4e                	sd	s3,24(sp)
  60:	0005099b          	sext.w	s3,a0
  64:	09505863          	blez	s5,f4 <extract_id+0xbc>
  68:	f426                	sd	s1,40(sp)
  6a:	f04a                	sd	s2,32(sp)
  6c:	e05a                	sd	s6,0(sp)
  6e:	84d2                	mv	s1,s4
  70:	4901                	li	s2,0
        if (simple_strcmp(&str[i], pattern, pattern_len) == 0) {
  72:	00001b17          	auipc	s6,0x1
  76:	e96b0b13          	addi	s6,s6,-362 # f08 <malloc+0x108>
  7a:	864e                	mv	a2,s3
  7c:	85da                	mv	a1,s6
  7e:	8526                	mv	a0,s1
  80:	00000097          	auipc	ra,0x0
  84:	f80080e7          	jalr	-128(ra) # 0 <simple_strcmp>
  88:	cd11                	beqz	a0,a4 <extract_id+0x6c>
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
  8a:	2905                	addiw	s2,s2,1
  8c:	0485                	addi	s1,s1,1
  8e:	0004c783          	lbu	a5,0(s1)
  92:	c7a5                	beqz	a5,fa <extract_id+0xc2>
  94:	ff2a93e3          	bne	s5,s2,7a <extract_id+0x42>
                id = id * 10 + (num_start[j] - '0');
            }
            return id;
        }
    }
    return -1;
  98:	557d                	li	a0,-1
  9a:	74a2                	ld	s1,40(sp)
  9c:	7902                	ld	s2,32(sp)
  9e:	69e2                	ld	s3,24(sp)
  a0:	6b02                	ld	s6,0(sp)
  a2:	a08d                	j	104 <extract_id+0xcc>
            const char* num_start = &str[i + pattern_len];
  a4:	012989bb          	addw	s3,s3,s2
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
  a8:	013a07b3          	add	a5,s4,s3
  ac:	0007c703          	lbu	a4,0(a5)
  b0:	fd07079b          	addiw	a5,a4,-48
  b4:	0ff7f793          	zext.b	a5,a5
  b8:	46a5                	li	a3,9
  ba:	04f6eb63          	bltu	a3,a5,110 <extract_id+0xd8>
  be:	0985                	addi	s3,s3,1
  c0:	9a4e                	add	s4,s4,s3
                id = id * 10 + (num_start[j] - '0');
  c2:	0025179b          	slliw	a5,a0,0x2
  c6:	9fa9                	addw	a5,a5,a0
  c8:	0017979b          	slliw	a5,a5,0x1
  cc:	fd07071b          	addiw	a4,a4,-48
  d0:	00f7053b          	addw	a0,a4,a5
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
  d4:	000a4703          	lbu	a4,0(s4)
  d8:	0a05                	addi	s4,s4,1
  da:	fd07079b          	addiw	a5,a4,-48
  de:	0ff7f793          	zext.b	a5,a5
  e2:	fef6f0e3          	bgeu	a3,a5,c2 <extract_id+0x8a>
  e6:	74a2                	ld	s1,40(sp)
  e8:	7902                	ld	s2,32(sp)
  ea:	69e2                	ld	s3,24(sp)
  ec:	6b02                	ld	s6,0(sp)
  ee:	a819                	j	104 <extract_id+0xcc>
    return -1;
  f0:	557d                	li	a0,-1
  f2:	a809                	j	104 <extract_id+0xcc>
  f4:	557d                	li	a0,-1
  f6:	69e2                	ld	s3,24(sp)
  f8:	a031                	j	104 <extract_id+0xcc>
  fa:	557d                	li	a0,-1
  fc:	74a2                	ld	s1,40(sp)
  fe:	7902                	ld	s2,32(sp)
 100:	69e2                	ld	s3,24(sp)
 102:	6b02                	ld	s6,0(sp)
}
 104:	70e2                	ld	ra,56(sp)
 106:	7442                	ld	s0,48(sp)
 108:	6a42                	ld	s4,16(sp)
 10a:	6aa2                	ld	s5,8(sp)
 10c:	6121                	addi	sp,sp,64
 10e:	8082                	ret
 110:	74a2                	ld	s1,40(sp)
 112:	7902                	ld	s2,32(sp)
 114:	69e2                	ld	s3,24(sp)
 116:	6b02                	ld	s6,0(sp)
 118:	b7f5                	j	104 <extract_id+0xcc>

000000000000011a <extract_origin_priority>:

int extract_origin_priority(const char* str, const int max_length) {
 11a:	7139                	addi	sp,sp,-64
 11c:	fc06                	sd	ra,56(sp)
 11e:	f822                	sd	s0,48(sp)
 120:	e852                	sd	s4,16(sp)
 122:	e456                	sd	s5,8(sp)
 124:	0080                	addi	s0,sp,64
 126:	8a2a                	mv	s4,a0
 128:	8aae                	mv	s5,a1
    const char* pattern = "initial priority ";
    int pattern_len = strlen(pattern);
 12a:	00001517          	auipc	a0,0x1
 12e:	dee50513          	addi	a0,a0,-530 # f18 <malloc+0x118>
 132:	00000097          	auipc	ra,0x0
 136:	5d0080e7          	jalr	1488(ra) # 702 <strlen>
    
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
 13a:	000a4783          	lbu	a5,0(s4)
 13e:	cbd1                	beqz	a5,1d2 <extract_origin_priority+0xb8>
 140:	ec4e                	sd	s3,24(sp)
 142:	0005099b          	sext.w	s3,a0
 146:	09505863          	blez	s5,1d6 <extract_origin_priority+0xbc>
 14a:	f426                	sd	s1,40(sp)
 14c:	f04a                	sd	s2,32(sp)
 14e:	e05a                	sd	s6,0(sp)
 150:	84d2                	mv	s1,s4
 152:	4901                	li	s2,0
        if (simple_strcmp(&str[i], pattern, pattern_len) == 0) {
 154:	00001b17          	auipc	s6,0x1
 158:	dc4b0b13          	addi	s6,s6,-572 # f18 <malloc+0x118>
 15c:	864e                	mv	a2,s3
 15e:	85da                	mv	a1,s6
 160:	8526                	mv	a0,s1
 162:	00000097          	auipc	ra,0x0
 166:	e9e080e7          	jalr	-354(ra) # 0 <simple_strcmp>
 16a:	cd11                	beqz	a0,186 <extract_origin_priority+0x6c>
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
 16c:	2905                	addiw	s2,s2,1
 16e:	0485                	addi	s1,s1,1
 170:	0004c783          	lbu	a5,0(s1)
 174:	c7a5                	beqz	a5,1dc <extract_origin_priority+0xc2>
 176:	ff2a93e3          	bne	s5,s2,15c <extract_origin_priority+0x42>
                id = id * 10 + (num_start[j] - '0');
            }
            return id;
        }
    }
    return -1;
 17a:	557d                	li	a0,-1
 17c:	74a2                	ld	s1,40(sp)
 17e:	7902                	ld	s2,32(sp)
 180:	69e2                	ld	s3,24(sp)
 182:	6b02                	ld	s6,0(sp)
 184:	a08d                	j	1e6 <extract_origin_priority+0xcc>
            const char* num_start = &str[i + pattern_len];
 186:	012989bb          	addw	s3,s3,s2
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
 18a:	013a07b3          	add	a5,s4,s3
 18e:	0007c703          	lbu	a4,0(a5)
 192:	fd07079b          	addiw	a5,a4,-48
 196:	0ff7f793          	zext.b	a5,a5
 19a:	46a5                	li	a3,9
 19c:	04f6eb63          	bltu	a3,a5,1f2 <extract_origin_priority+0xd8>
 1a0:	0985                	addi	s3,s3,1
 1a2:	9a4e                	add	s4,s4,s3
                id = id * 10 + (num_start[j] - '0');
 1a4:	0025179b          	slliw	a5,a0,0x2
 1a8:	9fa9                	addw	a5,a5,a0
 1aa:	0017979b          	slliw	a5,a5,0x1
 1ae:	fd07071b          	addiw	a4,a4,-48
 1b2:	00f7053b          	addw	a0,a4,a5
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
 1b6:	000a4703          	lbu	a4,0(s4)
 1ba:	0a05                	addi	s4,s4,1
 1bc:	fd07079b          	addiw	a5,a4,-48
 1c0:	0ff7f793          	zext.b	a5,a5
 1c4:	fef6f0e3          	bgeu	a3,a5,1a4 <extract_origin_priority+0x8a>
 1c8:	74a2                	ld	s1,40(sp)
 1ca:	7902                	ld	s2,32(sp)
 1cc:	69e2                	ld	s3,24(sp)
 1ce:	6b02                	ld	s6,0(sp)
 1d0:	a819                	j	1e6 <extract_origin_priority+0xcc>
    return -1;
 1d2:	557d                	li	a0,-1
 1d4:	a809                	j	1e6 <extract_origin_priority+0xcc>
 1d6:	557d                	li	a0,-1
 1d8:	69e2                	ld	s3,24(sp)
 1da:	a031                	j	1e6 <extract_origin_priority+0xcc>
 1dc:	557d                	li	a0,-1
 1de:	74a2                	ld	s1,40(sp)
 1e0:	7902                	ld	s2,32(sp)
 1e2:	69e2                	ld	s3,24(sp)
 1e4:	6b02                	ld	s6,0(sp)
}
 1e6:	70e2                	ld	ra,56(sp)
 1e8:	7442                	ld	s0,48(sp)
 1ea:	6a42                	ld	s4,16(sp)
 1ec:	6aa2                	ld	s5,8(sp)
 1ee:	6121                	addi	sp,sp,64
 1f0:	8082                	ret
 1f2:	74a2                	ld	s1,40(sp)
 1f4:	7902                	ld	s2,32(sp)
 1f6:	69e2                	ld	s3,24(sp)
 1f8:	6b02                	ld	s6,0(sp)
 1fa:	b7f5                	j	1e6 <extract_origin_priority+0xcc>

00000000000001fc <extract_final_priority>:

int extract_final_priority(const char* str, const int max_length) {
 1fc:	7139                	addi	sp,sp,-64
 1fe:	fc06                	sd	ra,56(sp)
 200:	f822                	sd	s0,48(sp)
 202:	e852                	sd	s4,16(sp)
 204:	e456                	sd	s5,8(sp)
 206:	0080                	addi	s0,sp,64
 208:	8a2a                	mv	s4,a0
 20a:	8aae                	mv	s5,a1
    const char* pattern = "final priority ";
    int pattern_len = strlen(pattern);
 20c:	00001517          	auipc	a0,0x1
 210:	d2450513          	addi	a0,a0,-732 # f30 <malloc+0x130>
 214:	00000097          	auipc	ra,0x0
 218:	4ee080e7          	jalr	1262(ra) # 702 <strlen>
    
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
 21c:	000a4783          	lbu	a5,0(s4)
 220:	cbd1                	beqz	a5,2b4 <extract_final_priority+0xb8>
 222:	ec4e                	sd	s3,24(sp)
 224:	0005099b          	sext.w	s3,a0
 228:	09505863          	blez	s5,2b8 <extract_final_priority+0xbc>
 22c:	f426                	sd	s1,40(sp)
 22e:	f04a                	sd	s2,32(sp)
 230:	e05a                	sd	s6,0(sp)
 232:	84d2                	mv	s1,s4
 234:	4901                	li	s2,0
        if (simple_strcmp(&str[i], pattern, pattern_len) == 0) {
 236:	00001b17          	auipc	s6,0x1
 23a:	cfab0b13          	addi	s6,s6,-774 # f30 <malloc+0x130>
 23e:	864e                	mv	a2,s3
 240:	85da                	mv	a1,s6
 242:	8526                	mv	a0,s1
 244:	00000097          	auipc	ra,0x0
 248:	dbc080e7          	jalr	-580(ra) # 0 <simple_strcmp>
 24c:	cd11                	beqz	a0,268 <extract_final_priority+0x6c>
    for (int i = 0; str[i] != '\0' && i < max_length; i++) {
 24e:	2905                	addiw	s2,s2,1
 250:	0485                	addi	s1,s1,1
 252:	0004c783          	lbu	a5,0(s1)
 256:	c7a5                	beqz	a5,2be <extract_final_priority+0xc2>
 258:	ff2a93e3          	bne	s5,s2,23e <extract_final_priority+0x42>
                id = id * 10 + (num_start[j] - '0');
            }
            return id;
        }
    }
    return -1;
 25c:	557d                	li	a0,-1
 25e:	74a2                	ld	s1,40(sp)
 260:	7902                	ld	s2,32(sp)
 262:	69e2                	ld	s3,24(sp)
 264:	6b02                	ld	s6,0(sp)
 266:	a08d                	j	2c8 <extract_final_priority+0xcc>
            const char* num_start = &str[i + pattern_len];
 268:	012989bb          	addw	s3,s3,s2
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
 26c:	013a07b3          	add	a5,s4,s3
 270:	0007c703          	lbu	a4,0(a5)
 274:	fd07079b          	addiw	a5,a4,-48
 278:	0ff7f793          	zext.b	a5,a5
 27c:	46a5                	li	a3,9
 27e:	04f6eb63          	bltu	a3,a5,2d4 <extract_final_priority+0xd8>
 282:	0985                	addi	s3,s3,1
 284:	9a4e                	add	s4,s4,s3
                id = id * 10 + (num_start[j] - '0');
 286:	0025179b          	slliw	a5,a0,0x2
 28a:	9fa9                	addw	a5,a5,a0
 28c:	0017979b          	slliw	a5,a5,0x1
 290:	fd07071b          	addiw	a4,a4,-48
 294:	00f7053b          	addw	a0,a4,a5
            for (int j = 0; num_start[j] >= '0' && num_start[j] <= '9'; j++) {
 298:	000a4703          	lbu	a4,0(s4)
 29c:	0a05                	addi	s4,s4,1
 29e:	fd07079b          	addiw	a5,a4,-48
 2a2:	0ff7f793          	zext.b	a5,a5
 2a6:	fef6f0e3          	bgeu	a3,a5,286 <extract_final_priority+0x8a>
 2aa:	74a2                	ld	s1,40(sp)
 2ac:	7902                	ld	s2,32(sp)
 2ae:	69e2                	ld	s3,24(sp)
 2b0:	6b02                	ld	s6,0(sp)
 2b2:	a819                	j	2c8 <extract_final_priority+0xcc>
    return -1;
 2b4:	557d                	li	a0,-1
 2b6:	a809                	j	2c8 <extract_final_priority+0xcc>
 2b8:	557d                	li	a0,-1
 2ba:	69e2                	ld	s3,24(sp)
 2bc:	a031                	j	2c8 <extract_final_priority+0xcc>
 2be:	557d                	li	a0,-1
 2c0:	74a2                	ld	s1,40(sp)
 2c2:	7902                	ld	s2,32(sp)
 2c4:	69e2                	ld	s3,24(sp)
 2c6:	6b02                	ld	s6,0(sp)
}
 2c8:	70e2                	ld	ra,56(sp)
 2ca:	7442                	ld	s0,48(sp)
 2cc:	6a42                	ld	s4,16(sp)
 2ce:	6aa2                	ld	s5,8(sp)
 2d0:	6121                	addi	sp,sp,64
 2d2:	8082                	ret
 2d4:	74a2                	ld	s1,40(sp)
 2d6:	7902                	ld	s2,32(sp)
 2d8:	69e2                	ld	s3,24(sp)
 2da:	6b02                	ld	s6,0(sp)
 2dc:	b7f5                	j	2c8 <extract_final_priority+0xcc>

00000000000002de <check_completion_order>:

int check_completion_order(const char* prefix, const char* output, const int* expected_order, int order_length) {
 2de:	7175                	addi	sp,sp,-144
 2e0:	e506                	sd	ra,136(sp)
 2e2:	e122                	sd	s0,128(sp)
 2e4:	f8ca                	sd	s2,112(sp)
 2e6:	ecd6                	sd	s5,88(sp)
 2e8:	e8da                	sd	s6,80(sp)
 2ea:	e4de                	sd	s7,72(sp)
 2ec:	e0e2                	sd	s8,64(sp)
 2ee:	0900                	addi	s0,sp,144
 2f0:	8aaa                	mv	s5,a0
 2f2:	892e                	mv	s2,a1
 2f4:	8b32                	mv	s6,a2
 2f6:	8c36                	mv	s8,a3
    int ids[MAX_PROCESSES];
    int count = 0;
    const char* pattern = prefix;
    int prefix_len = strlen(prefix);
 2f8:	00000097          	auipc	ra,0x0
 2fc:	40a080e7          	jalr	1034(ra) # 702 <strlen>
    
    for (int i = 0; output[i] != '\0'; i++) {
 300:	00094783          	lbu	a5,0(s2)
 304:	cbf5                	beqz	a5,3f8 <check_completion_order+0x11a>
 306:	fca6                	sd	s1,120(sp)
 308:	f4ce                	sd	s3,104(sp)
 30a:	f0d2                	sd	s4,96(sp)
 30c:	fc66                	sd	s9,56(sp)
 30e:	f86a                	sd	s10,48(sp)
 310:	f46e                	sd	s11,40(sp)
 312:	00050a1b          	sext.w	s4,a0
    int count = 0;
 316:	4b81                	li	s7,0
        if (simple_strcmp(&output[i], pattern, prefix_len) == 0) {
            const char* completed_ptr = &output[i];
            while (*completed_ptr != '\0') {
                if (simple_strcmp(completed_ptr, "completed", strlen("completed")) == 0) {
 318:	00001997          	auipc	s3,0x1
 31c:	c2898993          	addi	s3,s3,-984 # f40 <malloc+0x140>
                    int initial_prio = extract_origin_priority(&output[i], len);
                    int final_prio = extract_final_priority(&output[i], len);
                    if (id >= 0 && count <= MAX_PROCESSES) {
                        ids[count] = id;
                    }
                    if (initial_prio != -1 && final_prio != -1) {
 320:	5cfd                	li	s9,-1
 322:	a89d                	j	398 <check_completion_order+0xba>
                    int len = completed_ptr - &output[i];
 324:	412484bb          	subw	s1,s1,s2
                    int id = extract_id(&output[i], len);
 328:	85a6                	mv	a1,s1
 32a:	854a                	mv	a0,s2
 32c:	00000097          	auipc	ra,0x0
 330:	d0c080e7          	jalr	-756(ra) # 38 <extract_id>
 334:	8d2a                	mv	s10,a0
                    int initial_prio = extract_origin_priority(&output[i], len);
 336:	85a6                	mv	a1,s1
 338:	854a                	mv	a0,s2
 33a:	00000097          	auipc	ra,0x0
 33e:	de0080e7          	jalr	-544(ra) # 11a <extract_origin_priority>
 342:	8daa                	mv	s11,a0
                    int final_prio = extract_final_priority(&output[i], len);
 344:	85a6                	mv	a1,s1
 346:	854a                	mv	a0,s2
 348:	00000097          	auipc	ra,0x0
 34c:	eb4080e7          	jalr	-332(ra) # 1fc <extract_final_priority>
                    if (id >= 0 && count <= MAX_PROCESSES) {
 350:	000d4c63          	bltz	s10,368 <check_completion_order+0x8a>
 354:	4795                	li	a5,5
 356:	0177c963          	blt	a5,s7,368 <check_completion_order+0x8a>
                        ids[count] = id;
 35a:	002b9793          	slli	a5,s7,0x2
 35e:	f9078793          	addi	a5,a5,-112
 362:	97a2                	add	a5,a5,s0
 364:	ffa7a423          	sw	s10,-24(a5)
                    if (initial_prio != -1 && final_prio != -1) {
 368:	039d8363          	beq	s11,s9,38e <check_completion_order+0xb0>
 36c:	57fd                	li	a5,-1
 36e:	02f50063          	beq	a0,a5,38e <check_completion_order+0xb0>
                        mlfq_info[count].id = id;
 372:	001b9713          	slli	a4,s7,0x1
 376:	975e                	add	a4,a4,s7
 378:	070a                	slli	a4,a4,0x2
 37a:	00001797          	auipc	a5,0x1
 37e:	5ae78793          	addi	a5,a5,1454 # 1928 <mlfq_info>
 382:	97ba                	add	a5,a5,a4
 384:	01a7a023          	sw	s10,0(a5)
                        mlfq_info[count].origin_priority = initial_prio;
 388:	01b7a223          	sw	s11,4(a5)
                        mlfq_info[count].finish_priority = final_prio;
 38c:	c788                	sw	a0,8(a5)
                    }
                    count++;
 38e:	2b85                	addiw	s7,s7,1
    for (int i = 0; output[i] != '\0'; i++) {
 390:	0905                	addi	s2,s2,1
 392:	00094783          	lbu	a5,0(s2)
 396:	c3a1                	beqz	a5,3d6 <check_completion_order+0xf8>
        if (simple_strcmp(&output[i], pattern, prefix_len) == 0) {
 398:	8652                	mv	a2,s4
 39a:	85d6                	mv	a1,s5
 39c:	854a                	mv	a0,s2
 39e:	00000097          	auipc	ra,0x0
 3a2:	c62080e7          	jalr	-926(ra) # 0 <simple_strcmp>
 3a6:	f56d                	bnez	a0,390 <check_completion_order+0xb2>
            while (*completed_ptr != '\0') {
 3a8:	00094783          	lbu	a5,0(s2)
 3ac:	d3f5                	beqz	a5,390 <check_completion_order+0xb2>
            const char* completed_ptr = &output[i];
 3ae:	84ca                	mv	s1,s2
                if (simple_strcmp(completed_ptr, "completed", strlen("completed")) == 0) {
 3b0:	854e                	mv	a0,s3
 3b2:	00000097          	auipc	ra,0x0
 3b6:	350080e7          	jalr	848(ra) # 702 <strlen>
 3ba:	0005061b          	sext.w	a2,a0
 3be:	85ce                	mv	a1,s3
 3c0:	8526                	mv	a0,s1
 3c2:	00000097          	auipc	ra,0x0
 3c6:	c3e080e7          	jalr	-962(ra) # 0 <simple_strcmp>
 3ca:	dd29                	beqz	a0,324 <check_completion_order+0x46>
                    break;
                }
                completed_ptr++;
 3cc:	0485                	addi	s1,s1,1
            while (*completed_ptr != '\0') {
 3ce:	0004c783          	lbu	a5,0(s1)
 3d2:	fff9                	bnez	a5,3b0 <check_completion_order+0xd2>
 3d4:	bf75                	j	390 <check_completion_order+0xb2>
 3d6:	74e6                	ld	s1,120(sp)
 3d8:	79a6                	ld	s3,104(sp)
 3da:	7a06                	ld	s4,96(sp)
 3dc:	7ce2                	ld	s9,56(sp)
 3de:	7d42                	ld	s10,48(sp)
 3e0:	7da2                	ld	s11,40(sp)
            }
        }
    }

    if (count != order_length) {
        return 0;
 3e2:	4501                	li	a0,0
    if (count != order_length) {
 3e4:	037c1863          	bne	s8,s7,414 <check_completion_order+0x136>
    }

    for (int i = 0; i < order_length; i++) {
 3e8:	03805f63          	blez	s8,426 <check_completion_order+0x148>
 3ec:	87da                	mv	a5,s6
 3ee:	f7840713          	addi	a4,s0,-136
 3f2:	0c0a                	slli	s8,s8,0x2
 3f4:	9b62                	add	s6,s6,s8
 3f6:	a039                	j	404 <check_completion_order+0x126>
    int count = 0;
 3f8:	4b81                	li	s7,0
 3fa:	b7e5                	j	3e2 <check_completion_order+0x104>
    for (int i = 0; i < order_length; i++) {
 3fc:	0791                	addi	a5,a5,4
 3fe:	0711                	addi	a4,a4,4
 400:	01678963          	beq	a5,s6,412 <check_completion_order+0x134>
        if (expected_order[i] !=0 && ids[i] != expected_order[i]) {
 404:	4394                	lw	a3,0(a5)
 406:	dafd                	beqz	a3,3fc <check_completion_order+0x11e>
 408:	4310                	lw	a2,0(a4)
 40a:	fed609e3          	beq	a2,a3,3fc <check_completion_order+0x11e>
            return 0;
 40e:	4501                	li	a0,0
 410:	a011                	j	414 <check_completion_order+0x136>
        }
    }
    
    return 1;
 412:	4505                	li	a0,1
}
 414:	60aa                	ld	ra,136(sp)
 416:	640a                	ld	s0,128(sp)
 418:	7946                	ld	s2,112(sp)
 41a:	6ae6                	ld	s5,88(sp)
 41c:	6b46                	ld	s6,80(sp)
 41e:	6ba6                	ld	s7,72(sp)
 420:	6c06                	ld	s8,64(sp)
 422:	6149                	addi	sp,sp,144
 424:	8082                	ret
    return 1;
 426:	4505                	li	a0,1
 428:	b7f5                	j	414 <check_completion_order+0x136>

000000000000042a <test_mlfq_priority_change>:

int test_mlfq_priority_change() {
 42a:	715d                	addi	sp,sp,-80
 42c:	e486                	sd	ra,72(sp)
 42e:	e0a2                	sd	s0,64(sp)
 430:	fc26                	sd	s1,56(sp)
 432:	f84a                	sd	s2,48(sp)
 434:	f44e                	sd	s3,40(sp)
 436:	f052                	sd	s4,32(sp)
 438:	ec56                	sd	s5,24(sp)
 43a:	e85a                	sd	s6,16(sp)
 43c:	e45e                	sd	s7,8(sp)
 43e:	0880                	addi	s0,sp,80
    for (int i = 0; i < MAX_PROCESSES; i++) {
 440:	00001497          	auipc	s1,0x1
 444:	4e848493          	addi	s1,s1,1256 # 1928 <mlfq_info>
 448:	00001a17          	auipc	s4,0x1
 44c:	51ca0a13          	addi	s4,s4,1308 # 1964 <mlfq_info+0x3c>
        priorities res = mlfq_info[i];
        if (res.id <= 0 || res.id > MAX_PROCESSES) {
 450:	4911                	li	s2,4
            return 0;
        }
        if (res.origin_priority < 0 || res.finish_priority < 0) {
            return 0;
        }
        switch (res.id) {
 452:	498d                	li	s3,3
            case 3:
                if (res.finish_priority <= res.origin_priority) {
                    printf("FAILED: CPU-intensive process %d should have a lower priority than origin priority, but got origin prio %d, finish prio %d\n", res.id, res.origin_priority, res.finish_priority);
                    return 0;
                }
                printf("CPU-intensive process %d have a lower priority from %d to %d\n", res.id, res.origin_priority, res.finish_priority);
 454:	00001b97          	auipc	s7,0x1
 458:	b7cb8b93          	addi	s7,s7,-1156 # fd0 <malloc+0x1d0>
            case 4:
                if (res.finish_priority >= res.origin_priority) {
                    printf("FAILED: I/O-intensive process %d should have a higher priority than origin priority, but got origin prio %d, finish prio %d\n", res.id, res.origin_priority, res.finish_priority);
                    return 0;
                }
                printf("I/O-intensive process %d have a higher priority from %d to %d\n", res.id, res.origin_priority, res.finish_priority);
 45c:	00001b17          	auipc	s6,0x1
 460:	c34b0b13          	addi	s6,s6,-972 # 1090 <malloc+0x290>
        switch (res.id) {
 464:	4a85                	li	s5,1
 466:	a819                	j	47c <test_mlfq_priority_change+0x52>
                if (res.finish_priority <= res.origin_priority) {
 468:	02d65c63          	bge	a2,a3,4a0 <test_mlfq_priority_change+0x76>
                printf("CPU-intensive process %d have a lower priority from %d to %d\n", res.id, res.origin_priority, res.finish_priority);
 46c:	855e                	mv	a0,s7
 46e:	00001097          	auipc	ra,0x1
 472:	8da080e7          	jalr	-1830(ra) # d48 <printf>
    for (int i = 0; i < MAX_PROCESSES; i++) {
 476:	04b1                	addi	s1,s1,12
 478:	07448263          	beq	s1,s4,4dc <test_mlfq_priority_change+0xb2>
        priorities res = mlfq_info[i];
 47c:	408c                	lw	a1,0(s1)
 47e:	40d0                	lw	a2,4(s1)
 480:	4494                	lw	a3,8(s1)
        if (res.id <= 0 || res.id > MAX_PROCESSES) {
 482:	fff5879b          	addiw	a5,a1,-1
 486:	06f96763          	bltu	s2,a5,4f4 <test_mlfq_priority_change+0xca>
        if (res.origin_priority < 0 || res.finish_priority < 0) {
 48a:	00d667b3          	or	a5,a2,a3
 48e:	0607c563          	bltz	a5,4f8 <test_mlfq_priority_change+0xce>
        switch (res.id) {
 492:	fd358be3          	beq	a1,s3,468 <test_mlfq_priority_change+0x3e>
 496:	01258f63          	beq	a1,s2,4b4 <test_mlfq_priority_change+0x8a>
 49a:	fd559ee3          	bne	a1,s5,476 <test_mlfq_priority_change+0x4c>
 49e:	b7e9                	j	468 <test_mlfq_priority_change+0x3e>
                    printf("FAILED: CPU-intensive process %d should have a lower priority than origin priority, but got origin prio %d, finish prio %d\n", res.id, res.origin_priority, res.finish_priority);
 4a0:	00001517          	auipc	a0,0x1
 4a4:	ab050513          	addi	a0,a0,-1360 # f50 <malloc+0x150>
 4a8:	00001097          	auipc	ra,0x1
 4ac:	8a0080e7          	jalr	-1888(ra) # d48 <printf>
                    return 0;
 4b0:	4501                	li	a0,0
 4b2:	a035                	j	4de <test_mlfq_priority_change+0xb4>
                if (res.finish_priority >= res.origin_priority) {
 4b4:	00c6d963          	bge	a3,a2,4c6 <test_mlfq_priority_change+0x9c>
                printf("I/O-intensive process %d have a higher priority from %d to %d\n", res.id, res.origin_priority, res.finish_priority);
 4b8:	85ca                	mv	a1,s2
 4ba:	855a                	mv	a0,s6
 4bc:	00001097          	auipc	ra,0x1
 4c0:	88c080e7          	jalr	-1908(ra) # d48 <printf>
                break;
 4c4:	bf4d                	j	476 <test_mlfq_priority_change+0x4c>
                    printf("FAILED: I/O-intensive process %d should have a higher priority than origin priority, but got origin prio %d, finish prio %d\n", res.id, res.origin_priority, res.finish_priority);
 4c6:	4591                	li	a1,4
 4c8:	00001517          	auipc	a0,0x1
 4cc:	b4850513          	addi	a0,a0,-1208 # 1010 <malloc+0x210>
 4d0:	00001097          	auipc	ra,0x1
 4d4:	878080e7          	jalr	-1928(ra) # d48 <printf>
                    return 0;
 4d8:	4501                	li	a0,0
 4da:	a011                	j	4de <test_mlfq_priority_change+0xb4>
            case 2:
            case 5:
                break;
        }
    }
    return 1;
 4dc:	4505                	li	a0,1
}
 4de:	60a6                	ld	ra,72(sp)
 4e0:	6406                	ld	s0,64(sp)
 4e2:	74e2                	ld	s1,56(sp)
 4e4:	7942                	ld	s2,48(sp)
 4e6:	79a2                	ld	s3,40(sp)
 4e8:	7a02                	ld	s4,32(sp)
 4ea:	6ae2                	ld	s5,24(sp)
 4ec:	6b42                	ld	s6,16(sp)
 4ee:	6ba2                	ld	s7,8(sp)
 4f0:	6161                	addi	sp,sp,80
 4f2:	8082                	ret
 4f4:	4501                	li	a0,0
 4f6:	b7e5                	j	4de <test_mlfq_priority_change+0xb4>
 4f8:	4501                	li	a0,0
 4fa:	b7d5                	j	4de <test_mlfq_priority_change+0xb4>

00000000000004fc <main>:

int main(int argc, char* argv[]) {
 4fc:	715d                	addi	sp,sp,-80
 4fe:	e486                	sd	ra,72(sp)
 500:	e0a2                	sd	s0,64(sp)
 502:	fc26                	sd	s1,56(sp)
 504:	f84a                	sd	s2,48(sp)
 506:	f44e                	sd	s3,40(sp)
 508:	f052                	sd	s4,32(sp)
 50a:	ec56                	sd	s5,24(sp)
 50c:	e85a                	sd	s6,16(sp)
 50e:	e45e                	sd	s7,8(sp)
 510:	e062                	sd	s8,0(sp)
 512:	0880                	addi	s0,sp,80
 514:	84aa                	mv	s1,a0
 516:	892e                	mv	s2,a1
    printf("Judger: Starting evaluation\n");
 518:	00001517          	auipc	a0,0x1
 51c:	bb850513          	addi	a0,a0,-1096 # 10d0 <malloc+0x2d0>
 520:	00001097          	auipc	ra,0x1
 524:	828080e7          	jalr	-2008(ra) # d48 <printf>
    int score = 0;
    
    if (argc == 3) {
 528:	478d                	li	a5,3
 52a:	02f48963          	beq	s1,a5,55c <main+0x60>
            }     
        } else {
            printf("Test%s FAILED\n", program_name);
        }
    } else {
        printf("Error: Not matched arguments\n");
 52e:	00001517          	auipc	a0,0x1
 532:	c6250513          	addi	a0,a0,-926 # 1190 <malloc+0x390>
 536:	00001097          	auipc	ra,0x1
 53a:	812080e7          	jalr	-2030(ra) # d48 <printf>
    int score = 0;
 53e:	4481                	li	s1,0
    }
    
    printf("SCORE: %d\n", score);
 540:	85a6                	mv	a1,s1
 542:	00001517          	auipc	a0,0x1
 546:	c6e50513          	addi	a0,a0,-914 # 11b0 <malloc+0x3b0>
 54a:	00000097          	auipc	ra,0x0
 54e:	7fe080e7          	jalr	2046(ra) # d48 <printf>
    exit(0);
 552:	4501                	li	a0,0
 554:	00000097          	auipc	ra,0x0
 558:	3f2080e7          	jalr	1010(ra) # 946 <exit>
        char* program_name = argv[1];
 55c:	00893a83          	ld	s5,8(s2)
        char* output = argv[2];
 560:	01093b83          	ld	s7,16(s2)
        printf("Test%s output:\n%s\n", program_name, output);
 564:	865e                	mv	a2,s7
 566:	85d6                	mv	a1,s5
 568:	00001517          	auipc	a0,0x1
 56c:	b8850513          	addi	a0,a0,-1144 # 10f0 <malloc+0x2f0>
 570:	00000097          	auipc	ra,0x0
 574:	7d8080e7          	jalr	2008(ra) # d48 <printf>
        switch (program_name[0]) {
 578:	000ac983          	lbu	s3,0(s5)
 57c:	03200793          	li	a5,50
 580:	0af98963          	beq	s3,a5,632 <main+0x136>
 584:	03300793          	li	a5,51
 588:	0af98863          	beq	s3,a5,638 <main+0x13c>
 58c:	fcf98993          	addi	s3,s3,-49
 590:	013039b3          	snez	s3,s3
 594:	413009b3          	neg	s3,s3
        int need_check_priority_change = 0;
 598:	4c01                	li	s8,0
        printf("Expected order: ");
 59a:	00001517          	auipc	a0,0x1
 59e:	b6e50513          	addi	a0,a0,-1170 # 1108 <malloc+0x308>
 5a2:	00000097          	auipc	ra,0x0
 5a6:	7a6080e7          	jalr	1958(ra) # d48 <printf>
        for (int j = 0; j < MAX_PROCESSES; j++) {
 5aa:	47d1                	li	a5,20
 5ac:	02f987b3          	mul	a5,s3,a5
 5b0:	00001b17          	auipc	s6,0x1
 5b4:	310b0b13          	addi	s6,s6,784 # 18c0 <expected_order>
 5b8:	9b3e                	add	s6,s6,a5
 5ba:	895a                	mv	s2,s6
        printf("Expected order: ");
 5bc:	4495                	li	s1,5
            printf("%d ", expected_order[index][j]);
 5be:	00001a17          	auipc	s4,0x1
 5c2:	b62a0a13          	addi	s4,s4,-1182 # 1120 <malloc+0x320>
 5c6:	00092583          	lw	a1,0(s2)
 5ca:	8552                	mv	a0,s4
 5cc:	00000097          	auipc	ra,0x0
 5d0:	77c080e7          	jalr	1916(ra) # d48 <printf>
        for (int j = 0; j < MAX_PROCESSES; j++) {
 5d4:	34fd                	addiw	s1,s1,-1
 5d6:	0911                	addi	s2,s2,4
 5d8:	f4fd                	bnez	s1,5c6 <main+0xca>
        printf("\n");
 5da:	00001517          	auipc	a0,0x1
 5de:	b4e50513          	addi	a0,a0,-1202 # 1128 <malloc+0x328>
 5e2:	00000097          	auipc	ra,0x0
 5e6:	766080e7          	jalr	1894(ra) # d48 <printf>
        if (check_completion_order(prefix[index], output, expected_order[index], expected_order_length[index])) {
 5ea:	00299793          	slli	a5,s3,0x2
 5ee:	00001717          	auipc	a4,0x1
 5f2:	2d270713          	addi	a4,a4,722 # 18c0 <expected_order>
 5f6:	973e                	add	a4,a4,a5
 5f8:	098e                	slli	s3,s3,0x3
 5fa:	00001797          	auipc	a5,0x1
 5fe:	31678793          	addi	a5,a5,790 # 1910 <prefix>
 602:	97ce                	add	a5,a5,s3
 604:	4334                	lw	a3,64(a4)
 606:	865a                	mv	a2,s6
 608:	85de                	mv	a1,s7
 60a:	6388                	ld	a0,0(a5)
 60c:	00000097          	auipc	ra,0x0
 610:	cd2080e7          	jalr	-814(ra) # 2de <check_completion_order>
 614:	84aa                	mv	s1,a0
 616:	c12d                	beqz	a0,678 <main+0x17c>
            if (!need_check_priority_change) {
 618:	020c1363          	bnez	s8,63e <main+0x142>
                printf("Test%s PASSED\n", program_name);
 61c:	85d6                	mv	a1,s5
 61e:	00001517          	auipc	a0,0x1
 622:	b1250513          	addi	a0,a0,-1262 # 1130 <malloc+0x330>
 626:	00000097          	auipc	ra,0x0
 62a:	722080e7          	jalr	1826(ra) # d48 <printf>
                score = 1;
 62e:	4485                	li	s1,1
 630:	bf01                	j	540 <main+0x44>
        int need_check_priority_change = 0;
 632:	4c01                	li	s8,0
                index = 1;
 634:	4985                	li	s3,1
 636:	b795                	j	59a <main+0x9e>
                need_check_priority_change = 1;
 638:	4c05                	li	s8,1
                index = 2;
 63a:	4989                	li	s3,2
 63c:	bfb9                	j	59a <main+0x9e>
                if (test_mlfq_priority_change() == 1) {
 63e:	00000097          	auipc	ra,0x0
 642:	dec080e7          	jalr	-532(ra) # 42a <test_mlfq_priority_change>
 646:	84aa                	mv	s1,a0
 648:	4785                	li	a5,1
 64a:	00f50d63          	beq	a0,a5,664 <main+0x168>
                    printf("Test%s FAILED priority_changed\n", program_name);
 64e:	85d6                	mv	a1,s5
 650:	00001517          	auipc	a0,0x1
 654:	b1050513          	addi	a0,a0,-1264 # 1160 <malloc+0x360>
 658:	00000097          	auipc	ra,0x0
 65c:	6f0080e7          	jalr	1776(ra) # d48 <printf>
    int score = 0;
 660:	4481                	li	s1,0
 662:	bdf9                	j	540 <main+0x44>
                    printf("Test%s PASSED priority_changes\n", program_name);
 664:	85d6                	mv	a1,s5
 666:	00001517          	auipc	a0,0x1
 66a:	ada50513          	addi	a0,a0,-1318 # 1140 <malloc+0x340>
 66e:	00000097          	auipc	ra,0x0
 672:	6da080e7          	jalr	1754(ra) # d48 <printf>
                    score = 1;
 676:	b5e9                	j	540 <main+0x44>
            printf("Test%s FAILED\n", program_name);
 678:	85d6                	mv	a1,s5
 67a:	00001517          	auipc	a0,0x1
 67e:	b0650513          	addi	a0,a0,-1274 # 1180 <malloc+0x380>
 682:	00000097          	auipc	ra,0x0
 686:	6c6080e7          	jalr	1734(ra) # d48 <printf>
 68a:	bd5d                	j	540 <main+0x44>

000000000000068c <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
 68c:	1141                	addi	sp,sp,-16
 68e:	e422                	sd	s0,8(sp)
 690:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 692:	87aa                	mv	a5,a0
 694:	0585                	addi	a1,a1,1
 696:	0785                	addi	a5,a5,1
 698:	fff5c703          	lbu	a4,-1(a1)
 69c:	fee78fa3          	sb	a4,-1(a5)
 6a0:	fb75                	bnez	a4,694 <strcpy+0x8>
    ;
  return os;
}
 6a2:	6422                	ld	s0,8(sp)
 6a4:	0141                	addi	sp,sp,16
 6a6:	8082                	ret

00000000000006a8 <strcat>:

char*
strcat(char *s, const char *t)
{
 6a8:	1141                	addi	sp,sp,-16
 6aa:	e422                	sd	s0,8(sp)
 6ac:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
 6ae:	00054783          	lbu	a5,0(a0)
 6b2:	c385                	beqz	a5,6d2 <strcat+0x2a>
 6b4:	87aa                	mv	a5,a0
    s++;
 6b6:	0785                	addi	a5,a5,1
  while(*s)
 6b8:	0007c703          	lbu	a4,0(a5)
 6bc:	ff6d                	bnez	a4,6b6 <strcat+0xe>
  while((*s++ = *t++))
 6be:	0585                	addi	a1,a1,1
 6c0:	0785                	addi	a5,a5,1
 6c2:	fff5c703          	lbu	a4,-1(a1)
 6c6:	fee78fa3          	sb	a4,-1(a5)
 6ca:	fb75                	bnez	a4,6be <strcat+0x16>
    ;
  return os;
}
 6cc:	6422                	ld	s0,8(sp)
 6ce:	0141                	addi	sp,sp,16
 6d0:	8082                	ret
  while(*s)
 6d2:	87aa                	mv	a5,a0
 6d4:	b7ed                	j	6be <strcat+0x16>

00000000000006d6 <strcmp>:


int
strcmp(const char *p, const char *q)
{
 6d6:	1141                	addi	sp,sp,-16
 6d8:	e422                	sd	s0,8(sp)
 6da:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 6dc:	00054783          	lbu	a5,0(a0)
 6e0:	cb91                	beqz	a5,6f4 <strcmp+0x1e>
 6e2:	0005c703          	lbu	a4,0(a1)
 6e6:	00f71763          	bne	a4,a5,6f4 <strcmp+0x1e>
    p++, q++;
 6ea:	0505                	addi	a0,a0,1
 6ec:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 6ee:	00054783          	lbu	a5,0(a0)
 6f2:	fbe5                	bnez	a5,6e2 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 6f4:	0005c503          	lbu	a0,0(a1)
}
 6f8:	40a7853b          	subw	a0,a5,a0
 6fc:	6422                	ld	s0,8(sp)
 6fe:	0141                	addi	sp,sp,16
 700:	8082                	ret

0000000000000702 <strlen>:

uint
strlen(const char *s)
{
 702:	1141                	addi	sp,sp,-16
 704:	e422                	sd	s0,8(sp)
 706:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 708:	00054783          	lbu	a5,0(a0)
 70c:	cf91                	beqz	a5,728 <strlen+0x26>
 70e:	0505                	addi	a0,a0,1
 710:	87aa                	mv	a5,a0
 712:	86be                	mv	a3,a5
 714:	0785                	addi	a5,a5,1
 716:	fff7c703          	lbu	a4,-1(a5)
 71a:	ff65                	bnez	a4,712 <strlen+0x10>
 71c:	40a6853b          	subw	a0,a3,a0
 720:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 722:	6422                	ld	s0,8(sp)
 724:	0141                	addi	sp,sp,16
 726:	8082                	ret
  for(n = 0; s[n]; n++)
 728:	4501                	li	a0,0
 72a:	bfe5                	j	722 <strlen+0x20>

000000000000072c <memset>:

void*
memset(void *dst, int c, uint n)
{
 72c:	1141                	addi	sp,sp,-16
 72e:	e422                	sd	s0,8(sp)
 730:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 732:	ca19                	beqz	a2,748 <memset+0x1c>
 734:	87aa                	mv	a5,a0
 736:	1602                	slli	a2,a2,0x20
 738:	9201                	srli	a2,a2,0x20
 73a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 73e:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 742:	0785                	addi	a5,a5,1
 744:	fee79de3          	bne	a5,a4,73e <memset+0x12>
  }
  return dst;
}
 748:	6422                	ld	s0,8(sp)
 74a:	0141                	addi	sp,sp,16
 74c:	8082                	ret

000000000000074e <strchr>:

char*
strchr(const char *s, char c)
{
 74e:	1141                	addi	sp,sp,-16
 750:	e422                	sd	s0,8(sp)
 752:	0800                	addi	s0,sp,16
  for(; *s; s++)
 754:	00054783          	lbu	a5,0(a0)
 758:	cb99                	beqz	a5,76e <strchr+0x20>
    if(*s == c)
 75a:	00f58763          	beq	a1,a5,768 <strchr+0x1a>
  for(; *s; s++)
 75e:	0505                	addi	a0,a0,1
 760:	00054783          	lbu	a5,0(a0)
 764:	fbfd                	bnez	a5,75a <strchr+0xc>
      return (char*)s;
  return 0;
 766:	4501                	li	a0,0
}
 768:	6422                	ld	s0,8(sp)
 76a:	0141                	addi	sp,sp,16
 76c:	8082                	ret
  return 0;
 76e:	4501                	li	a0,0
 770:	bfe5                	j	768 <strchr+0x1a>

0000000000000772 <gets>:

char*
gets(char *buf, int max)
{
 772:	711d                	addi	sp,sp,-96
 774:	ec86                	sd	ra,88(sp)
 776:	e8a2                	sd	s0,80(sp)
 778:	e4a6                	sd	s1,72(sp)
 77a:	e0ca                	sd	s2,64(sp)
 77c:	fc4e                	sd	s3,56(sp)
 77e:	f852                	sd	s4,48(sp)
 780:	f456                	sd	s5,40(sp)
 782:	f05a                	sd	s6,32(sp)
 784:	ec5e                	sd	s7,24(sp)
 786:	e862                	sd	s8,16(sp)
 788:	1080                	addi	s0,sp,96
 78a:	8baa                	mv	s7,a0
 78c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 78e:	892a                	mv	s2,a0
 790:	4481                	li	s1,0
    cc = read(0, &c, 1);
 792:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 796:	4b29                	li	s6,10
 798:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
 79a:	89a6                	mv	s3,s1
 79c:	2485                	addiw	s1,s1,1
 79e:	0344d763          	bge	s1,s4,7cc <gets+0x5a>
    cc = read(0, &c, 1);
 7a2:	4605                	li	a2,1
 7a4:	85d6                	mv	a1,s5
 7a6:	4501                	li	a0,0
 7a8:	00000097          	auipc	ra,0x0
 7ac:	1bc080e7          	jalr	444(ra) # 964 <read>
    if(cc < 1)
 7b0:	00a05e63          	blez	a0,7cc <gets+0x5a>
    buf[i++] = c;
 7b4:	faf44783          	lbu	a5,-81(s0)
 7b8:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 7bc:	01678763          	beq	a5,s6,7ca <gets+0x58>
 7c0:	0905                	addi	s2,s2,1
 7c2:	fd879ce3          	bne	a5,s8,79a <gets+0x28>
    buf[i++] = c;
 7c6:	89a6                	mv	s3,s1
 7c8:	a011                	j	7cc <gets+0x5a>
 7ca:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 7cc:	99de                	add	s3,s3,s7
 7ce:	00098023          	sb	zero,0(s3)
  return buf;
}
 7d2:	855e                	mv	a0,s7
 7d4:	60e6                	ld	ra,88(sp)
 7d6:	6446                	ld	s0,80(sp)
 7d8:	64a6                	ld	s1,72(sp)
 7da:	6906                	ld	s2,64(sp)
 7dc:	79e2                	ld	s3,56(sp)
 7de:	7a42                	ld	s4,48(sp)
 7e0:	7aa2                	ld	s5,40(sp)
 7e2:	7b02                	ld	s6,32(sp)
 7e4:	6be2                	ld	s7,24(sp)
 7e6:	6c42                	ld	s8,16(sp)
 7e8:	6125                	addi	sp,sp,96
 7ea:	8082                	ret

00000000000007ec <stat>:

int
stat(const char *n, struct stat *st)
{
 7ec:	1101                	addi	sp,sp,-32
 7ee:	ec06                	sd	ra,24(sp)
 7f0:	e822                	sd	s0,16(sp)
 7f2:	e04a                	sd	s2,0(sp)
 7f4:	1000                	addi	s0,sp,32
 7f6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 7f8:	4581                	li	a1,0
 7fa:	00000097          	auipc	ra,0x0
 7fe:	19c080e7          	jalr	412(ra) # 996 <open>
  if(fd < 0)
 802:	02054663          	bltz	a0,82e <stat+0x42>
 806:	e426                	sd	s1,8(sp)
 808:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 80a:	85ca                	mv	a1,s2
 80c:	00000097          	auipc	ra,0x0
 810:	194080e7          	jalr	404(ra) # 9a0 <fstat>
 814:	892a                	mv	s2,a0
  close(fd);
 816:	8526                	mv	a0,s1
 818:	00000097          	auipc	ra,0x0
 81c:	160080e7          	jalr	352(ra) # 978 <close>
  return r;
 820:	64a2                	ld	s1,8(sp)
}
 822:	854a                	mv	a0,s2
 824:	60e2                	ld	ra,24(sp)
 826:	6442                	ld	s0,16(sp)
 828:	6902                	ld	s2,0(sp)
 82a:	6105                	addi	sp,sp,32
 82c:	8082                	ret
    return -1;
 82e:	597d                	li	s2,-1
 830:	bfcd                	j	822 <stat+0x36>

0000000000000832 <atoi>:

int
atoi(const char *s)
{
 832:	1141                	addi	sp,sp,-16
 834:	e422                	sd	s0,8(sp)
 836:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
 838:	00054703          	lbu	a4,0(a0)
 83c:	02d00793          	li	a5,45
  int neg = 1;
 840:	4585                	li	a1,1
  if (*s == '-') {
 842:	04f70363          	beq	a4,a5,888 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
 846:	00054703          	lbu	a4,0(a0)
 84a:	fd07079b          	addiw	a5,a4,-48
 84e:	0ff7f793          	zext.b	a5,a5
 852:	46a5                	li	a3,9
 854:	02f6ed63          	bltu	a3,a5,88e <atoi+0x5c>
  n = 0;
 858:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
 85a:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
 85c:	0505                	addi	a0,a0,1
 85e:	0026979b          	slliw	a5,a3,0x2
 862:	9fb5                	addw	a5,a5,a3
 864:	0017979b          	slliw	a5,a5,0x1
 868:	9fb9                	addw	a5,a5,a4
 86a:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
 86e:	00054703          	lbu	a4,0(a0)
 872:	fd07079b          	addiw	a5,a4,-48
 876:	0ff7f793          	zext.b	a5,a5
 87a:	fef671e3          	bgeu	a2,a5,85c <atoi+0x2a>
  return n * neg;
}
 87e:	02d5853b          	mulw	a0,a1,a3
 882:	6422                	ld	s0,8(sp)
 884:	0141                	addi	sp,sp,16
 886:	8082                	ret
    s++;
 888:	0505                	addi	a0,a0,1
    neg = -1;
 88a:	55fd                	li	a1,-1
 88c:	bf6d                	j	846 <atoi+0x14>
  n = 0;
 88e:	4681                	li	a3,0
 890:	b7fd                	j	87e <atoi+0x4c>

0000000000000892 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 892:	1141                	addi	sp,sp,-16
 894:	e422                	sd	s0,8(sp)
 896:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 898:	02b57463          	bgeu	a0,a1,8c0 <memmove+0x2e>
    while(n-- > 0)
 89c:	00c05f63          	blez	a2,8ba <memmove+0x28>
 8a0:	1602                	slli	a2,a2,0x20
 8a2:	9201                	srli	a2,a2,0x20
 8a4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 8a8:	872a                	mv	a4,a0
      *dst++ = *src++;
 8aa:	0585                	addi	a1,a1,1
 8ac:	0705                	addi	a4,a4,1
 8ae:	fff5c683          	lbu	a3,-1(a1)
 8b2:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 8b6:	fef71ae3          	bne	a4,a5,8aa <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 8ba:	6422                	ld	s0,8(sp)
 8bc:	0141                	addi	sp,sp,16
 8be:	8082                	ret
    dst += n;
 8c0:	00c50733          	add	a4,a0,a2
    src += n;
 8c4:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 8c6:	fec05ae3          	blez	a2,8ba <memmove+0x28>
 8ca:	fff6079b          	addiw	a5,a2,-1
 8ce:	1782                	slli	a5,a5,0x20
 8d0:	9381                	srli	a5,a5,0x20
 8d2:	fff7c793          	not	a5,a5
 8d6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 8d8:	15fd                	addi	a1,a1,-1
 8da:	177d                	addi	a4,a4,-1
 8dc:	0005c683          	lbu	a3,0(a1)
 8e0:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 8e4:	fee79ae3          	bne	a5,a4,8d8 <memmove+0x46>
 8e8:	bfc9                	j	8ba <memmove+0x28>

00000000000008ea <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 8ea:	1141                	addi	sp,sp,-16
 8ec:	e422                	sd	s0,8(sp)
 8ee:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 8f0:	ca05                	beqz	a2,920 <memcmp+0x36>
 8f2:	fff6069b          	addiw	a3,a2,-1
 8f6:	1682                	slli	a3,a3,0x20
 8f8:	9281                	srli	a3,a3,0x20
 8fa:	0685                	addi	a3,a3,1
 8fc:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 8fe:	00054783          	lbu	a5,0(a0)
 902:	0005c703          	lbu	a4,0(a1)
 906:	00e79863          	bne	a5,a4,916 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 90a:	0505                	addi	a0,a0,1
    p2++;
 90c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 90e:	fed518e3          	bne	a0,a3,8fe <memcmp+0x14>
  }
  return 0;
 912:	4501                	li	a0,0
 914:	a019                	j	91a <memcmp+0x30>
      return *p1 - *p2;
 916:	40e7853b          	subw	a0,a5,a4
}
 91a:	6422                	ld	s0,8(sp)
 91c:	0141                	addi	sp,sp,16
 91e:	8082                	ret
  return 0;
 920:	4501                	li	a0,0
 922:	bfe5                	j	91a <memcmp+0x30>

0000000000000924 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 924:	1141                	addi	sp,sp,-16
 926:	e406                	sd	ra,8(sp)
 928:	e022                	sd	s0,0(sp)
 92a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 92c:	00000097          	auipc	ra,0x0
 930:	f66080e7          	jalr	-154(ra) # 892 <memmove>
}
 934:	60a2                	ld	ra,8(sp)
 936:	6402                	ld	s0,0(sp)
 938:	0141                	addi	sp,sp,16
 93a:	8082                	ret

000000000000093c <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
 93c:	1f500893          	li	a7,501
 ecall
 940:	00000073          	ecall
 ret
 944:	8082                	ret

0000000000000946 <exit>:
.global exit
exit:
 li a7, SYS_exit
 946:	05d00893          	li	a7,93
 ecall
 94a:	00000073          	ecall
 ret
 94e:	8082                	ret

0000000000000950 <wait>:
.global wait
wait:
 li a7, SYS_wait
 950:	1f600893          	li	a7,502
 ecall
 954:	00000073          	ecall
 ret
 958:	8082                	ret

000000000000095a <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 95a:	03b00893          	li	a7,59
 ecall
 95e:	00000073          	ecall
 ret
 962:	8082                	ret

0000000000000964 <read>:
.global read
read:
 li a7, SYS_read
 964:	03f00893          	li	a7,63
 ecall
 968:	00000073          	ecall
 ret
 96c:	8082                	ret

000000000000096e <write>:
.global write
write:
 li a7, SYS_write
 96e:	04000893          	li	a7,64
 ecall
 972:	00000073          	ecall
 ret
 976:	8082                	ret

0000000000000978 <close>:
.global close
close:
 li a7, SYS_close
 978:	03900893          	li	a7,57
 ecall
 97c:	00000073          	ecall
 ret
 980:	8082                	ret

0000000000000982 <kill>:
.global kill
kill:
 li a7, SYS_kill
 982:	1f700893          	li	a7,503
 ecall
 986:	00000073          	ecall
 ret
 98a:	8082                	ret

000000000000098c <exec>:
.global exec
exec:
 li a7, SYS_exec
 98c:	0dd00893          	li	a7,221
 ecall
 990:	00000073          	ecall
 ret
 994:	8082                	ret

0000000000000996 <open>:
.global open
open:
 li a7, SYS_open
 996:	1fb00893          	li	a7,507
 ecall
 99a:	00000073          	ecall
 ret
 99e:	8082                	ret

00000000000009a0 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 9a0:	05000893          	li	a7,80
 ecall
 9a4:	00000073          	ecall
 ret
 9a8:	8082                	ret

00000000000009aa <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 9aa:	1fc00893          	li	a7,508
 ecall
 9ae:	00000073          	ecall
 ret
 9b2:	8082                	ret

00000000000009b4 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 9b4:	03100893          	li	a7,49
 ecall
 9b8:	00000073          	ecall
 ret
 9bc:	8082                	ret

00000000000009be <dup>:
.global dup
dup:
 li a7, SYS_dup
 9be:	48dd                	li	a7,23
 ecall
 9c0:	00000073          	ecall
 ret
 9c4:	8082                	ret

00000000000009c6 <dup2>:
.global dup2
dup2:
 li a7, SYS_dup2
 9c6:	02100893          	li	a7,33
 ecall
 9ca:	00000073          	ecall
 ret
 9ce:	8082                	ret

00000000000009d0 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 9d0:	0ac00893          	li	a7,172
 ecall
 9d4:	00000073          	ecall
 ret
 9d8:	8082                	ret

00000000000009da <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 9da:	1f800893          	li	a7,504
 ecall
 9de:	00000073          	ecall
 ret
 9e2:	8082                	ret

00000000000009e4 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 9e4:	1f900893          	li	a7,505
 ecall
 9e8:	00000073          	ecall
 ret
 9ec:	8082                	ret

00000000000009ee <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 9ee:	1fa00893          	li	a7,506
 ecall
 9f2:	00000073          	ecall
 ret
 9f6:	8082                	ret

00000000000009f8 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
 9f8:	20000893          	li	a7,512
 ecall
 9fc:	00000073          	ecall
 ret
 a00:	8082                	ret

0000000000000a02 <dev>:
.global dev
dev:
 li a7, SYS_dev
 a02:	20100893          	li	a7,513
 ecall
 a06:	00000073          	ecall
 ret
 a0a:	8082                	ret

0000000000000a0c <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
 a0c:	20200893          	li	a7,514
 ecall
 a10:	00000073          	ecall
 ret
 a14:	8082                	ret

0000000000000a16 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
 a16:	48c5                	li	a7,17
 ecall
 a18:	00000073          	ecall
 ret
 a1c:	8082                	ret

0000000000000a1e <remove>:
.global remove
remove:
 li a7, SYS_remove
 a1e:	1fd00893          	li	a7,509
 ecall
 a22:	00000073          	ecall
 ret
 a26:	8082                	ret

0000000000000a28 <trace>:
.global trace
trace:
 li a7, SYS_trace
 a28:	1fe00893          	li	a7,510
 ecall
 a2c:	00000073          	ecall
 ret
 a30:	8082                	ret

0000000000000a32 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 a32:	1ff00893          	li	a7,511
 ecall
 a36:	00000073          	ecall
 ret
 a3a:	8082                	ret

0000000000000a3c <rename>:
.global rename
rename:
 li a7, SYS_rename
 a3c:	20300893          	li	a7,515
 ecall
 a40:	00000073          	ecall
 ret
 a44:	8082                	ret

0000000000000a46 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
 a46:	0d200893          	li	a7,210
 ecall
 a4a:	00000073          	ecall
 ret
 a4e:	8082                	ret

0000000000000a50 <times>:
.global times
times:
 li a7, SYS_times
 a50:	09900893          	li	a7,153
 ecall
 a54:	00000073          	ecall
 ret
 a58:	8082                	ret

0000000000000a5a <uname>:
.global uname
uname:
 li a7, SYS_uname
 a5a:	0a000893          	li	a7,160
 ecall
 a5e:	00000073          	ecall
 ret
 a62:	8082                	ret

0000000000000a64 <set_timeslice>:
.global set_timeslice
set_timeslice:
 li a7, SYS_set_timeslice
 a64:	19000893          	li	a7,400
 ecall
 a68:	00000073          	ecall
 ret
 a6c:	8082                	ret

0000000000000a6e <set_priority>:
.global set_priority
set_priority:
 li a7, SYS_set_priority
 a6e:	19100893          	li	a7,401
 ecall
 a72:	00000073          	ecall
 ret
 a76:	8082                	ret

0000000000000a78 <get_priority>:
.global get_priority
get_priority:
 li a7, SYS_get_priority
 a78:	19200893          	li	a7,402
 ecall
 a7c:	00000073          	ecall
 ret
 a80:	8082                	ret

0000000000000a82 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 a82:	1101                	addi	sp,sp,-32
 a84:	ec06                	sd	ra,24(sp)
 a86:	e822                	sd	s0,16(sp)
 a88:	1000                	addi	s0,sp,32
 a8a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 a8e:	4605                	li	a2,1
 a90:	fef40593          	addi	a1,s0,-17
 a94:	00000097          	auipc	ra,0x0
 a98:	eda080e7          	jalr	-294(ra) # 96e <write>
}
 a9c:	60e2                	ld	ra,24(sp)
 a9e:	6442                	ld	s0,16(sp)
 aa0:	6105                	addi	sp,sp,32
 aa2:	8082                	ret

0000000000000aa4 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 aa4:	7139                	addi	sp,sp,-64
 aa6:	fc06                	sd	ra,56(sp)
 aa8:	f822                	sd	s0,48(sp)
 aaa:	f426                	sd	s1,40(sp)
 aac:	ec4e                	sd	s3,24(sp)
 aae:	0080                	addi	s0,sp,64
 ab0:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 ab2:	c299                	beqz	a3,ab8 <printint+0x14>
 ab4:	0805c963          	bltz	a1,b46 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 ab8:	2581                	sext.w	a1,a1
  neg = 0;
 aba:	4881                	li	a7,0
  }

  i = 0;
 abc:	fc040993          	addi	s3,s0,-64
  neg = 0;
 ac0:	86ce                	mv	a3,s3
  i = 0;
 ac2:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 ac4:	2601                	sext.w	a2,a2
 ac6:	00000517          	auipc	a0,0x0
 aca:	7aa50513          	addi	a0,a0,1962 # 1270 <digits>
 ace:	883a                	mv	a6,a4
 ad0:	2705                	addiw	a4,a4,1
 ad2:	02c5f7bb          	remuw	a5,a1,a2
 ad6:	1782                	slli	a5,a5,0x20
 ad8:	9381                	srli	a5,a5,0x20
 ada:	97aa                	add	a5,a5,a0
 adc:	0007c783          	lbu	a5,0(a5)
 ae0:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 ae4:	0005879b          	sext.w	a5,a1
 ae8:	02c5d5bb          	divuw	a1,a1,a2
 aec:	0685                	addi	a3,a3,1
 aee:	fec7f0e3          	bgeu	a5,a2,ace <printint+0x2a>
  if(neg)
 af2:	00088c63          	beqz	a7,b0a <printint+0x66>
    buf[i++] = '-';
 af6:	fd070793          	addi	a5,a4,-48
 afa:	00878733          	add	a4,a5,s0
 afe:	02d00793          	li	a5,45
 b02:	fef70823          	sb	a5,-16(a4)
 b06:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
 b0a:	02e05863          	blez	a4,b3a <printint+0x96>
 b0e:	f04a                	sd	s2,32(sp)
 b10:	fc040913          	addi	s2,s0,-64
 b14:	993a                	add	s2,s2,a4
 b16:	19fd                	addi	s3,s3,-1
 b18:	99ba                	add	s3,s3,a4
 b1a:	377d                	addiw	a4,a4,-1
 b1c:	1702                	slli	a4,a4,0x20
 b1e:	9301                	srli	a4,a4,0x20
 b20:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 b24:	fff94583          	lbu	a1,-1(s2)
 b28:	8526                	mv	a0,s1
 b2a:	00000097          	auipc	ra,0x0
 b2e:	f58080e7          	jalr	-168(ra) # a82 <putc>
  while(--i >= 0)
 b32:	197d                	addi	s2,s2,-1
 b34:	ff3918e3          	bne	s2,s3,b24 <printint+0x80>
 b38:	7902                	ld	s2,32(sp)
}
 b3a:	70e2                	ld	ra,56(sp)
 b3c:	7442                	ld	s0,48(sp)
 b3e:	74a2                	ld	s1,40(sp)
 b40:	69e2                	ld	s3,24(sp)
 b42:	6121                	addi	sp,sp,64
 b44:	8082                	ret
    x = -xx;
 b46:	40b005bb          	negw	a1,a1
    neg = 1;
 b4a:	4885                	li	a7,1
    x = -xx;
 b4c:	bf85                	j	abc <printint+0x18>

0000000000000b4e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 b4e:	715d                	addi	sp,sp,-80
 b50:	e486                	sd	ra,72(sp)
 b52:	e0a2                	sd	s0,64(sp)
 b54:	f84a                	sd	s2,48(sp)
 b56:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 b58:	0005c903          	lbu	s2,0(a1)
 b5c:	1a090a63          	beqz	s2,d10 <vprintf+0x1c2>
 b60:	fc26                	sd	s1,56(sp)
 b62:	f44e                	sd	s3,40(sp)
 b64:	f052                	sd	s4,32(sp)
 b66:	ec56                	sd	s5,24(sp)
 b68:	e85a                	sd	s6,16(sp)
 b6a:	e45e                	sd	s7,8(sp)
 b6c:	8aaa                	mv	s5,a0
 b6e:	8bb2                	mv	s7,a2
 b70:	00158493          	addi	s1,a1,1
  state = 0;
 b74:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
 b76:	02500a13          	li	s4,37
 b7a:	4b55                	li	s6,21
 b7c:	a839                	j	b9a <vprintf+0x4c>
        putc(fd, c);
 b7e:	85ca                	mv	a1,s2
 b80:	8556                	mv	a0,s5
 b82:	00000097          	auipc	ra,0x0
 b86:	f00080e7          	jalr	-256(ra) # a82 <putc>
 b8a:	a019                	j	b90 <vprintf+0x42>
    } else if(state == '%'){
 b8c:	01498d63          	beq	s3,s4,ba6 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
 b90:	0485                	addi	s1,s1,1
 b92:	fff4c903          	lbu	s2,-1(s1)
 b96:	16090763          	beqz	s2,d04 <vprintf+0x1b6>
    if(state == 0){
 b9a:	fe0999e3          	bnez	s3,b8c <vprintf+0x3e>
      if(c == '%'){
 b9e:	ff4910e3          	bne	s2,s4,b7e <vprintf+0x30>
        state = '%';
 ba2:	89d2                	mv	s3,s4
 ba4:	b7f5                	j	b90 <vprintf+0x42>
      if(c == 'd'){
 ba6:	13490463          	beq	s2,s4,cce <vprintf+0x180>
 baa:	f9d9079b          	addiw	a5,s2,-99
 bae:	0ff7f793          	zext.b	a5,a5
 bb2:	12fb6763          	bltu	s6,a5,ce0 <vprintf+0x192>
 bb6:	f9d9079b          	addiw	a5,s2,-99
 bba:	0ff7f713          	zext.b	a4,a5
 bbe:	12eb6163          	bltu	s6,a4,ce0 <vprintf+0x192>
 bc2:	00271793          	slli	a5,a4,0x2
 bc6:	00000717          	auipc	a4,0x0
 bca:	65270713          	addi	a4,a4,1618 # 1218 <malloc+0x418>
 bce:	97ba                	add	a5,a5,a4
 bd0:	439c                	lw	a5,0(a5)
 bd2:	97ba                	add	a5,a5,a4
 bd4:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
 bd6:	008b8913          	addi	s2,s7,8
 bda:	4685                	li	a3,1
 bdc:	4629                	li	a2,10
 bde:	000ba583          	lw	a1,0(s7)
 be2:	8556                	mv	a0,s5
 be4:	00000097          	auipc	ra,0x0
 be8:	ec0080e7          	jalr	-320(ra) # aa4 <printint>
 bec:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
 bee:	4981                	li	s3,0
 bf0:	b745                	j	b90 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
 bf2:	008b8913          	addi	s2,s7,8
 bf6:	4681                	li	a3,0
 bf8:	4629                	li	a2,10
 bfa:	000ba583          	lw	a1,0(s7)
 bfe:	8556                	mv	a0,s5
 c00:	00000097          	auipc	ra,0x0
 c04:	ea4080e7          	jalr	-348(ra) # aa4 <printint>
 c08:	8bca                	mv	s7,s2
      state = 0;
 c0a:	4981                	li	s3,0
 c0c:	b751                	j	b90 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
 c0e:	008b8913          	addi	s2,s7,8
 c12:	4681                	li	a3,0
 c14:	4641                	li	a2,16
 c16:	000ba583          	lw	a1,0(s7)
 c1a:	8556                	mv	a0,s5
 c1c:	00000097          	auipc	ra,0x0
 c20:	e88080e7          	jalr	-376(ra) # aa4 <printint>
 c24:	8bca                	mv	s7,s2
      state = 0;
 c26:	4981                	li	s3,0
 c28:	b7a5                	j	b90 <vprintf+0x42>
 c2a:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
 c2c:	008b8c13          	addi	s8,s7,8
 c30:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 c34:	03000593          	li	a1,48
 c38:	8556                	mv	a0,s5
 c3a:	00000097          	auipc	ra,0x0
 c3e:	e48080e7          	jalr	-440(ra) # a82 <putc>
  putc(fd, 'x');
 c42:	07800593          	li	a1,120
 c46:	8556                	mv	a0,s5
 c48:	00000097          	auipc	ra,0x0
 c4c:	e3a080e7          	jalr	-454(ra) # a82 <putc>
 c50:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 c52:	00000b97          	auipc	s7,0x0
 c56:	61eb8b93          	addi	s7,s7,1566 # 1270 <digits>
 c5a:	03c9d793          	srli	a5,s3,0x3c
 c5e:	97de                	add	a5,a5,s7
 c60:	0007c583          	lbu	a1,0(a5)
 c64:	8556                	mv	a0,s5
 c66:	00000097          	auipc	ra,0x0
 c6a:	e1c080e7          	jalr	-484(ra) # a82 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 c6e:	0992                	slli	s3,s3,0x4
 c70:	397d                	addiw	s2,s2,-1
 c72:	fe0914e3          	bnez	s2,c5a <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
 c76:	8be2                	mv	s7,s8
      state = 0;
 c78:	4981                	li	s3,0
 c7a:	6c02                	ld	s8,0(sp)
 c7c:	bf11                	j	b90 <vprintf+0x42>
        s = va_arg(ap, char*);
 c7e:	008b8993          	addi	s3,s7,8
 c82:	000bb903          	ld	s2,0(s7)
        if(s == 0)
 c86:	02090163          	beqz	s2,ca8 <vprintf+0x15a>
        while(*s != 0){
 c8a:	00094583          	lbu	a1,0(s2)
 c8e:	c9a5                	beqz	a1,cfe <vprintf+0x1b0>
          putc(fd, *s);
 c90:	8556                	mv	a0,s5
 c92:	00000097          	auipc	ra,0x0
 c96:	df0080e7          	jalr	-528(ra) # a82 <putc>
          s++;
 c9a:	0905                	addi	s2,s2,1
        while(*s != 0){
 c9c:	00094583          	lbu	a1,0(s2)
 ca0:	f9e5                	bnez	a1,c90 <vprintf+0x142>
        s = va_arg(ap, char*);
 ca2:	8bce                	mv	s7,s3
      state = 0;
 ca4:	4981                	li	s3,0
 ca6:	b5ed                	j	b90 <vprintf+0x42>
          s = "(null)";
 ca8:	00000917          	auipc	s2,0x0
 cac:	56890913          	addi	s2,s2,1384 # 1210 <malloc+0x410>
        while(*s != 0){
 cb0:	02800593          	li	a1,40
 cb4:	bff1                	j	c90 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
 cb6:	008b8913          	addi	s2,s7,8
 cba:	000bc583          	lbu	a1,0(s7)
 cbe:	8556                	mv	a0,s5
 cc0:	00000097          	auipc	ra,0x0
 cc4:	dc2080e7          	jalr	-574(ra) # a82 <putc>
 cc8:	8bca                	mv	s7,s2
      state = 0;
 cca:	4981                	li	s3,0
 ccc:	b5d1                	j	b90 <vprintf+0x42>
        putc(fd, c);
 cce:	02500593          	li	a1,37
 cd2:	8556                	mv	a0,s5
 cd4:	00000097          	auipc	ra,0x0
 cd8:	dae080e7          	jalr	-594(ra) # a82 <putc>
      state = 0;
 cdc:	4981                	li	s3,0
 cde:	bd4d                	j	b90 <vprintf+0x42>
        putc(fd, '%');
 ce0:	02500593          	li	a1,37
 ce4:	8556                	mv	a0,s5
 ce6:	00000097          	auipc	ra,0x0
 cea:	d9c080e7          	jalr	-612(ra) # a82 <putc>
        putc(fd, c);
 cee:	85ca                	mv	a1,s2
 cf0:	8556                	mv	a0,s5
 cf2:	00000097          	auipc	ra,0x0
 cf6:	d90080e7          	jalr	-624(ra) # a82 <putc>
      state = 0;
 cfa:	4981                	li	s3,0
 cfc:	bd51                	j	b90 <vprintf+0x42>
        s = va_arg(ap, char*);
 cfe:	8bce                	mv	s7,s3
      state = 0;
 d00:	4981                	li	s3,0
 d02:	b579                	j	b90 <vprintf+0x42>
 d04:	74e2                	ld	s1,56(sp)
 d06:	79a2                	ld	s3,40(sp)
 d08:	7a02                	ld	s4,32(sp)
 d0a:	6ae2                	ld	s5,24(sp)
 d0c:	6b42                	ld	s6,16(sp)
 d0e:	6ba2                	ld	s7,8(sp)
    }
  }
}
 d10:	60a6                	ld	ra,72(sp)
 d12:	6406                	ld	s0,64(sp)
 d14:	7942                	ld	s2,48(sp)
 d16:	6161                	addi	sp,sp,80
 d18:	8082                	ret

0000000000000d1a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 d1a:	715d                	addi	sp,sp,-80
 d1c:	ec06                	sd	ra,24(sp)
 d1e:	e822                	sd	s0,16(sp)
 d20:	1000                	addi	s0,sp,32
 d22:	e010                	sd	a2,0(s0)
 d24:	e414                	sd	a3,8(s0)
 d26:	e818                	sd	a4,16(s0)
 d28:	ec1c                	sd	a5,24(s0)
 d2a:	03043023          	sd	a6,32(s0)
 d2e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 d32:	8622                	mv	a2,s0
 d34:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 d38:	00000097          	auipc	ra,0x0
 d3c:	e16080e7          	jalr	-490(ra) # b4e <vprintf>
}
 d40:	60e2                	ld	ra,24(sp)
 d42:	6442                	ld	s0,16(sp)
 d44:	6161                	addi	sp,sp,80
 d46:	8082                	ret

0000000000000d48 <printf>:

void
printf(const char *fmt, ...)
{
 d48:	711d                	addi	sp,sp,-96
 d4a:	ec06                	sd	ra,24(sp)
 d4c:	e822                	sd	s0,16(sp)
 d4e:	1000                	addi	s0,sp,32
 d50:	e40c                	sd	a1,8(s0)
 d52:	e810                	sd	a2,16(s0)
 d54:	ec14                	sd	a3,24(s0)
 d56:	f018                	sd	a4,32(s0)
 d58:	f41c                	sd	a5,40(s0)
 d5a:	03043823          	sd	a6,48(s0)
 d5e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 d62:	00840613          	addi	a2,s0,8
 d66:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 d6a:	85aa                	mv	a1,a0
 d6c:	4505                	li	a0,1
 d6e:	00000097          	auipc	ra,0x0
 d72:	de0080e7          	jalr	-544(ra) # b4e <vprintf>
}
 d76:	60e2                	ld	ra,24(sp)
 d78:	6442                	ld	s0,16(sp)
 d7a:	6125                	addi	sp,sp,96
 d7c:	8082                	ret

0000000000000d7e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 d7e:	1141                	addi	sp,sp,-16
 d80:	e422                	sd	s0,8(sp)
 d82:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 d84:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 d88:	00001797          	auipc	a5,0x1
 d8c:	bf07b783          	ld	a5,-1040(a5) # 1978 <freep>
 d90:	a02d                	j	dba <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 d92:	4618                	lw	a4,8(a2)
 d94:	9f2d                	addw	a4,a4,a1
 d96:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 d9a:	6398                	ld	a4,0(a5)
 d9c:	6310                	ld	a2,0(a4)
 d9e:	a83d                	j	ddc <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 da0:	ff852703          	lw	a4,-8(a0)
 da4:	9f31                	addw	a4,a4,a2
 da6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 da8:	ff053683          	ld	a3,-16(a0)
 dac:	a091                	j	df0 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 dae:	6398                	ld	a4,0(a5)
 db0:	00e7e463          	bltu	a5,a4,db8 <free+0x3a>
 db4:	00e6ea63          	bltu	a3,a4,dc8 <free+0x4a>
{
 db8:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 dba:	fed7fae3          	bgeu	a5,a3,dae <free+0x30>
 dbe:	6398                	ld	a4,0(a5)
 dc0:	00e6e463          	bltu	a3,a4,dc8 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 dc4:	fee7eae3          	bltu	a5,a4,db8 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 dc8:	ff852583          	lw	a1,-8(a0)
 dcc:	6390                	ld	a2,0(a5)
 dce:	02059813          	slli	a6,a1,0x20
 dd2:	01c85713          	srli	a4,a6,0x1c
 dd6:	9736                	add	a4,a4,a3
 dd8:	fae60de3          	beq	a2,a4,d92 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 ddc:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 de0:	4790                	lw	a2,8(a5)
 de2:	02061593          	slli	a1,a2,0x20
 de6:	01c5d713          	srli	a4,a1,0x1c
 dea:	973e                	add	a4,a4,a5
 dec:	fae68ae3          	beq	a3,a4,da0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 df0:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 df2:	00001717          	auipc	a4,0x1
 df6:	b8f73323          	sd	a5,-1146(a4) # 1978 <freep>
}
 dfa:	6422                	ld	s0,8(sp)
 dfc:	0141                	addi	sp,sp,16
 dfe:	8082                	ret

0000000000000e00 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 e00:	7139                	addi	sp,sp,-64
 e02:	fc06                	sd	ra,56(sp)
 e04:	f822                	sd	s0,48(sp)
 e06:	f426                	sd	s1,40(sp)
 e08:	ec4e                	sd	s3,24(sp)
 e0a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 e0c:	02051493          	slli	s1,a0,0x20
 e10:	9081                	srli	s1,s1,0x20
 e12:	04bd                	addi	s1,s1,15
 e14:	8091                	srli	s1,s1,0x4
 e16:	0014899b          	addiw	s3,s1,1
 e1a:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 e1c:	00001517          	auipc	a0,0x1
 e20:	b5c53503          	ld	a0,-1188(a0) # 1978 <freep>
 e24:	c915                	beqz	a0,e58 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 e26:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 e28:	4798                	lw	a4,8(a5)
 e2a:	08977f63          	bgeu	a4,s1,ec8 <malloc+0xc8>
 e2e:	f04a                	sd	s2,32(sp)
 e30:	e852                	sd	s4,16(sp)
 e32:	e456                	sd	s5,8(sp)
 e34:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 e36:	8a4e                	mv	s4,s3
 e38:	0009871b          	sext.w	a4,s3
 e3c:	6685                	lui	a3,0x1
 e3e:	00d77363          	bgeu	a4,a3,e44 <malloc+0x44>
 e42:	6a05                	lui	s4,0x1
 e44:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 e48:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 e4c:	00001917          	auipc	s2,0x1
 e50:	b2c90913          	addi	s2,s2,-1236 # 1978 <freep>
  if(p == (char*)-1)
 e54:	5afd                	li	s5,-1
 e56:	a099                	j	e9c <malloc+0x9c>
 e58:	f04a                	sd	s2,32(sp)
 e5a:	e852                	sd	s4,16(sp)
 e5c:	e456                	sd	s5,8(sp)
 e5e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 e60:	00001717          	auipc	a4,0x1
 e64:	b1870713          	addi	a4,a4,-1256 # 1978 <freep>
 e68:	00001797          	auipc	a5,0x1
 e6c:	b1878793          	addi	a5,a5,-1256 # 1980 <base>
 e70:	e31c                	sd	a5,0(a4)
 e72:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
 e74:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
 e78:	bf7d                	j	e36 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 e7a:	6398                	ld	a4,0(a5)
 e7c:	e118                	sd	a4,0(a0)
 e7e:	a08d                	j	ee0 <malloc+0xe0>
  hp->s.size = nu;
 e80:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 e84:	0541                	addi	a0,a0,16
 e86:	00000097          	auipc	ra,0x0
 e8a:	ef8080e7          	jalr	-264(ra) # d7e <free>
  return freep;
 e8e:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 e92:	c13d                	beqz	a0,ef8 <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 e94:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 e96:	4798                	lw	a4,8(a5)
 e98:	02977463          	bgeu	a4,s1,ec0 <malloc+0xc0>
    if(p == freep)
 e9c:	00093703          	ld	a4,0(s2)
 ea0:	853e                	mv	a0,a5
 ea2:	fef719e3          	bne	a4,a5,e94 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
 ea6:	8552                	mv	a0,s4
 ea8:	00000097          	auipc	ra,0x0
 eac:	b32080e7          	jalr	-1230(ra) # 9da <sbrk>
  if(p == (char*)-1)
 eb0:	fd5518e3          	bne	a0,s5,e80 <malloc+0x80>
        return 0;
 eb4:	4501                	li	a0,0
 eb6:	7902                	ld	s2,32(sp)
 eb8:	6a42                	ld	s4,16(sp)
 eba:	6aa2                	ld	s5,8(sp)
 ebc:	6b02                	ld	s6,0(sp)
 ebe:	a03d                	j	eec <malloc+0xec>
 ec0:	7902                	ld	s2,32(sp)
 ec2:	6a42                	ld	s4,16(sp)
 ec4:	6aa2                	ld	s5,8(sp)
 ec6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 ec8:	fae489e3          	beq	s1,a4,e7a <malloc+0x7a>
        p->s.size -= nunits;
 ecc:	4137073b          	subw	a4,a4,s3
 ed0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ed2:	02071693          	slli	a3,a4,0x20
 ed6:	01c6d713          	srli	a4,a3,0x1c
 eda:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 edc:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 ee0:	00001717          	auipc	a4,0x1
 ee4:	a8a73c23          	sd	a0,-1384(a4) # 1978 <freep>
      return (void*)(p + 1);
 ee8:	01078513          	addi	a0,a5,16
  }
}
 eec:	70e2                	ld	ra,56(sp)
 eee:	7442                	ld	s0,48(sp)
 ef0:	74a2                	ld	s1,40(sp)
 ef2:	69e2                	ld	s3,24(sp)
 ef4:	6121                	addi	sp,sp,64
 ef6:	8082                	ret
 ef8:	7902                	ld	s2,32(sp)
 efa:	6a42                	ld	s4,16(sp)
 efc:	6aa2                	ld	s5,8(sp)
 efe:	6b02                	ld	s6,0(sp)
 f00:	b7f5                	j	eec <malloc+0xec>
