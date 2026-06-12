
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	db213103          	ld	sp,-590(sp) # 8020edb8 <_GLOBAL_OFFSET_TABLE_+0x50>
    8020000e:	9116                	add	sp,sp,t0
    80200010:	1d5000ef          	jal	ra,802009e4 <main>

0000000080200014 <loop>:
    80200014:	a001                	j	80200014 <loop>

0000000080200016 <printint>:
    }
}

static void
printint(int xx, int base, int sign)
{
    80200016:	7179                	addi	sp,sp,-48
    80200018:	f406                	sd	ra,40(sp)
    8020001a:	f022                	sd	s0,32(sp)
    8020001c:	ec26                	sd	s1,24(sp)
    8020001e:	e84a                	sd	s2,16(sp)
    80200020:	1800                	addi	s0,sp,48
  char buf[16];
  int i;
  uint x;

  if(sign && (sign = xx < 0))
    80200022:	c219                	beqz	a2,80200028 <printint+0x12>
    80200024:	08054663          	bltz	a0,802000b0 <printint+0x9a>
    x = -xx;
  else
    x = xx;
    80200028:	2501                	sext.w	a0,a0
    8020002a:	4881                	li	a7,0

  i = 0;
    8020002c:	fd040913          	addi	s2,s0,-48
    x = xx;
    80200030:	86ca                	mv	a3,s2
  i = 0;
    80200032:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80200034:	2581                	sext.w	a1,a1
    80200036:	0000a617          	auipc	a2,0xa
    8020003a:	34a60613          	addi	a2,a2,842 # 8020a380 <digits>
    8020003e:	883a                	mv	a6,a4
    80200040:	2705                	addiw	a4,a4,1
    80200042:	02b577bb          	remuw	a5,a0,a1
    80200046:	1782                	slli	a5,a5,0x20
    80200048:	9381                	srli	a5,a5,0x20
    8020004a:	97b2                	add	a5,a5,a2
    8020004c:	0007c783          	lbu	a5,0(a5)
    80200050:	00f68023          	sb	a5,0(a3)
  } while((x /= base) != 0);
    80200054:	0005079b          	sext.w	a5,a0
    80200058:	02b5553b          	divuw	a0,a0,a1
    8020005c:	0685                	addi	a3,a3,1
    8020005e:	feb7f0e3          	bgeu	a5,a1,8020003e <printint+0x28>

  if(sign)
    80200062:	00088c63          	beqz	a7,8020007a <printint+0x64>
    buf[i++] = '-';
    80200066:	fe070793          	addi	a5,a4,-32
    8020006a:	00878733          	add	a4,a5,s0
    8020006e:	02d00793          	li	a5,45
    80200072:	fef70823          	sb	a5,-16(a4)
    80200076:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
    8020007a:	02e05563          	blez	a4,802000a4 <printint+0x8e>
    8020007e:	fd040493          	addi	s1,s0,-48
    80200082:	94ba                	add	s1,s1,a4
    80200084:	197d                	addi	s2,s2,-1
    80200086:	993a                	add	s2,s2,a4
    80200088:	377d                	addiw	a4,a4,-1
    8020008a:	1702                	slli	a4,a4,0x20
    8020008c:	9301                	srli	a4,a4,0x20
    8020008e:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    80200092:	fff4c503          	lbu	a0,-1(s1)
    80200096:	00008097          	auipc	ra,0x8
    8020009a:	ffa080e7          	jalr	-6(ra) # 80208090 <consputc>
  while(--i >= 0)
    8020009e:	14fd                	addi	s1,s1,-1
    802000a0:	ff2499e3          	bne	s1,s2,80200092 <printint+0x7c>
}
    802000a4:	70a2                	ld	ra,40(sp)
    802000a6:	7402                	ld	s0,32(sp)
    802000a8:	64e2                	ld	s1,24(sp)
    802000aa:	6942                	ld	s2,16(sp)
    802000ac:	6145                	addi	sp,sp,48
    802000ae:	8082                	ret
    x = -xx;
    802000b0:	40a0053b          	negw	a0,a0
  if(sign && (sign = xx < 0))
    802000b4:	4885                	li	a7,1
    x = -xx;
    802000b6:	bf9d                	j	8020002c <printint+0x16>

00000000802000b8 <printstring>:
void printstring(const char* s) {
    802000b8:	1101                	addi	sp,sp,-32
    802000ba:	ec06                	sd	ra,24(sp)
    802000bc:	e822                	sd	s0,16(sp)
    802000be:	e426                	sd	s1,8(sp)
    802000c0:	1000                	addi	s0,sp,32
    802000c2:	84aa                	mv	s1,a0
    while (*s)
    802000c4:	00054503          	lbu	a0,0(a0)
    802000c8:	c909                	beqz	a0,802000da <printstring+0x22>
        consputc(*s++);
    802000ca:	0485                	addi	s1,s1,1
    802000cc:	00008097          	auipc	ra,0x8
    802000d0:	fc4080e7          	jalr	-60(ra) # 80208090 <consputc>
    while (*s)
    802000d4:	0004c503          	lbu	a0,0(s1)
    802000d8:	f96d                	bnez	a0,802000ca <printstring+0x12>
}
    802000da:	60e2                	ld	ra,24(sp)
    802000dc:	6442                	ld	s0,16(sp)
    802000de:	64a2                	ld	s1,8(sp)
    802000e0:	6105                	addi	sp,sp,32
    802000e2:	8082                	ret

00000000802000e4 <backtrace>:
  for(;;)
    ;
}

void backtrace()
{
    802000e4:	7179                	addi	sp,sp,-48
    802000e6:	f406                	sd	ra,40(sp)
    802000e8:	f022                	sd	s0,32(sp)
    802000ea:	ec26                	sd	s1,24(sp)
    802000ec:	e84a                	sd	s2,16(sp)
    802000ee:	e44e                	sd	s3,8(sp)
    802000f0:	1800                	addi	s0,sp,48

static inline uint64
r_fp()
{
  uint64 x;
  asm volatile("mv %0, s0" : "=r" (x) );
    802000f2:	8922                	mv	s2,s0
  uint64 *fp = (uint64 *)r_fp();
    802000f4:	84ca                	mv	s1,s2
  uint64 *bottom = (uint64 *)PGROUNDUP((uint64)fp);
    802000f6:	6785                	lui	a5,0x1
    802000f8:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    802000fa:	993e                	add	s2,s2,a5
    802000fc:	77fd                	lui	a5,0xfffff
    802000fe:	00f97933          	and	s2,s2,a5
  printf("backtrace:\n");
    80200102:	0000a517          	auipc	a0,0xa
    80200106:	efe50513          	addi	a0,a0,-258 # 8020a000 <etext>
    8020010a:	00000097          	auipc	ra,0x0
    8020010e:	084080e7          	jalr	132(ra) # 8020018e <printf>
  while (fp < bottom) {
    80200112:	0324f263          	bgeu	s1,s2,80200136 <backtrace+0x52>
    uint64 ra = *(fp - 1);
    printf("%p\n", ra - 4);
    80200116:	0000a997          	auipc	s3,0xa
    8020011a:	4d298993          	addi	s3,s3,1234 # 8020a5e8 <digits+0x268>
    8020011e:	ff84b583          	ld	a1,-8(s1)
    80200122:	15f1                	addi	a1,a1,-4
    80200124:	854e                	mv	a0,s3
    80200126:	00000097          	auipc	ra,0x0
    8020012a:	068080e7          	jalr	104(ra) # 8020018e <printf>
    fp = (uint64 *)*(fp - 2);
    8020012e:	ff04b483          	ld	s1,-16(s1)
  while (fp < bottom) {
    80200132:	ff24e6e3          	bltu	s1,s2,8020011e <backtrace+0x3a>
  }
}
    80200136:	70a2                	ld	ra,40(sp)
    80200138:	7402                	ld	s0,32(sp)
    8020013a:	64e2                	ld	s1,24(sp)
    8020013c:	6942                	ld	s2,16(sp)
    8020013e:	69a2                	ld	s3,8(sp)
    80200140:	6145                	addi	sp,sp,48
    80200142:	8082                	ret

0000000080200144 <panic>:
{
    80200144:	1101                	addi	sp,sp,-32
    80200146:	ec06                	sd	ra,24(sp)
    80200148:	e822                	sd	s0,16(sp)
    8020014a:	e426                	sd	s1,8(sp)
    8020014c:	1000                	addi	s0,sp,32
    8020014e:	84aa                	mv	s1,a0
  printf("panic: ");
    80200150:	0000a517          	auipc	a0,0xa
    80200154:	ec050513          	addi	a0,a0,-320 # 8020a010 <etext+0x10>
    80200158:	00000097          	auipc	ra,0x0
    8020015c:	036080e7          	jalr	54(ra) # 8020018e <printf>
  printf(s);
    80200160:	8526                	mv	a0,s1
    80200162:	00000097          	auipc	ra,0x0
    80200166:	02c080e7          	jalr	44(ra) # 8020018e <printf>
  printf("\n");
    8020016a:	0000a517          	auipc	a0,0xa
    8020016e:	f6e50513          	addi	a0,a0,-146 # 8020a0d8 <etext+0xd8>
    80200172:	00000097          	auipc	ra,0x0
    80200176:	01c080e7          	jalr	28(ra) # 8020018e <printf>
  backtrace();
    8020017a:	00000097          	auipc	ra,0x0
    8020017e:	f6a080e7          	jalr	-150(ra) # 802000e4 <backtrace>
  panicked = 1; // freeze uart output from other CPUs
    80200182:	4785                	li	a5,1
    80200184:	00017717          	auipc	a4,0x17
    80200188:	e6f72e23          	sw	a5,-388(a4) # 80217000 <panicked>
  for(;;)
    8020018c:	a001                	j	8020018c <panic+0x48>

000000008020018e <printf>:
{
    8020018e:	7131                	addi	sp,sp,-192
    80200190:	fc86                	sd	ra,120(sp)
    80200192:	f8a2                	sd	s0,112(sp)
    80200194:	f4a6                	sd	s1,104(sp)
    80200196:	f0ca                	sd	s2,96(sp)
    80200198:	ecce                	sd	s3,88(sp)
    8020019a:	e8d2                	sd	s4,80(sp)
    8020019c:	e4d6                	sd	s5,72(sp)
    8020019e:	e0da                	sd	s6,64(sp)
    802001a0:	fc5e                	sd	s7,56(sp)
    802001a2:	f862                	sd	s8,48(sp)
    802001a4:	f466                	sd	s9,40(sp)
    802001a6:	f06a                	sd	s10,32(sp)
    802001a8:	ec6e                	sd	s11,24(sp)
    802001aa:	0100                	addi	s0,sp,128
    802001ac:	8a2a                	mv	s4,a0
    802001ae:	e40c                	sd	a1,8(s0)
    802001b0:	e810                	sd	a2,16(s0)
    802001b2:	ec14                	sd	a3,24(s0)
    802001b4:	f018                	sd	a4,32(s0)
    802001b6:	f41c                	sd	a5,40(s0)
    802001b8:	03043823          	sd	a6,48(s0)
    802001bc:	03143c23          	sd	a7,56(s0)
  locking = pr.locking;
    802001c0:	00017d97          	auipc	s11,0x17
    802001c4:	e60dad83          	lw	s11,-416(s11) # 80217020 <pr+0x18>
  if(locking)
    802001c8:	020d9b63          	bnez	s11,802001fe <printf+0x70>
  if (fmt == 0)
    802001cc:	040a0263          	beqz	s4,80200210 <printf+0x82>
  va_start(ap, fmt);
    802001d0:	00840793          	addi	a5,s0,8
    802001d4:	f8f43423          	sd	a5,-120(s0)
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    802001d8:	000a4503          	lbu	a0,0(s4)
    802001dc:	14050f63          	beqz	a0,8020033a <printf+0x1ac>
    802001e0:	4981                	li	s3,0
    if(c != '%'){
    802001e2:	02500a93          	li	s5,37
    switch(c){
    802001e6:	07000b93          	li	s7,112
  consputc('x');
    802001ea:	4d41                	li	s10,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802001ec:	0000ab17          	auipc	s6,0xa
    802001f0:	194b0b13          	addi	s6,s6,404 # 8020a380 <digits>
    switch(c){
    802001f4:	07300c93          	li	s9,115
    802001f8:	06400c13          	li	s8,100
    802001fc:	a82d                	j	80200236 <printf+0xa8>
    acquire(&pr.lock);
    802001fe:	00017517          	auipc	a0,0x17
    80200202:	e0a50513          	addi	a0,a0,-502 # 80217008 <pr>
    80200206:	00000097          	auipc	ra,0x0
    8020020a:	4c0080e7          	jalr	1216(ra) # 802006c6 <acquire>
    8020020e:	bf7d                	j	802001cc <printf+0x3e>
    panic("null fmt");
    80200210:	0000a517          	auipc	a0,0xa
    80200214:	e1050513          	addi	a0,a0,-496 # 8020a020 <etext+0x20>
    80200218:	00000097          	auipc	ra,0x0
    8020021c:	f2c080e7          	jalr	-212(ra) # 80200144 <panic>
      consputc(c);
    80200220:	00008097          	auipc	ra,0x8
    80200224:	e70080e7          	jalr	-400(ra) # 80208090 <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    80200228:	2985                	addiw	s3,s3,1
    8020022a:	013a07b3          	add	a5,s4,s3
    8020022e:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdc3000>
    80200232:	10050463          	beqz	a0,8020033a <printf+0x1ac>
    if(c != '%'){
    80200236:	ff5515e3          	bne	a0,s5,80200220 <printf+0x92>
    c = fmt[++i] & 0xff;
    8020023a:	2985                	addiw	s3,s3,1
    8020023c:	013a07b3          	add	a5,s4,s3
    80200240:	0007c783          	lbu	a5,0(a5)
    80200244:	0007849b          	sext.w	s1,a5
    if(c == 0)
    80200248:	cbed                	beqz	a5,8020033a <printf+0x1ac>
    switch(c){
    8020024a:	05778a63          	beq	a5,s7,8020029e <printf+0x110>
    8020024e:	02fbf663          	bgeu	s7,a5,8020027a <printf+0xec>
    80200252:	09978863          	beq	a5,s9,802002e2 <printf+0x154>
    80200256:	07800713          	li	a4,120
    8020025a:	0ce79563          	bne	a5,a4,80200324 <printf+0x196>
      printint(va_arg(ap, int), 16, 1);
    8020025e:	f8843783          	ld	a5,-120(s0)
    80200262:	00878713          	addi	a4,a5,8
    80200266:	f8e43423          	sd	a4,-120(s0)
    8020026a:	4605                	li	a2,1
    8020026c:	85ea                	mv	a1,s10
    8020026e:	4388                	lw	a0,0(a5)
    80200270:	00000097          	auipc	ra,0x0
    80200274:	da6080e7          	jalr	-602(ra) # 80200016 <printint>
      break;
    80200278:	bf45                	j	80200228 <printf+0x9a>
    switch(c){
    8020027a:	09578f63          	beq	a5,s5,80200318 <printf+0x18a>
    8020027e:	0b879363          	bne	a5,s8,80200324 <printf+0x196>
      printint(va_arg(ap, int), 10, 1);
    80200282:	f8843783          	ld	a5,-120(s0)
    80200286:	00878713          	addi	a4,a5,8
    8020028a:	f8e43423          	sd	a4,-120(s0)
    8020028e:	4605                	li	a2,1
    80200290:	45a9                	li	a1,10
    80200292:	4388                	lw	a0,0(a5)
    80200294:	00000097          	auipc	ra,0x0
    80200298:	d82080e7          	jalr	-638(ra) # 80200016 <printint>
      break;
    8020029c:	b771                	j	80200228 <printf+0x9a>
      printptr(va_arg(ap, uint64));
    8020029e:	f8843783          	ld	a5,-120(s0)
    802002a2:	00878713          	addi	a4,a5,8
    802002a6:	f8e43423          	sd	a4,-120(s0)
    802002aa:	0007b903          	ld	s2,0(a5)
  consputc('0');
    802002ae:	03000513          	li	a0,48
    802002b2:	00008097          	auipc	ra,0x8
    802002b6:	dde080e7          	jalr	-546(ra) # 80208090 <consputc>
  consputc('x');
    802002ba:	07800513          	li	a0,120
    802002be:	00008097          	auipc	ra,0x8
    802002c2:	dd2080e7          	jalr	-558(ra) # 80208090 <consputc>
    802002c6:	84ea                	mv	s1,s10
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002c8:	03c95793          	srli	a5,s2,0x3c
    802002cc:	97da                	add	a5,a5,s6
    802002ce:	0007c503          	lbu	a0,0(a5)
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	dbe080e7          	jalr	-578(ra) # 80208090 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    802002da:	0912                	slli	s2,s2,0x4
    802002dc:	34fd                	addiw	s1,s1,-1
    802002de:	f4ed                	bnez	s1,802002c8 <printf+0x13a>
    802002e0:	b7a1                	j	80200228 <printf+0x9a>
      if((s = va_arg(ap, char*)) == 0)
    802002e2:	f8843783          	ld	a5,-120(s0)
    802002e6:	00878713          	addi	a4,a5,8
    802002ea:	f8e43423          	sd	a4,-120(s0)
    802002ee:	6384                	ld	s1,0(a5)
    802002f0:	cc89                	beqz	s1,8020030a <printf+0x17c>
      for(; *s; s++)
    802002f2:	0004c503          	lbu	a0,0(s1)
    802002f6:	d90d                	beqz	a0,80200228 <printf+0x9a>
        consputc(*s);
    802002f8:	00008097          	auipc	ra,0x8
    802002fc:	d98080e7          	jalr	-616(ra) # 80208090 <consputc>
      for(; *s; s++)
    80200300:	0485                	addi	s1,s1,1
    80200302:	0004c503          	lbu	a0,0(s1)
    80200306:	f96d                	bnez	a0,802002f8 <printf+0x16a>
    80200308:	b705                	j	80200228 <printf+0x9a>
        s = "(null)";
    8020030a:	0000a497          	auipc	s1,0xa
    8020030e:	d0e48493          	addi	s1,s1,-754 # 8020a018 <etext+0x18>
      for(; *s; s++)
    80200312:	02800513          	li	a0,40
    80200316:	b7cd                	j	802002f8 <printf+0x16a>
      consputc('%');
    80200318:	8556                	mv	a0,s5
    8020031a:	00008097          	auipc	ra,0x8
    8020031e:	d76080e7          	jalr	-650(ra) # 80208090 <consputc>
      break;
    80200322:	b719                	j	80200228 <printf+0x9a>
      consputc('%');
    80200324:	8556                	mv	a0,s5
    80200326:	00008097          	auipc	ra,0x8
    8020032a:	d6a080e7          	jalr	-662(ra) # 80208090 <consputc>
      consputc(c);
    8020032e:	8526                	mv	a0,s1
    80200330:	00008097          	auipc	ra,0x8
    80200334:	d60080e7          	jalr	-672(ra) # 80208090 <consputc>
      break;
    80200338:	bdc5                	j	80200228 <printf+0x9a>
  if(locking)
    8020033a:	020d9163          	bnez	s11,8020035c <printf+0x1ce>
}
    8020033e:	70e6                	ld	ra,120(sp)
    80200340:	7446                	ld	s0,112(sp)
    80200342:	74a6                	ld	s1,104(sp)
    80200344:	7906                	ld	s2,96(sp)
    80200346:	69e6                	ld	s3,88(sp)
    80200348:	6a46                	ld	s4,80(sp)
    8020034a:	6aa6                	ld	s5,72(sp)
    8020034c:	6b06                	ld	s6,64(sp)
    8020034e:	7be2                	ld	s7,56(sp)
    80200350:	7c42                	ld	s8,48(sp)
    80200352:	7ca2                	ld	s9,40(sp)
    80200354:	7d02                	ld	s10,32(sp)
    80200356:	6de2                	ld	s11,24(sp)
    80200358:	6129                	addi	sp,sp,192
    8020035a:	8082                	ret
    release(&pr.lock);
    8020035c:	00017517          	auipc	a0,0x17
    80200360:	cac50513          	addi	a0,a0,-852 # 80217008 <pr>
    80200364:	00000097          	auipc	ra,0x0
    80200368:	3b6080e7          	jalr	950(ra) # 8020071a <release>
}
    8020036c:	bfc9                	j	8020033e <printf+0x1b0>

000000008020036e <printfinit>:

void
printfinit(void)
{
    8020036e:	1141                	addi	sp,sp,-16
    80200370:	e406                	sd	ra,8(sp)
    80200372:	e022                	sd	s0,0(sp)
    80200374:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    80200376:	0000a597          	auipc	a1,0xa
    8020037a:	cba58593          	addi	a1,a1,-838 # 8020a030 <etext+0x30>
    8020037e:	00017517          	auipc	a0,0x17
    80200382:	c8a50513          	addi	a0,a0,-886 # 80217008 <pr>
    80200386:	00000097          	auipc	ra,0x0
    8020038a:	2fc080e7          	jalr	764(ra) # 80200682 <initlock>
  pr.locking = 1;   // changed, used to be 1
    8020038e:	4785                	li	a5,1
    80200390:	00017717          	auipc	a4,0x17
    80200394:	c8f72823          	sw	a5,-880(a4) # 80217020 <pr+0x18>
}
    80200398:	60a2                	ld	ra,8(sp)
    8020039a:	6402                	ld	s0,0(sp)
    8020039c:	0141                	addi	sp,sp,16
    8020039e:	8082                	ret

00000000802003a0 <print_logo>:

#ifdef QEMU
void print_logo() {
    802003a0:	1141                	addi	sp,sp,-16
    802003a2:	e406                	sd	ra,8(sp)
    802003a4:	e022                	sd	s0,0(sp)
    802003a6:	0800                	addi	s0,sp,16
    printf("  (`-.            (`-.                            .-')       ('-.    _   .-')\n");
    802003a8:	0000a517          	auipc	a0,0xa
    802003ac:	c9050513          	addi	a0,a0,-880 # 8020a038 <etext+0x38>
    802003b0:	00000097          	auipc	ra,0x0
    802003b4:	dde080e7          	jalr	-546(ra) # 8020018e <printf>
    printf(" ( OO ).        _(OO  )_                        .(  OO)    _(  OO)  ( '.( OO )_ \n");
    802003b8:	0000a517          	auipc	a0,0xa
    802003bc:	cd050513          	addi	a0,a0,-816 # 8020a088 <etext+0x88>
    802003c0:	00000097          	auipc	ra,0x0
    802003c4:	dce080e7          	jalr	-562(ra) # 8020018e <printf>
    printf("(_/.  \\_)-. ,--(_/   ,. \\  ,--.                (_)---\\_)  (,------.  ,--.   ,--.) ,--. ,--.  \n");
    802003c8:	0000a517          	auipc	a0,0xa
    802003cc:	d1850513          	addi	a0,a0,-744 # 8020a0e0 <etext+0xe0>
    802003d0:	00000097          	auipc	ra,0x0
    802003d4:	dbe080e7          	jalr	-578(ra) # 8020018e <printf>
    printf(" \\  `.'  /  \\   \\   /(__/ /  .'       .-')     '  .-.  '   |  .---'  |   `.'   |  |  | |  |   \n");
    802003d8:	0000a517          	auipc	a0,0xa
    802003dc:	d6850513          	addi	a0,a0,-664 # 8020a140 <etext+0x140>
    802003e0:	00000097          	auipc	ra,0x0
    802003e4:	dae080e7          	jalr	-594(ra) # 8020018e <printf>
    printf("  \\     /\\   \\   \\ /   / .  / -.    _(  OO)   ,|  | |  |   |  |      |         |  |  | | .-')\n");
    802003e8:	0000a517          	auipc	a0,0xa
    802003ec:	db850513          	addi	a0,a0,-584 # 8020a1a0 <etext+0x1a0>
    802003f0:	00000097          	auipc	ra,0x0
    802003f4:	d9e080e7          	jalr	-610(ra) # 8020018e <printf>
    printf("   \\   \\ |    \\   '   /, | .-.  '  (,------. (_|  | |  |  (|  '--.   |  |'.'|  |  |  |_|( OO )\n");
    802003f8:	0000a517          	auipc	a0,0xa
    802003fc:	e0850513          	addi	a0,a0,-504 # 8020a200 <etext+0x200>
    80200400:	00000097          	auipc	ra,0x0
    80200404:	d8e080e7          	jalr	-626(ra) # 8020018e <printf>
    printf("  .'    \\_)    \\     /__)' \\  |  |  '------'   |  | |  |   |  .--'   |  |   |  |  |  | | `-' /\n");
    80200408:	0000a517          	auipc	a0,0xa
    8020040c:	e5850513          	addi	a0,a0,-424 # 8020a260 <etext+0x260>
    80200410:	00000097          	auipc	ra,0x0
    80200414:	d7e080e7          	jalr	-642(ra) # 8020018e <printf>
    printf(" /  .'.  \\      \\   /    \\  `'  /              '  '-'  '-. |  `---.  |  |   |  | ('  '-'(_.-'\n");
    80200418:	0000a517          	auipc	a0,0xa
    8020041c:	ea850513          	addi	a0,a0,-344 # 8020a2c0 <etext+0x2c0>
    80200420:	00000097          	auipc	ra,0x0
    80200424:	d6e080e7          	jalr	-658(ra) # 8020018e <printf>
    printf("'--'   '--'      `-'      `----'                `-----'--' `------'  `--'   `--'   `-----'\n");
    80200428:	0000a517          	auipc	a0,0xa
    8020042c:	ef850513          	addi	a0,a0,-264 # 8020a320 <etext+0x320>
    80200430:	00000097          	auipc	ra,0x0
    80200434:	d5e080e7          	jalr	-674(ra) # 8020018e <printf>
}
    80200438:	60a2                	ld	ra,8(sp)
    8020043a:	6402                	ld	s0,0(sp)
    8020043c:	0141                	addi	sp,sp,16
    8020043e:	8082                	ret

0000000080200440 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
    80200440:	1101                	addi	sp,sp,-32
    80200442:	ec06                	sd	ra,24(sp)
    80200444:	e822                	sd	s0,16(sp)
    80200446:	e426                	sd	s1,8(sp)
    80200448:	e04a                	sd	s2,0(sp)
    8020044a:	1000                	addi	s0,sp,32
  struct run *r;
  
  if(((uint64)pa % PGSIZE) != 0 || (char*)pa < kernel_end || (uint64)pa >= PHYSTOP)
    8020044c:	03451793          	slli	a5,a0,0x34
    80200450:	e3ad                	bnez	a5,802004b2 <kfree+0x72>
    80200452:	84aa                	mv	s1,a0
    80200454:	0000f797          	auipc	a5,0xf
    80200458:	93c7b783          	ld	a5,-1732(a5) # 8020ed90 <_GLOBAL_OFFSET_TABLE_+0x28>
    8020045c:	04f56b63          	bltu	a0,a5,802004b2 <kfree+0x72>
    80200460:	40300793          	li	a5,1027
    80200464:	07d6                	slli	a5,a5,0x15
    80200466:	04f57663          	bgeu	a0,a5,802004b2 <kfree+0x72>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    8020046a:	6605                	lui	a2,0x1
    8020046c:	4585                	li	a1,1
    8020046e:	00000097          	auipc	ra,0x0
    80200472:	2f4080e7          	jalr	756(ra) # 80200762 <memset>

  r = (struct run*)pa;

  acquire(&kmem.lock);
    80200476:	00017917          	auipc	s2,0x17
    8020047a:	bb290913          	addi	s2,s2,-1102 # 80217028 <kmem>
    8020047e:	854a                	mv	a0,s2
    80200480:	00000097          	auipc	ra,0x0
    80200484:	246080e7          	jalr	582(ra) # 802006c6 <acquire>
  r->next = kmem.freelist;
    80200488:	01893783          	ld	a5,24(s2)
    8020048c:	e09c                	sd	a5,0(s1)
  kmem.freelist = r;
    8020048e:	00993c23          	sd	s1,24(s2)
  kmem.npage++;
    80200492:	02093783          	ld	a5,32(s2)
    80200496:	0785                	addi	a5,a5,1
    80200498:	02f93023          	sd	a5,32(s2)
  release(&kmem.lock);
    8020049c:	854a                	mv	a0,s2
    8020049e:	00000097          	auipc	ra,0x0
    802004a2:	27c080e7          	jalr	636(ra) # 8020071a <release>
}
    802004a6:	60e2                	ld	ra,24(sp)
    802004a8:	6442                	ld	s0,16(sp)
    802004aa:	64a2                	ld	s1,8(sp)
    802004ac:	6902                	ld	s2,0(sp)
    802004ae:	6105                	addi	sp,sp,32
    802004b0:	8082                	ret
    panic("kfree");
    802004b2:	0000a517          	auipc	a0,0xa
    802004b6:	ee650513          	addi	a0,a0,-282 # 8020a398 <digits+0x18>
    802004ba:	00000097          	auipc	ra,0x0
    802004be:	c8a080e7          	jalr	-886(ra) # 80200144 <panic>

00000000802004c2 <freerange>:
{
    802004c2:	7179                	addi	sp,sp,-48
    802004c4:	f406                	sd	ra,40(sp)
    802004c6:	f022                	sd	s0,32(sp)
    802004c8:	ec26                	sd	s1,24(sp)
    802004ca:	e84a                	sd	s2,16(sp)
    802004cc:	e44e                	sd	s3,8(sp)
    802004ce:	e052                	sd	s4,0(sp)
    802004d0:	1800                	addi	s0,sp,48
  p = (char*)PGROUNDUP((uint64)pa_start);
    802004d2:	6785                	lui	a5,0x1
    802004d4:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x801ff001>
    802004d8:	00e504b3          	add	s1,a0,a4
    802004dc:	777d                	lui	a4,0xfffff
    802004de:	8cf9                	and	s1,s1,a4
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    802004e0:	94be                	add	s1,s1,a5
    802004e2:	0095ee63          	bltu	a1,s1,802004fe <freerange+0x3c>
    802004e6:	892e                	mv	s2,a1
    kfree(p);
    802004e8:	7a7d                	lui	s4,0xfffff
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    802004ea:	6985                	lui	s3,0x1
    kfree(p);
    802004ec:	01448533          	add	a0,s1,s4
    802004f0:	00000097          	auipc	ra,0x0
    802004f4:	f50080e7          	jalr	-176(ra) # 80200440 <kfree>
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    802004f8:	94ce                	add	s1,s1,s3
    802004fa:	fe9979e3          	bgeu	s2,s1,802004ec <freerange+0x2a>
}
    802004fe:	70a2                	ld	ra,40(sp)
    80200500:	7402                	ld	s0,32(sp)
    80200502:	64e2                	ld	s1,24(sp)
    80200504:	6942                	ld	s2,16(sp)
    80200506:	69a2                	ld	s3,8(sp)
    80200508:	6a02                	ld	s4,0(sp)
    8020050a:	6145                	addi	sp,sp,48
    8020050c:	8082                	ret

000000008020050e <kinit>:
{
    8020050e:	1101                	addi	sp,sp,-32
    80200510:	ec06                	sd	ra,24(sp)
    80200512:	e822                	sd	s0,16(sp)
    80200514:	e426                	sd	s1,8(sp)
    80200516:	1000                	addi	s0,sp,32
  initlock(&kmem.lock, "kmem");
    80200518:	00017497          	auipc	s1,0x17
    8020051c:	b1048493          	addi	s1,s1,-1264 # 80217028 <kmem>
    80200520:	0000a597          	auipc	a1,0xa
    80200524:	e8058593          	addi	a1,a1,-384 # 8020a3a0 <digits+0x20>
    80200528:	8526                	mv	a0,s1
    8020052a:	00000097          	auipc	ra,0x0
    8020052e:	158080e7          	jalr	344(ra) # 80200682 <initlock>
  kmem.freelist = 0;
    80200532:	0004bc23          	sd	zero,24(s1)
  kmem.npage = 0;
    80200536:	0204b023          	sd	zero,32(s1)
  freerange(kernel_end, (void*)PHYSTOP);
    8020053a:	40300593          	li	a1,1027
    8020053e:	05d6                	slli	a1,a1,0x15
    80200540:	0000f517          	auipc	a0,0xf
    80200544:	85053503          	ld	a0,-1968(a0) # 8020ed90 <_GLOBAL_OFFSET_TABLE_+0x28>
    80200548:	00000097          	auipc	ra,0x0
    8020054c:	f7a080e7          	jalr	-134(ra) # 802004c2 <freerange>
}
    80200550:	60e2                	ld	ra,24(sp)
    80200552:	6442                	ld	s0,16(sp)
    80200554:	64a2                	ld	s1,8(sp)
    80200556:	6105                	addi	sp,sp,32
    80200558:	8082                	ret

000000008020055a <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
    8020055a:	1101                	addi	sp,sp,-32
    8020055c:	ec06                	sd	ra,24(sp)
    8020055e:	e822                	sd	s0,16(sp)
    80200560:	e426                	sd	s1,8(sp)
    80200562:	1000                	addi	s0,sp,32
  struct run *r;

  acquire(&kmem.lock);
    80200564:	00017497          	auipc	s1,0x17
    80200568:	ac448493          	addi	s1,s1,-1340 # 80217028 <kmem>
    8020056c:	8526                	mv	a0,s1
    8020056e:	00000097          	auipc	ra,0x0
    80200572:	158080e7          	jalr	344(ra) # 802006c6 <acquire>
  r = kmem.freelist;
    80200576:	6c84                	ld	s1,24(s1)
  if(r) {
    80200578:	c89d                	beqz	s1,802005ae <kalloc+0x54>
    kmem.freelist = r->next;
    8020057a:	609c                	ld	a5,0(s1)
    8020057c:	00017517          	auipc	a0,0x17
    80200580:	aac50513          	addi	a0,a0,-1364 # 80217028 <kmem>
    80200584:	ed1c                	sd	a5,24(a0)
    kmem.npage--;
    80200586:	711c                	ld	a5,32(a0)
    80200588:	17fd                	addi	a5,a5,-1
    8020058a:	f11c                	sd	a5,32(a0)
  }
  release(&kmem.lock);
    8020058c:	00000097          	auipc	ra,0x0
    80200590:	18e080e7          	jalr	398(ra) # 8020071a <release>

  if(r)
    memset((char*)r, 5, PGSIZE); // fill with junk
    80200594:	6605                	lui	a2,0x1
    80200596:	4595                	li	a1,5
    80200598:	8526                	mv	a0,s1
    8020059a:	00000097          	auipc	ra,0x0
    8020059e:	1c8080e7          	jalr	456(ra) # 80200762 <memset>
  return (void*)r;
}
    802005a2:	8526                	mv	a0,s1
    802005a4:	60e2                	ld	ra,24(sp)
    802005a6:	6442                	ld	s0,16(sp)
    802005a8:	64a2                	ld	s1,8(sp)
    802005aa:	6105                	addi	sp,sp,32
    802005ac:	8082                	ret
  release(&kmem.lock);
    802005ae:	00017517          	auipc	a0,0x17
    802005b2:	a7a50513          	addi	a0,a0,-1414 # 80217028 <kmem>
    802005b6:	00000097          	auipc	ra,0x0
    802005ba:	164080e7          	jalr	356(ra) # 8020071a <release>
  if(r)
    802005be:	b7d5                	j	802005a2 <kalloc+0x48>

00000000802005c0 <freemem_amount>:

uint64
freemem_amount(void)
{
    802005c0:	1141                	addi	sp,sp,-16
    802005c2:	e422                	sd	s0,8(sp)
    802005c4:	0800                	addi	s0,sp,16
  return kmem.npage << PGSHIFT;
}
    802005c6:	00017517          	auipc	a0,0x17
    802005ca:	a8253503          	ld	a0,-1406(a0) # 80217048 <kmem+0x20>
    802005ce:	0532                	slli	a0,a0,0xc
    802005d0:	6422                	ld	s0,8(sp)
    802005d2:	0141                	addi	sp,sp,16
    802005d4:	8082                	ret

00000000802005d6 <push_off>:
// it takes two pop_off()s to undo two push_off()s.  Also, if interrupts
// are initially off, then push_off, pop_off leaves them off.

void
push_off(void)
{
    802005d6:	1101                	addi	sp,sp,-32
    802005d8:	ec06                	sd	ra,24(sp)
    802005da:	e822                	sd	s0,16(sp)
    802005dc:	e426                	sd	s1,8(sp)
    802005de:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802005e0:	100024f3          	csrr	s1,sstatus
    802005e4:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    802005e8:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802005ea:	10079073          	csrw	sstatus,a5
  int old = intr_get();

  intr_off();
  //printf("\e[32mpush_off()\e[0m: cpuid(): %d\n", cpuid());
  if(mycpu()->noff == 0)
    802005ee:	00001097          	auipc	ra,0x1
    802005f2:	5c4080e7          	jalr	1476(ra) # 80201bb2 <mycpu>
    802005f6:	5d3c                	lw	a5,120(a0)
    802005f8:	cf89                	beqz	a5,80200612 <push_off+0x3c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    802005fa:	00001097          	auipc	ra,0x1
    802005fe:	5b8080e7          	jalr	1464(ra) # 80201bb2 <mycpu>
    80200602:	5d3c                	lw	a5,120(a0)
    80200604:	2785                	addiw	a5,a5,1
    80200606:	dd3c                	sw	a5,120(a0)
}
    80200608:	60e2                	ld	ra,24(sp)
    8020060a:	6442                	ld	s0,16(sp)
    8020060c:	64a2                	ld	s1,8(sp)
    8020060e:	6105                	addi	sp,sp,32
    80200610:	8082                	ret
    mycpu()->intena = old;
    80200612:	00001097          	auipc	ra,0x1
    80200616:	5a0080e7          	jalr	1440(ra) # 80201bb2 <mycpu>
  return (x & SSTATUS_SIE) != 0;
    8020061a:	8085                	srli	s1,s1,0x1
    8020061c:	8885                	andi	s1,s1,1
    8020061e:	dd64                	sw	s1,124(a0)
    80200620:	bfe9                	j	802005fa <push_off+0x24>

0000000080200622 <pop_off>:

void
pop_off(void)
{
    80200622:	1141                	addi	sp,sp,-16
    80200624:	e406                	sd	ra,8(sp)
    80200626:	e022                	sd	s0,0(sp)
    80200628:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    8020062a:	00001097          	auipc	ra,0x1
    8020062e:	588080e7          	jalr	1416(ra) # 80201bb2 <mycpu>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80200632:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80200636:	8b89                	andi	a5,a5,2

  //printf("\e[31mpop_off()\e[0m: cpuid(): %d\n", cpuid());
  if(intr_get())
    80200638:	e78d                	bnez	a5,80200662 <pop_off+0x40>
    panic("pop_off - interruptible");
  if(c->noff < 1) {
    8020063a:	5d3c                	lw	a5,120(a0)
    8020063c:	02f05b63          	blez	a5,80200672 <pop_off+0x50>
    //printf("c->noff = %d\n", c->noff);
    panic("pop_off");
  }
  //printf("c->noff: %d\n", c->noff);
  //printf("c: %x\n", c);
  c->noff -= 1;
    80200640:	37fd                	addiw	a5,a5,-1
    80200642:	0007871b          	sext.w	a4,a5
    80200646:	dd3c                	sw	a5,120(a0)
  if(c->noff == 0 && c->intena)
    80200648:	eb09                	bnez	a4,8020065a <pop_off+0x38>
    8020064a:	5d7c                	lw	a5,124(a0)
    8020064c:	c799                	beqz	a5,8020065a <pop_off+0x38>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020064e:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80200652:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80200656:	10079073          	csrw	sstatus,a5
    intr_on();
}
    8020065a:	60a2                	ld	ra,8(sp)
    8020065c:	6402                	ld	s0,0(sp)
    8020065e:	0141                	addi	sp,sp,16
    80200660:	8082                	ret
    panic("pop_off - interruptible");
    80200662:	0000a517          	auipc	a0,0xa
    80200666:	d4650513          	addi	a0,a0,-698 # 8020a3a8 <digits+0x28>
    8020066a:	00000097          	auipc	ra,0x0
    8020066e:	ada080e7          	jalr	-1318(ra) # 80200144 <panic>
    panic("pop_off");
    80200672:	0000a517          	auipc	a0,0xa
    80200676:	d4e50513          	addi	a0,a0,-690 # 8020a3c0 <digits+0x40>
    8020067a:	00000097          	auipc	ra,0x0
    8020067e:	aca080e7          	jalr	-1334(ra) # 80200144 <panic>

0000000080200682 <initlock>:
#include "include/intr.h"
#include "include/printf.h"

void
initlock(struct spinlock *lk, char *name)
{
    80200682:	1141                	addi	sp,sp,-16
    80200684:	e422                	sd	s0,8(sp)
    80200686:	0800                	addi	s0,sp,16
  lk->name = name;
    80200688:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    8020068a:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    8020068e:	00053823          	sd	zero,16(a0)
}
    80200692:	6422                	ld	s0,8(sp)
    80200694:	0141                	addi	sp,sp,16
    80200696:	8082                	ret

0000000080200698 <holding>:
// Interrupts must be off.
int
holding(struct spinlock *lk)
{
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    80200698:	411c                	lw	a5,0(a0)
    8020069a:	e399                	bnez	a5,802006a0 <holding+0x8>
    8020069c:	4501                	li	a0,0
  return r;
}
    8020069e:	8082                	ret
{
    802006a0:	1101                	addi	sp,sp,-32
    802006a2:	ec06                	sd	ra,24(sp)
    802006a4:	e822                	sd	s0,16(sp)
    802006a6:	e426                	sd	s1,8(sp)
    802006a8:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    802006aa:	6904                	ld	s1,16(a0)
    802006ac:	00001097          	auipc	ra,0x1
    802006b0:	506080e7          	jalr	1286(ra) # 80201bb2 <mycpu>
    802006b4:	40a48533          	sub	a0,s1,a0
    802006b8:	00153513          	seqz	a0,a0
}
    802006bc:	60e2                	ld	ra,24(sp)
    802006be:	6442                	ld	s0,16(sp)
    802006c0:	64a2                	ld	s1,8(sp)
    802006c2:	6105                	addi	sp,sp,32
    802006c4:	8082                	ret

00000000802006c6 <acquire>:
{
    802006c6:	1101                	addi	sp,sp,-32
    802006c8:	ec06                	sd	ra,24(sp)
    802006ca:	e822                	sd	s0,16(sp)
    802006cc:	e426                	sd	s1,8(sp)
    802006ce:	1000                	addi	s0,sp,32
    802006d0:	84aa                	mv	s1,a0
  push_off(); // disable interrupts to avoid deadlock.
    802006d2:	00000097          	auipc	ra,0x0
    802006d6:	f04080e7          	jalr	-252(ra) # 802005d6 <push_off>
  if(holding(lk))
    802006da:	8526                	mv	a0,s1
    802006dc:	00000097          	auipc	ra,0x0
    802006e0:	fbc080e7          	jalr	-68(ra) # 80200698 <holding>
  while(__sync_lock_test_and_set(&lk->locked, 1) != 0)
    802006e4:	4705                	li	a4,1
  if(holding(lk))
    802006e6:	e115                	bnez	a0,8020070a <acquire+0x44>
  while(__sync_lock_test_and_set(&lk->locked, 1) != 0)
    802006e8:	87ba                	mv	a5,a4
    802006ea:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    802006ee:	2781                	sext.w	a5,a5
    802006f0:	ffe5                	bnez	a5,802006e8 <acquire+0x22>
  __sync_synchronize();
    802006f2:	0ff0000f          	fence
  lk->cpu = mycpu();
    802006f6:	00001097          	auipc	ra,0x1
    802006fa:	4bc080e7          	jalr	1212(ra) # 80201bb2 <mycpu>
    802006fe:	e888                	sd	a0,16(s1)
}
    80200700:	60e2                	ld	ra,24(sp)
    80200702:	6442                	ld	s0,16(sp)
    80200704:	64a2                	ld	s1,8(sp)
    80200706:	6105                	addi	sp,sp,32
    80200708:	8082                	ret
    panic("acquire");
    8020070a:	0000a517          	auipc	a0,0xa
    8020070e:	cbe50513          	addi	a0,a0,-834 # 8020a3c8 <digits+0x48>
    80200712:	00000097          	auipc	ra,0x0
    80200716:	a32080e7          	jalr	-1486(ra) # 80200144 <panic>

000000008020071a <release>:
{
    8020071a:	1101                	addi	sp,sp,-32
    8020071c:	ec06                	sd	ra,24(sp)
    8020071e:	e822                	sd	s0,16(sp)
    80200720:	e426                	sd	s1,8(sp)
    80200722:	1000                	addi	s0,sp,32
    80200724:	84aa                	mv	s1,a0
  if(!holding(lk))
    80200726:	00000097          	auipc	ra,0x0
    8020072a:	f72080e7          	jalr	-142(ra) # 80200698 <holding>
    8020072e:	c115                	beqz	a0,80200752 <release+0x38>
  lk->cpu = 0;
    80200730:	0004b823          	sd	zero,16(s1)
  __sync_synchronize();
    80200734:	0ff0000f          	fence
  __sync_lock_release(&lk->locked);
    80200738:	0f50000f          	fence	iorw,ow
    8020073c:	0804a02f          	amoswap.w	zero,zero,(s1)
  pop_off();
    80200740:	00000097          	auipc	ra,0x0
    80200744:	ee2080e7          	jalr	-286(ra) # 80200622 <pop_off>
}
    80200748:	60e2                	ld	ra,24(sp)
    8020074a:	6442                	ld	s0,16(sp)
    8020074c:	64a2                	ld	s1,8(sp)
    8020074e:	6105                	addi	sp,sp,32
    80200750:	8082                	ret
    panic("release");
    80200752:	0000a517          	auipc	a0,0xa
    80200756:	c7e50513          	addi	a0,a0,-898 # 8020a3d0 <digits+0x50>
    8020075a:	00000097          	auipc	ra,0x0
    8020075e:	9ea080e7          	jalr	-1558(ra) # 80200144 <panic>

0000000080200762 <memset>:
#include "include/types.h"

void*
memset(void *dst, int c, uint n)
{
    80200762:	1141                	addi	sp,sp,-16
    80200764:	e422                	sd	s0,8(sp)
    80200766:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    80200768:	ca19                	beqz	a2,8020077e <memset+0x1c>
    8020076a:	87aa                	mv	a5,a0
    8020076c:	1602                	slli	a2,a2,0x20
    8020076e:	9201                	srli	a2,a2,0x20
    80200770:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80200774:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    80200778:	0785                	addi	a5,a5,1
    8020077a:	fee79de3          	bne	a5,a4,80200774 <memset+0x12>
  }
  return dst;
}
    8020077e:	6422                	ld	s0,8(sp)
    80200780:	0141                	addi	sp,sp,16
    80200782:	8082                	ret

0000000080200784 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    80200784:	1141                	addi	sp,sp,-16
    80200786:	e422                	sd	s0,8(sp)
    80200788:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
    8020078a:	ca05                	beqz	a2,802007ba <memcmp+0x36>
    8020078c:	fff6069b          	addiw	a3,a2,-1 # fff <_entry-0x801ff001>
    80200790:	1682                	slli	a3,a3,0x20
    80200792:	9281                	srli	a3,a3,0x20
    80200794:	0685                	addi	a3,a3,1
    80200796:	96aa                	add	a3,a3,a0
    if(*s1 != *s2)
    80200798:	00054783          	lbu	a5,0(a0)
    8020079c:	0005c703          	lbu	a4,0(a1)
    802007a0:	00e79863          	bne	a5,a4,802007b0 <memcmp+0x2c>
      return *s1 - *s2;
    s1++, s2++;
    802007a4:	0505                	addi	a0,a0,1
    802007a6:	0585                	addi	a1,a1,1
  while(n-- > 0){
    802007a8:	fed518e3          	bne	a0,a3,80200798 <memcmp+0x14>
  }

  return 0;
    802007ac:	4501                	li	a0,0
    802007ae:	a019                	j	802007b4 <memcmp+0x30>
      return *s1 - *s2;
    802007b0:	40e7853b          	subw	a0,a5,a4
}
    802007b4:	6422                	ld	s0,8(sp)
    802007b6:	0141                	addi	sp,sp,16
    802007b8:	8082                	ret
  return 0;
    802007ba:	4501                	li	a0,0
    802007bc:	bfe5                	j	802007b4 <memcmp+0x30>

00000000802007be <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
    802007be:	1141                	addi	sp,sp,-16
    802007c0:	e422                	sd	s0,8(sp)
    802007c2:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  s = src;
  d = dst;
  if(s < d && s + n > d){
    802007c4:	02a5e563          	bltu	a1,a0,802007ee <memmove+0x30>
    s += n;
    d += n;
    while(n-- > 0)
      *--d = *--s;
  } else
    while(n-- > 0)
    802007c8:	fff6069b          	addiw	a3,a2,-1
    802007cc:	ce11                	beqz	a2,802007e8 <memmove+0x2a>
    802007ce:	1682                	slli	a3,a3,0x20
    802007d0:	9281                	srli	a3,a3,0x20
    802007d2:	0685                	addi	a3,a3,1
    802007d4:	96ae                	add	a3,a3,a1
    802007d6:	87aa                	mv	a5,a0
      *d++ = *s++;
    802007d8:	0585                	addi	a1,a1,1
    802007da:	0785                	addi	a5,a5,1
    802007dc:	fff5c703          	lbu	a4,-1(a1)
    802007e0:	fee78fa3          	sb	a4,-1(a5)
    while(n-- > 0)
    802007e4:	fed59ae3          	bne	a1,a3,802007d8 <memmove+0x1a>

  return dst;
}
    802007e8:	6422                	ld	s0,8(sp)
    802007ea:	0141                	addi	sp,sp,16
    802007ec:	8082                	ret
  if(s < d && s + n > d){
    802007ee:	02061713          	slli	a4,a2,0x20
    802007f2:	9301                	srli	a4,a4,0x20
    802007f4:	00e587b3          	add	a5,a1,a4
    802007f8:	fcf578e3          	bgeu	a0,a5,802007c8 <memmove+0xa>
    d += n;
    802007fc:	972a                	add	a4,a4,a0
    while(n-- > 0)
    802007fe:	fff6069b          	addiw	a3,a2,-1
    80200802:	d27d                	beqz	a2,802007e8 <memmove+0x2a>
    80200804:	02069613          	slli	a2,a3,0x20
    80200808:	9201                	srli	a2,a2,0x20
    8020080a:	fff64613          	not	a2,a2
    8020080e:	963e                	add	a2,a2,a5
      *--d = *--s;
    80200810:	17fd                	addi	a5,a5,-1
    80200812:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc2fff>
    80200814:	0007c683          	lbu	a3,0(a5)
    80200818:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
    8020081c:	fef61ae3          	bne	a2,a5,80200810 <memmove+0x52>
    80200820:	b7e1                	j	802007e8 <memmove+0x2a>

0000000080200822 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
    80200822:	1141                	addi	sp,sp,-16
    80200824:	e406                	sd	ra,8(sp)
    80200826:	e022                	sd	s0,0(sp)
    80200828:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    8020082a:	00000097          	auipc	ra,0x0
    8020082e:	f94080e7          	jalr	-108(ra) # 802007be <memmove>
}
    80200832:	60a2                	ld	ra,8(sp)
    80200834:	6402                	ld	s0,0(sp)
    80200836:	0141                	addi	sp,sp,16
    80200838:	8082                	ret

000000008020083a <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    8020083a:	1141                	addi	sp,sp,-16
    8020083c:	e422                	sd	s0,8(sp)
    8020083e:	0800                	addi	s0,sp,16
  while(n > 0 && *p && *p == *q)
    80200840:	ce11                	beqz	a2,8020085c <strncmp+0x22>
    80200842:	00054783          	lbu	a5,0(a0)
    80200846:	cf89                	beqz	a5,80200860 <strncmp+0x26>
    80200848:	0005c703          	lbu	a4,0(a1)
    8020084c:	00f71a63          	bne	a4,a5,80200860 <strncmp+0x26>
    n--, p++, q++;
    80200850:	367d                	addiw	a2,a2,-1
    80200852:	0505                	addi	a0,a0,1
    80200854:	0585                	addi	a1,a1,1
  while(n > 0 && *p && *p == *q)
    80200856:	f675                	bnez	a2,80200842 <strncmp+0x8>
  if(n == 0)
    return 0;
    80200858:	4501                	li	a0,0
    8020085a:	a809                	j	8020086c <strncmp+0x32>
    8020085c:	4501                	li	a0,0
    8020085e:	a039                	j	8020086c <strncmp+0x32>
  if(n == 0)
    80200860:	ca09                	beqz	a2,80200872 <strncmp+0x38>
  return (uchar)*p - (uchar)*q;
    80200862:	00054503          	lbu	a0,0(a0)
    80200866:	0005c783          	lbu	a5,0(a1)
    8020086a:	9d1d                	subw	a0,a0,a5
}
    8020086c:	6422                	ld	s0,8(sp)
    8020086e:	0141                	addi	sp,sp,16
    80200870:	8082                	ret
    return 0;
    80200872:	4501                	li	a0,0
    80200874:	bfe5                	j	8020086c <strncmp+0x32>

0000000080200876 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
    80200876:	1141                	addi	sp,sp,-16
    80200878:	e422                	sd	s0,8(sp)
    8020087a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
    8020087c:	872a                	mv	a4,a0
    8020087e:	8832                	mv	a6,a2
    80200880:	367d                	addiw	a2,a2,-1
    80200882:	01005963          	blez	a6,80200894 <strncpy+0x1e>
    80200886:	0705                	addi	a4,a4,1
    80200888:	0005c783          	lbu	a5,0(a1)
    8020088c:	fef70fa3          	sb	a5,-1(a4)
    80200890:	0585                	addi	a1,a1,1
    80200892:	f7f5                	bnez	a5,8020087e <strncpy+0x8>
    ;
  while(n-- > 0)
    80200894:	86ba                	mv	a3,a4
    80200896:	00c05c63          	blez	a2,802008ae <strncpy+0x38>
    *s++ = 0;
    8020089a:	0685                	addi	a3,a3,1
    8020089c:	fe068fa3          	sb	zero,-1(a3)
  while(n-- > 0)
    802008a0:	40d707bb          	subw	a5,a4,a3
    802008a4:	37fd                	addiw	a5,a5,-1
    802008a6:	010787bb          	addw	a5,a5,a6
    802008aa:	fef048e3          	bgtz	a5,8020089a <strncpy+0x24>
  return os;
}
    802008ae:	6422                	ld	s0,8(sp)
    802008b0:	0141                	addi	sp,sp,16
    802008b2:	8082                	ret

00000000802008b4 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
    802008b4:	1141                	addi	sp,sp,-16
    802008b6:	e422                	sd	s0,8(sp)
    802008b8:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if(n <= 0)
    802008ba:	02c05363          	blez	a2,802008e0 <safestrcpy+0x2c>
    802008be:	fff6069b          	addiw	a3,a2,-1
    802008c2:	1682                	slli	a3,a3,0x20
    802008c4:	9281                	srli	a3,a3,0x20
    802008c6:	96ae                	add	a3,a3,a1
    802008c8:	87aa                	mv	a5,a0
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
    802008ca:	00d58963          	beq	a1,a3,802008dc <safestrcpy+0x28>
    802008ce:	0585                	addi	a1,a1,1
    802008d0:	0785                	addi	a5,a5,1
    802008d2:	fff5c703          	lbu	a4,-1(a1)
    802008d6:	fee78fa3          	sb	a4,-1(a5)
    802008da:	fb65                	bnez	a4,802008ca <safestrcpy+0x16>
    ;
  *s = 0;
    802008dc:	00078023          	sb	zero,0(a5)
  return os;
}
    802008e0:	6422                	ld	s0,8(sp)
    802008e2:	0141                	addi	sp,sp,16
    802008e4:	8082                	ret

00000000802008e6 <strlen>:

int
strlen(const char *s)
{
    802008e6:	1141                	addi	sp,sp,-16
    802008e8:	e422                	sd	s0,8(sp)
    802008ea:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    802008ec:	00054783          	lbu	a5,0(a0)
    802008f0:	cf91                	beqz	a5,8020090c <strlen+0x26>
    802008f2:	0505                	addi	a0,a0,1
    802008f4:	87aa                	mv	a5,a0
    802008f6:	4685                	li	a3,1
    802008f8:	9e89                	subw	a3,a3,a0
    802008fa:	00f6853b          	addw	a0,a3,a5
    802008fe:	0785                	addi	a5,a5,1
    80200900:	fff7c703          	lbu	a4,-1(a5)
    80200904:	fb7d                	bnez	a4,802008fa <strlen+0x14>
    ;
  return n;
}
    80200906:	6422                	ld	s0,8(sp)
    80200908:	0141                	addi	sp,sp,16
    8020090a:	8082                	ret
  for(n = 0; s[n]; n++)
    8020090c:	4501                	li	a0,0
    8020090e:	bfe5                	j	80200906 <strlen+0x20>

0000000080200910 <wnstr>:

// convert uchar string into wide char string 
void wnstr(wchar *dst, char const *src, int len) {
    80200910:	1141                	addi	sp,sp,-16
    80200912:	e422                	sd	s0,8(sp)
    80200914:	0800                	addi	s0,sp,16
  while (len -- && *src) {
    80200916:	c20d                	beqz	a2,80200938 <wnstr+0x28>
    80200918:	02061793          	slli	a5,a2,0x20
    8020091c:	01f7d613          	srli	a2,a5,0x1f
    80200920:	00c50733          	add	a4,a0,a2
    80200924:	0005c783          	lbu	a5,0(a1)
    80200928:	cb81                	beqz	a5,80200938 <wnstr+0x28>
    *(uchar*)dst = *src++;
    8020092a:	0585                	addi	a1,a1,1
    8020092c:	00f50023          	sb	a5,0(a0)
    dst ++;
    80200930:	0509                	addi	a0,a0,2
  while (len -- && *src) {
    80200932:	fee519e3          	bne	a0,a4,80200924 <wnstr+0x14>
    dst ++;
    80200936:	853a                	mv	a0,a4
  }

  *dst = 0;
    80200938:	00051023          	sh	zero,0(a0)
}
    8020093c:	6422                	ld	s0,8(sp)
    8020093e:	0141                	addi	sp,sp,16
    80200940:	8082                	ret

0000000080200942 <snstr>:

// convert wide char string into uchar string 
void snstr(char *dst, wchar const *src, int len) {
    80200942:	1141                	addi	sp,sp,-16
    80200944:	e422                	sd	s0,8(sp)
    80200946:	0800                	addi	s0,sp,16
  while (len -- && *src) {
    80200948:	fff6071b          	addiw	a4,a2,-1
    8020094c:	02061693          	slli	a3,a2,0x20
    80200950:	9281                	srli	a3,a3,0x20
    80200952:	96aa                	add	a3,a3,a0
    80200954:	c61d                	beqz	a2,80200982 <snstr+0x40>
    80200956:	0005d783          	lhu	a5,0(a1)
    8020095a:	cb89                	beqz	a5,8020096c <snstr+0x2a>
    *dst++ = (uchar)(*src & 0xff);
    8020095c:	0505                	addi	a0,a0,1
    8020095e:	fef50fa3          	sb	a5,-1(a0)
    src ++;
    80200962:	0589                	addi	a1,a1,2
  while (len -- && *src) {
    80200964:	377d                	addiw	a4,a4,-1
    80200966:	fed518e3          	bne	a0,a3,80200956 <snstr+0x14>
    *dst++ = (uchar)(*src & 0xff);
    8020096a:	8536                	mv	a0,a3
  }
  while(len-- > 0)
    8020096c:	02071793          	slli	a5,a4,0x20
    80200970:	9381                	srli	a5,a5,0x20
    80200972:	97aa                	add	a5,a5,a0
    80200974:	00e05763          	blez	a4,80200982 <snstr+0x40>
    *dst++ = 0;
    80200978:	0505                	addi	a0,a0,1
    8020097a:	fe050fa3          	sb	zero,-1(a0)
  while(len-- > 0)
    8020097e:	fea79de3          	bne	a5,a0,80200978 <snstr+0x36>
}
    80200982:	6422                	ld	s0,8(sp)
    80200984:	0141                	addi	sp,sp,16
    80200986:	8082                	ret

0000000080200988 <wcsncmp>:

int wcsncmp(wchar const *s1, wchar const *s2, int len) {
    80200988:	1141                	addi	sp,sp,-16
    8020098a:	e422                	sd	s0,8(sp)
    8020098c:	0800                	addi	s0,sp,16
    8020098e:	872a                	mv	a4,a0
  int ret = 0;

  while (len-- && *s1) {
    80200990:	02061793          	slli	a5,a2,0x20
    80200994:	01f7d613          	srli	a2,a5,0x1f
    80200998:	962e                	add	a2,a2,a1
    8020099a:	00c58f63          	beq	a1,a2,802009b8 <wcsncmp+0x30>
    8020099e:	00075783          	lhu	a5,0(a4)
    802009a2:	cb89                	beqz	a5,802009b4 <wcsncmp+0x2c>
    ret = (int)(*s1++ - *s2++);
    802009a4:	0709                	addi	a4,a4,2
    802009a6:	0589                	addi	a1,a1,2
    802009a8:	ffe5d683          	lhu	a3,-2(a1)
    802009ac:	40d7853b          	subw	a0,a5,a3
    if (ret) break;
    802009b0:	d56d                	beqz	a0,8020099a <wcsncmp+0x12>
    802009b2:	a021                	j	802009ba <wcsncmp+0x32>
    802009b4:	4501                	li	a0,0
    802009b6:	a011                	j	802009ba <wcsncmp+0x32>
    802009b8:	4501                	li	a0,0
  }

  return ret;
}
    802009ba:	6422                	ld	s0,8(sp)
    802009bc:	0141                	addi	sp,sp,16
    802009be:	8082                	ret

00000000802009c0 <strchr>:

char*
strchr(const char *s, char c)
{
    802009c0:	1141                	addi	sp,sp,-16
    802009c2:	e422                	sd	s0,8(sp)
    802009c4:	0800                	addi	s0,sp,16
  for(; *s; s++)
    802009c6:	00054783          	lbu	a5,0(a0)
    802009ca:	cb99                	beqz	a5,802009e0 <strchr+0x20>
    if(*s == c)
    802009cc:	00f58763          	beq	a1,a5,802009da <strchr+0x1a>
  for(; *s; s++)
    802009d0:	0505                	addi	a0,a0,1
    802009d2:	00054783          	lbu	a5,0(a0)
    802009d6:	fbfd                	bnez	a5,802009cc <strchr+0xc>
      return (char*)s;
  return 0;
    802009d8:	4501                	li	a0,0
    802009da:	6422                	ld	s0,8(sp)
    802009dc:	0141                	addi	sp,sp,16
    802009de:	8082                	ret
  return 0;
    802009e0:	4501                	li	a0,0
    802009e2:	bfe5                	j	802009da <strchr+0x1a>

00000000802009e4 <main>:

volatile static int started = 0;

void
main(unsigned long hartid, unsigned long dtb_pa)
{
    802009e4:	1101                	addi	sp,sp,-32
    802009e6:	ec06                	sd	ra,24(sp)
    802009e8:	e822                	sd	s0,16(sp)
    802009ea:	1000                	addi	s0,sp,32
  asm volatile("mv tp, %0" : : "r" (hartid & 0x1));
    802009ec:	00157793          	andi	a5,a0,1
    802009f0:	823e                	mv	tp,a5
    started = 1;
  }
  else
  {
    // hart 1
    while (started == 0)
    802009f2:	00016717          	auipc	a4,0x16
    802009f6:	65e70713          	addi	a4,a4,1630 # 80217050 <started>
  if (hartid == 0) {
    802009fa:	cd15                	beqz	a0,80200a36 <main+0x52>
    while (started == 0)
    802009fc:	431c                	lw	a5,0(a4)
    802009fe:	2781                	sext.w	a5,a5
    80200a00:	dff5                	beqz	a5,802009fc <main+0x18>
      ;
    __sync_synchronize();
    80200a02:	0ff0000f          	fence
    #ifdef DEBUG
    printf("hart %d enter main()...\n", hartid);
    #endif
    kvminithart();
    80200a06:	00000097          	auipc	ra,0x0
    80200a0a:	0de080e7          	jalr	222(ra) # 80200ae4 <kvminithart>
    trapinithart();
    80200a0e:	00002097          	auipc	ra,0x2
    80200a12:	014080e7          	jalr	20(ra) # 80202a22 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a16:	00007097          	auipc	ra,0x7
    80200a1a:	438080e7          	jalr	1080(ra) # 80207e4e <plicinithart>
    printf("hart 1 init done\n");
    80200a1e:	0000a517          	auipc	a0,0xa
    80200a22:	9d250513          	addi	a0,a0,-1582 # 8020a3f0 <digits+0x70>
    80200a26:	fffff097          	auipc	ra,0xfffff
    80200a2a:	768080e7          	jalr	1896(ra) # 8020018e <printf>
  }
  scheduler();
    80200a2e:	00001097          	auipc	ra,0x1
    80200a32:	7a8080e7          	jalr	1960(ra) # 802021d6 <scheduler>
    consoleinit();
    80200a36:	00008097          	auipc	ra,0x8
    80200a3a:	82a080e7          	jalr	-2006(ra) # 80208260 <consoleinit>
    printfinit();   // init a lock for printf 
    80200a3e:	00000097          	auipc	ra,0x0
    80200a42:	930080e7          	jalr	-1744(ra) # 8020036e <printfinit>
    print_logo();
    80200a46:	00000097          	auipc	ra,0x0
    80200a4a:	95a080e7          	jalr	-1702(ra) # 802003a0 <print_logo>
    kinit();         // physical page allocator
    80200a4e:	00000097          	auipc	ra,0x0
    80200a52:	ac0080e7          	jalr	-1344(ra) # 8020050e <kinit>
    kvminit();       // create kernel page table
    80200a56:	00000097          	auipc	ra,0x0
    80200a5a:	2d8080e7          	jalr	728(ra) # 80200d2e <kvminit>
    kvminithart();   // turn on paging
    80200a5e:	00000097          	auipc	ra,0x0
    80200a62:	086080e7          	jalr	134(ra) # 80200ae4 <kvminithart>
    timerinit();     // init a lock for timer
    80200a66:	00006097          	auipc	ra,0x6
    80200a6a:	9b8080e7          	jalr	-1608(ra) # 8020641e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a6e:	00002097          	auipc	ra,0x2
    80200a72:	fb4080e7          	jalr	-76(ra) # 80202a22 <trapinithart>
    procinit();
    80200a76:	00001097          	auipc	ra,0x1
    80200a7a:	0b6080e7          	jalr	182(ra) # 80201b2c <procinit>
    plicinit();
    80200a7e:	00007097          	auipc	ra,0x7
    80200a82:	3b8080e7          	jalr	952(ra) # 80207e36 <plicinit>
    plicinithart();
    80200a86:	00007097          	auipc	ra,0x7
    80200a8a:	3c8080e7          	jalr	968(ra) # 80207e4e <plicinithart>
    disk_init();
    80200a8e:	00006097          	auipc	ra,0x6
    80200a92:	a2c080e7          	jalr	-1492(ra) # 802064ba <disk_init>
    binit();         // buffer cache
    80200a96:	00003097          	auipc	ra,0x3
    80200a9a:	3c4080e7          	jalr	964(ra) # 80203e5a <binit>
    fileinit();      // file table
    80200a9e:	00003097          	auipc	ra,0x3
    80200aa2:	7c8080e7          	jalr	1992(ra) # 80204266 <fileinit>
    userinit();      // first user process
    80200aa6:	00001097          	auipc	ra,0x1
    80200aaa:	44e080e7          	jalr	1102(ra) # 80201ef4 <userinit>
    printf("hart 0 init done\n");
    80200aae:	0000a517          	auipc	a0,0xa
    80200ab2:	92a50513          	addi	a0,a0,-1750 # 8020a3d8 <digits+0x58>
    80200ab6:	fffff097          	auipc	ra,0xfffff
    80200aba:	6d8080e7          	jalr	1752(ra) # 8020018e <printf>
      unsigned long mask = 1 << i;
    80200abe:	4789                	li	a5,2
    80200ac0:	fef43423          	sd	a5,-24(s0)
	SBI_CALL_0(SBI_CLEAR_IPI);
}

static inline void sbi_send_ipi(const unsigned long *hart_mask)
{
	SBI_CALL_1(SBI_SEND_IPI, hart_mask);
    80200ac4:	fe840513          	addi	a0,s0,-24
    80200ac8:	4581                	li	a1,0
    80200aca:	4601                	li	a2,0
    80200acc:	4681                	li	a3,0
    80200ace:	4891                	li	a7,4
    80200ad0:	00000073          	ecall
    __sync_synchronize();
    80200ad4:	0ff0000f          	fence
    started = 1;
    80200ad8:	4785                	li	a5,1
    80200ada:	00016717          	auipc	a4,0x16
    80200ade:	56f72b23          	sw	a5,1398(a4) # 80217050 <started>
    80200ae2:	b7b1                	j	80200a2e <main+0x4a>

0000000080200ae4 <kvminithart>:

// Switch h/w page table register to the kernel's page table,
// and enable paging.
void
kvminithart()
{
    80200ae4:	1141                	addi	sp,sp,-16
    80200ae6:	e422                	sd	s0,8(sp)
    80200ae8:	0800                	addi	s0,sp,16
  w_satp(MAKE_SATP(kernel_pagetable));
    80200aea:	00016797          	auipc	a5,0x16
    80200aee:	56e7b783          	ld	a5,1390(a5) # 80217058 <kernel_pagetable>
    80200af2:	83b1                	srli	a5,a5,0xc
    80200af4:	577d                	li	a4,-1
    80200af6:	177e                	slli	a4,a4,0x3f
    80200af8:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80200afa:	18079073          	csrw	satp,a5
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  // asm volatile("sfence.vma zero, zero");
  asm volatile("sfence.vma");
    80200afe:	12000073          	sfence.vma
  // reg_info();
  sfence_vma();
  #ifdef DEBUG
  printf("kvminithart\n");
  #endif
}
    80200b02:	6422                	ld	s0,8(sp)
    80200b04:	0141                	addi	sp,sp,16
    80200b06:	8082                	ret

0000000080200b08 <walk>:
//   21..29 -- 9 bits of level-1 index.
//   12..20 -- 9 bits of level-0 index.
//    0..11 -- 12 bits of byte offset within the page.
pte_t *
walk(pagetable_t pagetable, uint64 va, int alloc)
{
    80200b08:	7139                	addi	sp,sp,-64
    80200b0a:	fc06                	sd	ra,56(sp)
    80200b0c:	f822                	sd	s0,48(sp)
    80200b0e:	f426                	sd	s1,40(sp)
    80200b10:	f04a                	sd	s2,32(sp)
    80200b12:	ec4e                	sd	s3,24(sp)
    80200b14:	e852                	sd	s4,16(sp)
    80200b16:	e456                	sd	s5,8(sp)
    80200b18:	e05a                	sd	s6,0(sp)
    80200b1a:	0080                	addi	s0,sp,64
    80200b1c:	84aa                	mv	s1,a0
    80200b1e:	89ae                	mv	s3,a1
    80200b20:	8ab2                	mv	s5,a2
  
  if(va >= MAXVA)
    80200b22:	57fd                	li	a5,-1
    80200b24:	83e9                	srli	a5,a5,0x1a
    80200b26:	4a79                	li	s4,30
    panic("walk");

  for(int level = 2; level > 0; level--) {
    80200b28:	4b31                	li	s6,12
  if(va >= MAXVA)
    80200b2a:	04b7f263          	bgeu	a5,a1,80200b6e <walk+0x66>
    panic("walk");
    80200b2e:	0000a517          	auipc	a0,0xa
    80200b32:	8da50513          	addi	a0,a0,-1830 # 8020a408 <digits+0x88>
    80200b36:	fffff097          	auipc	ra,0xfffff
    80200b3a:	60e080e7          	jalr	1550(ra) # 80200144 <panic>
    pte_t *pte = &pagetable[PX(level, va)];
    if(*pte & PTE_V) {
      pagetable = (pagetable_t)PTE2PA(*pte);
    } else {
      if(!alloc || (pagetable = (pde_t*)kalloc()) == NULL)
    80200b3e:	060a8663          	beqz	s5,80200baa <walk+0xa2>
    80200b42:	00000097          	auipc	ra,0x0
    80200b46:	a18080e7          	jalr	-1512(ra) # 8020055a <kalloc>
    80200b4a:	84aa                	mv	s1,a0
    80200b4c:	c529                	beqz	a0,80200b96 <walk+0x8e>
        return NULL;
      memset(pagetable, 0, PGSIZE);
    80200b4e:	6605                	lui	a2,0x1
    80200b50:	4581                	li	a1,0
    80200b52:	00000097          	auipc	ra,0x0
    80200b56:	c10080e7          	jalr	-1008(ra) # 80200762 <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    80200b5a:	00c4d793          	srli	a5,s1,0xc
    80200b5e:	07aa                	slli	a5,a5,0xa
    80200b60:	0017e793          	ori	a5,a5,1
    80200b64:	00f93023          	sd	a5,0(s2)
  for(int level = 2; level > 0; level--) {
    80200b68:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdc2ff7>
    80200b6a:	036a0063          	beq	s4,s6,80200b8a <walk+0x82>
    pte_t *pte = &pagetable[PX(level, va)];
    80200b6e:	0149d933          	srl	s2,s3,s4
    80200b72:	1ff97913          	andi	s2,s2,511
    80200b76:	090e                	slli	s2,s2,0x3
    80200b78:	9926                	add	s2,s2,s1
    if(*pte & PTE_V) {
    80200b7a:	00093483          	ld	s1,0(s2)
    80200b7e:	0014f793          	andi	a5,s1,1
    80200b82:	dfd5                	beqz	a5,80200b3e <walk+0x36>
      pagetable = (pagetable_t)PTE2PA(*pte);
    80200b84:	80a9                	srli	s1,s1,0xa
    80200b86:	04b2                	slli	s1,s1,0xc
    80200b88:	b7c5                	j	80200b68 <walk+0x60>
    }
  }
  return &pagetable[PX(0, va)];
    80200b8a:	00c9d513          	srli	a0,s3,0xc
    80200b8e:	1ff57513          	andi	a0,a0,511
    80200b92:	050e                	slli	a0,a0,0x3
    80200b94:	9526                	add	a0,a0,s1
}
    80200b96:	70e2                	ld	ra,56(sp)
    80200b98:	7442                	ld	s0,48(sp)
    80200b9a:	74a2                	ld	s1,40(sp)
    80200b9c:	7902                	ld	s2,32(sp)
    80200b9e:	69e2                	ld	s3,24(sp)
    80200ba0:	6a42                	ld	s4,16(sp)
    80200ba2:	6aa2                	ld	s5,8(sp)
    80200ba4:	6b02                	ld	s6,0(sp)
    80200ba6:	6121                	addi	sp,sp,64
    80200ba8:	8082                	ret
        return NULL;
    80200baa:	4501                	li	a0,0
    80200bac:	b7ed                	j	80200b96 <walk+0x8e>

0000000080200bae <walkaddr>:
walkaddr(pagetable_t pagetable, uint64 va)
{
  pte_t *pte;
  uint64 pa;

  if(va >= MAXVA)
    80200bae:	57fd                	li	a5,-1
    80200bb0:	83e9                	srli	a5,a5,0x1a
    80200bb2:	00b7f463          	bgeu	a5,a1,80200bba <walkaddr+0xc>
    return NULL;
    80200bb6:	4501                	li	a0,0
    return NULL;
  if((*pte & PTE_U) == 0)
    return NULL;
  pa = PTE2PA(*pte);
  return pa;
}
    80200bb8:	8082                	ret
{
    80200bba:	1141                	addi	sp,sp,-16
    80200bbc:	e406                	sd	ra,8(sp)
    80200bbe:	e022                	sd	s0,0(sp)
    80200bc0:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80200bc2:	4601                	li	a2,0
    80200bc4:	00000097          	auipc	ra,0x0
    80200bc8:	f44080e7          	jalr	-188(ra) # 80200b08 <walk>
  if(pte == 0)
    80200bcc:	c105                	beqz	a0,80200bec <walkaddr+0x3e>
  if((*pte & PTE_V) == 0)
    80200bce:	611c                	ld	a5,0(a0)
  if((*pte & PTE_U) == 0)
    80200bd0:	0117f693          	andi	a3,a5,17
    80200bd4:	4745                	li	a4,17
    return NULL;
    80200bd6:	4501                	li	a0,0
  if((*pte & PTE_U) == 0)
    80200bd8:	00e68663          	beq	a3,a4,80200be4 <walkaddr+0x36>
}
    80200bdc:	60a2                	ld	ra,8(sp)
    80200bde:	6402                	ld	s0,0(sp)
    80200be0:	0141                	addi	sp,sp,16
    80200be2:	8082                	ret
  pa = PTE2PA(*pte);
    80200be4:	83a9                	srli	a5,a5,0xa
    80200be6:	00c79513          	slli	a0,a5,0xc
  return pa;
    80200bea:	bfcd                	j	80200bdc <walkaddr+0x2e>
    return NULL;
    80200bec:	4501                	li	a0,0
    80200bee:	b7fd                	j	80200bdc <walkaddr+0x2e>

0000000080200bf0 <kwalkaddr>:
  return kwalkaddr(kernel_pagetable, va);
}

uint64
kwalkaddr(pagetable_t kpt, uint64 va)
{
    80200bf0:	1101                	addi	sp,sp,-32
    80200bf2:	ec06                	sd	ra,24(sp)
    80200bf4:	e822                	sd	s0,16(sp)
    80200bf6:	e426                	sd	s1,8(sp)
    80200bf8:	1000                	addi	s0,sp,32
  uint64 off = va % PGSIZE;
    80200bfa:	03459793          	slli	a5,a1,0x34
    80200bfe:	0347d493          	srli	s1,a5,0x34
  pte_t *pte;
  uint64 pa;
  
  pte = walk(kpt, va, 0);
    80200c02:	4601                	li	a2,0
    80200c04:	00000097          	auipc	ra,0x0
    80200c08:	f04080e7          	jalr	-252(ra) # 80200b08 <walk>
  if(pte == 0)
    80200c0c:	cd09                	beqz	a0,80200c26 <kwalkaddr+0x36>
    panic("kvmpa");
  if((*pte & PTE_V) == 0)
    80200c0e:	6108                	ld	a0,0(a0)
    80200c10:	00157793          	andi	a5,a0,1
    80200c14:	c38d                	beqz	a5,80200c36 <kwalkaddr+0x46>
    panic("kvmpa");
  pa = PTE2PA(*pte);
    80200c16:	8129                	srli	a0,a0,0xa
    80200c18:	0532                	slli	a0,a0,0xc
  return pa+off;
}
    80200c1a:	9526                	add	a0,a0,s1
    80200c1c:	60e2                	ld	ra,24(sp)
    80200c1e:	6442                	ld	s0,16(sp)
    80200c20:	64a2                	ld	s1,8(sp)
    80200c22:	6105                	addi	sp,sp,32
    80200c24:	8082                	ret
    panic("kvmpa");
    80200c26:	00009517          	auipc	a0,0x9
    80200c2a:	7ea50513          	addi	a0,a0,2026 # 8020a410 <digits+0x90>
    80200c2e:	fffff097          	auipc	ra,0xfffff
    80200c32:	516080e7          	jalr	1302(ra) # 80200144 <panic>
    panic("kvmpa");
    80200c36:	00009517          	auipc	a0,0x9
    80200c3a:	7da50513          	addi	a0,a0,2010 # 8020a410 <digits+0x90>
    80200c3e:	fffff097          	auipc	ra,0xfffff
    80200c42:	506080e7          	jalr	1286(ra) # 80200144 <panic>

0000000080200c46 <kvmpa>:
{
    80200c46:	1141                	addi	sp,sp,-16
    80200c48:	e406                	sd	ra,8(sp)
    80200c4a:	e022                	sd	s0,0(sp)
    80200c4c:	0800                	addi	s0,sp,16
    80200c4e:	85aa                	mv	a1,a0
  return kwalkaddr(kernel_pagetable, va);
    80200c50:	00016517          	auipc	a0,0x16
    80200c54:	40853503          	ld	a0,1032(a0) # 80217058 <kernel_pagetable>
    80200c58:	00000097          	auipc	ra,0x0
    80200c5c:	f98080e7          	jalr	-104(ra) # 80200bf0 <kwalkaddr>
}
    80200c60:	60a2                	ld	ra,8(sp)
    80200c62:	6402                	ld	s0,0(sp)
    80200c64:	0141                	addi	sp,sp,16
    80200c66:	8082                	ret

0000000080200c68 <mappages>:
// physical addresses starting at pa. va and size might not
// be page-aligned. Returns 0 on success, -1 if walk() couldn't
// allocate a needed page-table page.
int
mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa, int perm)
{
    80200c68:	715d                	addi	sp,sp,-80
    80200c6a:	e486                	sd	ra,72(sp)
    80200c6c:	e0a2                	sd	s0,64(sp)
    80200c6e:	fc26                	sd	s1,56(sp)
    80200c70:	f84a                	sd	s2,48(sp)
    80200c72:	f44e                	sd	s3,40(sp)
    80200c74:	f052                	sd	s4,32(sp)
    80200c76:	ec56                	sd	s5,24(sp)
    80200c78:	e85a                	sd	s6,16(sp)
    80200c7a:	e45e                	sd	s7,8(sp)
    80200c7c:	0880                	addi	s0,sp,80
    80200c7e:	8aaa                	mv	s5,a0
    80200c80:	8b3a                	mv	s6,a4
  uint64 a, last;
  pte_t *pte;

  a = PGROUNDDOWN(va);
    80200c82:	777d                	lui	a4,0xfffff
    80200c84:	00e5f7b3          	and	a5,a1,a4
  last = PGROUNDDOWN(va + size - 1);
    80200c88:	fff60993          	addi	s3,a2,-1 # fff <_entry-0x801ff001>
    80200c8c:	99ae                	add	s3,s3,a1
    80200c8e:	00e9f9b3          	and	s3,s3,a4
  a = PGROUNDDOWN(va);
    80200c92:	893e                	mv	s2,a5
    80200c94:	40f68a33          	sub	s4,a3,a5
    if(*pte & PTE_V)
      panic("remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if(a == last)
      break;
    a += PGSIZE;
    80200c98:	6b85                	lui	s7,0x1
    80200c9a:	012a04b3          	add	s1,s4,s2
    if((pte = walk(pagetable, a, 1)) == NULL)
    80200c9e:	4605                	li	a2,1
    80200ca0:	85ca                	mv	a1,s2
    80200ca2:	8556                	mv	a0,s5
    80200ca4:	00000097          	auipc	ra,0x0
    80200ca8:	e64080e7          	jalr	-412(ra) # 80200b08 <walk>
    80200cac:	c51d                	beqz	a0,80200cda <mappages+0x72>
    if(*pte & PTE_V)
    80200cae:	611c                	ld	a5,0(a0)
    80200cb0:	8b85                	andi	a5,a5,1
    80200cb2:	ef81                	bnez	a5,80200cca <mappages+0x62>
    *pte = PA2PTE(pa) | perm | PTE_V;
    80200cb4:	80b1                	srli	s1,s1,0xc
    80200cb6:	04aa                	slli	s1,s1,0xa
    80200cb8:	0164e4b3          	or	s1,s1,s6
    80200cbc:	0014e493          	ori	s1,s1,1
    80200cc0:	e104                	sd	s1,0(a0)
    if(a == last)
    80200cc2:	03390863          	beq	s2,s3,80200cf2 <mappages+0x8a>
    a += PGSIZE;
    80200cc6:	995e                	add	s2,s2,s7
    if((pte = walk(pagetable, a, 1)) == NULL)
    80200cc8:	bfc9                	j	80200c9a <mappages+0x32>
      panic("remap");
    80200cca:	00009517          	auipc	a0,0x9
    80200cce:	74e50513          	addi	a0,a0,1870 # 8020a418 <digits+0x98>
    80200cd2:	fffff097          	auipc	ra,0xfffff
    80200cd6:	472080e7          	jalr	1138(ra) # 80200144 <panic>
      return -1;
    80200cda:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    80200cdc:	60a6                	ld	ra,72(sp)
    80200cde:	6406                	ld	s0,64(sp)
    80200ce0:	74e2                	ld	s1,56(sp)
    80200ce2:	7942                	ld	s2,48(sp)
    80200ce4:	79a2                	ld	s3,40(sp)
    80200ce6:	7a02                	ld	s4,32(sp)
    80200ce8:	6ae2                	ld	s5,24(sp)
    80200cea:	6b42                	ld	s6,16(sp)
    80200cec:	6ba2                	ld	s7,8(sp)
    80200cee:	6161                	addi	sp,sp,80
    80200cf0:	8082                	ret
  return 0;
    80200cf2:	4501                	li	a0,0
    80200cf4:	b7e5                	j	80200cdc <mappages+0x74>

0000000080200cf6 <kvmmap>:
{
    80200cf6:	1141                	addi	sp,sp,-16
    80200cf8:	e406                	sd	ra,8(sp)
    80200cfa:	e022                	sd	s0,0(sp)
    80200cfc:	0800                	addi	s0,sp,16
    80200cfe:	8736                	mv	a4,a3
  if(mappages(kernel_pagetable, va, sz, pa, perm) != 0)
    80200d00:	86ae                	mv	a3,a1
    80200d02:	85aa                	mv	a1,a0
    80200d04:	00016517          	auipc	a0,0x16
    80200d08:	35453503          	ld	a0,852(a0) # 80217058 <kernel_pagetable>
    80200d0c:	00000097          	auipc	ra,0x0
    80200d10:	f5c080e7          	jalr	-164(ra) # 80200c68 <mappages>
    80200d14:	e509                	bnez	a0,80200d1e <kvmmap+0x28>
}
    80200d16:	60a2                	ld	ra,8(sp)
    80200d18:	6402                	ld	s0,0(sp)
    80200d1a:	0141                	addi	sp,sp,16
    80200d1c:	8082                	ret
    panic("kvmmap");
    80200d1e:	00009517          	auipc	a0,0x9
    80200d22:	70250513          	addi	a0,a0,1794 # 8020a420 <digits+0xa0>
    80200d26:	fffff097          	auipc	ra,0xfffff
    80200d2a:	41e080e7          	jalr	1054(ra) # 80200144 <panic>

0000000080200d2e <kvminit>:
{
    80200d2e:	1101                	addi	sp,sp,-32
    80200d30:	ec06                	sd	ra,24(sp)
    80200d32:	e822                	sd	s0,16(sp)
    80200d34:	e426                	sd	s1,8(sp)
    80200d36:	1000                	addi	s0,sp,32
  kernel_pagetable = (pagetable_t) kalloc();
    80200d38:	00000097          	auipc	ra,0x0
    80200d3c:	822080e7          	jalr	-2014(ra) # 8020055a <kalloc>
    80200d40:	00016717          	auipc	a4,0x16
    80200d44:	30a73c23          	sd	a0,792(a4) # 80217058 <kernel_pagetable>
  memset(kernel_pagetable, 0, PGSIZE);
    80200d48:	6605                	lui	a2,0x1
    80200d4a:	4581                	li	a1,0
    80200d4c:	00000097          	auipc	ra,0x0
    80200d50:	a16080e7          	jalr	-1514(ra) # 80200762 <memset>
  kvmmap(UART_V, UART, PGSIZE, PTE_R | PTE_W);
    80200d54:	4699                	li	a3,6
    80200d56:	6605                	lui	a2,0x1
    80200d58:	100005b7          	lui	a1,0x10000
    80200d5c:	3f100513          	li	a0,1009
    80200d60:	0572                	slli	a0,a0,0x1c
    80200d62:	00000097          	auipc	ra,0x0
    80200d66:	f94080e7          	jalr	-108(ra) # 80200cf6 <kvmmap>
  kvmmap(VIRTIO0_V, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80200d6a:	4699                	li	a3,6
    80200d6c:	6605                	lui	a2,0x1
    80200d6e:	100015b7          	lui	a1,0x10001
    80200d72:	03f10537          	lui	a0,0x3f10
    80200d76:	0505                	addi	a0,a0,1 # 3f10001 <_entry-0x7c2effff>
    80200d78:	0532                	slli	a0,a0,0xc
    80200d7a:	00000097          	auipc	ra,0x0
    80200d7e:	f7c080e7          	jalr	-132(ra) # 80200cf6 <kvmmap>
  kvmmap(CLINT_V, CLINT, 0x10000, PTE_R | PTE_W);
    80200d82:	4699                	li	a3,6
    80200d84:	6641                	lui	a2,0x10
    80200d86:	020005b7          	lui	a1,0x2000
    80200d8a:	01f81537          	lui	a0,0x1f81
    80200d8e:	0536                	slli	a0,a0,0xd
    80200d90:	00000097          	auipc	ra,0x0
    80200d94:	f66080e7          	jalr	-154(ra) # 80200cf6 <kvmmap>
  kvmmap(PLIC_V, PLIC, 0x4000, PTE_R | PTE_W);
    80200d98:	4699                	li	a3,6
    80200d9a:	6611                	lui	a2,0x4
    80200d9c:	0c0005b7          	lui	a1,0xc000
    80200da0:	00fc3537          	lui	a0,0xfc3
    80200da4:	053a                	slli	a0,a0,0xe
    80200da6:	00000097          	auipc	ra,0x0
    80200daa:	f50080e7          	jalr	-176(ra) # 80200cf6 <kvmmap>
  kvmmap(PLIC_V + 0x200000, PLIC + 0x200000, 0x4000, PTE_R | PTE_W);
    80200dae:	4699                	li	a3,6
    80200db0:	6611                	lui	a2,0x4
    80200db2:	0c2005b7          	lui	a1,0xc200
    80200db6:	1f861537          	lui	a0,0x1f861
    80200dba:	0526                	slli	a0,a0,0x9
    80200dbc:	00000097          	auipc	ra,0x0
    80200dc0:	f3a080e7          	jalr	-198(ra) # 80200cf6 <kvmmap>
  kvmmap(KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    80200dc4:	0000e497          	auipc	s1,0xe
    80200dc8:	fc44b483          	ld	s1,-60(s1) # 8020ed88 <_GLOBAL_OFFSET_TABLE_+0x20>
    80200dcc:	46a9                	li	a3,10
    80200dce:	bff00613          	li	a2,-1025
    80200dd2:	0656                	slli	a2,a2,0x15
    80200dd4:	9626                	add	a2,a2,s1
    80200dd6:	40100593          	li	a1,1025
    80200dda:	05d6                	slli	a1,a1,0x15
    80200ddc:	852e                	mv	a0,a1
    80200dde:	00000097          	auipc	ra,0x0
    80200de2:	f18080e7          	jalr	-232(ra) # 80200cf6 <kvmmap>
  kvmmap((uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext, PTE_R | PTE_W);
    80200de6:	4699                	li	a3,6
    80200de8:	40300613          	li	a2,1027
    80200dec:	0656                	slli	a2,a2,0x15
    80200dee:	8e05                	sub	a2,a2,s1
    80200df0:	85a6                	mv	a1,s1
    80200df2:	8526                	mv	a0,s1
    80200df4:	00000097          	auipc	ra,0x0
    80200df8:	f02080e7          	jalr	-254(ra) # 80200cf6 <kvmmap>
  kvmmap(TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    80200dfc:	46a9                	li	a3,10
    80200dfe:	6605                	lui	a2,0x1
    80200e00:	0000e597          	auipc	a1,0xe
    80200e04:	f705b583          	ld	a1,-144(a1) # 8020ed70 <_GLOBAL_OFFSET_TABLE_+0x8>
    80200e08:	04000537          	lui	a0,0x4000
    80200e0c:	157d                	addi	a0,a0,-1 # 3ffffff <_entry-0x7c200001>
    80200e0e:	0532                	slli	a0,a0,0xc
    80200e10:	00000097          	auipc	ra,0x0
    80200e14:	ee6080e7          	jalr	-282(ra) # 80200cf6 <kvmmap>
}
    80200e18:	60e2                	ld	ra,24(sp)
    80200e1a:	6442                	ld	s0,16(sp)
    80200e1c:	64a2                	ld	s1,8(sp)
    80200e1e:	6105                	addi	sp,sp,32
    80200e20:	8082                	ret

0000000080200e22 <vmunmap>:
// Remove npages of mappings starting from va. va must be
// page-aligned. The mappings must exist.
// Optionally free the physical memory.
void
vmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free)
{
    80200e22:	715d                	addi	sp,sp,-80
    80200e24:	e486                	sd	ra,72(sp)
    80200e26:	e0a2                	sd	s0,64(sp)
    80200e28:	fc26                	sd	s1,56(sp)
    80200e2a:	f84a                	sd	s2,48(sp)
    80200e2c:	f44e                	sd	s3,40(sp)
    80200e2e:	f052                	sd	s4,32(sp)
    80200e30:	ec56                	sd	s5,24(sp)
    80200e32:	e85a                	sd	s6,16(sp)
    80200e34:	e45e                	sd	s7,8(sp)
    80200e36:	0880                	addi	s0,sp,80
  uint64 a;
  pte_t *pte;

  if((va % PGSIZE) != 0)
    80200e38:	03459793          	slli	a5,a1,0x34
    80200e3c:	e795                	bnez	a5,80200e68 <vmunmap+0x46>
    80200e3e:	89aa                	mv	s3,a0
    80200e40:	84ae                	mv	s1,a1
    80200e42:	8b36                	mv	s6,a3
    panic("vmunmap: not aligned");

  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e44:	0632                	slli	a2,a2,0xc
    80200e46:	00b60a33          	add	s4,a2,a1
    if (pte == 0 || (*pte & PTE_V) == 0) continue;
    if((pte = walk(pagetable, a, 0)) == 0)
      panic("vmunmap: walk");
    if((*pte & PTE_V) == 0)
      panic("vmunmap: not mapped");
    if(PTE_FLAGS(*pte) == PTE_V)
    80200e4a:	4b85                	li	s7,1
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e4c:	6a85                	lui	s5,0x1
    80200e4e:	0745e263          	bltu	a1,s4,80200eb2 <vmunmap+0x90>
      uint64 pa = PTE2PA(*pte);
      kfree((void*)pa);
    }
    *pte = 0;
  }
}
    80200e52:	60a6                	ld	ra,72(sp)
    80200e54:	6406                	ld	s0,64(sp)
    80200e56:	74e2                	ld	s1,56(sp)
    80200e58:	7942                	ld	s2,48(sp)
    80200e5a:	79a2                	ld	s3,40(sp)
    80200e5c:	7a02                	ld	s4,32(sp)
    80200e5e:	6ae2                	ld	s5,24(sp)
    80200e60:	6b42                	ld	s6,16(sp)
    80200e62:	6ba2                	ld	s7,8(sp)
    80200e64:	6161                	addi	sp,sp,80
    80200e66:	8082                	ret
    panic("vmunmap: not aligned");
    80200e68:	00009517          	auipc	a0,0x9
    80200e6c:	5c050513          	addi	a0,a0,1472 # 8020a428 <digits+0xa8>
    80200e70:	fffff097          	auipc	ra,0xfffff
    80200e74:	2d4080e7          	jalr	724(ra) # 80200144 <panic>
      panic("vmunmap: walk");
    80200e78:	00009517          	auipc	a0,0x9
    80200e7c:	5c850513          	addi	a0,a0,1480 # 8020a440 <digits+0xc0>
    80200e80:	fffff097          	auipc	ra,0xfffff
    80200e84:	2c4080e7          	jalr	708(ra) # 80200144 <panic>
      panic("vmunmap: not mapped");
    80200e88:	00009517          	auipc	a0,0x9
    80200e8c:	5c850513          	addi	a0,a0,1480 # 8020a450 <digits+0xd0>
    80200e90:	fffff097          	auipc	ra,0xfffff
    80200e94:	2b4080e7          	jalr	692(ra) # 80200144 <panic>
      panic("vmunmap: not a leaf");
    80200e98:	00009517          	auipc	a0,0x9
    80200e9c:	5d050513          	addi	a0,a0,1488 # 8020a468 <digits+0xe8>
    80200ea0:	fffff097          	auipc	ra,0xfffff
    80200ea4:	2a4080e7          	jalr	676(ra) # 80200144 <panic>
    *pte = 0;
    80200ea8:	00093023          	sd	zero,0(s2)
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200eac:	94d6                	add	s1,s1,s5
    80200eae:	fb44f2e3          	bgeu	s1,s4,80200e52 <vmunmap+0x30>
    pte = walk(pagetable, a, 0);
    80200eb2:	4601                	li	a2,0
    80200eb4:	85a6                	mv	a1,s1
    80200eb6:	854e                	mv	a0,s3
    80200eb8:	00000097          	auipc	ra,0x0
    80200ebc:	c50080e7          	jalr	-944(ra) # 80200b08 <walk>
    if (pte == 0 || (*pte & PTE_V) == 0) continue;
    80200ec0:	d575                	beqz	a0,80200eac <vmunmap+0x8a>
    80200ec2:	611c                	ld	a5,0(a0)
    80200ec4:	8b85                	andi	a5,a5,1
    80200ec6:	d3fd                	beqz	a5,80200eac <vmunmap+0x8a>
    if((pte = walk(pagetable, a, 0)) == 0)
    80200ec8:	4601                	li	a2,0
    80200eca:	85a6                	mv	a1,s1
    80200ecc:	854e                	mv	a0,s3
    80200ece:	00000097          	auipc	ra,0x0
    80200ed2:	c3a080e7          	jalr	-966(ra) # 80200b08 <walk>
    80200ed6:	892a                	mv	s2,a0
    80200ed8:	d145                	beqz	a0,80200e78 <vmunmap+0x56>
    if((*pte & PTE_V) == 0)
    80200eda:	6108                	ld	a0,0(a0)
    80200edc:	00157793          	andi	a5,a0,1
    80200ee0:	d7c5                	beqz	a5,80200e88 <vmunmap+0x66>
    if(PTE_FLAGS(*pte) == PTE_V)
    80200ee2:	3ff57793          	andi	a5,a0,1023
    80200ee6:	fb7789e3          	beq	a5,s7,80200e98 <vmunmap+0x76>
    if(do_free){
    80200eea:	fa0b0fe3          	beqz	s6,80200ea8 <vmunmap+0x86>
      uint64 pa = PTE2PA(*pte);
    80200eee:	8129                	srli	a0,a0,0xa
      kfree((void*)pa);
    80200ef0:	0532                	slli	a0,a0,0xc
    80200ef2:	fffff097          	auipc	ra,0xfffff
    80200ef6:	54e080e7          	jalr	1358(ra) # 80200440 <kfree>
    80200efa:	b77d                	j	80200ea8 <vmunmap+0x86>

0000000080200efc <uvmcreate>:

// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    80200efc:	1101                	addi	sp,sp,-32
    80200efe:	ec06                	sd	ra,24(sp)
    80200f00:	e822                	sd	s0,16(sp)
    80200f02:	e426                	sd	s1,8(sp)
    80200f04:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t) kalloc();
    80200f06:	fffff097          	auipc	ra,0xfffff
    80200f0a:	654080e7          	jalr	1620(ra) # 8020055a <kalloc>
    80200f0e:	84aa                	mv	s1,a0
  if(pagetable == NULL)
    80200f10:	c519                	beqz	a0,80200f1e <uvmcreate+0x22>
    return NULL;
  memset(pagetable, 0, PGSIZE);
    80200f12:	6605                	lui	a2,0x1
    80200f14:	4581                	li	a1,0
    80200f16:	00000097          	auipc	ra,0x0
    80200f1a:	84c080e7          	jalr	-1972(ra) # 80200762 <memset>
  return pagetable;
}
    80200f1e:	8526                	mv	a0,s1
    80200f20:	60e2                	ld	ra,24(sp)
    80200f22:	6442                	ld	s0,16(sp)
    80200f24:	64a2                	ld	s1,8(sp)
    80200f26:	6105                	addi	sp,sp,32
    80200f28:	8082                	ret

0000000080200f2a <uvminit>:
// Load the user initcode into address 0 of pagetable,
// for the very first process.
// sz must be less than a page.
void
uvminit(pagetable_t pagetable, pagetable_t kpagetable, uchar *src, uint sz)
{
    80200f2a:	7139                	addi	sp,sp,-64
    80200f2c:	fc06                	sd	ra,56(sp)
    80200f2e:	f822                	sd	s0,48(sp)
    80200f30:	f426                	sd	s1,40(sp)
    80200f32:	f04a                	sd	s2,32(sp)
    80200f34:	ec4e                	sd	s3,24(sp)
    80200f36:	e852                	sd	s4,16(sp)
    80200f38:	e456                	sd	s5,8(sp)
    80200f3a:	0080                	addi	s0,sp,64
  char *mem;

  if(sz >= PGSIZE)
    80200f3c:	6785                	lui	a5,0x1
    80200f3e:	06f6f363          	bgeu	a3,a5,80200fa4 <uvminit+0x7a>
    80200f42:	8aaa                	mv	s5,a0
    80200f44:	8a2e                	mv	s4,a1
    80200f46:	89b2                	mv	s3,a2
    80200f48:	8936                	mv	s2,a3
    panic("inituvm: more than a page");
  mem = kalloc();
    80200f4a:	fffff097          	auipc	ra,0xfffff
    80200f4e:	610080e7          	jalr	1552(ra) # 8020055a <kalloc>
    80200f52:	84aa                	mv	s1,a0
  // printf("[uvminit]kalloc: %p\n", mem);
  memset(mem, 0, PGSIZE);
    80200f54:	6605                	lui	a2,0x1
    80200f56:	4581                	li	a1,0
    80200f58:	00000097          	auipc	ra,0x0
    80200f5c:	80a080e7          	jalr	-2038(ra) # 80200762 <memset>
  mappages(pagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X|PTE_U);
    80200f60:	4779                	li	a4,30
    80200f62:	86a6                	mv	a3,s1
    80200f64:	6605                	lui	a2,0x1
    80200f66:	4581                	li	a1,0
    80200f68:	8556                	mv	a0,s5
    80200f6a:	00000097          	auipc	ra,0x0
    80200f6e:	cfe080e7          	jalr	-770(ra) # 80200c68 <mappages>
  mappages(kpagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X);
    80200f72:	4739                	li	a4,14
    80200f74:	86a6                	mv	a3,s1
    80200f76:	6605                	lui	a2,0x1
    80200f78:	4581                	li	a1,0
    80200f7a:	8552                	mv	a0,s4
    80200f7c:	00000097          	auipc	ra,0x0
    80200f80:	cec080e7          	jalr	-788(ra) # 80200c68 <mappages>
  memmove(mem, src, sz);
    80200f84:	864a                	mv	a2,s2
    80200f86:	85ce                	mv	a1,s3
    80200f88:	8526                	mv	a0,s1
    80200f8a:	00000097          	auipc	ra,0x0
    80200f8e:	834080e7          	jalr	-1996(ra) # 802007be <memmove>
  // for (int i = 0; i < sz; i ++) {
  //   printf("[uvminit]mem: %p, %x\n", mem + i, mem[i]);
  // }
}
    80200f92:	70e2                	ld	ra,56(sp)
    80200f94:	7442                	ld	s0,48(sp)
    80200f96:	74a2                	ld	s1,40(sp)
    80200f98:	7902                	ld	s2,32(sp)
    80200f9a:	69e2                	ld	s3,24(sp)
    80200f9c:	6a42                	ld	s4,16(sp)
    80200f9e:	6aa2                	ld	s5,8(sp)
    80200fa0:	6121                	addi	sp,sp,64
    80200fa2:	8082                	ret
    panic("inituvm: more than a page");
    80200fa4:	00009517          	auipc	a0,0x9
    80200fa8:	4dc50513          	addi	a0,a0,1244 # 8020a480 <digits+0x100>
    80200fac:	fffff097          	auipc	ra,0xfffff
    80200fb0:	198080e7          	jalr	408(ra) # 80200144 <panic>

0000000080200fb4 <uvmdealloc>:
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, pagetable_t kpagetable, uint64 oldsz, uint64 newsz)
{
    80200fb4:	7179                	addi	sp,sp,-48
    80200fb6:	f406                	sd	ra,40(sp)
    80200fb8:	f022                	sd	s0,32(sp)
    80200fba:	ec26                	sd	s1,24(sp)
    80200fbc:	e84a                	sd	s2,16(sp)
    80200fbe:	e44e                	sd	s3,8(sp)
    80200fc0:	e052                	sd	s4,0(sp)
    80200fc2:	1800                	addi	s0,sp,48
  if(newsz >= oldsz)
    return oldsz;
    80200fc4:	8932                	mv	s2,a2
  if(newsz >= oldsz)
    80200fc6:	02c6f063          	bgeu	a3,a2,80200fe6 <uvmdealloc+0x32>
    80200fca:	89aa                	mv	s3,a0
    80200fcc:	852e                	mv	a0,a1
    80200fce:	8936                	mv	s2,a3

  if(PGROUNDUP(newsz) < PGROUNDUP(oldsz)){
    80200fd0:	6785                	lui	a5,0x1
    80200fd2:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80200fd4:	00f68a33          	add	s4,a3,a5
    80200fd8:	777d                	lui	a4,0xfffff
    80200fda:	00ea7a33          	and	s4,s4,a4
    80200fde:	963e                	add	a2,a2,a5
    80200fe0:	8e79                	and	a2,a2,a4
    80200fe2:	00ca6b63          	bltu	s4,a2,80200ff8 <uvmdealloc+0x44>
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
}
    80200fe6:	854a                	mv	a0,s2
    80200fe8:	70a2                	ld	ra,40(sp)
    80200fea:	7402                	ld	s0,32(sp)
    80200fec:	64e2                	ld	s1,24(sp)
    80200fee:	6942                	ld	s2,16(sp)
    80200ff0:	69a2                	ld	s3,8(sp)
    80200ff2:	6a02                	ld	s4,0(sp)
    80200ff4:	6145                	addi	sp,sp,48
    80200ff6:	8082                	ret
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    80200ff8:	414604b3          	sub	s1,a2,s4
    80200ffc:	80b1                	srli	s1,s1,0xc
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    80200ffe:	2481                	sext.w	s1,s1
    80201000:	4681                	li	a3,0
    80201002:	8626                	mv	a2,s1
    80201004:	85d2                	mv	a1,s4
    80201006:	00000097          	auipc	ra,0x0
    8020100a:	e1c080e7          	jalr	-484(ra) # 80200e22 <vmunmap>
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    8020100e:	4685                	li	a3,1
    80201010:	8626                	mv	a2,s1
    80201012:	85d2                	mv	a1,s4
    80201014:	854e                	mv	a0,s3
    80201016:	00000097          	auipc	ra,0x0
    8020101a:	e0c080e7          	jalr	-500(ra) # 80200e22 <vmunmap>
    8020101e:	b7e1                	j	80200fe6 <uvmdealloc+0x32>

0000000080201020 <uvmalloc>:
  if(newsz < oldsz)
    80201020:	0ec6e763          	bltu	a3,a2,8020110e <uvmalloc+0xee>
{
    80201024:	7139                	addi	sp,sp,-64
    80201026:	fc06                	sd	ra,56(sp)
    80201028:	f822                	sd	s0,48(sp)
    8020102a:	f426                	sd	s1,40(sp)
    8020102c:	f04a                	sd	s2,32(sp)
    8020102e:	ec4e                	sd	s3,24(sp)
    80201030:	e852                	sd	s4,16(sp)
    80201032:	e456                	sd	s5,8(sp)
    80201034:	e05a                	sd	s6,0(sp)
    80201036:	0080                	addi	s0,sp,64
    80201038:	8a2a                	mv	s4,a0
    8020103a:	8aae                	mv	s5,a1
    8020103c:	8b36                	mv	s6,a3
  oldsz = PGROUNDUP(oldsz);
    8020103e:	6785                	lui	a5,0x1
    80201040:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80201042:	963e                	add	a2,a2,a5
    80201044:	77fd                	lui	a5,0xfffff
    80201046:	00f679b3          	and	s3,a2,a5
  for(a = oldsz; a < newsz; a += PGSIZE){
    8020104a:	0cd9f463          	bgeu	s3,a3,80201112 <uvmalloc+0xf2>
    8020104e:	894e                	mv	s2,s3
    mem = kalloc();
    80201050:	fffff097          	auipc	ra,0xfffff
    80201054:	50a080e7          	jalr	1290(ra) # 8020055a <kalloc>
    80201058:	84aa                	mv	s1,a0
    if(mem == NULL){
    8020105a:	c129                	beqz	a0,8020109c <uvmalloc+0x7c>
    memset(mem, 0, PGSIZE);
    8020105c:	6605                	lui	a2,0x1
    8020105e:	4581                	li	a1,0
    80201060:	fffff097          	auipc	ra,0xfffff
    80201064:	702080e7          	jalr	1794(ra) # 80200762 <memset>
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R|PTE_U) != 0) {
    80201068:	4779                	li	a4,30
    8020106a:	86a6                	mv	a3,s1
    8020106c:	6605                	lui	a2,0x1
    8020106e:	85ca                	mv	a1,s2
    80201070:	8552                	mv	a0,s4
    80201072:	00000097          	auipc	ra,0x0
    80201076:	bf6080e7          	jalr	-1034(ra) # 80200c68 <mappages>
    8020107a:	e521                	bnez	a0,802010c2 <uvmalloc+0xa2>
    if (mappages(kpagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R) != 0){
    8020107c:	4739                	li	a4,14
    8020107e:	86a6                	mv	a3,s1
    80201080:	6605                	lui	a2,0x1
    80201082:	85ca                	mv	a1,s2
    80201084:	8556                	mv	a0,s5
    80201086:	00000097          	auipc	ra,0x0
    8020108a:	be2080e7          	jalr	-1054(ra) # 80200c68 <mappages>
    8020108e:	e929                	bnez	a0,802010e0 <uvmalloc+0xc0>
  for(a = oldsz; a < newsz; a += PGSIZE){
    80201090:	6785                	lui	a5,0x1
    80201092:	993e                	add	s2,s2,a5
    80201094:	fb696ee3          	bltu	s2,s6,80201050 <uvmalloc+0x30>
  return newsz;
    80201098:	855a                	mv	a0,s6
    8020109a:	a811                	j	802010ae <uvmalloc+0x8e>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    8020109c:	86ce                	mv	a3,s3
    8020109e:	864a                	mv	a2,s2
    802010a0:	85d6                	mv	a1,s5
    802010a2:	8552                	mv	a0,s4
    802010a4:	00000097          	auipc	ra,0x0
    802010a8:	f10080e7          	jalr	-240(ra) # 80200fb4 <uvmdealloc>
      return 0;
    802010ac:	4501                	li	a0,0
}
    802010ae:	70e2                	ld	ra,56(sp)
    802010b0:	7442                	ld	s0,48(sp)
    802010b2:	74a2                	ld	s1,40(sp)
    802010b4:	7902                	ld	s2,32(sp)
    802010b6:	69e2                	ld	s3,24(sp)
    802010b8:	6a42                	ld	s4,16(sp)
    802010ba:	6aa2                	ld	s5,8(sp)
    802010bc:	6b02                	ld	s6,0(sp)
    802010be:	6121                	addi	sp,sp,64
    802010c0:	8082                	ret
      kfree(mem);
    802010c2:	8526                	mv	a0,s1
    802010c4:	fffff097          	auipc	ra,0xfffff
    802010c8:	37c080e7          	jalr	892(ra) # 80200440 <kfree>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    802010cc:	86ce                	mv	a3,s3
    802010ce:	864a                	mv	a2,s2
    802010d0:	85d6                	mv	a1,s5
    802010d2:	8552                	mv	a0,s4
    802010d4:	00000097          	auipc	ra,0x0
    802010d8:	ee0080e7          	jalr	-288(ra) # 80200fb4 <uvmdealloc>
      return 0;
    802010dc:	4501                	li	a0,0
    802010de:	bfc1                	j	802010ae <uvmalloc+0x8e>
      int npages = (a - oldsz) / PGSIZE;
    802010e0:	41390633          	sub	a2,s2,s3
    802010e4:	8231                	srli	a2,a2,0xc
    802010e6:	0006049b          	sext.w	s1,a2
      vmunmap(pagetable, oldsz, npages + 1, 1);   // plus the page allocated above.
    802010ea:	4685                	li	a3,1
    802010ec:	2605                	addiw	a2,a2,1 # 1001 <_entry-0x801fefff>
    802010ee:	85ce                	mv	a1,s3
    802010f0:	8552                	mv	a0,s4
    802010f2:	00000097          	auipc	ra,0x0
    802010f6:	d30080e7          	jalr	-720(ra) # 80200e22 <vmunmap>
      vmunmap(kpagetable, oldsz, npages, 0);
    802010fa:	4681                	li	a3,0
    802010fc:	8626                	mv	a2,s1
    802010fe:	85ce                	mv	a1,s3
    80201100:	8556                	mv	a0,s5
    80201102:	00000097          	auipc	ra,0x0
    80201106:	d20080e7          	jalr	-736(ra) # 80200e22 <vmunmap>
      return 0;
    8020110a:	4501                	li	a0,0
    8020110c:	b74d                	j	802010ae <uvmalloc+0x8e>
    return oldsz;
    8020110e:	8532                	mv	a0,a2
}
    80201110:	8082                	ret
  return newsz;
    80201112:	8536                	mv	a0,a3
    80201114:	bf69                	j	802010ae <uvmalloc+0x8e>

0000000080201116 <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    80201116:	7179                	addi	sp,sp,-48
    80201118:	f406                	sd	ra,40(sp)
    8020111a:	f022                	sd	s0,32(sp)
    8020111c:	ec26                	sd	s1,24(sp)
    8020111e:	e84a                	sd	s2,16(sp)
    80201120:	e44e                	sd	s3,8(sp)
    80201122:	e052                	sd	s4,0(sp)
    80201124:	1800                	addi	s0,sp,48
    80201126:	8a2a                	mv	s4,a0
  // there are 2^9 = 512 PTEs in a page table.
  for(int i = 0; i < 512; i++){
    80201128:	84aa                	mv	s1,a0
    8020112a:	6905                	lui	s2,0x1
    8020112c:	992a                	add	s2,s2,a0
    pte_t pte = pagetable[i];
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    8020112e:	4985                	li	s3,1
    80201130:	a829                	j	8020114a <freewalk+0x34>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
    80201132:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    80201134:	00c79513          	slli	a0,a5,0xc
    80201138:	00000097          	auipc	ra,0x0
    8020113c:	fde080e7          	jalr	-34(ra) # 80201116 <freewalk>
      pagetable[i] = 0;
    80201140:	0004b023          	sd	zero,0(s1)
  for(int i = 0; i < 512; i++){
    80201144:	04a1                	addi	s1,s1,8
    80201146:	03248163          	beq	s1,s2,80201168 <freewalk+0x52>
    pte_t pte = pagetable[i];
    8020114a:	609c                	ld	a5,0(s1)
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    8020114c:	00f7f713          	andi	a4,a5,15
    80201150:	ff3701e3          	beq	a4,s3,80201132 <freewalk+0x1c>
    } else if(pte & PTE_V){
    80201154:	8b85                	andi	a5,a5,1
    80201156:	d7fd                	beqz	a5,80201144 <freewalk+0x2e>
      panic("freewalk: leaf");
    80201158:	00009517          	auipc	a0,0x9
    8020115c:	34850513          	addi	a0,a0,840 # 8020a4a0 <digits+0x120>
    80201160:	fffff097          	auipc	ra,0xfffff
    80201164:	fe4080e7          	jalr	-28(ra) # 80200144 <panic>
    }
  }
  kfree((void*)pagetable);
    80201168:	8552                	mv	a0,s4
    8020116a:	fffff097          	auipc	ra,0xfffff
    8020116e:	2d6080e7          	jalr	726(ra) # 80200440 <kfree>
}
    80201172:	70a2                	ld	ra,40(sp)
    80201174:	7402                	ld	s0,32(sp)
    80201176:	64e2                	ld	s1,24(sp)
    80201178:	6942                	ld	s2,16(sp)
    8020117a:	69a2                	ld	s3,8(sp)
    8020117c:	6a02                	ld	s4,0(sp)
    8020117e:	6145                	addi	sp,sp,48
    80201180:	8082                	ret

0000000080201182 <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    80201182:	1101                	addi	sp,sp,-32
    80201184:	ec06                	sd	ra,24(sp)
    80201186:	e822                	sd	s0,16(sp)
    80201188:	e426                	sd	s1,8(sp)
    8020118a:	1000                	addi	s0,sp,32
    8020118c:	84aa                	mv	s1,a0
  if(sz > 0)
    8020118e:	e999                	bnez	a1,802011a4 <uvmfree+0x22>
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
  freewalk(pagetable);
    80201190:	8526                	mv	a0,s1
    80201192:	00000097          	auipc	ra,0x0
    80201196:	f84080e7          	jalr	-124(ra) # 80201116 <freewalk>
}
    8020119a:	60e2                	ld	ra,24(sp)
    8020119c:	6442                	ld	s0,16(sp)
    8020119e:	64a2                	ld	s1,8(sp)
    802011a0:	6105                	addi	sp,sp,32
    802011a2:	8082                	ret
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
    802011a4:	6785                	lui	a5,0x1
    802011a6:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    802011a8:	95be                	add	a1,a1,a5
    802011aa:	4685                	li	a3,1
    802011ac:	00c5d613          	srli	a2,a1,0xc
    802011b0:	4581                	li	a1,0
    802011b2:	00000097          	auipc	ra,0x0
    802011b6:	c70080e7          	jalr	-912(ra) # 80200e22 <vmunmap>
    802011ba:	bfd9                	j	80201190 <uvmfree+0xe>

00000000802011bc <uvmcopy>:
  pte_t *pte;
  uint64 pa, i = 0, ki = 0;
  uint flags;
  char *mem;

  while (i < sz){
    802011bc:	10068563          	beqz	a3,802012c6 <uvmcopy+0x10a>
{
    802011c0:	715d                	addi	sp,sp,-80
    802011c2:	e486                	sd	ra,72(sp)
    802011c4:	e0a2                	sd	s0,64(sp)
    802011c6:	fc26                	sd	s1,56(sp)
    802011c8:	f84a                	sd	s2,48(sp)
    802011ca:	f44e                	sd	s3,40(sp)
    802011cc:	f052                	sd	s4,32(sp)
    802011ce:	ec56                	sd	s5,24(sp)
    802011d0:	e85a                	sd	s6,16(sp)
    802011d2:	e45e                	sd	s7,8(sp)
    802011d4:	e062                	sd	s8,0(sp)
    802011d6:	0880                	addi	s0,sp,80
    802011d8:	8baa                	mv	s7,a0
    802011da:	8a2e                	mv	s4,a1
    802011dc:	8b32                	mv	s6,a2
    802011de:	8ab6                	mv	s5,a3
  uint64 pa, i = 0, ki = 0;
    802011e0:	4981                	li	s3,0
    802011e2:	a011                	j	802011e6 <uvmcopy+0x2a>
    memmove(mem, (char*)pa, PGSIZE);
    if(mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
      kfree(mem);
      goto err;
    }
    i += PGSIZE;
    802011e4:	89e2                	mv	s3,s8
    if((pte = walk(old, i, 0)) == NULL)
    802011e6:	4601                	li	a2,0
    802011e8:	85ce                	mv	a1,s3
    802011ea:	855e                	mv	a0,s7
    802011ec:	00000097          	auipc	ra,0x0
    802011f0:	91c080e7          	jalr	-1764(ra) # 80200b08 <walk>
    802011f4:	c135                	beqz	a0,80201258 <uvmcopy+0x9c>
    if((*pte & PTE_V) == 0)
    802011f6:	6118                	ld	a4,0(a0)
    802011f8:	00177793          	andi	a5,a4,1
    802011fc:	c7b5                	beqz	a5,80201268 <uvmcopy+0xac>
    pa = PTE2PA(*pte);
    802011fe:	00a75593          	srli	a1,a4,0xa
    80201202:	00c59c13          	slli	s8,a1,0xc
    flags = PTE_FLAGS(*pte);
    80201206:	3ff77493          	andi	s1,a4,1023
    if((mem = kalloc()) == NULL)
    8020120a:	fffff097          	auipc	ra,0xfffff
    8020120e:	350080e7          	jalr	848(ra) # 8020055a <kalloc>
    80201212:	892a                	mv	s2,a0
    80201214:	c92d                	beqz	a0,80201286 <uvmcopy+0xca>
    memmove(mem, (char*)pa, PGSIZE);
    80201216:	6605                	lui	a2,0x1
    80201218:	85e2                	mv	a1,s8
    8020121a:	fffff097          	auipc	ra,0xfffff
    8020121e:	5a4080e7          	jalr	1444(ra) # 802007be <memmove>
    if(mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    80201222:	2481                	sext.w	s1,s1
    80201224:	8726                	mv	a4,s1
    80201226:	86ca                	mv	a3,s2
    80201228:	6605                	lui	a2,0x1
    8020122a:	85ce                	mv	a1,s3
    8020122c:	8552                	mv	a0,s4
    8020122e:	00000097          	auipc	ra,0x0
    80201232:	a3a080e7          	jalr	-1478(ra) # 80200c68 <mappages>
    80201236:	e129                	bnez	a0,80201278 <uvmcopy+0xbc>
    i += PGSIZE;
    80201238:	6c05                	lui	s8,0x1
    8020123a:	9c4e                	add	s8,s8,s3
    if(mappages(knew, ki, PGSIZE, (uint64)mem, flags & ~PTE_U) != 0){
    8020123c:	3ef4f713          	andi	a4,s1,1007
    80201240:	86ca                	mv	a3,s2
    80201242:	6605                	lui	a2,0x1
    80201244:	85ce                	mv	a1,s3
    80201246:	855a                	mv	a0,s6
    80201248:	00000097          	auipc	ra,0x0
    8020124c:	a20080e7          	jalr	-1504(ra) # 80200c68 <mappages>
    80201250:	ed05                	bnez	a0,80201288 <uvmcopy+0xcc>
  while (i < sz){
    80201252:	f95c69e3          	bltu	s8,s5,802011e4 <uvmcopy+0x28>
    80201256:	a8a1                	j	802012ae <uvmcopy+0xf2>
      panic("uvmcopy: pte should exist");
    80201258:	00009517          	auipc	a0,0x9
    8020125c:	25850513          	addi	a0,a0,600 # 8020a4b0 <digits+0x130>
    80201260:	fffff097          	auipc	ra,0xfffff
    80201264:	ee4080e7          	jalr	-284(ra) # 80200144 <panic>
      panic("uvmcopy: page not present");
    80201268:	00009517          	auipc	a0,0x9
    8020126c:	26850513          	addi	a0,a0,616 # 8020a4d0 <digits+0x150>
    80201270:	fffff097          	auipc	ra,0xfffff
    80201274:	ed4080e7          	jalr	-300(ra) # 80200144 <panic>
      kfree(mem);
    80201278:	854a                	mv	a0,s2
    8020127a:	fffff097          	auipc	ra,0xfffff
    8020127e:	1c6080e7          	jalr	454(ra) # 80200440 <kfree>
      goto err;
    80201282:	8c4e                	mv	s8,s3
    80201284:	a011                	j	80201288 <uvmcopy+0xcc>
    80201286:	8c4e                	mv	s8,s3
    ki += PGSIZE;
  }
  return 0;

 err:
  vmunmap(knew, 0, ki / PGSIZE, 0);
    80201288:	4681                	li	a3,0
    8020128a:	00c9d613          	srli	a2,s3,0xc
    8020128e:	4581                	li	a1,0
    80201290:	855a                	mv	a0,s6
    80201292:	00000097          	auipc	ra,0x0
    80201296:	b90080e7          	jalr	-1136(ra) # 80200e22 <vmunmap>
  vmunmap(new, 0, i / PGSIZE, 1);
    8020129a:	4685                	li	a3,1
    8020129c:	00cc5613          	srli	a2,s8,0xc
    802012a0:	4581                	li	a1,0
    802012a2:	8552                	mv	a0,s4
    802012a4:	00000097          	auipc	ra,0x0
    802012a8:	b7e080e7          	jalr	-1154(ra) # 80200e22 <vmunmap>
  return -1;
    802012ac:	557d                	li	a0,-1
}
    802012ae:	60a6                	ld	ra,72(sp)
    802012b0:	6406                	ld	s0,64(sp)
    802012b2:	74e2                	ld	s1,56(sp)
    802012b4:	7942                	ld	s2,48(sp)
    802012b6:	79a2                	ld	s3,40(sp)
    802012b8:	7a02                	ld	s4,32(sp)
    802012ba:	6ae2                	ld	s5,24(sp)
    802012bc:	6b42                	ld	s6,16(sp)
    802012be:	6ba2                	ld	s7,8(sp)
    802012c0:	6c02                	ld	s8,0(sp)
    802012c2:	6161                	addi	sp,sp,80
    802012c4:	8082                	ret
  return 0;
    802012c6:	4501                	li	a0,0
}
    802012c8:	8082                	ret

00000000802012ca <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    802012ca:	1141                	addi	sp,sp,-16
    802012cc:	e406                	sd	ra,8(sp)
    802012ce:	e022                	sd	s0,0(sp)
    802012d0:	0800                	addi	s0,sp,16
  pte_t *pte;
  
  pte = walk(pagetable, va, 0);
    802012d2:	4601                	li	a2,0
    802012d4:	00000097          	auipc	ra,0x0
    802012d8:	834080e7          	jalr	-1996(ra) # 80200b08 <walk>
  if(pte == NULL)
    802012dc:	c901                	beqz	a0,802012ec <uvmclear+0x22>
    panic("uvmclear");
  *pte &= ~PTE_U;
    802012de:	611c                	ld	a5,0(a0)
    802012e0:	9bbd                	andi	a5,a5,-17
    802012e2:	e11c                	sd	a5,0(a0)
}
    802012e4:	60a2                	ld	ra,8(sp)
    802012e6:	6402                	ld	s0,0(sp)
    802012e8:	0141                	addi	sp,sp,16
    802012ea:	8082                	ret
    panic("uvmclear");
    802012ec:	00009517          	auipc	a0,0x9
    802012f0:	20450513          	addi	a0,a0,516 # 8020a4f0 <digits+0x170>
    802012f4:	fffff097          	auipc	ra,0xfffff
    802012f8:	e50080e7          	jalr	-432(ra) # 80200144 <panic>

00000000802012fc <copyout>:
int
copyout(pagetable_t pagetable, uint64 dstva, char *src, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    802012fc:	c6bd                	beqz	a3,8020136a <copyout+0x6e>
{
    802012fe:	715d                	addi	sp,sp,-80
    80201300:	e486                	sd	ra,72(sp)
    80201302:	e0a2                	sd	s0,64(sp)
    80201304:	fc26                	sd	s1,56(sp)
    80201306:	f84a                	sd	s2,48(sp)
    80201308:	f44e                	sd	s3,40(sp)
    8020130a:	f052                	sd	s4,32(sp)
    8020130c:	ec56                	sd	s5,24(sp)
    8020130e:	e85a                	sd	s6,16(sp)
    80201310:	e45e                	sd	s7,8(sp)
    80201312:	e062                	sd	s8,0(sp)
    80201314:	0880                	addi	s0,sp,80
    80201316:	8b2a                	mv	s6,a0
    80201318:	8c2e                	mv	s8,a1
    8020131a:	8a32                	mv	s4,a2
    8020131c:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(dstva);
    8020131e:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (dstva - va0);
    80201320:	6a85                	lui	s5,0x1
    80201322:	a015                	j	80201346 <copyout+0x4a>
    if(n > len)
      n = len;
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    80201324:	9562                	add	a0,a0,s8
    80201326:	0004861b          	sext.w	a2,s1
    8020132a:	85d2                	mv	a1,s4
    8020132c:	41250533          	sub	a0,a0,s2
    80201330:	fffff097          	auipc	ra,0xfffff
    80201334:	48e080e7          	jalr	1166(ra) # 802007be <memmove>

    len -= n;
    80201338:	409989b3          	sub	s3,s3,s1
    src += n;
    8020133c:	9a26                	add	s4,s4,s1
    dstva = va0 + PGSIZE;
    8020133e:	01590c33          	add	s8,s2,s5
  while(len > 0){
    80201342:	02098263          	beqz	s3,80201366 <copyout+0x6a>
    va0 = PGROUNDDOWN(dstva);
    80201346:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    8020134a:	85ca                	mv	a1,s2
    8020134c:	855a                	mv	a0,s6
    8020134e:	00000097          	auipc	ra,0x0
    80201352:	860080e7          	jalr	-1952(ra) # 80200bae <walkaddr>
    if(pa0 == NULL)
    80201356:	cd01                	beqz	a0,8020136e <copyout+0x72>
    n = PGSIZE - (dstva - va0);
    80201358:	418904b3          	sub	s1,s2,s8
    8020135c:	94d6                	add	s1,s1,s5
    8020135e:	fc99f3e3          	bgeu	s3,s1,80201324 <copyout+0x28>
    80201362:	84ce                	mv	s1,s3
    80201364:	b7c1                	j	80201324 <copyout+0x28>
  }
  return 0;
    80201366:	4501                	li	a0,0
    80201368:	a021                	j	80201370 <copyout+0x74>
    8020136a:	4501                	li	a0,0
}
    8020136c:	8082                	ret
      return -1;
    8020136e:	557d                	li	a0,-1
}
    80201370:	60a6                	ld	ra,72(sp)
    80201372:	6406                	ld	s0,64(sp)
    80201374:	74e2                	ld	s1,56(sp)
    80201376:	7942                	ld	s2,48(sp)
    80201378:	79a2                	ld	s3,40(sp)
    8020137a:	7a02                	ld	s4,32(sp)
    8020137c:	6ae2                	ld	s5,24(sp)
    8020137e:	6b42                	ld	s6,16(sp)
    80201380:	6ba2                	ld	s7,8(sp)
    80201382:	6c02                	ld	s8,0(sp)
    80201384:	6161                	addi	sp,sp,80
    80201386:	8082                	ret

0000000080201388 <copyout2>:

int
copyout2(uint64 dstva, char *src, uint64 len)
{
    80201388:	7179                	addi	sp,sp,-48
    8020138a:	f406                	sd	ra,40(sp)
    8020138c:	f022                	sd	s0,32(sp)
    8020138e:	ec26                	sd	s1,24(sp)
    80201390:	e84a                	sd	s2,16(sp)
    80201392:	e44e                	sd	s3,8(sp)
    80201394:	1800                	addi	s0,sp,48
    80201396:	84aa                	mv	s1,a0
    80201398:	892e                	mv	s2,a1
    8020139a:	89b2                	mv	s3,a2
  struct proc *p = myproc();
    8020139c:	00001097          	auipc	ra,0x1
    802013a0:	832080e7          	jalr	-1998(ra) # 80201bce <myproc>
  
  if (copyout(p->pagetable, dstva, src, len) < 0) {
    802013a4:	86ce                	mv	a3,s3
    802013a6:	864a                	mv	a2,s2
    802013a8:	85a6                	mv	a1,s1
    802013aa:	6928                	ld	a0,80(a0)
    802013ac:	00000097          	auipc	ra,0x0
    802013b0:	f50080e7          	jalr	-176(ra) # 802012fc <copyout>
    return -1;
  }
  
  return 0;
}
    802013b4:	41f5551b          	sraiw	a0,a0,0x1f
    802013b8:	70a2                	ld	ra,40(sp)
    802013ba:	7402                	ld	s0,32(sp)
    802013bc:	64e2                	ld	s1,24(sp)
    802013be:	6942                	ld	s2,16(sp)
    802013c0:	69a2                	ld	s3,8(sp)
    802013c2:	6145                	addi	sp,sp,48
    802013c4:	8082                	ret

00000000802013c6 <copyin>:
int
copyin(pagetable_t pagetable, char *dst, uint64 srcva, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    802013c6:	caa5                	beqz	a3,80201436 <copyin+0x70>
{
    802013c8:	715d                	addi	sp,sp,-80
    802013ca:	e486                	sd	ra,72(sp)
    802013cc:	e0a2                	sd	s0,64(sp)
    802013ce:	fc26                	sd	s1,56(sp)
    802013d0:	f84a                	sd	s2,48(sp)
    802013d2:	f44e                	sd	s3,40(sp)
    802013d4:	f052                	sd	s4,32(sp)
    802013d6:	ec56                	sd	s5,24(sp)
    802013d8:	e85a                	sd	s6,16(sp)
    802013da:	e45e                	sd	s7,8(sp)
    802013dc:	e062                	sd	s8,0(sp)
    802013de:	0880                	addi	s0,sp,80
    802013e0:	8b2a                	mv	s6,a0
    802013e2:	8a2e                	mv	s4,a1
    802013e4:	8c32                	mv	s8,a2
    802013e6:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(srcva);
    802013e8:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    802013ea:	6a85                	lui	s5,0x1
    802013ec:	a01d                	j	80201412 <copyin+0x4c>
    if(n > len)
      n = len;
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    802013ee:	018505b3          	add	a1,a0,s8
    802013f2:	0004861b          	sext.w	a2,s1
    802013f6:	412585b3          	sub	a1,a1,s2
    802013fa:	8552                	mv	a0,s4
    802013fc:	fffff097          	auipc	ra,0xfffff
    80201400:	3c2080e7          	jalr	962(ra) # 802007be <memmove>

    len -= n;
    80201404:	409989b3          	sub	s3,s3,s1
    dst += n;
    80201408:	9a26                	add	s4,s4,s1
    srcva = va0 + PGSIZE;
    8020140a:	01590c33          	add	s8,s2,s5
  while(len > 0){
    8020140e:	02098263          	beqz	s3,80201432 <copyin+0x6c>
    va0 = PGROUNDDOWN(srcva);
    80201412:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    80201416:	85ca                	mv	a1,s2
    80201418:	855a                	mv	a0,s6
    8020141a:	fffff097          	auipc	ra,0xfffff
    8020141e:	794080e7          	jalr	1940(ra) # 80200bae <walkaddr>
    if(pa0 == NULL)
    80201422:	cd01                	beqz	a0,8020143a <copyin+0x74>
    n = PGSIZE - (srcva - va0);
    80201424:	418904b3          	sub	s1,s2,s8
    80201428:	94d6                	add	s1,s1,s5
    8020142a:	fc99f2e3          	bgeu	s3,s1,802013ee <copyin+0x28>
    8020142e:	84ce                	mv	s1,s3
    80201430:	bf7d                	j	802013ee <copyin+0x28>
  }
  return 0;
    80201432:	4501                	li	a0,0
    80201434:	a021                	j	8020143c <copyin+0x76>
    80201436:	4501                	li	a0,0
}
    80201438:	8082                	ret
      return -1;
    8020143a:	557d                	li	a0,-1
}
    8020143c:	60a6                	ld	ra,72(sp)
    8020143e:	6406                	ld	s0,64(sp)
    80201440:	74e2                	ld	s1,56(sp)
    80201442:	7942                	ld	s2,48(sp)
    80201444:	79a2                	ld	s3,40(sp)
    80201446:	7a02                	ld	s4,32(sp)
    80201448:	6ae2                	ld	s5,24(sp)
    8020144a:	6b42                	ld	s6,16(sp)
    8020144c:	6ba2                	ld	s7,8(sp)
    8020144e:	6c02                	ld	s8,0(sp)
    80201450:	6161                	addi	sp,sp,80
    80201452:	8082                	ret

0000000080201454 <copyin2>:

int
copyin2(char *dst, uint64 srcva, uint64 len)
{
    80201454:	7179                	addi	sp,sp,-48
    80201456:	f406                	sd	ra,40(sp)
    80201458:	f022                	sd	s0,32(sp)
    8020145a:	ec26                	sd	s1,24(sp)
    8020145c:	e84a                	sd	s2,16(sp)
    8020145e:	e44e                	sd	s3,8(sp)
    80201460:	1800                	addi	s0,sp,48
    80201462:	89aa                	mv	s3,a0
    80201464:	84ae                	mv	s1,a1
    80201466:	8932                	mv	s2,a2
  uint64 sz = myproc()->sz;
    80201468:	00000097          	auipc	ra,0x0
    8020146c:	766080e7          	jalr	1894(ra) # 80201bce <myproc>
    80201470:	653c                	ld	a5,72(a0)
  if (srcva + len > sz || srcva >= sz) {
    80201472:	01248733          	add	a4,s1,s2
    80201476:	02e7e463          	bltu	a5,a4,8020149e <copyin2+0x4a>
    8020147a:	02f4f463          	bgeu	s1,a5,802014a2 <copyin2+0x4e>
    return -1;
  }
  memmove(dst, (void *)srcva, len);
    8020147e:	0009061b          	sext.w	a2,s2
    80201482:	85a6                	mv	a1,s1
    80201484:	854e                	mv	a0,s3
    80201486:	fffff097          	auipc	ra,0xfffff
    8020148a:	338080e7          	jalr	824(ra) # 802007be <memmove>
  return 0;
    8020148e:	4501                	li	a0,0
}
    80201490:	70a2                	ld	ra,40(sp)
    80201492:	7402                	ld	s0,32(sp)
    80201494:	64e2                	ld	s1,24(sp)
    80201496:	6942                	ld	s2,16(sp)
    80201498:	69a2                	ld	s3,8(sp)
    8020149a:	6145                	addi	sp,sp,48
    8020149c:	8082                	ret
    return -1;
    8020149e:	557d                	li	a0,-1
    802014a0:	bfc5                	j	80201490 <copyin2+0x3c>
    802014a2:	557d                	li	a0,-1
    802014a4:	b7f5                	j	80201490 <copyin2+0x3c>

00000000802014a6 <copyinstr>:
copyinstr(pagetable_t pagetable, char *dst, uint64 srcva, uint64 max)
{
  uint64 n, va0, pa0;
  int got_null = 0;

  while(got_null == 0 && max > 0){
    802014a6:	c2dd                	beqz	a3,8020154c <copyinstr+0xa6>
{
    802014a8:	715d                	addi	sp,sp,-80
    802014aa:	e486                	sd	ra,72(sp)
    802014ac:	e0a2                	sd	s0,64(sp)
    802014ae:	fc26                	sd	s1,56(sp)
    802014b0:	f84a                	sd	s2,48(sp)
    802014b2:	f44e                	sd	s3,40(sp)
    802014b4:	f052                	sd	s4,32(sp)
    802014b6:	ec56                	sd	s5,24(sp)
    802014b8:	e85a                	sd	s6,16(sp)
    802014ba:	e45e                	sd	s7,8(sp)
    802014bc:	0880                	addi	s0,sp,80
    802014be:	8a2a                	mv	s4,a0
    802014c0:	8b2e                	mv	s6,a1
    802014c2:	8bb2                	mv	s7,a2
    802014c4:	84b6                	mv	s1,a3
    va0 = PGROUNDDOWN(srcva);
    802014c6:	7afd                	lui	s5,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    802014c8:	6985                	lui	s3,0x1
    802014ca:	a02d                	j	802014f4 <copyinstr+0x4e>
      n = max;

    char *p = (char *) (pa0 + (srcva - va0));
    while(n > 0){
      if(*p == '\0'){
        *dst = '\0';
    802014cc:	00078023          	sb	zero,0(a5)
    802014d0:	4785                	li	a5,1
      dst++;
    }

    srcva = va0 + PGSIZE;
  }
  if(got_null){
    802014d2:	37fd                	addiw	a5,a5,-1
    802014d4:	0007851b          	sext.w	a0,a5
    return 0;
  } else {
    return -1;
  }
}
    802014d8:	60a6                	ld	ra,72(sp)
    802014da:	6406                	ld	s0,64(sp)
    802014dc:	74e2                	ld	s1,56(sp)
    802014de:	7942                	ld	s2,48(sp)
    802014e0:	79a2                	ld	s3,40(sp)
    802014e2:	7a02                	ld	s4,32(sp)
    802014e4:	6ae2                	ld	s5,24(sp)
    802014e6:	6b42                	ld	s6,16(sp)
    802014e8:	6ba2                	ld	s7,8(sp)
    802014ea:	6161                	addi	sp,sp,80
    802014ec:	8082                	ret
    srcva = va0 + PGSIZE;
    802014ee:	01390bb3          	add	s7,s2,s3
  while(got_null == 0 && max > 0){
    802014f2:	c8a9                	beqz	s1,80201544 <copyinstr+0x9e>
    va0 = PGROUNDDOWN(srcva);
    802014f4:	015bf933          	and	s2,s7,s5
    pa0 = walkaddr(pagetable, va0);
    802014f8:	85ca                	mv	a1,s2
    802014fa:	8552                	mv	a0,s4
    802014fc:	fffff097          	auipc	ra,0xfffff
    80201500:	6b2080e7          	jalr	1714(ra) # 80200bae <walkaddr>
    if(pa0 == NULL)
    80201504:	c131                	beqz	a0,80201548 <copyinstr+0xa2>
    n = PGSIZE - (srcva - va0);
    80201506:	417906b3          	sub	a3,s2,s7
    8020150a:	96ce                	add	a3,a3,s3
    8020150c:	00d4f363          	bgeu	s1,a3,80201512 <copyinstr+0x6c>
    80201510:	86a6                	mv	a3,s1
    char *p = (char *) (pa0 + (srcva - va0));
    80201512:	955e                	add	a0,a0,s7
    80201514:	41250533          	sub	a0,a0,s2
    while(n > 0){
    80201518:	daf9                	beqz	a3,802014ee <copyinstr+0x48>
    8020151a:	87da                	mv	a5,s6
      if(*p == '\0'){
    8020151c:	41650633          	sub	a2,a0,s6
    80201520:	fff48593          	addi	a1,s1,-1
    80201524:	95da                	add	a1,a1,s6
    while(n > 0){
    80201526:	96da                	add	a3,a3,s6
      if(*p == '\0'){
    80201528:	00f60733          	add	a4,a2,a5
    8020152c:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdc3000>
    80201530:	df51                	beqz	a4,802014cc <copyinstr+0x26>
        *dst = *p;
    80201532:	00e78023          	sb	a4,0(a5)
      --max;
    80201536:	40f584b3          	sub	s1,a1,a5
      dst++;
    8020153a:	0785                	addi	a5,a5,1
    while(n > 0){
    8020153c:	fed796e3          	bne	a5,a3,80201528 <copyinstr+0x82>
      dst++;
    80201540:	8b3e                	mv	s6,a5
    80201542:	b775                	j	802014ee <copyinstr+0x48>
    80201544:	4781                	li	a5,0
    80201546:	b771                	j	802014d2 <copyinstr+0x2c>
      return -1;
    80201548:	557d                	li	a0,-1
    8020154a:	b779                	j	802014d8 <copyinstr+0x32>
  int got_null = 0;
    8020154c:	4781                	li	a5,0
  if(got_null){
    8020154e:	37fd                	addiw	a5,a5,-1
    80201550:	0007851b          	sext.w	a0,a5
}
    80201554:	8082                	ret

0000000080201556 <copyinstr2>:

int
copyinstr2(char *dst, uint64 srcva, uint64 max)
{
    80201556:	7179                	addi	sp,sp,-48
    80201558:	f406                	sd	ra,40(sp)
    8020155a:	f022                	sd	s0,32(sp)
    8020155c:	ec26                	sd	s1,24(sp)
    8020155e:	e84a                	sd	s2,16(sp)
    80201560:	e44e                	sd	s3,8(sp)
    80201562:	1800                	addi	s0,sp,48
    80201564:	89aa                	mv	s3,a0
    80201566:	84ae                	mv	s1,a1
    80201568:	8932                	mv	s2,a2
  int got_null = 0;
  uint64 sz = myproc()->sz;
    8020156a:	00000097          	auipc	ra,0x0
    8020156e:	664080e7          	jalr	1636(ra) # 80201bce <myproc>
    80201572:	6534                	ld	a3,72(a0)
  while(srcva < sz && max > 0){
    80201574:	04d4f363          	bgeu	s1,a3,802015ba <copyinstr2+0x64>
    80201578:	04090363          	beqz	s2,802015be <copyinstr2+0x68>
    8020157c:	01298633          	add	a2,s3,s2
    80201580:	8e85                	sub	a3,a3,s1
    80201582:	96ce                	add	a3,a3,s3
    80201584:	87ce                	mv	a5,s3
    char *p = (char *)srcva;
    if(*p == '\0'){
    80201586:	413485b3          	sub	a1,s1,s3
    8020158a:	00b78733          	add	a4,a5,a1
    8020158e:	00074703          	lbu	a4,0(a4)
    80201592:	cb11                	beqz	a4,802015a6 <copyinstr2+0x50>
      *dst = '\0';
      got_null = 1;
      break;
    } else {
      *dst = *p;
    80201594:	00e78023          	sb	a4,0(a5)
    }
    --max;
    srcva++;
    dst++;
    80201598:	0785                	addi	a5,a5,1
  while(srcva < sz && max > 0){
    8020159a:	02d78463          	beq	a5,a3,802015c2 <copyinstr2+0x6c>
    8020159e:	fec796e3          	bne	a5,a2,8020158a <copyinstr2+0x34>
  }
  if(got_null){
    return 0;
  } else {
    return -1;
    802015a2:	557d                	li	a0,-1
    802015a4:	a021                	j	802015ac <copyinstr2+0x56>
      *dst = '\0';
    802015a6:	00078023          	sb	zero,0(a5)
    return 0;
    802015aa:	4501                	li	a0,0
  }
}
    802015ac:	70a2                	ld	ra,40(sp)
    802015ae:	7402                	ld	s0,32(sp)
    802015b0:	64e2                	ld	s1,24(sp)
    802015b2:	6942                	ld	s2,16(sp)
    802015b4:	69a2                	ld	s3,8(sp)
    802015b6:	6145                	addi	sp,sp,48
    802015b8:	8082                	ret
    return -1;
    802015ba:	557d                	li	a0,-1
    802015bc:	bfc5                	j	802015ac <copyinstr2+0x56>
    802015be:	557d                	li	a0,-1
    802015c0:	b7f5                	j	802015ac <copyinstr2+0x56>
    802015c2:	557d                	li	a0,-1
    802015c4:	b7e5                	j	802015ac <copyinstr2+0x56>

00000000802015c6 <kfreewalk>:
}

// only free page table, not physical pages
void
kfreewalk(pagetable_t kpt)
{
    802015c6:	7179                	addi	sp,sp,-48
    802015c8:	f406                	sd	ra,40(sp)
    802015ca:	f022                	sd	s0,32(sp)
    802015cc:	ec26                	sd	s1,24(sp)
    802015ce:	e84a                	sd	s2,16(sp)
    802015d0:	e44e                	sd	s3,8(sp)
    802015d2:	e052                	sd	s4,0(sp)
    802015d4:	1800                	addi	s0,sp,48
    802015d6:	8a2a                	mv	s4,a0
  for (int i = 0; i < 512; i++) {
    802015d8:	84aa                	mv	s1,a0
    802015da:	6905                	lui	s2,0x1
    802015dc:	992a                	add	s2,s2,a0
    pte_t pte = kpt[i];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    802015de:	4985                	li	s3,1
    802015e0:	a829                	j	802015fa <kfreewalk+0x34>
      kfreewalk((pagetable_t) PTE2PA(pte));
    802015e2:	83a9                	srli	a5,a5,0xa
    802015e4:	00c79513          	slli	a0,a5,0xc
    802015e8:	00000097          	auipc	ra,0x0
    802015ec:	fde080e7          	jalr	-34(ra) # 802015c6 <kfreewalk>
      kpt[i] = 0;
    802015f0:	0004b023          	sd	zero,0(s1)
  for (int i = 0; i < 512; i++) {
    802015f4:	04a1                	addi	s1,s1,8
    802015f6:	01248963          	beq	s1,s2,80201608 <kfreewalk+0x42>
    pte_t pte = kpt[i];
    802015fa:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    802015fc:	00f7f713          	andi	a4,a5,15
    80201600:	ff3701e3          	beq	a4,s3,802015e2 <kfreewalk+0x1c>
    } else if (pte & PTE_V) {
    80201604:	8b85                	andi	a5,a5,1
    80201606:	d7fd                	beqz	a5,802015f4 <kfreewalk+0x2e>
      break;
    }
  }
  kfree((void *) kpt);
    80201608:	8552                	mv	a0,s4
    8020160a:	fffff097          	auipc	ra,0xfffff
    8020160e:	e36080e7          	jalr	-458(ra) # 80200440 <kfree>
}
    80201612:	70a2                	ld	ra,40(sp)
    80201614:	7402                	ld	s0,32(sp)
    80201616:	64e2                	ld	s1,24(sp)
    80201618:	6942                	ld	s2,16(sp)
    8020161a:	69a2                	ld	s3,8(sp)
    8020161c:	6a02                	ld	s4,0(sp)
    8020161e:	6145                	addi	sp,sp,48
    80201620:	8082                	ret

0000000080201622 <kvmfreeusr>:

void
kvmfreeusr(pagetable_t kpt)
{
    80201622:	1101                	addi	sp,sp,-32
    80201624:	ec06                	sd	ra,24(sp)
    80201626:	e822                	sd	s0,16(sp)
    80201628:	e426                	sd	s1,8(sp)
    8020162a:	1000                	addi	s0,sp,32
    8020162c:	84aa                	mv	s1,a0
  pte_t pte;
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    pte = kpt[i];
    8020162e:	6108                	ld	a0,0(a0)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201630:	00f57713          	andi	a4,a0,15
    80201634:	4785                	li	a5,1
    80201636:	00f70d63          	beq	a4,a5,80201650 <kvmfreeusr+0x2e>
    pte = kpt[i];
    8020163a:	6488                	ld	a0,8(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020163c:	00f57713          	andi	a4,a0,15
    80201640:	4785                	li	a5,1
    80201642:	02f70063          	beq	a4,a5,80201662 <kvmfreeusr+0x40>
      kfreewalk((pagetable_t) PTE2PA(pte));
      kpt[i] = 0;
    }
  }
}
    80201646:	60e2                	ld	ra,24(sp)
    80201648:	6442                	ld	s0,16(sp)
    8020164a:	64a2                	ld	s1,8(sp)
    8020164c:	6105                	addi	sp,sp,32
    8020164e:	8082                	ret
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201650:	8129                	srli	a0,a0,0xa
    80201652:	0532                	slli	a0,a0,0xc
    80201654:	00000097          	auipc	ra,0x0
    80201658:	f72080e7          	jalr	-142(ra) # 802015c6 <kfreewalk>
      kpt[i] = 0;
    8020165c:	0004b023          	sd	zero,0(s1)
    80201660:	bfe9                	j	8020163a <kvmfreeusr+0x18>
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201662:	8129                	srli	a0,a0,0xa
    80201664:	0532                	slli	a0,a0,0xc
    80201666:	00000097          	auipc	ra,0x0
    8020166a:	f60080e7          	jalr	-160(ra) # 802015c6 <kfreewalk>
      kpt[i] = 0;
    8020166e:	0004b423          	sd	zero,8(s1)
}
    80201672:	bfd1                	j	80201646 <kvmfreeusr+0x24>

0000000080201674 <kvmfree>:

void
kvmfree(pagetable_t kpt, int stack_free)
{
    80201674:	1101                	addi	sp,sp,-32
    80201676:	ec06                	sd	ra,24(sp)
    80201678:	e822                	sd	s0,16(sp)
    8020167a:	e426                	sd	s1,8(sp)
    8020167c:	1000                	addi	s0,sp,32
    8020167e:	84aa                	mv	s1,a0
  if (stack_free) {
    80201680:	e185                	bnez	a1,802016a0 <kvmfree+0x2c>
    pte_t pte = kpt[PX(2, VKSTACK)];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
      kfreewalk((pagetable_t) PTE2PA(pte));
    }
  }
  kvmfreeusr(kpt);
    80201682:	8526                	mv	a0,s1
    80201684:	00000097          	auipc	ra,0x0
    80201688:	f9e080e7          	jalr	-98(ra) # 80201622 <kvmfreeusr>
  kfree(kpt);
    8020168c:	8526                	mv	a0,s1
    8020168e:	fffff097          	auipc	ra,0xfffff
    80201692:	db2080e7          	jalr	-590(ra) # 80200440 <kfree>
}
    80201696:	60e2                	ld	ra,24(sp)
    80201698:	6442                	ld	s0,16(sp)
    8020169a:	64a2                	ld	s1,8(sp)
    8020169c:	6105                	addi	sp,sp,32
    8020169e:	8082                	ret
    vmunmap(kpt, VKSTACK, 1, 1);
    802016a0:	4685                	li	a3,1
    802016a2:	4605                	li	a2,1
    802016a4:	0fb00593          	li	a1,251
    802016a8:	05fa                	slli	a1,a1,0x1e
    802016aa:	fffff097          	auipc	ra,0xfffff
    802016ae:	778080e7          	jalr	1912(ra) # 80200e22 <vmunmap>
    pte_t pte = kpt[PX(2, VKSTACK)];
    802016b2:	7d84b503          	ld	a0,2008(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    802016b6:	00f57713          	andi	a4,a0,15
    802016ba:	4785                	li	a5,1
    802016bc:	fcf713e3          	bne	a4,a5,80201682 <kvmfree+0xe>
      kfreewalk((pagetable_t) PTE2PA(pte));
    802016c0:	8129                	srli	a0,a0,0xa
    802016c2:	0532                	slli	a0,a0,0xc
    802016c4:	00000097          	auipc	ra,0x0
    802016c8:	f02080e7          	jalr	-254(ra) # 802015c6 <kfreewalk>
    802016cc:	bf5d                	j	80201682 <kvmfree+0xe>

00000000802016ce <proc_kpagetable>:
{
    802016ce:	1101                	addi	sp,sp,-32
    802016d0:	ec06                	sd	ra,24(sp)
    802016d2:	e822                	sd	s0,16(sp)
    802016d4:	e426                	sd	s1,8(sp)
    802016d6:	1000                	addi	s0,sp,32
  pagetable_t kpt = (pagetable_t) kalloc();
    802016d8:	fffff097          	auipc	ra,0xfffff
    802016dc:	e82080e7          	jalr	-382(ra) # 8020055a <kalloc>
    802016e0:	84aa                	mv	s1,a0
  if (kpt == NULL)
    802016e2:	c91d                	beqz	a0,80201718 <proc_kpagetable+0x4a>
  memmove(kpt, kernel_pagetable, PGSIZE);
    802016e4:	6605                	lui	a2,0x1
    802016e6:	00016597          	auipc	a1,0x16
    802016ea:	9725b583          	ld	a1,-1678(a1) # 80217058 <kernel_pagetable>
    802016ee:	fffff097          	auipc	ra,0xfffff
    802016f2:	0d0080e7          	jalr	208(ra) # 802007be <memmove>
  char *pstack = kalloc();
    802016f6:	fffff097          	auipc	ra,0xfffff
    802016fa:	e64080e7          	jalr	-412(ra) # 8020055a <kalloc>
    802016fe:	86aa                	mv	a3,a0
  if(pstack == NULL)
    80201700:	c115                	beqz	a0,80201724 <proc_kpagetable+0x56>
  if (mappages(kpt, VKSTACK, PGSIZE, (uint64)pstack, PTE_R | PTE_W) != 0)
    80201702:	4719                	li	a4,6
    80201704:	6605                	lui	a2,0x1
    80201706:	0fb00593          	li	a1,251
    8020170a:	05fa                	slli	a1,a1,0x1e
    8020170c:	8526                	mv	a0,s1
    8020170e:	fffff097          	auipc	ra,0xfffff
    80201712:	55a080e7          	jalr	1370(ra) # 80200c68 <mappages>
    80201716:	e519                	bnez	a0,80201724 <proc_kpagetable+0x56>
}
    80201718:	8526                	mv	a0,s1
    8020171a:	60e2                	ld	ra,24(sp)
    8020171c:	6442                	ld	s0,16(sp)
    8020171e:	64a2                	ld	s1,8(sp)
    80201720:	6105                	addi	sp,sp,32
    80201722:	8082                	ret
  kvmfree(kpt, 1);
    80201724:	4585                	li	a1,1
    80201726:	8526                	mv	a0,s1
    80201728:	00000097          	auipc	ra,0x0
    8020172c:	f4c080e7          	jalr	-180(ra) # 80201674 <kvmfree>
  return NULL;
    80201730:	4481                	li	s1,0
    80201732:	b7dd                	j	80201718 <proc_kpagetable+0x4a>

0000000080201734 <vmprint>:

void vmprint(pagetable_t pagetable)
{
    80201734:	7119                	addi	sp,sp,-128
    80201736:	fc86                	sd	ra,120(sp)
    80201738:	f8a2                	sd	s0,112(sp)
    8020173a:	f4a6                	sd	s1,104(sp)
    8020173c:	f0ca                	sd	s2,96(sp)
    8020173e:	ecce                	sd	s3,88(sp)
    80201740:	e8d2                	sd	s4,80(sp)
    80201742:	e4d6                	sd	s5,72(sp)
    80201744:	e0da                	sd	s6,64(sp)
    80201746:	fc5e                	sd	s7,56(sp)
    80201748:	f862                	sd	s8,48(sp)
    8020174a:	f466                	sd	s9,40(sp)
    8020174c:	f06a                	sd	s10,32(sp)
    8020174e:	ec6e                	sd	s11,24(sp)
    80201750:	0100                	addi	s0,sp,128
    80201752:	8baa                	mv	s7,a0
    80201754:	f8a43423          	sd	a0,-120(s0)
  const int capacity = 512;
  printf("page table %p\n", pagetable);
    80201758:	85aa                	mv	a1,a0
    8020175a:	00009517          	auipc	a0,0x9
    8020175e:	da650513          	addi	a0,a0,-602 # 8020a500 <digits+0x180>
    80201762:	fffff097          	auipc	ra,0xfffff
    80201766:	a2c080e7          	jalr	-1492(ra) # 8020018e <printf>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    8020176a:	6d85                	lui	s11,0x1
    8020176c:	9dde                	add	s11,s11,s7
    8020176e:	6c85                	lui	s9,0x1

      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
        if (*pte2 & PTE_V)
        {
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    80201770:	00009d17          	auipc	s10,0x9
    80201774:	db8d0d13          	addi	s10,s10,-584 # 8020a528 <digits+0x1a8>

          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
            if (*pte3 & PTE_V)
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    80201778:	00009a17          	auipc	s4,0x9
    8020177c:	dc8a0a13          	addi	s4,s4,-568 # 8020a540 <digits+0x1c0>
    80201780:	a885                	j	802017f0 <vmprint+0xbc>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    80201782:	04a1                	addi	s1,s1,8
    80201784:	197d                	addi	s2,s2,-1 # fff <_entry-0x801ff001>
    80201786:	02090263          	beqz	s2,802017aa <vmprint+0x76>
            if (*pte3 & PTE_V)
    8020178a:	6090                	ld	a2,0(s1)
    8020178c:	00167793          	andi	a5,a2,1
    80201790:	dbed                	beqz	a5,80201782 <vmprint+0x4e>
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    80201792:	00a65693          	srli	a3,a2,0xa
    80201796:	413485b3          	sub	a1,s1,s3
    8020179a:	06b2                	slli	a3,a3,0xc
    8020179c:	858d                	srai	a1,a1,0x3
    8020179e:	8552                	mv	a0,s4
    802017a0:	fffff097          	auipc	ra,0xfffff
    802017a4:	9ee080e7          	jalr	-1554(ra) # 8020018e <printf>
    802017a8:	bfe9                	j	80201782 <vmprint+0x4e>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    802017aa:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdc3008>
    802017ac:	1b7d                	addi	s6,s6,-1
    802017ae:	020b0e63          	beqz	s6,802017ea <vmprint+0xb6>
        if (*pte2 & PTE_V)
    802017b2:	000ab603          	ld	a2,0(s5)
    802017b6:	00167793          	andi	a5,a2,1
    802017ba:	dbe5                	beqz	a5,802017aa <vmprint+0x76>
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
    802017bc:	00a65993          	srli	s3,a2,0xa
    802017c0:	09b2                	slli	s3,s3,0xc
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    802017c2:	418a85b3          	sub	a1,s5,s8
    802017c6:	86ce                	mv	a3,s3
    802017c8:	858d                	srai	a1,a1,0x3
    802017ca:	856a                	mv	a0,s10
    802017cc:	fffff097          	auipc	ra,0xfffff
    802017d0:	9c2080e7          	jalr	-1598(ra) # 8020018e <printf>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    802017d4:	00898713          	addi	a4,s3,8 # 1008 <_entry-0x801feff8>
    802017d8:	019987b3          	add	a5,s3,s9
    802017dc:	20000913          	li	s2,512
    802017e0:	00e7f363          	bgeu	a5,a4,802017e6 <vmprint+0xb2>
    802017e4:	4905                	li	s2,1
    802017e6:	84ce                	mv	s1,s3
    802017e8:	b74d                	j	8020178a <vmprint+0x56>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    802017ea:	0ba1                	addi	s7,s7,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdc3008>
    802017ec:	05bb8463          	beq	s7,s11,80201834 <vmprint+0x100>
    if (*pte & PTE_V)
    802017f0:	000bb603          	ld	a2,0(s7)
    802017f4:	00167793          	andi	a5,a2,1
    802017f8:	dbed                	beqz	a5,802017ea <vmprint+0xb6>
      pagetable_t pt2 = (pagetable_t) PTE2PA(*pte); 
    802017fa:	00a65c13          	srli	s8,a2,0xa
    802017fe:	0c32                	slli	s8,s8,0xc
      printf("..%d: pte %p pa %p\n", pte - pagetable, *pte, pt2);
    80201800:	f8843783          	ld	a5,-120(s0)
    80201804:	40fb87b3          	sub	a5,s7,a5
    80201808:	86e2                	mv	a3,s8
    8020180a:	4037d593          	srai	a1,a5,0x3
    8020180e:	00009517          	auipc	a0,0x9
    80201812:	d0250513          	addi	a0,a0,-766 # 8020a510 <digits+0x190>
    80201816:	fffff097          	auipc	ra,0xfffff
    8020181a:	978080e7          	jalr	-1672(ra) # 8020018e <printf>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    8020181e:	019c0733          	add	a4,s8,s9
    80201822:	008c0793          	addi	a5,s8,8 # 1008 <_entry-0x801feff8>
    80201826:	20000b13          	li	s6,512
    8020182a:	00f77363          	bgeu	a4,a5,80201830 <vmprint+0xfc>
    8020182e:	4b05                	li	s6,1
    80201830:	8ae2                	mv	s5,s8
    80201832:	b741                	j	802017b2 <vmprint+0x7e>
        }
      }
    }
  }
  return;
}
    80201834:	70e6                	ld	ra,120(sp)
    80201836:	7446                	ld	s0,112(sp)
    80201838:	74a6                	ld	s1,104(sp)
    8020183a:	7906                	ld	s2,96(sp)
    8020183c:	69e6                	ld	s3,88(sp)
    8020183e:	6a46                	ld	s4,80(sp)
    80201840:	6aa6                	ld	s5,72(sp)
    80201842:	6b06                	ld	s6,64(sp)
    80201844:	7be2                	ld	s7,56(sp)
    80201846:	7c42                	ld	s8,48(sp)
    80201848:	7ca2                	ld	s9,40(sp)
    8020184a:	7d02                	ld	s10,32(sp)
    8020184c:	6de2                	ld	s11,24(sp)
    8020184e:	6109                	addi	sp,sp,128
    80201850:	8082                	ret

0000000080201852 <vma_writeback>:

void
vma_writeback(struct proc *p, struct vma *v)
{
  if (!v->valid || !(v->flags & MAP_SHARED) || !(v->prot & PROT_WRITE) || v->vm_file == 0)
    80201852:	419c                	lw	a5,0(a1)
    80201854:	cfc5                	beqz	a5,8020190c <vma_writeback+0xba>
{
    80201856:	7139                	addi	sp,sp,-64
    80201858:	fc06                	sd	ra,56(sp)
    8020185a:	f822                	sd	s0,48(sp)
    8020185c:	f426                	sd	s1,40(sp)
    8020185e:	f04a                	sd	s2,32(sp)
    80201860:	ec4e                	sd	s3,24(sp)
    80201862:	e852                	sd	s4,16(sp)
    80201864:	e456                	sd	s5,8(sp)
    80201866:	0080                	addi	s0,sp,64
    80201868:	8a2a                	mv	s4,a0
    8020186a:	84ae                	mv	s1,a1
  if (!v->valid || !(v->flags & MAP_SHARED) || !(v->prot & PROT_WRITE) || v->vm_file == 0)
    8020186c:	6d98                	ld	a4,24(a1)
    8020186e:	4785                	li	a5,1
    80201870:	1782                	slli	a5,a5,0x20
    80201872:	0789                	addi	a5,a5,2
    80201874:	8f7d                	and	a4,a4,a5
    80201876:	00f71c63          	bne	a4,a5,8020188e <vma_writeback+0x3c>
    8020187a:	719c                	ld	a5,32(a1)
    8020187c:	cb89                	beqz	a5,8020188e <vma_writeback+0x3c>
    return;
  if (v->vm_file->writable == 0)
    8020187e:	0097c783          	lbu	a5,9(a5)
    80201882:	c791                	beqz	a5,8020188e <vma_writeback+0x3c>
    return;
  for (uint64 va = v->start; va < v->end; va += PGSIZE) {
    80201884:	0085b903          	ld	s2,8(a1)
    80201888:	699c                	ld	a5,16(a1)
    8020188a:	02f96063          	bltu	s2,a5,802018aa <vma_writeback+0x58>
    v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    v->vm_file->ep->clus_cnt = 0;
    ewrite(v->vm_file->ep, 0, pa, off, PGSIZE);
    eunlock(v->vm_file->ep);
  }
}
    8020188e:	70e2                	ld	ra,56(sp)
    80201890:	7442                	ld	s0,48(sp)
    80201892:	74a2                	ld	s1,40(sp)
    80201894:	7902                	ld	s2,32(sp)
    80201896:	69e2                	ld	s3,24(sp)
    80201898:	6a42                	ld	s4,16(sp)
    8020189a:	6aa2                	ld	s5,8(sp)
    8020189c:	6121                	addi	sp,sp,64
    8020189e:	8082                	ret
  for (uint64 va = v->start; va < v->end; va += PGSIZE) {
    802018a0:	6785                	lui	a5,0x1
    802018a2:	993e                	add	s2,s2,a5
    802018a4:	689c                	ld	a5,16(s1)
    802018a6:	fef974e3          	bgeu	s2,a5,8020188e <vma_writeback+0x3c>
    uint64 pa = walkaddr(p->pagetable, va);
    802018aa:	85ca                	mv	a1,s2
    802018ac:	050a3503          	ld	a0,80(s4)
    802018b0:	fffff097          	auipc	ra,0xfffff
    802018b4:	2fe080e7          	jalr	766(ra) # 80200bae <walkaddr>
    802018b8:	89aa                	mv	s3,a0
    if (pa == 0) continue;
    802018ba:	d17d                	beqz	a0,802018a0 <vma_writeback+0x4e>
    uint64 off = v->offset + (va - v->start);
    802018bc:	0284ba83          	ld	s5,40(s1)
    802018c0:	649c                	ld	a5,8(s1)
    802018c2:	40fa8ab3          	sub	s5,s5,a5
    802018c6:	9aca                	add	s5,s5,s2
    elock(v->vm_file->ep);
    802018c8:	709c                	ld	a5,32(s1)
    802018ca:	6f88                	ld	a0,24(a5)
    802018cc:	00006097          	auipc	ra,0x6
    802018d0:	da2080e7          	jalr	-606(ra) # 8020766e <elock>
    v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    802018d4:	709c                	ld	a5,32(s1)
    802018d6:	6f9c                	ld	a5,24(a5)
    802018d8:	1047a703          	lw	a4,260(a5) # 1104 <_entry-0x801feefc>
    802018dc:	10e7a623          	sw	a4,268(a5)
    v->vm_file->ep->clus_cnt = 0;
    802018e0:	709c                	ld	a5,32(s1)
    802018e2:	6f9c                	ld	a5,24(a5)
    802018e4:	1007a823          	sw	zero,272(a5)
    ewrite(v->vm_file->ep, 0, pa, off, PGSIZE);
    802018e8:	709c                	ld	a5,32(s1)
    802018ea:	6705                	lui	a4,0x1
    802018ec:	000a869b          	sext.w	a3,s5
    802018f0:	864e                	mv	a2,s3
    802018f2:	4581                	li	a1,0
    802018f4:	6f88                	ld	a0,24(a5)
    802018f6:	00005097          	auipc	ra,0x5
    802018fa:	56c080e7          	jalr	1388(ra) # 80206e62 <ewrite>
    eunlock(v->vm_file->ep);
    802018fe:	709c                	ld	a5,32(s1)
    80201900:	6f88                	ld	a0,24(a5)
    80201902:	00006097          	auipc	ra,0x6
    80201906:	da2080e7          	jalr	-606(ra) # 802076a4 <eunlock>
    8020190a:	bf59                	j	802018a0 <vma_writeback+0x4e>
    8020190c:	8082                	ret

000000008020190e <vma_free>:

void
vma_free(struct proc *p)
{
    8020190e:	7179                	addi	sp,sp,-48
    80201910:	f406                	sd	ra,40(sp)
    80201912:	f022                	sd	s0,32(sp)
    80201914:	ec26                	sd	s1,24(sp)
    80201916:	e84a                	sd	s2,16(sp)
    80201918:	e44e                	sd	s3,8(sp)
    8020191a:	e052                	sd	s4,0(sp)
    8020191c:	1800                	addi	s0,sp,48
    8020191e:	89aa                	mv	s3,a0
  for (int i = 0; i < NVMA; i++) {
    80201920:	46850493          	addi	s1,a0,1128
    80201924:	76850a13          	addi	s4,a0,1896
    80201928:	a039                	j	80201936 <vma_free+0x28>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    if (v->vm_file) {
      fileclose(v->vm_file);
      v->vm_file = 0;
    }
    v->valid = 0;
    8020192a:	00092023          	sw	zero,0(s2)
  for (int i = 0; i < NVMA; i++) {
    8020192e:	03048493          	addi	s1,s1,48
    80201932:	05448263          	beq	s1,s4,80201976 <vma_free+0x68>
    if (!v->valid) continue;
    80201936:	8926                	mv	s2,s1
    80201938:	409c                	lw	a5,0(s1)
    8020193a:	dbf5                	beqz	a5,8020192e <vma_free+0x20>
    vma_writeback(p, v);
    8020193c:	85a6                	mv	a1,s1
    8020193e:	854e                	mv	a0,s3
    80201940:	00000097          	auipc	ra,0x0
    80201944:	f12080e7          	jalr	-238(ra) # 80201852 <vma_writeback>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    80201948:	648c                	ld	a1,8(s1)
    int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    8020194a:	4cd4                	lw	a3,28(s1)
    8020194c:	0016c693          	xori	a3,a3,1
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    80201950:	6890                	ld	a2,16(s1)
    80201952:	8e0d                	sub	a2,a2,a1
    80201954:	8a85                	andi	a3,a3,1
    80201956:	8231                	srli	a2,a2,0xc
    80201958:	0509b503          	ld	a0,80(s3)
    8020195c:	fffff097          	auipc	ra,0xfffff
    80201960:	4c6080e7          	jalr	1222(ra) # 80200e22 <vmunmap>
    if (v->vm_file) {
    80201964:	7088                	ld	a0,32(s1)
    80201966:	d171                	beqz	a0,8020192a <vma_free+0x1c>
      fileclose(v->vm_file);
    80201968:	00003097          	auipc	ra,0x3
    8020196c:	a12080e7          	jalr	-1518(ra) # 8020437a <fileclose>
      v->vm_file = 0;
    80201970:	0204b023          	sd	zero,32(s1)
    80201974:	bf5d                	j	8020192a <vma_free+0x1c>
  }
}
    80201976:	70a2                	ld	ra,40(sp)
    80201978:	7402                	ld	s0,32(sp)
    8020197a:	64e2                	ld	s1,24(sp)
    8020197c:	6942                	ld	s2,16(sp)
    8020197e:	69a2                	ld	s3,8(sp)
    80201980:	6a02                	ld	s4,0(sp)
    80201982:	6145                	addi	sp,sp,48
    80201984:	8082                	ret

0000000080201986 <mmap_find_addr>:

uint64
mmap_find_addr(struct proc *p, uint64 len)
{
    80201986:	1141                	addi	sp,sp,-16
    80201988:	e422                	sd	s0,8(sp)
    8020198a:	0800                	addi	s0,sp,16
  uint64 addr = MMAPBASE;
  if (len % PGSIZE != 0) return 0;
    8020198c:	03459793          	slli	a5,a1,0x34
    80201990:	e3b9                	bnez	a5,802019d6 <mmap_find_addr+0x50>
    80201992:	882a                	mv	a6,a0
    80201994:	0347d313          	srli	t1,a5,0x34
  while (1) {
    addr -= len;
    80201998:	600007b7          	lui	a5,0x60000
    8020199c:	40b78533          	sub	a0,a5,a1
    if (addr < p->sz) return 0;
    802019a0:	04883883          	ld	a7,72(a6)
    802019a4:	03156d63          	bltu	a0,a7,802019de <mmap_find_addr+0x58>
    802019a8:	76880613          	addi	a2,a6,1896
    int conflict = 0;
    for (int i = 0; i < NVMA; i++) {
    802019ac:	46880793          	addi	a5,a6,1128
    802019b0:	a029                	j	802019ba <mmap_find_addr+0x34>
    802019b2:	03078793          	addi	a5,a5,48 # 60000030 <_entry-0x201fffd0>
    802019b6:	02c78163          	beq	a5,a2,802019d8 <mmap_find_addr+0x52>
      struct vma *v = &p->vmas[i];
      if (v->valid && v->start <= addr && v->end >= addr) {
    802019ba:	4398                	lw	a4,0(a5)
    802019bc:	db7d                	beqz	a4,802019b2 <mmap_find_addr+0x2c>
    802019be:	6798                	ld	a4,8(a5)
    802019c0:	fee569e3          	bltu	a0,a4,802019b2 <mmap_find_addr+0x2c>
    802019c4:	6b94                	ld	a3,16(a5)
    802019c6:	fea6e6e3          	bltu	a3,a0,802019b2 <mmap_find_addr+0x2c>
    addr -= len;
    802019ca:	40b70533          	sub	a0,a4,a1
    if (addr < p->sz) return 0;
    802019ce:	fd157fe3          	bgeu	a0,a7,802019ac <mmap_find_addr+0x26>
    802019d2:	851a                	mv	a0,t1
    802019d4:	a011                	j	802019d8 <mmap_find_addr+0x52>
  if (len % PGSIZE != 0) return 0;
    802019d6:	4501                	li	a0,0
        break;
      }
    }
    if (!conflict) return addr;
  }
    802019d8:	6422                	ld	s0,8(sp)
    802019da:	0141                	addi	sp,sp,16
    802019dc:	8082                	ret
    if (addr < p->sz) return 0;
    802019de:	851a                	mv	a0,t1
    802019e0:	bfe5                	j	802019d8 <mmap_find_addr+0x52>

00000000802019e2 <wakeup1>:

// Wake up p if it is sleeping in wait(); used by exit().
// Caller must hold p->lock.
static void
wakeup1(struct proc *p)
{
    802019e2:	1101                	addi	sp,sp,-32
    802019e4:	ec06                	sd	ra,24(sp)
    802019e6:	e822                	sd	s0,16(sp)
    802019e8:	e426                	sd	s1,8(sp)
    802019ea:	1000                	addi	s0,sp,32
    802019ec:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    802019ee:	fffff097          	auipc	ra,0xfffff
    802019f2:	caa080e7          	jalr	-854(ra) # 80200698 <holding>
    802019f6:	c909                	beqz	a0,80201a08 <wakeup1+0x26>
    panic("wakeup1");
  if(p->chan == p && p->state == SLEEPING) {
    802019f8:	749c                	ld	a5,40(s1)
    802019fa:	00978f63          	beq	a5,s1,80201a18 <wakeup1+0x36>
    p->state = RUNNABLE;
  }
}
    802019fe:	60e2                	ld	ra,24(sp)
    80201a00:	6442                	ld	s0,16(sp)
    80201a02:	64a2                	ld	s1,8(sp)
    80201a04:	6105                	addi	sp,sp,32
    80201a06:	8082                	ret
    panic("wakeup1");
    80201a08:	00009517          	auipc	a0,0x9
    80201a0c:	b5850513          	addi	a0,a0,-1192 # 8020a560 <digits+0x1e0>
    80201a10:	ffffe097          	auipc	ra,0xffffe
    80201a14:	734080e7          	jalr	1844(ra) # 80200144 <panic>
  if(p->chan == p && p->state == SLEEPING) {
    80201a18:	4c98                	lw	a4,24(s1)
    80201a1a:	4785                	li	a5,1
    80201a1c:	fef711e3          	bne	a4,a5,802019fe <wakeup1+0x1c>
    p->state = RUNNABLE;
    80201a20:	4789                	li	a5,2
    80201a22:	cc9c                	sw	a5,24(s1)
}
    80201a24:	bfe9                	j	802019fe <wakeup1+0x1c>

0000000080201a26 <reg_info>:
void reg_info(void) {
    80201a26:	1141                	addi	sp,sp,-16
    80201a28:	e406                	sd	ra,8(sp)
    80201a2a:	e022                	sd	s0,0(sp)
    80201a2c:	0800                	addi	s0,sp,16
  printf("register info: {\n");
    80201a2e:	00009517          	auipc	a0,0x9
    80201a32:	b3a50513          	addi	a0,a0,-1222 # 8020a568 <digits+0x1e8>
    80201a36:	ffffe097          	auipc	ra,0xffffe
    80201a3a:	758080e7          	jalr	1880(ra) # 8020018e <printf>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80201a3e:	100025f3          	csrr	a1,sstatus
  printf("sstatus: %p\n", r_sstatus());
    80201a42:	00009517          	auipc	a0,0x9
    80201a46:	b3e50513          	addi	a0,a0,-1218 # 8020a580 <digits+0x200>
    80201a4a:	ffffe097          	auipc	ra,0xffffe
    80201a4e:	744080e7          	jalr	1860(ra) # 8020018e <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    80201a52:	144025f3          	csrr	a1,sip
  printf("sip: %p\n", r_sip());
    80201a56:	00009517          	auipc	a0,0x9
    80201a5a:	b3a50513          	addi	a0,a0,-1222 # 8020a590 <digits+0x210>
    80201a5e:	ffffe097          	auipc	ra,0xffffe
    80201a62:	730080e7          	jalr	1840(ra) # 8020018e <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    80201a66:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    80201a6a:	00009517          	auipc	a0,0x9
    80201a6e:	b3650513          	addi	a0,a0,-1226 # 8020a5a0 <digits+0x220>
    80201a72:	ffffe097          	auipc	ra,0xffffe
    80201a76:	71c080e7          	jalr	1820(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80201a7a:	141025f3          	csrr	a1,sepc
  printf("sepc: %p\n", r_sepc());
    80201a7e:	00009517          	auipc	a0,0x9
    80201a82:	b3250513          	addi	a0,a0,-1230 # 8020a5b0 <digits+0x230>
    80201a86:	ffffe097          	auipc	ra,0xffffe
    80201a8a:	708080e7          	jalr	1800(ra) # 8020018e <printf>
  asm volatile("csrr %0, stvec" : "=r" (x) );
    80201a8e:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80201a92:	00009517          	auipc	a0,0x9
    80201a96:	b2e50513          	addi	a0,a0,-1234 # 8020a5c0 <digits+0x240>
    80201a9a:	ffffe097          	auipc	ra,0xffffe
    80201a9e:	6f4080e7          	jalr	1780(ra) # 8020018e <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80201aa2:	180025f3          	csrr	a1,satp
  printf("satp: %p\n", r_satp());
    80201aa6:	00009517          	auipc	a0,0x9
    80201aaa:	b2a50513          	addi	a0,a0,-1238 # 8020a5d0 <digits+0x250>
    80201aae:	ffffe097          	auipc	ra,0xffffe
    80201ab2:	6e0080e7          	jalr	1760(ra) # 8020018e <printf>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80201ab6:	142025f3          	csrr	a1,scause
  printf("scause: %p\n", r_scause());
    80201aba:	00009517          	auipc	a0,0x9
    80201abe:	b2650513          	addi	a0,a0,-1242 # 8020a5e0 <digits+0x260>
    80201ac2:	ffffe097          	auipc	ra,0xffffe
    80201ac6:	6cc080e7          	jalr	1740(ra) # 8020018e <printf>
  asm volatile("csrr %0, stval" : "=r" (x) );
    80201aca:	143025f3          	csrr	a1,stval
  printf("stval: %p\n", r_stval());
    80201ace:	00009517          	auipc	a0,0x9
    80201ad2:	b2250513          	addi	a0,a0,-1246 # 8020a5f0 <digits+0x270>
    80201ad6:	ffffe097          	auipc	ra,0xffffe
    80201ada:	6b8080e7          	jalr	1720(ra) # 8020018e <printf>
  asm volatile("mv %0, sp" : "=r" (x) );
    80201ade:	858a                	mv	a1,sp
  printf("sp: %p\n", r_sp());
    80201ae0:	00009517          	auipc	a0,0x9
    80201ae4:	b2050513          	addi	a0,a0,-1248 # 8020a600 <digits+0x280>
    80201ae8:	ffffe097          	auipc	ra,0xffffe
    80201aec:	6a6080e7          	jalr	1702(ra) # 8020018e <printf>
  asm volatile("mv %0, tp" : "=r" (x) );
    80201af0:	8592                	mv	a1,tp
  printf("tp: %p\n", r_tp());
    80201af2:	00009517          	auipc	a0,0x9
    80201af6:	b1650513          	addi	a0,a0,-1258 # 8020a608 <digits+0x288>
    80201afa:	ffffe097          	auipc	ra,0xffffe
    80201afe:	694080e7          	jalr	1684(ra) # 8020018e <printf>
  asm volatile("mv %0, ra" : "=r" (x) );
    80201b02:	8586                	mv	a1,ra
  printf("ra: %p\n", r_ra());
    80201b04:	00009517          	auipc	a0,0x9
    80201b08:	b0c50513          	addi	a0,a0,-1268 # 8020a610 <digits+0x290>
    80201b0c:	ffffe097          	auipc	ra,0xffffe
    80201b10:	682080e7          	jalr	1666(ra) # 8020018e <printf>
  printf("}\n");
    80201b14:	00009517          	auipc	a0,0x9
    80201b18:	b0450513          	addi	a0,a0,-1276 # 8020a618 <digits+0x298>
    80201b1c:	ffffe097          	auipc	ra,0xffffe
    80201b20:	672080e7          	jalr	1650(ra) # 8020018e <printf>
}
    80201b24:	60a2                	ld	ra,8(sp)
    80201b26:	6402                	ld	s0,0(sp)
    80201b28:	0141                	addi	sp,sp,16
    80201b2a:	8082                	ret

0000000080201b2c <procinit>:
{
    80201b2c:	7179                	addi	sp,sp,-48
    80201b2e:	f406                	sd	ra,40(sp)
    80201b30:	f022                	sd	s0,32(sp)
    80201b32:	ec26                	sd	s1,24(sp)
    80201b34:	e84a                	sd	s2,16(sp)
    80201b36:	e44e                	sd	s3,8(sp)
    80201b38:	1800                	addi	s0,sp,48
  initlock(&pid_lock, "nextpid");
    80201b3a:	00009597          	auipc	a1,0x9
    80201b3e:	ae658593          	addi	a1,a1,-1306 # 8020a620 <digits+0x2a0>
    80201b42:	00015517          	auipc	a0,0x15
    80201b46:	51e50513          	addi	a0,a0,1310 # 80217060 <pid_lock>
    80201b4a:	fffff097          	auipc	ra,0xfffff
    80201b4e:	b38080e7          	jalr	-1224(ra) # 80200682 <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b52:	00015497          	auipc	s1,0x15
    80201b56:	62e48493          	addi	s1,s1,1582 # 80217180 <proc>
      initlock(&p->lock, "proc");
    80201b5a:	00009997          	auipc	s3,0x9
    80201b5e:	ace98993          	addi	s3,s3,-1330 # 8020a628 <digits+0x2a8>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b62:	0002d917          	auipc	s2,0x2d
    80201b66:	86e90913          	addi	s2,s2,-1938 # 8022e3d0 <bcache>
      initlock(&p->lock, "proc");
    80201b6a:	85ce                	mv	a1,s3
    80201b6c:	8526                	mv	a0,s1
    80201b6e:	fffff097          	auipc	ra,0xfffff
    80201b72:	b14080e7          	jalr	-1260(ra) # 80200682 <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b76:	76848493          	addi	s1,s1,1896
    80201b7a:	ff2498e3          	bne	s1,s2,80201b6a <procinit+0x3e>
  memset(cpus, 0, sizeof(cpus));
    80201b7e:	10000613          	li	a2,256
    80201b82:	4581                	li	a1,0
    80201b84:	00015517          	auipc	a0,0x15
    80201b88:	4f450513          	addi	a0,a0,1268 # 80217078 <cpus>
    80201b8c:	fffff097          	auipc	ra,0xfffff
    80201b90:	bd6080e7          	jalr	-1066(ra) # 80200762 <memset>
}
    80201b94:	70a2                	ld	ra,40(sp)
    80201b96:	7402                	ld	s0,32(sp)
    80201b98:	64e2                	ld	s1,24(sp)
    80201b9a:	6942                	ld	s2,16(sp)
    80201b9c:	69a2                	ld	s3,8(sp)
    80201b9e:	6145                	addi	sp,sp,48
    80201ba0:	8082                	ret

0000000080201ba2 <cpuid>:
{
    80201ba2:	1141                	addi	sp,sp,-16
    80201ba4:	e422                	sd	s0,8(sp)
    80201ba6:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    80201ba8:	8512                	mv	a0,tp
}
    80201baa:	2501                	sext.w	a0,a0
    80201bac:	6422                	ld	s0,8(sp)
    80201bae:	0141                	addi	sp,sp,16
    80201bb0:	8082                	ret

0000000080201bb2 <mycpu>:
mycpu(void) {
    80201bb2:	1141                	addi	sp,sp,-16
    80201bb4:	e422                	sd	s0,8(sp)
    80201bb6:	0800                	addi	s0,sp,16
    80201bb8:	8792                	mv	a5,tp
  struct cpu *c = &cpus[id];
    80201bba:	2781                	sext.w	a5,a5
    80201bbc:	079e                	slli	a5,a5,0x7
}
    80201bbe:	00015517          	auipc	a0,0x15
    80201bc2:	4ba50513          	addi	a0,a0,1210 # 80217078 <cpus>
    80201bc6:	953e                	add	a0,a0,a5
    80201bc8:	6422                	ld	s0,8(sp)
    80201bca:	0141                	addi	sp,sp,16
    80201bcc:	8082                	ret

0000000080201bce <myproc>:
myproc(void) {
    80201bce:	1101                	addi	sp,sp,-32
    80201bd0:	ec06                	sd	ra,24(sp)
    80201bd2:	e822                	sd	s0,16(sp)
    80201bd4:	e426                	sd	s1,8(sp)
    80201bd6:	1000                	addi	s0,sp,32
  push_off();
    80201bd8:	fffff097          	auipc	ra,0xfffff
    80201bdc:	9fe080e7          	jalr	-1538(ra) # 802005d6 <push_off>
    80201be0:	8792                	mv	a5,tp
  struct proc *p = c->proc;
    80201be2:	2781                	sext.w	a5,a5
    80201be4:	079e                	slli	a5,a5,0x7
    80201be6:	00015717          	auipc	a4,0x15
    80201bea:	47a70713          	addi	a4,a4,1146 # 80217060 <pid_lock>
    80201bee:	97ba                	add	a5,a5,a4
    80201bf0:	6f84                	ld	s1,24(a5)
  pop_off();
    80201bf2:	fffff097          	auipc	ra,0xfffff
    80201bf6:	a30080e7          	jalr	-1488(ra) # 80200622 <pop_off>
}
    80201bfa:	8526                	mv	a0,s1
    80201bfc:	60e2                	ld	ra,24(sp)
    80201bfe:	6442                	ld	s0,16(sp)
    80201c00:	64a2                	ld	s1,8(sp)
    80201c02:	6105                	addi	sp,sp,32
    80201c04:	8082                	ret

0000000080201c06 <forkret>:
{
    80201c06:	1101                	addi	sp,sp,-32
    80201c08:	ec06                	sd	ra,24(sp)
    80201c0a:	e822                	sd	s0,16(sp)
    80201c0c:	e426                	sd	s1,8(sp)
    80201c0e:	1000                	addi	s0,sp,32
  release(&myproc()->lock);
    80201c10:	00000097          	auipc	ra,0x0
    80201c14:	fbe080e7          	jalr	-66(ra) # 80201bce <myproc>
    80201c18:	fffff097          	auipc	ra,0xfffff
    80201c1c:	b02080e7          	jalr	-1278(ra) # 8020071a <release>
  if (first) {
    80201c20:	0000a797          	auipc	a5,0xa
    80201c24:	3e07a783          	lw	a5,992(a5) # 8020c000 <first.1>
    80201c28:	eb91                	bnez	a5,80201c3c <forkret+0x36>
  usertrapret();
    80201c2a:	00001097          	auipc	ra,0x1
    80201c2e:	e34080e7          	jalr	-460(ra) # 80202a5e <usertrapret>
}
    80201c32:	60e2                	ld	ra,24(sp)
    80201c34:	6442                	ld	s0,16(sp)
    80201c36:	64a2                	ld	s1,8(sp)
    80201c38:	6105                	addi	sp,sp,32
    80201c3a:	8082                	ret
    first = 0;
    80201c3c:	0000a797          	auipc	a5,0xa
    80201c40:	3c07a223          	sw	zero,964(a5) # 8020c000 <first.1>
    fat32_init();
    80201c44:	00005097          	auipc	ra,0x5
    80201c48:	f60080e7          	jalr	-160(ra) # 80206ba4 <fat32_init>
    myproc()->cwd = ename("/");
    80201c4c:	00000097          	auipc	ra,0x0
    80201c50:	f82080e7          	jalr	-126(ra) # 80201bce <myproc>
    80201c54:	84aa                	mv	s1,a0
    80201c56:	00009517          	auipc	a0,0x9
    80201c5a:	9da50513          	addi	a0,a0,-1574 # 8020a630 <digits+0x2b0>
    80201c5e:	00006097          	auipc	ra,0x6
    80201c62:	19e080e7          	jalr	414(ra) # 80207dfc <ename>
    80201c66:	44a4b423          	sd	a0,1096(s1)
    80201c6a:	b7c1                	j	80201c2a <forkret+0x24>

0000000080201c6c <allocpid>:
allocpid() {
    80201c6c:	1101                	addi	sp,sp,-32
    80201c6e:	ec06                	sd	ra,24(sp)
    80201c70:	e822                	sd	s0,16(sp)
    80201c72:	e426                	sd	s1,8(sp)
    80201c74:	e04a                	sd	s2,0(sp)
    80201c76:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80201c78:	00015917          	auipc	s2,0x15
    80201c7c:	3e890913          	addi	s2,s2,1000 # 80217060 <pid_lock>
    80201c80:	854a                	mv	a0,s2
    80201c82:	fffff097          	auipc	ra,0xfffff
    80201c86:	a44080e7          	jalr	-1468(ra) # 802006c6 <acquire>
  pid = nextpid;
    80201c8a:	0000a797          	auipc	a5,0xa
    80201c8e:	37678793          	addi	a5,a5,886 # 8020c000 <first.1>
    80201c92:	43c4                	lw	s1,4(a5)
  nextpid = nextpid + 1;
    80201c94:	0014871b          	addiw	a4,s1,1
    80201c98:	c3d8                	sw	a4,4(a5)
  release(&pid_lock);
    80201c9a:	854a                	mv	a0,s2
    80201c9c:	fffff097          	auipc	ra,0xfffff
    80201ca0:	a7e080e7          	jalr	-1410(ra) # 8020071a <release>
}
    80201ca4:	8526                	mv	a0,s1
    80201ca6:	60e2                	ld	ra,24(sp)
    80201ca8:	6442                	ld	s0,16(sp)
    80201caa:	64a2                	ld	s1,8(sp)
    80201cac:	6902                	ld	s2,0(sp)
    80201cae:	6105                	addi	sp,sp,32
    80201cb0:	8082                	ret

0000000080201cb2 <proc_pagetable>:
{
    80201cb2:	1101                	addi	sp,sp,-32
    80201cb4:	ec06                	sd	ra,24(sp)
    80201cb6:	e822                	sd	s0,16(sp)
    80201cb8:	e426                	sd	s1,8(sp)
    80201cba:	e04a                	sd	s2,0(sp)
    80201cbc:	1000                	addi	s0,sp,32
    80201cbe:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80201cc0:	fffff097          	auipc	ra,0xfffff
    80201cc4:	23c080e7          	jalr	572(ra) # 80200efc <uvmcreate>
    80201cc8:	84aa                	mv	s1,a0
  if(pagetable == 0)
    80201cca:	c121                	beqz	a0,80201d0a <proc_pagetable+0x58>
  if(mappages(pagetable, TRAMPOLINE, PGSIZE,
    80201ccc:	4729                	li	a4,10
    80201cce:	0000d697          	auipc	a3,0xd
    80201cd2:	0a26b683          	ld	a3,162(a3) # 8020ed70 <_GLOBAL_OFFSET_TABLE_+0x8>
    80201cd6:	6605                	lui	a2,0x1
    80201cd8:	040005b7          	lui	a1,0x4000
    80201cdc:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201cde:	05b2                	slli	a1,a1,0xc
    80201ce0:	fffff097          	auipc	ra,0xfffff
    80201ce4:	f88080e7          	jalr	-120(ra) # 80200c68 <mappages>
    80201ce8:	02054863          	bltz	a0,80201d18 <proc_pagetable+0x66>
  if(mappages(pagetable, TRAPFRAME, PGSIZE,
    80201cec:	4719                	li	a4,6
    80201cee:	06093683          	ld	a3,96(s2)
    80201cf2:	6605                	lui	a2,0x1
    80201cf4:	020005b7          	lui	a1,0x2000
    80201cf8:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201cfa:	05b6                	slli	a1,a1,0xd
    80201cfc:	8526                	mv	a0,s1
    80201cfe:	fffff097          	auipc	ra,0xfffff
    80201d02:	f6a080e7          	jalr	-150(ra) # 80200c68 <mappages>
    80201d06:	02054163          	bltz	a0,80201d28 <proc_pagetable+0x76>
}
    80201d0a:	8526                	mv	a0,s1
    80201d0c:	60e2                	ld	ra,24(sp)
    80201d0e:	6442                	ld	s0,16(sp)
    80201d10:	64a2                	ld	s1,8(sp)
    80201d12:	6902                	ld	s2,0(sp)
    80201d14:	6105                	addi	sp,sp,32
    80201d16:	8082                	ret
    uvmfree(pagetable, 0);
    80201d18:	4581                	li	a1,0
    80201d1a:	8526                	mv	a0,s1
    80201d1c:	fffff097          	auipc	ra,0xfffff
    80201d20:	466080e7          	jalr	1126(ra) # 80201182 <uvmfree>
    return NULL;
    80201d24:	4481                	li	s1,0
    80201d26:	b7d5                	j	80201d0a <proc_pagetable+0x58>
    vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201d28:	4681                	li	a3,0
    80201d2a:	4605                	li	a2,1
    80201d2c:	040005b7          	lui	a1,0x4000
    80201d30:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d32:	05b2                	slli	a1,a1,0xc
    80201d34:	8526                	mv	a0,s1
    80201d36:	fffff097          	auipc	ra,0xfffff
    80201d3a:	0ec080e7          	jalr	236(ra) # 80200e22 <vmunmap>
    uvmfree(pagetable, 0);
    80201d3e:	4581                	li	a1,0
    80201d40:	8526                	mv	a0,s1
    80201d42:	fffff097          	auipc	ra,0xfffff
    80201d46:	440080e7          	jalr	1088(ra) # 80201182 <uvmfree>
    return NULL;
    80201d4a:	4481                	li	s1,0
    80201d4c:	bf7d                	j	80201d0a <proc_pagetable+0x58>

0000000080201d4e <proc_freepagetable>:
{
    80201d4e:	1101                	addi	sp,sp,-32
    80201d50:	ec06                	sd	ra,24(sp)
    80201d52:	e822                	sd	s0,16(sp)
    80201d54:	e426                	sd	s1,8(sp)
    80201d56:	e04a                	sd	s2,0(sp)
    80201d58:	1000                	addi	s0,sp,32
    80201d5a:	84aa                	mv	s1,a0
    80201d5c:	892e                	mv	s2,a1
  vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201d5e:	4681                	li	a3,0
    80201d60:	4605                	li	a2,1
    80201d62:	040005b7          	lui	a1,0x4000
    80201d66:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d68:	05b2                	slli	a1,a1,0xc
    80201d6a:	fffff097          	auipc	ra,0xfffff
    80201d6e:	0b8080e7          	jalr	184(ra) # 80200e22 <vmunmap>
  vmunmap(pagetable, TRAPFRAME, 1, 0);
    80201d72:	4681                	li	a3,0
    80201d74:	4605                	li	a2,1
    80201d76:	020005b7          	lui	a1,0x2000
    80201d7a:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201d7c:	05b6                	slli	a1,a1,0xd
    80201d7e:	8526                	mv	a0,s1
    80201d80:	fffff097          	auipc	ra,0xfffff
    80201d84:	0a2080e7          	jalr	162(ra) # 80200e22 <vmunmap>
  uvmfree(pagetable, sz);
    80201d88:	85ca                	mv	a1,s2
    80201d8a:	8526                	mv	a0,s1
    80201d8c:	fffff097          	auipc	ra,0xfffff
    80201d90:	3f6080e7          	jalr	1014(ra) # 80201182 <uvmfree>
}
    80201d94:	60e2                	ld	ra,24(sp)
    80201d96:	6442                	ld	s0,16(sp)
    80201d98:	64a2                	ld	s1,8(sp)
    80201d9a:	6902                	ld	s2,0(sp)
    80201d9c:	6105                	addi	sp,sp,32
    80201d9e:	8082                	ret

0000000080201da0 <freeproc>:
{
    80201da0:	1101                	addi	sp,sp,-32
    80201da2:	ec06                	sd	ra,24(sp)
    80201da4:	e822                	sd	s0,16(sp)
    80201da6:	e426                	sd	s1,8(sp)
    80201da8:	1000                	addi	s0,sp,32
    80201daa:	84aa                	mv	s1,a0
  if(p->trapframe)
    80201dac:	7128                	ld	a0,96(a0)
    80201dae:	c509                	beqz	a0,80201db8 <freeproc+0x18>
    kfree((void*)p->trapframe);
    80201db0:	ffffe097          	auipc	ra,0xffffe
    80201db4:	690080e7          	jalr	1680(ra) # 80200440 <kfree>
  p->trapframe = 0;
    80201db8:	0604b023          	sd	zero,96(s1)
  if (p->kpagetable) {
    80201dbc:	6ca8                	ld	a0,88(s1)
    80201dbe:	c511                	beqz	a0,80201dca <freeproc+0x2a>
    kvmfree(p->kpagetable, 1);
    80201dc0:	4585                	li	a1,1
    80201dc2:	00000097          	auipc	ra,0x0
    80201dc6:	8b2080e7          	jalr	-1870(ra) # 80201674 <kvmfree>
  p->kpagetable = 0;
    80201dca:	0404bc23          	sd	zero,88(s1)
  if(p->pagetable)
    80201dce:	68a8                	ld	a0,80(s1)
    80201dd0:	c511                	beqz	a0,80201ddc <freeproc+0x3c>
    proc_freepagetable(p->pagetable, p->sz);
    80201dd2:	64ac                	ld	a1,72(s1)
    80201dd4:	00000097          	auipc	ra,0x0
    80201dd8:	f7a080e7          	jalr	-134(ra) # 80201d4e <proc_freepagetable>
  p->pagetable = 0;
    80201ddc:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80201de0:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80201de4:	0204ac23          	sw	zero,56(s1)
  p->parent = 0;
    80201de8:	0204b023          	sd	zero,32(s1)
  p->name[0] = 0;
    80201dec:	44048823          	sb	zero,1104(s1)
  p->chan = 0;
    80201df0:	0204b423          	sd	zero,40(s1)
  p->killed = 0;
    80201df4:	0204a823          	sw	zero,48(s1)
  p->xstate = 0;
    80201df8:	0204aa23          	sw	zero,52(s1)
  p->state = UNUSED;
    80201dfc:	0004ac23          	sw	zero,24(s1)
}
    80201e00:	60e2                	ld	ra,24(sp)
    80201e02:	6442                	ld	s0,16(sp)
    80201e04:	64a2                	ld	s1,8(sp)
    80201e06:	6105                	addi	sp,sp,32
    80201e08:	8082                	ret

0000000080201e0a <allocproc>:
{
    80201e0a:	7179                	addi	sp,sp,-48
    80201e0c:	f406                	sd	ra,40(sp)
    80201e0e:	f022                	sd	s0,32(sp)
    80201e10:	ec26                	sd	s1,24(sp)
    80201e12:	e84a                	sd	s2,16(sp)
    80201e14:	e44e                	sd	s3,8(sp)
    80201e16:	1800                	addi	s0,sp,48
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e18:	00015497          	auipc	s1,0x15
    80201e1c:	36848493          	addi	s1,s1,872 # 80217180 <proc>
    80201e20:	0002c997          	auipc	s3,0x2c
    80201e24:	5b098993          	addi	s3,s3,1456 # 8022e3d0 <bcache>
    acquire(&p->lock);
    80201e28:	8526                	mv	a0,s1
    80201e2a:	fffff097          	auipc	ra,0xfffff
    80201e2e:	89c080e7          	jalr	-1892(ra) # 802006c6 <acquire>
    if(p->state == UNUSED) {
    80201e32:	4c9c                	lw	a5,24(s1)
    80201e34:	cf81                	beqz	a5,80201e4c <allocproc+0x42>
      release(&p->lock);
    80201e36:	8526                	mv	a0,s1
    80201e38:	fffff097          	auipc	ra,0xfffff
    80201e3c:	8e2080e7          	jalr	-1822(ra) # 8020071a <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e40:	76848493          	addi	s1,s1,1896
    80201e44:	ff3492e3          	bne	s1,s3,80201e28 <allocproc+0x1e>
  return NULL;
    80201e48:	4481                	li	s1,0
    80201e4a:	a895                	j	80201ebe <allocproc+0xb4>
  p->pid = allocpid();
    80201e4c:	00000097          	auipc	ra,0x0
    80201e50:	e20080e7          	jalr	-480(ra) # 80201c6c <allocpid>
    80201e54:	dc88                	sw	a0,56(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201e56:	ffffe097          	auipc	ra,0xffffe
    80201e5a:	704080e7          	jalr	1796(ra) # 8020055a <kalloc>
    80201e5e:	89aa                	mv	s3,a0
    80201e60:	f0a8                	sd	a0,96(s1)
    80201e62:	c535                	beqz	a0,80201ece <allocproc+0xc4>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201e64:	8526                	mv	a0,s1
    80201e66:	00000097          	auipc	ra,0x0
    80201e6a:	e4c080e7          	jalr	-436(ra) # 80201cb2 <proc_pagetable>
    80201e6e:	e8a8                	sd	a0,80(s1)
    80201e70:	c535                	beqz	a0,80201edc <allocproc+0xd2>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80201e72:	00000097          	auipc	ra,0x0
    80201e76:	85c080e7          	jalr	-1956(ra) # 802016ce <proc_kpagetable>
    80201e7a:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201e7c:	c125                	beqz	a0,80201edc <allocproc+0xd2>
  p->kstack = VKSTACK;
    80201e7e:	0fb00793          	li	a5,251
    80201e82:	07fa                	slli	a5,a5,0x1e
    80201e84:	e0bc                	sd	a5,64(s1)
  for (int i = 0; i < NVMA; i++) {
    80201e86:	46848793          	addi	a5,s1,1128
    80201e8a:	76848913          	addi	s2,s1,1896
    p->vmas[i].valid = 0;
    80201e8e:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < NVMA; i++) {
    80201e92:	03078793          	addi	a5,a5,48
    80201e96:	ff279ce3          	bne	a5,s2,80201e8e <allocproc+0x84>
  memset(&p->context, 0, sizeof(p->context));
    80201e9a:	07000613          	li	a2,112
    80201e9e:	4581                	li	a1,0
    80201ea0:	06848513          	addi	a0,s1,104
    80201ea4:	fffff097          	auipc	ra,0xfffff
    80201ea8:	8be080e7          	jalr	-1858(ra) # 80200762 <memset>
  p->context.ra = (uint64)forkret;
    80201eac:	00000797          	auipc	a5,0x0
    80201eb0:	d5a78793          	addi	a5,a5,-678 # 80201c06 <forkret>
    80201eb4:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    80201eb6:	60bc                	ld	a5,64(s1)
    80201eb8:	6705                	lui	a4,0x1
    80201eba:	97ba                	add	a5,a5,a4
    80201ebc:	f8bc                	sd	a5,112(s1)
}
    80201ebe:	8526                	mv	a0,s1
    80201ec0:	70a2                	ld	ra,40(sp)
    80201ec2:	7402                	ld	s0,32(sp)
    80201ec4:	64e2                	ld	s1,24(sp)
    80201ec6:	6942                	ld	s2,16(sp)
    80201ec8:	69a2                	ld	s3,8(sp)
    80201eca:	6145                	addi	sp,sp,48
    80201ecc:	8082                	ret
    release(&p->lock);
    80201ece:	8526                	mv	a0,s1
    80201ed0:	fffff097          	auipc	ra,0xfffff
    80201ed4:	84a080e7          	jalr	-1974(ra) # 8020071a <release>
    return NULL;
    80201ed8:	84ce                	mv	s1,s3
    80201eda:	b7d5                	j	80201ebe <allocproc+0xb4>
    freeproc(p);
    80201edc:	8526                	mv	a0,s1
    80201ede:	00000097          	auipc	ra,0x0
    80201ee2:	ec2080e7          	jalr	-318(ra) # 80201da0 <freeproc>
    release(&p->lock);
    80201ee6:	8526                	mv	a0,s1
    80201ee8:	fffff097          	auipc	ra,0xfffff
    80201eec:	832080e7          	jalr	-1998(ra) # 8020071a <release>
    return NULL;
    80201ef0:	4481                	li	s1,0
    80201ef2:	b7f1                	j	80201ebe <allocproc+0xb4>

0000000080201ef4 <userinit>:
{
    80201ef4:	1101                	addi	sp,sp,-32
    80201ef6:	ec06                	sd	ra,24(sp)
    80201ef8:	e822                	sd	s0,16(sp)
    80201efa:	e426                	sd	s1,8(sp)
    80201efc:	e04a                	sd	s2,0(sp)
    80201efe:	1000                	addi	s0,sp,32
  p = allocproc();
    80201f00:	00000097          	auipc	ra,0x0
    80201f04:	f0a080e7          	jalr	-246(ra) # 80201e0a <allocproc>
    80201f08:	84aa                	mv	s1,a0
  initproc = p;
    80201f0a:	00015797          	auipc	a5,0x15
    80201f0e:	26a7b723          	sd	a0,622(a5) # 80217178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201f12:	6905                	lui	s2,0x1
    80201f14:	ce090693          	addi	a3,s2,-800 # ce0 <_entry-0x801ff320>
    80201f18:	0000a617          	auipc	a2,0xa
    80201f1c:	0f060613          	addi	a2,a2,240 # 8020c008 <initcode>
    80201f20:	6d2c                	ld	a1,88(a0)
    80201f22:	6928                	ld	a0,80(a0)
    80201f24:	fffff097          	auipc	ra,0xfffff
    80201f28:	006080e7          	jalr	6(ra) # 80200f2a <uvminit>
  p->sz = PGSIZE;
    80201f2c:	0524b423          	sd	s2,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201f30:	70bc                	ld	a5,96(s1)
    80201f32:	0007bc23          	sd	zero,24(a5)
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201f36:	70bc                	ld	a5,96(s1)
    80201f38:	0327b823          	sd	s2,48(a5)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201f3c:	4641                	li	a2,16
    80201f3e:	00008597          	auipc	a1,0x8
    80201f42:	6fa58593          	addi	a1,a1,1786 # 8020a638 <digits+0x2b8>
    80201f46:	45048513          	addi	a0,s1,1104
    80201f4a:	fffff097          	auipc	ra,0xfffff
    80201f4e:	96a080e7          	jalr	-1686(ra) # 802008b4 <safestrcpy>
  p->state = RUNNABLE;
    80201f52:	4789                	li	a5,2
    80201f54:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201f56:	4604a023          	sw	zero,1120(s1)
  release(&p->lock);
    80201f5a:	8526                	mv	a0,s1
    80201f5c:	ffffe097          	auipc	ra,0xffffe
    80201f60:	7be080e7          	jalr	1982(ra) # 8020071a <release>
}
    80201f64:	60e2                	ld	ra,24(sp)
    80201f66:	6442                	ld	s0,16(sp)
    80201f68:	64a2                	ld	s1,8(sp)
    80201f6a:	6902                	ld	s2,0(sp)
    80201f6c:	6105                	addi	sp,sp,32
    80201f6e:	8082                	ret

0000000080201f70 <growproc>:
{
    80201f70:	1101                	addi	sp,sp,-32
    80201f72:	ec06                	sd	ra,24(sp)
    80201f74:	e822                	sd	s0,16(sp)
    80201f76:	e426                	sd	s1,8(sp)
    80201f78:	e04a                	sd	s2,0(sp)
    80201f7a:	1000                	addi	s0,sp,32
    80201f7c:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201f7e:	00000097          	auipc	ra,0x0
    80201f82:	c50080e7          	jalr	-944(ra) # 80201bce <myproc>
    80201f86:	892a                	mv	s2,a0
  sz = p->sz;
    80201f88:	6530                	ld	a2,72(a0)
    80201f8a:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201f8e:	00904f63          	bgtz	s1,80201fac <growproc+0x3c>
  } else if(n < 0){
    80201f92:	0204ce63          	bltz	s1,80201fce <growproc+0x5e>
  p->sz = sz;
    80201f96:	1782                	slli	a5,a5,0x20
    80201f98:	9381                	srli	a5,a5,0x20
    80201f9a:	04f93423          	sd	a5,72(s2)
  return 0;
    80201f9e:	4501                	li	a0,0
}
    80201fa0:	60e2                	ld	ra,24(sp)
    80201fa2:	6442                	ld	s0,16(sp)
    80201fa4:	64a2                	ld	s1,8(sp)
    80201fa6:	6902                	ld	s2,0(sp)
    80201fa8:	6105                	addi	sp,sp,32
    80201faa:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201fac:	00f486bb          	addw	a3,s1,a5
    80201fb0:	1682                	slli	a3,a3,0x20
    80201fb2:	9281                	srli	a3,a3,0x20
    80201fb4:	1602                	slli	a2,a2,0x20
    80201fb6:	9201                	srli	a2,a2,0x20
    80201fb8:	6d2c                	ld	a1,88(a0)
    80201fba:	6928                	ld	a0,80(a0)
    80201fbc:	fffff097          	auipc	ra,0xfffff
    80201fc0:	064080e7          	jalr	100(ra) # 80201020 <uvmalloc>
    80201fc4:	0005079b          	sext.w	a5,a0
    80201fc8:	f7f9                	bnez	a5,80201f96 <growproc+0x26>
      return -1;
    80201fca:	557d                	li	a0,-1
    80201fcc:	bfd1                	j	80201fa0 <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    80201fce:	00f486bb          	addw	a3,s1,a5
    80201fd2:	1682                	slli	a3,a3,0x20
    80201fd4:	9281                	srli	a3,a3,0x20
    80201fd6:	1602                	slli	a2,a2,0x20
    80201fd8:	9201                	srli	a2,a2,0x20
    80201fda:	6d2c                	ld	a1,88(a0)
    80201fdc:	6928                	ld	a0,80(a0)
    80201fde:	fffff097          	auipc	ra,0xfffff
    80201fe2:	fd6080e7          	jalr	-42(ra) # 80200fb4 <uvmdealloc>
    80201fe6:	0005079b          	sext.w	a5,a0
    80201fea:	b775                	j	80201f96 <growproc+0x26>

0000000080201fec <clone>:
{
    80201fec:	7139                	addi	sp,sp,-64
    80201fee:	fc06                	sd	ra,56(sp)
    80201ff0:	f822                	sd	s0,48(sp)
    80201ff2:	f426                	sd	s1,40(sp)
    80201ff4:	f04a                	sd	s2,32(sp)
    80201ff6:	ec4e                	sd	s3,24(sp)
    80201ff8:	e852                	sd	s4,16(sp)
    80201ffa:	e456                	sd	s5,8(sp)
    80201ffc:	0080                	addi	s0,sp,64
    80201ffe:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80202000:	00000097          	auipc	ra,0x0
    80202004:	bce080e7          	jalr	-1074(ra) # 80201bce <myproc>
    80202008:	8aaa                	mv	s5,a0
  if((np = allocproc()) == 0){
    8020200a:	00000097          	auipc	ra,0x0
    8020200e:	e00080e7          	jalr	-512(ra) # 80201e0a <allocproc>
    80202012:	14050d63          	beqz	a0,8020216c <clone+0x180>
    80202016:	8a2a                	mv	s4,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80202018:	048ab683          	ld	a3,72(s5)
    8020201c:	6d30                	ld	a2,88(a0)
    8020201e:	692c                	ld	a1,80(a0)
    80202020:	050ab503          	ld	a0,80(s5)
    80202024:	fffff097          	auipc	ra,0xfffff
    80202028:	198080e7          	jalr	408(ra) # 802011bc <uvmcopy>
    8020202c:	04054e63          	bltz	a0,80202088 <clone+0x9c>
  np->sz = p->sz;
    80202030:	048ab783          	ld	a5,72(s5)
    80202034:	04fa3423          	sd	a5,72(s4)
  *(np->trapframe) = *(p->trapframe);
    80202038:	060ab683          	ld	a3,96(s5)
    8020203c:	87b6                	mv	a5,a3
    8020203e:	060a3703          	ld	a4,96(s4)
    80202042:	12068693          	addi	a3,a3,288
    80202046:	0007b883          	ld	a7,0(a5)
    8020204a:	0087b803          	ld	a6,8(a5)
    8020204e:	6b88                	ld	a0,16(a5)
    80202050:	6f90                	ld	a2,24(a5)
    80202052:	01173023          	sd	a7,0(a4) # 1000 <_entry-0x801ff000>
    80202056:	01073423          	sd	a6,8(a4)
    8020205a:	eb08                	sd	a0,16(a4)
    8020205c:	ef10                	sd	a2,24(a4)
    8020205e:	02078793          	addi	a5,a5,32
    80202062:	02070713          	addi	a4,a4,32
    80202066:	fed790e3          	bne	a5,a3,80202046 <clone+0x5a>
  np->trapframe->a0 = 0;
    8020206a:	060a3783          	ld	a5,96(s4)
    8020206e:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    80202072:	c481                	beqz	s1,8020207a <clone+0x8e>
    np->trapframe->sp = stack;
    80202074:	060a3783          	ld	a5,96(s4)
    80202078:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    8020207a:	0d8a8493          	addi	s1,s5,216
    8020207e:	0d8a0913          	addi	s2,s4,216
    80202082:	448a8993          	addi	s3,s5,1096
    80202086:	a03d                	j	802020b4 <clone+0xc8>
    freeproc(np);
    80202088:	8552                	mv	a0,s4
    8020208a:	00000097          	auipc	ra,0x0
    8020208e:	d16080e7          	jalr	-746(ra) # 80201da0 <freeproc>
    release(&np->lock);
    80202092:	8552                	mv	a0,s4
    80202094:	ffffe097          	auipc	ra,0xffffe
    80202098:	686080e7          	jalr	1670(ra) # 8020071a <release>
    return -1;
    8020209c:	54fd                	li	s1,-1
    8020209e:	a86d                	j	80202158 <clone+0x16c>
      np->ofile[i] = filedup(p->ofile[i]);
    802020a0:	00002097          	auipc	ra,0x2
    802020a4:	288080e7          	jalr	648(ra) # 80204328 <filedup>
    802020a8:	00a93023          	sd	a0,0(s2)
  for(int i = 0; i < NOFILE; i++)
    802020ac:	04a1                	addi	s1,s1,8
    802020ae:	0921                	addi	s2,s2,8
    802020b0:	01348563          	beq	s1,s3,802020ba <clone+0xce>
    if(p->ofile[i])
    802020b4:	6088                	ld	a0,0(s1)
    802020b6:	f56d                	bnez	a0,802020a0 <clone+0xb4>
    802020b8:	bfd5                	j	802020ac <clone+0xc0>
  np->cwd = edup(p->cwd);
    802020ba:	448ab503          	ld	a0,1096(s5)
    802020be:	00005097          	auipc	ra,0x5
    802020c2:	352080e7          	jalr	850(ra) # 80207410 <edup>
    802020c6:	44aa3423          	sd	a0,1096(s4)
  safestrcpy(np->name, p->name, sizeof(p->name));
    802020ca:	4641                	li	a2,16
    802020cc:	450a8593          	addi	a1,s5,1104
    802020d0:	450a0513          	addi	a0,s4,1104
    802020d4:	ffffe097          	auipc	ra,0xffffe
    802020d8:	7e0080e7          	jalr	2016(ra) # 802008b4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    802020dc:	468a8913          	addi	s2,s5,1128
    802020e0:	468a0493          	addi	s1,s4,1128
    802020e4:	768a0993          	addi	s3,s4,1896
    802020e8:	a039                	j	802020f6 <clone+0x10a>
    802020ea:	03090913          	addi	s2,s2,48
    802020ee:	03048493          	addi	s1,s1,48
    802020f2:	03348d63          	beq	s1,s3,8020212c <clone+0x140>
    if (p->vmas[i].valid) {
    802020f6:	00092783          	lw	a5,0(s2)
    802020fa:	dbe5                	beqz	a5,802020ea <clone+0xfe>
      np->vmas[i] = p->vmas[i];
    802020fc:	00093583          	ld	a1,0(s2)
    80202100:	00893603          	ld	a2,8(s2)
    80202104:	01093683          	ld	a3,16(s2)
    80202108:	01893703          	ld	a4,24(s2)
    8020210c:	02093503          	ld	a0,32(s2)
    80202110:	02893783          	ld	a5,40(s2)
    80202114:	e08c                	sd	a1,0(s1)
    80202116:	e490                	sd	a2,8(s1)
    80202118:	e894                	sd	a3,16(s1)
    8020211a:	ec98                	sd	a4,24(s1)
    8020211c:	f088                	sd	a0,32(s1)
    8020211e:	f49c                	sd	a5,40(s1)
      if (np->vmas[i].vm_file) {
    80202120:	d569                	beqz	a0,802020ea <clone+0xfe>
        filedup(np->vmas[i].vm_file);
    80202122:	00002097          	auipc	ra,0x2
    80202126:	206080e7          	jalr	518(ra) # 80204328 <filedup>
    8020212a:	b7c1                	j	802020ea <clone+0xfe>
  pid = np->pid;
    8020212c:	038a2483          	lw	s1,56(s4)
  release(&np->lock);
    80202130:	8552                	mv	a0,s4
    80202132:	ffffe097          	auipc	ra,0xffffe
    80202136:	5e8080e7          	jalr	1512(ra) # 8020071a <release>
  np->parent = p;
    8020213a:	035a3023          	sd	s5,32(s4)
  acquire(&np->lock);
    8020213e:	8552                	mv	a0,s4
    80202140:	ffffe097          	auipc	ra,0xffffe
    80202144:	586080e7          	jalr	1414(ra) # 802006c6 <acquire>
  np->state = RUNNABLE;
    80202148:	4789                	li	a5,2
    8020214a:	00fa2c23          	sw	a5,24(s4)
  release(&np->lock);
    8020214e:	8552                	mv	a0,s4
    80202150:	ffffe097          	auipc	ra,0xffffe
    80202154:	5ca080e7          	jalr	1482(ra) # 8020071a <release>
}
    80202158:	8526                	mv	a0,s1
    8020215a:	70e2                	ld	ra,56(sp)
    8020215c:	7442                	ld	s0,48(sp)
    8020215e:	74a2                	ld	s1,40(sp)
    80202160:	7902                	ld	s2,32(sp)
    80202162:	69e2                	ld	s3,24(sp)
    80202164:	6a42                	ld	s4,16(sp)
    80202166:	6aa2                	ld	s5,8(sp)
    80202168:	6121                	addi	sp,sp,64
    8020216a:	8082                	ret
    return -1;
    8020216c:	54fd                	li	s1,-1
    8020216e:	b7ed                	j	80202158 <clone+0x16c>

0000000080202170 <reparent>:
{
    80202170:	7179                	addi	sp,sp,-48
    80202172:	f406                	sd	ra,40(sp)
    80202174:	f022                	sd	s0,32(sp)
    80202176:	ec26                	sd	s1,24(sp)
    80202178:	e84a                	sd	s2,16(sp)
    8020217a:	e44e                	sd	s3,8(sp)
    8020217c:	e052                	sd	s4,0(sp)
    8020217e:	1800                	addi	s0,sp,48
    80202180:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80202182:	00015497          	auipc	s1,0x15
    80202186:	ffe48493          	addi	s1,s1,-2 # 80217180 <proc>
      pp->parent = initproc;
    8020218a:	00015a17          	auipc	s4,0x15
    8020218e:	ed6a0a13          	addi	s4,s4,-298 # 80217060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80202192:	0002c997          	auipc	s3,0x2c
    80202196:	23e98993          	addi	s3,s3,574 # 8022e3d0 <bcache>
    8020219a:	a029                	j	802021a4 <reparent+0x34>
    8020219c:	76848493          	addi	s1,s1,1896
    802021a0:	03348363          	beq	s1,s3,802021c6 <reparent+0x56>
    if(pp->parent == p){
    802021a4:	709c                	ld	a5,32(s1)
    802021a6:	ff279be3          	bne	a5,s2,8020219c <reparent+0x2c>
      acquire(&pp->lock);
    802021aa:	8526                	mv	a0,s1
    802021ac:	ffffe097          	auipc	ra,0xffffe
    802021b0:	51a080e7          	jalr	1306(ra) # 802006c6 <acquire>
      pp->parent = initproc;
    802021b4:	118a3783          	ld	a5,280(s4)
    802021b8:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    802021ba:	8526                	mv	a0,s1
    802021bc:	ffffe097          	auipc	ra,0xffffe
    802021c0:	55e080e7          	jalr	1374(ra) # 8020071a <release>
    802021c4:	bfe1                	j	8020219c <reparent+0x2c>
}
    802021c6:	70a2                	ld	ra,40(sp)
    802021c8:	7402                	ld	s0,32(sp)
    802021ca:	64e2                	ld	s1,24(sp)
    802021cc:	6942                	ld	s2,16(sp)
    802021ce:	69a2                	ld	s3,8(sp)
    802021d0:	6a02                	ld	s4,0(sp)
    802021d2:	6145                	addi	sp,sp,48
    802021d4:	8082                	ret

00000000802021d6 <scheduler>:
{
    802021d6:	715d                	addi	sp,sp,-80
    802021d8:	e486                	sd	ra,72(sp)
    802021da:	e0a2                	sd	s0,64(sp)
    802021dc:	fc26                	sd	s1,56(sp)
    802021de:	f84a                	sd	s2,48(sp)
    802021e0:	f44e                	sd	s3,40(sp)
    802021e2:	f052                	sd	s4,32(sp)
    802021e4:	ec56                	sd	s5,24(sp)
    802021e6:	e85a                	sd	s6,16(sp)
    802021e8:	e45e                	sd	s7,8(sp)
    802021ea:	e062                	sd	s8,0(sp)
    802021ec:	0880                	addi	s0,sp,80
    802021ee:	8792                	mv	a5,tp
  int id = r_tp();
    802021f0:	2781                	sext.w	a5,a5
  c->proc = 0;
    802021f2:	00779b13          	slli	s6,a5,0x7
    802021f6:	00015717          	auipc	a4,0x15
    802021fa:	e6a70713          	addi	a4,a4,-406 # 80217060 <pid_lock>
    802021fe:	975a                	add	a4,a4,s6
    80202200:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    80202204:	00015717          	auipc	a4,0x15
    80202208:	e7c70713          	addi	a4,a4,-388 # 80217080 <cpus+0x8>
    8020220c:	9b3a                	add	s6,s6,a4
        c->proc = p;
    8020220e:	079e                	slli	a5,a5,0x7
    80202210:	00015a97          	auipc	s5,0x15
    80202214:	e50a8a93          	addi	s5,s5,-432 # 80217060 <pid_lock>
    80202218:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    8020221a:	5a7d                	li	s4,-1
    8020221c:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    8020221e:	0000db97          	auipc	s7,0xd
    80202222:	b92bbb83          	ld	s7,-1134(s7) # 8020edb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202226:	a8a5                	j	8020229e <scheduler+0xc8>
      release(&p->lock);
    80202228:	8526                	mv	a0,s1
    8020222a:	ffffe097          	auipc	ra,0xffffe
    8020222e:	4f0080e7          	jalr	1264(ra) # 8020071a <release>
    for(p = proc; p < &proc[NPROC]; p++){
    80202232:	76848493          	addi	s1,s1,1896
    80202236:	05248a63          	beq	s1,s2,8020228a <scheduler+0xb4>
      acquire(&p->lock);
    8020223a:	8526                	mv	a0,s1
    8020223c:	ffffe097          	auipc	ra,0xffffe
    80202240:	48a080e7          	jalr	1162(ra) # 802006c6 <acquire>
      if(p->state == RUNNABLE){
    80202244:	4c9c                	lw	a5,24(s1)
    80202246:	ff3791e3          	bne	a5,s3,80202228 <scheduler+0x52>
        p->state = RUNNING;
    8020224a:	478d                	li	a5,3
    8020224c:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    8020224e:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    80202252:	6cbc                	ld	a5,88(s1)
    80202254:	83b1                	srli	a5,a5,0xc
    80202256:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    8020225a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    8020225e:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    80202262:	06848593          	addi	a1,s1,104
    80202266:	855a                	mv	a0,s6
    80202268:	00000097          	auipc	ra,0x0
    8020226c:	750080e7          	jalr	1872(ra) # 802029b8 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    80202270:	000bb783          	ld	a5,0(s7)
    80202274:	83b1                	srli	a5,a5,0xc
    80202276:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    8020227a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    8020227e:	12000073          	sfence.vma
        c->proc = 0;
    80202282:	000abc23          	sd	zero,24(s5)
        found = 1;
    80202286:	4c05                	li	s8,1
    80202288:	b745                	j	80202228 <scheduler+0x52>
    if(found == 0){
    8020228a:	000c1a63          	bnez	s8,8020229e <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020228e:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202292:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202296:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    8020229a:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020229e:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802022a2:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802022a6:	10079073          	csrw	sstatus,a5
    int found = 0;
    802022aa:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++){
    802022ac:	00015497          	auipc	s1,0x15
    802022b0:	ed448493          	addi	s1,s1,-300 # 80217180 <proc>
      if(p->state == RUNNABLE){
    802022b4:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++){
    802022b6:	0002c917          	auipc	s2,0x2c
    802022ba:	11a90913          	addi	s2,s2,282 # 8022e3d0 <bcache>
    802022be:	bfb5                	j	8020223a <scheduler+0x64>

00000000802022c0 <sched>:
{
    802022c0:	7179                	addi	sp,sp,-48
    802022c2:	f406                	sd	ra,40(sp)
    802022c4:	f022                	sd	s0,32(sp)
    802022c6:	ec26                	sd	s1,24(sp)
    802022c8:	e84a                	sd	s2,16(sp)
    802022ca:	e44e                	sd	s3,8(sp)
    802022cc:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802022ce:	00000097          	auipc	ra,0x0
    802022d2:	900080e7          	jalr	-1792(ra) # 80201bce <myproc>
    802022d6:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    802022d8:	ffffe097          	auipc	ra,0xffffe
    802022dc:	3c0080e7          	jalr	960(ra) # 80200698 <holding>
    802022e0:	c93d                	beqz	a0,80202356 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    802022e2:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    802022e4:	2781                	sext.w	a5,a5
    802022e6:	079e                	slli	a5,a5,0x7
    802022e8:	00015717          	auipc	a4,0x15
    802022ec:	d7870713          	addi	a4,a4,-648 # 80217060 <pid_lock>
    802022f0:	97ba                	add	a5,a5,a4
    802022f2:	0907a703          	lw	a4,144(a5)
    802022f6:	4785                	li	a5,1
    802022f8:	06f71763          	bne	a4,a5,80202366 <sched+0xa6>
  if(p->state == RUNNING)
    802022fc:	4c98                	lw	a4,24(s1)
    802022fe:	478d                	li	a5,3
    80202300:	06f70b63          	beq	a4,a5,80202376 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202304:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202308:	8b89                	andi	a5,a5,2
  if(intr_get())
    8020230a:	efb5                	bnez	a5,80202386 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020230c:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8020230e:	00015917          	auipc	s2,0x15
    80202312:	d5290913          	addi	s2,s2,-686 # 80217060 <pid_lock>
    80202316:	2781                	sext.w	a5,a5
    80202318:	079e                	slli	a5,a5,0x7
    8020231a:	97ca                	add	a5,a5,s2
    8020231c:	0947a983          	lw	s3,148(a5)
    80202320:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80202322:	2781                	sext.w	a5,a5
    80202324:	079e                	slli	a5,a5,0x7
    80202326:	00015597          	auipc	a1,0x15
    8020232a:	d5a58593          	addi	a1,a1,-678 # 80217080 <cpus+0x8>
    8020232e:	95be                	add	a1,a1,a5
    80202330:	06848513          	addi	a0,s1,104
    80202334:	00000097          	auipc	ra,0x0
    80202338:	684080e7          	jalr	1668(ra) # 802029b8 <swtch>
    8020233c:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8020233e:	2781                	sext.w	a5,a5
    80202340:	079e                	slli	a5,a5,0x7
    80202342:	993e                	add	s2,s2,a5
    80202344:	09392a23          	sw	s3,148(s2)
}
    80202348:	70a2                	ld	ra,40(sp)
    8020234a:	7402                	ld	s0,32(sp)
    8020234c:	64e2                	ld	s1,24(sp)
    8020234e:	6942                	ld	s2,16(sp)
    80202350:	69a2                	ld	s3,8(sp)
    80202352:	6145                	addi	sp,sp,48
    80202354:	8082                	ret
    panic("sched p->lock");
    80202356:	00008517          	auipc	a0,0x8
    8020235a:	2f250513          	addi	a0,a0,754 # 8020a648 <digits+0x2c8>
    8020235e:	ffffe097          	auipc	ra,0xffffe
    80202362:	de6080e7          	jalr	-538(ra) # 80200144 <panic>
    panic("sched locks");
    80202366:	00008517          	auipc	a0,0x8
    8020236a:	2f250513          	addi	a0,a0,754 # 8020a658 <digits+0x2d8>
    8020236e:	ffffe097          	auipc	ra,0xffffe
    80202372:	dd6080e7          	jalr	-554(ra) # 80200144 <panic>
    panic("sched running");
    80202376:	00008517          	auipc	a0,0x8
    8020237a:	2f250513          	addi	a0,a0,754 # 8020a668 <digits+0x2e8>
    8020237e:	ffffe097          	auipc	ra,0xffffe
    80202382:	dc6080e7          	jalr	-570(ra) # 80200144 <panic>
    panic("sched interruptible");
    80202386:	00008517          	auipc	a0,0x8
    8020238a:	2f250513          	addi	a0,a0,754 # 8020a678 <digits+0x2f8>
    8020238e:	ffffe097          	auipc	ra,0xffffe
    80202392:	db6080e7          	jalr	-586(ra) # 80200144 <panic>

0000000080202396 <exit>:
{
    80202396:	7179                	addi	sp,sp,-48
    80202398:	f406                	sd	ra,40(sp)
    8020239a:	f022                	sd	s0,32(sp)
    8020239c:	ec26                	sd	s1,24(sp)
    8020239e:	e84a                	sd	s2,16(sp)
    802023a0:	e44e                	sd	s3,8(sp)
    802023a2:	e052                	sd	s4,0(sp)
    802023a4:	1800                	addi	s0,sp,48
    802023a6:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802023a8:	00000097          	auipc	ra,0x0
    802023ac:	826080e7          	jalr	-2010(ra) # 80201bce <myproc>
    802023b0:	89aa                	mv	s3,a0
  if(p == initproc)
    802023b2:	00015797          	auipc	a5,0x15
    802023b6:	dc67b783          	ld	a5,-570(a5) # 80217178 <initproc>
    802023ba:	0d850493          	addi	s1,a0,216
    802023be:	44850913          	addi	s2,a0,1096
    802023c2:	02a79363          	bne	a5,a0,802023e8 <exit+0x52>
    panic("init exiting");
    802023c6:	00008517          	auipc	a0,0x8
    802023ca:	2ca50513          	addi	a0,a0,714 # 8020a690 <digits+0x310>
    802023ce:	ffffe097          	auipc	ra,0xffffe
    802023d2:	d76080e7          	jalr	-650(ra) # 80200144 <panic>
      fileclose(f);
    802023d6:	00002097          	auipc	ra,0x2
    802023da:	fa4080e7          	jalr	-92(ra) # 8020437a <fileclose>
      p->ofile[fd] = 0;
    802023de:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    802023e2:	04a1                	addi	s1,s1,8
    802023e4:	01248563          	beq	s1,s2,802023ee <exit+0x58>
    if(p->ofile[fd]){
    802023e8:	6088                	ld	a0,0(s1)
    802023ea:	f575                	bnez	a0,802023d6 <exit+0x40>
    802023ec:	bfdd                	j	802023e2 <exit+0x4c>
  eput(p->cwd);
    802023ee:	4489b503          	ld	a0,1096(s3)
    802023f2:	00005097          	auipc	ra,0x5
    802023f6:	300080e7          	jalr	768(ra) # 802076f2 <eput>
  p->cwd = 0;
    802023fa:	4409b423          	sd	zero,1096(s3)
  vma_free(p);
    802023fe:	854e                	mv	a0,s3
    80202400:	fffff097          	auipc	ra,0xfffff
    80202404:	50e080e7          	jalr	1294(ra) # 8020190e <vma_free>
  acquire(&initproc->lock);
    80202408:	00015497          	auipc	s1,0x15
    8020240c:	c5848493          	addi	s1,s1,-936 # 80217060 <pid_lock>
    80202410:	1184b503          	ld	a0,280(s1)
    80202414:	ffffe097          	auipc	ra,0xffffe
    80202418:	2b2080e7          	jalr	690(ra) # 802006c6 <acquire>
  wakeup1(initproc);
    8020241c:	1184b503          	ld	a0,280(s1)
    80202420:	fffff097          	auipc	ra,0xfffff
    80202424:	5c2080e7          	jalr	1474(ra) # 802019e2 <wakeup1>
  release(&initproc->lock);
    80202428:	1184b503          	ld	a0,280(s1)
    8020242c:	ffffe097          	auipc	ra,0xffffe
    80202430:	2ee080e7          	jalr	750(ra) # 8020071a <release>
  acquire(&p->lock);
    80202434:	854e                	mv	a0,s3
    80202436:	ffffe097          	auipc	ra,0xffffe
    8020243a:	290080e7          	jalr	656(ra) # 802006c6 <acquire>
  struct proc *original_parent = p->parent;
    8020243e:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    80202442:	854e                	mv	a0,s3
    80202444:	ffffe097          	auipc	ra,0xffffe
    80202448:	2d6080e7          	jalr	726(ra) # 8020071a <release>
  acquire(&original_parent->lock);
    8020244c:	8526                	mv	a0,s1
    8020244e:	ffffe097          	auipc	ra,0xffffe
    80202452:	278080e7          	jalr	632(ra) # 802006c6 <acquire>
  acquire(&p->lock);
    80202456:	854e                	mv	a0,s3
    80202458:	ffffe097          	auipc	ra,0xffffe
    8020245c:	26e080e7          	jalr	622(ra) # 802006c6 <acquire>
  reparent(p);
    80202460:	854e                	mv	a0,s3
    80202462:	00000097          	auipc	ra,0x0
    80202466:	d0e080e7          	jalr	-754(ra) # 80202170 <reparent>
  wakeup1(original_parent);
    8020246a:	8526                	mv	a0,s1
    8020246c:	fffff097          	auipc	ra,0xfffff
    80202470:	576080e7          	jalr	1398(ra) # 802019e2 <wakeup1>
  p->xstate = status;
    80202474:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    80202478:	4791                	li	a5,4
    8020247a:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    8020247e:	8526                	mv	a0,s1
    80202480:	ffffe097          	auipc	ra,0xffffe
    80202484:	29a080e7          	jalr	666(ra) # 8020071a <release>
  sched();
    80202488:	00000097          	auipc	ra,0x0
    8020248c:	e38080e7          	jalr	-456(ra) # 802022c0 <sched>
  panic("zombie exit");
    80202490:	00008517          	auipc	a0,0x8
    80202494:	21050513          	addi	a0,a0,528 # 8020a6a0 <digits+0x320>
    80202498:	ffffe097          	auipc	ra,0xffffe
    8020249c:	cac080e7          	jalr	-852(ra) # 80200144 <panic>

00000000802024a0 <yield>:
{
    802024a0:	1101                	addi	sp,sp,-32
    802024a2:	ec06                	sd	ra,24(sp)
    802024a4:	e822                	sd	s0,16(sp)
    802024a6:	e426                	sd	s1,8(sp)
    802024a8:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802024aa:	fffff097          	auipc	ra,0xfffff
    802024ae:	724080e7          	jalr	1828(ra) # 80201bce <myproc>
    802024b2:	84aa                	mv	s1,a0
  acquire(&p->lock);
    802024b4:	ffffe097          	auipc	ra,0xffffe
    802024b8:	212080e7          	jalr	530(ra) # 802006c6 <acquire>
  p->state = RUNNABLE;
    802024bc:	4789                	li	a5,2
    802024be:	cc9c                	sw	a5,24(s1)
  sched();
    802024c0:	00000097          	auipc	ra,0x0
    802024c4:	e00080e7          	jalr	-512(ra) # 802022c0 <sched>
  release(&p->lock);
    802024c8:	8526                	mv	a0,s1
    802024ca:	ffffe097          	auipc	ra,0xffffe
    802024ce:	250080e7          	jalr	592(ra) # 8020071a <release>
}
    802024d2:	60e2                	ld	ra,24(sp)
    802024d4:	6442                	ld	s0,16(sp)
    802024d6:	64a2                	ld	s1,8(sp)
    802024d8:	6105                	addi	sp,sp,32
    802024da:	8082                	ret

00000000802024dc <sleep>:
{
    802024dc:	7179                	addi	sp,sp,-48
    802024de:	f406                	sd	ra,40(sp)
    802024e0:	f022                	sd	s0,32(sp)
    802024e2:	ec26                	sd	s1,24(sp)
    802024e4:	e84a                	sd	s2,16(sp)
    802024e6:	e44e                	sd	s3,8(sp)
    802024e8:	1800                	addi	s0,sp,48
    802024ea:	89aa                	mv	s3,a0
    802024ec:	892e                	mv	s2,a1
  struct proc *p = myproc();
    802024ee:	fffff097          	auipc	ra,0xfffff
    802024f2:	6e0080e7          	jalr	1760(ra) # 80201bce <myproc>
    802024f6:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    802024f8:	05250663          	beq	a0,s2,80202544 <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    802024fc:	ffffe097          	auipc	ra,0xffffe
    80202500:	1ca080e7          	jalr	458(ra) # 802006c6 <acquire>
    release(lk);
    80202504:	854a                	mv	a0,s2
    80202506:	ffffe097          	auipc	ra,0xffffe
    8020250a:	214080e7          	jalr	532(ra) # 8020071a <release>
  p->chan = chan;
    8020250e:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    80202512:	4785                	li	a5,1
    80202514:	cc9c                	sw	a5,24(s1)
  sched();
    80202516:	00000097          	auipc	ra,0x0
    8020251a:	daa080e7          	jalr	-598(ra) # 802022c0 <sched>
  p->chan = 0;
    8020251e:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    80202522:	8526                	mv	a0,s1
    80202524:	ffffe097          	auipc	ra,0xffffe
    80202528:	1f6080e7          	jalr	502(ra) # 8020071a <release>
    acquire(lk);
    8020252c:	854a                	mv	a0,s2
    8020252e:	ffffe097          	auipc	ra,0xffffe
    80202532:	198080e7          	jalr	408(ra) # 802006c6 <acquire>
}
    80202536:	70a2                	ld	ra,40(sp)
    80202538:	7402                	ld	s0,32(sp)
    8020253a:	64e2                	ld	s1,24(sp)
    8020253c:	6942                	ld	s2,16(sp)
    8020253e:	69a2                	ld	s3,8(sp)
    80202540:	6145                	addi	sp,sp,48
    80202542:	8082                	ret
  p->chan = chan;
    80202544:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    80202548:	4785                	li	a5,1
    8020254a:	cd1c                	sw	a5,24(a0)
  sched();
    8020254c:	00000097          	auipc	ra,0x0
    80202550:	d74080e7          	jalr	-652(ra) # 802022c0 <sched>
  p->chan = 0;
    80202554:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    80202558:	bff9                	j	80202536 <sleep+0x5a>

000000008020255a <wait>:
{
    8020255a:	715d                	addi	sp,sp,-80
    8020255c:	e486                	sd	ra,72(sp)
    8020255e:	e0a2                	sd	s0,64(sp)
    80202560:	fc26                	sd	s1,56(sp)
    80202562:	f84a                	sd	s2,48(sp)
    80202564:	f44e                	sd	s3,40(sp)
    80202566:	f052                	sd	s4,32(sp)
    80202568:	ec56                	sd	s5,24(sp)
    8020256a:	e85a                	sd	s6,16(sp)
    8020256c:	e45e                	sd	s7,8(sp)
    8020256e:	0880                	addi	s0,sp,80
    80202570:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    80202572:	fffff097          	auipc	ra,0xfffff
    80202576:	65c080e7          	jalr	1628(ra) # 80201bce <myproc>
    8020257a:	892a                	mv	s2,a0
  acquire(&p->lock);
    8020257c:	ffffe097          	auipc	ra,0xffffe
    80202580:	14a080e7          	jalr	330(ra) # 802006c6 <acquire>
    havekids = 0;
    80202584:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    80202586:	4a11                	li	s4,4
        havekids = 1;
    80202588:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    8020258a:	0002c997          	auipc	s3,0x2c
    8020258e:	e4698993          	addi	s3,s3,-442 # 8022e3d0 <bcache>
    havekids = 0;
    80202592:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    80202594:	00015497          	auipc	s1,0x15
    80202598:	bec48493          	addi	s1,s1,-1044 # 80217180 <proc>
    8020259c:	a8b9                	j	802025fa <wait+0xa0>
          pid = np->pid;
    8020259e:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802025a2:	000b0c63          	beqz	s6,802025ba <wait+0x60>
    802025a6:	4611                	li	a2,4
    802025a8:	03448593          	addi	a1,s1,52
    802025ac:	855a                	mv	a0,s6
    802025ae:	fffff097          	auipc	ra,0xfffff
    802025b2:	dda080e7          	jalr	-550(ra) # 80201388 <copyout2>
    802025b6:	02054263          	bltz	a0,802025da <wait+0x80>
          freeproc(np);
    802025ba:	8526                	mv	a0,s1
    802025bc:	fffff097          	auipc	ra,0xfffff
    802025c0:	7e4080e7          	jalr	2020(ra) # 80201da0 <freeproc>
          release(&np->lock);
    802025c4:	8526                	mv	a0,s1
    802025c6:	ffffe097          	auipc	ra,0xffffe
    802025ca:	154080e7          	jalr	340(ra) # 8020071a <release>
          release(&p->lock);
    802025ce:	854a                	mv	a0,s2
    802025d0:	ffffe097          	auipc	ra,0xffffe
    802025d4:	14a080e7          	jalr	330(ra) # 8020071a <release>
          return pid;
    802025d8:	a8a9                	j	80202632 <wait+0xd8>
            release(&np->lock);
    802025da:	8526                	mv	a0,s1
    802025dc:	ffffe097          	auipc	ra,0xffffe
    802025e0:	13e080e7          	jalr	318(ra) # 8020071a <release>
            release(&p->lock);
    802025e4:	854a                	mv	a0,s2
    802025e6:	ffffe097          	auipc	ra,0xffffe
    802025ea:	134080e7          	jalr	308(ra) # 8020071a <release>
            return -1;
    802025ee:	59fd                	li	s3,-1
    802025f0:	a089                	j	80202632 <wait+0xd8>
    for(np = proc; np < &proc[NPROC]; np++){
    802025f2:	76848493          	addi	s1,s1,1896
    802025f6:	03348463          	beq	s1,s3,8020261e <wait+0xc4>
      if(np->parent == p){
    802025fa:	709c                	ld	a5,32(s1)
    802025fc:	ff279be3          	bne	a5,s2,802025f2 <wait+0x98>
        acquire(&np->lock);
    80202600:	8526                	mv	a0,s1
    80202602:	ffffe097          	auipc	ra,0xffffe
    80202606:	0c4080e7          	jalr	196(ra) # 802006c6 <acquire>
        if(np->state == ZOMBIE){
    8020260a:	4c9c                	lw	a5,24(s1)
    8020260c:	f94789e3          	beq	a5,s4,8020259e <wait+0x44>
        release(&np->lock);
    80202610:	8526                	mv	a0,s1
    80202612:	ffffe097          	auipc	ra,0xffffe
    80202616:	108080e7          	jalr	264(ra) # 8020071a <release>
        havekids = 1;
    8020261a:	8756                	mv	a4,s5
    8020261c:	bfd9                	j	802025f2 <wait+0x98>
    if(!havekids || p->killed){
    8020261e:	c701                	beqz	a4,80202626 <wait+0xcc>
    80202620:	03092783          	lw	a5,48(s2)
    80202624:	c39d                	beqz	a5,8020264a <wait+0xf0>
      release(&p->lock);
    80202626:	854a                	mv	a0,s2
    80202628:	ffffe097          	auipc	ra,0xffffe
    8020262c:	0f2080e7          	jalr	242(ra) # 8020071a <release>
      return -1;
    80202630:	59fd                	li	s3,-1
}
    80202632:	854e                	mv	a0,s3
    80202634:	60a6                	ld	ra,72(sp)
    80202636:	6406                	ld	s0,64(sp)
    80202638:	74e2                	ld	s1,56(sp)
    8020263a:	7942                	ld	s2,48(sp)
    8020263c:	79a2                	ld	s3,40(sp)
    8020263e:	7a02                	ld	s4,32(sp)
    80202640:	6ae2                	ld	s5,24(sp)
    80202642:	6b42                	ld	s6,16(sp)
    80202644:	6ba2                	ld	s7,8(sp)
    80202646:	6161                	addi	sp,sp,80
    80202648:	8082                	ret
    sleep(p, &p->lock);  //DOC: wait-sleep
    8020264a:	85ca                	mv	a1,s2
    8020264c:	854a                	mv	a0,s2
    8020264e:	00000097          	auipc	ra,0x0
    80202652:	e8e080e7          	jalr	-370(ra) # 802024dc <sleep>
    havekids = 0;
    80202656:	bf35                	j	80202592 <wait+0x38>

0000000080202658 <wakeup>:
{
    80202658:	7139                	addi	sp,sp,-64
    8020265a:	fc06                	sd	ra,56(sp)
    8020265c:	f822                	sd	s0,48(sp)
    8020265e:	f426                	sd	s1,40(sp)
    80202660:	f04a                	sd	s2,32(sp)
    80202662:	ec4e                	sd	s3,24(sp)
    80202664:	e852                	sd	s4,16(sp)
    80202666:	e456                	sd	s5,8(sp)
    80202668:	0080                	addi	s0,sp,64
    8020266a:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    8020266c:	00015497          	auipc	s1,0x15
    80202670:	b1448493          	addi	s1,s1,-1260 # 80217180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    80202674:	4985                	li	s3,1
      p->state = RUNNABLE;
    80202676:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    80202678:	0002c917          	auipc	s2,0x2c
    8020267c:	d5890913          	addi	s2,s2,-680 # 8022e3d0 <bcache>
    80202680:	a811                	j	80202694 <wakeup+0x3c>
    release(&p->lock);
    80202682:	8526                	mv	a0,s1
    80202684:	ffffe097          	auipc	ra,0xffffe
    80202688:	096080e7          	jalr	150(ra) # 8020071a <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    8020268c:	76848493          	addi	s1,s1,1896
    80202690:	03248063          	beq	s1,s2,802026b0 <wakeup+0x58>
    acquire(&p->lock);
    80202694:	8526                	mv	a0,s1
    80202696:	ffffe097          	auipc	ra,0xffffe
    8020269a:	030080e7          	jalr	48(ra) # 802006c6 <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    8020269e:	4c9c                	lw	a5,24(s1)
    802026a0:	ff3791e3          	bne	a5,s3,80202682 <wakeup+0x2a>
    802026a4:	749c                	ld	a5,40(s1)
    802026a6:	fd479ee3          	bne	a5,s4,80202682 <wakeup+0x2a>
      p->state = RUNNABLE;
    802026aa:	0154ac23          	sw	s5,24(s1)
    802026ae:	bfd1                	j	80202682 <wakeup+0x2a>
}
    802026b0:	70e2                	ld	ra,56(sp)
    802026b2:	7442                	ld	s0,48(sp)
    802026b4:	74a2                	ld	s1,40(sp)
    802026b6:	7902                	ld	s2,32(sp)
    802026b8:	69e2                	ld	s3,24(sp)
    802026ba:	6a42                	ld	s4,16(sp)
    802026bc:	6aa2                	ld	s5,8(sp)
    802026be:	6121                	addi	sp,sp,64
    802026c0:	8082                	ret

00000000802026c2 <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    802026c2:	7179                	addi	sp,sp,-48
    802026c4:	f406                	sd	ra,40(sp)
    802026c6:	f022                	sd	s0,32(sp)
    802026c8:	ec26                	sd	s1,24(sp)
    802026ca:	e84a                	sd	s2,16(sp)
    802026cc:	e44e                	sd	s3,8(sp)
    802026ce:	1800                	addi	s0,sp,48
    802026d0:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    802026d2:	00015497          	auipc	s1,0x15
    802026d6:	aae48493          	addi	s1,s1,-1362 # 80217180 <proc>
    802026da:	0002c997          	auipc	s3,0x2c
    802026de:	cf698993          	addi	s3,s3,-778 # 8022e3d0 <bcache>
    acquire(&p->lock);
    802026e2:	8526                	mv	a0,s1
    802026e4:	ffffe097          	auipc	ra,0xffffe
    802026e8:	fe2080e7          	jalr	-30(ra) # 802006c6 <acquire>
    if(p->pid == pid){
    802026ec:	5c9c                	lw	a5,56(s1)
    802026ee:	01278d63          	beq	a5,s2,80202708 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    802026f2:	8526                	mv	a0,s1
    802026f4:	ffffe097          	auipc	ra,0xffffe
    802026f8:	026080e7          	jalr	38(ra) # 8020071a <release>
  for(p = proc; p < &proc[NPROC]; p++){
    802026fc:	76848493          	addi	s1,s1,1896
    80202700:	ff3491e3          	bne	s1,s3,802026e2 <kill+0x20>
  }
  return -1;
    80202704:	557d                	li	a0,-1
    80202706:	a821                	j	8020271e <kill+0x5c>
      p->killed = 1;
    80202708:	4785                	li	a5,1
    8020270a:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    8020270c:	4c98                	lw	a4,24(s1)
    8020270e:	00f70f63          	beq	a4,a5,8020272c <kill+0x6a>
      release(&p->lock);
    80202712:	8526                	mv	a0,s1
    80202714:	ffffe097          	auipc	ra,0xffffe
    80202718:	006080e7          	jalr	6(ra) # 8020071a <release>
      return 0;
    8020271c:	4501                	li	a0,0
}
    8020271e:	70a2                	ld	ra,40(sp)
    80202720:	7402                	ld	s0,32(sp)
    80202722:	64e2                	ld	s1,24(sp)
    80202724:	6942                	ld	s2,16(sp)
    80202726:	69a2                	ld	s3,8(sp)
    80202728:	6145                	addi	sp,sp,48
    8020272a:	8082                	ret
        p->state = RUNNABLE;
    8020272c:	4789                	li	a5,2
    8020272e:	cc9c                	sw	a5,24(s1)
    80202730:	b7cd                	j	80202712 <kill+0x50>

0000000080202732 <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80202732:	1101                	addi	sp,sp,-32
    80202734:	ec06                	sd	ra,24(sp)
    80202736:	e822                	sd	s0,16(sp)
    80202738:	e426                	sd	s1,8(sp)
    8020273a:	1000                	addi	s0,sp,32
    8020273c:	84aa                	mv	s1,a0
    8020273e:	852e                	mv	a0,a1
    80202740:	85b2                	mv	a1,a2
    80202742:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    80202744:	c891                	beqz	s1,80202758 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202746:	fffff097          	auipc	ra,0xfffff
    8020274a:	c42080e7          	jalr	-958(ra) # 80201388 <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    8020274e:	60e2                	ld	ra,24(sp)
    80202750:	6442                	ld	s0,16(sp)
    80202752:	64a2                	ld	s1,8(sp)
    80202754:	6105                	addi	sp,sp,32
    80202756:	8082                	ret
    memmove((char *)dst, src, len);
    80202758:	0006861b          	sext.w	a2,a3
    8020275c:	ffffe097          	auipc	ra,0xffffe
    80202760:	062080e7          	jalr	98(ra) # 802007be <memmove>
    return 0;
    80202764:	8526                	mv	a0,s1
    80202766:	b7e5                	j	8020274e <either_copyout+0x1c>

0000000080202768 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    80202768:	1101                	addi	sp,sp,-32
    8020276a:	ec06                	sd	ra,24(sp)
    8020276c:	e822                	sd	s0,16(sp)
    8020276e:	e426                	sd	s1,8(sp)
    80202770:	1000                	addi	s0,sp,32
    80202772:	84ae                	mv	s1,a1
    80202774:	85b2                	mv	a1,a2
    80202776:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    80202778:	c891                	beqz	s1,8020278c <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    8020277a:	fffff097          	auipc	ra,0xfffff
    8020277e:	cda080e7          	jalr	-806(ra) # 80201454 <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    80202782:	60e2                	ld	ra,24(sp)
    80202784:	6442                	ld	s0,16(sp)
    80202786:	64a2                	ld	s1,8(sp)
    80202788:	6105                	addi	sp,sp,32
    8020278a:	8082                	ret
    memmove(dst, (char*)src, len);
    8020278c:	0006861b          	sext.w	a2,a3
    80202790:	ffffe097          	auipc	ra,0xffffe
    80202794:	02e080e7          	jalr	46(ra) # 802007be <memmove>
    return 0;
    80202798:	8526                	mv	a0,s1
    8020279a:	b7e5                	j	80202782 <either_copyin+0x1a>

000000008020279c <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    8020279c:	715d                	addi	sp,sp,-80
    8020279e:	e486                	sd	ra,72(sp)
    802027a0:	e0a2                	sd	s0,64(sp)
    802027a2:	fc26                	sd	s1,56(sp)
    802027a4:	f84a                	sd	s2,48(sp)
    802027a6:	f44e                	sd	s3,40(sp)
    802027a8:	f052                	sd	s4,32(sp)
    802027aa:	ec56                	sd	s5,24(sp)
    802027ac:	e85a                	sd	s6,16(sp)
    802027ae:	e45e                	sd	s7,8(sp)
    802027b0:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    802027b2:	00008517          	auipc	a0,0x8
    802027b6:	f0650513          	addi	a0,a0,-250 # 8020a6b8 <digits+0x338>
    802027ba:	ffffe097          	auipc	ra,0xffffe
    802027be:	9d4080e7          	jalr	-1580(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    802027c2:	00015497          	auipc	s1,0x15
    802027c6:	e0e48493          	addi	s1,s1,-498 # 802175d0 <proc+0x450>
    802027ca:	0002c917          	auipc	s2,0x2c
    802027ce:	05690913          	addi	s2,s2,86 # 8022e820 <bcache+0x450>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    802027d2:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    802027d4:	00008997          	auipc	s3,0x8
    802027d8:	edc98993          	addi	s3,s3,-292 # 8020a6b0 <digits+0x330>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    802027dc:	00008a97          	auipc	s5,0x8
    802027e0:	ef4a8a93          	addi	s5,s5,-268 # 8020a6d0 <digits+0x350>
    printf("\n");
    802027e4:	00008a17          	auipc	s4,0x8
    802027e8:	8f4a0a13          	addi	s4,s4,-1804 # 8020a0d8 <etext+0xd8>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    802027ec:	0000ab97          	auipc	s7,0xa
    802027f0:	4fcb8b93          	addi	s7,s7,1276 # 8020cce8 <states.0>
    802027f4:	a01d                	j	8020281a <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    802027f6:	bf86b703          	ld	a4,-1032(a3)
    802027fa:	be86a583          	lw	a1,-1048(a3)
    802027fe:	8556                	mv	a0,s5
    80202800:	ffffe097          	auipc	ra,0xffffe
    80202804:	98e080e7          	jalr	-1650(ra) # 8020018e <printf>
    printf("\n");
    80202808:	8552                	mv	a0,s4
    8020280a:	ffffe097          	auipc	ra,0xffffe
    8020280e:	984080e7          	jalr	-1660(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202812:	76848493          	addi	s1,s1,1896
    80202816:	03248263          	beq	s1,s2,8020283a <procdump+0x9e>
    if(p->state == UNUSED)
    8020281a:	86a6                	mv	a3,s1
    8020281c:	bc84a783          	lw	a5,-1080(s1)
    80202820:	dbed                	beqz	a5,80202812 <procdump+0x76>
      state = "???";
    80202822:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202824:	fcfb69e3          	bltu	s6,a5,802027f6 <procdump+0x5a>
    80202828:	02079713          	slli	a4,a5,0x20
    8020282c:	01d75793          	srli	a5,a4,0x1d
    80202830:	97de                	add	a5,a5,s7
    80202832:	6390                	ld	a2,0(a5)
    80202834:	f269                	bnez	a2,802027f6 <procdump+0x5a>
      state = "???";
    80202836:	864e                	mv	a2,s3
    80202838:	bf7d                	j	802027f6 <procdump+0x5a>
  }
}
    8020283a:	60a6                	ld	ra,72(sp)
    8020283c:	6406                	ld	s0,64(sp)
    8020283e:	74e2                	ld	s1,56(sp)
    80202840:	7942                	ld	s2,48(sp)
    80202842:	79a2                	ld	s3,40(sp)
    80202844:	7a02                	ld	s4,32(sp)
    80202846:	6ae2                	ld	s5,24(sp)
    80202848:	6b42                	ld	s6,16(sp)
    8020284a:	6ba2                	ld	s7,8(sp)
    8020284c:	6161                	addi	sp,sp,80
    8020284e:	8082                	ret

0000000080202850 <procnum>:

uint64
procnum(void)
{
    80202850:	1141                	addi	sp,sp,-16
    80202852:	e422                	sd	s0,8(sp)
    80202854:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80202856:	00015797          	auipc	a5,0x15
    8020285a:	92a78793          	addi	a5,a5,-1750 # 80217180 <proc>
  int num = 0;
    8020285e:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    80202860:	0002c697          	auipc	a3,0x2c
    80202864:	b7068693          	addi	a3,a3,-1168 # 8022e3d0 <bcache>
    80202868:	a029                	j	80202872 <procnum+0x22>
    8020286a:	76878793          	addi	a5,a5,1896
    8020286e:	00d78663          	beq	a5,a3,8020287a <procnum+0x2a>
    if (p->state != UNUSED) {
    80202872:	4f98                	lw	a4,24(a5)
    80202874:	db7d                	beqz	a4,8020286a <procnum+0x1a>
      num++;
    80202876:	2505                	addiw	a0,a0,1
    80202878:	bfcd                	j	8020286a <procnum+0x1a>
    }
  }

  return num;
}
    8020287a:	6422                	ld	s0,8(sp)
    8020287c:	0141                	addi	sp,sp,16
    8020287e:	8082                	ret

0000000080202880 <wait4>:

int
wait4(int pid, uint64 addr, int options)
{
    80202880:	7159                	addi	sp,sp,-112
    80202882:	f486                	sd	ra,104(sp)
    80202884:	f0a2                	sd	s0,96(sp)
    80202886:	eca6                	sd	s1,88(sp)
    80202888:	e8ca                	sd	s2,80(sp)
    8020288a:	e4ce                	sd	s3,72(sp)
    8020288c:	e0d2                	sd	s4,64(sp)
    8020288e:	fc56                	sd	s5,56(sp)
    80202890:	f85a                	sd	s6,48(sp)
    80202892:	f45e                	sd	s7,40(sp)
    80202894:	f062                	sd	s8,32(sp)
    80202896:	ec66                	sd	s9,24(sp)
    80202898:	e86a                	sd	s10,16(sp)
    8020289a:	1880                	addi	s0,sp,112
    8020289c:	8a2a                	mv	s4,a0
    8020289e:	8c2e                	mv	s8,a1
    802028a0:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    802028a2:	fffff097          	auipc	ra,0xfffff
    802028a6:	32c080e7          	jalr	812(ra) # 80201bce <myproc>
    802028aa:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    802028ac:	ffffe097          	auipc	ra,0xffffe
    802028b0:	e1a080e7          	jalr	-486(ra) # 802006c6 <acquire>

  for(;;){
    havekids = 0;
    802028b4:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    802028b6:	4a91                	li	s5,4
        havekids = 1;
    802028b8:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    802028ba:	0002c997          	auipc	s3,0x2c
    802028be:	b1698993          	addi	s3,s3,-1258 # 8022e3d0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    802028c2:	001bfb93          	andi	s7,s7,1
    havekids = 0;
    802028c6:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802028c8:	00015497          	auipc	s1,0x15
    802028cc:	8b848493          	addi	s1,s1,-1864 # 80217180 <proc>
    802028d0:	a01d                	j	802028f6 <wait4+0x76>
        acquire(&np->lock);
    802028d2:	8526                	mv	a0,s1
    802028d4:	ffffe097          	auipc	ra,0xffffe
    802028d8:	df2080e7          	jalr	-526(ra) # 802006c6 <acquire>
        if(np->state == ZOMBIE){
    802028dc:	4c9c                	lw	a5,24(s1)
    802028de:	03578563          	beq	a5,s5,80202908 <wait4+0x88>
        release(&np->lock);
    802028e2:	8526                	mv	a0,s1
    802028e4:	ffffe097          	auipc	ra,0xffffe
    802028e8:	e36080e7          	jalr	-458(ra) # 8020071a <release>
        havekids = 1;
    802028ec:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    802028ee:	76848493          	addi	s1,s1,1896
    802028f2:	07348a63          	beq	s1,s3,80202966 <wait4+0xe6>
      if(np->parent == p){
    802028f6:	709c                	ld	a5,32(s1)
    802028f8:	ff279be3          	bne	a5,s2,802028ee <wait4+0x6e>
        if(pid > 0 && np->pid != pid)
    802028fc:	fd405be3          	blez	s4,802028d2 <wait4+0x52>
    80202900:	5c9c                	lw	a5,56(s1)
    80202902:	fd4788e3          	beq	a5,s4,802028d2 <wait4+0x52>
    80202906:	b7e5                	j	802028ee <wait4+0x6e>
          kidpid = np->pid;
    80202908:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    8020290c:	58dc                	lw	a5,52(s1)
    8020290e:	0087979b          	slliw	a5,a5,0x8
    80202912:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    80202916:	000c0c63          	beqz	s8,8020292e <wait4+0xae>
    8020291a:	4611                	li	a2,4
    8020291c:	f9c40593          	addi	a1,s0,-100
    80202920:	8562                	mv	a0,s8
    80202922:	fffff097          	auipc	ra,0xfffff
    80202926:	a66080e7          	jalr	-1434(ra) # 80201388 <copyout2>
    8020292a:	02054263          	bltz	a0,8020294e <wait4+0xce>
          freeproc(np);
    8020292e:	8526                	mv	a0,s1
    80202930:	fffff097          	auipc	ra,0xfffff
    80202934:	470080e7          	jalr	1136(ra) # 80201da0 <freeproc>
          release(&np->lock);
    80202938:	8526                	mv	a0,s1
    8020293a:	ffffe097          	auipc	ra,0xffffe
    8020293e:	de0080e7          	jalr	-544(ra) # 8020071a <release>
          release(&p->lock);
    80202942:	854a                	mv	a0,s2
    80202944:	ffffe097          	auipc	ra,0xffffe
    80202948:	dd6080e7          	jalr	-554(ra) # 8020071a <release>
          return kidpid; // 成功：返回子进程 PID
    8020294c:	a80d                	j	8020297e <wait4+0xfe>
            release(&np->lock);
    8020294e:	8526                	mv	a0,s1
    80202950:	ffffe097          	auipc	ra,0xffffe
    80202954:	dca080e7          	jalr	-566(ra) # 8020071a <release>
            release(&p->lock);
    80202958:	854a                	mv	a0,s2
    8020295a:	ffffe097          	auipc	ra,0xffffe
    8020295e:	dc0080e7          	jalr	-576(ra) # 8020071a <release>
            return -1;
    80202962:	5d7d                	li	s10,-1
    80202964:	a829                	j	8020297e <wait4+0xfe>
    if(!havekids || p->killed){
    80202966:	cb1d                	beqz	a4,8020299c <wait4+0x11c>
    80202968:	03092d03          	lw	s10,48(s2)
    8020296c:	020d1863          	bnez	s10,8020299c <wait4+0x11c>
    if(options & 1){
    80202970:	020b8d63          	beqz	s7,802029aa <wait4+0x12a>
        release(&p->lock);
    80202974:	854a                	mv	a0,s2
    80202976:	ffffe097          	auipc	ra,0xffffe
    8020297a:	da4080e7          	jalr	-604(ra) # 8020071a <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    8020297e:	856a                	mv	a0,s10
    80202980:	70a6                	ld	ra,104(sp)
    80202982:	7406                	ld	s0,96(sp)
    80202984:	64e6                	ld	s1,88(sp)
    80202986:	6946                	ld	s2,80(sp)
    80202988:	69a6                	ld	s3,72(sp)
    8020298a:	6a06                	ld	s4,64(sp)
    8020298c:	7ae2                	ld	s5,56(sp)
    8020298e:	7b42                	ld	s6,48(sp)
    80202990:	7ba2                	ld	s7,40(sp)
    80202992:	7c02                	ld	s8,32(sp)
    80202994:	6ce2                	ld	s9,24(sp)
    80202996:	6d42                	ld	s10,16(sp)
    80202998:	6165                	addi	sp,sp,112
    8020299a:	8082                	ret
      release(&p->lock);
    8020299c:	854a                	mv	a0,s2
    8020299e:	ffffe097          	auipc	ra,0xffffe
    802029a2:	d7c080e7          	jalr	-644(ra) # 8020071a <release>
      return -1;
    802029a6:	5d7d                	li	s10,-1
    802029a8:	bfd9                	j	8020297e <wait4+0xfe>
    sleep(p, &p->lock);
    802029aa:	85ca                	mv	a1,s2
    802029ac:	854a                	mv	a0,s2
    802029ae:	00000097          	auipc	ra,0x0
    802029b2:	b2e080e7          	jalr	-1234(ra) # 802024dc <sleep>
    havekids = 0;
    802029b6:	bf01                	j	802028c6 <wait4+0x46>

00000000802029b8 <swtch>:
    802029b8:	00153023          	sd	ra,0(a0)
    802029bc:	00253423          	sd	sp,8(a0)
    802029c0:	e900                	sd	s0,16(a0)
    802029c2:	ed04                	sd	s1,24(a0)
    802029c4:	03253023          	sd	s2,32(a0)
    802029c8:	03353423          	sd	s3,40(a0)
    802029cc:	03453823          	sd	s4,48(a0)
    802029d0:	03553c23          	sd	s5,56(a0)
    802029d4:	05653023          	sd	s6,64(a0)
    802029d8:	05753423          	sd	s7,72(a0)
    802029dc:	05853823          	sd	s8,80(a0)
    802029e0:	05953c23          	sd	s9,88(a0)
    802029e4:	07a53023          	sd	s10,96(a0)
    802029e8:	07b53423          	sd	s11,104(a0)
    802029ec:	0005b083          	ld	ra,0(a1)
    802029f0:	0085b103          	ld	sp,8(a1)
    802029f4:	6980                	ld	s0,16(a1)
    802029f6:	6d84                	ld	s1,24(a1)
    802029f8:	0205b903          	ld	s2,32(a1)
    802029fc:	0285b983          	ld	s3,40(a1)
    80202a00:	0305ba03          	ld	s4,48(a1)
    80202a04:	0385ba83          	ld	s5,56(a1)
    80202a08:	0405bb03          	ld	s6,64(a1)
    80202a0c:	0485bb83          	ld	s7,72(a1)
    80202a10:	0505bc03          	ld	s8,80(a1)
    80202a14:	0585bc83          	ld	s9,88(a1)
    80202a18:	0605bd03          	ld	s10,96(a1)
    80202a1c:	0685bd83          	ld	s11,104(a1)
    80202a20:	8082                	ret

0000000080202a22 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202a22:	1141                	addi	sp,sp,-16
    80202a24:	e406                	sd	ra,8(sp)
    80202a26:	e022                	sd	s0,0(sp)
    80202a28:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202a2a:	0000c797          	auipc	a5,0xc
    80202a2e:	3567b783          	ld	a5,854(a5) # 8020ed80 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202a32:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a36:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202a3a:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a3e:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202a42:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202a46:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202a4a:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202a4e:	00004097          	auipc	ra,0x4
    80202a52:	9f8080e7          	jalr	-1544(ra) # 80206446 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202a56:	60a2                	ld	ra,8(sp)
    80202a58:	6402                	ld	s0,0(sp)
    80202a5a:	0141                	addi	sp,sp,16
    80202a5c:	8082                	ret

0000000080202a5e <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202a5e:	1141                	addi	sp,sp,-16
    80202a60:	e406                	sd	ra,8(sp)
    80202a62:	e022                	sd	s0,0(sp)
    80202a64:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202a66:	fffff097          	auipc	ra,0xfffff
    80202a6a:	168080e7          	jalr	360(ra) # 80201bce <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a6e:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202a72:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a74:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202a78:	0000c697          	auipc	a3,0xc
    80202a7c:	2f86b683          	ld	a3,760(a3) # 8020ed70 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202a80:	0000c717          	auipc	a4,0xc
    80202a84:	32073703          	ld	a4,800(a4) # 8020eda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202a88:	8f15                	sub	a4,a4,a3
    80202a8a:	040007b7          	lui	a5,0x4000
    80202a8e:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202a90:	07b2                	slli	a5,a5,0xc
    80202a92:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202a94:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202a98:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202a9a:	18002673          	csrr	a2,satp
    80202a9e:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202aa0:	7130                	ld	a2,96(a0)
    80202aa2:	6138                	ld	a4,64(a0)
    80202aa4:	6585                	lui	a1,0x1
    80202aa6:	972e                	add	a4,a4,a1
    80202aa8:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80202aaa:	7138                	ld	a4,96(a0)
    80202aac:	00000617          	auipc	a2,0x0
    80202ab0:	0f460613          	addi	a2,a2,244 # 80202ba0 <usertrap>
    80202ab4:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202ab6:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80202ab8:	8612                	mv	a2,tp
    80202aba:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202abc:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202ac0:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202ac4:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202ac8:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202acc:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202ace:	6f18                	ld	a4,24(a4)
    80202ad0:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202ad4:	692c                	ld	a1,80(a0)
    80202ad6:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    80202ad8:	0000c717          	auipc	a4,0xc
    80202adc:	2a073703          	ld	a4,672(a4) # 8020ed78 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202ae0:	8f15                	sub	a4,a4,a3
    80202ae2:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202ae4:	577d                	li	a4,-1
    80202ae6:	177e                	slli	a4,a4,0x3f
    80202ae8:	8dd9                	or	a1,a1,a4
    80202aea:	02000537          	lui	a0,0x2000
    80202aee:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202af0:	0536                	slli	a0,a0,0xd
    80202af2:	9782                	jalr	a5
}
    80202af4:	60a2                	ld	ra,8(sp)
    80202af6:	6402                	ld	s0,0(sp)
    80202af8:	0141                	addi	sp,sp,16
    80202afa:	8082                	ret

0000000080202afc <devintr>:
// Check if it's an external/software interrupt, 
// and handle it. 
// returns  2 if timer interrupt, 
//          1 if other device, 
//          0 if not recognized. 
int devintr(void) {
    80202afc:	1101                	addi	sp,sp,-32
    80202afe:	ec06                	sd	ra,24(sp)
    80202b00:	e822                	sd	s0,16(sp)
    80202b02:	e426                	sd	s1,8(sp)
    80202b04:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202b06:	14202773          	csrr	a4,scause
	uint64 scause = r_scause();

	#ifdef QEMU 
	// handle external interrupt 
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b0a:	00074d63          	bltz	a4,80202b24 <devintr+0x28>
		sbi_set_mie();
		#endif 

		return 1;
	}
	else if (0x8000000000000005L == scause) {
    80202b0e:	57fd                	li	a5,-1
    80202b10:	17fe                	slli	a5,a5,0x3f
    80202b12:	0795                	addi	a5,a5,5
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202b14:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202b16:	06f70f63          	beq	a4,a5,80202b94 <devintr+0x98>
}
    80202b1a:	60e2                	ld	ra,24(sp)
    80202b1c:	6442                	ld	s0,16(sp)
    80202b1e:	64a2                	ld	s1,8(sp)
    80202b20:	6105                	addi	sp,sp,32
    80202b22:	8082                	ret
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b24:	0ff77793          	zext.b	a5,a4
    80202b28:	46a5                	li	a3,9
    80202b2a:	fed792e3          	bne	a5,a3,80202b0e <devintr+0x12>
		int irq = plic_claim();
    80202b2e:	00005097          	auipc	ra,0x5
    80202b32:	362080e7          	jalr	866(ra) # 80207e90 <plic_claim>
    80202b36:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202b38:	47a9                	li	a5,10
    80202b3a:	02f50163          	beq	a0,a5,80202b5c <devintr+0x60>
		else if (DISK_IRQ == irq) {
    80202b3e:	4785                	li	a5,1
    80202b40:	04f50563          	beq	a0,a5,80202b8a <devintr+0x8e>
		return 1;
    80202b44:	4505                	li	a0,1
		else if (irq) {
    80202b46:	d8f1                	beqz	s1,80202b1a <devintr+0x1e>
			printf("unexpected interrupt irq = %d\n", irq);
    80202b48:	85a6                	mv	a1,s1
    80202b4a:	00008517          	auipc	a0,0x8
    80202b4e:	bbe50513          	addi	a0,a0,-1090 # 8020a708 <digits+0x388>
    80202b52:	ffffd097          	auipc	ra,0xffffd
    80202b56:	63c080e7          	jalr	1596(ra) # 8020018e <printf>
    80202b5a:	a821                	j	80202b72 <devintr+0x76>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202b5c:	4501                	li	a0,0
    80202b5e:	4581                	li	a1,0
    80202b60:	4601                	li	a2,0
    80202b62:	4681                	li	a3,0
    80202b64:	4889                	li	a7,2
    80202b66:	00000073          	ecall
    80202b6a:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202b6c:	57fd                	li	a5,-1
    80202b6e:	00f51963          	bne	a0,a5,80202b80 <devintr+0x84>
		if (irq) { plic_complete(irq);}
    80202b72:	8526                	mv	a0,s1
    80202b74:	00005097          	auipc	ra,0x5
    80202b78:	346080e7          	jalr	838(ra) # 80207eba <plic_complete>
		return 1;
    80202b7c:	4505                	li	a0,1
    80202b7e:	bf71                	j	80202b1a <devintr+0x1e>
				consoleintr(c);
    80202b80:	00005097          	auipc	ra,0x5
    80202b84:	54e080e7          	jalr	1358(ra) # 802080ce <consoleintr>
    80202b88:	b7ed                	j	80202b72 <devintr+0x76>
			disk_intr();
    80202b8a:	00004097          	auipc	ra,0x4
    80202b8e:	97c080e7          	jalr	-1668(ra) # 80206506 <disk_intr>
    80202b92:	b7c5                	j	80202b72 <devintr+0x76>
		timer_tick();
    80202b94:	00004097          	auipc	ra,0x4
    80202b98:	8d8080e7          	jalr	-1832(ra) # 8020646c <timer_tick>
		return 2;
    80202b9c:	4509                	li	a0,2
    80202b9e:	bfb5                	j	80202b1a <devintr+0x1e>

0000000080202ba0 <usertrap>:
{
    80202ba0:	7139                	addi	sp,sp,-64
    80202ba2:	fc06                	sd	ra,56(sp)
    80202ba4:	f822                	sd	s0,48(sp)
    80202ba6:	f426                	sd	s1,40(sp)
    80202ba8:	f04a                	sd	s2,32(sp)
    80202baa:	ec4e                	sd	s3,24(sp)
    80202bac:	e852                	sd	s4,16(sp)
    80202bae:	e456                	sd	s5,8(sp)
    80202bb0:	e05a                	sd	s6,0(sp)
    80202bb2:	0080                	addi	s0,sp,64
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202bb4:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202bb8:	1007f793          	andi	a5,a5,256
    80202bbc:	eba5                	bnez	a5,80202c2c <usertrap+0x8c>
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202bbe:	0000c797          	auipc	a5,0xc
    80202bc2:	1c27b783          	ld	a5,450(a5) # 8020ed80 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202bc6:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202bca:	fffff097          	auipc	ra,0xfffff
    80202bce:	004080e7          	jalr	4(ra) # 80201bce <myproc>
    80202bd2:	892a                	mv	s2,a0
  p->trapframe->epc = r_sepc();
    80202bd4:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202bd6:	14102773          	csrr	a4,sepc
    80202bda:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202bdc:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202be0:	47a1                	li	a5,8
    80202be2:	06f71363          	bne	a4,a5,80202c48 <usertrap+0xa8>
    if(p->killed)
    80202be6:	591c                	lw	a5,48(a0)
    80202be8:	ebb1                	bnez	a5,80202c3c <usertrap+0x9c>
    p->trapframe->epc += 4;
    80202bea:	06093703          	ld	a4,96(s2)
    80202bee:	6f1c                	ld	a5,24(a4)
    80202bf0:	0791                	addi	a5,a5,4
    80202bf2:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202bf4:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202bf8:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202bfc:	10079073          	csrw	sstatus,a5
    syscall();
    80202c00:	00000097          	auipc	ra,0x0
    80202c04:	7c2080e7          	jalr	1986(ra) # 802033c2 <syscall>
  if(p->killed)
    80202c08:	03092783          	lw	a5,48(s2)
    80202c0c:	26079263          	bnez	a5,80202e70 <usertrap+0x2d0>
  usertrapret();
    80202c10:	00000097          	auipc	ra,0x0
    80202c14:	e4e080e7          	jalr	-434(ra) # 80202a5e <usertrapret>
}
    80202c18:	70e2                	ld	ra,56(sp)
    80202c1a:	7442                	ld	s0,48(sp)
    80202c1c:	74a2                	ld	s1,40(sp)
    80202c1e:	7902                	ld	s2,32(sp)
    80202c20:	69e2                	ld	s3,24(sp)
    80202c22:	6a42                	ld	s4,16(sp)
    80202c24:	6aa2                	ld	s5,8(sp)
    80202c26:	6b02                	ld	s6,0(sp)
    80202c28:	6121                	addi	sp,sp,64
    80202c2a:	8082                	ret
    panic("usertrap: not from user mode");
    80202c2c:	00008517          	auipc	a0,0x8
    80202c30:	afc50513          	addi	a0,a0,-1284 # 8020a728 <digits+0x3a8>
    80202c34:	ffffd097          	auipc	ra,0xffffd
    80202c38:	510080e7          	jalr	1296(ra) # 80200144 <panic>
      exit(-1);
    80202c3c:	557d                	li	a0,-1
    80202c3e:	fffff097          	auipc	ra,0xfffff
    80202c42:	758080e7          	jalr	1880(ra) # 80202396 <exit>
    80202c46:	b755                	j	80202bea <usertrap+0x4a>
  } else if((which_dev = devintr()) != 0){
    80202c48:	00000097          	auipc	ra,0x0
    80202c4c:	eb4080e7          	jalr	-332(ra) # 80202afc <devintr>
    80202c50:	89aa                	mv	s3,a0
    80202c52:	20051b63          	bnez	a0,80202e68 <usertrap+0x2c8>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202c56:	142025f3          	csrr	a1,scause
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202c5a:	14302a73          	csrr	s4,stval
    if (scause == 12 || scause == 13 || scause == 15) {
    80202c5e:	ff458713          	addi	a4,a1,-12 # ff4 <_entry-0x801ff00c>
    80202c62:	4785                	li	a5,1
    80202c64:	00e7f563          	bgeu	a5,a4,80202c6e <usertrap+0xce>
    80202c68:	47bd                	li	a5,15
    80202c6a:	1af59563          	bne	a1,a5,80202e14 <usertrap+0x274>
    80202c6e:	46890793          	addi	a5,s2,1128
{
    80202c72:	84ce                	mv	s1,s3
      for (int i = 0; i < NVMA; i++) {
    80202c74:	4641                	li	a2,16
    80202c76:	a031                	j	80202c82 <usertrap+0xe2>
    80202c78:	2485                	addiw	s1,s1,1
    80202c7a:	03078793          	addi	a5,a5,48
    80202c7e:	1ec48b63          	beq	s1,a2,80202e74 <usertrap+0x2d4>
        if (p->vmas[i].valid && stval >= p->vmas[i].start && stval < p->vmas[i].end) {
    80202c82:	4398                	lw	a4,0(a5)
    80202c84:	db75                	beqz	a4,80202c78 <usertrap+0xd8>
    80202c86:	6798                	ld	a4,8(a5)
    80202c88:	feea68e3          	bltu	s4,a4,80202c78 <usertrap+0xd8>
    80202c8c:	6b98                	ld	a4,16(a5)
    80202c8e:	feea75e3          	bgeu	s4,a4,80202c78 <usertrap+0xd8>
        if (
    80202c92:	47b1                	li	a5,12
    80202c94:	02f58f63          	beq	a1,a5,80202cd2 <usertrap+0x132>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202c98:	47b5                	li	a5,13
    80202c9a:	12f58063          	beq	a1,a5,80202dba <usertrap+0x21a>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202c9e:	47bd                	li	a5,15
    80202ca0:	04f59263          	bne	a1,a5,80202ce4 <usertrap+0x144>
          (scause == 15 && !(v->prot & PROT_WRITE))      // 写缺页，但 VMA 不可写
    80202ca4:	00149793          	slli	a5,s1,0x1
    80202ca8:	97a6                	add	a5,a5,s1
    80202caa:	0792                	slli	a5,a5,0x4
    80202cac:	97ca                	add	a5,a5,s2
    80202cae:	4807a783          	lw	a5,1152(a5)
    80202cb2:	8b89                	andi	a5,a5,2
    80202cb4:	eb85                	bnez	a5,80202ce4 <usertrap+0x144>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202cb6:	86d2                	mv	a3,s4
    80202cb8:	45090613          	addi	a2,s2,1104
    80202cbc:	03892583          	lw	a1,56(s2)
    80202cc0:	00008517          	auipc	a0,0x8
    80202cc4:	a8850513          	addi	a0,a0,-1400 # 8020a748 <digits+0x3c8>
    80202cc8:	ffffd097          	auipc	ra,0xffffd
    80202ccc:	4c6080e7          	jalr	1222(ra) # 8020018e <printf>
          p->killed = 1;
    80202cd0:	aaa5                	j	80202e48 <usertrap+0x2a8>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202cd2:	00149793          	slli	a5,s1,0x1
    80202cd6:	97a6                	add	a5,a5,s1
    80202cd8:	0792                	slli	a5,a5,0x4
    80202cda:	97ca                	add	a5,a5,s2
    80202cdc:	4807a783          	lw	a5,1152(a5)
    80202ce0:	8b91                	andi	a5,a5,4
    80202ce2:	dbf1                	beqz	a5,80202cb6 <usertrap+0x116>
          char* mem = kalloc(); // 分配一页物理内存
    80202ce4:	ffffe097          	auipc	ra,0xffffe
    80202ce8:	876080e7          	jalr	-1930(ra) # 8020055a <kalloc>
    80202cec:	8aaa                	mv	s5,a0
          if (mem == 0) {
    80202cee:	c16d                	beqz	a0,80202dd0 <usertrap+0x230>
          uint64 va_page_start = PGROUNDDOWN(stval); // 计算缺页所在页的起始地址
    80202cf0:	77fd                	lui	a5,0xfffff
    80202cf2:	00fa7a33          	and	s4,s4,a5
            memset(mem, 0, PGSIZE); 
    80202cf6:	6605                	lui	a2,0x1
    80202cf8:	4581                	li	a1,0
    80202cfa:	ffffe097          	auipc	ra,0xffffe
    80202cfe:	a68080e7          	jalr	-1432(ra) # 80200762 <memset>
            if (v->vm_file) {
    80202d02:	00149793          	slli	a5,s1,0x1
    80202d06:	97a6                	add	a5,a5,s1
    80202d08:	0792                	slli	a5,a5,0x4
    80202d0a:	97ca                	add	a5,a5,s2
    80202d0c:	4887b783          	ld	a5,1160(a5) # fffffffffffff488 <ebss_clear+0xffffffff7fdc3488>
    80202d10:	cfb9                	beqz	a5,80202d6e <usertrap+0x1ce>
              elock(v->vm_file->ep); // 必须加锁
    80202d12:	6f88                	ld	a0,24(a5)
    80202d14:	00005097          	auipc	ra,0x5
    80202d18:	95a080e7          	jalr	-1702(ra) # 8020766e <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80202d1c:	00149b13          	slli	s6,s1,0x1
    80202d20:	9b26                	add	s6,s6,s1
    80202d22:	0b12                	slli	s6,s6,0x4
    80202d24:	9b4a                	add	s6,s6,s2
    80202d26:	490b3783          	ld	a5,1168(s6)
    80202d2a:	97d2                	add	a5,a5,s4
    80202d2c:	470b3683          	ld	a3,1136(s6)
              v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    80202d30:	488b3703          	ld	a4,1160(s6)
    80202d34:	6f18                	ld	a4,24(a4)
    80202d36:	10472603          	lw	a2,260(a4)
    80202d3a:	10c72623          	sw	a2,268(a4)
              v->vm_file->ep->clus_cnt = 0;
    80202d3e:	488b3703          	ld	a4,1160(s6)
    80202d42:	6f18                	ld	a4,24(a4)
    80202d44:	10072823          	sw	zero,272(a4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80202d48:	488b3503          	ld	a0,1160(s6)
    80202d4c:	6705                	lui	a4,0x1
    80202d4e:	40d786bb          	subw	a3,a5,a3
    80202d52:	8656                	mv	a2,s5
    80202d54:	4581                	li	a1,0
    80202d56:	6d08                	ld	a0,24(a0)
    80202d58:	00004097          	auipc	ra,0x4
    80202d5c:	012080e7          	jalr	18(ra) # 80206d6a <eread>
              eunlock(v->vm_file->ep);
    80202d60:	488b3783          	ld	a5,1160(s6)
    80202d64:	6f88                	ld	a0,24(a5)
    80202d66:	00005097          	auipc	ra,0x5
    80202d6a:	93e080e7          	jalr	-1730(ra) # 802076a4 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202d6e:	00149793          	slli	a5,s1,0x1
    80202d72:	97a6                	add	a5,a5,s1
    80202d74:	0792                	slli	a5,a5,0x4
    80202d76:	97ca                	add	a5,a5,s2
    80202d78:	4807a783          	lw	a5,1152(a5)
    80202d7c:	0017f713          	andi	a4,a5,1
            int pte_flags = PTE_U | PTE_V; // PTE_V 必须有，PTE_U 表示用户态可访问
    80202d80:	44c5                	li	s1,17
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202d82:	c311                	beqz	a4,80202d86 <usertrap+0x1e6>
    80202d84:	44cd                	li	s1,19
            if (v->prot & PROT_WRITE) pte_flags |= PTE_W;
    80202d86:	0027f713          	andi	a4,a5,2
    80202d8a:	c319                	beqz	a4,80202d90 <usertrap+0x1f0>
    80202d8c:	0044e493          	ori	s1,s1,4
            if (v->prot & PROT_EXEC) pte_flags |= PTE_X;
    80202d90:	8b91                	andi	a5,a5,4
    80202d92:	c399                	beqz	a5,80202d98 <usertrap+0x1f8>
    80202d94:	0084e493          	ori	s1,s1,8
            if (mappages(p->pagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags) != 0) {
    80202d98:	8726                	mv	a4,s1
    80202d9a:	86d6                	mv	a3,s5
    80202d9c:	6605                	lui	a2,0x1
    80202d9e:	85d2                	mv	a1,s4
    80202da0:	05093503          	ld	a0,80(s2)
    80202da4:	ffffe097          	auipc	ra,0xffffe
    80202da8:	ec4080e7          	jalr	-316(ra) # 80200c68 <mappages>
    80202dac:	c91d                	beqz	a0,80202de2 <usertrap+0x242>
              kfree(mem);
    80202dae:	8556                	mv	a0,s5
    80202db0:	ffffd097          	auipc	ra,0xffffd
    80202db4:	690080e7          	jalr	1680(ra) # 80200440 <kfree>
              p->killed = 1;
    80202db8:	a841                	j	80202e48 <usertrap+0x2a8>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202dba:	00149793          	slli	a5,s1,0x1
    80202dbe:	97a6                	add	a5,a5,s1
    80202dc0:	0792                	slli	a5,a5,0x4
    80202dc2:	97ca                	add	a5,a5,s2
    80202dc4:	4807a783          	lw	a5,1152(a5)
    80202dc8:	8b85                	andi	a5,a5,1
    80202dca:	ee0786e3          	beqz	a5,80202cb6 <usertrap+0x116>
    80202dce:	bf19                	j	80202ce4 <usertrap+0x144>
            printf("usertrap(): out of memory\n");
    80202dd0:	00008517          	auipc	a0,0x8
    80202dd4:	9a850513          	addi	a0,a0,-1624 # 8020a778 <digits+0x3f8>
    80202dd8:	ffffd097          	auipc	ra,0xffffd
    80202ddc:	3b6080e7          	jalr	950(ra) # 8020018e <printf>
            p->killed = 1;
    80202de0:	a0a5                	j	80202e48 <usertrap+0x2a8>
            else if (mappages(p->kpagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags & ~PTE_U) != 0) {
    80202de2:	fef4f713          	andi	a4,s1,-17
    80202de6:	86d6                	mv	a3,s5
    80202de8:	6605                	lui	a2,0x1
    80202dea:	85d2                	mv	a1,s4
    80202dec:	05893503          	ld	a0,88(s2)
    80202df0:	ffffe097          	auipc	ra,0xffffe
    80202df4:	e78080e7          	jalr	-392(ra) # 80200c68 <mappages>
    80202df8:	e501                	bnez	a0,80202e00 <usertrap+0x260>
  asm volatile("sfence.vma");
    80202dfa:	12000073          	sfence.vma
}
    80202dfe:	b529                	j	80202c08 <usertrap+0x68>
              vmunmap(p->pagetable, va_page_start, 1, 1); 
    80202e00:	4685                	li	a3,1
    80202e02:	4605                	li	a2,1
    80202e04:	85d2                	mv	a1,s4
    80202e06:	05093503          	ld	a0,80(s2)
    80202e0a:	ffffe097          	auipc	ra,0xffffe
    80202e0e:	018080e7          	jalr	24(ra) # 80200e22 <vmunmap>
              p->killed = 1;
    80202e12:	a81d                	j	80202e48 <usertrap+0x2a8>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202e14:	142025f3          	csrr	a1,scause
      printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202e18:	45090693          	addi	a3,s2,1104
    80202e1c:	03892603          	lw	a2,56(s2)
    80202e20:	00008517          	auipc	a0,0x8
    80202e24:	97850513          	addi	a0,a0,-1672 # 8020a798 <digits+0x418>
    80202e28:	ffffd097          	auipc	ra,0xffffd
    80202e2c:	366080e7          	jalr	870(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202e30:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202e34:	14302673          	csrr	a2,stval
      printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202e38:	00008517          	auipc	a0,0x8
    80202e3c:	99050513          	addi	a0,a0,-1648 # 8020a7c8 <digits+0x448>
    80202e40:	ffffd097          	auipc	ra,0xffffd
    80202e44:	34e080e7          	jalr	846(ra) # 8020018e <printf>
            p->killed = 1;
    80202e48:	4785                	li	a5,1
    80202e4a:	02f92823          	sw	a5,48(s2)
    exit(-1);
    80202e4e:	557d                	li	a0,-1
    80202e50:	fffff097          	auipc	ra,0xfffff
    80202e54:	546080e7          	jalr	1350(ra) # 80202396 <exit>
  if(which_dev == 2) {
    80202e58:	4789                	li	a5,2
    80202e5a:	daf99be3          	bne	s3,a5,80202c10 <usertrap+0x70>
    yield();
    80202e5e:	fffff097          	auipc	ra,0xfffff
    80202e62:	642080e7          	jalr	1602(ra) # 802024a0 <yield>
    80202e66:	b36d                	j	80202c10 <usertrap+0x70>
  if(p->killed)
    80202e68:	03092783          	lw	a5,48(s2)
    80202e6c:	d7f5                	beqz	a5,80202e58 <usertrap+0x2b8>
    80202e6e:	b7c5                	j	80202e4e <usertrap+0x2ae>
    80202e70:	4981                	li	s3,0
    80202e72:	bff1                	j	80202e4e <usertrap+0x2ae>
        printf("usertrap(): segfault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202e74:	86d2                	mv	a3,s4
    80202e76:	45090613          	addi	a2,s2,1104
    80202e7a:	03892583          	lw	a1,56(s2)
    80202e7e:	00008517          	auipc	a0,0x8
    80202e82:	96a50513          	addi	a0,a0,-1686 # 8020a7e8 <digits+0x468>
    80202e86:	ffffd097          	auipc	ra,0xffffd
    80202e8a:	308080e7          	jalr	776(ra) # 8020018e <printf>
        p->killed = 1;
    80202e8e:	bf6d                	j	80202e48 <usertrap+0x2a8>

0000000080202e90 <kerneltrap>:
kerneltrap() {
    80202e90:	7179                	addi	sp,sp,-48
    80202e92:	f406                	sd	ra,40(sp)
    80202e94:	f022                	sd	s0,32(sp)
    80202e96:	ec26                	sd	s1,24(sp)
    80202e98:	e84a                	sd	s2,16(sp)
    80202e9a:	e44e                	sd	s3,8(sp)
    80202e9c:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202e9e:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ea2:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202ea6:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202eaa:	1004f793          	andi	a5,s1,256
    80202eae:	cb85                	beqz	a5,80202ede <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202eb0:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202eb4:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202eb6:	ef85                	bnez	a5,80202eee <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202eb8:	00000097          	auipc	ra,0x0
    80202ebc:	c44080e7          	jalr	-956(ra) # 80202afc <devintr>
    80202ec0:	cd1d                	beqz	a0,80202efe <kerneltrap+0x6e>
  if(which_dev == 2) {
    80202ec2:	4789                	li	a5,2
    80202ec4:	08f50b63          	beq	a0,a5,80202f5a <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202ec8:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202ecc:	10049073          	csrw	sstatus,s1
}
    80202ed0:	70a2                	ld	ra,40(sp)
    80202ed2:	7402                	ld	s0,32(sp)
    80202ed4:	64e2                	ld	s1,24(sp)
    80202ed6:	6942                	ld	s2,16(sp)
    80202ed8:	69a2                	ld	s3,8(sp)
    80202eda:	6145                	addi	sp,sp,48
    80202edc:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202ede:	00008517          	auipc	a0,0x8
    80202ee2:	93250513          	addi	a0,a0,-1742 # 8020a810 <digits+0x490>
    80202ee6:	ffffd097          	auipc	ra,0xffffd
    80202eea:	25e080e7          	jalr	606(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202eee:	00008517          	auipc	a0,0x8
    80202ef2:	94a50513          	addi	a0,a0,-1718 # 8020a838 <digits+0x4b8>
    80202ef6:	ffffd097          	auipc	ra,0xffffd
    80202efa:	24e080e7          	jalr	590(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202efe:	85ce                	mv	a1,s3
    80202f00:	00008517          	auipc	a0,0x8
    80202f04:	95850513          	addi	a0,a0,-1704 # 8020a858 <digits+0x4d8>
    80202f08:	ffffd097          	auipc	ra,0xffffd
    80202f0c:	286080e7          	jalr	646(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202f10:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202f14:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202f18:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202f1a:	00008517          	auipc	a0,0x8
    80202f1e:	94e50513          	addi	a0,a0,-1714 # 8020a868 <digits+0x4e8>
    80202f22:	ffffd097          	auipc	ra,0xffffd
    80202f26:	26c080e7          	jalr	620(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202f2a:	fffff097          	auipc	ra,0xfffff
    80202f2e:	ca4080e7          	jalr	-860(ra) # 80201bce <myproc>
    if (p != 0) {
    80202f32:	cd01                	beqz	a0,80202f4a <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202f34:	45050613          	addi	a2,a0,1104
    80202f38:	5d0c                	lw	a1,56(a0)
    80202f3a:	00008517          	auipc	a0,0x8
    80202f3e:	94e50513          	addi	a0,a0,-1714 # 8020a888 <digits+0x508>
    80202f42:	ffffd097          	auipc	ra,0xffffd
    80202f46:	24c080e7          	jalr	588(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202f4a:	00008517          	auipc	a0,0x8
    80202f4e:	95650513          	addi	a0,a0,-1706 # 8020a8a0 <digits+0x520>
    80202f52:	ffffd097          	auipc	ra,0xffffd
    80202f56:	1f2080e7          	jalr	498(ra) # 80200144 <panic>
    if(myproc() != 0 && myproc()->state == RUNNING) {
    80202f5a:	fffff097          	auipc	ra,0xfffff
    80202f5e:	c74080e7          	jalr	-908(ra) # 80201bce <myproc>
    80202f62:	d13d                	beqz	a0,80202ec8 <kerneltrap+0x38>
    80202f64:	fffff097          	auipc	ra,0xfffff
    80202f68:	c6a080e7          	jalr	-918(ra) # 80201bce <myproc>
    80202f6c:	4d18                	lw	a4,24(a0)
    80202f6e:	478d                	li	a5,3
    80202f70:	f4f71ce3          	bne	a4,a5,80202ec8 <kerneltrap+0x38>
      yield();
    80202f74:	fffff097          	auipc	ra,0xfffff
    80202f78:	52c080e7          	jalr	1324(ra) # 802024a0 <yield>
    80202f7c:	b7b1                	j	80202ec8 <kerneltrap+0x38>

0000000080202f7e <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202f7e:	1101                	addi	sp,sp,-32
    80202f80:	ec06                	sd	ra,24(sp)
    80202f82:	e822                	sd	s0,16(sp)
    80202f84:	e426                	sd	s1,8(sp)
    80202f86:	1000                	addi	s0,sp,32
    80202f88:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202f8a:	792c                	ld	a1,112(a0)
    80202f8c:	00008517          	auipc	a0,0x8
    80202f90:	92450513          	addi	a0,a0,-1756 # 8020a8b0 <digits+0x530>
    80202f94:	ffffd097          	auipc	ra,0xffffd
    80202f98:	1fa080e7          	jalr	506(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202f9c:	7cac                	ld	a1,120(s1)
    80202f9e:	00008517          	auipc	a0,0x8
    80202fa2:	91a50513          	addi	a0,a0,-1766 # 8020a8b8 <digits+0x538>
    80202fa6:	ffffd097          	auipc	ra,0xffffd
    80202faa:	1e8080e7          	jalr	488(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202fae:	60cc                	ld	a1,128(s1)
    80202fb0:	00008517          	auipc	a0,0x8
    80202fb4:	91050513          	addi	a0,a0,-1776 # 8020a8c0 <digits+0x540>
    80202fb8:	ffffd097          	auipc	ra,0xffffd
    80202fbc:	1d6080e7          	jalr	470(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202fc0:	64cc                	ld	a1,136(s1)
    80202fc2:	00008517          	auipc	a0,0x8
    80202fc6:	90650513          	addi	a0,a0,-1786 # 8020a8c8 <digits+0x548>
    80202fca:	ffffd097          	auipc	ra,0xffffd
    80202fce:	1c4080e7          	jalr	452(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202fd2:	68cc                	ld	a1,144(s1)
    80202fd4:	00008517          	auipc	a0,0x8
    80202fd8:	8fc50513          	addi	a0,a0,-1796 # 8020a8d0 <digits+0x550>
    80202fdc:	ffffd097          	auipc	ra,0xffffd
    80202fe0:	1b2080e7          	jalr	434(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202fe4:	6ccc                	ld	a1,152(s1)
    80202fe6:	00008517          	auipc	a0,0x8
    80202fea:	8f250513          	addi	a0,a0,-1806 # 8020a8d8 <digits+0x558>
    80202fee:	ffffd097          	auipc	ra,0xffffd
    80202ff2:	1a0080e7          	jalr	416(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202ff6:	70cc                	ld	a1,160(s1)
    80202ff8:	00008517          	auipc	a0,0x8
    80202ffc:	8e850513          	addi	a0,a0,-1816 # 8020a8e0 <digits+0x560>
    80203000:	ffffd097          	auipc	ra,0xffffd
    80203004:	18e080e7          	jalr	398(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80203008:	74cc                	ld	a1,168(s1)
    8020300a:	00008517          	auipc	a0,0x8
    8020300e:	8de50513          	addi	a0,a0,-1826 # 8020a8e8 <digits+0x568>
    80203012:	ffffd097          	auipc	ra,0xffffd
    80203016:	17c080e7          	jalr	380(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    8020301a:	64ac                	ld	a1,72(s1)
    8020301c:	00008517          	auipc	a0,0x8
    80203020:	8d450513          	addi	a0,a0,-1836 # 8020a8f0 <digits+0x570>
    80203024:	ffffd097          	auipc	ra,0xffffd
    80203028:	16a080e7          	jalr	362(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    8020302c:	68ac                	ld	a1,80(s1)
    8020302e:	00008517          	auipc	a0,0x8
    80203032:	8ca50513          	addi	a0,a0,-1846 # 8020a8f8 <digits+0x578>
    80203036:	ffffd097          	auipc	ra,0xffffd
    8020303a:	158080e7          	jalr	344(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    8020303e:	6cac                	ld	a1,88(s1)
    80203040:	00008517          	auipc	a0,0x8
    80203044:	8c050513          	addi	a0,a0,-1856 # 8020a900 <digits+0x580>
    80203048:	ffffd097          	auipc	ra,0xffffd
    8020304c:	146080e7          	jalr	326(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    80203050:	1004b583          	ld	a1,256(s1)
    80203054:	00008517          	auipc	a0,0x8
    80203058:	8b450513          	addi	a0,a0,-1868 # 8020a908 <digits+0x588>
    8020305c:	ffffd097          	auipc	ra,0xffffd
    80203060:	132080e7          	jalr	306(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80203064:	1084b583          	ld	a1,264(s1)
    80203068:	00008517          	auipc	a0,0x8
    8020306c:	8a850513          	addi	a0,a0,-1880 # 8020a910 <digits+0x590>
    80203070:	ffffd097          	auipc	ra,0xffffd
    80203074:	11e080e7          	jalr	286(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80203078:	1104b583          	ld	a1,272(s1)
    8020307c:	00008517          	auipc	a0,0x8
    80203080:	89c50513          	addi	a0,a0,-1892 # 8020a918 <digits+0x598>
    80203084:	ffffd097          	auipc	ra,0xffffd
    80203088:	10a080e7          	jalr	266(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    8020308c:	1184b583          	ld	a1,280(s1)
    80203090:	00008517          	auipc	a0,0x8
    80203094:	89050513          	addi	a0,a0,-1904 # 8020a920 <digits+0x5a0>
    80203098:	ffffd097          	auipc	ra,0xffffd
    8020309c:	0f6080e7          	jalr	246(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    802030a0:	70ac                	ld	a1,96(s1)
    802030a2:	00008517          	auipc	a0,0x8
    802030a6:	88650513          	addi	a0,a0,-1914 # 8020a928 <digits+0x5a8>
    802030aa:	ffffd097          	auipc	ra,0xffffd
    802030ae:	0e4080e7          	jalr	228(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    802030b2:	74ac                	ld	a1,104(s1)
    802030b4:	00008517          	auipc	a0,0x8
    802030b8:	87c50513          	addi	a0,a0,-1924 # 8020a930 <digits+0x5b0>
    802030bc:	ffffd097          	auipc	ra,0xffffd
    802030c0:	0d2080e7          	jalr	210(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    802030c4:	78cc                	ld	a1,176(s1)
    802030c6:	00008517          	auipc	a0,0x8
    802030ca:	87250513          	addi	a0,a0,-1934 # 8020a938 <digits+0x5b8>
    802030ce:	ffffd097          	auipc	ra,0xffffd
    802030d2:	0c0080e7          	jalr	192(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    802030d6:	7ccc                	ld	a1,184(s1)
    802030d8:	00008517          	auipc	a0,0x8
    802030dc:	86850513          	addi	a0,a0,-1944 # 8020a940 <digits+0x5c0>
    802030e0:	ffffd097          	auipc	ra,0xffffd
    802030e4:	0ae080e7          	jalr	174(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    802030e8:	60ec                	ld	a1,192(s1)
    802030ea:	00008517          	auipc	a0,0x8
    802030ee:	85e50513          	addi	a0,a0,-1954 # 8020a948 <digits+0x5c8>
    802030f2:	ffffd097          	auipc	ra,0xffffd
    802030f6:	09c080e7          	jalr	156(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    802030fa:	64ec                	ld	a1,200(s1)
    802030fc:	00008517          	auipc	a0,0x8
    80203100:	85450513          	addi	a0,a0,-1964 # 8020a950 <digits+0x5d0>
    80203104:	ffffd097          	auipc	ra,0xffffd
    80203108:	08a080e7          	jalr	138(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    8020310c:	68ec                	ld	a1,208(s1)
    8020310e:	00008517          	auipc	a0,0x8
    80203112:	84a50513          	addi	a0,a0,-1974 # 8020a958 <digits+0x5d8>
    80203116:	ffffd097          	auipc	ra,0xffffd
    8020311a:	078080e7          	jalr	120(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    8020311e:	6cec                	ld	a1,216(s1)
    80203120:	00008517          	auipc	a0,0x8
    80203124:	84050513          	addi	a0,a0,-1984 # 8020a960 <digits+0x5e0>
    80203128:	ffffd097          	auipc	ra,0xffffd
    8020312c:	066080e7          	jalr	102(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    80203130:	70ec                	ld	a1,224(s1)
    80203132:	00008517          	auipc	a0,0x8
    80203136:	83650513          	addi	a0,a0,-1994 # 8020a968 <digits+0x5e8>
    8020313a:	ffffd097          	auipc	ra,0xffffd
    8020313e:	054080e7          	jalr	84(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80203142:	74ec                	ld	a1,232(s1)
    80203144:	00008517          	auipc	a0,0x8
    80203148:	82c50513          	addi	a0,a0,-2004 # 8020a970 <digits+0x5f0>
    8020314c:	ffffd097          	auipc	ra,0xffffd
    80203150:	042080e7          	jalr	66(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80203154:	78ec                	ld	a1,240(s1)
    80203156:	00008517          	auipc	a0,0x8
    8020315a:	82250513          	addi	a0,a0,-2014 # 8020a978 <digits+0x5f8>
    8020315e:	ffffd097          	auipc	ra,0xffffd
    80203162:	030080e7          	jalr	48(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80203166:	7cec                	ld	a1,248(s1)
    80203168:	00008517          	auipc	a0,0x8
    8020316c:	82050513          	addi	a0,a0,-2016 # 8020a988 <digits+0x608>
    80203170:	ffffd097          	auipc	ra,0xffffd
    80203174:	01e080e7          	jalr	30(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80203178:	748c                	ld	a1,40(s1)
    8020317a:	00007517          	auipc	a0,0x7
    8020317e:	49650513          	addi	a0,a0,1174 # 8020a610 <digits+0x290>
    80203182:	ffffd097          	auipc	ra,0xffffd
    80203186:	00c080e7          	jalr	12(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    8020318a:	788c                	ld	a1,48(s1)
    8020318c:	00008517          	auipc	a0,0x8
    80203190:	80c50513          	addi	a0,a0,-2036 # 8020a998 <digits+0x618>
    80203194:	ffffd097          	auipc	ra,0xffffd
    80203198:	ffa080e7          	jalr	-6(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    8020319c:	7c8c                	ld	a1,56(s1)
    8020319e:	00008517          	auipc	a0,0x8
    802031a2:	80250513          	addi	a0,a0,-2046 # 8020a9a0 <digits+0x620>
    802031a6:	ffffd097          	auipc	ra,0xffffd
    802031aa:	fe8080e7          	jalr	-24(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    802031ae:	60ac                	ld	a1,64(s1)
    802031b0:	00007517          	auipc	a0,0x7
    802031b4:	7f850513          	addi	a0,a0,2040 # 8020a9a8 <digits+0x628>
    802031b8:	ffffd097          	auipc	ra,0xffffd
    802031bc:	fd6080e7          	jalr	-42(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    802031c0:	6c8c                	ld	a1,24(s1)
    802031c2:	00007517          	auipc	a0,0x7
    802031c6:	7ee50513          	addi	a0,a0,2030 # 8020a9b0 <digits+0x630>
    802031ca:	ffffd097          	auipc	ra,0xffffd
    802031ce:	fc4080e7          	jalr	-60(ra) # 8020018e <printf>
}
    802031d2:	60e2                	ld	ra,24(sp)
    802031d4:	6442                	ld	s0,16(sp)
    802031d6:	64a2                	ld	s1,8(sp)
    802031d8:	6105                	addi	sp,sp,32
    802031da:	8082                	ret

00000000802031dc <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    802031dc:	1101                	addi	sp,sp,-32
    802031de:	ec06                	sd	ra,24(sp)
    802031e0:	e822                	sd	s0,16(sp)
    802031e2:	e426                	sd	s1,8(sp)
    802031e4:	1000                	addi	s0,sp,32
    802031e6:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    802031e8:	fffff097          	auipc	ra,0xfffff
    802031ec:	9e6080e7          	jalr	-1562(ra) # 80201bce <myproc>
  switch (n) {
    802031f0:	4795                	li	a5,5
    802031f2:	0497e163          	bltu	a5,s1,80203234 <argraw+0x58>
    802031f6:	048a                	slli	s1,s1,0x2
    802031f8:	00008717          	auipc	a4,0x8
    802031fc:	9e070713          	addi	a4,a4,-1568 # 8020abd8 <digits+0x858>
    80203200:	94ba                	add	s1,s1,a4
    80203202:	409c                	lw	a5,0(s1)
    80203204:	97ba                	add	a5,a5,a4
    80203206:	8782                	jr	a5
  case 0: return p->trapframe->a0;
    80203208:	713c                	ld	a5,96(a0)
    8020320a:	7ba8                	ld	a0,112(a5)
  case 4: return p->trapframe->a4;
  case 5: return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    8020320c:	60e2                	ld	ra,24(sp)
    8020320e:	6442                	ld	s0,16(sp)
    80203210:	64a2                	ld	s1,8(sp)
    80203212:	6105                	addi	sp,sp,32
    80203214:	8082                	ret
  case 1: return p->trapframe->a1;
    80203216:	713c                	ld	a5,96(a0)
    80203218:	7fa8                	ld	a0,120(a5)
    8020321a:	bfcd                	j	8020320c <argraw+0x30>
  case 2: return p->trapframe->a2;
    8020321c:	713c                	ld	a5,96(a0)
    8020321e:	63c8                	ld	a0,128(a5)
    80203220:	b7f5                	j	8020320c <argraw+0x30>
  case 3: return p->trapframe->a3;
    80203222:	713c                	ld	a5,96(a0)
    80203224:	67c8                	ld	a0,136(a5)
    80203226:	b7dd                	j	8020320c <argraw+0x30>
  case 4: return p->trapframe->a4;
    80203228:	713c                	ld	a5,96(a0)
    8020322a:	6bc8                	ld	a0,144(a5)
    8020322c:	b7c5                	j	8020320c <argraw+0x30>
  case 5: return p->trapframe->a5;
    8020322e:	713c                	ld	a5,96(a0)
    80203230:	6fc8                	ld	a0,152(a5)
    80203232:	bfe9                	j	8020320c <argraw+0x30>
  panic("argraw");
    80203234:	00007517          	auipc	a0,0x7
    80203238:	78c50513          	addi	a0,a0,1932 # 8020a9c0 <digits+0x640>
    8020323c:	ffffd097          	auipc	ra,0xffffd
    80203240:	f08080e7          	jalr	-248(ra) # 80200144 <panic>

0000000080203244 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80203244:	7179                	addi	sp,sp,-48
    80203246:	f406                	sd	ra,40(sp)
    80203248:	f022                	sd	s0,32(sp)
    8020324a:	ec26                	sd	s1,24(sp)
    8020324c:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    8020324e:	4501                	li	a0,0
    80203250:	00000097          	auipc	ra,0x0
    80203254:	f8c080e7          	jalr	-116(ra) # 802031dc <argraw>
    80203258:	84aa                	mv	s1,a0
  uint64 addr;
  if (argaddr(0, &addr) < 0) return -1;
  struct sysinfo info;
  info.freemem = freemem_amount();
    8020325a:	ffffd097          	auipc	ra,0xffffd
    8020325e:	366080e7          	jalr	870(ra) # 802005c0 <freemem_amount>
    80203262:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80203266:	fffff097          	auipc	ra,0xfffff
    8020326a:	5ea080e7          	jalr	1514(ra) # 80202850 <procnum>
    8020326e:	fca43c23          	sd	a0,-40(s0)
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) return -1;
    80203272:	4641                	li	a2,16
    80203274:	fd040593          	addi	a1,s0,-48
    80203278:	8526                	mv	a0,s1
    8020327a:	ffffe097          	auipc	ra,0xffffe
    8020327e:	10e080e7          	jalr	270(ra) # 80201388 <copyout2>
  return 0;
    80203282:	957d                	srai	a0,a0,0x3f
    80203284:	70a2                	ld	ra,40(sp)
    80203286:	7402                	ld	s0,32(sp)
    80203288:	64e2                	ld	s1,24(sp)
    8020328a:	6145                	addi	sp,sp,48
    8020328c:	8082                	ret

000000008020328e <fetchaddr>:
{
    8020328e:	1101                	addi	sp,sp,-32
    80203290:	ec06                	sd	ra,24(sp)
    80203292:	e822                	sd	s0,16(sp)
    80203294:	e426                	sd	s1,8(sp)
    80203296:	e04a                	sd	s2,0(sp)
    80203298:	1000                	addi	s0,sp,32
    8020329a:	84aa                	mv	s1,a0
    8020329c:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020329e:	fffff097          	auipc	ra,0xfffff
    802032a2:	930080e7          	jalr	-1744(ra) # 80201bce <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    802032a6:	653c                	ld	a5,72(a0)
    802032a8:	02f4f763          	bgeu	s1,a5,802032d6 <fetchaddr+0x48>
    802032ac:	00848713          	addi	a4,s1,8
    802032b0:	02e7e563          	bltu	a5,a4,802032da <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    802032b4:	4621                	li	a2,8
    802032b6:	85a6                	mv	a1,s1
    802032b8:	854a                	mv	a0,s2
    802032ba:	ffffe097          	auipc	ra,0xffffe
    802032be:	19a080e7          	jalr	410(ra) # 80201454 <copyin2>
    802032c2:	00a03533          	snez	a0,a0
    802032c6:	40a00533          	neg	a0,a0
}
    802032ca:	60e2                	ld	ra,24(sp)
    802032cc:	6442                	ld	s0,16(sp)
    802032ce:	64a2                	ld	s1,8(sp)
    802032d0:	6902                	ld	s2,0(sp)
    802032d2:	6105                	addi	sp,sp,32
    802032d4:	8082                	ret
    return -1;
    802032d6:	557d                	li	a0,-1
    802032d8:	bfcd                	j	802032ca <fetchaddr+0x3c>
    802032da:	557d                	li	a0,-1
    802032dc:	b7fd                	j	802032ca <fetchaddr+0x3c>

00000000802032de <fetchstr>:
{
    802032de:	1101                	addi	sp,sp,-32
    802032e0:	ec06                	sd	ra,24(sp)
    802032e2:	e822                	sd	s0,16(sp)
    802032e4:	e426                	sd	s1,8(sp)
    802032e6:	1000                	addi	s0,sp,32
    802032e8:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    802032ea:	85aa                	mv	a1,a0
    802032ec:	8526                	mv	a0,s1
    802032ee:	ffffe097          	auipc	ra,0xffffe
    802032f2:	268080e7          	jalr	616(ra) # 80201556 <copyinstr2>
  if(err < 0)
    802032f6:	00054763          	bltz	a0,80203304 <fetchstr+0x26>
  return strlen(buf);
    802032fa:	8526                	mv	a0,s1
    802032fc:	ffffd097          	auipc	ra,0xffffd
    80203300:	5ea080e7          	jalr	1514(ra) # 802008e6 <strlen>
}
    80203304:	60e2                	ld	ra,24(sp)
    80203306:	6442                	ld	s0,16(sp)
    80203308:	64a2                	ld	s1,8(sp)
    8020330a:	6105                	addi	sp,sp,32
    8020330c:	8082                	ret

000000008020330e <argint>:
{
    8020330e:	1101                	addi	sp,sp,-32
    80203310:	ec06                	sd	ra,24(sp)
    80203312:	e822                	sd	s0,16(sp)
    80203314:	e426                	sd	s1,8(sp)
    80203316:	1000                	addi	s0,sp,32
    80203318:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8020331a:	00000097          	auipc	ra,0x0
    8020331e:	ec2080e7          	jalr	-318(ra) # 802031dc <argraw>
    80203322:	c088                	sw	a0,0(s1)
}
    80203324:	4501                	li	a0,0
    80203326:	60e2                	ld	ra,24(sp)
    80203328:	6442                	ld	s0,16(sp)
    8020332a:	64a2                	ld	s1,8(sp)
    8020332c:	6105                	addi	sp,sp,32
    8020332e:	8082                	ret

0000000080203330 <sys_test_proc>:
sys_test_proc(void) {
    80203330:	1101                	addi	sp,sp,-32
    80203332:	ec06                	sd	ra,24(sp)
    80203334:	e822                	sd	s0,16(sp)
    80203336:	1000                	addi	s0,sp,32
    argint(0, &n);
    80203338:	fec40593          	addi	a1,s0,-20
    8020333c:	4501                	li	a0,0
    8020333e:	00000097          	auipc	ra,0x0
    80203342:	fd0080e7          	jalr	-48(ra) # 8020330e <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80203346:	fffff097          	auipc	ra,0xfffff
    8020334a:	888080e7          	jalr	-1912(ra) # 80201bce <myproc>
    8020334e:	8612                	mv	a2,tp
    80203350:	fec42683          	lw	a3,-20(s0)
    80203354:	5d0c                	lw	a1,56(a0)
    80203356:	00007517          	auipc	a0,0x7
    8020335a:	67250513          	addi	a0,a0,1650 # 8020a9c8 <digits+0x648>
    8020335e:	ffffd097          	auipc	ra,0xffffd
    80203362:	e30080e7          	jalr	-464(ra) # 8020018e <printf>
}
    80203366:	4501                	li	a0,0
    80203368:	60e2                	ld	ra,24(sp)
    8020336a:	6442                	ld	s0,16(sp)
    8020336c:	6105                	addi	sp,sp,32
    8020336e:	8082                	ret

0000000080203370 <argaddr>:
{
    80203370:	1101                	addi	sp,sp,-32
    80203372:	ec06                	sd	ra,24(sp)
    80203374:	e822                	sd	s0,16(sp)
    80203376:	e426                	sd	s1,8(sp)
    80203378:	1000                	addi	s0,sp,32
    8020337a:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8020337c:	00000097          	auipc	ra,0x0
    80203380:	e60080e7          	jalr	-416(ra) # 802031dc <argraw>
    80203384:	e088                	sd	a0,0(s1)
}
    80203386:	4501                	li	a0,0
    80203388:	60e2                	ld	ra,24(sp)
    8020338a:	6442                	ld	s0,16(sp)
    8020338c:	64a2                	ld	s1,8(sp)
    8020338e:	6105                	addi	sp,sp,32
    80203390:	8082                	ret

0000000080203392 <argstr>:
{
    80203392:	1101                	addi	sp,sp,-32
    80203394:	ec06                	sd	ra,24(sp)
    80203396:	e822                	sd	s0,16(sp)
    80203398:	e426                	sd	s1,8(sp)
    8020339a:	e04a                	sd	s2,0(sp)
    8020339c:	1000                	addi	s0,sp,32
    8020339e:	84ae                	mv	s1,a1
    802033a0:	8932                	mv	s2,a2
  *ip = argraw(n);
    802033a2:	00000097          	auipc	ra,0x0
    802033a6:	e3a080e7          	jalr	-454(ra) # 802031dc <argraw>
  return fetchstr(addr, buf, max);
    802033aa:	864a                	mv	a2,s2
    802033ac:	85a6                	mv	a1,s1
    802033ae:	00000097          	auipc	ra,0x0
    802033b2:	f30080e7          	jalr	-208(ra) # 802032de <fetchstr>
}
    802033b6:	60e2                	ld	ra,24(sp)
    802033b8:	6442                	ld	s0,16(sp)
    802033ba:	64a2                	ld	s1,8(sp)
    802033bc:	6902                	ld	s2,0(sp)
    802033be:	6105                	addi	sp,sp,32
    802033c0:	8082                	ret

00000000802033c2 <syscall>:
{
    802033c2:	7179                	addi	sp,sp,-48
    802033c4:	f406                	sd	ra,40(sp)
    802033c6:	f022                	sd	s0,32(sp)
    802033c8:	ec26                	sd	s1,24(sp)
    802033ca:	e84a                	sd	s2,16(sp)
    802033cc:	e44e                	sd	s3,8(sp)
    802033ce:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802033d0:	ffffe097          	auipc	ra,0xffffe
    802033d4:	7fe080e7          	jalr	2046(ra) # 80201bce <myproc>
    802033d8:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    802033da:	06053903          	ld	s2,96(a0)
    802033de:	0a893783          	ld	a5,168(s2)
    802033e2:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    802033e6:	37fd                	addiw	a5,a5,-1
    802033e8:	20200713          	li	a4,514
    802033ec:	04f76a63          	bltu	a4,a5,80203440 <syscall+0x7e>
    802033f0:	00399713          	slli	a4,s3,0x3
    802033f4:	0000a797          	auipc	a5,0xa
    802033f8:	91c78793          	addi	a5,a5,-1764 # 8020cd10 <syscalls>
    802033fc:	97ba                	add	a5,a5,a4
    802033fe:	639c                	ld	a5,0(a5)
    80203400:	c3a1                	beqz	a5,80203440 <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    80203402:	9782                	jalr	a5
    80203404:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    80203408:	47fd                	li	a5,31
    8020340a:	0537ca63          	blt	a5,s3,8020345e <syscall+0x9c>
    8020340e:	4604a783          	lw	a5,1120(s1)
    80203412:	4137d7bb          	sraw	a5,a5,s3
    80203416:	8b85                	andi	a5,a5,1
    80203418:	c3b9                	beqz	a5,8020345e <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    8020341a:	70b8                	ld	a4,96(s1)
    8020341c:	098e                	slli	s3,s3,0x3
    8020341e:	0000b797          	auipc	a5,0xb
    80203422:	91278793          	addi	a5,a5,-1774 # 8020dd30 <sysnames>
    80203426:	97ce                	add	a5,a5,s3
    80203428:	7b34                	ld	a3,112(a4)
    8020342a:	6390                	ld	a2,0(a5)
    8020342c:	5c8c                	lw	a1,56(s1)
    8020342e:	00007517          	auipc	a0,0x7
    80203432:	5ca50513          	addi	a0,a0,1482 # 8020a9f8 <digits+0x678>
    80203436:	ffffd097          	auipc	ra,0xffffd
    8020343a:	d58080e7          	jalr	-680(ra) # 8020018e <printf>
    8020343e:	a005                	j	8020345e <syscall+0x9c>
    printf("pid %d %s: unknown sys call %d\n", p->pid, p->name, num);
    80203440:	86ce                	mv	a3,s3
    80203442:	45048613          	addi	a2,s1,1104
    80203446:	5c8c                	lw	a1,56(s1)
    80203448:	00007517          	auipc	a0,0x7
    8020344c:	5c850513          	addi	a0,a0,1480 # 8020aa10 <digits+0x690>
    80203450:	ffffd097          	auipc	ra,0xffffd
    80203454:	d3e080e7          	jalr	-706(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80203458:	70bc                	ld	a5,96(s1)
    8020345a:	577d                	li	a4,-1
    8020345c:	fbb8                	sd	a4,112(a5)
}
    8020345e:	70a2                	ld	ra,40(sp)
    80203460:	7402                	ld	s0,32(sp)
    80203462:	64e2                	ld	s1,24(sp)
    80203464:	6942                	ld	s2,16(sp)
    80203466:	69a2                	ld	s3,8(sp)
    80203468:	6145                	addi	sp,sp,48
    8020346a:	8082                	ret

000000008020346c <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    8020346c:	d9010113          	addi	sp,sp,-624
    80203470:	26113423          	sd	ra,616(sp)
    80203474:	26813023          	sd	s0,608(sp)
    80203478:	24913c23          	sd	s1,600(sp)
    8020347c:	25213823          	sd	s2,592(sp)
    80203480:	25313423          	sd	s3,584(sp)
    80203484:	25413023          	sd	s4,576(sp)
    80203488:	23513c23          	sd	s5,568(sp)
    8020348c:	23613823          	sd	s6,560(sp)
    80203490:	23713423          	sd	s7,552(sp)
    80203494:	1c80                	addi	s0,sp,624
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203496:	10400613          	li	a2,260
    8020349a:	ea840593          	addi	a1,s0,-344
    8020349e:	4501                	li	a0,0
    802034a0:	00000097          	auipc	ra,0x0
    802034a4:	ef2080e7          	jalr	-270(ra) # 80203392 <argstr>
    return -1;
    802034a8:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802034aa:	0c054c63          	bltz	a0,80203582 <sys_exec+0x116>
    802034ae:	da040593          	addi	a1,s0,-608
    802034b2:	4505                	li	a0,1
    802034b4:	00000097          	auipc	ra,0x0
    802034b8:	ebc080e7          	jalr	-324(ra) # 80203370 <argaddr>
    802034bc:	0c054363          	bltz	a0,80203582 <sys_exec+0x116>
  }
  memset(argv, 0, sizeof(argv));
    802034c0:	da840a13          	addi	s4,s0,-600
    802034c4:	10000613          	li	a2,256
    802034c8:	4581                	li	a1,0
    802034ca:	8552                	mv	a0,s4
    802034cc:	ffffd097          	auipc	ra,0xffffd
    802034d0:	296080e7          	jalr	662(ra) # 80200762 <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    802034d4:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    802034d6:	89d2                	mv	s3,s4
    802034d8:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    802034da:	d9840a93          	addi	s5,s0,-616
    if(i >= NELEM(argv)){
    802034de:	02000b13          	li	s6,32
    802034e2:	00090b9b          	sext.w	s7,s2
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    802034e6:	00391513          	slli	a0,s2,0x3
    802034ea:	85d6                	mv	a1,s5
    802034ec:	da043783          	ld	a5,-608(s0)
    802034f0:	953e                	add	a0,a0,a5
    802034f2:	00000097          	auipc	ra,0x0
    802034f6:	d9c080e7          	jalr	-612(ra) # 8020328e <fetchaddr>
    802034fa:	02054a63          	bltz	a0,8020352e <sys_exec+0xc2>
      goto bad;
    }
    if(uarg == 0){
    802034fe:	d9843783          	ld	a5,-616(s0)
    80203502:	c3b9                	beqz	a5,80203548 <sys_exec+0xdc>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80203504:	ffffd097          	auipc	ra,0xffffd
    80203508:	056080e7          	jalr	86(ra) # 8020055a <kalloc>
    8020350c:	85aa                	mv	a1,a0
    8020350e:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203512:	cd11                	beqz	a0,8020352e <sys_exec+0xc2>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    80203514:	6605                	lui	a2,0x1
    80203516:	d9843503          	ld	a0,-616(s0)
    8020351a:	00000097          	auipc	ra,0x0
    8020351e:	dc4080e7          	jalr	-572(ra) # 802032de <fetchstr>
    80203522:	00054663          	bltz	a0,8020352e <sys_exec+0xc2>
    if(i >= NELEM(argv)){
    80203526:	0905                	addi	s2,s2,1
    80203528:	09a1                	addi	s3,s3,8
    8020352a:	fb691ce3          	bne	s2,s6,802034e2 <sys_exec+0x76>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020352e:	100a0a13          	addi	s4,s4,256
    80203532:	6088                	ld	a0,0(s1)
    80203534:	c531                	beqz	a0,80203580 <sys_exec+0x114>
    kfree(argv[i]);
    80203536:	ffffd097          	auipc	ra,0xffffd
    8020353a:	f0a080e7          	jalr	-246(ra) # 80200440 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020353e:	04a1                	addi	s1,s1,8
    80203540:	ff4499e3          	bne	s1,s4,80203532 <sys_exec+0xc6>
  return -1;
    80203544:	597d                	li	s2,-1
    80203546:	a835                	j	80203582 <sys_exec+0x116>
      argv[i] = 0;
    80203548:	0b8e                	slli	s7,s7,0x3
    8020354a:	fb0b8793          	addi	a5,s7,-80
    8020354e:	00878bb3          	add	s7,a5,s0
    80203552:	de0bbc23          	sd	zero,-520(s7)
  int ret = exec(path, argv);
    80203556:	da840593          	addi	a1,s0,-600
    8020355a:	ea840513          	addi	a0,s0,-344
    8020355e:	00001097          	auipc	ra,0x1
    80203562:	4de080e7          	jalr	1246(ra) # 80204a3c <exec>
    80203566:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203568:	100a0a13          	addi	s4,s4,256
    8020356c:	6088                	ld	a0,0(s1)
    8020356e:	c911                	beqz	a0,80203582 <sys_exec+0x116>
    kfree(argv[i]);
    80203570:	ffffd097          	auipc	ra,0xffffd
    80203574:	ed0080e7          	jalr	-304(ra) # 80200440 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203578:	04a1                	addi	s1,s1,8
    8020357a:	ff4499e3          	bne	s1,s4,8020356c <sys_exec+0x100>
    8020357e:	a011                	j	80203582 <sys_exec+0x116>
  return -1;
    80203580:	597d                	li	s2,-1
}
    80203582:	854a                	mv	a0,s2
    80203584:	26813083          	ld	ra,616(sp)
    80203588:	26013403          	ld	s0,608(sp)
    8020358c:	25813483          	ld	s1,600(sp)
    80203590:	25013903          	ld	s2,592(sp)
    80203594:	24813983          	ld	s3,584(sp)
    80203598:	24013a03          	ld	s4,576(sp)
    8020359c:	23813a83          	ld	s5,568(sp)
    802035a0:	23013b03          	ld	s6,560(sp)
    802035a4:	22813b83          	ld	s7,552(sp)
    802035a8:	27010113          	addi	sp,sp,624
    802035ac:	8082                	ret

00000000802035ae <sys_exit>:

uint64
sys_exit(void)
{
    802035ae:	1101                	addi	sp,sp,-32
    802035b0:	ec06                	sd	ra,24(sp)
    802035b2:	e822                	sd	s0,16(sp)
    802035b4:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    802035b6:	fec40593          	addi	a1,s0,-20
    802035ba:	4501                	li	a0,0
    802035bc:	00000097          	auipc	ra,0x0
    802035c0:	d52080e7          	jalr	-686(ra) # 8020330e <argint>
    return -1;
    802035c4:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802035c6:	00054963          	bltz	a0,802035d8 <sys_exit+0x2a>
  exit(n);
    802035ca:	fec42503          	lw	a0,-20(s0)
    802035ce:	fffff097          	auipc	ra,0xfffff
    802035d2:	dc8080e7          	jalr	-568(ra) # 80202396 <exit>
  return 0;  // not reached
    802035d6:	4781                	li	a5,0
}
    802035d8:	853e                	mv	a0,a5
    802035da:	60e2                	ld	ra,24(sp)
    802035dc:	6442                	ld	s0,16(sp)
    802035de:	6105                	addi	sp,sp,32
    802035e0:	8082                	ret

00000000802035e2 <sys_getpid>:

uint64
sys_getpid(void)
{
    802035e2:	1141                	addi	sp,sp,-16
    802035e4:	e406                	sd	ra,8(sp)
    802035e6:	e022                	sd	s0,0(sp)
    802035e8:	0800                	addi	s0,sp,16
  return myproc()->pid;
    802035ea:	ffffe097          	auipc	ra,0xffffe
    802035ee:	5e4080e7          	jalr	1508(ra) # 80201bce <myproc>
}
    802035f2:	5d08                	lw	a0,56(a0)
    802035f4:	60a2                	ld	ra,8(sp)
    802035f6:	6402                	ld	s0,0(sp)
    802035f8:	0141                	addi	sp,sp,16
    802035fa:	8082                	ret

00000000802035fc <sys_fork>:

uint64
sys_fork(void)
{
    802035fc:	1141                	addi	sp,sp,-16
    802035fe:	e406                	sd	ra,8(sp)
    80203600:	e022                	sd	s0,0(sp)
    80203602:	0800                	addi	s0,sp,16
  return clone(17, 0);
    80203604:	4581                	li	a1,0
    80203606:	4545                	li	a0,17
    80203608:	fffff097          	auipc	ra,0xfffff
    8020360c:	9e4080e7          	jalr	-1564(ra) # 80201fec <clone>
}
    80203610:	60a2                	ld	ra,8(sp)
    80203612:	6402                	ld	s0,0(sp)
    80203614:	0141                	addi	sp,sp,16
    80203616:	8082                	ret

0000000080203618 <sys_wait4>:

uint64
sys_wait4(void)
{
    80203618:	1101                	addi	sp,sp,-32
    8020361a:	ec06                	sd	ra,24(sp)
    8020361c:	e822                	sd	s0,16(sp)
    8020361e:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203620:	fec40593          	addi	a1,s0,-20
    80203624:	4501                	li	a0,0
    80203626:	00000097          	auipc	ra,0x0
    8020362a:	ce8080e7          	jalr	-792(ra) # 8020330e <argint>
    return -1;
    8020362e:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203630:	04054163          	bltz	a0,80203672 <sys_wait4+0x5a>
    80203634:	fe040593          	addi	a1,s0,-32
    80203638:	4505                	li	a0,1
    8020363a:	00000097          	auipc	ra,0x0
    8020363e:	d36080e7          	jalr	-714(ra) # 80203370 <argaddr>
    return -1;
    80203642:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203644:	02054763          	bltz	a0,80203672 <sys_wait4+0x5a>
    80203648:	fe840593          	addi	a1,s0,-24
    8020364c:	4509                	li	a0,2
    8020364e:	00000097          	auipc	ra,0x0
    80203652:	cc0080e7          	jalr	-832(ra) # 8020330e <argint>
    return -1;
    80203656:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203658:	00054d63          	bltz	a0,80203672 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    8020365c:	fe842603          	lw	a2,-24(s0)
    80203660:	fe043583          	ld	a1,-32(s0)
    80203664:	fec42503          	lw	a0,-20(s0)
    80203668:	fffff097          	auipc	ra,0xfffff
    8020366c:	218080e7          	jalr	536(ra) # 80202880 <wait4>
    80203670:	87aa                	mv	a5,a0
}
    80203672:	853e                	mv	a0,a5
    80203674:	60e2                	ld	ra,24(sp)
    80203676:	6442                	ld	s0,16(sp)
    80203678:	6105                	addi	sp,sp,32
    8020367a:	8082                	ret

000000008020367c <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    8020367c:	1101                	addi	sp,sp,-32
    8020367e:	ec06                	sd	ra,24(sp)
    80203680:	e822                	sd	s0,16(sp)
    80203682:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    80203684:	fe840593          	addi	a1,s0,-24
    80203688:	4501                	li	a0,0
    8020368a:	00000097          	auipc	ra,0x0
    8020368e:	ce6080e7          	jalr	-794(ra) # 80203370 <argaddr>
    80203692:	87aa                	mv	a5,a0
    return -1;
    80203694:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    80203696:	0007c963          	bltz	a5,802036a8 <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    8020369a:	4601                	li	a2,0
    8020369c:	fe843583          	ld	a1,-24(s0)
    802036a0:	fffff097          	auipc	ra,0xfffff
    802036a4:	1e0080e7          	jalr	480(ra) # 80202880 <wait4>
}
    802036a8:	60e2                	ld	ra,24(sp)
    802036aa:	6442                	ld	s0,16(sp)
    802036ac:	6105                	addi	sp,sp,32
    802036ae:	8082                	ret

00000000802036b0 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    802036b0:	7179                	addi	sp,sp,-48
    802036b2:	f406                	sd	ra,40(sp)
    802036b4:	f022                	sd	s0,32(sp)
    802036b6:	ec26                	sd	s1,24(sp)
    802036b8:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    802036ba:	fdc40593          	addi	a1,s0,-36
    802036be:	4501                	li	a0,0
    802036c0:	00000097          	auipc	ra,0x0
    802036c4:	c4e080e7          	jalr	-946(ra) # 8020330e <argint>
    802036c8:	87aa                	mv	a5,a0
    return -1;
    802036ca:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    802036cc:	0207c063          	bltz	a5,802036ec <sys_sbrk+0x3c>
  addr = myproc()->sz;
    802036d0:	ffffe097          	auipc	ra,0xffffe
    802036d4:	4fe080e7          	jalr	1278(ra) # 80201bce <myproc>
    802036d8:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    802036da:	fdc42503          	lw	a0,-36(s0)
    802036de:	fffff097          	auipc	ra,0xfffff
    802036e2:	892080e7          	jalr	-1902(ra) # 80201f70 <growproc>
    802036e6:	00054863          	bltz	a0,802036f6 <sys_sbrk+0x46>
    return -1;
  return addr;
    802036ea:	8526                	mv	a0,s1
}
    802036ec:	70a2                	ld	ra,40(sp)
    802036ee:	7402                	ld	s0,32(sp)
    802036f0:	64e2                	ld	s1,24(sp)
    802036f2:	6145                	addi	sp,sp,48
    802036f4:	8082                	ret
    return -1;
    802036f6:	557d                	li	a0,-1
    802036f8:	bfd5                	j	802036ec <sys_sbrk+0x3c>

00000000802036fa <sys_sleep>:

uint64
sys_sleep(void)
{
    802036fa:	7139                	addi	sp,sp,-64
    802036fc:	fc06                	sd	ra,56(sp)
    802036fe:	f822                	sd	s0,48(sp)
    80203700:	f426                	sd	s1,40(sp)
    80203702:	f04a                	sd	s2,32(sp)
    80203704:	ec4e                	sd	s3,24(sp)
    80203706:	0080                	addi	s0,sp,64
  uint ticks0;
#ifdef SCHEDULER_MLFQ
  int slept = 0;
#endif

  if(argint(0, &n) < 0)
    80203708:	fcc40593          	addi	a1,s0,-52
    8020370c:	4501                	li	a0,0
    8020370e:	00000097          	auipc	ra,0x0
    80203712:	c00080e7          	jalr	-1024(ra) # 8020330e <argint>
    return -1;
    80203716:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203718:	06054763          	bltz	a0,80203786 <sys_sleep+0x8c>
  acquire(&tickslock);
    8020371c:	0000b517          	auipc	a0,0xb
    80203720:	67c53503          	ld	a0,1660(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203724:	ffffd097          	auipc	ra,0xffffd
    80203728:	fa2080e7          	jalr	-94(ra) # 802006c6 <acquire>
  ticks0 = ticks;
    8020372c:	0000b797          	auipc	a5,0xb
    80203730:	67c7b783          	ld	a5,1660(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203734:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203738:	fcc42783          	lw	a5,-52(s0)
    8020373c:	cf85                	beqz	a5,80203774 <sys_sleep+0x7a>
      if(slept > 0)
        mlfq_account_sleep(myproc(), slept);
#endif
      return -1;
    }
    sleep(&ticks, &tickslock);
    8020373e:	0000b997          	auipc	s3,0xb
    80203742:	65a9b983          	ld	s3,1626(s3) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203746:	0000b497          	auipc	s1,0xb
    8020374a:	6624b483          	ld	s1,1634(s1) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    8020374e:	ffffe097          	auipc	ra,0xffffe
    80203752:	480080e7          	jalr	1152(ra) # 80201bce <myproc>
    80203756:	591c                	lw	a5,48(a0)
    80203758:	ef9d                	bnez	a5,80203796 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    8020375a:	85ce                	mv	a1,s3
    8020375c:	8526                	mv	a0,s1
    8020375e:	fffff097          	auipc	ra,0xfffff
    80203762:	d7e080e7          	jalr	-642(ra) # 802024dc <sleep>
  while(ticks - ticks0 < n){
    80203766:	409c                	lw	a5,0(s1)
    80203768:	412787bb          	subw	a5,a5,s2
    8020376c:	fcc42703          	lw	a4,-52(s0)
    80203770:	fce7efe3          	bltu	a5,a4,8020374e <sys_sleep+0x54>
  }
  release(&tickslock);
    80203774:	0000b517          	auipc	a0,0xb
    80203778:	62453503          	ld	a0,1572(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020377c:	ffffd097          	auipc	ra,0xffffd
    80203780:	f9e080e7          	jalr	-98(ra) # 8020071a <release>
#ifdef SCHEDULER_MLFQ
  slept = ticks - ticks0;
  if(slept > 0)
    mlfq_account_sleep(myproc(), slept);
#endif
  return 0;
    80203784:	4781                	li	a5,0
}
    80203786:	853e                	mv	a0,a5
    80203788:	70e2                	ld	ra,56(sp)
    8020378a:	7442                	ld	s0,48(sp)
    8020378c:	74a2                	ld	s1,40(sp)
    8020378e:	7902                	ld	s2,32(sp)
    80203790:	69e2                	ld	s3,24(sp)
    80203792:	6121                	addi	sp,sp,64
    80203794:	8082                	ret
      release(&tickslock);
    80203796:	0000b517          	auipc	a0,0xb
    8020379a:	60253503          	ld	a0,1538(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020379e:	ffffd097          	auipc	ra,0xffffd
    802037a2:	f7c080e7          	jalr	-132(ra) # 8020071a <release>
      return -1;
    802037a6:	57fd                	li	a5,-1
    802037a8:	bff9                	j	80203786 <sys_sleep+0x8c>

00000000802037aa <sys_kill>:

uint64
sys_kill(void)
{
    802037aa:	1101                	addi	sp,sp,-32
    802037ac:	ec06                	sd	ra,24(sp)
    802037ae:	e822                	sd	s0,16(sp)
    802037b0:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    802037b2:	fec40593          	addi	a1,s0,-20
    802037b6:	4501                	li	a0,0
    802037b8:	00000097          	auipc	ra,0x0
    802037bc:	b56080e7          	jalr	-1194(ra) # 8020330e <argint>
    802037c0:	87aa                	mv	a5,a0
    return -1;
    802037c2:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    802037c4:	0007c863          	bltz	a5,802037d4 <sys_kill+0x2a>
  return kill(pid);
    802037c8:	fec42503          	lw	a0,-20(s0)
    802037cc:	fffff097          	auipc	ra,0xfffff
    802037d0:	ef6080e7          	jalr	-266(ra) # 802026c2 <kill>
}
    802037d4:	60e2                	ld	ra,24(sp)
    802037d6:	6442                	ld	s0,16(sp)
    802037d8:	6105                	addi	sp,sp,32
    802037da:	8082                	ret

00000000802037dc <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    802037dc:	1101                	addi	sp,sp,-32
    802037de:	ec06                	sd	ra,24(sp)
    802037e0:	e822                	sd	s0,16(sp)
    802037e2:	e426                	sd	s1,8(sp)
    802037e4:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    802037e6:	0000b517          	auipc	a0,0xb
    802037ea:	5b253503          	ld	a0,1458(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037ee:	ffffd097          	auipc	ra,0xffffd
    802037f2:	ed8080e7          	jalr	-296(ra) # 802006c6 <acquire>
  xticks = ticks;
    802037f6:	0000b797          	auipc	a5,0xb
    802037fa:	5b27b783          	ld	a5,1458(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    802037fe:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203800:	0000b517          	auipc	a0,0xb
    80203804:	59853503          	ld	a0,1432(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203808:	ffffd097          	auipc	ra,0xffffd
    8020380c:	f12080e7          	jalr	-238(ra) # 8020071a <release>
  return xticks;
}
    80203810:	02049513          	slli	a0,s1,0x20
    80203814:	9101                	srli	a0,a0,0x20
    80203816:	60e2                	ld	ra,24(sp)
    80203818:	6442                	ld	s0,16(sp)
    8020381a:	64a2                	ld	s1,8(sp)
    8020381c:	6105                	addi	sp,sp,32
    8020381e:	8082                	ret

0000000080203820 <sys_trace>:

uint64
sys_trace(void)
{
    80203820:	1101                	addi	sp,sp,-32
    80203822:	ec06                	sd	ra,24(sp)
    80203824:	e822                	sd	s0,16(sp)
    80203826:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    80203828:	fec40593          	addi	a1,s0,-20
    8020382c:	4501                	li	a0,0
    8020382e:	00000097          	auipc	ra,0x0
    80203832:	ae0080e7          	jalr	-1312(ra) # 8020330e <argint>
    return -1;
    80203836:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    80203838:	00054b63          	bltz	a0,8020384e <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    8020383c:	ffffe097          	auipc	ra,0xffffe
    80203840:	392080e7          	jalr	914(ra) # 80201bce <myproc>
    80203844:	fec42783          	lw	a5,-20(s0)
    80203848:	46f52023          	sw	a5,1120(a0)
  return 0;
    8020384c:	4781                	li	a5,0
}
    8020384e:	853e                	mv	a0,a5
    80203850:	60e2                	ld	ra,24(sp)
    80203852:	6442                	ld	s0,16(sp)
    80203854:	6105                	addi	sp,sp,32
    80203856:	8082                	ret

0000000080203858 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    80203858:	7139                	addi	sp,sp,-64
    8020385a:	fc06                	sd	ra,56(sp)
    8020385c:	f822                	sd	s0,48(sp)
    8020385e:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203860:	fe840593          	addi	a1,s0,-24
    80203864:	4501                	li	a0,0
    80203866:	00000097          	auipc	ra,0x0
    8020386a:	b0a080e7          	jalr	-1270(ra) # 80203370 <argaddr>
    return -1;
    8020386e:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    80203870:	04054263          	bltz	a0,802038b4 <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    80203874:	0000b797          	auipc	a5,0xb
    80203878:	5347b783          	ld	a5,1332(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020387c:	0007e783          	lwu	a5,0(a5)
    80203880:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    80203884:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203888:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    8020388c:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    80203890:	02000613          	li	a2,32
    80203894:	fc840593          	addi	a1,s0,-56
    80203898:	fe843503          	ld	a0,-24(s0)
    8020389c:	ffffe097          	auipc	ra,0xffffe
    802038a0:	aec080e7          	jalr	-1300(ra) # 80201388 <copyout2>
    802038a4:	00054d63          	bltz	a0,802038be <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    802038a8:	0000b797          	auipc	a5,0xb
    802038ac:	5007b783          	ld	a5,1280(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    802038b0:	0007e783          	lwu	a5,0(a5)
}
    802038b4:	853e                	mv	a0,a5
    802038b6:	70e2                	ld	ra,56(sp)
    802038b8:	7442                	ld	s0,48(sp)
    802038ba:	6121                	addi	sp,sp,64
    802038bc:	8082                	ret
    return -1;
    802038be:	57fd                	li	a5,-1
    802038c0:	bfd5                	j	802038b4 <sys_times+0x5c>

00000000802038c2 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    802038c2:	7125                	addi	sp,sp,-416
    802038c4:	ef06                	sd	ra,408(sp)
    802038c6:	eb22                	sd	s0,400(sp)
    802038c8:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802038ca:	fe840593          	addi	a1,s0,-24
    802038ce:	4501                	li	a0,0
    802038d0:	00000097          	auipc	ra,0x0
    802038d4:	aa0080e7          	jalr	-1376(ra) # 80203370 <argaddr>
    802038d8:	87aa                	mv	a5,a0
    return -1;
    802038da:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    802038dc:	0407cb63          	bltz	a5,80203932 <sys_uname+0x70>

  struct utsname un = {
    802038e0:	00007797          	auipc	a5,0x7
    802038e4:	31078793          	addi	a5,a5,784 # 8020abf0 <digits+0x870>
    802038e8:	e6040713          	addi	a4,s0,-416
    802038ec:	00007817          	auipc	a6,0x7
    802038f0:	48480813          	addi	a6,a6,1156 # 8020ad70 <digits+0x9f0>
    802038f4:	6388                	ld	a0,0(a5)
    802038f6:	678c                	ld	a1,8(a5)
    802038f8:	6b90                	ld	a2,16(a5)
    802038fa:	6f94                	ld	a3,24(a5)
    802038fc:	e308                	sd	a0,0(a4)
    802038fe:	e70c                	sd	a1,8(a4)
    80203900:	eb10                	sd	a2,16(a4)
    80203902:	ef14                	sd	a3,24(a4)
    80203904:	02078793          	addi	a5,a5,32
    80203908:	02070713          	addi	a4,a4,32
    8020390c:	ff0794e3          	bne	a5,a6,802038f4 <sys_uname+0x32>
    80203910:	4394                	lw	a3,0(a5)
    80203912:	c314                	sw	a3,0(a4)
    80203914:	0047d783          	lhu	a5,4(a5)
    80203918:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    8020391c:	18600613          	li	a2,390
    80203920:	e6040593          	addi	a1,s0,-416
    80203924:	fe843503          	ld	a0,-24(s0)
    80203928:	ffffe097          	auipc	ra,0xffffe
    8020392c:	a60080e7          	jalr	-1440(ra) # 80201388 <copyout2>
    80203930:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    80203932:	60fa                	ld	ra,408(sp)
    80203934:	645a                	ld	s0,400(sp)
    80203936:	611d                	addi	sp,sp,416
    80203938:	8082                	ret

000000008020393a <sys_getppid>:

uint64
sys_getppid(void)
{
    8020393a:	1101                	addi	sp,sp,-32
    8020393c:	ec06                	sd	ra,24(sp)
    8020393e:	e822                	sd	s0,16(sp)
    80203940:	e426                	sd	s1,8(sp)
    80203942:	e04a                	sd	s2,0(sp)
    80203944:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80203946:	ffffe097          	auipc	ra,0xffffe
    8020394a:	288080e7          	jalr	648(ra) # 80201bce <myproc>
    8020394e:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    80203950:	ffffd097          	auipc	ra,0xffffd
    80203954:	d76080e7          	jalr	-650(ra) # 802006c6 <acquire>
  if(p->parent){
    80203958:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    8020395a:	4901                	li	s2,0
  if(p->parent){
    8020395c:	c399                	beqz	a5,80203962 <sys_getppid+0x28>
    ppid = p->parent->pid;
    8020395e:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    80203962:	8526                	mv	a0,s1
    80203964:	ffffd097          	auipc	ra,0xffffd
    80203968:	db6080e7          	jalr	-586(ra) # 8020071a <release>

  return ppid;
}
    8020396c:	854a                	mv	a0,s2
    8020396e:	60e2                	ld	ra,24(sp)
    80203970:	6442                	ld	s0,16(sp)
    80203972:	64a2                	ld	s1,8(sp)
    80203974:	6902                	ld	s2,0(sp)
    80203976:	6105                	addi	sp,sp,32
    80203978:	8082                	ret

000000008020397a <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    8020397a:	1141                	addi	sp,sp,-16
    8020397c:	e406                	sd	ra,8(sp)
    8020397e:	e022                	sd	s0,0(sp)
    80203980:	0800                	addi	s0,sp,16
  yield();
    80203982:	fffff097          	auipc	ra,0xfffff
    80203986:	b1e080e7          	jalr	-1250(ra) # 802024a0 <yield>
  return 0; // 成功让出后返回 0
}
    8020398a:	4501                	li	a0,0
    8020398c:	60a2                	ld	ra,8(sp)
    8020398e:	6402                	ld	s0,0(sp)
    80203990:	0141                	addi	sp,sp,16
    80203992:	8082                	ret

0000000080203994 <sys_clone>:

uint64
sys_clone(void)
{
    80203994:	1101                	addi	sp,sp,-32
    80203996:	ec06                	sd	ra,24(sp)
    80203998:	e822                	sd	s0,16(sp)
    8020399a:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    8020399c:	fe840593          	addi	a1,s0,-24
    802039a0:	4501                	li	a0,0
    802039a2:	00000097          	auipc	ra,0x0
    802039a6:	96c080e7          	jalr	-1684(ra) # 8020330e <argint>
    return -1;
    802039aa:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    802039ac:	02054563          	bltz	a0,802039d6 <sys_clone+0x42>
    802039b0:	fe040593          	addi	a1,s0,-32
    802039b4:	4505                	li	a0,1
    802039b6:	00000097          	auipc	ra,0x0
    802039ba:	9ba080e7          	jalr	-1606(ra) # 80203370 <argaddr>
    return -1;
    802039be:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    802039c0:	00054b63          	bltz	a0,802039d6 <sys_clone+0x42>
  
  return clone(flags, stack);
    802039c4:	fe043583          	ld	a1,-32(s0)
    802039c8:	fe843503          	ld	a0,-24(s0)
    802039cc:	ffffe097          	auipc	ra,0xffffe
    802039d0:	620080e7          	jalr	1568(ra) # 80201fec <clone>
    802039d4:	87aa                	mv	a5,a0
}
    802039d6:	853e                	mv	a0,a5
    802039d8:	60e2                	ld	ra,24(sp)
    802039da:	6442                	ld	s0,16(sp)
    802039dc:	6105                	addi	sp,sp,32
    802039de:	8082                	ret

00000000802039e0 <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    802039e0:	7179                	addi	sp,sp,-48
    802039e2:	f406                	sd	ra,40(sp)
    802039e4:	f022                	sd	s0,32(sp)
    802039e6:	ec26                	sd	s1,24(sp)
    802039e8:	e84a                	sd	s2,16(sp)
    802039ea:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    802039ec:	ffffe097          	auipc	ra,0xffffe
    802039f0:	1e2080e7          	jalr	482(ra) # 80201bce <myproc>
    802039f4:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    802039f6:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    802039fa:	fd840593          	addi	a1,s0,-40
    802039fe:	4501                	li	a0,0
    80203a00:	00000097          	auipc	ra,0x0
    80203a04:	970080e7          	jalr	-1680(ra) # 80203370 <argaddr>
    80203a08:	00054563          	bltz	a0,80203a12 <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    80203a0c:	fd843503          	ld	a0,-40(s0)
    80203a10:	e901                	bnez	a0,80203a20 <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    80203a12:	854a                	mv	a0,s2
    80203a14:	70a2                	ld	ra,40(sp)
    80203a16:	7402                	ld	s0,32(sp)
    80203a18:	64e2                	ld	s1,24(sp)
    80203a1a:	6942                	ld	s2,16(sp)
    80203a1c:	6145                	addi	sp,sp,48
    80203a1e:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    80203a20:	4125053b          	subw	a0,a0,s2
    80203a24:	ffffe097          	auipc	ra,0xffffe
    80203a28:	54c080e7          	jalr	1356(ra) # 80201f70 <growproc>
    80203a2c:	fe0543e3          	bltz	a0,80203a12 <sys_brk+0x32>
  return p->sz;
    80203a30:	0484b903          	ld	s2,72(s1)
    80203a34:	bff9                	j	80203a12 <sys_brk+0x32>

0000000080203a36 <sys_gettimeofday>:
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
    80203a36:	7139                	addi	sp,sp,-64
    80203a38:	fc06                	sd	ra,56(sp)
    80203a3a:	f822                	sd	s0,48(sp)
    80203a3c:	f426                	sd	s1,40(sp)
    80203a3e:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203a40:	fd840593          	addi	a1,s0,-40
    80203a44:	4501                	li	a0,0
    80203a46:	00000097          	auipc	ra,0x0
    80203a4a:	92a080e7          	jalr	-1750(ra) # 80203370 <argaddr>
    80203a4e:	87aa                	mv	a5,a0
    return -1;
    80203a50:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203a52:	0607c563          	bltz	a5,80203abc <sys_gettimeofday+0x86>

  acquire(&tickslock);
    80203a56:	0000b517          	auipc	a0,0xb
    80203a5a:	34253503          	ld	a0,834(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a5e:	ffffd097          	auipc	ra,0xffffd
    80203a62:	c68080e7          	jalr	-920(ra) # 802006c6 <acquire>
  uint t = ticks;
    80203a66:	0000b797          	auipc	a5,0xb
    80203a6a:	3427b783          	ld	a5,834(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203a6e:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203a70:	0000b517          	auipc	a0,0xb
    80203a74:	32853503          	ld	a0,808(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a78:	ffffd097          	auipc	ra,0xffffd
    80203a7c:	ca2080e7          	jalr	-862(ra) # 8020071a <release>

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
    80203a80:	02049793          	slli	a5,s1,0x20
    80203a84:	9381                	srli	a5,a5,0x20
    80203a86:	6705                	lui	a4,0x1
    80203a88:	38870713          	addi	a4,a4,904 # 1388 <_entry-0x801fec78>
    80203a8c:	02e787b3          	mul	a5,a5,a4
  tv.sec = usec / 1000000;
    80203a90:	000f4737          	lui	a4,0xf4
    80203a94:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x8010bdc0>
    80203a98:	02e7d6b3          	divu	a3,a5,a4
    80203a9c:	fcd43423          	sd	a3,-56(s0)
  tv.usec = usec % 1000000;
    80203aa0:	02e7f7b3          	remu	a5,a5,a4
    80203aa4:	fcf43823          	sd	a5,-48(s0)

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    80203aa8:	4641                	li	a2,16
    80203aaa:	fc840593          	addi	a1,s0,-56
    80203aae:	fd843503          	ld	a0,-40(s0)
    80203ab2:	ffffe097          	auipc	ra,0xffffe
    80203ab6:	8d6080e7          	jalr	-1834(ra) # 80201388 <copyout2>
    80203aba:	957d                	srai	a0,a0,0x3f
    return -1;
  return 0;
}
    80203abc:	70e2                	ld	ra,56(sp)
    80203abe:	7442                	ld	s0,48(sp)
    80203ac0:	74a2                	ld	s1,40(sp)
    80203ac2:	6121                	addi	sp,sp,64
    80203ac4:	8082                	ret

0000000080203ac6 <sys_nanosleep>:

uint64
sys_nanosleep(void)
{
    80203ac6:	715d                	addi	sp,sp,-80
    80203ac8:	e486                	sd	ra,72(sp)
    80203aca:	e0a2                	sd	s0,64(sp)
    80203acc:	fc26                	sd	s1,56(sp)
    80203ace:	f84a                	sd	s2,48(sp)
    80203ad0:	f44e                	sd	s3,40(sp)
    80203ad2:	f052                	sd	s4,32(sp)
    80203ad4:	0880                	addi	s0,sp,80
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    80203ad6:	fc840593          	addi	a1,s0,-56
    80203ada:	4501                	li	a0,0
    80203adc:	00000097          	auipc	ra,0x0
    80203ae0:	894080e7          	jalr	-1900(ra) # 80203370 <argaddr>
    return -1;
    80203ae4:	57fd                	li	a5,-1
  if(argaddr(0, &req_addr) < 0)
    80203ae6:	0a054063          	bltz	a0,80203b86 <sys_nanosleep+0xc0>

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203aea:	4641                	li	a2,16
    80203aec:	fc843583          	ld	a1,-56(s0)
    80203af0:	fb840513          	addi	a0,s0,-72
    80203af4:	ffffe097          	auipc	ra,0xffffe
    80203af8:	960080e7          	jalr	-1696(ra) # 80201454 <copyin2>
    return -1;
    80203afc:	57fd                	li	a5,-1
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203afe:	08054463          	bltz	a0,80203b86 <sys_nanosleep+0xc0>

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
    80203b02:	6785                	lui	a5,0x1
    80203b04:	38778713          	addi	a4,a5,903 # 1387 <_entry-0x801fec79>
    80203b08:	fc043903          	ld	s2,-64(s0)
    80203b0c:	993a                	add	s2,s2,a4
    80203b0e:	38878793          	addi	a5,a5,904
    80203b12:	02f95933          	divu	s2,s2,a5
    80203b16:	0c800793          	li	a5,200
    80203b1a:	fb843703          	ld	a4,-72(s0)
    80203b1e:	02e787b3          	mul	a5,a5,a4
    80203b22:	993e                	add	s2,s2,a5
  acquire(&tickslock);
    80203b24:	0000b517          	auipc	a0,0xb
    80203b28:	27453503          	ld	a0,628(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b2c:	ffffd097          	auipc	ra,0xffffd
    80203b30:	b9a080e7          	jalr	-1126(ra) # 802006c6 <acquire>
  uint ticks0 = ticks;
    80203b34:	0000b797          	auipc	a5,0xb
    80203b38:	2747b783          	ld	a5,628(a5) # 8020eda8 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203b3c:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    80203b40:	02090a63          	beqz	s2,80203b74 <sys_nanosleep+0xae>
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203b44:	0000ba17          	auipc	s4,0xb
    80203b48:	254a3a03          	ld	s4,596(s4) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b4c:	84be                	mv	s1,a5
    if(myproc()->killed){
    80203b4e:	ffffe097          	auipc	ra,0xffffe
    80203b52:	080080e7          	jalr	128(ra) # 80201bce <myproc>
    80203b56:	591c                	lw	a5,48(a0)
    80203b58:	e3a1                	bnez	a5,80203b98 <sys_nanosleep+0xd2>
    sleep(&ticks, &tickslock);
    80203b5a:	85d2                	mv	a1,s4
    80203b5c:	8526                	mv	a0,s1
    80203b5e:	fffff097          	auipc	ra,0xfffff
    80203b62:	97e080e7          	jalr	-1666(ra) # 802024dc <sleep>
  while(ticks - ticks0 < wait_ticks){
    80203b66:	409c                	lw	a5,0(s1)
    80203b68:	413787bb          	subw	a5,a5,s3
    80203b6c:	1782                	slli	a5,a5,0x20
    80203b6e:	9381                	srli	a5,a5,0x20
    80203b70:	fd27efe3          	bltu	a5,s2,80203b4e <sys_nanosleep+0x88>
  }
  release(&tickslock);
    80203b74:	0000b517          	auipc	a0,0xb
    80203b78:	22453503          	ld	a0,548(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b7c:	ffffd097          	auipc	ra,0xffffd
    80203b80:	b9e080e7          	jalr	-1122(ra) # 8020071a <release>
  return 0;
    80203b84:	4781                	li	a5,0
}
    80203b86:	853e                	mv	a0,a5
    80203b88:	60a6                	ld	ra,72(sp)
    80203b8a:	6406                	ld	s0,64(sp)
    80203b8c:	74e2                	ld	s1,56(sp)
    80203b8e:	7942                	ld	s2,48(sp)
    80203b90:	79a2                	ld	s3,40(sp)
    80203b92:	7a02                	ld	s4,32(sp)
    80203b94:	6161                	addi	sp,sp,80
    80203b96:	8082                	ret
      release(&tickslock);
    80203b98:	0000b517          	auipc	a0,0xb
    80203b9c:	20053503          	ld	a0,512(a0) # 8020ed98 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203ba0:	ffffd097          	auipc	ra,0xffffd
    80203ba4:	b7a080e7          	jalr	-1158(ra) # 8020071a <release>
      return -1;
    80203ba8:	57fd                	li	a5,-1
    80203baa:	bff1                	j	80203b86 <sys_nanosleep+0xc0>

0000000080203bac <sys_mmap>:

uint64
sys_mmap(void)
{
    80203bac:	715d                	addi	sp,sp,-80
    80203bae:	e486                	sd	ra,72(sp)
    80203bb0:	e0a2                	sd	s0,64(sp)
    80203bb2:	fc26                	sd	s1,56(sp)
    80203bb4:	f84a                	sd	s2,48(sp)
    80203bb6:	f44e                	sd	s3,40(sp)
    80203bb8:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203bba:	ffffe097          	auipc	ra,0xffffe
    80203bbe:	014080e7          	jalr	20(ra) # 80201bce <myproc>
    80203bc2:	89aa                	mv	s3,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203bc4:	fc840593          	addi	a1,s0,-56
    80203bc8:	4501                	li	a0,0
    80203bca:	fffff097          	auipc	ra,0xfffff
    80203bce:	7a6080e7          	jalr	1958(ra) # 80203370 <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203bd2:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203bd4:	12054063          	bltz	a0,80203cf4 <sys_mmap+0x148>
    80203bd8:	fc040593          	addi	a1,s0,-64
    80203bdc:	4505                	li	a0,1
    80203bde:	fffff097          	auipc	ra,0xfffff
    80203be2:	792080e7          	jalr	1938(ra) # 80203370 <argaddr>
    80203be6:	10054763          	bltz	a0,80203cf4 <sys_mmap+0x148>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203bea:	fbc40593          	addi	a1,s0,-68
    80203bee:	4509                	li	a0,2
    80203bf0:	fffff097          	auipc	ra,0xfffff
    80203bf4:	71e080e7          	jalr	1822(ra) # 8020330e <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203bf8:	0e054e63          	bltz	a0,80203cf4 <sys_mmap+0x148>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203bfc:	fb840593          	addi	a1,s0,-72
    80203c00:	450d                	li	a0,3
    80203c02:	fffff097          	auipc	ra,0xfffff
    80203c06:	70c080e7          	jalr	1804(ra) # 8020330e <argint>
    80203c0a:	0e054563          	bltz	a0,80203cf4 <sys_mmap+0x148>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c0e:	fb440593          	addi	a1,s0,-76
    80203c12:	4511                	li	a0,4
    80203c14:	fffff097          	auipc	ra,0xfffff
    80203c18:	6fa080e7          	jalr	1786(ra) # 8020330e <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203c1c:	0c054c63          	bltz	a0,80203cf4 <sys_mmap+0x148>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c20:	fb040593          	addi	a1,s0,-80
    80203c24:	4515                	li	a0,5
    80203c26:	fffff097          	auipc	ra,0xfffff
    80203c2a:	6e8080e7          	jalr	1768(ra) # 8020330e <argint>
    80203c2e:	0c054b63          	bltz	a0,80203d04 <sys_mmap+0x158>

  if (len == 0 || offset % PGSIZE != 0)
    80203c32:	fc043583          	ld	a1,-64(s0)
    80203c36:	cddd                	beqz	a1,80203cf4 <sys_mmap+0x148>
    return -1;
  if (flags & MAP_FIXED)
    80203c38:	fb842903          	lw	s2,-72(s0)
    80203c3c:	01097913          	andi	s2,s2,16
  if (len == 0 || offset % PGSIZE != 0)
    80203c40:	fb042783          	lw	a5,-80(s0)
    80203c44:	17d2                	slli	a5,a5,0x34
    80203c46:	93d1                	srli	a5,a5,0x34
    80203c48:	00f96933          	or	s2,s2,a5
  if (flags & MAP_FIXED)
    80203c4c:	0a091463          	bnez	s2,80203cf4 <sys_mmap+0x148>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    80203c50:	6785                	lui	a5,0x1
    80203c52:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80203c54:	95be                	add	a1,a1,a5
    80203c56:	77fd                	lui	a5,0xfffff
    80203c58:	8dfd                	and	a1,a1,a5
    80203c5a:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203c5e:	46898793          	addi	a5,s3,1128
    80203c62:	46c1                	li	a3,16
    if (!p->vmas[i].valid) {
    80203c64:	4398                	lw	a4,0(a5)
    80203c66:	cb01                	beqz	a4,80203c76 <sys_mmap+0xca>
  for (int i = 0; i < NVMA; i++) {
    80203c68:	2905                	addiw	s2,s2,1
    80203c6a:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc3030>
    80203c6e:	fed91be3          	bne	s2,a3,80203c64 <sys_mmap+0xb8>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203c72:	54fd                	li	s1,-1
    80203c74:	a041                	j	80203cf4 <sys_mmap+0x148>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203c76:	854e                	mv	a0,s3
    80203c78:	ffffe097          	auipc	ra,0xffffe
    80203c7c:	d0e080e7          	jalr	-754(ra) # 80201986 <mmap_find_addr>
    80203c80:	84aa                	mv	s1,a0
  if (va == 0)
    80203c82:	c159                	beqz	a0,80203d08 <sys_mmap+0x15c>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203c84:	fb842703          	lw	a4,-72(s0)
    80203c88:	02077793          	andi	a5,a4,32
    80203c8c:	e7c1                	bnez	a5,80203d14 <sys_mmap+0x168>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203c8e:	fb442783          	lw	a5,-76(s0)
    80203c92:	0007861b          	sext.w	a2,a5
    80203c96:	06d00693          	li	a3,109
    80203c9a:	06c6e963          	bltu	a3,a2,80203d0c <sys_mmap+0x160>
    80203c9e:	07e9                	addi	a5,a5,26
    80203ca0:	078e                	slli	a5,a5,0x3
    80203ca2:	97ce                	add	a5,a5,s3
    80203ca4:	6788                	ld	a0,8(a5)
    80203ca6:	c52d                	beqz	a0,80203d10 <sys_mmap+0x164>
      return -1;
  }

  v->start = va;
    80203ca8:	00191793          	slli	a5,s2,0x1
    80203cac:	97ca                	add	a5,a5,s2
    80203cae:	0792                	slli	a5,a5,0x4
    80203cb0:	97ce                	add	a5,a5,s3
    80203cb2:	4697b823          	sd	s1,1136(a5)
  v->end   = va + len;
    80203cb6:	fc043683          	ld	a3,-64(s0)
    80203cba:	96a6                	add	a3,a3,s1
    80203cbc:	46d7bc23          	sd	a3,1144(a5)
  v->prot  = prot;
    80203cc0:	fbc42683          	lw	a3,-68(s0)
    80203cc4:	48d7a023          	sw	a3,1152(a5)
  v->flags = flags;
    80203cc8:	48e7a223          	sw	a4,1156(a5)
  v->offset = offset;
    80203ccc:	fb042703          	lw	a4,-80(s0)
    80203cd0:	48e7b823          	sd	a4,1168(a5)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203cd4:	00000097          	auipc	ra,0x0
    80203cd8:	654080e7          	jalr	1620(ra) # 80204328 <filedup>
    80203cdc:	00191793          	slli	a5,s2,0x1
    80203ce0:	01278733          	add	a4,a5,s2
    80203ce4:	0712                	slli	a4,a4,0x4
    80203ce6:	974e                	add	a4,a4,s3
    80203ce8:	48a73423          	sd	a0,1160(a4)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203cec:	87ba                	mv	a5,a4
    80203cee:	4705                	li	a4,1
    80203cf0:	46e7a423          	sw	a4,1128(a5)

  return va;                   // 返回映射的起始地址
}
    80203cf4:	8526                	mv	a0,s1
    80203cf6:	60a6                	ld	ra,72(sp)
    80203cf8:	6406                	ld	s0,64(sp)
    80203cfa:	74e2                	ld	s1,56(sp)
    80203cfc:	7942                	ld	s2,48(sp)
    80203cfe:	79a2                	ld	s3,40(sp)
    80203d00:	6161                	addi	sp,sp,80
    80203d02:	8082                	ret
    return -1;
    80203d04:	54fd                	li	s1,-1
    80203d06:	b7fd                	j	80203cf4 <sys_mmap+0x148>
    return -1;
    80203d08:	54fd                	li	s1,-1
    80203d0a:	b7ed                	j	80203cf4 <sys_mmap+0x148>
      return -1;
    80203d0c:	54fd                	li	s1,-1
    80203d0e:	b7dd                	j	80203cf4 <sys_mmap+0x148>
    80203d10:	54fd                	li	s1,-1
    80203d12:	b7cd                	j	80203cf4 <sys_mmap+0x148>
  v->start = va;
    80203d14:	00191793          	slli	a5,s2,0x1
    80203d18:	97ca                	add	a5,a5,s2
    80203d1a:	0792                	slli	a5,a5,0x4
    80203d1c:	97ce                	add	a5,a5,s3
    80203d1e:	46a7b823          	sd	a0,1136(a5)
  v->end   = va + len;
    80203d22:	fc043683          	ld	a3,-64(s0)
    80203d26:	96aa                	add	a3,a3,a0
    80203d28:	46d7bc23          	sd	a3,1144(a5)
  v->prot  = prot;
    80203d2c:	fbc42683          	lw	a3,-68(s0)
    80203d30:	48d7a023          	sw	a3,1152(a5)
  v->flags = flags;
    80203d34:	48e7a223          	sw	a4,1156(a5)
  v->offset = offset;
    80203d38:	fb042703          	lw	a4,-80(s0)
    80203d3c:	48e7b823          	sd	a4,1168(a5)
    80203d40:	4501                	li	a0,0
    80203d42:	bf69                	j	80203cdc <sys_mmap+0x130>

0000000080203d44 <sys_munmap>:

uint64
sys_munmap(void)
{
    80203d44:	7139                	addi	sp,sp,-64
    80203d46:	fc06                	sd	ra,56(sp)
    80203d48:	f822                	sd	s0,48(sp)
    80203d4a:	f426                	sd	s1,40(sp)
    80203d4c:	f04a                	sd	s2,32(sp)
    80203d4e:	ec4e                	sd	s3,24(sp)
    80203d50:	e852                	sd	s4,16(sp)
    80203d52:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203d54:	ffffe097          	auipc	ra,0xffffe
    80203d58:	e7a080e7          	jalr	-390(ra) # 80201bce <myproc>
    80203d5c:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203d5e:	fc840593          	addi	a1,s0,-56
    80203d62:	4501                	li	a0,0
    80203d64:	fffff097          	auipc	ra,0xfffff
    80203d68:	60c080e7          	jalr	1548(ra) # 80203370 <argaddr>
    return -1;
    80203d6c:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203d6e:	0c054963          	bltz	a0,80203e40 <sys_munmap+0xfc>
    80203d72:	fc440593          	addi	a1,s0,-60
    80203d76:	4505                	li	a0,1
    80203d78:	fffff097          	auipc	ra,0xfffff
    80203d7c:	596080e7          	jalr	1430(ra) # 8020330e <argint>
    80203d80:	0c054963          	bltz	a0,80203e52 <sys_munmap+0x10e>

  if (addr % PGSIZE != 0)
    80203d84:	fc843503          	ld	a0,-56(s0)
    80203d88:	03451793          	slli	a5,a0,0x34
    80203d8c:	0347d993          	srli	s3,a5,0x34
    80203d90:	e3f9                	bnez	a5,80203e56 <sys_munmap+0x112>
    return -1;
  len = PGROUNDUP(len);
    80203d92:	fc442783          	lw	a5,-60(s0)
    80203d96:	6685                	lui	a3,0x1
    80203d98:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203d9a:	9ebd                	addw	a3,a3,a5
    80203d9c:	77fd                	lui	a5,0xfffff
    80203d9e:	8efd                	and	a3,a3,a5
    80203da0:	2681                	sext.w	a3,a3
    80203da2:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203da6:	cec9                	beqz	a3,80203e40 <sys_munmap+0xfc>
    80203da8:	46890793          	addi	a5,s2,1128
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203dac:	4481                	li	s1,0
    80203dae:	45c1                	li	a1,16
    80203db0:	a031                	j	80203dbc <sys_munmap+0x78>
    80203db2:	2485                	addiw	s1,s1,1
    80203db4:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc3030>
    80203db8:	08b48363          	beq	s1,a1,80203e3e <sys_munmap+0xfa>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203dbc:	4398                	lw	a4,0(a5)
    80203dbe:	db75                	beqz	a4,80203db2 <sys_munmap+0x6e>
    80203dc0:	6798                	ld	a4,8(a5)
    80203dc2:	fee518e3          	bne	a0,a4,80203db2 <sys_munmap+0x6e>
    80203dc6:	6b90                	ld	a2,16(a5)
    80203dc8:	40e60733          	sub	a4,a2,a4
    80203dcc:	fed713e3          	bne	a4,a3,80203db2 <sys_munmap+0x6e>
    struct vma *v = &p->vmas[i];
    80203dd0:	00149a13          	slli	s4,s1,0x1
    80203dd4:	009a05b3          	add	a1,s4,s1
    80203dd8:	0592                	slli	a1,a1,0x4
    80203dda:	46858593          	addi	a1,a1,1128
      vma_writeback(p, v);    // 写回共享映射
    80203dde:	95ca                	add	a1,a1,s2
    80203de0:	854a                	mv	a0,s2
    80203de2:	ffffe097          	auipc	ra,0xffffe
    80203de6:	a70080e7          	jalr	-1424(ra) # 80201852 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203dea:	9a26                	add	s4,s4,s1
    80203dec:	0a12                	slli	s4,s4,0x4
    80203dee:	9a4a                	add	s4,s4,s2
    80203df0:	484a2683          	lw	a3,1156(s4)
    80203df4:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203df8:	fc442783          	lw	a5,-60(s0)
    80203dfc:	41f7d61b          	sraiw	a2,a5,0x1f
    80203e00:	0146561b          	srliw	a2,a2,0x14
    80203e04:	9e3d                	addw	a2,a2,a5
    80203e06:	8a85                	andi	a3,a3,1
    80203e08:	40c6561b          	sraiw	a2,a2,0xc
    80203e0c:	fc843583          	ld	a1,-56(s0)
    80203e10:	05093503          	ld	a0,80(s2)
    80203e14:	ffffd097          	auipc	ra,0xffffd
    80203e18:	00e080e7          	jalr	14(ra) # 80200e22 <vmunmap>

      if (v->vm_file) {
    80203e1c:	488a3503          	ld	a0,1160(s4)
    80203e20:	c519                	beqz	a0,80203e2e <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203e22:	00000097          	auipc	ra,0x0
    80203e26:	558080e7          	jalr	1368(ra) # 8020437a <fileclose>
        v->vm_file = 0;
    80203e2a:	480a3423          	sd	zero,1160(s4)
      }
      v->valid = 0;
    80203e2e:	00149793          	slli	a5,s1,0x1
    80203e32:	97a6                	add	a5,a5,s1
    80203e34:	0792                	slli	a5,a5,0x4
    80203e36:	993e                	add	s2,s2,a5
    80203e38:	46092423          	sw	zero,1128(s2)
      return 0;
    80203e3c:	a011                	j	80203e40 <sys_munmap+0xfc>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203e3e:	59fd                	li	s3,-1
}
    80203e40:	854e                	mv	a0,s3
    80203e42:	70e2                	ld	ra,56(sp)
    80203e44:	7442                	ld	s0,48(sp)
    80203e46:	74a2                	ld	s1,40(sp)
    80203e48:	7902                	ld	s2,32(sp)
    80203e4a:	69e2                	ld	s3,24(sp)
    80203e4c:	6a42                	ld	s4,16(sp)
    80203e4e:	6121                	addi	sp,sp,64
    80203e50:	8082                	ret
    return -1;
    80203e52:	59fd                	li	s3,-1
    80203e54:	b7f5                	j	80203e40 <sys_munmap+0xfc>
    return -1;
    80203e56:	59fd                	li	s3,-1
    80203e58:	b7e5                	j	80203e40 <sys_munmap+0xfc>

0000000080203e5a <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203e5a:	7139                	addi	sp,sp,-64
    80203e5c:	fc06                	sd	ra,56(sp)
    80203e5e:	f822                	sd	s0,48(sp)
    80203e60:	f426                	sd	s1,40(sp)
    80203e62:	f04a                	sd	s2,32(sp)
    80203e64:	ec4e                	sd	s3,24(sp)
    80203e66:	e852                	sd	s4,16(sp)
    80203e68:	e456                	sd	s5,8(sp)
    80203e6a:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203e6c:	00007597          	auipc	a1,0x7
    80203e70:	f0c58593          	addi	a1,a1,-244 # 8020ad78 <digits+0x9f8>
    80203e74:	0002a517          	auipc	a0,0x2a
    80203e78:	55c50513          	addi	a0,a0,1372 # 8022e3d0 <bcache>
    80203e7c:	ffffd097          	auipc	ra,0xffffd
    80203e80:	806080e7          	jalr	-2042(ra) # 80200682 <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203e84:	0002e797          	auipc	a5,0x2e
    80203e88:	54c78793          	addi	a5,a5,1356 # 802323d0 <bcache+0x4000>
    80203e8c:	0002f717          	auipc	a4,0x2f
    80203e90:	bac70713          	addi	a4,a4,-1108 # 80232a38 <bcache+0x4668>
    80203e94:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203e98:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203e9c:	0002a497          	auipc	s1,0x2a
    80203ea0:	54c48493          	addi	s1,s1,1356 # 8022e3e8 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203ea4:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203ea6:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203ea8:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203eaa:	00007a97          	auipc	s5,0x7
    80203eae:	ed6a8a93          	addi	s5,s5,-298 # 8020ad80 <digits+0xa00>
    b->refcnt = 0;
    80203eb2:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203eb6:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203eba:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203ebe:	6b893783          	ld	a5,1720(s2)
    80203ec2:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203ec4:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203ec8:	85d6                	mv	a1,s5
    80203eca:	01048513          	addi	a0,s1,16
    80203ece:	00000097          	auipc	ra,0x0
    80203ed2:	26e080e7          	jalr	622(ra) # 8020413c <initsleeplock>
    bcache.head.next->prev = b;
    80203ed6:	6b893783          	ld	a5,1720(s2)
    80203eda:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203edc:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203ee0:	25848493          	addi	s1,s1,600
    80203ee4:	fd3497e3          	bne	s1,s3,80203eb2 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203ee8:	70e2                	ld	ra,56(sp)
    80203eea:	7442                	ld	s0,48(sp)
    80203eec:	74a2                	ld	s1,40(sp)
    80203eee:	7902                	ld	s2,32(sp)
    80203ef0:	69e2                	ld	s3,24(sp)
    80203ef2:	6a42                	ld	s4,16(sp)
    80203ef4:	6aa2                	ld	s5,8(sp)
    80203ef6:	6121                	addi	sp,sp,64
    80203ef8:	8082                	ret

0000000080203efa <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203efa:	7179                	addi	sp,sp,-48
    80203efc:	f406                	sd	ra,40(sp)
    80203efe:	f022                	sd	s0,32(sp)
    80203f00:	ec26                	sd	s1,24(sp)
    80203f02:	e84a                	sd	s2,16(sp)
    80203f04:	e44e                	sd	s3,8(sp)
    80203f06:	1800                	addi	s0,sp,48
    80203f08:	892a                	mv	s2,a0
    80203f0a:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203f0c:	0002a517          	auipc	a0,0x2a
    80203f10:	4c450513          	addi	a0,a0,1220 # 8022e3d0 <bcache>
    80203f14:	ffffc097          	auipc	ra,0xffffc
    80203f18:	7b2080e7          	jalr	1970(ra) # 802006c6 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203f1c:	0002f497          	auipc	s1,0x2f
    80203f20:	b6c4b483          	ld	s1,-1172(s1) # 80232a88 <bcache+0x46b8>
    80203f24:	0002f797          	auipc	a5,0x2f
    80203f28:	b1478793          	addi	a5,a5,-1260 # 80232a38 <bcache+0x4668>
    80203f2c:	02f48f63          	beq	s1,a5,80203f6a <bread+0x70>
    80203f30:	873e                	mv	a4,a5
    80203f32:	a021                	j	80203f3a <bread+0x40>
    80203f34:	68a4                	ld	s1,80(s1)
    80203f36:	02e48a63          	beq	s1,a4,80203f6a <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80203f3a:	449c                	lw	a5,8(s1)
    80203f3c:	ff279ce3          	bne	a5,s2,80203f34 <bread+0x3a>
    80203f40:	44dc                	lw	a5,12(s1)
    80203f42:	ff3799e3          	bne	a5,s3,80203f34 <bread+0x3a>
      b->refcnt++;
    80203f46:	40bc                	lw	a5,64(s1)
    80203f48:	2785                	addiw	a5,a5,1
    80203f4a:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203f4c:	0002a517          	auipc	a0,0x2a
    80203f50:	48450513          	addi	a0,a0,1156 # 8022e3d0 <bcache>
    80203f54:	ffffc097          	auipc	ra,0xffffc
    80203f58:	7c6080e7          	jalr	1990(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203f5c:	01048513          	addi	a0,s1,16
    80203f60:	00000097          	auipc	ra,0x0
    80203f64:	216080e7          	jalr	534(ra) # 80204176 <acquiresleep>
      return b;
    80203f68:	a8b9                	j	80203fc6 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203f6a:	0002f497          	auipc	s1,0x2f
    80203f6e:	b164b483          	ld	s1,-1258(s1) # 80232a80 <bcache+0x46b0>
    80203f72:	0002f797          	auipc	a5,0x2f
    80203f76:	ac678793          	addi	a5,a5,-1338 # 80232a38 <bcache+0x4668>
    80203f7a:	00f48863          	beq	s1,a5,80203f8a <bread+0x90>
    80203f7e:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203f80:	40bc                	lw	a5,64(s1)
    80203f82:	cf81                	beqz	a5,80203f9a <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203f84:	64a4                	ld	s1,72(s1)
    80203f86:	fee49de3          	bne	s1,a4,80203f80 <bread+0x86>
  panic("bget: no buffers");
    80203f8a:	00007517          	auipc	a0,0x7
    80203f8e:	dfe50513          	addi	a0,a0,-514 # 8020ad88 <digits+0xa08>
    80203f92:	ffffc097          	auipc	ra,0xffffc
    80203f96:	1b2080e7          	jalr	434(ra) # 80200144 <panic>
      b->dev = dev;
    80203f9a:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203f9e:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203fa2:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203fa6:	4785                	li	a5,1
    80203fa8:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203faa:	0002a517          	auipc	a0,0x2a
    80203fae:	42650513          	addi	a0,a0,1062 # 8022e3d0 <bcache>
    80203fb2:	ffffc097          	auipc	ra,0xffffc
    80203fb6:	768080e7          	jalr	1896(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203fba:	01048513          	addi	a0,s1,16
    80203fbe:	00000097          	auipc	ra,0x0
    80203fc2:	1b8080e7          	jalr	440(ra) # 80204176 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203fc6:	409c                	lw	a5,0(s1)
    80203fc8:	cb89                	beqz	a5,80203fda <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203fca:	8526                	mv	a0,s1
    80203fcc:	70a2                	ld	ra,40(sp)
    80203fce:	7402                	ld	s0,32(sp)
    80203fd0:	64e2                	ld	s1,24(sp)
    80203fd2:	6942                	ld	s2,16(sp)
    80203fd4:	69a2                	ld	s3,8(sp)
    80203fd6:	6145                	addi	sp,sp,48
    80203fd8:	8082                	ret
    disk_read(b);
    80203fda:	8526                	mv	a0,s1
    80203fdc:	00002097          	auipc	ra,0x2
    80203fe0:	4f6080e7          	jalr	1270(ra) # 802064d2 <disk_read>
    b->valid = 1;
    80203fe4:	4785                	li	a5,1
    80203fe6:	c09c                	sw	a5,0(s1)
  return b;
    80203fe8:	b7cd                	j	80203fca <bread+0xd0>

0000000080203fea <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80203fea:	1101                	addi	sp,sp,-32
    80203fec:	ec06                	sd	ra,24(sp)
    80203fee:	e822                	sd	s0,16(sp)
    80203ff0:	e426                	sd	s1,8(sp)
    80203ff2:	1000                	addi	s0,sp,32
    80203ff4:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203ff6:	0541                	addi	a0,a0,16
    80203ff8:	00000097          	auipc	ra,0x0
    80203ffc:	218080e7          	jalr	536(ra) # 80204210 <holdingsleep>
    80204000:	c919                	beqz	a0,80204016 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80204002:	8526                	mv	a0,s1
    80204004:	00002097          	auipc	ra,0x2
    80204008:	4e8080e7          	jalr	1256(ra) # 802064ec <disk_write>
}
    8020400c:	60e2                	ld	ra,24(sp)
    8020400e:	6442                	ld	s0,16(sp)
    80204010:	64a2                	ld	s1,8(sp)
    80204012:	6105                	addi	sp,sp,32
    80204014:	8082                	ret
    panic("bwrite");
    80204016:	00007517          	auipc	a0,0x7
    8020401a:	d8a50513          	addi	a0,a0,-630 # 8020ada0 <digits+0xa20>
    8020401e:	ffffc097          	auipc	ra,0xffffc
    80204022:	126080e7          	jalr	294(ra) # 80200144 <panic>

0000000080204026 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80204026:	1101                	addi	sp,sp,-32
    80204028:	ec06                	sd	ra,24(sp)
    8020402a:	e822                	sd	s0,16(sp)
    8020402c:	e426                	sd	s1,8(sp)
    8020402e:	e04a                	sd	s2,0(sp)
    80204030:	1000                	addi	s0,sp,32
    80204032:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80204034:	01050913          	addi	s2,a0,16
    80204038:	854a                	mv	a0,s2
    8020403a:	00000097          	auipc	ra,0x0
    8020403e:	1d6080e7          	jalr	470(ra) # 80204210 <holdingsleep>
    80204042:	c92d                	beqz	a0,802040b4 <brelse+0x8e>
    panic("brelse");

  releasesleep(&b->lock);
    80204044:	854a                	mv	a0,s2
    80204046:	00000097          	auipc	ra,0x0
    8020404a:	186080e7          	jalr	390(ra) # 802041cc <releasesleep>

  acquire(&bcache.lock);
    8020404e:	0002a517          	auipc	a0,0x2a
    80204052:	38250513          	addi	a0,a0,898 # 8022e3d0 <bcache>
    80204056:	ffffc097          	auipc	ra,0xffffc
    8020405a:	670080e7          	jalr	1648(ra) # 802006c6 <acquire>
  b->refcnt--;
    8020405e:	40bc                	lw	a5,64(s1)
    80204060:	37fd                	addiw	a5,a5,-1
    80204062:	0007871b          	sext.w	a4,a5
    80204066:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80204068:	eb05                	bnez	a4,80204098 <brelse+0x72>
    // no one is waiting for it.
    b->next->prev = b->prev;
    8020406a:	68bc                	ld	a5,80(s1)
    8020406c:	64b8                	ld	a4,72(s1)
    8020406e:	e7b8                	sd	a4,72(a5)
    b->prev->next = b->next;
    80204070:	64bc                	ld	a5,72(s1)
    80204072:	68b8                	ld	a4,80(s1)
    80204074:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80204076:	0002e797          	auipc	a5,0x2e
    8020407a:	35a78793          	addi	a5,a5,858 # 802323d0 <bcache+0x4000>
    8020407e:	6b87b703          	ld	a4,1720(a5)
    80204082:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80204084:	0002f717          	auipc	a4,0x2f
    80204088:	9b470713          	addi	a4,a4,-1612 # 80232a38 <bcache+0x4668>
    8020408c:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8020408e:	6b87b703          	ld	a4,1720(a5)
    80204092:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80204094:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80204098:	0002a517          	auipc	a0,0x2a
    8020409c:	33850513          	addi	a0,a0,824 # 8022e3d0 <bcache>
    802040a0:	ffffc097          	auipc	ra,0xffffc
    802040a4:	67a080e7          	jalr	1658(ra) # 8020071a <release>
}
    802040a8:	60e2                	ld	ra,24(sp)
    802040aa:	6442                	ld	s0,16(sp)
    802040ac:	64a2                	ld	s1,8(sp)
    802040ae:	6902                	ld	s2,0(sp)
    802040b0:	6105                	addi	sp,sp,32
    802040b2:	8082                	ret
    panic("brelse");
    802040b4:	00007517          	auipc	a0,0x7
    802040b8:	cf450513          	addi	a0,a0,-780 # 8020ada8 <digits+0xa28>
    802040bc:	ffffc097          	auipc	ra,0xffffc
    802040c0:	088080e7          	jalr	136(ra) # 80200144 <panic>

00000000802040c4 <bpin>:

void
bpin(struct buf *b) {
    802040c4:	1101                	addi	sp,sp,-32
    802040c6:	ec06                	sd	ra,24(sp)
    802040c8:	e822                	sd	s0,16(sp)
    802040ca:	e426                	sd	s1,8(sp)
    802040cc:	1000                	addi	s0,sp,32
    802040ce:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802040d0:	0002a517          	auipc	a0,0x2a
    802040d4:	30050513          	addi	a0,a0,768 # 8022e3d0 <bcache>
    802040d8:	ffffc097          	auipc	ra,0xffffc
    802040dc:	5ee080e7          	jalr	1518(ra) # 802006c6 <acquire>
  b->refcnt++;
    802040e0:	40bc                	lw	a5,64(s1)
    802040e2:	2785                	addiw	a5,a5,1
    802040e4:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802040e6:	0002a517          	auipc	a0,0x2a
    802040ea:	2ea50513          	addi	a0,a0,746 # 8022e3d0 <bcache>
    802040ee:	ffffc097          	auipc	ra,0xffffc
    802040f2:	62c080e7          	jalr	1580(ra) # 8020071a <release>
}
    802040f6:	60e2                	ld	ra,24(sp)
    802040f8:	6442                	ld	s0,16(sp)
    802040fa:	64a2                	ld	s1,8(sp)
    802040fc:	6105                	addi	sp,sp,32
    802040fe:	8082                	ret

0000000080204100 <bunpin>:

void
bunpin(struct buf *b) {
    80204100:	1101                	addi	sp,sp,-32
    80204102:	ec06                	sd	ra,24(sp)
    80204104:	e822                	sd	s0,16(sp)
    80204106:	e426                	sd	s1,8(sp)
    80204108:	1000                	addi	s0,sp,32
    8020410a:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020410c:	0002a517          	auipc	a0,0x2a
    80204110:	2c450513          	addi	a0,a0,708 # 8022e3d0 <bcache>
    80204114:	ffffc097          	auipc	ra,0xffffc
    80204118:	5b2080e7          	jalr	1458(ra) # 802006c6 <acquire>
  b->refcnt--;
    8020411c:	40bc                	lw	a5,64(s1)
    8020411e:	37fd                	addiw	a5,a5,-1
    80204120:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80204122:	0002a517          	auipc	a0,0x2a
    80204126:	2ae50513          	addi	a0,a0,686 # 8022e3d0 <bcache>
    8020412a:	ffffc097          	auipc	ra,0xffffc
    8020412e:	5f0080e7          	jalr	1520(ra) # 8020071a <release>
}
    80204132:	60e2                	ld	ra,24(sp)
    80204134:	6442                	ld	s0,16(sp)
    80204136:	64a2                	ld	s1,8(sp)
    80204138:	6105                	addi	sp,sp,32
    8020413a:	8082                	ret

000000008020413c <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    8020413c:	1101                	addi	sp,sp,-32
    8020413e:	ec06                	sd	ra,24(sp)
    80204140:	e822                	sd	s0,16(sp)
    80204142:	e426                	sd	s1,8(sp)
    80204144:	e04a                	sd	s2,0(sp)
    80204146:	1000                	addi	s0,sp,32
    80204148:	84aa                	mv	s1,a0
    8020414a:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    8020414c:	00007597          	auipc	a1,0x7
    80204150:	c6458593          	addi	a1,a1,-924 # 8020adb0 <digits+0xa30>
    80204154:	0521                	addi	a0,a0,8
    80204156:	ffffc097          	auipc	ra,0xffffc
    8020415a:	52c080e7          	jalr	1324(ra) # 80200682 <initlock>
  lk->name = name;
    8020415e:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80204162:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80204166:	0204a423          	sw	zero,40(s1)
}
    8020416a:	60e2                	ld	ra,24(sp)
    8020416c:	6442                	ld	s0,16(sp)
    8020416e:	64a2                	ld	s1,8(sp)
    80204170:	6902                	ld	s2,0(sp)
    80204172:	6105                	addi	sp,sp,32
    80204174:	8082                	ret

0000000080204176 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80204176:	1101                	addi	sp,sp,-32
    80204178:	ec06                	sd	ra,24(sp)
    8020417a:	e822                	sd	s0,16(sp)
    8020417c:	e426                	sd	s1,8(sp)
    8020417e:	e04a                	sd	s2,0(sp)
    80204180:	1000                	addi	s0,sp,32
    80204182:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80204184:	00850913          	addi	s2,a0,8
    80204188:	854a                	mv	a0,s2
    8020418a:	ffffc097          	auipc	ra,0xffffc
    8020418e:	53c080e7          	jalr	1340(ra) # 802006c6 <acquire>
  while (lk->locked) {
    80204192:	409c                	lw	a5,0(s1)
    80204194:	cb89                	beqz	a5,802041a6 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80204196:	85ca                	mv	a1,s2
    80204198:	8526                	mv	a0,s1
    8020419a:	ffffe097          	auipc	ra,0xffffe
    8020419e:	342080e7          	jalr	834(ra) # 802024dc <sleep>
  while (lk->locked) {
    802041a2:	409c                	lw	a5,0(s1)
    802041a4:	fbed                	bnez	a5,80204196 <acquiresleep+0x20>
  }
  lk->locked = 1;
    802041a6:	4785                	li	a5,1
    802041a8:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    802041aa:	ffffe097          	auipc	ra,0xffffe
    802041ae:	a24080e7          	jalr	-1500(ra) # 80201bce <myproc>
    802041b2:	5d1c                	lw	a5,56(a0)
    802041b4:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    802041b6:	854a                	mv	a0,s2
    802041b8:	ffffc097          	auipc	ra,0xffffc
    802041bc:	562080e7          	jalr	1378(ra) # 8020071a <release>
}
    802041c0:	60e2                	ld	ra,24(sp)
    802041c2:	6442                	ld	s0,16(sp)
    802041c4:	64a2                	ld	s1,8(sp)
    802041c6:	6902                	ld	s2,0(sp)
    802041c8:	6105                	addi	sp,sp,32
    802041ca:	8082                	ret

00000000802041cc <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    802041cc:	1101                	addi	sp,sp,-32
    802041ce:	ec06                	sd	ra,24(sp)
    802041d0:	e822                	sd	s0,16(sp)
    802041d2:	e426                	sd	s1,8(sp)
    802041d4:	e04a                	sd	s2,0(sp)
    802041d6:	1000                	addi	s0,sp,32
    802041d8:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802041da:	00850913          	addi	s2,a0,8
    802041de:	854a                	mv	a0,s2
    802041e0:	ffffc097          	auipc	ra,0xffffc
    802041e4:	4e6080e7          	jalr	1254(ra) # 802006c6 <acquire>
  lk->locked = 0;
    802041e8:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802041ec:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802041f0:	8526                	mv	a0,s1
    802041f2:	ffffe097          	auipc	ra,0xffffe
    802041f6:	466080e7          	jalr	1126(ra) # 80202658 <wakeup>
  release(&lk->lk);
    802041fa:	854a                	mv	a0,s2
    802041fc:	ffffc097          	auipc	ra,0xffffc
    80204200:	51e080e7          	jalr	1310(ra) # 8020071a <release>
}
    80204204:	60e2                	ld	ra,24(sp)
    80204206:	6442                	ld	s0,16(sp)
    80204208:	64a2                	ld	s1,8(sp)
    8020420a:	6902                	ld	s2,0(sp)
    8020420c:	6105                	addi	sp,sp,32
    8020420e:	8082                	ret

0000000080204210 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80204210:	7179                	addi	sp,sp,-48
    80204212:	f406                	sd	ra,40(sp)
    80204214:	f022                	sd	s0,32(sp)
    80204216:	ec26                	sd	s1,24(sp)
    80204218:	e84a                	sd	s2,16(sp)
    8020421a:	e44e                	sd	s3,8(sp)
    8020421c:	1800                	addi	s0,sp,48
    8020421e:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80204220:	00850913          	addi	s2,a0,8
    80204224:	854a                	mv	a0,s2
    80204226:	ffffc097          	auipc	ra,0xffffc
    8020422a:	4a0080e7          	jalr	1184(ra) # 802006c6 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    8020422e:	409c                	lw	a5,0(s1)
    80204230:	ef99                	bnez	a5,8020424e <holdingsleep+0x3e>
    80204232:	4481                	li	s1,0
  release(&lk->lk);
    80204234:	854a                	mv	a0,s2
    80204236:	ffffc097          	auipc	ra,0xffffc
    8020423a:	4e4080e7          	jalr	1252(ra) # 8020071a <release>
  return r;
}
    8020423e:	8526                	mv	a0,s1
    80204240:	70a2                	ld	ra,40(sp)
    80204242:	7402                	ld	s0,32(sp)
    80204244:	64e2                	ld	s1,24(sp)
    80204246:	6942                	ld	s2,16(sp)
    80204248:	69a2                	ld	s3,8(sp)
    8020424a:	6145                	addi	sp,sp,48
    8020424c:	8082                	ret
  r = lk->locked && (lk->pid == myproc()->pid);
    8020424e:	0284a983          	lw	s3,40(s1)
    80204252:	ffffe097          	auipc	ra,0xffffe
    80204256:	97c080e7          	jalr	-1668(ra) # 80201bce <myproc>
    8020425a:	5d04                	lw	s1,56(a0)
    8020425c:	413484b3          	sub	s1,s1,s3
    80204260:	0014b493          	seqz	s1,s1
    80204264:	bfc1                	j	80204234 <holdingsleep+0x24>

0000000080204266 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80204266:	1101                	addi	sp,sp,-32
    80204268:	ec06                	sd	ra,24(sp)
    8020426a:	e822                	sd	s0,16(sp)
    8020426c:	e426                	sd	s1,8(sp)
    8020426e:	e04a                	sd	s2,0(sp)
    80204270:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80204272:	00007597          	auipc	a1,0x7
    80204276:	b4e58593          	addi	a1,a1,-1202 # 8020adc0 <digits+0xa40>
    8020427a:	0002f517          	auipc	a0,0x2f
    8020427e:	ab650513          	addi	a0,a0,-1354 # 80232d30 <ftable>
    80204282:	ffffc097          	auipc	ra,0xffffc
    80204286:	400080e7          	jalr	1024(ra) # 80200682 <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020428a:	0002f497          	auipc	s1,0x2f
    8020428e:	abe48493          	addi	s1,s1,-1346 # 80232d48 <ftable+0x18>
    80204292:	00030917          	auipc	s2,0x30
    80204296:	a5690913          	addi	s2,s2,-1450 # 80233ce8 <tickslock>
    memset(f, 0, sizeof(struct file));
    8020429a:	02800613          	li	a2,40
    8020429e:	4581                	li	a1,0
    802042a0:	8526                	mv	a0,s1
    802042a2:	ffffc097          	auipc	ra,0xffffc
    802042a6:	4c0080e7          	jalr	1216(ra) # 80200762 <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042aa:	02848493          	addi	s1,s1,40
    802042ae:	ff2496e3          	bne	s1,s2,8020429a <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    802042b2:	60e2                	ld	ra,24(sp)
    802042b4:	6442                	ld	s0,16(sp)
    802042b6:	64a2                	ld	s1,8(sp)
    802042b8:	6902                	ld	s2,0(sp)
    802042ba:	6105                	addi	sp,sp,32
    802042bc:	8082                	ret

00000000802042be <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    802042be:	1101                	addi	sp,sp,-32
    802042c0:	ec06                	sd	ra,24(sp)
    802042c2:	e822                	sd	s0,16(sp)
    802042c4:	e426                	sd	s1,8(sp)
    802042c6:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    802042c8:	0002f517          	auipc	a0,0x2f
    802042cc:	a6850513          	addi	a0,a0,-1432 # 80232d30 <ftable>
    802042d0:	ffffc097          	auipc	ra,0xffffc
    802042d4:	3f6080e7          	jalr	1014(ra) # 802006c6 <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042d8:	0002f497          	auipc	s1,0x2f
    802042dc:	a7048493          	addi	s1,s1,-1424 # 80232d48 <ftable+0x18>
    802042e0:	00030717          	auipc	a4,0x30
    802042e4:	a0870713          	addi	a4,a4,-1528 # 80233ce8 <tickslock>
    if(f->ref == 0){
    802042e8:	40dc                	lw	a5,4(s1)
    802042ea:	cf99                	beqz	a5,80204308 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042ec:	02848493          	addi	s1,s1,40
    802042f0:	fee49ce3          	bne	s1,a4,802042e8 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802042f4:	0002f517          	auipc	a0,0x2f
    802042f8:	a3c50513          	addi	a0,a0,-1476 # 80232d30 <ftable>
    802042fc:	ffffc097          	auipc	ra,0xffffc
    80204300:	41e080e7          	jalr	1054(ra) # 8020071a <release>
  return NULL;
    80204304:	4481                	li	s1,0
    80204306:	a819                	j	8020431c <filealloc+0x5e>
      f->ref = 1;
    80204308:	4785                	li	a5,1
    8020430a:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    8020430c:	0002f517          	auipc	a0,0x2f
    80204310:	a2450513          	addi	a0,a0,-1500 # 80232d30 <ftable>
    80204314:	ffffc097          	auipc	ra,0xffffc
    80204318:	406080e7          	jalr	1030(ra) # 8020071a <release>
}
    8020431c:	8526                	mv	a0,s1
    8020431e:	60e2                	ld	ra,24(sp)
    80204320:	6442                	ld	s0,16(sp)
    80204322:	64a2                	ld	s1,8(sp)
    80204324:	6105                	addi	sp,sp,32
    80204326:	8082                	ret

0000000080204328 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80204328:	1101                	addi	sp,sp,-32
    8020432a:	ec06                	sd	ra,24(sp)
    8020432c:	e822                	sd	s0,16(sp)
    8020432e:	e426                	sd	s1,8(sp)
    80204330:	1000                	addi	s0,sp,32
    80204332:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80204334:	0002f517          	auipc	a0,0x2f
    80204338:	9fc50513          	addi	a0,a0,-1540 # 80232d30 <ftable>
    8020433c:	ffffc097          	auipc	ra,0xffffc
    80204340:	38a080e7          	jalr	906(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    80204344:	40dc                	lw	a5,4(s1)
    80204346:	02f05263          	blez	a5,8020436a <filedup+0x42>
    panic("filedup");
  f->ref++;
    8020434a:	2785                	addiw	a5,a5,1
    8020434c:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    8020434e:	0002f517          	auipc	a0,0x2f
    80204352:	9e250513          	addi	a0,a0,-1566 # 80232d30 <ftable>
    80204356:	ffffc097          	auipc	ra,0xffffc
    8020435a:	3c4080e7          	jalr	964(ra) # 8020071a <release>
  return f;
}
    8020435e:	8526                	mv	a0,s1
    80204360:	60e2                	ld	ra,24(sp)
    80204362:	6442                	ld	s0,16(sp)
    80204364:	64a2                	ld	s1,8(sp)
    80204366:	6105                	addi	sp,sp,32
    80204368:	8082                	ret
    panic("filedup");
    8020436a:	00007517          	auipc	a0,0x7
    8020436e:	a5e50513          	addi	a0,a0,-1442 # 8020adc8 <digits+0xa48>
    80204372:	ffffc097          	auipc	ra,0xffffc
    80204376:	dd2080e7          	jalr	-558(ra) # 80200144 <panic>

000000008020437a <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    8020437a:	7139                	addi	sp,sp,-64
    8020437c:	fc06                	sd	ra,56(sp)
    8020437e:	f822                	sd	s0,48(sp)
    80204380:	f426                	sd	s1,40(sp)
    80204382:	f04a                	sd	s2,32(sp)
    80204384:	ec4e                	sd	s3,24(sp)
    80204386:	e852                	sd	s4,16(sp)
    80204388:	e456                	sd	s5,8(sp)
    8020438a:	0080                	addi	s0,sp,64
    8020438c:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    8020438e:	0002f517          	auipc	a0,0x2f
    80204392:	9a250513          	addi	a0,a0,-1630 # 80232d30 <ftable>
    80204396:	ffffc097          	auipc	ra,0xffffc
    8020439a:	330080e7          	jalr	816(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    8020439e:	40dc                	lw	a5,4(s1)
    802043a0:	04f05863          	blez	a5,802043f0 <fileclose+0x76>
    panic("fileclose");
  if(--f->ref > 0){
    802043a4:	37fd                	addiw	a5,a5,-1
    802043a6:	0007871b          	sext.w	a4,a5
    802043aa:	c0dc                	sw	a5,4(s1)
    802043ac:	04e04a63          	bgtz	a4,80204400 <fileclose+0x86>
    release(&ftable.lock);
    return;
  }
  ff = *f;
    802043b0:	0004a903          	lw	s2,0(s1)
    802043b4:	0094ca03          	lbu	s4,9(s1)
    802043b8:	0104b983          	ld	s3,16(s1)
    802043bc:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    802043c0:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    802043c4:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    802043c8:	0002f517          	auipc	a0,0x2f
    802043cc:	96850513          	addi	a0,a0,-1688 # 80232d30 <ftable>
    802043d0:	ffffc097          	auipc	ra,0xffffc
    802043d4:	34a080e7          	jalr	842(ra) # 8020071a <release>

  if(ff.type == FD_PIPE){
    802043d8:	4785                	li	a5,1
    802043da:	04f90463          	beq	s2,a5,80204422 <fileclose+0xa8>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    802043de:	4789                	li	a5,2
    802043e0:	02f91863          	bne	s2,a5,80204410 <fileclose+0x96>
    eput(ff.ep);
    802043e4:	8556                	mv	a0,s5
    802043e6:	00003097          	auipc	ra,0x3
    802043ea:	30c080e7          	jalr	780(ra) # 802076f2 <eput>
    802043ee:	a00d                	j	80204410 <fileclose+0x96>
    panic("fileclose");
    802043f0:	00007517          	auipc	a0,0x7
    802043f4:	9e050513          	addi	a0,a0,-1568 # 8020add0 <digits+0xa50>
    802043f8:	ffffc097          	auipc	ra,0xffffc
    802043fc:	d4c080e7          	jalr	-692(ra) # 80200144 <panic>
    release(&ftable.lock);
    80204400:	0002f517          	auipc	a0,0x2f
    80204404:	93050513          	addi	a0,a0,-1744 # 80232d30 <ftable>
    80204408:	ffffc097          	auipc	ra,0xffffc
    8020440c:	312080e7          	jalr	786(ra) # 8020071a <release>
  } else if (ff.type == FD_DEVICE) {

  }
}
    80204410:	70e2                	ld	ra,56(sp)
    80204412:	7442                	ld	s0,48(sp)
    80204414:	74a2                	ld	s1,40(sp)
    80204416:	7902                	ld	s2,32(sp)
    80204418:	69e2                	ld	s3,24(sp)
    8020441a:	6a42                	ld	s4,16(sp)
    8020441c:	6aa2                	ld	s5,8(sp)
    8020441e:	6121                	addi	sp,sp,64
    80204420:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80204422:	85d2                	mv	a1,s4
    80204424:	854e                	mv	a0,s3
    80204426:	00000097          	auipc	ra,0x0
    8020442a:	3bc080e7          	jalr	956(ra) # 802047e2 <pipeclose>
    8020442e:	b7cd                	j	80204410 <fileclose+0x96>

0000000080204430 <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    80204430:	4118                	lw	a4,0(a0)
    80204432:	4789                	li	a5,2
    80204434:	04f71e63          	bne	a4,a5,80204490 <filestat+0x60>
{
    80204438:	7171                	addi	sp,sp,-176
    8020443a:	f506                	sd	ra,168(sp)
    8020443c:	f122                	sd	s0,160(sp)
    8020443e:	ed26                	sd	s1,152(sp)
    80204440:	e94a                	sd	s2,144(sp)
    80204442:	e54e                	sd	s3,136(sp)
    80204444:	1900                	addi	s0,sp,176
    80204446:	84aa                	mv	s1,a0
    80204448:	892e                	mv	s2,a1
    elock(f->ep);
    8020444a:	6d08                	ld	a0,24(a0)
    8020444c:	00003097          	auipc	ra,0x3
    80204450:	222080e7          	jalr	546(ra) # 8020766e <elock>
    estat(f->ep, &st);
    80204454:	f5840993          	addi	s3,s0,-168
    80204458:	85ce                	mv	a1,s3
    8020445a:	6c88                	ld	a0,24(s1)
    8020445c:	00003097          	auipc	ra,0x3
    80204460:	3ce080e7          	jalr	974(ra) # 8020782a <estat>
    eunlock(f->ep);
    80204464:	6c88                	ld	a0,24(s1)
    80204466:	00003097          	auipc	ra,0x3
    8020446a:	23e080e7          	jalr	574(ra) # 802076a4 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    8020446e:	07800613          	li	a2,120
    80204472:	85ce                	mv	a1,s3
    80204474:	854a                	mv	a0,s2
    80204476:	ffffd097          	auipc	ra,0xffffd
    8020447a:	f12080e7          	jalr	-238(ra) # 80201388 <copyout2>
    8020447e:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204482:	70aa                	ld	ra,168(sp)
    80204484:	740a                	ld	s0,160(sp)
    80204486:	64ea                	ld	s1,152(sp)
    80204488:	694a                	ld	s2,144(sp)
    8020448a:	69aa                	ld	s3,136(sp)
    8020448c:	614d                	addi	sp,sp,176
    8020448e:	8082                	ret
  return -1;
    80204490:	557d                	li	a0,-1
}
    80204492:	8082                	ret

0000000080204494 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204494:	7179                	addi	sp,sp,-48
    80204496:	f406                	sd	ra,40(sp)
    80204498:	f022                	sd	s0,32(sp)
    8020449a:	ec26                	sd	s1,24(sp)
    8020449c:	e84a                	sd	s2,16(sp)
    8020449e:	e44e                	sd	s3,8(sp)
    802044a0:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    802044a2:	00854783          	lbu	a5,8(a0)
    802044a6:	c3d5                	beqz	a5,8020454a <fileread+0xb6>
    802044a8:	84aa                	mv	s1,a0
    802044aa:	89ae                	mv	s3,a1
    802044ac:	8932                	mv	s2,a2
    return -1;

  switch (f->type) {
    802044ae:	411c                	lw	a5,0(a0)
    802044b0:	4709                	li	a4,2
    802044b2:	06e78263          	beq	a5,a4,80204516 <fileread+0x82>
    802044b6:	470d                	li	a4,3
    802044b8:	02e78b63          	beq	a5,a4,802044ee <fileread+0x5a>
    802044bc:	4705                	li	a4,1
    802044be:	00e78a63          	beq	a5,a4,802044d2 <fileread+0x3e>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
            f->off += r;
        eunlock(f->ep);
        break;
    default:
      panic("fileread");
    802044c2:	00007517          	auipc	a0,0x7
    802044c6:	91e50513          	addi	a0,a0,-1762 # 8020ade0 <digits+0xa60>
    802044ca:	ffffc097          	auipc	ra,0xffffc
    802044ce:	c7a080e7          	jalr	-902(ra) # 80200144 <panic>
        r = piperead(f->pipe, addr, n);
    802044d2:	6908                	ld	a0,16(a0)
    802044d4:	00000097          	auipc	ra,0x0
    802044d8:	482080e7          	jalr	1154(ra) # 80204956 <piperead>
    802044dc:	892a                	mv	s2,a0
  }

  return r;
}
    802044de:	854a                	mv	a0,s2
    802044e0:	70a2                	ld	ra,40(sp)
    802044e2:	7402                	ld	s0,32(sp)
    802044e4:	64e2                	ld	s1,24(sp)
    802044e6:	6942                	ld	s2,16(sp)
    802044e8:	69a2                	ld	s3,8(sp)
    802044ea:	6145                	addi	sp,sp,48
    802044ec:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    802044ee:	02451783          	lh	a5,36(a0)
    802044f2:	03079693          	slli	a3,a5,0x30
    802044f6:	92c1                	srli	a3,a3,0x30
    802044f8:	4725                	li	a4,9
    802044fa:	04d76a63          	bltu	a4,a3,8020454e <fileread+0xba>
    802044fe:	0792                	slli	a5,a5,0x4
    80204500:	0002e717          	auipc	a4,0x2e
    80204504:	79070713          	addi	a4,a4,1936 # 80232c90 <devsw>
    80204508:	97ba                	add	a5,a5,a4
    8020450a:	639c                	ld	a5,0(a5)
    8020450c:	c3b9                	beqz	a5,80204552 <fileread+0xbe>
        r = devsw[f->major].read(1, addr, n);
    8020450e:	4505                	li	a0,1
    80204510:	9782                	jalr	a5
    80204512:	892a                	mv	s2,a0
        break;
    80204514:	b7e9                	j	802044de <fileread+0x4a>
        elock(f->ep);
    80204516:	6d08                	ld	a0,24(a0)
    80204518:	00003097          	auipc	ra,0x3
    8020451c:	156080e7          	jalr	342(ra) # 8020766e <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80204520:	874a                	mv	a4,s2
    80204522:	5094                	lw	a3,32(s1)
    80204524:	864e                	mv	a2,s3
    80204526:	4585                	li	a1,1
    80204528:	6c88                	ld	a0,24(s1)
    8020452a:	00003097          	auipc	ra,0x3
    8020452e:	840080e7          	jalr	-1984(ra) # 80206d6a <eread>
    80204532:	892a                	mv	s2,a0
    80204534:	00a05563          	blez	a0,8020453e <fileread+0xaa>
            f->off += r;
    80204538:	509c                	lw	a5,32(s1)
    8020453a:	9fa9                	addw	a5,a5,a0
    8020453c:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    8020453e:	6c88                	ld	a0,24(s1)
    80204540:	00003097          	auipc	ra,0x3
    80204544:	164080e7          	jalr	356(ra) # 802076a4 <eunlock>
        break;
    80204548:	bf59                	j	802044de <fileread+0x4a>
    return -1;
    8020454a:	597d                	li	s2,-1
    8020454c:	bf49                	j	802044de <fileread+0x4a>
          return -1;
    8020454e:	597d                	li	s2,-1
    80204550:	b779                	j	802044de <fileread+0x4a>
    80204552:	597d                	li	s2,-1
    80204554:	b769                	j	802044de <fileread+0x4a>

0000000080204556 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80204556:	7179                	addi	sp,sp,-48
    80204558:	f406                	sd	ra,40(sp)
    8020455a:	f022                	sd	s0,32(sp)
    8020455c:	ec26                	sd	s1,24(sp)
    8020455e:	e84a                	sd	s2,16(sp)
    80204560:	e44e                	sd	s3,8(sp)
    80204562:	e052                	sd	s4,0(sp)
    80204564:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80204566:	00954783          	lbu	a5,9(a0)
    8020456a:	cbc5                	beqz	a5,8020461a <filewrite+0xc4>
    8020456c:	84aa                	mv	s1,a0
    8020456e:	892e                	mv	s2,a1
    80204570:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80204572:	411c                	lw	a5,0(a0)
    80204574:	4705                	li	a4,1
    80204576:	04e78963          	beq	a5,a4,802045c8 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    8020457a:	470d                	li	a4,3
    8020457c:	04e78d63          	beq	a5,a4,802045d6 <filewrite+0x80>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80204580:	4709                	li	a4,2
    80204582:	08e79463          	bne	a5,a4,8020460a <filewrite+0xb4>
    elock(f->ep);
    80204586:	6d08                	ld	a0,24(a0)
    80204588:	00003097          	auipc	ra,0x3
    8020458c:	0e6080e7          	jalr	230(ra) # 8020766e <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80204590:	00098a1b          	sext.w	s4,s3
    80204594:	8752                	mv	a4,s4
    80204596:	5094                	lw	a3,32(s1)
    80204598:	864a                	mv	a2,s2
    8020459a:	4585                	li	a1,1
    8020459c:	6c88                	ld	a0,24(s1)
    8020459e:	00003097          	auipc	ra,0x3
    802045a2:	8c4080e7          	jalr	-1852(ra) # 80206e62 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    802045a6:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    802045a8:	05350b63          	beq	a0,s3,802045fe <filewrite+0xa8>
    }
    eunlock(f->ep);
    802045ac:	6c88                	ld	a0,24(s1)
    802045ae:	00003097          	auipc	ra,0x3
    802045b2:	0f6080e7          	jalr	246(ra) # 802076a4 <eunlock>
  } else {
    panic("filewrite");
  }

  return ret;
}
    802045b6:	854a                	mv	a0,s2
    802045b8:	70a2                	ld	ra,40(sp)
    802045ba:	7402                	ld	s0,32(sp)
    802045bc:	64e2                	ld	s1,24(sp)
    802045be:	6942                	ld	s2,16(sp)
    802045c0:	69a2                	ld	s3,8(sp)
    802045c2:	6a02                	ld	s4,0(sp)
    802045c4:	6145                	addi	sp,sp,48
    802045c6:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    802045c8:	6908                	ld	a0,16(a0)
    802045ca:	00000097          	auipc	ra,0x0
    802045ce:	288080e7          	jalr	648(ra) # 80204852 <pipewrite>
    802045d2:	892a                	mv	s2,a0
    802045d4:	b7cd                	j	802045b6 <filewrite+0x60>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    802045d6:	02451783          	lh	a5,36(a0)
    802045da:	03079693          	slli	a3,a5,0x30
    802045de:	92c1                	srli	a3,a3,0x30
    802045e0:	4725                	li	a4,9
    802045e2:	02d76e63          	bltu	a4,a3,8020461e <filewrite+0xc8>
    802045e6:	0792                	slli	a5,a5,0x4
    802045e8:	0002e717          	auipc	a4,0x2e
    802045ec:	6a870713          	addi	a4,a4,1704 # 80232c90 <devsw>
    802045f0:	97ba                	add	a5,a5,a4
    802045f2:	679c                	ld	a5,8(a5)
    802045f4:	c79d                	beqz	a5,80204622 <filewrite+0xcc>
    ret = devsw[f->major].write(1, addr, n);
    802045f6:	4505                	li	a0,1
    802045f8:	9782                	jalr	a5
    802045fa:	892a                	mv	s2,a0
    802045fc:	bf6d                	j	802045b6 <filewrite+0x60>
      f->off += n;
    802045fe:	509c                	lw	a5,32(s1)
    80204600:	014787bb          	addw	a5,a5,s4
    80204604:	d09c                	sw	a5,32(s1)
      ret = n;
    80204606:	894e                	mv	s2,s3
    80204608:	b755                	j	802045ac <filewrite+0x56>
    panic("filewrite");
    8020460a:	00006517          	auipc	a0,0x6
    8020460e:	7e650513          	addi	a0,a0,2022 # 8020adf0 <digits+0xa70>
    80204612:	ffffc097          	auipc	ra,0xffffc
    80204616:	b32080e7          	jalr	-1230(ra) # 80200144 <panic>
    return -1;
    8020461a:	597d                	li	s2,-1
    8020461c:	bf69                	j	802045b6 <filewrite+0x60>
      return -1;
    8020461e:	597d                	li	s2,-1
    80204620:	bf59                	j	802045b6 <filewrite+0x60>
    80204622:	597d                	li	s2,-1
    80204624:	bf49                	j	802045b6 <filewrite+0x60>

0000000080204626 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204626:	00854783          	lbu	a5,8(a0)
    8020462a:	cfe9                	beqz	a5,80204704 <dirnext+0xde>
{
    8020462c:	dd010113          	addi	sp,sp,-560
    80204630:	22113423          	sd	ra,552(sp)
    80204634:	22813023          	sd	s0,544(sp)
    80204638:	20913c23          	sd	s1,536(sp)
    8020463c:	21213823          	sd	s2,528(sp)
    80204640:	21313423          	sd	s3,520(sp)
    80204644:	21413023          	sd	s4,512(sp)
    80204648:	ffd6                	sd	s5,504(sp)
    8020464a:	1c00                	addi	s0,sp,560
    8020464c:	84aa                	mv	s1,a0
    8020464e:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204650:	6d18                	ld	a4,24(a0)
    80204652:	10074783          	lbu	a5,256(a4)
    80204656:	8bc1                	andi	a5,a5,16
    return -1;
    80204658:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    8020465a:	e38d                	bnez	a5,8020467c <dirnext+0x56>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    8020465c:	22813083          	ld	ra,552(sp)
    80204660:	22013403          	ld	s0,544(sp)
    80204664:	21813483          	ld	s1,536(sp)
    80204668:	21013903          	ld	s2,528(sp)
    8020466c:	20813983          	ld	s3,520(sp)
    80204670:	20013a03          	ld	s4,512(sp)
    80204674:	7afe                	ld	s5,504(sp)
    80204676:	23010113          	addi	sp,sp,560
    8020467a:	8082                	ret
  int count = 0;
    8020467c:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    80204680:	853a                	mv	a0,a4
    80204682:	00003097          	auipc	ra,0x3
    80204686:	fec080e7          	jalr	-20(ra) # 8020766e <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    8020468a:	ddc40a13          	addi	s4,s0,-548
    8020468e:	e5840993          	addi	s3,s0,-424
    80204692:	a801                	j	802046a2 <dirnext+0x7c>
    f->off += count * 32;
    80204694:	ddc42783          	lw	a5,-548(s0)
    80204698:	0057979b          	slliw	a5,a5,0x5
    8020469c:	5098                	lw	a4,32(s1)
    8020469e:	9fb9                	addw	a5,a5,a4
    802046a0:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    802046a2:	86d2                	mv	a3,s4
    802046a4:	5090                	lw	a2,32(s1)
    802046a6:	85ce                	mv	a1,s3
    802046a8:	6c88                	ld	a0,24(s1)
    802046aa:	00003097          	auipc	ra,0x3
    802046ae:	1ae080e7          	jalr	430(ra) # 80207858 <enext>
    802046b2:	892a                	mv	s2,a0
    802046b4:	d165                	beqz	a0,80204694 <dirnext+0x6e>
  eunlock(f->ep);
    802046b6:	6c88                	ld	a0,24(s1)
    802046b8:	00003097          	auipc	ra,0x3
    802046bc:	fec080e7          	jalr	-20(ra) # 802076a4 <eunlock>
  if (ret == -1)
    802046c0:	57fd                	li	a5,-1
    return 0;
    802046c2:	4501                	li	a0,0
  if (ret == -1)
    802046c4:	f8f90ce3          	beq	s2,a5,8020465c <dirnext+0x36>
  f->off += count * 32;
    802046c8:	ddc42783          	lw	a5,-548(s0)
    802046cc:	0057979b          	slliw	a5,a5,0x5
    802046d0:	5098                	lw	a4,32(s1)
    802046d2:	9fb9                	addw	a5,a5,a4
    802046d4:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    802046d6:	de040493          	addi	s1,s0,-544
    802046da:	85a6                	mv	a1,s1
    802046dc:	e5840513          	addi	a0,s0,-424
    802046e0:	00003097          	auipc	ra,0x3
    802046e4:	14a080e7          	jalr	330(ra) # 8020782a <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    802046e8:	07800613          	li	a2,120
    802046ec:	85a6                	mv	a1,s1
    802046ee:	8556                	mv	a0,s5
    802046f0:	ffffd097          	auipc	ra,0xffffd
    802046f4:	c98080e7          	jalr	-872(ra) # 80201388 <copyout2>
    return -1;
    802046f8:	fff54513          	not	a0,a0
    802046fc:	957d                	srai	a0,a0,0x3f
    802046fe:	8909                	andi	a0,a0,2
    80204700:	157d                	addi	a0,a0,-1
    80204702:	bfa9                	j	8020465c <dirnext+0x36>
    return -1;
    80204704:	557d                	li	a0,-1
    80204706:	8082                	ret

0000000080204708 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80204708:	7179                	addi	sp,sp,-48
    8020470a:	f406                	sd	ra,40(sp)
    8020470c:	f022                	sd	s0,32(sp)
    8020470e:	ec26                	sd	s1,24(sp)
    80204710:	e84a                	sd	s2,16(sp)
    80204712:	e44e                	sd	s3,8(sp)
    80204714:	e052                	sd	s4,0(sp)
    80204716:	1800                	addi	s0,sp,48
    80204718:	84aa                	mv	s1,a0
    8020471a:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    8020471c:	0005b023          	sd	zero,0(a1)
    80204720:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80204724:	00000097          	auipc	ra,0x0
    80204728:	b9a080e7          	jalr	-1126(ra) # 802042be <filealloc>
    8020472c:	e088                	sd	a0,0(s1)
    8020472e:	c551                	beqz	a0,802047ba <pipealloc+0xb2>
    80204730:	00000097          	auipc	ra,0x0
    80204734:	b8e080e7          	jalr	-1138(ra) # 802042be <filealloc>
    80204738:	00aa3023          	sd	a0,0(s4)
    8020473c:	c92d                	beqz	a0,802047ae <pipealloc+0xa6>
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    8020473e:	ffffc097          	auipc	ra,0xffffc
    80204742:	e1c080e7          	jalr	-484(ra) # 8020055a <kalloc>
    80204746:	892a                	mv	s2,a0
    80204748:	c125                	beqz	a0,802047a8 <pipealloc+0xa0>
    goto bad;
  pi->readopen = 1;
    8020474a:	4985                	li	s3,1
    8020474c:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80204750:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204754:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204758:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    8020475c:	00006597          	auipc	a1,0x6
    80204760:	32c58593          	addi	a1,a1,812 # 8020aa88 <digits+0x708>
    80204764:	ffffc097          	auipc	ra,0xffffc
    80204768:	f1e080e7          	jalr	-226(ra) # 80200682 <initlock>
  (*f0)->type = FD_PIPE;
    8020476c:	609c                	ld	a5,0(s1)
    8020476e:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204772:	609c                	ld	a5,0(s1)
    80204774:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204778:	609c                	ld	a5,0(s1)
    8020477a:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    8020477e:	609c                	ld	a5,0(s1)
    80204780:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204784:	000a3783          	ld	a5,0(s4)
    80204788:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    8020478c:	000a3783          	ld	a5,0(s4)
    80204790:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204794:	000a3783          	ld	a5,0(s4)
    80204798:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    8020479c:	000a3783          	ld	a5,0(s4)
    802047a0:	0127b823          	sd	s2,16(a5)
  return 0;
    802047a4:	4501                	li	a0,0
    802047a6:	a025                	j	802047ce <pipealloc+0xc6>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    802047a8:	6088                	ld	a0,0(s1)
    802047aa:	e501                	bnez	a0,802047b2 <pipealloc+0xaa>
    802047ac:	a039                	j	802047ba <pipealloc+0xb2>
    802047ae:	6088                	ld	a0,0(s1)
    802047b0:	c51d                	beqz	a0,802047de <pipealloc+0xd6>
    fileclose(*f0);
    802047b2:	00000097          	auipc	ra,0x0
    802047b6:	bc8080e7          	jalr	-1080(ra) # 8020437a <fileclose>
  if(*f1)
    802047ba:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    802047be:	557d                	li	a0,-1
  if(*f1)
    802047c0:	c799                	beqz	a5,802047ce <pipealloc+0xc6>
    fileclose(*f1);
    802047c2:	853e                	mv	a0,a5
    802047c4:	00000097          	auipc	ra,0x0
    802047c8:	bb6080e7          	jalr	-1098(ra) # 8020437a <fileclose>
  return -1;
    802047cc:	557d                	li	a0,-1
}
    802047ce:	70a2                	ld	ra,40(sp)
    802047d0:	7402                	ld	s0,32(sp)
    802047d2:	64e2                	ld	s1,24(sp)
    802047d4:	6942                	ld	s2,16(sp)
    802047d6:	69a2                	ld	s3,8(sp)
    802047d8:	6a02                	ld	s4,0(sp)
    802047da:	6145                	addi	sp,sp,48
    802047dc:	8082                	ret
  return -1;
    802047de:	557d                	li	a0,-1
    802047e0:	b7fd                	j	802047ce <pipealloc+0xc6>

00000000802047e2 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    802047e2:	1101                	addi	sp,sp,-32
    802047e4:	ec06                	sd	ra,24(sp)
    802047e6:	e822                	sd	s0,16(sp)
    802047e8:	e426                	sd	s1,8(sp)
    802047ea:	e04a                	sd	s2,0(sp)
    802047ec:	1000                	addi	s0,sp,32
    802047ee:	84aa                	mv	s1,a0
    802047f0:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802047f2:	ffffc097          	auipc	ra,0xffffc
    802047f6:	ed4080e7          	jalr	-300(ra) # 802006c6 <acquire>
  if(writable){
    802047fa:	02090d63          	beqz	s2,80204834 <pipeclose+0x52>
    pi->writeopen = 0;
    802047fe:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80204802:	21848513          	addi	a0,s1,536
    80204806:	ffffe097          	auipc	ra,0xffffe
    8020480a:	e52080e7          	jalr	-430(ra) # 80202658 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    8020480e:	2204b783          	ld	a5,544(s1)
    80204812:	eb95                	bnez	a5,80204846 <pipeclose+0x64>
    release(&pi->lock);
    80204814:	8526                	mv	a0,s1
    80204816:	ffffc097          	auipc	ra,0xffffc
    8020481a:	f04080e7          	jalr	-252(ra) # 8020071a <release>
    kfree((char*)pi);
    8020481e:	8526                	mv	a0,s1
    80204820:	ffffc097          	auipc	ra,0xffffc
    80204824:	c20080e7          	jalr	-992(ra) # 80200440 <kfree>
  } else
    release(&pi->lock);
}
    80204828:	60e2                	ld	ra,24(sp)
    8020482a:	6442                	ld	s0,16(sp)
    8020482c:	64a2                	ld	s1,8(sp)
    8020482e:	6902                	ld	s2,0(sp)
    80204830:	6105                	addi	sp,sp,32
    80204832:	8082                	ret
    pi->readopen = 0;
    80204834:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80204838:	21c48513          	addi	a0,s1,540
    8020483c:	ffffe097          	auipc	ra,0xffffe
    80204840:	e1c080e7          	jalr	-484(ra) # 80202658 <wakeup>
    80204844:	b7e9                	j	8020480e <pipeclose+0x2c>
    release(&pi->lock);
    80204846:	8526                	mv	a0,s1
    80204848:	ffffc097          	auipc	ra,0xffffc
    8020484c:	ed2080e7          	jalr	-302(ra) # 8020071a <release>
}
    80204850:	bfe1                	j	80204828 <pipeclose+0x46>

0000000080204852 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204852:	7159                	addi	sp,sp,-112
    80204854:	f486                	sd	ra,104(sp)
    80204856:	f0a2                	sd	s0,96(sp)
    80204858:	eca6                	sd	s1,88(sp)
    8020485a:	e8ca                	sd	s2,80(sp)
    8020485c:	e4ce                	sd	s3,72(sp)
    8020485e:	e0d2                	sd	s4,64(sp)
    80204860:	fc56                	sd	s5,56(sp)
    80204862:	f85a                	sd	s6,48(sp)
    80204864:	f45e                	sd	s7,40(sp)
    80204866:	f062                	sd	s8,32(sp)
    80204868:	ec66                	sd	s9,24(sp)
    8020486a:	1880                	addi	s0,sp,112
    8020486c:	84aa                	mv	s1,a0
    8020486e:	8b2e                	mv	s6,a1
    80204870:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204872:	ffffd097          	auipc	ra,0xffffd
    80204876:	35c080e7          	jalr	860(ra) # 80201bce <myproc>
    8020487a:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020487c:	8526                	mv	a0,s1
    8020487e:	ffffc097          	auipc	ra,0xffffc
    80204882:	e48080e7          	jalr	-440(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    80204886:	09505763          	blez	s5,80204914 <pipewrite+0xc2>
    8020488a:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    8020488c:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80204890:	21c48993          	addi	s3,s1,540
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204894:	f9f40c93          	addi	s9,s0,-97
    80204898:	5c7d                	li	s8,-1
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    8020489a:	2184a783          	lw	a5,536(s1)
    8020489e:	21c4a703          	lw	a4,540(s1)
    802048a2:	2007879b          	addiw	a5,a5,512
    802048a6:	02f71b63          	bne	a4,a5,802048dc <pipewrite+0x8a>
      if(pi->readopen == 0 || pr->killed){
    802048aa:	2204a783          	lw	a5,544(s1)
    802048ae:	c3c1                	beqz	a5,8020492e <pipewrite+0xdc>
    802048b0:	03092783          	lw	a5,48(s2)
    802048b4:	efad                	bnez	a5,8020492e <pipewrite+0xdc>
      wakeup(&pi->nread);
    802048b6:	8552                	mv	a0,s4
    802048b8:	ffffe097          	auipc	ra,0xffffe
    802048bc:	da0080e7          	jalr	-608(ra) # 80202658 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    802048c0:	85a6                	mv	a1,s1
    802048c2:	854e                	mv	a0,s3
    802048c4:	ffffe097          	auipc	ra,0xffffe
    802048c8:	c18080e7          	jalr	-1000(ra) # 802024dc <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802048cc:	2184a783          	lw	a5,536(s1)
    802048d0:	21c4a703          	lw	a4,540(s1)
    802048d4:	2007879b          	addiw	a5,a5,512
    802048d8:	fcf709e3          	beq	a4,a5,802048aa <pipewrite+0x58>
    if(copyin2(&ch, addr + i, 1) == -1)
    802048dc:	4605                	li	a2,1
    802048de:	85da                	mv	a1,s6
    802048e0:	8566                	mv	a0,s9
    802048e2:	ffffd097          	auipc	ra,0xffffd
    802048e6:	b72080e7          	jalr	-1166(ra) # 80201454 <copyin2>
    802048ea:	03850663          	beq	a0,s8,80204916 <pipewrite+0xc4>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    802048ee:	21c4a783          	lw	a5,540(s1)
    802048f2:	0017871b          	addiw	a4,a5,1
    802048f6:	20e4ae23          	sw	a4,540(s1)
    802048fa:	1ff7f793          	andi	a5,a5,511
    802048fe:	97a6                	add	a5,a5,s1
    80204900:	f9f44703          	lbu	a4,-97(s0)
    80204904:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80204908:	2b85                	addiw	s7,s7,1
    8020490a:	0b05                	addi	s6,s6,1
    8020490c:	f97a97e3          	bne	s5,s7,8020489a <pipewrite+0x48>
    80204910:	8bd6                	mv	s7,s5
    80204912:	a011                	j	80204916 <pipewrite+0xc4>
    80204914:	4b81                	li	s7,0
  }
  wakeup(&pi->nread);
    80204916:	21848513          	addi	a0,s1,536
    8020491a:	ffffe097          	auipc	ra,0xffffe
    8020491e:	d3e080e7          	jalr	-706(ra) # 80202658 <wakeup>
  release(&pi->lock);
    80204922:	8526                	mv	a0,s1
    80204924:	ffffc097          	auipc	ra,0xffffc
    80204928:	df6080e7          	jalr	-522(ra) # 8020071a <release>
  return i;
    8020492c:	a039                	j	8020493a <pipewrite+0xe8>
        release(&pi->lock);
    8020492e:	8526                	mv	a0,s1
    80204930:	ffffc097          	auipc	ra,0xffffc
    80204934:	dea080e7          	jalr	-534(ra) # 8020071a <release>
        return -1;
    80204938:	5bfd                	li	s7,-1
}
    8020493a:	855e                	mv	a0,s7
    8020493c:	70a6                	ld	ra,104(sp)
    8020493e:	7406                	ld	s0,96(sp)
    80204940:	64e6                	ld	s1,88(sp)
    80204942:	6946                	ld	s2,80(sp)
    80204944:	69a6                	ld	s3,72(sp)
    80204946:	6a06                	ld	s4,64(sp)
    80204948:	7ae2                	ld	s5,56(sp)
    8020494a:	7b42                	ld	s6,48(sp)
    8020494c:	7ba2                	ld	s7,40(sp)
    8020494e:	7c02                	ld	s8,32(sp)
    80204950:	6ce2                	ld	s9,24(sp)
    80204952:	6165                	addi	sp,sp,112
    80204954:	8082                	ret

0000000080204956 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204956:	715d                	addi	sp,sp,-80
    80204958:	e486                	sd	ra,72(sp)
    8020495a:	e0a2                	sd	s0,64(sp)
    8020495c:	fc26                	sd	s1,56(sp)
    8020495e:	f84a                	sd	s2,48(sp)
    80204960:	f44e                	sd	s3,40(sp)
    80204962:	f052                	sd	s4,32(sp)
    80204964:	ec56                	sd	s5,24(sp)
    80204966:	e85a                	sd	s6,16(sp)
    80204968:	0880                	addi	s0,sp,80
    8020496a:	84aa                	mv	s1,a0
    8020496c:	892e                	mv	s2,a1
    8020496e:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204970:	ffffd097          	auipc	ra,0xffffd
    80204974:	25e080e7          	jalr	606(ra) # 80201bce <myproc>
    80204978:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    8020497a:	8526                	mv	a0,s1
    8020497c:	ffffc097          	auipc	ra,0xffffc
    80204980:	d4a080e7          	jalr	-694(ra) # 802006c6 <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204984:	2184a703          	lw	a4,536(s1)
    80204988:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020498c:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204990:	02f71463          	bne	a4,a5,802049b8 <piperead+0x62>
    80204994:	2244a783          	lw	a5,548(s1)
    80204998:	c385                	beqz	a5,802049b8 <piperead+0x62>
    if(pr->killed){
    8020499a:	0309a783          	lw	a5,48(s3)
    8020499e:	ebc1                	bnez	a5,80204a2e <piperead+0xd8>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    802049a0:	85a6                	mv	a1,s1
    802049a2:	8556                	mv	a0,s5
    802049a4:	ffffe097          	auipc	ra,0xffffe
    802049a8:	b38080e7          	jalr	-1224(ra) # 802024dc <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    802049ac:	2184a703          	lw	a4,536(s1)
    802049b0:	21c4a783          	lw	a5,540(s1)
    802049b4:	fef700e3          	beq	a4,a5,80204994 <piperead+0x3e>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049b8:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    802049ba:	fbf40b13          	addi	s6,s0,-65
    802049be:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049c0:	05405163          	blez	s4,80204a02 <piperead+0xac>
    if(pi->nread == pi->nwrite)
    802049c4:	2184a783          	lw	a5,536(s1)
    802049c8:	21c4a703          	lw	a4,540(s1)
    802049cc:	02f70b63          	beq	a4,a5,80204a02 <piperead+0xac>
    ch = pi->data[pi->nread++ % PIPESIZE];
    802049d0:	0017871b          	addiw	a4,a5,1
    802049d4:	20e4ac23          	sw	a4,536(s1)
    802049d8:	1ff7f793          	andi	a5,a5,511
    802049dc:	97a6                	add	a5,a5,s1
    802049de:	0187c783          	lbu	a5,24(a5)
    802049e2:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    802049e6:	4605                	li	a2,1
    802049e8:	85da                	mv	a1,s6
    802049ea:	854a                	mv	a0,s2
    802049ec:	ffffd097          	auipc	ra,0xffffd
    802049f0:	99c080e7          	jalr	-1636(ra) # 80201388 <copyout2>
    802049f4:	01550763          	beq	a0,s5,80204a02 <piperead+0xac>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049f8:	2985                	addiw	s3,s3,1
    802049fa:	0905                	addi	s2,s2,1
    802049fc:	fd3a14e3          	bne	s4,s3,802049c4 <piperead+0x6e>
    80204a00:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204a02:	21c48513          	addi	a0,s1,540
    80204a06:	ffffe097          	auipc	ra,0xffffe
    80204a0a:	c52080e7          	jalr	-942(ra) # 80202658 <wakeup>
  release(&pi->lock);
    80204a0e:	8526                	mv	a0,s1
    80204a10:	ffffc097          	auipc	ra,0xffffc
    80204a14:	d0a080e7          	jalr	-758(ra) # 8020071a <release>
  return i;
}
    80204a18:	854e                	mv	a0,s3
    80204a1a:	60a6                	ld	ra,72(sp)
    80204a1c:	6406                	ld	s0,64(sp)
    80204a1e:	74e2                	ld	s1,56(sp)
    80204a20:	7942                	ld	s2,48(sp)
    80204a22:	79a2                	ld	s3,40(sp)
    80204a24:	7a02                	ld	s4,32(sp)
    80204a26:	6ae2                	ld	s5,24(sp)
    80204a28:	6b42                	ld	s6,16(sp)
    80204a2a:	6161                	addi	sp,sp,80
    80204a2c:	8082                	ret
      release(&pi->lock);
    80204a2e:	8526                	mv	a0,s1
    80204a30:	ffffc097          	auipc	ra,0xffffc
    80204a34:	cea080e7          	jalr	-790(ra) # 8020071a <release>
      return -1;
    80204a38:	59fd                	li	s3,-1
    80204a3a:	bff9                	j	80204a18 <piperead+0xc2>

0000000080204a3c <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204a3c:	dd010113          	addi	sp,sp,-560
    80204a40:	22113423          	sd	ra,552(sp)
    80204a44:	22813023          	sd	s0,544(sp)
    80204a48:	20913c23          	sd	s1,536(sp)
    80204a4c:	21213823          	sd	s2,528(sp)
    80204a50:	21313423          	sd	s3,520(sp)
    80204a54:	21413023          	sd	s4,512(sp)
    80204a58:	ffd6                	sd	s5,504(sp)
    80204a5a:	fbda                	sd	s6,496(sp)
    80204a5c:	f7de                	sd	s7,488(sp)
    80204a5e:	f3e2                	sd	s8,480(sp)
    80204a60:	efe6                	sd	s9,472(sp)
    80204a62:	ebea                	sd	s10,464(sp)
    80204a64:	e7ee                	sd	s11,456(sp)
    80204a66:	1c00                	addi	s0,sp,560
    80204a68:	892a                	mv	s2,a0
    80204a6a:	dca43c23          	sd	a0,-552(s0)
    80204a6e:	deb43423          	sd	a1,-536(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204a72:	ffffd097          	auipc	ra,0xffffd
    80204a76:	15c080e7          	jalr	348(ra) # 80201bce <myproc>
    80204a7a:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204a7c:	ffffc097          	auipc	ra,0xffffc
    80204a80:	ade080e7          	jalr	-1314(ra) # 8020055a <kalloc>
    80204a84:	2a050863          	beqz	a0,80204d34 <exec+0x2f8>
    80204a88:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204a8a:	6605                	lui	a2,0x1
    80204a8c:	6cac                	ld	a1,88(s1)
    80204a8e:	ffffc097          	auipc	ra,0xffffc
    80204a92:	d30080e7          	jalr	-720(ra) # 802007be <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204a96:	000b3023          	sd	zero,0(s6)
    80204a9a:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204a9e:	854a                	mv	a0,s2
    80204aa0:	00003097          	auipc	ra,0x3
    80204aa4:	35c080e7          	jalr	860(ra) # 80207dfc <ename>
    80204aa8:	8a2a                	mv	s4,a0
    80204aaa:	3a050e63          	beqz	a0,80204e66 <exec+0x42a>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204aae:	00003097          	auipc	ra,0x3
    80204ab2:	bc0080e7          	jalr	-1088(ra) # 8020766e <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204ab6:	04000713          	li	a4,64
    80204aba:	4681                	li	a3,0
    80204abc:	e4840613          	addi	a2,s0,-440
    80204ac0:	4581                	li	a1,0
    80204ac2:	8552                	mv	a0,s4
    80204ac4:	00002097          	auipc	ra,0x2
    80204ac8:	2a6080e7          	jalr	678(ra) # 80206d6a <eread>
    80204acc:	04000793          	li	a5,64
    80204ad0:	00f51a63          	bne	a0,a5,80204ae4 <exec+0xa8>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204ad4:	e4842703          	lw	a4,-440(s0)
    80204ad8:	464c47b7          	lui	a5,0x464c4
    80204adc:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204ae0:	00f70963          	beq	a4,a5,80204af2 <exec+0xb6>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204ae4:	4581                	li	a1,0
    80204ae6:	855a                	mv	a0,s6
    80204ae8:	ffffd097          	auipc	ra,0xffffd
    80204aec:	b8c080e7          	jalr	-1140(ra) # 80201674 <kvmfree>
  if(ep){
    80204af0:	a4bd                	j	80204d5e <exec+0x322>
  if((pagetable = proc_pagetable(p)) == NULL)
    80204af2:	8526                	mv	a0,s1
    80204af4:	ffffd097          	auipc	ra,0xffffd
    80204af8:	1be080e7          	jalr	446(ra) # 80201cb2 <proc_pagetable>
    80204afc:	e0a43423          	sd	a0,-504(s0)
    80204b00:	d175                	beqz	a0,80204ae4 <exec+0xa8>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204b02:	e6842783          	lw	a5,-408(s0)
    80204b06:	e8045703          	lhu	a4,-384(s0)
    80204b0a:	cb3d                	beqz	a4,80204b80 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204b0c:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204b0e:	e0043023          	sd	zero,-512(s0)
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204b12:	e1040713          	addi	a4,s0,-496
    80204b16:	dee43023          	sd	a4,-544(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204b1a:	6a85                	lui	s5,0x1
    80204b1c:	fffa8713          	addi	a4,s5,-1 # fff <_entry-0x801ff001>
    80204b20:	dce43823          	sd	a4,-560(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204b24:	6d85                	lui	s11,0x1
    80204b26:	7d7d                	lui	s10,0xfffff
    80204b28:	a4c9                	j	80204dea <exec+0x3ae>
      panic("loadseg: address should exist");
    80204b2a:	00006517          	auipc	a0,0x6
    80204b2e:	2d650513          	addi	a0,a0,726 # 8020ae00 <digits+0xa80>
    80204b32:	ffffb097          	auipc	ra,0xffffb
    80204b36:	612080e7          	jalr	1554(ra) # 80200144 <panic>
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204b3a:	874a                	mv	a4,s2
    80204b3c:	009c86bb          	addw	a3,s9,s1
    80204b40:	4581                	li	a1,0
    80204b42:	8552                	mv	a0,s4
    80204b44:	00002097          	auipc	ra,0x2
    80204b48:	226080e7          	jalr	550(ra) # 80206d6a <eread>
    80204b4c:	2501                	sext.w	a0,a0
    80204b4e:	1ea91763          	bne	s2,a0,80204d3c <exec+0x300>
  for(i = 0; i < sz; i += PGSIZE){
    80204b52:	009d84bb          	addw	s1,s11,s1
    80204b56:	013d09bb          	addw	s3,s10,s3
    80204b5a:	2774f863          	bgeu	s1,s7,80204dca <exec+0x38e>
    pa = walkaddr(pagetable, va + i);
    80204b5e:	02049593          	slli	a1,s1,0x20
    80204b62:	9181                	srli	a1,a1,0x20
    80204b64:	95e2                	add	a1,a1,s8
    80204b66:	e0843503          	ld	a0,-504(s0)
    80204b6a:	ffffc097          	auipc	ra,0xffffc
    80204b6e:	044080e7          	jalr	68(ra) # 80200bae <walkaddr>
    80204b72:	862a                	mv	a2,a0
    if(pa == NULL)
    80204b74:	d95d                	beqz	a0,80204b2a <exec+0xee>
      n = PGSIZE;
    80204b76:	8956                	mv	s2,s5
    if(sz - i < PGSIZE)
    80204b78:	fd59f1e3          	bgeu	s3,s5,80204b3a <exec+0xfe>
      n = sz - i;
    80204b7c:	894e                	mv	s2,s3
    80204b7e:	bf75                	j	80204b3a <exec+0xfe>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204b80:	4481                	li	s1,0
  eunlock(ep);
    80204b82:	8552                	mv	a0,s4
    80204b84:	00003097          	auipc	ra,0x3
    80204b88:	b20080e7          	jalr	-1248(ra) # 802076a4 <eunlock>
  eput(ep);
    80204b8c:	8552                	mv	a0,s4
    80204b8e:	00003097          	auipc	ra,0x3
    80204b92:	b64080e7          	jalr	-1180(ra) # 802076f2 <eput>
  p = myproc();
    80204b96:	ffffd097          	auipc	ra,0xffffd
    80204b9a:	038080e7          	jalr	56(ra) # 80201bce <myproc>
    80204b9e:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204ba0:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204ba4:	6785                	lui	a5,0x1
    80204ba6:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80204ba8:	97a6                	add	a5,a5,s1
    80204baa:	777d                	lui	a4,0xfffff
    80204bac:	8ff9                	and	a5,a5,a4
    80204bae:	def43823          	sd	a5,-528(s0)
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204bb2:	6689                	lui	a3,0x2
    80204bb4:	96be                	add	a3,a3,a5
    80204bb6:	863e                	mv	a2,a5
    80204bb8:	85da                	mv	a1,s6
    80204bba:	e0843483          	ld	s1,-504(s0)
    80204bbe:	8526                	mv	a0,s1
    80204bc0:	ffffc097          	auipc	ra,0xffffc
    80204bc4:	460080e7          	jalr	1120(ra) # 80201020 <uvmalloc>
    80204bc8:	8caa                	mv	s9,a0
  ep = 0;
    80204bca:	4a01                	li	s4,0
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204bcc:	16050863          	beqz	a0,80204d3c <exec+0x300>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204bd0:	75f9                	lui	a1,0xffffe
    80204bd2:	95aa                	add	a1,a1,a0
    80204bd4:	8526                	mv	a0,s1
    80204bd6:	ffffc097          	auipc	ra,0xffffc
    80204bda:	6f4080e7          	jalr	1780(ra) # 802012ca <uvmclear>
  stackbase = sp - PGSIZE;
    80204bde:	7bfd                	lui	s7,0xfffff
    80204be0:	9be6                	add	s7,s7,s9
  for(argc = 0; argv[argc]; argc++) {
    80204be2:	de843783          	ld	a5,-536(s0)
    80204be6:	6388                	ld	a0,0(a5)
    80204be8:	c92d                	beqz	a0,80204c5a <exec+0x21e>
    80204bea:	e8840993          	addi	s3,s0,-376
    80204bee:	f8840c13          	addi	s8,s0,-120
  sp = sz;
    80204bf2:	8966                	mv	s2,s9
  for(argc = 0; argv[argc]; argc++) {
    80204bf4:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204bf6:	ffffc097          	auipc	ra,0xffffc
    80204bfa:	cf0080e7          	jalr	-784(ra) # 802008e6 <strlen>
    80204bfe:	0015079b          	addiw	a5,a0,1
    80204c02:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204c06:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204c0a:	1b796463          	bltu	s2,s7,80204db2 <exec+0x376>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204c0e:	de843d83          	ld	s11,-536(s0)
    80204c12:	000dba03          	ld	s4,0(s11) # 1000 <_entry-0x801ff000>
    80204c16:	8552                	mv	a0,s4
    80204c18:	ffffc097          	auipc	ra,0xffffc
    80204c1c:	cce080e7          	jalr	-818(ra) # 802008e6 <strlen>
    80204c20:	0015069b          	addiw	a3,a0,1
    80204c24:	8652                	mv	a2,s4
    80204c26:	85ca                	mv	a1,s2
    80204c28:	e0843503          	ld	a0,-504(s0)
    80204c2c:	ffffc097          	auipc	ra,0xffffc
    80204c30:	6d0080e7          	jalr	1744(ra) # 802012fc <copyout>
    80204c34:	18054363          	bltz	a0,80204dba <exec+0x37e>
    ustack[argc] = sp;
    80204c38:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204c3c:	0485                	addi	s1,s1,1
    80204c3e:	008d8793          	addi	a5,s11,8
    80204c42:	def43423          	sd	a5,-536(s0)
    80204c46:	008db503          	ld	a0,8(s11)
    80204c4a:	c911                	beqz	a0,80204c5e <exec+0x222>
    if(argc >= MAXARG)
    80204c4c:	09a1                	addi	s3,s3,8
    80204c4e:	fb3c14e3          	bne	s8,s3,80204bf6 <exec+0x1ba>
  sz = sz1;
    80204c52:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204c56:	4a01                	li	s4,0
    80204c58:	a0d5                	j	80204d3c <exec+0x300>
  sp = sz;
    80204c5a:	8966                	mv	s2,s9
  for(argc = 0; argv[argc]; argc++) {
    80204c5c:	4481                	li	s1,0
  ustack[argc] = 0;
    80204c5e:	00349793          	slli	a5,s1,0x3
    80204c62:	f9078793          	addi	a5,a5,-112
    80204c66:	97a2                	add	a5,a5,s0
    80204c68:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80204c6c:	00148693          	addi	a3,s1,1
    80204c70:	068e                	slli	a3,a3,0x3
    80204c72:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204c76:	ff097913          	andi	s2,s2,-16
  if(sp < stackbase)
    80204c7a:	01797663          	bgeu	s2,s7,80204c86 <exec+0x24a>
  sz = sz1;
    80204c7e:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204c82:	4a01                	li	s4,0
    80204c84:	a865                	j	80204d3c <exec+0x300>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204c86:	e8840613          	addi	a2,s0,-376
    80204c8a:	85ca                	mv	a1,s2
    80204c8c:	e0843503          	ld	a0,-504(s0)
    80204c90:	ffffc097          	auipc	ra,0xffffc
    80204c94:	66c080e7          	jalr	1644(ra) # 802012fc <copyout>
    80204c98:	12054563          	bltz	a0,80204dc2 <exec+0x386>
  p->trapframe->a1 = sp;
    80204c9c:	060ab783          	ld	a5,96(s5)
    80204ca0:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204ca4:	dd843783          	ld	a5,-552(s0)
    80204ca8:	0007c703          	lbu	a4,0(a5)
    80204cac:	cf11                	beqz	a4,80204cc8 <exec+0x28c>
    80204cae:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204cb0:	02f00693          	li	a3,47
    80204cb4:	a039                	j	80204cc2 <exec+0x286>
      last = s+1;
    80204cb6:	dcf43c23          	sd	a5,-552(s0)
  for(last=s=path; *s; s++)
    80204cba:	0785                	addi	a5,a5,1
    80204cbc:	fff7c703          	lbu	a4,-1(a5)
    80204cc0:	c701                	beqz	a4,80204cc8 <exec+0x28c>
    if(*s == '/')
    80204cc2:	fed71ce3          	bne	a4,a3,80204cba <exec+0x27e>
    80204cc6:	bfc5                	j	80204cb6 <exec+0x27a>
  safestrcpy(p->name, last, sizeof(p->name));
    80204cc8:	4641                	li	a2,16
    80204cca:	dd843583          	ld	a1,-552(s0)
    80204cce:	450a8513          	addi	a0,s5,1104
    80204cd2:	ffffc097          	auipc	ra,0xffffc
    80204cd6:	be2080e7          	jalr	-1054(ra) # 802008b4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204cda:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204cde:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204ce2:	e0843783          	ld	a5,-504(s0)
    80204ce6:	04fab823          	sd	a5,80(s5)
  p->kpagetable = kpagetable;
    80204cea:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204cee:	059ab423          	sd	s9,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204cf2:	060ab783          	ld	a5,96(s5)
    80204cf6:	e6043703          	ld	a4,-416(s0)
    80204cfa:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204cfc:	060ab783          	ld	a5,96(s5)
    80204d00:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204d04:	85ea                	mv	a1,s10
    80204d06:	ffffd097          	auipc	ra,0xffffd
    80204d0a:	048080e7          	jalr	72(ra) # 80201d4e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204d0e:	058ab783          	ld	a5,88(s5)
    80204d12:	83b1                	srli	a5,a5,0xc
    80204d14:	577d                	li	a4,-1
    80204d16:	177e                	slli	a4,a4,0x3f
    80204d18:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204d1a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204d1e:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204d22:	4581                	li	a1,0
    80204d24:	854e                	mv	a0,s3
    80204d26:	ffffd097          	auipc	ra,0xffffd
    80204d2a:	94e080e7          	jalr	-1714(ra) # 80201674 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204d2e:	0004851b          	sext.w	a0,s1
    80204d32:	a089                	j	80204d74 <exec+0x338>
    return -1;
    80204d34:	557d                	li	a0,-1
    80204d36:	a83d                	j	80204d74 <exec+0x338>
    80204d38:	de943823          	sd	s1,-528(s0)
    proc_freepagetable(pagetable, sz);
    80204d3c:	df043583          	ld	a1,-528(s0)
    80204d40:	e0843503          	ld	a0,-504(s0)
    80204d44:	ffffd097          	auipc	ra,0xffffd
    80204d48:	00a080e7          	jalr	10(ra) # 80201d4e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204d4c:	4581                	li	a1,0
    80204d4e:	855a                	mv	a0,s6
    80204d50:	ffffd097          	auipc	ra,0xffffd
    80204d54:	924080e7          	jalr	-1756(ra) # 80201674 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204d58:	557d                	li	a0,-1
  if(ep){
    80204d5a:	000a0d63          	beqz	s4,80204d74 <exec+0x338>
    eunlock(ep);
    80204d5e:	8552                	mv	a0,s4
    80204d60:	00003097          	auipc	ra,0x3
    80204d64:	944080e7          	jalr	-1724(ra) # 802076a4 <eunlock>
    eput(ep);
    80204d68:	8552                	mv	a0,s4
    80204d6a:	00003097          	auipc	ra,0x3
    80204d6e:	988080e7          	jalr	-1656(ra) # 802076f2 <eput>
  return -1;
    80204d72:	557d                	li	a0,-1
}
    80204d74:	22813083          	ld	ra,552(sp)
    80204d78:	22013403          	ld	s0,544(sp)
    80204d7c:	21813483          	ld	s1,536(sp)
    80204d80:	21013903          	ld	s2,528(sp)
    80204d84:	20813983          	ld	s3,520(sp)
    80204d88:	20013a03          	ld	s4,512(sp)
    80204d8c:	7afe                	ld	s5,504(sp)
    80204d8e:	7b5e                	ld	s6,496(sp)
    80204d90:	7bbe                	ld	s7,488(sp)
    80204d92:	7c1e                	ld	s8,480(sp)
    80204d94:	6cfe                	ld	s9,472(sp)
    80204d96:	6d5e                	ld	s10,464(sp)
    80204d98:	6dbe                	ld	s11,456(sp)
    80204d9a:	23010113          	addi	sp,sp,560
    80204d9e:	8082                	ret
    80204da0:	de943823          	sd	s1,-528(s0)
    80204da4:	bf61                	j	80204d3c <exec+0x300>
    80204da6:	de943823          	sd	s1,-528(s0)
    80204daa:	bf49                	j	80204d3c <exec+0x300>
    80204dac:	de943823          	sd	s1,-528(s0)
    80204db0:	b771                	j	80204d3c <exec+0x300>
  sz = sz1;
    80204db2:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204db6:	4a01                	li	s4,0
    80204db8:	b751                	j	80204d3c <exec+0x300>
  sz = sz1;
    80204dba:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204dbe:	4a01                	li	s4,0
    80204dc0:	bfb5                	j	80204d3c <exec+0x300>
  sz = sz1;
    80204dc2:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204dc6:	4a01                	li	s4,0
    80204dc8:	bf95                	j	80204d3c <exec+0x300>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204dca:	df043483          	ld	s1,-528(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204dce:	e0043783          	ld	a5,-512(s0)
    80204dd2:	0017869b          	addiw	a3,a5,1
    80204dd6:	e0d43023          	sd	a3,-512(s0)
    80204dda:	df843783          	ld	a5,-520(s0)
    80204dde:	0387879b          	addiw	a5,a5,56
    80204de2:	e8045703          	lhu	a4,-384(s0)
    80204de6:	d8e6dee3          	bge	a3,a4,80204b82 <exec+0x146>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204dea:	2781                	sext.w	a5,a5
    80204dec:	def43c23          	sd	a5,-520(s0)
    80204df0:	03800713          	li	a4,56
    80204df4:	86be                	mv	a3,a5
    80204df6:	de043603          	ld	a2,-544(s0)
    80204dfa:	4581                	li	a1,0
    80204dfc:	8552                	mv	a0,s4
    80204dfe:	00002097          	auipc	ra,0x2
    80204e02:	f6c080e7          	jalr	-148(ra) # 80206d6a <eread>
    80204e06:	03800793          	li	a5,56
    80204e0a:	f2f517e3          	bne	a0,a5,80204d38 <exec+0x2fc>
    if(ph.type != ELF_PROG_LOAD)
    80204e0e:	e1042783          	lw	a5,-496(s0)
    80204e12:	4705                	li	a4,1
    80204e14:	fae79de3          	bne	a5,a4,80204dce <exec+0x392>
    if(ph.memsz < ph.filesz)
    80204e18:	e3843683          	ld	a3,-456(s0)
    80204e1c:	e3043783          	ld	a5,-464(s0)
    80204e20:	f8f6e0e3          	bltu	a3,a5,80204da0 <exec+0x364>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204e24:	e2043783          	ld	a5,-480(s0)
    80204e28:	96be                	add	a3,a3,a5
    80204e2a:	f6f6eee3          	bltu	a3,a5,80204da6 <exec+0x36a>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204e2e:	8626                	mv	a2,s1
    80204e30:	85da                	mv	a1,s6
    80204e32:	e0843503          	ld	a0,-504(s0)
    80204e36:	ffffc097          	auipc	ra,0xffffc
    80204e3a:	1ea080e7          	jalr	490(ra) # 80201020 <uvmalloc>
    80204e3e:	dea43823          	sd	a0,-528(s0)
    80204e42:	d52d                	beqz	a0,80204dac <exec+0x370>
    if(ph.vaddr % PGSIZE != 0)
    80204e44:	e2043c03          	ld	s8,-480(s0)
    80204e48:	dd043783          	ld	a5,-560(s0)
    80204e4c:	00fc77b3          	and	a5,s8,a5
    80204e50:	ee0796e3          	bnez	a5,80204d3c <exec+0x300>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204e54:	e1842c83          	lw	s9,-488(s0)
    80204e58:	e3042b83          	lw	s7,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204e5c:	f60b87e3          	beqz	s7,80204dca <exec+0x38e>
    80204e60:	89de                	mv	s3,s7
    80204e62:	4481                	li	s1,0
    80204e64:	b9ed                	j	80204b5e <exec+0x122>
    kvmfree(kpagetable, 0);
    80204e66:	4581                	li	a1,0
    80204e68:	855a                	mv	a0,s6
    80204e6a:	ffffd097          	auipc	ra,0xffffd
    80204e6e:	80a080e7          	jalr	-2038(ra) # 80201674 <kvmfree>
  return -1;
    80204e72:	557d                	li	a0,-1
    80204e74:	b701                	j	80204d74 <exec+0x338>

0000000080204e76 <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204e76:	7179                	addi	sp,sp,-48
    80204e78:	f406                	sd	ra,40(sp)
    80204e7a:	f022                	sd	s0,32(sp)
    80204e7c:	ec26                	sd	s1,24(sp)
    80204e7e:	e84a                	sd	s2,16(sp)
    80204e80:	1800                	addi	s0,sp,48
    80204e82:	892e                	mv	s2,a1
    80204e84:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204e86:	fdc40593          	addi	a1,s0,-36
    80204e8a:	ffffe097          	auipc	ra,0xffffe
    80204e8e:	484080e7          	jalr	1156(ra) # 8020330e <argint>
    80204e92:	04054163          	bltz	a0,80204ed4 <argfd+0x5e>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204e96:	fdc42703          	lw	a4,-36(s0)
    80204e9a:	06d00793          	li	a5,109
    80204e9e:	02e7ed63          	bltu	a5,a4,80204ed8 <argfd+0x62>
    80204ea2:	ffffd097          	auipc	ra,0xffffd
    80204ea6:	d2c080e7          	jalr	-724(ra) # 80201bce <myproc>
    80204eaa:	fdc42703          	lw	a4,-36(s0)
    80204eae:	01a70793          	addi	a5,a4,26 # fffffffffffff01a <ebss_clear+0xffffffff7fdc301a>
    80204eb2:	078e                	slli	a5,a5,0x3
    80204eb4:	953e                	add	a0,a0,a5
    80204eb6:	651c                	ld	a5,8(a0)
    80204eb8:	c395                	beqz	a5,80204edc <argfd+0x66>
    return -1;
  if(pfd)
    80204eba:	00090463          	beqz	s2,80204ec2 <argfd+0x4c>
    *pfd = fd;
    80204ebe:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204ec2:	4501                	li	a0,0
  if(pf)
    80204ec4:	c091                	beqz	s1,80204ec8 <argfd+0x52>
    *pf = f;
    80204ec6:	e09c                	sd	a5,0(s1)
}
    80204ec8:	70a2                	ld	ra,40(sp)
    80204eca:	7402                	ld	s0,32(sp)
    80204ecc:	64e2                	ld	s1,24(sp)
    80204ece:	6942                	ld	s2,16(sp)
    80204ed0:	6145                	addi	sp,sp,48
    80204ed2:	8082                	ret
    return -1;
    80204ed4:	557d                	li	a0,-1
    80204ed6:	bfcd                	j	80204ec8 <argfd+0x52>
    return -1;
    80204ed8:	557d                	li	a0,-1
    80204eda:	b7fd                	j	80204ec8 <argfd+0x52>
    80204edc:	557d                	li	a0,-1
    80204ede:	b7ed                	j	80204ec8 <argfd+0x52>

0000000080204ee0 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204ee0:	1101                	addi	sp,sp,-32
    80204ee2:	ec06                	sd	ra,24(sp)
    80204ee4:	e822                	sd	s0,16(sp)
    80204ee6:	e426                	sd	s1,8(sp)
    80204ee8:	1000                	addi	s0,sp,32
    80204eea:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204eec:	ffffd097          	auipc	ra,0xffffd
    80204ef0:	ce2080e7          	jalr	-798(ra) # 80201bce <myproc>
    80204ef4:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204ef6:	0d850793          	addi	a5,a0,216
    80204efa:	4501                	li	a0,0
    80204efc:	06e00693          	li	a3,110
    if(p->ofile[fd] == 0){
    80204f00:	6398                	ld	a4,0(a5)
    80204f02:	c719                	beqz	a4,80204f10 <fdalloc+0x30>
  for(fd = 0; fd < NOFILE; fd++){
    80204f04:	2505                	addiw	a0,a0,1
    80204f06:	07a1                	addi	a5,a5,8
    80204f08:	fed51ce3          	bne	a0,a3,80204f00 <fdalloc+0x20>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204f0c:	557d                	li	a0,-1
    80204f0e:	a031                	j	80204f1a <fdalloc+0x3a>
      p->ofile[fd] = f;
    80204f10:	01a50793          	addi	a5,a0,26
    80204f14:	078e                	slli	a5,a5,0x3
    80204f16:	963e                	add	a2,a2,a5
    80204f18:	e604                	sd	s1,8(a2)
}
    80204f1a:	60e2                	ld	ra,24(sp)
    80204f1c:	6442                	ld	s0,16(sp)
    80204f1e:	64a2                	ld	s1,8(sp)
    80204f20:	6105                	addi	sp,sp,32
    80204f22:	8082                	ret

0000000080204f24 <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    80204f24:	7109                	addi	sp,sp,-384
    80204f26:	fe86                	sd	ra,376(sp)
    80204f28:	faa2                	sd	s0,368(sp)
    80204f2a:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    80204f2c:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204f30:	e8440693          	addi	a3,s0,-380
    80204f34:	04000613          	li	a2,64
    80204f38:	e8840593          	addi	a1,s0,-376
    80204f3c:	00003097          	auipc	ra,0x3
    80204f40:	91c080e7          	jalr	-1764(ra) # 80207858 <enext>
  return ret == -1;
    80204f44:	0505                	addi	a0,a0,1
}
    80204f46:	00153513          	seqz	a0,a0
    80204f4a:	70f6                	ld	ra,376(sp)
    80204f4c:	7456                	ld	s0,368(sp)
    80204f4e:	6119                	addi	sp,sp,384
    80204f50:	8082                	ret

0000000080204f52 <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80204f52:	7179                	addi	sp,sp,-48
    80204f54:	f406                	sd	ra,40(sp)
    80204f56:	f022                	sd	s0,32(sp)
    80204f58:	ec26                	sd	s1,24(sp)
    80204f5a:	e84a                	sd	s2,16(sp)
    80204f5c:	e44e                	sd	s3,8(sp)
    80204f5e:	1800                	addi	s0,sp,48
    80204f60:	84ae                	mv	s1,a1
    80204f62:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80204f64:	c931                	beqz	a0,80204fb8 <get_abspath+0x66>
    80204f66:	89aa                	mv	s3,a0
    80204f68:	12053503          	ld	a0,288(a0)
    80204f6c:	c531                	beqz	a0,80204fb8 <get_abspath+0x66>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204f6e:	00000097          	auipc	ra,0x0
    80204f72:	fe4080e7          	jalr	-28(ra) # 80204f52 <get_abspath>
    80204f76:	06054863          	bltz	a0,80204fe6 <get_abspath+0x94>
    int len = strlen(buf);
    80204f7a:	8526                	mv	a0,s1
    80204f7c:	ffffc097          	auipc	ra,0xffffc
    80204f80:	96a080e7          	jalr	-1686(ra) # 802008e6 <strlen>
    80204f84:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    80204f86:	4705                	li	a4,1
    80204f88:	00a75e63          	bge	a4,a0,80204fa4 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    80204f8c:	2505                	addiw	a0,a0,1
    80204f8e:	05255e63          	bge	a0,s2,80204fea <get_abspath+0x98>
        buf[len++] = '/';
    80204f92:	97a6                	add	a5,a5,s1
    80204f94:	02f00713          	li	a4,47
    80204f98:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    80204f9c:	00a487b3          	add	a5,s1,a0
    80204fa0:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80204fa4:	40a9063b          	subw	a2,s2,a0
    80204fa8:	85ce                	mv	a1,s3
    80204faa:	9526                	add	a0,a0,s1
    80204fac:	ffffc097          	auipc	ra,0xffffc
    80204fb0:	908080e7          	jalr	-1784(ra) # 802008b4 <safestrcpy>
    return 0;
    80204fb4:	4501                	li	a0,0
    80204fb6:	a839                	j	80204fd4 <get_abspath+0x82>
        if (size < 2) return -1;
    80204fb8:	4785                	li	a5,1
    80204fba:	0327d463          	bge	a5,s2,80204fe2 <get_abspath+0x90>
        strncpy(buf, "/", size);
    80204fbe:	864a                	mv	a2,s2
    80204fc0:	00005597          	auipc	a1,0x5
    80204fc4:	67058593          	addi	a1,a1,1648 # 8020a630 <digits+0x2b0>
    80204fc8:	8526                	mv	a0,s1
    80204fca:	ffffc097          	auipc	ra,0xffffc
    80204fce:	8ac080e7          	jalr	-1876(ra) # 80200876 <strncpy>
        return 0;
    80204fd2:	4501                	li	a0,0
}
    80204fd4:	70a2                	ld	ra,40(sp)
    80204fd6:	7402                	ld	s0,32(sp)
    80204fd8:	64e2                	ld	s1,24(sp)
    80204fda:	6942                	ld	s2,16(sp)
    80204fdc:	69a2                	ld	s3,8(sp)
    80204fde:	6145                	addi	sp,sp,48
    80204fe0:	8082                	ret
        if (size < 2) return -1;
    80204fe2:	557d                	li	a0,-1
    80204fe4:	bfc5                	j	80204fd4 <get_abspath+0x82>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204fe6:	557d                	li	a0,-1
    80204fe8:	b7f5                	j	80204fd4 <get_abspath+0x82>
        if (len + 1 >= size) return -1;
    80204fea:	557d                	li	a0,-1
    80204fec:	b7e5                	j	80204fd4 <get_abspath+0x82>

0000000080204fee <sys_dup>:
{
    80204fee:	7179                	addi	sp,sp,-48
    80204ff0:	f406                	sd	ra,40(sp)
    80204ff2:	f022                	sd	s0,32(sp)
    80204ff4:	ec26                	sd	s1,24(sp)
    80204ff6:	e84a                	sd	s2,16(sp)
    80204ff8:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80204ffa:	fd840613          	addi	a2,s0,-40
    80204ffe:	4581                	li	a1,0
    80205000:	4501                	li	a0,0
    80205002:	00000097          	auipc	ra,0x0
    80205006:	e74080e7          	jalr	-396(ra) # 80204e76 <argfd>
    return -1;
    8020500a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    8020500c:	02054363          	bltz	a0,80205032 <sys_dup+0x44>
  if((fd=fdalloc(f)) < 0)
    80205010:	fd843903          	ld	s2,-40(s0)
    80205014:	854a                	mv	a0,s2
    80205016:	00000097          	auipc	ra,0x0
    8020501a:	eca080e7          	jalr	-310(ra) # 80204ee0 <fdalloc>
    8020501e:	84aa                	mv	s1,a0
    return -1;
    80205020:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80205022:	00054863          	bltz	a0,80205032 <sys_dup+0x44>
  filedup(f);
    80205026:	854a                	mv	a0,s2
    80205028:	fffff097          	auipc	ra,0xfffff
    8020502c:	300080e7          	jalr	768(ra) # 80204328 <filedup>
  return fd;
    80205030:	87a6                	mv	a5,s1
}
    80205032:	853e                	mv	a0,a5
    80205034:	70a2                	ld	ra,40(sp)
    80205036:	7402                	ld	s0,32(sp)
    80205038:	64e2                	ld	s1,24(sp)
    8020503a:	6942                	ld	s2,16(sp)
    8020503c:	6145                	addi	sp,sp,48
    8020503e:	8082                	ret

0000000080205040 <sys_dup2>:
{
    80205040:	7179                	addi	sp,sp,-48
    80205042:	f406                	sd	ra,40(sp)
    80205044:	f022                	sd	s0,32(sp)
    80205046:	ec26                	sd	s1,24(sp)
    80205048:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020504a:	ffffd097          	auipc	ra,0xffffd
    8020504e:	b84080e7          	jalr	-1148(ra) # 80201bce <myproc>
    80205052:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205054:	fd040613          	addi	a2,s0,-48
    80205058:	fdc40593          	addi	a1,s0,-36
    8020505c:	4501                	li	a0,0
    8020505e:	00000097          	auipc	ra,0x0
    80205062:	e18080e7          	jalr	-488(ra) # 80204e76 <argfd>
    return -1;
    80205066:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205068:	06054163          	bltz	a0,802050ca <sys_dup2+0x8a>
    8020506c:	fd840593          	addi	a1,s0,-40
    80205070:	4505                	li	a0,1
    80205072:	ffffe097          	auipc	ra,0xffffe
    80205076:	29c080e7          	jalr	668(ra) # 8020330e <argint>
    8020507a:	06054063          	bltz	a0,802050da <sys_dup2+0x9a>
  if(newfd < 0 || newfd >= NOFILE)
    8020507e:	fd842783          	lw	a5,-40(s0)
    80205082:	0007861b          	sext.w	a2,a5
    80205086:	06d00693          	li	a3,109
    return -1;
    8020508a:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    8020508c:	02c6ef63          	bltu	a3,a2,802050ca <sys_dup2+0x8a>
  if(oldfd == newfd)
    80205090:	fdc42703          	lw	a4,-36(s0)
    80205094:	04f70163          	beq	a4,a5,802050d6 <sys_dup2+0x96>
  if(p->ofile[newfd]){
    80205098:	078e                	slli	a5,a5,0x3
    8020509a:	97a6                	add	a5,a5,s1
    8020509c:	6fe8                	ld	a0,216(a5)
    8020509e:	c519                	beqz	a0,802050ac <sys_dup2+0x6c>
    p->ofile[newfd] = 0;
    802050a0:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    802050a4:	fffff097          	auipc	ra,0xfffff
    802050a8:	2d6080e7          	jalr	726(ra) # 8020437a <fileclose>
  p->ofile[newfd] = f;
    802050ac:	fd043503          	ld	a0,-48(s0)
    802050b0:	fd842703          	lw	a4,-40(s0)
    802050b4:	0769                	addi	a4,a4,26
    802050b6:	070e                	slli	a4,a4,0x3
    802050b8:	00e487b3          	add	a5,s1,a4
    802050bc:	e788                	sd	a0,8(a5)
  filedup(f);
    802050be:	fffff097          	auipc	ra,0xfffff
    802050c2:	26a080e7          	jalr	618(ra) # 80204328 <filedup>
  return newfd;
    802050c6:	fd842703          	lw	a4,-40(s0)
}
    802050ca:	853a                	mv	a0,a4
    802050cc:	70a2                	ld	ra,40(sp)
    802050ce:	7402                	ld	s0,32(sp)
    802050d0:	64e2                	ld	s1,24(sp)
    802050d2:	6145                	addi	sp,sp,48
    802050d4:	8082                	ret
    return newfd;
    802050d6:	873e                	mv	a4,a5
    802050d8:	bfcd                	j	802050ca <sys_dup2+0x8a>
    return -1;
    802050da:	577d                	li	a4,-1
    802050dc:	b7fd                	j	802050ca <sys_dup2+0x8a>

00000000802050de <sys_dup3>:
{
    802050de:	7179                	addi	sp,sp,-48
    802050e0:	f406                	sd	ra,40(sp)
    802050e2:	f022                	sd	s0,32(sp)
    802050e4:	ec26                	sd	s1,24(sp)
    802050e6:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802050e8:	ffffd097          	auipc	ra,0xffffd
    802050ec:	ae6080e7          	jalr	-1306(ra) # 80201bce <myproc>
    802050f0:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802050f2:	fd040613          	addi	a2,s0,-48
    802050f6:	fdc40593          	addi	a1,s0,-36
    802050fa:	4501                	li	a0,0
    802050fc:	00000097          	auipc	ra,0x0
    80205100:	d7a080e7          	jalr	-646(ra) # 80204e76 <argfd>
    return -1;
    80205104:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205106:	06054763          	bltz	a0,80205174 <sys_dup3+0x96>
    8020510a:	fd840593          	addi	a1,s0,-40
    8020510e:	4505                	li	a0,1
    80205110:	ffffe097          	auipc	ra,0xffffe
    80205114:	1fe080e7          	jalr	510(ra) # 8020330e <argint>
    80205118:	06054663          	bltz	a0,80205184 <sys_dup3+0xa6>
  if(newfd < 0 || newfd >= NOFILE)
    8020511c:	fd842783          	lw	a5,-40(s0)
    80205120:	0007861b          	sext.w	a2,a5
    80205124:	06d00693          	li	a3,109
    return -1;
    80205128:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    8020512a:	04c6e563          	bltu	a3,a2,80205174 <sys_dup3+0x96>
  if(oldfd == newfd)
    8020512e:	fdc42703          	lw	a4,-36(s0)
    80205132:	04f70763          	beq	a4,a5,80205180 <sys_dup3+0xa2>
  if(p->ofile[newfd]) {
    80205136:	07e9                	addi	a5,a5,26
    80205138:	078e                	slli	a5,a5,0x3
    8020513a:	97a6                	add	a5,a5,s1
    8020513c:	6788                	ld	a0,8(a5)
    8020513e:	cd01                	beqz	a0,80205156 <sys_dup3+0x78>
    fileclose(p->ofile[newfd]);
    80205140:	fffff097          	auipc	ra,0xfffff
    80205144:	23a080e7          	jalr	570(ra) # 8020437a <fileclose>
    p->ofile[newfd] = 0;
    80205148:	fd842783          	lw	a5,-40(s0)
    8020514c:	07e9                	addi	a5,a5,26
    8020514e:	078e                	slli	a5,a5,0x3
    80205150:	97a6                	add	a5,a5,s1
    80205152:	0007b423          	sd	zero,8(a5)
  p->ofile[newfd] = f;
    80205156:	fd043503          	ld	a0,-48(s0)
    8020515a:	fd842703          	lw	a4,-40(s0)
    8020515e:	0769                	addi	a4,a4,26
    80205160:	070e                	slli	a4,a4,0x3
    80205162:	00e487b3          	add	a5,s1,a4
    80205166:	e788                	sd	a0,8(a5)
  filedup(f);
    80205168:	fffff097          	auipc	ra,0xfffff
    8020516c:	1c0080e7          	jalr	448(ra) # 80204328 <filedup>
  return newfd;
    80205170:	fd842703          	lw	a4,-40(s0)
}
    80205174:	853a                	mv	a0,a4
    80205176:	70a2                	ld	ra,40(sp)
    80205178:	7402                	ld	s0,32(sp)
    8020517a:	64e2                	ld	s1,24(sp)
    8020517c:	6145                	addi	sp,sp,48
    8020517e:	8082                	ret
    return newfd;
    80205180:	873e                	mv	a4,a5
    80205182:	bfcd                	j	80205174 <sys_dup3+0x96>
    return -1;
    80205184:	577d                	li	a4,-1
    80205186:	b7fd                	j	80205174 <sys_dup3+0x96>

0000000080205188 <sys_read>:
{
    80205188:	7179                	addi	sp,sp,-48
    8020518a:	f406                	sd	ra,40(sp)
    8020518c:	f022                	sd	s0,32(sp)
    8020518e:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205190:	fe840613          	addi	a2,s0,-24
    80205194:	4581                	li	a1,0
    80205196:	4501                	li	a0,0
    80205198:	00000097          	auipc	ra,0x0
    8020519c:	cde080e7          	jalr	-802(ra) # 80204e76 <argfd>
    return -1;
    802051a0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051a2:	04054163          	bltz	a0,802051e4 <sys_read+0x5c>
    802051a6:	fe440593          	addi	a1,s0,-28
    802051aa:	4509                	li	a0,2
    802051ac:	ffffe097          	auipc	ra,0xffffe
    802051b0:	162080e7          	jalr	354(ra) # 8020330e <argint>
    return -1;
    802051b4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051b6:	02054763          	bltz	a0,802051e4 <sys_read+0x5c>
    802051ba:	fd840593          	addi	a1,s0,-40
    802051be:	4505                	li	a0,1
    802051c0:	ffffe097          	auipc	ra,0xffffe
    802051c4:	1b0080e7          	jalr	432(ra) # 80203370 <argaddr>
    return -1;
    802051c8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051ca:	00054d63          	bltz	a0,802051e4 <sys_read+0x5c>
  return fileread(f, p, n);
    802051ce:	fe442603          	lw	a2,-28(s0)
    802051d2:	fd843583          	ld	a1,-40(s0)
    802051d6:	fe843503          	ld	a0,-24(s0)
    802051da:	fffff097          	auipc	ra,0xfffff
    802051de:	2ba080e7          	jalr	698(ra) # 80204494 <fileread>
    802051e2:	87aa                	mv	a5,a0
}
    802051e4:	853e                	mv	a0,a5
    802051e6:	70a2                	ld	ra,40(sp)
    802051e8:	7402                	ld	s0,32(sp)
    802051ea:	6145                	addi	sp,sp,48
    802051ec:	8082                	ret

00000000802051ee <sys_write>:
{
    802051ee:	7179                	addi	sp,sp,-48
    802051f0:	f406                	sd	ra,40(sp)
    802051f2:	f022                	sd	s0,32(sp)
    802051f4:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051f6:	fe840613          	addi	a2,s0,-24
    802051fa:	4581                	li	a1,0
    802051fc:	4501                	li	a0,0
    802051fe:	00000097          	auipc	ra,0x0
    80205202:	c78080e7          	jalr	-904(ra) # 80204e76 <argfd>
    return -1;
    80205206:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205208:	04054163          	bltz	a0,8020524a <sys_write+0x5c>
    8020520c:	fe440593          	addi	a1,s0,-28
    80205210:	4509                	li	a0,2
    80205212:	ffffe097          	auipc	ra,0xffffe
    80205216:	0fc080e7          	jalr	252(ra) # 8020330e <argint>
    return -1;
    8020521a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020521c:	02054763          	bltz	a0,8020524a <sys_write+0x5c>
    80205220:	fd840593          	addi	a1,s0,-40
    80205224:	4505                	li	a0,1
    80205226:	ffffe097          	auipc	ra,0xffffe
    8020522a:	14a080e7          	jalr	330(ra) # 80203370 <argaddr>
    return -1;
    8020522e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205230:	00054d63          	bltz	a0,8020524a <sys_write+0x5c>
  return filewrite(f, p, n);
    80205234:	fe442603          	lw	a2,-28(s0)
    80205238:	fd843583          	ld	a1,-40(s0)
    8020523c:	fe843503          	ld	a0,-24(s0)
    80205240:	fffff097          	auipc	ra,0xfffff
    80205244:	316080e7          	jalr	790(ra) # 80204556 <filewrite>
    80205248:	87aa                	mv	a5,a0
}
    8020524a:	853e                	mv	a0,a5
    8020524c:	70a2                	ld	ra,40(sp)
    8020524e:	7402                	ld	s0,32(sp)
    80205250:	6145                	addi	sp,sp,48
    80205252:	8082                	ret

0000000080205254 <sys_close>:
{
    80205254:	1101                	addi	sp,sp,-32
    80205256:	ec06                	sd	ra,24(sp)
    80205258:	e822                	sd	s0,16(sp)
    8020525a:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    8020525c:	fe040613          	addi	a2,s0,-32
    80205260:	fec40593          	addi	a1,s0,-20
    80205264:	4501                	li	a0,0
    80205266:	00000097          	auipc	ra,0x0
    8020526a:	c10080e7          	jalr	-1008(ra) # 80204e76 <argfd>
    return -1;
    8020526e:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80205270:	02054463          	bltz	a0,80205298 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80205274:	ffffd097          	auipc	ra,0xffffd
    80205278:	95a080e7          	jalr	-1702(ra) # 80201bce <myproc>
    8020527c:	fec42783          	lw	a5,-20(s0)
    80205280:	07e9                	addi	a5,a5,26
    80205282:	078e                	slli	a5,a5,0x3
    80205284:	953e                	add	a0,a0,a5
    80205286:	00053423          	sd	zero,8(a0)
  fileclose(f);
    8020528a:	fe043503          	ld	a0,-32(s0)
    8020528e:	fffff097          	auipc	ra,0xfffff
    80205292:	0ec080e7          	jalr	236(ra) # 8020437a <fileclose>
  return 0;
    80205296:	4781                	li	a5,0
}
    80205298:	853e                	mv	a0,a5
    8020529a:	60e2                	ld	ra,24(sp)
    8020529c:	6442                	ld	s0,16(sp)
    8020529e:	6105                	addi	sp,sp,32
    802052a0:	8082                	ret

00000000802052a2 <sys_fstat>:
{
    802052a2:	1101                	addi	sp,sp,-32
    802052a4:	ec06                	sd	ra,24(sp)
    802052a6:	e822                	sd	s0,16(sp)
    802052a8:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052aa:	fe840613          	addi	a2,s0,-24
    802052ae:	4581                	li	a1,0
    802052b0:	4501                	li	a0,0
    802052b2:	00000097          	auipc	ra,0x0
    802052b6:	bc4080e7          	jalr	-1084(ra) # 80204e76 <argfd>
    return -1;
    802052ba:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052bc:	02054563          	bltz	a0,802052e6 <sys_fstat+0x44>
    802052c0:	fe040593          	addi	a1,s0,-32
    802052c4:	4505                	li	a0,1
    802052c6:	ffffe097          	auipc	ra,0xffffe
    802052ca:	0aa080e7          	jalr	170(ra) # 80203370 <argaddr>
    return -1;
    802052ce:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052d0:	00054b63          	bltz	a0,802052e6 <sys_fstat+0x44>
  return filestat(f, st);
    802052d4:	fe043583          	ld	a1,-32(s0)
    802052d8:	fe843503          	ld	a0,-24(s0)
    802052dc:	fffff097          	auipc	ra,0xfffff
    802052e0:	154080e7          	jalr	340(ra) # 80204430 <filestat>
    802052e4:	87aa                	mv	a5,a0
}
    802052e6:	853e                	mv	a0,a5
    802052e8:	60e2                	ld	ra,24(sp)
    802052ea:	6442                	ld	s0,16(sp)
    802052ec:	6105                	addi	sp,sp,32
    802052ee:	8082                	ret

00000000802052f0 <create>:
{
    802052f0:	7169                	addi	sp,sp,-304
    802052f2:	f606                	sd	ra,296(sp)
    802052f4:	f222                	sd	s0,288(sp)
    802052f6:	ee26                	sd	s1,280(sp)
    802052f8:	ea4a                	sd	s2,272(sp)
    802052fa:	e64e                	sd	s3,264(sp)
    802052fc:	1a00                	addi	s0,sp,304
    802052fe:	892e                	mv	s2,a1
  if((dp = enameparent(path, name)) == NULL)
    80205300:	ed040593          	addi	a1,s0,-304
    80205304:	00003097          	auipc	ra,0x3
    80205308:	b16080e7          	jalr	-1258(ra) # 80207e1a <enameparent>
    8020530c:	84aa                	mv	s1,a0
    8020530e:	c945                	beqz	a0,802053be <create+0xce>
  elock(dp);
    80205310:	00002097          	auipc	ra,0x2
    80205314:	35e080e7          	jalr	862(ra) # 8020766e <elock>
  if (type == T_DIR) {
    80205318:	fff90613          	addi	a2,s2,-1
    8020531c:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    80205320:	0046161b          	slliw	a2,a2,0x4
    80205324:	ed040593          	addi	a1,s0,-304
    80205328:	8526                	mv	a0,s1
    8020532a:	00003097          	auipc	ra,0x3
    8020532e:	816080e7          	jalr	-2026(ra) # 80207b40 <ealloc>
    80205332:	89aa                	mv	s3,a0
    80205334:	c529                	beqz	a0,8020537e <create+0x8e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205336:	0009079b          	sext.w	a5,s2
    8020533a:	4705                	li	a4,1
    8020533c:	04e78c63          	beq	a5,a4,80205394 <create+0xa4>
    80205340:	2901                	sext.w	s2,s2
    80205342:	4789                	li	a5,2
    80205344:	00f91663          	bne	s2,a5,80205350 <create+0x60>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80205348:	10054783          	lbu	a5,256(a0)
    8020534c:	8bc1                	andi	a5,a5,16
    8020534e:	e7b9                	bnez	a5,8020539c <create+0xac>
  eunlock(dp);
    80205350:	8526                	mv	a0,s1
    80205352:	00002097          	auipc	ra,0x2
    80205356:	352080e7          	jalr	850(ra) # 802076a4 <eunlock>
  eput(dp);
    8020535a:	8526                	mv	a0,s1
    8020535c:	00002097          	auipc	ra,0x2
    80205360:	396080e7          	jalr	918(ra) # 802076f2 <eput>
  elock(ep);
    80205364:	854e                	mv	a0,s3
    80205366:	00002097          	auipc	ra,0x2
    8020536a:	308080e7          	jalr	776(ra) # 8020766e <elock>
}
    8020536e:	854e                	mv	a0,s3
    80205370:	70b2                	ld	ra,296(sp)
    80205372:	7412                	ld	s0,288(sp)
    80205374:	64f2                	ld	s1,280(sp)
    80205376:	6952                	ld	s2,272(sp)
    80205378:	69b2                	ld	s3,264(sp)
    8020537a:	6155                	addi	sp,sp,304
    8020537c:	8082                	ret
    eunlock(dp);
    8020537e:	8526                	mv	a0,s1
    80205380:	00002097          	auipc	ra,0x2
    80205384:	324080e7          	jalr	804(ra) # 802076a4 <eunlock>
    eput(dp);
    80205388:	8526                	mv	a0,s1
    8020538a:	00002097          	auipc	ra,0x2
    8020538e:	368080e7          	jalr	872(ra) # 802076f2 <eput>
    return NULL;
    80205392:	bff1                	j	8020536e <create+0x7e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205394:	10054783          	lbu	a5,256(a0)
    80205398:	8bc1                	andi	a5,a5,16
    8020539a:	fbdd                	bnez	a5,80205350 <create+0x60>
    eunlock(dp);
    8020539c:	8526                	mv	a0,s1
    8020539e:	00002097          	auipc	ra,0x2
    802053a2:	306080e7          	jalr	774(ra) # 802076a4 <eunlock>
    eput(ep);
    802053a6:	854e                	mv	a0,s3
    802053a8:	00002097          	auipc	ra,0x2
    802053ac:	34a080e7          	jalr	842(ra) # 802076f2 <eput>
    eput(dp);
    802053b0:	8526                	mv	a0,s1
    802053b2:	00002097          	auipc	ra,0x2
    802053b6:	340080e7          	jalr	832(ra) # 802076f2 <eput>
    return NULL;
    802053ba:	4981                	li	s3,0
    802053bc:	bf4d                	j	8020536e <create+0x7e>
    return NULL;
    802053be:	89aa                	mv	s3,a0
    802053c0:	b77d                	j	8020536e <create+0x7e>

00000000802053c2 <sys_open>:
{
    802053c2:	7129                	addi	sp,sp,-320
    802053c4:	fe06                	sd	ra,312(sp)
    802053c6:	fa22                	sd	s0,304(sp)
    802053c8:	f626                	sd	s1,296(sp)
    802053ca:	f24a                	sd	s2,288(sp)
    802053cc:	ee4e                	sd	s3,280(sp)
    802053ce:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053d0:	10400613          	li	a2,260
    802053d4:	ec840593          	addi	a1,s0,-312
    802053d8:	4501                	li	a0,0
    802053da:	ffffe097          	auipc	ra,0xffffe
    802053de:	fb8080e7          	jalr	-72(ra) # 80203392 <argstr>
    802053e2:	87aa                	mv	a5,a0
    return -1;
    802053e4:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053e6:	0807ce63          	bltz	a5,80205482 <sys_open+0xc0>
    802053ea:	ec440593          	addi	a1,s0,-316
    802053ee:	4505                	li	a0,1
    802053f0:	ffffe097          	auipc	ra,0xffffe
    802053f4:	f1e080e7          	jalr	-226(ra) # 8020330e <argint>
    802053f8:	0e054163          	bltz	a0,802054da <sys_open+0x118>
  if(omode & O_CREATE){
    802053fc:	ec442603          	lw	a2,-316(s0)
    80205400:	20067793          	andi	a5,a2,512
    80205404:	c7d1                	beqz	a5,80205490 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    80205406:	4589                	li	a1,2
    80205408:	ec840513          	addi	a0,s0,-312
    8020540c:	00000097          	auipc	ra,0x0
    80205410:	ee4080e7          	jalr	-284(ra) # 802052f0 <create>
    80205414:	892a                	mv	s2,a0
    if(ep == NULL){
    80205416:	c561                	beqz	a0,802054de <sys_open+0x11c>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205418:	fffff097          	auipc	ra,0xfffff
    8020541c:	ea6080e7          	jalr	-346(ra) # 802042be <filealloc>
    80205420:	89aa                	mv	s3,a0
    80205422:	c579                	beqz	a0,802054f0 <sys_open+0x12e>
    80205424:	00000097          	auipc	ra,0x0
    80205428:	abc080e7          	jalr	-1348(ra) # 80204ee0 <fdalloc>
    8020542c:	84aa                	mv	s1,a0
    8020542e:	0a054c63          	bltz	a0,802054e6 <sys_open+0x124>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    80205432:	10094783          	lbu	a5,256(s2)
    80205436:	8bc1                	andi	a5,a5,16
    80205438:	e791                	bnez	a5,80205444 <sys_open+0x82>
    8020543a:	ec442783          	lw	a5,-316(s0)
    8020543e:	4007f793          	andi	a5,a5,1024
    80205442:	e7d1                	bnez	a5,802054ce <sys_open+0x10c>
  f->type = FD_ENTRY;
    80205444:	4789                	li	a5,2
    80205446:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    8020544a:	ec442783          	lw	a5,-316(s0)
    8020544e:	0047f693          	andi	a3,a5,4
    80205452:	4701                	li	a4,0
    80205454:	c299                	beqz	a3,8020545a <sys_open+0x98>
    80205456:	10892703          	lw	a4,264(s2)
    8020545a:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    8020545e:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80205462:	0017c713          	xori	a4,a5,1
    80205466:	8b05                	andi	a4,a4,1
    80205468:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020546c:	8b8d                	andi	a5,a5,3
    8020546e:	00f037b3          	snez	a5,a5
    80205472:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205476:	854a                	mv	a0,s2
    80205478:	00002097          	auipc	ra,0x2
    8020547c:	22c080e7          	jalr	556(ra) # 802076a4 <eunlock>
  return fd;
    80205480:	8526                	mv	a0,s1
}
    80205482:	70f2                	ld	ra,312(sp)
    80205484:	7452                	ld	s0,304(sp)
    80205486:	74b2                	ld	s1,296(sp)
    80205488:	7912                	ld	s2,288(sp)
    8020548a:	69f2                	ld	s3,280(sp)
    8020548c:	6131                	addi	sp,sp,320
    8020548e:	8082                	ret
    if((ep = ename(path)) == NULL){
    80205490:	ec840513          	addi	a0,s0,-312
    80205494:	00003097          	auipc	ra,0x3
    80205498:	968080e7          	jalr	-1688(ra) # 80207dfc <ename>
    8020549c:	892a                	mv	s2,a0
    8020549e:	c131                	beqz	a0,802054e2 <sys_open+0x120>
    elock(ep);
    802054a0:	00002097          	auipc	ra,0x2
    802054a4:	1ce080e7          	jalr	462(ra) # 8020766e <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    802054a8:	10094783          	lbu	a5,256(s2)
    802054ac:	8bc1                	andi	a5,a5,16
    802054ae:	d7ad                	beqz	a5,80205418 <sys_open+0x56>
    802054b0:	ec442783          	lw	a5,-316(s0)
    802054b4:	d3b5                	beqz	a5,80205418 <sys_open+0x56>
      eunlock(ep);
    802054b6:	854a                	mv	a0,s2
    802054b8:	00002097          	auipc	ra,0x2
    802054bc:	1ec080e7          	jalr	492(ra) # 802076a4 <eunlock>
      eput(ep);
    802054c0:	854a                	mv	a0,s2
    802054c2:	00002097          	auipc	ra,0x2
    802054c6:	230080e7          	jalr	560(ra) # 802076f2 <eput>
      return -1;
    802054ca:	557d                	li	a0,-1
    802054cc:	bf5d                	j	80205482 <sys_open+0xc0>
    etrunc(ep);
    802054ce:	854a                	mv	a0,s2
    802054d0:	00002097          	auipc	ra,0x2
    802054d4:	134080e7          	jalr	308(ra) # 80207604 <etrunc>
    802054d8:	b7b5                	j	80205444 <sys_open+0x82>
    return -1;
    802054da:	557d                	li	a0,-1
    802054dc:	b75d                	j	80205482 <sys_open+0xc0>
      return -1;
    802054de:	557d                	li	a0,-1
    802054e0:	b74d                	j	80205482 <sys_open+0xc0>
      return -1;
    802054e2:	557d                	li	a0,-1
    802054e4:	bf79                	j	80205482 <sys_open+0xc0>
      fileclose(f);
    802054e6:	854e                	mv	a0,s3
    802054e8:	fffff097          	auipc	ra,0xfffff
    802054ec:	e92080e7          	jalr	-366(ra) # 8020437a <fileclose>
    eunlock(ep);
    802054f0:	854a                	mv	a0,s2
    802054f2:	00002097          	auipc	ra,0x2
    802054f6:	1b2080e7          	jalr	434(ra) # 802076a4 <eunlock>
    eput(ep);
    802054fa:	854a                	mv	a0,s2
    802054fc:	00002097          	auipc	ra,0x2
    80205500:	1f6080e7          	jalr	502(ra) # 802076f2 <eput>
    return -1;
    80205504:	557d                	li	a0,-1
    80205506:	bfb5                	j	80205482 <sys_open+0xc0>

0000000080205508 <sys_mkdir>:
{
    80205508:	7169                	addi	sp,sp,-304
    8020550a:	f606                	sd	ra,296(sp)
    8020550c:	f222                	sd	s0,288(sp)
    8020550e:	ee26                	sd	s1,280(sp)
    80205510:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80205512:	10400613          	li	a2,260
    80205516:	ed840593          	addi	a1,s0,-296
    8020551a:	4501                	li	a0,0
    8020551c:	ffffe097          	auipc	ra,0xffffe
    80205520:	e76080e7          	jalr	-394(ra) # 80203392 <argstr>
    return -1;
    80205524:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80205526:	02054663          	bltz	a0,80205552 <sys_mkdir+0x4a>
    8020552a:	4601                	li	a2,0
    8020552c:	4585                	li	a1,1
    8020552e:	ed840513          	addi	a0,s0,-296
    80205532:	00000097          	auipc	ra,0x0
    80205536:	dbe080e7          	jalr	-578(ra) # 802052f0 <create>
    8020553a:	84aa                	mv	s1,a0
    8020553c:	c10d                	beqz	a0,8020555e <sys_mkdir+0x56>
  eunlock(ep);
    8020553e:	00002097          	auipc	ra,0x2
    80205542:	166080e7          	jalr	358(ra) # 802076a4 <eunlock>
  eput(ep);
    80205546:	8526                	mv	a0,s1
    80205548:	00002097          	auipc	ra,0x2
    8020554c:	1aa080e7          	jalr	426(ra) # 802076f2 <eput>
  return 0;
    80205550:	4781                	li	a5,0
}
    80205552:	853e                	mv	a0,a5
    80205554:	70b2                	ld	ra,296(sp)
    80205556:	7412                	ld	s0,288(sp)
    80205558:	64f2                	ld	s1,280(sp)
    8020555a:	6155                	addi	sp,sp,304
    8020555c:	8082                	ret
    return -1;
    8020555e:	57fd                	li	a5,-1
    80205560:	bfcd                	j	80205552 <sys_mkdir+0x4a>

0000000080205562 <sys_chdir>:
{
    80205562:	7169                	addi	sp,sp,-304
    80205564:	f606                	sd	ra,296(sp)
    80205566:	f222                	sd	s0,288(sp)
    80205568:	ee26                	sd	s1,280(sp)
    8020556a:	ea4a                	sd	s2,272(sp)
    8020556c:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    8020556e:	ffffc097          	auipc	ra,0xffffc
    80205572:	660080e7          	jalr	1632(ra) # 80201bce <myproc>
    80205576:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205578:	10400613          	li	a2,260
    8020557c:	ed840593          	addi	a1,s0,-296
    80205580:	4501                	li	a0,0
    80205582:	ffffe097          	auipc	ra,0xffffe
    80205586:	e10080e7          	jalr	-496(ra) # 80203392 <argstr>
    return -1;
    8020558a:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    8020558c:	04054063          	bltz	a0,802055cc <sys_chdir+0x6a>
    80205590:	ed840513          	addi	a0,s0,-296
    80205594:	00003097          	auipc	ra,0x3
    80205598:	868080e7          	jalr	-1944(ra) # 80207dfc <ename>
    8020559c:	84aa                	mv	s1,a0
    8020559e:	c931                	beqz	a0,802055f2 <sys_chdir+0x90>
  elock(ep);
    802055a0:	00002097          	auipc	ra,0x2
    802055a4:	0ce080e7          	jalr	206(ra) # 8020766e <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    802055a8:	1004c783          	lbu	a5,256(s1)
    802055ac:	8bc1                	andi	a5,a5,16
    802055ae:	c795                	beqz	a5,802055da <sys_chdir+0x78>
  eunlock(ep);
    802055b0:	8526                	mv	a0,s1
    802055b2:	00002097          	auipc	ra,0x2
    802055b6:	0f2080e7          	jalr	242(ra) # 802076a4 <eunlock>
  eput(p->cwd);
    802055ba:	44893503          	ld	a0,1096(s2)
    802055be:	00002097          	auipc	ra,0x2
    802055c2:	134080e7          	jalr	308(ra) # 802076f2 <eput>
  p->cwd = ep;
    802055c6:	44993423          	sd	s1,1096(s2)
  return 0;
    802055ca:	4781                	li	a5,0
}
    802055cc:	853e                	mv	a0,a5
    802055ce:	70b2                	ld	ra,296(sp)
    802055d0:	7412                	ld	s0,288(sp)
    802055d2:	64f2                	ld	s1,280(sp)
    802055d4:	6952                	ld	s2,272(sp)
    802055d6:	6155                	addi	sp,sp,304
    802055d8:	8082                	ret
    eunlock(ep);
    802055da:	8526                	mv	a0,s1
    802055dc:	00002097          	auipc	ra,0x2
    802055e0:	0c8080e7          	jalr	200(ra) # 802076a4 <eunlock>
    eput(ep);
    802055e4:	8526                	mv	a0,s1
    802055e6:	00002097          	auipc	ra,0x2
    802055ea:	10c080e7          	jalr	268(ra) # 802076f2 <eput>
    return -1;
    802055ee:	57fd                	li	a5,-1
    802055f0:	bff1                	j	802055cc <sys_chdir+0x6a>
    return -1;
    802055f2:	57fd                	li	a5,-1
    802055f4:	bfe1                	j	802055cc <sys_chdir+0x6a>

00000000802055f6 <sys_pipe>:
{
    802055f6:	7139                	addi	sp,sp,-64
    802055f8:	fc06                	sd	ra,56(sp)
    802055fa:	f822                	sd	s0,48(sp)
    802055fc:	f426                	sd	s1,40(sp)
    802055fe:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80205600:	ffffc097          	auipc	ra,0xffffc
    80205604:	5ce080e7          	jalr	1486(ra) # 80201bce <myproc>
    80205608:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    8020560a:	fd840593          	addi	a1,s0,-40
    8020560e:	4501                	li	a0,0
    80205610:	ffffe097          	auipc	ra,0xffffe
    80205614:	d60080e7          	jalr	-672(ra) # 80203370 <argaddr>
    return -1;
    80205618:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    8020561a:	0c054e63          	bltz	a0,802056f6 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    8020561e:	fc840593          	addi	a1,s0,-56
    80205622:	fd040513          	addi	a0,s0,-48
    80205626:	fffff097          	auipc	ra,0xfffff
    8020562a:	0e2080e7          	jalr	226(ra) # 80204708 <pipealloc>
    return -1;
    8020562e:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80205630:	0c054363          	bltz	a0,802056f6 <sys_pipe+0x100>
  fd0 = -1;
    80205634:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80205638:	fd043503          	ld	a0,-48(s0)
    8020563c:	00000097          	auipc	ra,0x0
    80205640:	8a4080e7          	jalr	-1884(ra) # 80204ee0 <fdalloc>
    80205644:	fca42223          	sw	a0,-60(s0)
    80205648:	08054a63          	bltz	a0,802056dc <sys_pipe+0xe6>
    8020564c:	fc843503          	ld	a0,-56(s0)
    80205650:	00000097          	auipc	ra,0x0
    80205654:	890080e7          	jalr	-1904(ra) # 80204ee0 <fdalloc>
    80205658:	fca42023          	sw	a0,-64(s0)
    8020565c:	06054763          	bltz	a0,802056ca <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205660:	4611                	li	a2,4
    80205662:	fc440593          	addi	a1,s0,-60
    80205666:	fd843503          	ld	a0,-40(s0)
    8020566a:	ffffc097          	auipc	ra,0xffffc
    8020566e:	d1e080e7          	jalr	-738(ra) # 80201388 <copyout2>
    80205672:	00054f63          	bltz	a0,80205690 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205676:	4611                	li	a2,4
    80205678:	fc040593          	addi	a1,s0,-64
    8020567c:	fd843503          	ld	a0,-40(s0)
    80205680:	0511                	addi	a0,a0,4
    80205682:	ffffc097          	auipc	ra,0xffffc
    80205686:	d06080e7          	jalr	-762(ra) # 80201388 <copyout2>
  return 0;
    8020568a:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8020568c:	06055563          	bgez	a0,802056f6 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80205690:	fc442783          	lw	a5,-60(s0)
    80205694:	07e9                	addi	a5,a5,26
    80205696:	078e                	slli	a5,a5,0x3
    80205698:	97a6                	add	a5,a5,s1
    8020569a:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    8020569e:	fc042783          	lw	a5,-64(s0)
    802056a2:	07e9                	addi	a5,a5,26
    802056a4:	078e                	slli	a5,a5,0x3
    802056a6:	00f48533          	add	a0,s1,a5
    802056aa:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    802056ae:	fd043503          	ld	a0,-48(s0)
    802056b2:	fffff097          	auipc	ra,0xfffff
    802056b6:	cc8080e7          	jalr	-824(ra) # 8020437a <fileclose>
    fileclose(wf);
    802056ba:	fc843503          	ld	a0,-56(s0)
    802056be:	fffff097          	auipc	ra,0xfffff
    802056c2:	cbc080e7          	jalr	-836(ra) # 8020437a <fileclose>
    return -1;
    802056c6:	57fd                	li	a5,-1
    802056c8:	a03d                	j	802056f6 <sys_pipe+0x100>
    if(fd0 >= 0)
    802056ca:	fc442783          	lw	a5,-60(s0)
    802056ce:	0007c763          	bltz	a5,802056dc <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    802056d2:	07e9                	addi	a5,a5,26
    802056d4:	078e                	slli	a5,a5,0x3
    802056d6:	97a6                	add	a5,a5,s1
    802056d8:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    802056dc:	fd043503          	ld	a0,-48(s0)
    802056e0:	fffff097          	auipc	ra,0xfffff
    802056e4:	c9a080e7          	jalr	-870(ra) # 8020437a <fileclose>
    fileclose(wf);
    802056e8:	fc843503          	ld	a0,-56(s0)
    802056ec:	fffff097          	auipc	ra,0xfffff
    802056f0:	c8e080e7          	jalr	-882(ra) # 8020437a <fileclose>
    return -1;
    802056f4:	57fd                	li	a5,-1
}
    802056f6:	853e                	mv	a0,a5
    802056f8:	70e2                	ld	ra,56(sp)
    802056fa:	7442                	ld	s0,48(sp)
    802056fc:	74a2                	ld	s1,40(sp)
    802056fe:	6121                	addi	sp,sp,64
    80205700:	8082                	ret

0000000080205702 <sys_dev>:
{
    80205702:	7179                	addi	sp,sp,-48
    80205704:	f406                	sd	ra,40(sp)
    80205706:	f022                	sd	s0,32(sp)
    80205708:	ec26                	sd	s1,24(sp)
    8020570a:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    8020570c:	fdc40593          	addi	a1,s0,-36
    80205710:	4501                	li	a0,0
    80205712:	ffffe097          	auipc	ra,0xffffe
    80205716:	bfc080e7          	jalr	-1028(ra) # 8020330e <argint>
    8020571a:	08054a63          	bltz	a0,802057ae <sys_dev+0xac>
    8020571e:	fd840593          	addi	a1,s0,-40
    80205722:	4505                	li	a0,1
    80205724:	ffffe097          	auipc	ra,0xffffe
    80205728:	bea080e7          	jalr	-1046(ra) # 8020330e <argint>
    8020572c:	08054763          	bltz	a0,802057ba <sys_dev+0xb8>
    80205730:	fd440593          	addi	a1,s0,-44
    80205734:	4509                	li	a0,2
    80205736:	ffffe097          	auipc	ra,0xffffe
    8020573a:	bd8080e7          	jalr	-1064(ra) # 8020330e <argint>
    8020573e:	08054063          	bltz	a0,802057be <sys_dev+0xbc>
  if(omode & O_CREATE){
    80205742:	fdc42783          	lw	a5,-36(s0)
    80205746:	2007f793          	andi	a5,a5,512
    8020574a:	ebb1                	bnez	a5,8020579e <sys_dev+0x9c>
  if(major < 0 || major >= NDEV)
    8020574c:	fd842703          	lw	a4,-40(s0)
    80205750:	47a5                	li	a5,9
    return -1;
    80205752:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80205754:	04e7ee63          	bltu	a5,a4,802057b0 <sys_dev+0xae>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205758:	fffff097          	auipc	ra,0xfffff
    8020575c:	b66080e7          	jalr	-1178(ra) # 802042be <filealloc>
    80205760:	84aa                	mv	s1,a0
    80205762:	c125                	beqz	a0,802057c2 <sys_dev+0xc0>
    80205764:	fffff097          	auipc	ra,0xfffff
    80205768:	77c080e7          	jalr	1916(ra) # 80204ee0 <fdalloc>
    8020576c:	04054d63          	bltz	a0,802057c6 <sys_dev+0xc4>
  f->type = FD_DEVICE;
    80205770:	478d                	li	a5,3
    80205772:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80205774:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205778:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    8020577c:	fd842783          	lw	a5,-40(s0)
    80205780:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80205784:	fdc42783          	lw	a5,-36(s0)
    80205788:	0017c713          	xori	a4,a5,1
    8020578c:	8b05                	andi	a4,a4,1
    8020578e:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205792:	8b8d                	andi	a5,a5,3
    80205794:	00f037b3          	snez	a5,a5
    80205798:	00f484a3          	sb	a5,9(s1)
  return fd;
    8020579c:	a811                	j	802057b0 <sys_dev+0xae>
    panic("dev file on FAT");
    8020579e:	00005517          	auipc	a0,0x5
    802057a2:	68250513          	addi	a0,a0,1666 # 8020ae20 <digits+0xaa0>
    802057a6:	ffffb097          	auipc	ra,0xffffb
    802057aa:	99e080e7          	jalr	-1634(ra) # 80200144 <panic>
    return -1;
    802057ae:	557d                	li	a0,-1
}
    802057b0:	70a2                	ld	ra,40(sp)
    802057b2:	7402                	ld	s0,32(sp)
    802057b4:	64e2                	ld	s1,24(sp)
    802057b6:	6145                	addi	sp,sp,48
    802057b8:	8082                	ret
    return -1;
    802057ba:	557d                	li	a0,-1
    802057bc:	bfd5                	j	802057b0 <sys_dev+0xae>
    802057be:	557d                	li	a0,-1
    802057c0:	bfc5                	j	802057b0 <sys_dev+0xae>
    return -1;
    802057c2:	557d                	li	a0,-1
    802057c4:	b7f5                	j	802057b0 <sys_dev+0xae>
      fileclose(f);
    802057c6:	8526                	mv	a0,s1
    802057c8:	fffff097          	auipc	ra,0xfffff
    802057cc:	bb2080e7          	jalr	-1102(ra) # 8020437a <fileclose>
    return -1;
    802057d0:	557d                	li	a0,-1
    802057d2:	bff9                	j	802057b0 <sys_dev+0xae>

00000000802057d4 <sys_readdir>:
{
    802057d4:	1101                	addi	sp,sp,-32
    802057d6:	ec06                	sd	ra,24(sp)
    802057d8:	e822                	sd	s0,16(sp)
    802057da:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802057dc:	fe840613          	addi	a2,s0,-24
    802057e0:	4581                	li	a1,0
    802057e2:	4501                	li	a0,0
    802057e4:	fffff097          	auipc	ra,0xfffff
    802057e8:	692080e7          	jalr	1682(ra) # 80204e76 <argfd>
    return -1;
    802057ec:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802057ee:	02054563          	bltz	a0,80205818 <sys_readdir+0x44>
    802057f2:	fe040593          	addi	a1,s0,-32
    802057f6:	4505                	li	a0,1
    802057f8:	ffffe097          	auipc	ra,0xffffe
    802057fc:	b78080e7          	jalr	-1160(ra) # 80203370 <argaddr>
    return -1;
    80205800:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205802:	00054b63          	bltz	a0,80205818 <sys_readdir+0x44>
  return dirnext(f, p);
    80205806:	fe043583          	ld	a1,-32(s0)
    8020580a:	fe843503          	ld	a0,-24(s0)
    8020580e:	fffff097          	auipc	ra,0xfffff
    80205812:	e18080e7          	jalr	-488(ra) # 80204626 <dirnext>
    80205816:	87aa                	mv	a5,a0
}
    80205818:	853e                	mv	a0,a5
    8020581a:	60e2                	ld	ra,24(sp)
    8020581c:	6442                	ld	s0,16(sp)
    8020581e:	6105                	addi	sp,sp,32
    80205820:	8082                	ret

0000000080205822 <sys_getdents>:
{
    80205822:	cf010113          	addi	sp,sp,-784
    80205826:	30113423          	sd	ra,776(sp)
    8020582a:	30813023          	sd	s0,768(sp)
    8020582e:	2e913c23          	sd	s1,760(sp)
    80205832:	2f213823          	sd	s2,752(sp)
    80205836:	2f313423          	sd	s3,744(sp)
    8020583a:	2f413023          	sd	s4,736(sp)
    8020583e:	2d513c23          	sd	s5,728(sp)
    80205842:	2d613823          	sd	s6,720(sp)
    80205846:	2d713423          	sd	s7,712(sp)
    8020584a:	2d813023          	sd	s8,704(sp)
    8020584e:	2b913c23          	sd	s9,696(sp)
    80205852:	2ba13823          	sd	s10,688(sp)
    80205856:	2bb13423          	sd	s11,680(sp)
    8020585a:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    8020585c:	f8840613          	addi	a2,s0,-120
    80205860:	4581                	li	a1,0
    80205862:	4501                	li	a0,0
    80205864:	fffff097          	auipc	ra,0xfffff
    80205868:	612080e7          	jalr	1554(ra) # 80204e76 <argfd>
    return -1;
    8020586c:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    8020586e:	14054763          	bltz	a0,802059bc <sys_getdents+0x19a>
    80205872:	f8040593          	addi	a1,s0,-128
    80205876:	4505                	li	a0,1
    80205878:	ffffe097          	auipc	ra,0xffffe
    8020587c:	af8080e7          	jalr	-1288(ra) # 80203370 <argaddr>
    80205880:	12054e63          	bltz	a0,802059bc <sys_getdents+0x19a>
    80205884:	f7c40593          	addi	a1,s0,-132
    80205888:	4509                	li	a0,2
    8020588a:	ffffe097          	auipc	ra,0xffffe
    8020588e:	a84080e7          	jalr	-1404(ra) # 8020330e <argint>
    80205892:	16054363          	bltz	a0,802059f8 <sys_getdents+0x1d6>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205896:	f7c42783          	lw	a5,-132(s0)
    8020589a:	16f05163          	blez	a5,802059fc <sys_getdents+0x1da>
    8020589e:	f8843483          	ld	s1,-120(s0)
    802058a2:	0084c783          	lbu	a5,8(s1)
    802058a6:	10078b63          	beqz	a5,802059bc <sys_getdents+0x19a>
    802058aa:	6c88                	ld	a0,24(s1)
    802058ac:	10054783          	lbu	a5,256(a0)
    802058b0:	8bc1                	andi	a5,a5,16
    802058b2:	10078563          	beqz	a5,802059bc <sys_getdents+0x19a>
  elock(f->ep);
    802058b6:	00002097          	auipc	ra,0x2
    802058ba:	db8080e7          	jalr	-584(ra) # 8020766e <elock>
  int used = 0;
    802058be:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    802058c0:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802058c4:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    802058c8:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    802058ca:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    802058ce:	4c11                	li	s8,4
    802058d0:	4ca1                	li	s9,8
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    802058d2:	d0b40b93          	addi	s7,s0,-757
    802058d6:	a865                	j	8020598e <sys_getdents+0x16c>
      f->off += count * 32;
    802058d8:	cf442783          	lw	a5,-780(s0)
    802058dc:	0057979b          	slliw	a5,a5,0x5
    802058e0:	5098                	lw	a4,32(s1)
    802058e2:	9fb9                	addw	a5,a5,a4
    802058e4:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802058e6:	86ce                	mv	a3,s3
    802058e8:	5090                	lw	a2,32(s1)
    802058ea:	85ca                	mv	a1,s2
    802058ec:	6c88                	ld	a0,24(s1)
    802058ee:	00002097          	auipc	ra,0x2
    802058f2:	f6a080e7          	jalr	-150(ra) # 80207858 <enext>
    802058f6:	d16d                	beqz	a0,802058d8 <sys_getdents+0xb6>
    if(ret == -1)
    802058f8:	0b650d63          	beq	a0,s6,802059b2 <sys_getdents+0x190>
    int namelen = strlen(de.filename);
    802058fc:	854a                	mv	a0,s2
    802058fe:	ffffb097          	auipc	ra,0xffffb
    80205902:	fe8080e7          	jalr	-24(ra) # 802008e6 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    80205906:	01b50d1b          	addiw	s10,a0,27
    8020590a:	ff8d7d13          	andi	s10,s10,-8
    8020590e:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    80205912:	01aa0d3b          	addw	s10,s4,s10
    80205916:	f7c42783          	lw	a5,-132(s0)
    8020591a:	09a7cc63          	blt	a5,s10,802059b2 <sys_getdents+0x190>
    memset(&out, 0, sizeof(out));
    8020591e:	11800613          	li	a2,280
    80205922:	4581                	li	a1,0
    80205924:	8556                	mv	a0,s5
    80205926:	ffffb097          	auipc	ra,0xffffb
    8020592a:	e3c080e7          	jalr	-452(ra) # 80200762 <memset>
    out.d_ino = f->off / 32 + 1;
    8020592e:	5098                	lw	a4,32(s1)
    80205930:	0057579b          	srliw	a5,a4,0x5
    80205934:	2785                	addiw	a5,a5,1
    80205936:	1782                	slli	a5,a5,0x20
    80205938:	9381                	srli	a5,a5,0x20
    8020593a:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    8020593e:	cf442783          	lw	a5,-780(s0)
    80205942:	0057979b          	slliw	a5,a5,0x5
    80205946:	9fb9                	addw	a5,a5,a4
    80205948:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    8020594a:	1782                	slli	a5,a5,0x20
    8020594c:	9381                	srli	a5,a5,0x20
    8020594e:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    80205952:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205956:	f1044783          	lbu	a5,-240(s0)
    8020595a:	8bc1                	andi	a5,a5,16
    8020595c:	8762                	mv	a4,s8
    8020595e:	e391                	bnez	a5,80205962 <sys_getdents+0x140>
    80205960:	8766                	mv	a4,s9
    80205962:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205966:	10000613          	li	a2,256
    8020596a:	85ca                	mv	a1,s2
    8020596c:	855e                	mv	a0,s7
    8020596e:	ffffb097          	auipc	ra,0xffffb
    80205972:	f46080e7          	jalr	-186(ra) # 802008b4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    80205976:	866e                	mv	a2,s11
    80205978:	85d6                	mv	a1,s5
    8020597a:	f8043503          	ld	a0,-128(s0)
    8020597e:	9552                	add	a0,a0,s4
    80205980:	ffffc097          	auipc	ra,0xffffc
    80205984:	a08080e7          	jalr	-1528(ra) # 80201388 <copyout2>
    80205988:	00054e63          	bltz	a0,802059a4 <sys_getdents+0x182>
    used += reclen;
    8020598c:	8a6a                	mv	s4,s10
    int count = 0;
    8020598e:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    80205992:	16800613          	li	a2,360
    80205996:	4581                	li	a1,0
    80205998:	854a                	mv	a0,s2
    8020599a:	ffffb097          	auipc	ra,0xffffb
    8020599e:	dc8080e7          	jalr	-568(ra) # 80200762 <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802059a2:	b791                	j	802058e6 <sys_getdents+0xc4>
      eunlock(f->ep);
    802059a4:	6c88                	ld	a0,24(s1)
    802059a6:	00002097          	auipc	ra,0x2
    802059aa:	cfe080e7          	jalr	-770(ra) # 802076a4 <eunlock>
      return -1;
    802059ae:	5a7d                	li	s4,-1
    802059b0:	a031                	j	802059bc <sys_getdents+0x19a>
  eunlock(f->ep);
    802059b2:	6c88                	ld	a0,24(s1)
    802059b4:	00002097          	auipc	ra,0x2
    802059b8:	cf0080e7          	jalr	-784(ra) # 802076a4 <eunlock>
}
    802059bc:	8552                	mv	a0,s4
    802059be:	30813083          	ld	ra,776(sp)
    802059c2:	30013403          	ld	s0,768(sp)
    802059c6:	2f813483          	ld	s1,760(sp)
    802059ca:	2f013903          	ld	s2,752(sp)
    802059ce:	2e813983          	ld	s3,744(sp)
    802059d2:	2e013a03          	ld	s4,736(sp)
    802059d6:	2d813a83          	ld	s5,728(sp)
    802059da:	2d013b03          	ld	s6,720(sp)
    802059de:	2c813b83          	ld	s7,712(sp)
    802059e2:	2c013c03          	ld	s8,704(sp)
    802059e6:	2b813c83          	ld	s9,696(sp)
    802059ea:	2b013d03          	ld	s10,688(sp)
    802059ee:	2a813d83          	ld	s11,680(sp)
    802059f2:	31010113          	addi	sp,sp,784
    802059f6:	8082                	ret
    return -1;
    802059f8:	5a7d                	li	s4,-1
    802059fa:	b7c9                	j	802059bc <sys_getdents+0x19a>
    return -1;
    802059fc:	5a7d                	li	s4,-1
    802059fe:	bf7d                	j	802059bc <sys_getdents+0x19a>

0000000080205a00 <sys_getcwd>:
sys_getcwd(void) {
    80205a00:	714d                	addi	sp,sp,-336
    80205a02:	e686                	sd	ra,328(sp)
    80205a04:	e2a2                	sd	s0,320(sp)
    80205a06:	fe26                	sd	s1,312(sp)
    80205a08:	fa4a                	sd	s2,304(sp)
    80205a0a:	f64e                	sd	s3,296(sp)
    80205a0c:	f252                	sd	s4,288(sp)
    80205a0e:	ee56                	sd	s5,280(sp)
    80205a10:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a12:	fb840593          	addi	a1,s0,-72
    80205a16:	4501                	li	a0,0
    80205a18:	ffffe097          	auipc	ra,0xffffe
    80205a1c:	958080e7          	jalr	-1704(ra) # 80203370 <argaddr>
    return 0;
    80205a20:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a22:	0a054663          	bltz	a0,80205ace <sys_getcwd+0xce>
    80205a26:	fb440593          	addi	a1,s0,-76
    80205a2a:	4505                	li	a0,1
    80205a2c:	ffffe097          	auipc	ra,0xffffe
    80205a30:	8e2080e7          	jalr	-1822(ra) # 8020330e <argint>
    return 0;
    80205a34:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a36:	08054c63          	bltz	a0,80205ace <sys_getcwd+0xce>
  struct dirent* de = myproc()->cwd;
    80205a3a:	ffffc097          	auipc	ra,0xffffc
    80205a3e:	194080e7          	jalr	404(ra) # 80201bce <myproc>
    80205a42:	44853483          	ld	s1,1096(a0)
  *s = '\0';
    80205a46:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205a4a:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80205a4e:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205a52:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205a56:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205a5a:	cf95                	beqz	a5,80205a96 <sys_getcwd+0x96>
      int len = strlen(de->filename);
    80205a5c:	8526                	mv	a0,s1
    80205a5e:	ffffb097          	auipc	ra,0xffffb
    80205a62:	e88080e7          	jalr	-376(ra) # 802008e6 <strlen>
      s -= len;
    80205a66:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205a6a:	09496b63          	bltu	s2,s4,80205b00 <sys_getcwd+0x100>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205a6e:	0005061b          	sext.w	a2,a0
    80205a72:	85a6                	mv	a1,s1
    80205a74:	854a                	mv	a0,s2
    80205a76:	ffffb097          	auipc	ra,0xffffb
    80205a7a:	d48080e7          	jalr	-696(ra) # 802007be <memmove>
      s--;
    80205a7e:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205a82:	0949e163          	bltu	s3,s4,80205b04 <sys_getcwd+0x104>
      *s = '/'; // 加上分隔符
    80205a86:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205a8a:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205a8e:	1204b783          	ld	a5,288(s1)
    80205a92:	f7e9                	bnez	a5,80205a5c <sys_getcwd+0x5c>
    80205a94:	a039                	j	80205aa2 <sys_getcwd+0xa2>
    *s = '/';
    80205a96:	02f00793          	li	a5,47
    80205a9a:	faf40923          	sb	a5,-78(s0)
    s--;
    80205a9e:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205aa2:	854e                	mv	a0,s3
    80205aa4:	ffffb097          	auipc	ra,0xffffb
    80205aa8:	e42080e7          	jalr	-446(ra) # 802008e6 <strlen>
    80205aac:	0015061b          	addiw	a2,a0,1
    80205ab0:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205ab4:	8626                	mv	a2,s1
    80205ab6:	85ce                	mv	a1,s3
    80205ab8:	eb040513          	addi	a0,s0,-336
    80205abc:	ffffb097          	auipc	ra,0xffffb
    80205ac0:	d02080e7          	jalr	-766(ra) # 802007be <memmove>
  if (actual_len > size) {
    80205ac4:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205ac8:	4781                	li	a5,0
  if (actual_len > size) {
    80205aca:	00975c63          	bge	a4,s1,80205ae2 <sys_getcwd+0xe2>
}
    80205ace:	853e                	mv	a0,a5
    80205ad0:	60b6                	ld	ra,328(sp)
    80205ad2:	6416                	ld	s0,320(sp)
    80205ad4:	74f2                	ld	s1,312(sp)
    80205ad6:	7952                	ld	s2,304(sp)
    80205ad8:	79b2                	ld	s3,296(sp)
    80205ada:	7a12                	ld	s4,288(sp)
    80205adc:	6af2                	ld	s5,280(sp)
    80205ade:	6171                	addi	sp,sp,336
    80205ae0:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80205ae2:	8626                	mv	a2,s1
    80205ae4:	eb040593          	addi	a1,s0,-336
    80205ae8:	fb843503          	ld	a0,-72(s0)
    80205aec:	ffffc097          	auipc	ra,0xffffc
    80205af0:	89c080e7          	jalr	-1892(ra) # 80201388 <copyout2>
    return 0;
    80205af4:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80205af6:	fc054ce3          	bltz	a0,80205ace <sys_getcwd+0xce>
  return addr;
    80205afa:	fb843783          	ld	a5,-72(s0)
    80205afe:	bfc1                	j	80205ace <sys_getcwd+0xce>
        return 0;
    80205b00:	4781                	li	a5,0
    80205b02:	b7f1                	j	80205ace <sys_getcwd+0xce>
        return 0;
    80205b04:	4781                	li	a5,0
    80205b06:	b7e1                	j	80205ace <sys_getcwd+0xce>

0000000080205b08 <sys_remove>:
{
    80205b08:	7169                	addi	sp,sp,-304
    80205b0a:	f606                	sd	ra,296(sp)
    80205b0c:	f222                	sd	s0,288(sp)
    80205b0e:	ee26                	sd	s1,280(sp)
    80205b10:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205b12:	10400613          	li	a2,260
    80205b16:	ed840593          	addi	a1,s0,-296
    80205b1a:	4501                	li	a0,0
    80205b1c:	ffffe097          	auipc	ra,0xffffe
    80205b20:	876080e7          	jalr	-1930(ra) # 80203392 <argstr>
    80205b24:	0ca05c63          	blez	a0,80205bfc <sys_remove+0xf4>
  char *s = path + len - 1;
    80205b28:	157d                	addi	a0,a0,-1
    80205b2a:	ed840713          	addi	a4,s0,-296
    80205b2e:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205b32:	02f00693          	li	a3,47
    80205b36:	863a                	mv	a2,a4
    80205b38:	00e7e963          	bltu	a5,a4,80205b4a <sys_remove+0x42>
    80205b3c:	0007c703          	lbu	a4,0(a5)
    80205b40:	06d71c63          	bne	a4,a3,80205bb8 <sys_remove+0xb0>
    s--;
    80205b44:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205b46:	fec7fbe3          	bgeu	a5,a2,80205b3c <sys_remove+0x34>
  if((ep = ename(path)) == NULL){
    80205b4a:	ed840513          	addi	a0,s0,-296
    80205b4e:	00002097          	auipc	ra,0x2
    80205b52:	2ae080e7          	jalr	686(ra) # 80207dfc <ename>
    80205b56:	84aa                	mv	s1,a0
    80205b58:	c555                	beqz	a0,80205c04 <sys_remove+0xfc>
  elock(ep);
    80205b5a:	00002097          	auipc	ra,0x2
    80205b5e:	b14080e7          	jalr	-1260(ra) # 8020766e <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205b62:	1004c783          	lbu	a5,256(s1)
    80205b66:	8bc1                	andi	a5,a5,16
    80205b68:	c799                	beqz	a5,80205b76 <sys_remove+0x6e>
    80205b6a:	8526                	mv	a0,s1
    80205b6c:	fffff097          	auipc	ra,0xfffff
    80205b70:	3b8080e7          	jalr	952(ra) # 80204f24 <isdirempty>
    80205b74:	c925                	beqz	a0,80205be4 <sys_remove+0xdc>
  elock(ep->parent);      // Will this lead to deadlock?
    80205b76:	1204b503          	ld	a0,288(s1)
    80205b7a:	00002097          	auipc	ra,0x2
    80205b7e:	af4080e7          	jalr	-1292(ra) # 8020766e <elock>
  eremove(ep);
    80205b82:	8526                	mv	a0,s1
    80205b84:	00002097          	auipc	ra,0x2
    80205b88:	9b6080e7          	jalr	-1610(ra) # 8020753a <eremove>
  eunlock(ep->parent);
    80205b8c:	1204b503          	ld	a0,288(s1)
    80205b90:	00002097          	auipc	ra,0x2
    80205b94:	b14080e7          	jalr	-1260(ra) # 802076a4 <eunlock>
  eunlock(ep);
    80205b98:	8526                	mv	a0,s1
    80205b9a:	00002097          	auipc	ra,0x2
    80205b9e:	b0a080e7          	jalr	-1270(ra) # 802076a4 <eunlock>
  eput(ep);
    80205ba2:	8526                	mv	a0,s1
    80205ba4:	00002097          	auipc	ra,0x2
    80205ba8:	b4e080e7          	jalr	-1202(ra) # 802076f2 <eput>
  return 0;
    80205bac:	4501                	li	a0,0
}
    80205bae:	70b2                	ld	ra,296(sp)
    80205bb0:	7412                	ld	s0,288(sp)
    80205bb2:	64f2                	ld	s1,280(sp)
    80205bb4:	6155                	addi	sp,sp,304
    80205bb6:	8082                	ret
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205bb8:	ed840713          	addi	a4,s0,-296
    80205bbc:	f8e7e7e3          	bltu	a5,a4,80205b4a <sys_remove+0x42>
    80205bc0:	0007c683          	lbu	a3,0(a5)
    80205bc4:	02e00713          	li	a4,46
    80205bc8:	f8e691e3          	bne	a3,a4,80205b4a <sys_remove+0x42>
    80205bcc:	ed840713          	addi	a4,s0,-296
    80205bd0:	02e78863          	beq	a5,a4,80205c00 <sys_remove+0xf8>
    80205bd4:	fff7c703          	lbu	a4,-1(a5)
    80205bd8:	02f00793          	li	a5,47
    80205bdc:	f6f717e3          	bne	a4,a5,80205b4a <sys_remove+0x42>
    return -1;
    80205be0:	557d                	li	a0,-1
    80205be2:	b7f1                	j	80205bae <sys_remove+0xa6>
      eunlock(ep);
    80205be4:	8526                	mv	a0,s1
    80205be6:	00002097          	auipc	ra,0x2
    80205bea:	abe080e7          	jalr	-1346(ra) # 802076a4 <eunlock>
      eput(ep);
    80205bee:	8526                	mv	a0,s1
    80205bf0:	00002097          	auipc	ra,0x2
    80205bf4:	b02080e7          	jalr	-1278(ra) # 802076f2 <eput>
      return -1;
    80205bf8:	557d                	li	a0,-1
    80205bfa:	bf55                	j	80205bae <sys_remove+0xa6>
    return -1;
    80205bfc:	557d                	li	a0,-1
    80205bfe:	bf45                	j	80205bae <sys_remove+0xa6>
    return -1;
    80205c00:	557d                	li	a0,-1
    80205c02:	b775                	j	80205bae <sys_remove+0xa6>
    return -1;
    80205c04:	557d                	li	a0,-1
    80205c06:	b765                	j	80205bae <sys_remove+0xa6>

0000000080205c08 <sys_rename>:
{
    80205c08:	db010113          	addi	sp,sp,-592
    80205c0c:	24113423          	sd	ra,584(sp)
    80205c10:	24813023          	sd	s0,576(sp)
    80205c14:	22913c23          	sd	s1,568(sp)
    80205c18:	23213823          	sd	s2,560(sp)
    80205c1c:	23313423          	sd	s3,552(sp)
    80205c20:	23413023          	sd	s4,544(sp)
    80205c24:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c26:	10400613          	li	a2,260
    80205c2a:	ec840593          	addi	a1,s0,-312
    80205c2e:	4501                	li	a0,0
    80205c30:	ffffd097          	auipc	ra,0xffffd
    80205c34:	762080e7          	jalr	1890(ra) # 80203392 <argstr>
      return -1;
    80205c38:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c3a:	0c054d63          	bltz	a0,80205d14 <sys_rename+0x10c>
    80205c3e:	10400613          	li	a2,260
    80205c42:	dc040593          	addi	a1,s0,-576
    80205c46:	4505                	li	a0,1
    80205c48:	ffffd097          	auipc	ra,0xffffd
    80205c4c:	74a080e7          	jalr	1866(ra) # 80203392 <argstr>
      return -1;
    80205c50:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c52:	0c054163          	bltz	a0,80205d14 <sys_rename+0x10c>
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205c56:	ec840513          	addi	a0,s0,-312
    80205c5a:	00002097          	auipc	ra,0x2
    80205c5e:	1a2080e7          	jalr	418(ra) # 80207dfc <ename>
    80205c62:	84aa                	mv	s1,a0
    80205c64:	1a050f63          	beqz	a0,80205e22 <sys_rename+0x21a>
    80205c68:	ec840593          	addi	a1,s0,-312
    80205c6c:	dc040513          	addi	a0,s0,-576
    80205c70:	00002097          	auipc	ra,0x2
    80205c74:	1aa080e7          	jalr	426(ra) # 80207e1a <enameparent>
    80205c78:	892a                	mv	s2,a0
    80205c7a:	cd35                	beqz	a0,80205cf6 <sys_rename+0xee>
      || (name = formatname(old)) == NULL) {
    80205c7c:	ec840513          	addi	a0,s0,-312
    80205c80:	00001097          	auipc	ra,0x1
    80205c84:	30e080e7          	jalr	782(ra) # 80206f8e <formatname>
    80205c88:	89aa                	mv	s3,a0
    80205c8a:	c535                	beqz	a0,80205cf6 <sys_rename+0xee>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205c8c:	07248563          	beq	s1,s2,80205cf6 <sys_rename+0xee>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205c90:	87ca                	mv	a5,s2
    80205c92:	1207b783          	ld	a5,288(a5)
    80205c96:	c781                	beqz	a5,80205c9e <sys_rename+0x96>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205c98:	fef49de3          	bne	s1,a5,80205c92 <sys_rename+0x8a>
    80205c9c:	a8a9                	j	80205cf6 <sys_rename+0xee>
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80205c9e:	8526                	mv	a0,s1
    80205ca0:	00002097          	auipc	ra,0x2
    80205ca4:	9ce080e7          	jalr	-1586(ra) # 8020766e <elock>
  elock(pdst);
    80205ca8:	854a                	mv	a0,s2
    80205caa:	00002097          	auipc	ra,0x2
    80205cae:	9c4080e7          	jalr	-1596(ra) # 8020766e <elock>
  dst = dirlookup(pdst, name, &off);
    80205cb2:	dbc40613          	addi	a2,s0,-580
    80205cb6:	85ce                	mv	a1,s3
    80205cb8:	854a                	mv	a0,s2
    80205cba:	00002097          	auipc	ra,0x2
    80205cbe:	d28080e7          	jalr	-728(ra) # 802079e2 <dirlookup>
    80205cc2:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205cc4:	c155                	beqz	a0,80205d68 <sys_rename+0x160>
    eunlock(pdst);
    80205cc6:	854a                	mv	a0,s2
    80205cc8:	00002097          	auipc	ra,0x2
    80205ccc:	9dc080e7          	jalr	-1572(ra) # 802076a4 <eunlock>
    if (src == dst) {
    80205cd0:	01448963          	beq	s1,s4,80205ce2 <sys_rename+0xda>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205cd4:	1004c783          	lbu	a5,256(s1)
    80205cd8:	100a4703          	lbu	a4,256(s4)
    80205cdc:	8ff9                	and	a5,a5,a4
    80205cde:	8bc1                	andi	a5,a5,16
    80205ce0:	ebb1                	bnez	a5,80205d34 <sys_rename+0x12c>
    eunlock(src);
    80205ce2:	8526                	mv	a0,s1
    80205ce4:	00002097          	auipc	ra,0x2
    80205ce8:	9c0080e7          	jalr	-1600(ra) # 802076a4 <eunlock>
    eput(dst);
    80205cec:	8552                	mv	a0,s4
    80205cee:	00002097          	auipc	ra,0x2
    80205cf2:	a04080e7          	jalr	-1532(ra) # 802076f2 <eput>
  if (pdst)
    80205cf6:	00090763          	beqz	s2,80205d04 <sys_rename+0xfc>
    eput(pdst);
    80205cfa:	854a                	mv	a0,s2
    80205cfc:	00002097          	auipc	ra,0x2
    80205d00:	9f6080e7          	jalr	-1546(ra) # 802076f2 <eput>
  return -1;
    80205d04:	57fd                	li	a5,-1
  if (src)
    80205d06:	c499                	beqz	s1,80205d14 <sys_rename+0x10c>
    eput(src);
    80205d08:	8526                	mv	a0,s1
    80205d0a:	00002097          	auipc	ra,0x2
    80205d0e:	9e8080e7          	jalr	-1560(ra) # 802076f2 <eput>
  return -1;
    80205d12:	57fd                	li	a5,-1
}
    80205d14:	853e                	mv	a0,a5
    80205d16:	24813083          	ld	ra,584(sp)
    80205d1a:	24013403          	ld	s0,576(sp)
    80205d1e:	23813483          	ld	s1,568(sp)
    80205d22:	23013903          	ld	s2,560(sp)
    80205d26:	22813983          	ld	s3,552(sp)
    80205d2a:	22013a03          	ld	s4,544(sp)
    80205d2e:	25010113          	addi	sp,sp,592
    80205d32:	8082                	ret
      elock(dst);
    80205d34:	8552                	mv	a0,s4
    80205d36:	00002097          	auipc	ra,0x2
    80205d3a:	938080e7          	jalr	-1736(ra) # 8020766e <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205d3e:	8552                	mv	a0,s4
    80205d40:	fffff097          	auipc	ra,0xfffff
    80205d44:	1e4080e7          	jalr	484(ra) # 80204f24 <isdirempty>
    80205d48:	c579                	beqz	a0,80205e16 <sys_rename+0x20e>
      elock(pdst);
    80205d4a:	854a                	mv	a0,s2
    80205d4c:	00002097          	auipc	ra,0x2
    80205d50:	922080e7          	jalr	-1758(ra) # 8020766e <elock>
    eremove(dst);
    80205d54:	8552                	mv	a0,s4
    80205d56:	00001097          	auipc	ra,0x1
    80205d5a:	7e4080e7          	jalr	2020(ra) # 8020753a <eremove>
    eunlock(dst);
    80205d5e:	8552                	mv	a0,s4
    80205d60:	00002097          	auipc	ra,0x2
    80205d64:	944080e7          	jalr	-1724(ra) # 802076a4 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80205d68:	0ff00613          	li	a2,255
    80205d6c:	85ce                	mv	a1,s3
    80205d6e:	8526                	mv	a0,s1
    80205d70:	ffffb097          	auipc	ra,0xffffb
    80205d74:	a4e080e7          	jalr	-1458(ra) # 802007be <memmove>
  emake(pdst, src, off);
    80205d78:	dbc42603          	lw	a2,-580(s0)
    80205d7c:	85a6                	mv	a1,s1
    80205d7e:	854a                	mv	a0,s2
    80205d80:	00001097          	auipc	ra,0x1
    80205d84:	2c6080e7          	jalr	710(ra) # 80207046 <emake>
  if (src->parent != pdst) {
    80205d88:	1204b783          	ld	a5,288(s1)
    80205d8c:	01278d63          	beq	a5,s2,80205da6 <sys_rename+0x19e>
    eunlock(pdst);
    80205d90:	854a                	mv	a0,s2
    80205d92:	00002097          	auipc	ra,0x2
    80205d96:	912080e7          	jalr	-1774(ra) # 802076a4 <eunlock>
    elock(src->parent);
    80205d9a:	1204b503          	ld	a0,288(s1)
    80205d9e:	00002097          	auipc	ra,0x2
    80205da2:	8d0080e7          	jalr	-1840(ra) # 8020766e <elock>
  eremove(src);
    80205da6:	8526                	mv	a0,s1
    80205da8:	00001097          	auipc	ra,0x1
    80205dac:	792080e7          	jalr	1938(ra) # 8020753a <eremove>
  eunlock(src->parent);
    80205db0:	1204b503          	ld	a0,288(s1)
    80205db4:	00002097          	auipc	ra,0x2
    80205db8:	8f0080e7          	jalr	-1808(ra) # 802076a4 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205dbc:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205dc0:	854a                	mv	a0,s2
    80205dc2:	00001097          	auipc	ra,0x1
    80205dc6:	64e080e7          	jalr	1614(ra) # 80207410 <edup>
    80205dca:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205dce:	dbc42783          	lw	a5,-580(s0)
    80205dd2:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205dd6:	4785                	li	a5,1
    80205dd8:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205ddc:	8526                	mv	a0,s1
    80205dde:	00002097          	auipc	ra,0x2
    80205de2:	8c6080e7          	jalr	-1850(ra) # 802076a4 <eunlock>
  eput(psrc);
    80205de6:	854e                	mv	a0,s3
    80205de8:	00002097          	auipc	ra,0x2
    80205dec:	90a080e7          	jalr	-1782(ra) # 802076f2 <eput>
  if (dst) {
    80205df0:	000a0763          	beqz	s4,80205dfe <sys_rename+0x1f6>
    eput(dst);
    80205df4:	8552                	mv	a0,s4
    80205df6:	00002097          	auipc	ra,0x2
    80205dfa:	8fc080e7          	jalr	-1796(ra) # 802076f2 <eput>
  eput(pdst);
    80205dfe:	854a                	mv	a0,s2
    80205e00:	00002097          	auipc	ra,0x2
    80205e04:	8f2080e7          	jalr	-1806(ra) # 802076f2 <eput>
  eput(src);
    80205e08:	8526                	mv	a0,s1
    80205e0a:	00002097          	auipc	ra,0x2
    80205e0e:	8e8080e7          	jalr	-1816(ra) # 802076f2 <eput>
  return 0;
    80205e12:	4781                	li	a5,0
    80205e14:	b701                	j	80205d14 <sys_rename+0x10c>
        eunlock(dst);
    80205e16:	8552                	mv	a0,s4
    80205e18:	00002097          	auipc	ra,0x2
    80205e1c:	88c080e7          	jalr	-1908(ra) # 802076a4 <eunlock>
        goto fail;
    80205e20:	b5c9                	j	80205ce2 <sys_rename+0xda>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205e22:	892a                	mv	s2,a0
  if (dst)
    80205e24:	bdc9                	j	80205cf6 <sys_rename+0xee>

0000000080205e26 <sys_shutdown>:
uint64 sys_shutdown() {
    80205e26:	1141                	addi	sp,sp,-16
    80205e28:	e422                	sd	s0,8(sp)
    80205e2a:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205e2c:	4501                	li	a0,0
    80205e2e:	4581                	li	a1,0
    80205e30:	4601                	li	a2,0
    80205e32:	4681                	li	a3,0
    80205e34:	48a1                	li	a7,8
    80205e36:	00000073          	ecall
}
    80205e3a:	4501                	li	a0,0
    80205e3c:	6422                	ld	s0,8(sp)
    80205e3e:	0141                	addi	sp,sp,16
    80205e40:	8082                	ret

0000000080205e42 <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80205e42:	14050963          	beqz	a0,80205f94 <get_path+0x152>
int get_path(char *path, int fd) {
    80205e46:	dc010113          	addi	sp,sp,-576
    80205e4a:	22113c23          	sd	ra,568(sp)
    80205e4e:	22813823          	sd	s0,560(sp)
    80205e52:	22913423          	sd	s1,552(sp)
    80205e56:	23213023          	sd	s2,544(sp)
    80205e5a:	21313c23          	sd	s3,536(sp)
    80205e5e:	0480                	addi	s0,sp,576
    80205e60:	89aa                	mv	s3,a0
    80205e62:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    80205e64:	00054783          	lbu	a5,0(a0)
    80205e68:	02f00713          	li	a4,47
    80205e6c:	4501                	li	a0,0
    80205e6e:	0ee78d63          	beq	a5,a4,80205f68 <get_path+0x126>

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    80205e72:	02e00613          	li	a2,46
    char *rel = path;
    80205e76:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    80205e78:	02e00693          	li	a3,46
    80205e7c:	00c79b63          	bne	a5,a2,80205e92 <get_path+0x50>
    80205e80:	0014c783          	lbu	a5,1(s1)
    80205e84:	00e79763          	bne	a5,a4,80205e92 <get_path+0x50>
        rel += 2;
    80205e88:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    80205e8a:	0004c783          	lbu	a5,0(s1)
    80205e8e:	fed789e3          	beq	a5,a3,80205e80 <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80205e92:	f9c00793          	li	a5,-100
    80205e96:	0ef90663          	beq	s2,a5,80205f82 <get_path+0x140>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80205e9a:	0009079b          	sext.w	a5,s2
    80205e9e:	06d00713          	li	a4,109
    80205ea2:	0ef76b63          	bltu	a4,a5,80205f98 <get_path+0x156>
        struct file *f = myproc()->ofile[fd];
    80205ea6:	ffffc097          	auipc	ra,0xffffc
    80205eaa:	d28080e7          	jalr	-728(ra) # 80201bce <myproc>
    80205eae:	0969                	addi	s2,s2,26
    80205eb0:	090e                	slli	s2,s2,0x3
    80205eb2:	954a                	add	a0,a0,s2
    80205eb4:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205eb6:	c3fd                	beqz	a5,80205f9c <get_path+0x15a>
    80205eb8:	6f88                	ld	a0,24(a5)
    80205eba:	10054783          	lbu	a5,256(a0)
    80205ebe:	8bc1                	andi	a5,a5,16
    80205ec0:	c3e5                	beqz	a5,80205fa0 <get_path+0x15e>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205ec2:	10400613          	li	a2,260
    80205ec6:	ec840593          	addi	a1,s0,-312
    80205eca:	fffff097          	auipc	ra,0xfffff
    80205ece:	088080e7          	jalr	136(ra) # 80204f52 <get_abspath>
    80205ed2:	0c054963          	bltz	a0,80205fa4 <get_path+0x162>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    80205ed6:	10400613          	li	a2,260
    80205eda:	ec840593          	addi	a1,s0,-312
    80205ede:	dc040913          	addi	s2,s0,-576
    80205ee2:	854a                	mv	a0,s2
    80205ee4:	ffffb097          	auipc	ra,0xffffb
    80205ee8:	9d0080e7          	jalr	-1584(ra) # 802008b4 <safestrcpy>
    int len = strlen(final);
    80205eec:	854a                	mv	a0,s2
    80205eee:	ffffb097          	auipc	ra,0xffffb
    80205ef2:	9f8080e7          	jalr	-1544(ra) # 802008e6 <strlen>
    if (len > 1) {
    80205ef6:	4785                	li	a5,1
    80205ef8:	08a7dc63          	bge	a5,a0,80205f90 <get_path+0x14e>
        if (len + 1 >= sizeof(final)) return -1;
    80205efc:	0015079b          	addiw	a5,a0,1
    80205f00:	0007891b          	sext.w	s2,a5
    80205f04:	10300713          	li	a4,259
    80205f08:	0b276063          	bltu	a4,s2,80205fa8 <get_path+0x166>
        final[len++] = '/';
    80205f0c:	fd050793          	addi	a5,a0,-48
    80205f10:	00878533          	add	a0,a5,s0
    80205f14:	02f00793          	li	a5,47
    80205f18:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    80205f1c:	fd090793          	addi	a5,s2,-48
    80205f20:	97a2                	add	a5,a5,s0
    80205f22:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205f26:	8526                	mv	a0,s1
    80205f28:	ffffb097          	auipc	ra,0xffffb
    80205f2c:	9be080e7          	jalr	-1602(ra) # 802008e6 <strlen>
    80205f30:	0125053b          	addw	a0,a0,s2
    80205f34:	10300793          	li	a5,259
    80205f38:	06a7ca63          	blt	a5,a0,80205fac <get_path+0x16a>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    80205f3c:	10400613          	li	a2,260
    80205f40:	4126063b          	subw	a2,a2,s2
    80205f44:	85a6                	mv	a1,s1
    80205f46:	dc040493          	addi	s1,s0,-576
    80205f4a:	01248533          	add	a0,s1,s2
    80205f4e:	ffffb097          	auipc	ra,0xffffb
    80205f52:	966080e7          	jalr	-1690(ra) # 802008b4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    80205f56:	10400613          	li	a2,260
    80205f5a:	85a6                	mv	a1,s1
    80205f5c:	854e                	mv	a0,s3
    80205f5e:	ffffb097          	auipc	ra,0xffffb
    80205f62:	956080e7          	jalr	-1706(ra) # 802008b4 <safestrcpy>
    return 0;
    80205f66:	4501                	li	a0,0
}
    80205f68:	23813083          	ld	ra,568(sp)
    80205f6c:	23013403          	ld	s0,560(sp)
    80205f70:	22813483          	ld	s1,552(sp)
    80205f74:	22013903          	ld	s2,544(sp)
    80205f78:	21813983          	ld	s3,536(sp)
    80205f7c:	24010113          	addi	sp,sp,576
    80205f80:	8082                	ret
        base_de = myproc()->cwd;
    80205f82:	ffffc097          	auipc	ra,0xffffc
    80205f86:	c4c080e7          	jalr	-948(ra) # 80201bce <myproc>
    80205f8a:	44853503          	ld	a0,1096(a0)
    80205f8e:	bf15                	j	80205ec2 <get_path+0x80>
    int len = strlen(final);
    80205f90:	892a                	mv	s2,a0
    80205f92:	bf51                	j	80205f26 <get_path+0xe4>
    if (path == 0) return -1;
    80205f94:	557d                	li	a0,-1
}
    80205f96:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    80205f98:	557d                	li	a0,-1
    80205f9a:	b7f9                	j	80205f68 <get_path+0x126>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205f9c:	557d                	li	a0,-1
    80205f9e:	b7e9                	j	80205f68 <get_path+0x126>
    80205fa0:	557d                	li	a0,-1
    80205fa2:	b7d9                	j	80205f68 <get_path+0x126>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205fa4:	557d                	li	a0,-1
    80205fa6:	b7c9                	j	80205f68 <get_path+0x126>
        if (len + 1 >= sizeof(final)) return -1;
    80205fa8:	557d                	li	a0,-1
    80205faa:	bf7d                	j	80205f68 <get_path+0x126>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205fac:	557d                	li	a0,-1
    80205fae:	bf6d                	j	80205f68 <get_path+0x126>

0000000080205fb0 <sys_openat>:


  uint64
sys_openat(void)
{
    80205fb0:	714d                	addi	sp,sp,-336
    80205fb2:	e686                	sd	ra,328(sp)
    80205fb4:	e2a2                	sd	s0,320(sp)
    80205fb6:	fe26                	sd	s1,312(sp)
    80205fb8:	fa4a                	sd	s2,304(sp)
    80205fba:	f64e                	sd	s3,296(sp)
    80205fbc:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80205fbe:	ec440593          	addi	a1,s0,-316
    80205fc2:	4501                	li	a0,0
    80205fc4:	ffffd097          	auipc	ra,0xffffd
    80205fc8:	34a080e7          	jalr	842(ra) # 8020330e <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    80205fcc:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    80205fce:	0e054d63          	bltz	a0,802060c8 <sys_openat+0x118>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205fd2:	10400613          	li	a2,260
    80205fd6:	ec840593          	addi	a1,s0,-312
    80205fda:	4505                	li	a0,1
    80205fdc:	ffffd097          	auipc	ra,0xffffd
    80205fe0:	3b6080e7          	jalr	950(ra) # 80203392 <argstr>
    if (argint(0, &dirfd) < 0 ||
    80205fe4:	0e054263          	bltz	a0,802060c8 <sys_openat+0x118>
        argint(2, &flags) < 0 ||
    80205fe8:	ec040593          	addi	a1,s0,-320
    80205fec:	4509                	li	a0,2
    80205fee:	ffffd097          	auipc	ra,0xffffd
    80205ff2:	320080e7          	jalr	800(ra) # 8020330e <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205ff6:	0c054963          	bltz	a0,802060c8 <sys_openat+0x118>
        argint(3, &mode) < 0)
    80205ffa:	ebc40593          	addi	a1,s0,-324
    80205ffe:	450d                	li	a0,3
    80206000:	ffffd097          	auipc	ra,0xffffd
    80206004:	30e080e7          	jalr	782(ra) # 8020330e <argint>
        argint(2, &flags) < 0 ||
    80206008:	0c054063          	bltz	a0,802060c8 <sys_openat+0x118>
    if (strlen(path) == 0)
    8020600c:	ec840513          	addi	a0,s0,-312
    80206010:	ffffb097          	auipc	ra,0xffffb
    80206014:	8d6080e7          	jalr	-1834(ra) # 802008e6 <strlen>
    80206018:	c945                	beqz	a0,802060c8 <sys_openat+0x118>
        return -1;

    if (get_path(path, dirfd) < 0)
    8020601a:	ec442583          	lw	a1,-316(s0)
    8020601e:	ec840513          	addi	a0,s0,-312
    80206022:	00000097          	auipc	ra,0x0
    80206026:	e20080e7          	jalr	-480(ra) # 80205e42 <get_path>
    8020602a:	12054263          	bltz	a0,8020614e <sys_openat+0x19e>
        return -1;

    if (flags & LINUX_O_CREAT) {
    8020602e:	ec042783          	lw	a5,-320(s0)
    80206032:	0407f713          	andi	a4,a5,64
    80206036:	c709                	beqz	a4,80206040 <sys_openat+0x90>
        flags |= O_CREATE; 
    80206038:	2007e793          	ori	a5,a5,512
    8020603c:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    80206040:	ec042783          	lw	a5,-320(s0)
    80206044:	2007f793          	andi	a5,a5,512
    80206048:	cbc1                	beqz	a5,802060d8 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    8020604a:	ebc42603          	lw	a2,-324(s0)
    8020604e:	4589                	li	a1,2
    80206050:	ec840513          	addi	a0,s0,-312
    80206054:	fffff097          	auipc	ra,0xfffff
    80206058:	29c080e7          	jalr	668(ra) # 802052f0 <create>
    8020605c:	892a                	mv	s2,a0
        if (ep == 0)
    8020605e:	c975                	beqz	a0,80206152 <sys_openat+0x1a2>
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80206060:	ffffe097          	auipc	ra,0xffffe
    80206064:	25e080e7          	jalr	606(ra) # 802042be <filealloc>
    80206068:	89aa                	mv	s3,a0
    8020606a:	cd6d                	beqz	a0,80206164 <sys_openat+0x1b4>
    8020606c:	fffff097          	auipc	ra,0xfffff
    80206070:	e74080e7          	jalr	-396(ra) # 80204ee0 <fdalloc>
    80206074:	84aa                	mv	s1,a0
    80206076:	0e054263          	bltz	a0,8020615a <sys_openat+0x1aa>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    8020607a:	10094783          	lbu	a5,256(s2)
    8020607e:	8bc1                	andi	a5,a5,16
    80206080:	e791                	bnez	a5,8020608c <sys_openat+0xdc>
    80206082:	ec042783          	lw	a5,-320(s0)
    80206086:	4007f793          	andi	a5,a5,1024
    8020608a:	efc5                	bnez	a5,80206142 <sys_openat+0x192>
        etrunc(ep);

    f->type = FD_ENTRY;
    8020608c:	4789                	li	a5,2
    8020608e:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    80206092:	ec042783          	lw	a5,-320(s0)
    80206096:	0047f693          	andi	a3,a5,4
    8020609a:	4701                	li	a4,0
    8020609c:	c299                	beqz	a3,802060a2 <sys_openat+0xf2>
    8020609e:	10892703          	lw	a4,264(s2)
    802060a2:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    802060a6:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    802060aa:	0017c713          	xori	a4,a5,1
    802060ae:	8b05                	andi	a4,a4,1
    802060b0:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    802060b4:	8b8d                	andi	a5,a5,3
    802060b6:	00f037b3          	snez	a5,a5
    802060ba:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    802060be:	854a                	mv	a0,s2
    802060c0:	00001097          	auipc	ra,0x1
    802060c4:	5e4080e7          	jalr	1508(ra) # 802076a4 <eunlock>
    return fd;
}
    802060c8:	8526                	mv	a0,s1
    802060ca:	60b6                	ld	ra,328(sp)
    802060cc:	6416                	ld	s0,320(sp)
    802060ce:	74f2                	ld	s1,312(sp)
    802060d0:	7952                	ld	s2,304(sp)
    802060d2:	79b2                	ld	s3,296(sp)
    802060d4:	6171                	addi	sp,sp,336
    802060d6:	8082                	ret
        if ((ep = ename(path)) == 0)
    802060d8:	ec840513          	addi	a0,s0,-312
    802060dc:	00002097          	auipc	ra,0x2
    802060e0:	d20080e7          	jalr	-736(ra) # 80207dfc <ename>
    802060e4:	892a                	mv	s2,a0
    802060e6:	c925                	beqz	a0,80206156 <sys_openat+0x1a6>
        if ((flags & O_DIRECTORY) && !(ep->attribute & ATTR_DIRECTORY)) {
    802060e8:	ec042783          	lw	a5,-320(s0)
    802060ec:	83c5                	srli	a5,a5,0x11
    802060ee:	8b85                	andi	a5,a5,1
    802060f0:	c789                	beqz	a5,802060fa <sys_openat+0x14a>
    802060f2:	10054783          	lbu	a5,256(a0)
    802060f6:	8bc1                	andi	a5,a5,16
    802060f8:	cb95                	beqz	a5,8020612c <sys_openat+0x17c>
        elock(ep);
    802060fa:	854a                	mv	a0,s2
    802060fc:	00001097          	auipc	ra,0x1
    80206100:	572080e7          	jalr	1394(ra) # 8020766e <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    80206104:	10094783          	lbu	a5,256(s2)
    80206108:	8bc1                	andi	a5,a5,16
    8020610a:	dbb9                	beqz	a5,80206060 <sys_openat+0xb0>
    8020610c:	ec042783          	lw	a5,-320(s0)
    80206110:	8b8d                	andi	a5,a5,3
    80206112:	d7b9                	beqz	a5,80206060 <sys_openat+0xb0>
            eunlock(ep);
    80206114:	854a                	mv	a0,s2
    80206116:	00001097          	auipc	ra,0x1
    8020611a:	58e080e7          	jalr	1422(ra) # 802076a4 <eunlock>
            eput(ep);
    8020611e:	854a                	mv	a0,s2
    80206120:	00001097          	auipc	ra,0x1
    80206124:	5d2080e7          	jalr	1490(ra) # 802076f2 <eput>
            return -1;
    80206128:	54fd                	li	s1,-1
    8020612a:	bf79                	j	802060c8 <sys_openat+0x118>
        eunlock(ep);
    8020612c:	00001097          	auipc	ra,0x1
    80206130:	578080e7          	jalr	1400(ra) # 802076a4 <eunlock>
        eput(ep);
    80206134:	854a                	mv	a0,s2
    80206136:	00001097          	auipc	ra,0x1
    8020613a:	5bc080e7          	jalr	1468(ra) # 802076f2 <eput>
        return -1;
    8020613e:	54fd                	li	s1,-1
    80206140:	b761                	j	802060c8 <sys_openat+0x118>
        etrunc(ep);
    80206142:	854a                	mv	a0,s2
    80206144:	00001097          	auipc	ra,0x1
    80206148:	4c0080e7          	jalr	1216(ra) # 80207604 <etrunc>
    8020614c:	b781                	j	8020608c <sys_openat+0xdc>
        return -1;
    8020614e:	54fd                	li	s1,-1
    80206150:	bfa5                	j	802060c8 <sys_openat+0x118>
            return -1;
    80206152:	54fd                	li	s1,-1
    80206154:	bf95                	j	802060c8 <sys_openat+0x118>
            return -1;
    80206156:	54fd                	li	s1,-1
    80206158:	bf85                	j	802060c8 <sys_openat+0x118>
        if (f) fileclose(f);
    8020615a:	854e                	mv	a0,s3
    8020615c:	ffffe097          	auipc	ra,0xffffe
    80206160:	21e080e7          	jalr	542(ra) # 8020437a <fileclose>
        eunlock(ep);
    80206164:	854a                	mv	a0,s2
    80206166:	00001097          	auipc	ra,0x1
    8020616a:	53e080e7          	jalr	1342(ra) # 802076a4 <eunlock>
        eput(ep);
    8020616e:	854a                	mv	a0,s2
    80206170:	00001097          	auipc	ra,0x1
    80206174:	582080e7          	jalr	1410(ra) # 802076f2 <eput>
        return -1;
    80206178:	54fd                	li	s1,-1
    8020617a:	b7b9                	j	802060c8 <sys_openat+0x118>

000000008020617c <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    8020617c:	7169                	addi	sp,sp,-304
    8020617e:	f606                	sd	ra,296(sp)
    80206180:	f222                	sd	s0,288(sp)
    80206182:	ee26                	sd	s1,280(sp)
    80206184:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206186:	fdc40593          	addi	a1,s0,-36
    8020618a:	4501                	li	a0,0
    8020618c:	ffffd097          	auipc	ra,0xffffd
    80206190:	182080e7          	jalr	386(ra) # 8020330e <argint>
    return -1;
    80206194:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206196:	06054863          	bltz	a0,80206206 <sys_mkdirat+0x8a>
    8020619a:	10400613          	li	a2,260
    8020619e:	ed040593          	addi	a1,s0,-304
    802061a2:	4505                	li	a0,1
    802061a4:	ffffd097          	auipc	ra,0xffffd
    802061a8:	1ee080e7          	jalr	494(ra) # 80203392 <argstr>
    return -1;
    802061ac:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    802061ae:	04054c63          	bltz	a0,80206206 <sys_mkdirat+0x8a>
    802061b2:	fd840593          	addi	a1,s0,-40
    802061b6:	4509                	li	a0,2
    802061b8:	ffffd097          	auipc	ra,0xffffd
    802061bc:	156080e7          	jalr	342(ra) # 8020330e <argint>
    return -1;
    802061c0:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    802061c2:	04054263          	bltz	a0,80206206 <sys_mkdirat+0x8a>
  if(get_path(path, dirfd) < 0)
    802061c6:	fdc42583          	lw	a1,-36(s0)
    802061ca:	ed040513          	addi	a0,s0,-304
    802061ce:	00000097          	auipc	ra,0x0
    802061d2:	c74080e7          	jalr	-908(ra) # 80205e42 <get_path>
    return -1;
    802061d6:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    802061d8:	02054763          	bltz	a0,80206206 <sys_mkdirat+0x8a>
  if((ep = create(path, T_DIR, mode)) == 0)
    802061dc:	fd842603          	lw	a2,-40(s0)
    802061e0:	4585                	li	a1,1
    802061e2:	ed040513          	addi	a0,s0,-304
    802061e6:	fffff097          	auipc	ra,0xfffff
    802061ea:	10a080e7          	jalr	266(ra) # 802052f0 <create>
    802061ee:	84aa                	mv	s1,a0
    802061f0:	c10d                	beqz	a0,80206212 <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    802061f2:	00001097          	auipc	ra,0x1
    802061f6:	4b2080e7          	jalr	1202(ra) # 802076a4 <eunlock>
  eput(ep);
    802061fa:	8526                	mv	a0,s1
    802061fc:	00001097          	auipc	ra,0x1
    80206200:	4f6080e7          	jalr	1270(ra) # 802076f2 <eput>
  return 0;
    80206204:	4781                	li	a5,0
}
    80206206:	853e                	mv	a0,a5
    80206208:	70b2                	ld	ra,296(sp)
    8020620a:	7412                	ld	s0,288(sp)
    8020620c:	64f2                	ld	s1,280(sp)
    8020620e:	6155                	addi	sp,sp,304
    80206210:	8082                	ret
    return -1;
    80206212:	57fd                	li	a5,-1
    80206214:	bfcd                	j	80206206 <sys_mkdirat+0x8a>

0000000080206216 <sys_unlink>:

uint64
sys_unlink(void)
{
    80206216:	7169                	addi	sp,sp,-304
    80206218:	f606                	sd	ra,296(sp)
    8020621a:	f222                	sd	s0,288(sp)
    8020621c:	ee26                	sd	s1,280(sp)
    8020621e:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206220:	fdc40593          	addi	a1,s0,-36
    80206224:	4501                	li	a0,0
    80206226:	ffffd097          	auipc	ra,0xffffd
    8020622a:	0e8080e7          	jalr	232(ra) # 8020330e <argint>
    return -1;
    8020622e:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206230:	02054d63          	bltz	a0,8020626a <sys_unlink+0x54>
    80206234:	10400613          	li	a2,260
    80206238:	ed040593          	addi	a1,s0,-304
    8020623c:	4505                	li	a0,1
    8020623e:	ffffd097          	auipc	ra,0xffffd
    80206242:	154080e7          	jalr	340(ra) # 80203392 <argstr>
    return -1;
    80206246:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206248:	02054163          	bltz	a0,8020626a <sys_unlink+0x54>
    8020624c:	fd840593          	addi	a1,s0,-40
    80206250:	4509                	li	a0,2
    80206252:	ffffd097          	auipc	ra,0xffffd
    80206256:	0bc080e7          	jalr	188(ra) # 8020330e <argint>
    8020625a:	10054363          	bltz	a0,80206360 <sys_unlink+0x14a>
  if(flags != 0 && flags != 0x200)
    8020625e:	fd842703          	lw	a4,-40(s0)
    80206262:	dff77713          	andi	a4,a4,-513
    return -1;
    80206266:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    80206268:	c719                	beqz	a4,80206276 <sys_unlink+0x60>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    8020626a:	853e                	mv	a0,a5
    8020626c:	70b2                	ld	ra,296(sp)
    8020626e:	7412                	ld	s0,288(sp)
    80206270:	64f2                	ld	s1,280(sp)
    80206272:	6155                	addi	sp,sp,304
    80206274:	8082                	ret
  if(get_path(path, dirfd) < 0)
    80206276:	fdc42583          	lw	a1,-36(s0)
    8020627a:	ed040513          	addi	a0,s0,-304
    8020627e:	00000097          	auipc	ra,0x0
    80206282:	bc4080e7          	jalr	-1084(ra) # 80205e42 <get_path>
    return -1;
    80206286:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206288:	fe0541e3          	bltz	a0,8020626a <sys_unlink+0x54>
  int len = strlen(path);
    8020628c:	ed040493          	addi	s1,s0,-304
    80206290:	8526                	mv	a0,s1
    80206292:	ffffa097          	auipc	ra,0xffffa
    80206296:	654080e7          	jalr	1620(ra) # 802008e6 <strlen>
  char *s = path + len - 1;
    8020629a:	157d                	addi	a0,a0,-1
    8020629c:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    8020629e:	02f00713          	li	a4,47
    802062a2:	86a6                	mv	a3,s1
    802062a4:	00956963          	bltu	a0,s1,802062b6 <sys_unlink+0xa0>
    802062a8:	00054783          	lbu	a5,0(a0)
    802062ac:	06e79863          	bne	a5,a4,8020631c <sys_unlink+0x106>
    s--;
    802062b0:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    802062b2:	fed57be3          	bgeu	a0,a3,802062a8 <sys_unlink+0x92>
  if((ep = ename(path)) == NULL)
    802062b6:	ed040513          	addi	a0,s0,-304
    802062ba:	00002097          	auipc	ra,0x2
    802062be:	b42080e7          	jalr	-1214(ra) # 80207dfc <ename>
    802062c2:	84aa                	mv	s1,a0
    802062c4:	c155                	beqz	a0,80206368 <sys_unlink+0x152>
  elock(ep);
    802062c6:	00001097          	auipc	ra,0x1
    802062ca:	3a8080e7          	jalr	936(ra) # 8020766e <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    802062ce:	1004c783          	lbu	a5,256(s1)
    802062d2:	8bc1                	andi	a5,a5,16
    802062d4:	c799                	beqz	a5,802062e2 <sys_unlink+0xcc>
    802062d6:	8526                	mv	a0,s1
    802062d8:	fffff097          	auipc	ra,0xfffff
    802062dc:	c4c080e7          	jalr	-948(ra) # 80204f24 <isdirempty>
    802062e0:	c525                	beqz	a0,80206348 <sys_unlink+0x132>
  elock(ep->parent);
    802062e2:	1204b503          	ld	a0,288(s1)
    802062e6:	00001097          	auipc	ra,0x1
    802062ea:	388080e7          	jalr	904(ra) # 8020766e <elock>
  eremove(ep);
    802062ee:	8526                	mv	a0,s1
    802062f0:	00001097          	auipc	ra,0x1
    802062f4:	24a080e7          	jalr	586(ra) # 8020753a <eremove>
  eunlock(ep->parent);
    802062f8:	1204b503          	ld	a0,288(s1)
    802062fc:	00001097          	auipc	ra,0x1
    80206300:	3a8080e7          	jalr	936(ra) # 802076a4 <eunlock>
  eunlock(ep);
    80206304:	8526                	mv	a0,s1
    80206306:	00001097          	auipc	ra,0x1
    8020630a:	39e080e7          	jalr	926(ra) # 802076a4 <eunlock>
  eput(ep);
    8020630e:	8526                	mv	a0,s1
    80206310:	00001097          	auipc	ra,0x1
    80206314:	3e2080e7          	jalr	994(ra) # 802076f2 <eput>
  return 0;
    80206318:	4781                	li	a5,0
    8020631a:	bf81                	j	8020626a <sys_unlink+0x54>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    8020631c:	ed040793          	addi	a5,s0,-304
    80206320:	f8f56be3          	bltu	a0,a5,802062b6 <sys_unlink+0xa0>
    80206324:	00054703          	lbu	a4,0(a0)
    80206328:	02e00793          	li	a5,46
    8020632c:	f8f715e3          	bne	a4,a5,802062b6 <sys_unlink+0xa0>
    80206330:	ed040793          	addi	a5,s0,-304
    80206334:	02f50863          	beq	a0,a5,80206364 <sys_unlink+0x14e>
    80206338:	fff54703          	lbu	a4,-1(a0)
    8020633c:	02f00793          	li	a5,47
    80206340:	f6f71be3          	bne	a4,a5,802062b6 <sys_unlink+0xa0>
    return -1;
    80206344:	57fd                	li	a5,-1
    80206346:	b715                	j	8020626a <sys_unlink+0x54>
    eunlock(ep);
    80206348:	8526                	mv	a0,s1
    8020634a:	00001097          	auipc	ra,0x1
    8020634e:	35a080e7          	jalr	858(ra) # 802076a4 <eunlock>
    eput(ep);
    80206352:	8526                	mv	a0,s1
    80206354:	00001097          	auipc	ra,0x1
    80206358:	39e080e7          	jalr	926(ra) # 802076f2 <eput>
    return -1;
    8020635c:	57fd                	li	a5,-1
    8020635e:	b731                	j	8020626a <sys_unlink+0x54>
    return -1;
    80206360:	57fd                	li	a5,-1
    80206362:	b721                	j	8020626a <sys_unlink+0x54>
    return -1;
    80206364:	57fd                	li	a5,-1
    80206366:	b711                	j	8020626a <sys_unlink+0x54>
    return -1;
    80206368:	57fd                	li	a5,-1
    8020636a:	b701                	j	8020626a <sys_unlink+0x54>

000000008020636c <sys_mount>:

uint64
sys_mount(void)
{
    8020636c:	1141                	addi	sp,sp,-16
    8020636e:	e422                	sd	s0,8(sp)
    80206370:	0800                	addi	s0,sp,16
  return 0;
}
    80206372:	4501                	li	a0,0
    80206374:	6422                	ld	s0,8(sp)
    80206376:	0141                	addi	sp,sp,16
    80206378:	8082                	ret

000000008020637a <sys_umount>:

uint64
sys_umount(void)
{
    8020637a:	1141                	addi	sp,sp,-16
    8020637c:	e422                	sd	s0,8(sp)
    8020637e:	0800                	addi	s0,sp,16
  return 0;
}
    80206380:	4501                	li	a0,0
    80206382:	6422                	ld	s0,8(sp)
    80206384:	0141                	addi	sp,sp,16
    80206386:	8082                	ret
	...

0000000080206390 <kernelvec>:
    80206390:	7111                	addi	sp,sp,-256
    80206392:	e006                	sd	ra,0(sp)
    80206394:	e40a                	sd	sp,8(sp)
    80206396:	e80e                	sd	gp,16(sp)
    80206398:	ec12                	sd	tp,24(sp)
    8020639a:	f016                	sd	t0,32(sp)
    8020639c:	f41a                	sd	t1,40(sp)
    8020639e:	f81e                	sd	t2,48(sp)
    802063a0:	fc22                	sd	s0,56(sp)
    802063a2:	e0a6                	sd	s1,64(sp)
    802063a4:	e4aa                	sd	a0,72(sp)
    802063a6:	e8ae                	sd	a1,80(sp)
    802063a8:	ecb2                	sd	a2,88(sp)
    802063aa:	f0b6                	sd	a3,96(sp)
    802063ac:	f4ba                	sd	a4,104(sp)
    802063ae:	f8be                	sd	a5,112(sp)
    802063b0:	fcc2                	sd	a6,120(sp)
    802063b2:	e146                	sd	a7,128(sp)
    802063b4:	e54a                	sd	s2,136(sp)
    802063b6:	e94e                	sd	s3,144(sp)
    802063b8:	ed52                	sd	s4,152(sp)
    802063ba:	f156                	sd	s5,160(sp)
    802063bc:	f55a                	sd	s6,168(sp)
    802063be:	f95e                	sd	s7,176(sp)
    802063c0:	fd62                	sd	s8,184(sp)
    802063c2:	e1e6                	sd	s9,192(sp)
    802063c4:	e5ea                	sd	s10,200(sp)
    802063c6:	e9ee                	sd	s11,208(sp)
    802063c8:	edf2                	sd	t3,216(sp)
    802063ca:	f1f6                	sd	t4,224(sp)
    802063cc:	f5fa                	sd	t5,232(sp)
    802063ce:	f9fe                	sd	t6,240(sp)
    802063d0:	ac1fc0ef          	jal	ra,80202e90 <kerneltrap>
    802063d4:	6082                	ld	ra,0(sp)
    802063d6:	6122                	ld	sp,8(sp)
    802063d8:	61c2                	ld	gp,16(sp)
    802063da:	7282                	ld	t0,32(sp)
    802063dc:	7322                	ld	t1,40(sp)
    802063de:	73c2                	ld	t2,48(sp)
    802063e0:	7462                	ld	s0,56(sp)
    802063e2:	6486                	ld	s1,64(sp)
    802063e4:	6526                	ld	a0,72(sp)
    802063e6:	65c6                	ld	a1,80(sp)
    802063e8:	6666                	ld	a2,88(sp)
    802063ea:	7686                	ld	a3,96(sp)
    802063ec:	7726                	ld	a4,104(sp)
    802063ee:	77c6                	ld	a5,112(sp)
    802063f0:	7866                	ld	a6,120(sp)
    802063f2:	688a                	ld	a7,128(sp)
    802063f4:	692a                	ld	s2,136(sp)
    802063f6:	69ca                	ld	s3,144(sp)
    802063f8:	6a6a                	ld	s4,152(sp)
    802063fa:	7a8a                	ld	s5,160(sp)
    802063fc:	7b2a                	ld	s6,168(sp)
    802063fe:	7bca                	ld	s7,176(sp)
    80206400:	7c6a                	ld	s8,184(sp)
    80206402:	6c8e                	ld	s9,192(sp)
    80206404:	6d2e                	ld	s10,200(sp)
    80206406:	6dce                	ld	s11,208(sp)
    80206408:	6e6e                	ld	t3,216(sp)
    8020640a:	7e8e                	ld	t4,224(sp)
    8020640c:	7f2e                	ld	t5,232(sp)
    8020640e:	7fce                	ld	t6,240(sp)
    80206410:	6111                	addi	sp,sp,256
    80206412:	10200073          	sret
	...

000000008020641e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020641e:	1141                	addi	sp,sp,-16
    80206420:	e406                	sd	ra,8(sp)
    80206422:	e022                	sd	s0,0(sp)
    80206424:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80206426:	00005597          	auipc	a1,0x5
    8020642a:	a0a58593          	addi	a1,a1,-1526 # 8020ae30 <digits+0xab0>
    8020642e:	0002e517          	auipc	a0,0x2e
    80206432:	8ba50513          	addi	a0,a0,-1862 # 80233ce8 <tickslock>
    80206436:	ffffa097          	auipc	ra,0xffffa
    8020643a:	24c080e7          	jalr	588(ra) # 80200682 <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020643e:	60a2                	ld	ra,8(sp)
    80206440:	6402                	ld	s0,0(sp)
    80206442:	0141                	addi	sp,sp,16
    80206444:	8082                	ret

0000000080206446 <set_next_timeout>:

void
set_next_timeout() {
    80206446:	1141                	addi	sp,sp,-16
    80206448:	e422                	sd	s0,8(sp)
    8020644a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020644c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80206450:	001dc7b7          	lui	a5,0x1dc
    80206454:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80206458:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020645a:	4581                	li	a1,0
    8020645c:	4601                	li	a2,0
    8020645e:	4681                	li	a3,0
    80206460:	4881                	li	a7,0
    80206462:	00000073          	ecall
}
    80206466:	6422                	ld	s0,8(sp)
    80206468:	0141                	addi	sp,sp,16
    8020646a:	8082                	ret

000000008020646c <timer_tick>:

void timer_tick() {
    8020646c:	1101                	addi	sp,sp,-32
    8020646e:	ec06                	sd	ra,24(sp)
    80206470:	e822                	sd	s0,16(sp)
    80206472:	e426                	sd	s1,8(sp)
    80206474:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80206476:	0002e497          	auipc	s1,0x2e
    8020647a:	87248493          	addi	s1,s1,-1934 # 80233ce8 <tickslock>
    8020647e:	8526                	mv	a0,s1
    80206480:	ffffa097          	auipc	ra,0xffffa
    80206484:	246080e7          	jalr	582(ra) # 802006c6 <acquire>
    ticks++;
    80206488:	4c9c                	lw	a5,24(s1)
    8020648a:	2785                	addiw	a5,a5,1
    8020648c:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    8020648e:	0002e517          	auipc	a0,0x2e
    80206492:	87250513          	addi	a0,a0,-1934 # 80233d00 <ticks>
    80206496:	ffffc097          	auipc	ra,0xffffc
    8020649a:	1c2080e7          	jalr	450(ra) # 80202658 <wakeup>
    release(&tickslock);
    8020649e:	8526                	mv	a0,s1
    802064a0:	ffffa097          	auipc	ra,0xffffa
    802064a4:	27a080e7          	jalr	634(ra) # 8020071a <release>
    set_next_timeout();
    802064a8:	00000097          	auipc	ra,0x0
    802064ac:	f9e080e7          	jalr	-98(ra) # 80206446 <set_next_timeout>
}
    802064b0:	60e2                	ld	ra,24(sp)
    802064b2:	6442                	ld	s0,16(sp)
    802064b4:	64a2                	ld	s1,8(sp)
    802064b6:	6105                	addi	sp,sp,32
    802064b8:	8082                	ret

00000000802064ba <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    802064ba:	1141                	addi	sp,sp,-16
    802064bc:	e406                	sd	ra,8(sp)
    802064be:	e022                	sd	s0,0(sp)
    802064c0:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    802064c2:	00002097          	auipc	ra,0x2
    802064c6:	e74080e7          	jalr	-396(ra) # 80208336 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    802064ca:	60a2                	ld	ra,8(sp)
    802064cc:	6402                	ld	s0,0(sp)
    802064ce:	0141                	addi	sp,sp,16
    802064d0:	8082                	ret

00000000802064d2 <disk_read>:

void disk_read(struct buf *b)
{
    802064d2:	1141                	addi	sp,sp,-16
    802064d4:	e406                	sd	ra,8(sp)
    802064d6:	e022                	sd	s0,0(sp)
    802064d8:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    802064da:	4581                	li	a1,0
    802064dc:	00002097          	auipc	ra,0x2
    802064e0:	fe0080e7          	jalr	-32(ra) # 802084bc <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    802064e4:	60a2                	ld	ra,8(sp)
    802064e6:	6402                	ld	s0,0(sp)
    802064e8:	0141                	addi	sp,sp,16
    802064ea:	8082                	ret

00000000802064ec <disk_write>:

void disk_write(struct buf *b)
{
    802064ec:	1141                	addi	sp,sp,-16
    802064ee:	e406                	sd	ra,8(sp)
    802064f0:	e022                	sd	s0,0(sp)
    802064f2:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    802064f4:	4585                	li	a1,1
    802064f6:	00002097          	auipc	ra,0x2
    802064fa:	fc6080e7          	jalr	-58(ra) # 802084bc <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    802064fe:	60a2                	ld	ra,8(sp)
    80206500:	6402                	ld	s0,0(sp)
    80206502:	0141                	addi	sp,sp,16
    80206504:	8082                	ret

0000000080206506 <disk_intr>:

void disk_intr(void)
{
    80206506:	1141                	addi	sp,sp,-16
    80206508:	e406                	sd	ra,8(sp)
    8020650a:	e022                	sd	s0,0(sp)
    8020650c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020650e:	00002097          	auipc	ra,0x2
    80206512:	23a080e7          	jalr	570(ra) # 80208748 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80206516:	60a2                	ld	ra,8(sp)
    80206518:	6402                	ld	s0,0(sp)
    8020651a:	0141                	addi	sp,sp,16
    8020651c:	8082                	ret

000000008020651e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020651e:	1101                	addi	sp,sp,-32
    80206520:	ec06                	sd	ra,24(sp)
    80206522:	e822                	sd	s0,16(sp)
    80206524:	e426                	sd	s1,8(sp)
    80206526:	e04a                	sd	s2,0(sp)
    80206528:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    8020652a:	100007b7          	lui	a5,0x10000
    8020652e:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    80206530:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80206532:	00a7ea63          	bltu	a5,a0,80206546 <read_fat+0x28>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206536:	0002d797          	auipc	a5,0x2d
    8020653a:	7da7a783          	lw	a5,2010(a5) # 80233d10 <fat+0x8>
    8020653e:	2785                	addiw	a5,a5,1
        return 0;
    80206540:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206542:	00a7f963          	bgeu	a5,a0,80206554 <read_fat+0x36>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80206546:	8526                	mv	a0,s1
    80206548:	60e2                	ld	ra,24(sp)
    8020654a:	6442                	ld	s0,16(sp)
    8020654c:	64a2                	ld	s1,8(sp)
    8020654e:	6902                	ld	s2,0(sp)
    80206550:	6105                	addi	sp,sp,32
    80206552:	8082                	ret
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206554:	0025149b          	slliw	s1,a0,0x2
    80206558:	0002d917          	auipc	s2,0x2d
    8020655c:	7b090913          	addi	s2,s2,1968 # 80233d08 <fat>
    80206560:	01095783          	lhu	a5,16(s2)
    80206564:	02f4d7bb          	divuw	a5,s1,a5
    80206568:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    8020656c:	9dbd                	addw	a1,a1,a5
    8020656e:	4501                	li	a0,0
    80206570:	ffffe097          	auipc	ra,0xffffe
    80206574:	98a080e7          	jalr	-1654(ra) # 80203efa <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80206578:	01095783          	lhu	a5,16(s2)
    8020657c:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    80206580:	1482                	slli	s1,s1,0x20
    80206582:	9081                	srli	s1,s1,0x20
    80206584:	009507b3          	add	a5,a0,s1
    80206588:	4fa4                	lw	s1,88(a5)
    brelse(b);
    8020658a:	ffffe097          	auipc	ra,0xffffe
    8020658e:	a9c080e7          	jalr	-1380(ra) # 80204026 <brelse>
    return next_clus;
    80206592:	bf55                	j	80206546 <read_fat+0x28>

0000000080206594 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80206594:	711d                	addi	sp,sp,-96
    80206596:	ec86                	sd	ra,88(sp)
    80206598:	e8a2                	sd	s0,80(sp)
    8020659a:	e4a6                	sd	s1,72(sp)
    8020659c:	e0ca                	sd	s2,64(sp)
    8020659e:	fc4e                	sd	s3,56(sp)
    802065a0:	f852                	sd	s4,48(sp)
    802065a2:	f456                	sd	s5,40(sp)
    802065a4:	f05a                	sd	s6,32(sp)
    802065a6:	ec5e                	sd	s7,24(sp)
    802065a8:	e862                	sd	s8,16(sp)
    802065aa:	e466                	sd	s9,8(sp)
    802065ac:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    802065ae:	0002d797          	auipc	a5,0x2d
    802065b2:	75a78793          	addi	a5,a5,1882 # 80233d08 <fat>
    802065b6:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    802065ba:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802065be:	539c                	lw	a5,32(a5)
    802065c0:	10078363          	beqz	a5,802066c6 <alloc_clus+0x132>
    802065c4:	0029591b          	srliw	s2,s2,0x2
    802065c8:	0009099b          	sext.w	s3,s2
    802065cc:	4b01                	li	s6,0
        b = bread(dev, sec);
    802065ce:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802065d2:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802065d4:	0002dc97          	auipc	s9,0x2d
    802065d8:	734c8c93          	addi	s9,s9,1844 # 80233d08 <fat>
    802065dc:	a0c9                	j	8020669e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    802065de:	100007b7          	lui	a5,0x10000
    802065e2:	17fd                	addi	a5,a5,-1 # fffffff <_entry-0x70200001>
    802065e4:	c29c                	sw	a5,0(a3)
                bwrite(b);
    802065e6:	8552                	mv	a0,s4
    802065e8:	ffffe097          	auipc	ra,0xffffe
    802065ec:	a02080e7          	jalr	-1534(ra) # 80203fea <bwrite>
                brelse(b);
    802065f0:	8552                	mv	a0,s4
    802065f2:	ffffe097          	auipc	ra,0xffffe
    802065f6:	a34080e7          	jalr	-1484(ra) # 80204026 <brelse>
                uint32 clus = i * ent_per_sec + j;
    802065fa:	0369093b          	mulw	s2,s2,s6
    802065fe:	0099093b          	addw	s2,s2,s1
    80206602:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206606:	0002d717          	auipc	a4,0x2d
    8020660a:	70270713          	addi	a4,a4,1794 # 80233d08 <fat>
    8020660e:	01274783          	lbu	a5,18(a4)
    80206612:	ffe9099b          	addiw	s3,s2,-2
    80206616:	02f989bb          	mulw	s3,s3,a5
    8020661a:	4318                	lw	a4,0(a4)
    8020661c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206620:	c7b1                	beqz	a5,8020666c <alloc_clus+0xd8>
    80206622:	4901                	li	s2,0
    80206624:	0002da17          	auipc	s4,0x2d
    80206628:	6e4a0a13          	addi	s4,s4,1764 # 80233d08 <fat>
        b = bread(0, sec++);
    8020662c:	013905bb          	addw	a1,s2,s3
    80206630:	4501                	li	a0,0
    80206632:	ffffe097          	auipc	ra,0xffffe
    80206636:	8c8080e7          	jalr	-1848(ra) # 80203efa <bread>
    8020663a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020663c:	20000613          	li	a2,512
    80206640:	4581                	li	a1,0
    80206642:	05850513          	addi	a0,a0,88
    80206646:	ffffa097          	auipc	ra,0xffffa
    8020664a:	11c080e7          	jalr	284(ra) # 80200762 <memset>
        bwrite(b);
    8020664e:	8526                	mv	a0,s1
    80206650:	ffffe097          	auipc	ra,0xffffe
    80206654:	99a080e7          	jalr	-1638(ra) # 80203fea <bwrite>
        brelse(b);
    80206658:	8526                	mv	a0,s1
    8020665a:	ffffe097          	auipc	ra,0xffffe
    8020665e:	9cc080e7          	jalr	-1588(ra) # 80204026 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206662:	2905                	addiw	s2,s2,1
    80206664:	012a4783          	lbu	a5,18(s4)
    80206668:	fcf942e3          	blt	s2,a5,8020662c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020666c:	8556                	mv	a0,s5
    8020666e:	60e6                	ld	ra,88(sp)
    80206670:	6446                	ld	s0,80(sp)
    80206672:	64a6                	ld	s1,72(sp)
    80206674:	6906                	ld	s2,64(sp)
    80206676:	79e2                	ld	s3,56(sp)
    80206678:	7a42                	ld	s4,48(sp)
    8020667a:	7aa2                	ld	s5,40(sp)
    8020667c:	7b02                	ld	s6,32(sp)
    8020667e:	6be2                	ld	s7,24(sp)
    80206680:	6c42                	ld	s8,16(sp)
    80206682:	6ca2                	ld	s9,8(sp)
    80206684:	6125                	addi	sp,sp,96
    80206686:	8082                	ret
        brelse(b);
    80206688:	8552                	mv	a0,s4
    8020668a:	ffffe097          	auipc	ra,0xffffe
    8020668e:	99c080e7          	jalr	-1636(ra) # 80204026 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206692:	2b05                	addiw	s6,s6,1
    80206694:	2b85                	addiw	s7,s7,1 # fffffffffffff001 <ebss_clear+0xffffffff7fdc3001>
    80206696:	020ca783          	lw	a5,32(s9)
    8020669a:	02fb7663          	bgeu	s6,a5,802066c6 <alloc_clus+0x132>
        b = bread(dev, sec);
    8020669e:	85de                	mv	a1,s7
    802066a0:	8556                	mv	a0,s5
    802066a2:	ffffe097          	auipc	ra,0xffffe
    802066a6:	858080e7          	jalr	-1960(ra) # 80203efa <bread>
    802066aa:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802066ac:	fc098ee3          	beqz	s3,80206688 <alloc_clus+0xf4>
    802066b0:	05850793          	addi	a5,a0,88
    802066b4:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    802066b6:	86be                	mv	a3,a5
    802066b8:	4398                	lw	a4,0(a5)
    802066ba:	d315                	beqz	a4,802065de <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802066bc:	2485                	addiw	s1,s1,1
    802066be:	0791                	addi	a5,a5,4
    802066c0:	fe999be3          	bne	s3,s1,802066b6 <alloc_clus+0x122>
    802066c4:	b7d1                	j	80206688 <alloc_clus+0xf4>
    panic("no clusters");
    802066c6:	00004517          	auipc	a0,0x4
    802066ca:	77250513          	addi	a0,a0,1906 # 8020ae38 <digits+0xab8>
    802066ce:	ffffa097          	auipc	ra,0xffffa
    802066d2:	a76080e7          	jalr	-1418(ra) # 80200144 <panic>

00000000802066d6 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    802066d6:	0002d797          	auipc	a5,0x2d
    802066da:	63a7a783          	lw	a5,1594(a5) # 80233d10 <fat+0x8>
    802066de:	2785                	addiw	a5,a5,1
    802066e0:	06a7e963          	bltu	a5,a0,80206752 <write_fat+0x7c>
{
    802066e4:	7179                	addi	sp,sp,-48
    802066e6:	f406                	sd	ra,40(sp)
    802066e8:	f022                	sd	s0,32(sp)
    802066ea:	ec26                	sd	s1,24(sp)
    802066ec:	e84a                	sd	s2,16(sp)
    802066ee:	e44e                	sd	s3,8(sp)
    802066f0:	e052                	sd	s4,0(sp)
    802066f2:	1800                	addi	s0,sp,48
    802066f4:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802066f6:	0025149b          	slliw	s1,a0,0x2
    802066fa:	0002da17          	auipc	s4,0x2d
    802066fe:	60ea0a13          	addi	s4,s4,1550 # 80233d08 <fat>
    80206702:	010a5783          	lhu	a5,16(s4)
    80206706:	02f4d7bb          	divuw	a5,s1,a5
    8020670a:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020670e:	9dbd                	addw	a1,a1,a5
    80206710:	4501                	li	a0,0
    80206712:	ffffd097          	auipc	ra,0xffffd
    80206716:	7e8080e7          	jalr	2024(ra) # 80203efa <bread>
    8020671a:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020671c:	010a5783          	lhu	a5,16(s4)
    80206720:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80206724:	1482                	slli	s1,s1,0x20
    80206726:	9081                	srli	s1,s1,0x20
    80206728:	94aa                	add	s1,s1,a0
    8020672a:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020672e:	ffffe097          	auipc	ra,0xffffe
    80206732:	8bc080e7          	jalr	-1860(ra) # 80203fea <bwrite>
    brelse(b);
    80206736:	854a                	mv	a0,s2
    80206738:	ffffe097          	auipc	ra,0xffffe
    8020673c:	8ee080e7          	jalr	-1810(ra) # 80204026 <brelse>
    return 0;
    80206740:	4501                	li	a0,0
}
    80206742:	70a2                	ld	ra,40(sp)
    80206744:	7402                	ld	s0,32(sp)
    80206746:	64e2                	ld	s1,24(sp)
    80206748:	6942                	ld	s2,16(sp)
    8020674a:	69a2                	ld	s3,8(sp)
    8020674c:	6a02                	ld	s4,0(sp)
    8020674e:	6145                	addi	sp,sp,48
    80206750:	8082                	ret
        return -1;
    80206752:	557d                	li	a0,-1
}
    80206754:	8082                	ret

0000000080206756 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80206756:	715d                	addi	sp,sp,-80
    80206758:	e486                	sd	ra,72(sp)
    8020675a:	e0a2                	sd	s0,64(sp)
    8020675c:	fc26                	sd	s1,56(sp)
    8020675e:	f84a                	sd	s2,48(sp)
    80206760:	f44e                	sd	s3,40(sp)
    80206762:	f052                	sd	s4,32(sp)
    80206764:	ec56                	sd	s5,24(sp)
    80206766:	e85a                	sd	s6,16(sp)
    80206768:	e45e                	sd	s7,8(sp)
    8020676a:	0880                	addi	s0,sp,80
    8020676c:	84aa                	mv	s1,a0
    8020676e:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    80206770:	0002db97          	auipc	s7,0x2d
    80206774:	5a4bab83          	lw	s7,1444(s7) # 80233d14 <fat+0xc>
    80206778:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    8020677c:	11052703          	lw	a4,272(a0)
    80206780:	07377563          	bgeu	a4,s3,802067ea <reloc_clus+0x94>
    80206784:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    80206786:	10000ab7          	lui	s5,0x10000
    8020678a:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    8020678c:	a81d                	j	802067c2 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    8020678e:	1144c503          	lbu	a0,276(s1)
    80206792:	00000097          	auipc	ra,0x0
    80206796:	e02080e7          	jalr	-510(ra) # 80206594 <alloc_clus>
    8020679a:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    8020679e:	85ca                	mv	a1,s2
    802067a0:	10c4a503          	lw	a0,268(s1)
    802067a4:	00000097          	auipc	ra,0x0
    802067a8:	f32080e7          	jalr	-206(ra) # 802066d6 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    802067ac:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    802067b0:	1104a783          	lw	a5,272(s1)
    802067b4:	2785                	addiw	a5,a5,1
    802067b6:	0007871b          	sext.w	a4,a5
    802067ba:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    802067be:	03377663          	bgeu	a4,s3,802067ea <reloc_clus+0x94>
        int clus = read_fat(entry->cur_clus);
    802067c2:	10c4a503          	lw	a0,268(s1)
    802067c6:	00000097          	auipc	ra,0x0
    802067ca:	d58080e7          	jalr	-680(ra) # 8020651e <read_fat>
    802067ce:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    802067d2:	fd2adde3          	bge	s5,s2,802067ac <reloc_clus+0x56>
            if (alloc) {
    802067d6:	fa0b1ce3          	bnez	s6,8020678e <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    802067da:	1044a783          	lw	a5,260(s1)
    802067de:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    802067e2:	1004a823          	sw	zero,272(s1)
                return -1;
    802067e6:	557d                	li	a0,-1
    802067e8:	a881                	j	80206838 <reloc_clus+0xe2>
    }
    if (clus_num < entry->clus_cnt) {
    802067ea:	04e9f163          	bgeu	s3,a4,8020682c <reloc_clus+0xd6>
        entry->cur_clus = entry->first_clus;
    802067ee:	1044a783          	lw	a5,260(s1)
    802067f2:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    802067f6:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    802067fa:	037a6963          	bltu	s4,s7,8020682c <reloc_clus+0xd6>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    802067fe:	10000937          	lui	s2,0x10000
    80206802:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    80206804:	10c4a503          	lw	a0,268(s1)
    80206808:	00000097          	auipc	ra,0x0
    8020680c:	d16080e7          	jalr	-746(ra) # 8020651e <read_fat>
    80206810:	2501                	sext.w	a0,a0
    80206812:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    80206816:	02a96c63          	bltu	s2,a0,8020684e <reloc_clus+0xf8>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    8020681a:	1104a783          	lw	a5,272(s1)
    8020681e:	2785                	addiw	a5,a5,1
    80206820:	0007871b          	sext.w	a4,a5
    80206824:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206828:	fd376ee3          	bltu	a4,s3,80206804 <reloc_clus+0xae>
        }
    }
    return off % fat.byts_per_clus;
    8020682c:	0002d797          	auipc	a5,0x2d
    80206830:	4e87a783          	lw	a5,1256(a5) # 80233d14 <fat+0xc>
    80206834:	02fa753b          	remuw	a0,s4,a5
}
    80206838:	60a6                	ld	ra,72(sp)
    8020683a:	6406                	ld	s0,64(sp)
    8020683c:	74e2                	ld	s1,56(sp)
    8020683e:	7942                	ld	s2,48(sp)
    80206840:	79a2                	ld	s3,40(sp)
    80206842:	7a02                	ld	s4,32(sp)
    80206844:	6ae2                	ld	s5,24(sp)
    80206846:	6b42                	ld	s6,16(sp)
    80206848:	6ba2                	ld	s7,8(sp)
    8020684a:	6161                	addi	sp,sp,80
    8020684c:	8082                	ret
                panic("reloc_clus");
    8020684e:	00004517          	auipc	a0,0x4
    80206852:	5fa50513          	addi	a0,a0,1530 # 8020ae48 <digits+0xac8>
    80206856:	ffffa097          	auipc	ra,0xffffa
    8020685a:	8ee080e7          	jalr	-1810(ra) # 80200144 <panic>

000000008020685e <rw_clus>:
{
    8020685e:	7119                	addi	sp,sp,-128
    80206860:	fc86                	sd	ra,120(sp)
    80206862:	f8a2                	sd	s0,112(sp)
    80206864:	f4a6                	sd	s1,104(sp)
    80206866:	f0ca                	sd	s2,96(sp)
    80206868:	ecce                	sd	s3,88(sp)
    8020686a:	e8d2                	sd	s4,80(sp)
    8020686c:	e4d6                	sd	s5,72(sp)
    8020686e:	e0da                	sd	s6,64(sp)
    80206870:	fc5e                	sd	s7,56(sp)
    80206872:	f862                	sd	s8,48(sp)
    80206874:	f466                	sd	s9,40(sp)
    80206876:	f06a                	sd	s10,32(sp)
    80206878:	ec6e                	sd	s11,24(sp)
    8020687a:	0100                	addi	s0,sp,128
    8020687c:	f8c43423          	sd	a2,-120(s0)
    80206880:	8b36                	mv	s6,a3
    80206882:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80206884:	00f706bb          	addw	a3,a4,a5
    80206888:	0002d797          	auipc	a5,0x2d
    8020688c:	48c7a783          	lw	a5,1164(a5) # 80233d14 <fat+0xc>
    80206890:	02d7ef63          	bltu	a5,a3,802068ce <rw_clus+0x70>
    80206894:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206896:	0002d797          	auipc	a5,0x2d
    8020689a:	47278793          	addi	a5,a5,1138 # 80233d08 <fat>
    8020689e:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802068a2:	ffe5099b          	addiw	s3,a0,-2
    802068a6:	0127c603          	lbu	a2,18(a5)
    802068aa:	02c989bb          	mulw	s3,s3,a2
    802068ae:	439c                	lw	a5,0(a5)
    802068b0:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802068b4:	02d757bb          	divuw	a5,a4,a3
    802068b8:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    802068bc:	02d77abb          	remuw	s5,a4,a3
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802068c0:	0e0c0363          	beqz	s8,802069a6 <rw_clus+0x148>
    802068c4:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    802068c6:	20000d93          	li	s11,512
        if (bad == -1) {
    802068ca:	5d7d                	li	s10,-1
    802068cc:	a095                	j	80206930 <rw_clus+0xd2>
        panic("offset out of range");
    802068ce:	00004517          	auipc	a0,0x4
    802068d2:	58a50513          	addi	a0,a0,1418 # 8020ae58 <digits+0xad8>
    802068d6:	ffffa097          	auipc	ra,0xffffa
    802068da:	86e080e7          	jalr	-1938(ra) # 80200144 <panic>
                bwrite(bp);
    802068de:	854a                	mv	a0,s2
    802068e0:	ffffd097          	auipc	ra,0xffffd
    802068e4:	70a080e7          	jalr	1802(ra) # 80203fea <bwrite>
        brelse(bp);
    802068e8:	854a                	mv	a0,s2
    802068ea:	ffffd097          	auipc	ra,0xffffd
    802068ee:	73c080e7          	jalr	1852(ra) # 80204026 <brelse>
        if (bad == -1) {
    802068f2:	a02d                	j	8020691c <rw_clus+0xbe>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    802068f4:	05890613          	addi	a2,s2,88
    802068f8:	1682                	slli	a3,a3,0x20
    802068fa:	9281                	srli	a3,a3,0x20
    802068fc:	963a                	add	a2,a2,a4
    802068fe:	85da                	mv	a1,s6
    80206900:	f8843503          	ld	a0,-120(s0)
    80206904:	ffffc097          	auipc	ra,0xffffc
    80206908:	e2e080e7          	jalr	-466(ra) # 80202732 <either_copyout>
    8020690c:	8baa                	mv	s7,a0
        brelse(bp);
    8020690e:	854a                	mv	a0,s2
    80206910:	ffffd097          	auipc	ra,0xffffd
    80206914:	716080e7          	jalr	1814(ra) # 80204026 <brelse>
        if (bad == -1) {
    80206918:	07ab8763          	beq	s7,s10,80206986 <rw_clus+0x128>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    8020691c:	01448a3b          	addw	s4,s1,s4
    80206920:	01548abb          	addw	s5,s1,s5
    80206924:	1482                	slli	s1,s1,0x20
    80206926:	9081                	srli	s1,s1,0x20
    80206928:	9b26                	add	s6,s6,s1
    8020692a:	2985                	addiw	s3,s3,1
    8020692c:	058a7d63          	bgeu	s4,s8,80206986 <rw_clus+0x128>
        bp = bread(0, sec);
    80206930:	85ce                	mv	a1,s3
    80206932:	4501                	li	a0,0
    80206934:	ffffd097          	auipc	ra,0xffffd
    80206938:	5c6080e7          	jalr	1478(ra) # 80203efa <bread>
    8020693c:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020693e:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206942:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206946:	40ed863b          	subw	a2,s11,a4
    8020694a:	86be                	mv	a3,a5
    8020694c:	2781                	sext.w	a5,a5
    8020694e:	0006059b          	sext.w	a1,a2
    80206952:	00f5f363          	bgeu	a1,a5,80206958 <rw_clus+0xfa>
    80206956:	86b2                	mv	a3,a2
    80206958:	0006849b          	sext.w	s1,a3
        if (write) {
    8020695c:	f80c8ce3          	beqz	s9,802068f4 <rw_clus+0x96>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206960:	05890513          	addi	a0,s2,88
    80206964:	1682                	slli	a3,a3,0x20
    80206966:	9281                	srli	a3,a3,0x20
    80206968:	865a                	mv	a2,s6
    8020696a:	f8843583          	ld	a1,-120(s0)
    8020696e:	953a                	add	a0,a0,a4
    80206970:	ffffc097          	auipc	ra,0xffffc
    80206974:	df8080e7          	jalr	-520(ra) # 80202768 <either_copyin>
    80206978:	f7a513e3          	bne	a0,s10,802068de <rw_clus+0x80>
        brelse(bp);
    8020697c:	854a                	mv	a0,s2
    8020697e:	ffffd097          	auipc	ra,0xffffd
    80206982:	6a8080e7          	jalr	1704(ra) # 80204026 <brelse>
}
    80206986:	8552                	mv	a0,s4
    80206988:	70e6                	ld	ra,120(sp)
    8020698a:	7446                	ld	s0,112(sp)
    8020698c:	74a6                	ld	s1,104(sp)
    8020698e:	7906                	ld	s2,96(sp)
    80206990:	69e6                	ld	s3,88(sp)
    80206992:	6a46                	ld	s4,80(sp)
    80206994:	6aa6                	ld	s5,72(sp)
    80206996:	6b06                	ld	s6,64(sp)
    80206998:	7be2                	ld	s7,56(sp)
    8020699a:	7c42                	ld	s8,48(sp)
    8020699c:	7ca2                	ld	s9,40(sp)
    8020699e:	7d02                	ld	s10,32(sp)
    802069a0:	6de2                	ld	s11,24(sp)
    802069a2:	6109                	addi	sp,sp,128
    802069a4:	8082                	ret
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802069a6:	8a62                	mv	s4,s8
    802069a8:	bff9                	j	80206986 <rw_clus+0x128>

00000000802069aa <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    802069aa:	7139                	addi	sp,sp,-64
    802069ac:	fc06                	sd	ra,56(sp)
    802069ae:	f822                	sd	s0,48(sp)
    802069b0:	f426                	sd	s1,40(sp)
    802069b2:	f04a                	sd	s2,32(sp)
    802069b4:	ec4e                	sd	s3,24(sp)
    802069b6:	e852                	sd	s4,16(sp)
    802069b8:	e456                	sd	s5,8(sp)
    802069ba:	0080                	addi	s0,sp,64
    802069bc:	8a2a                	mv	s4,a0
    802069be:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    802069c0:	0002d517          	auipc	a0,0x2d
    802069c4:	4d850513          	addi	a0,a0,1240 # 80233e98 <ecache>
    802069c8:	ffffa097          	auipc	ra,0xffffa
    802069cc:	cfe080e7          	jalr	-770(ra) # 802006c6 <acquire>
    if (name) {
    802069d0:	060a8b63          	beqz	s5,80206a46 <eget+0x9c>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    802069d4:	0002d497          	auipc	s1,0x2d
    802069d8:	4844b483          	ld	s1,1156(s1) # 80233e58 <root+0x128>
    802069dc:	0002d797          	auipc	a5,0x2d
    802069e0:	35478793          	addi	a5,a5,852 # 80233d30 <root>
    802069e4:	06f48163          	beq	s1,a5,80206a46 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    802069e8:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    802069ea:	89be                	mv	s3,a5
    802069ec:	a029                	j	802069f6 <eget+0x4c>
    802069ee:	1284b483          	ld	s1,296(s1)
    802069f2:	05348a63          	beq	s1,s3,80206a46 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    802069f6:	11649783          	lh	a5,278(s1)
    802069fa:	ff279ae3          	bne	a5,s2,802069ee <eget+0x44>
    802069fe:	1204b783          	ld	a5,288(s1)
    80206a02:	ff4796e3          	bne	a5,s4,802069ee <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80206a06:	0ff00613          	li	a2,255
    80206a0a:	85d6                	mv	a1,s5
    80206a0c:	8526                	mv	a0,s1
    80206a0e:	ffffa097          	auipc	ra,0xffffa
    80206a12:	e2c080e7          	jalr	-468(ra) # 8020083a <strncmp>
    80206a16:	fd61                	bnez	a0,802069ee <eget+0x44>
                if (ep->ref++ == 0) {
    80206a18:	1184a783          	lw	a5,280(s1)
    80206a1c:	0017871b          	addiw	a4,a5,1
    80206a20:	10e4ac23          	sw	a4,280(s1)
    80206a24:	eb81                	bnez	a5,80206a34 <eget+0x8a>
                    ep->parent->ref++;
    80206a26:	1204b703          	ld	a4,288(s1)
    80206a2a:	11872783          	lw	a5,280(a4)
    80206a2e:	2785                	addiw	a5,a5,1
    80206a30:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206a34:	0002d517          	auipc	a0,0x2d
    80206a38:	46450513          	addi	a0,a0,1124 # 80233e98 <ecache>
    80206a3c:	ffffa097          	auipc	ra,0xffffa
    80206a40:	cde080e7          	jalr	-802(ra) # 8020071a <release>
                // edup(ep->parent);
                return ep;
    80206a44:	a085                	j	80206aa4 <eget+0xfa>
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206a46:	0002d497          	auipc	s1,0x2d
    80206a4a:	41a4b483          	ld	s1,1050(s1) # 80233e60 <root+0x130>
    80206a4e:	0002d797          	auipc	a5,0x2d
    80206a52:	2e278793          	addi	a5,a5,738 # 80233d30 <root>
    80206a56:	00f48a63          	beq	s1,a5,80206a6a <eget+0xc0>
    80206a5a:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206a5c:	1184a783          	lw	a5,280(s1)
    80206a60:	cf89                	beqz	a5,80206a7a <eget+0xd0>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206a62:	1304b483          	ld	s1,304(s1)
    80206a66:	fee49be3          	bne	s1,a4,80206a5c <eget+0xb2>
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206a6a:	00004517          	auipc	a0,0x4
    80206a6e:	40650513          	addi	a0,a0,1030 # 8020ae70 <digits+0xaf0>
    80206a72:	ffff9097          	auipc	ra,0xffff9
    80206a76:	6d2080e7          	jalr	1746(ra) # 80200144 <panic>
            ep->ref = 1;
    80206a7a:	4785                	li	a5,1
    80206a7c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206a80:	114a4783          	lbu	a5,276(s4)
    80206a84:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206a88:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206a8c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206a90:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206a94:	0002d517          	auipc	a0,0x2d
    80206a98:	40450513          	addi	a0,a0,1028 # 80233e98 <ecache>
    80206a9c:	ffffa097          	auipc	ra,0xffffa
    80206aa0:	c7e080e7          	jalr	-898(ra) # 8020071a <release>
    return 0;
}
    80206aa4:	8526                	mv	a0,s1
    80206aa6:	70e2                	ld	ra,56(sp)
    80206aa8:	7442                	ld	s0,48(sp)
    80206aaa:	74a2                	ld	s1,40(sp)
    80206aac:	7902                	ld	s2,32(sp)
    80206aae:	69e2                	ld	s3,24(sp)
    80206ab0:	6a42                	ld	s4,16(sp)
    80206ab2:	6aa2                	ld	s5,8(sp)
    80206ab4:	6121                	addi	sp,sp,64
    80206ab6:	8082                	ret

0000000080206ab8 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206ab8:	7139                	addi	sp,sp,-64
    80206aba:	fc06                	sd	ra,56(sp)
    80206abc:	f822                	sd	s0,48(sp)
    80206abe:	f426                	sd	s1,40(sp)
    80206ac0:	f04a                	sd	s2,32(sp)
    80206ac2:	ec4e                	sd	s3,24(sp)
    80206ac4:	0080                	addi	s0,sp,64
    80206ac6:	84aa                	mv	s1,a0
    80206ac8:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206aca:	00b5c703          	lbu	a4,11(a1)
    80206ace:	47bd                	li	a5,15
    80206ad0:	08f70563          	beq	a4,a5,80206b5a <read_entry_name+0xa2>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206ad4:	4635                	li	a2,13
    80206ad6:	4581                	li	a1,0
    80206ad8:	ffffa097          	auipc	ra,0xffffa
    80206adc:	c8a080e7          	jalr	-886(ra) # 80200762 <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206ae0:	00094703          	lbu	a4,0(s2)
    80206ae4:	02000793          	li	a5,32
    80206ae8:	0af70c63          	beq	a4,a5,80206ba0 <read_entry_name+0xe8>
    80206aec:	4785                	li	a5,1
    80206aee:	02000613          	li	a2,32
    80206af2:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206af4:	00f486b3          	add	a3,s1,a5
    80206af8:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206afc:	0007869b          	sext.w	a3,a5
    80206b00:	00f90733          	add	a4,s2,a5
    80206b04:	00074703          	lbu	a4,0(a4)
    80206b08:	00c70563          	beq	a4,a2,80206b12 <read_entry_name+0x5a>
    80206b0c:	0785                	addi	a5,a5,1
    80206b0e:	feb793e3          	bne	a5,a1,80206af4 <read_entry_name+0x3c>
        }
        if (d->sne.name[8] != ' ') {
    80206b12:	00894703          	lbu	a4,8(s2)
    80206b16:	02000793          	li	a5,32
    80206b1a:	00f70963          	beq	a4,a5,80206b2c <read_entry_name+0x74>
            buffer[i++] = '.';
    80206b1e:	00d487b3          	add	a5,s1,a3
    80206b22:	02e00713          	li	a4,46
    80206b26:	00e78023          	sb	a4,0(a5)
    80206b2a:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206b2c:	00890793          	addi	a5,s2,8
    80206b30:	94b6                	add	s1,s1,a3
    80206b32:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80206b34:	02000693          	li	a3,32
    80206b38:	0007c703          	lbu	a4,0(a5)
    80206b3c:	00d70863          	beq	a4,a3,80206b4c <read_entry_name+0x94>
            buffer[i] = d->sne.name[j];
    80206b40:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206b44:	0785                	addi	a5,a5,1
    80206b46:	0485                	addi	s1,s1,1
    80206b48:	ff2798e3          	bne	a5,s2,80206b38 <read_entry_name+0x80>
        }
    }
}
    80206b4c:	70e2                	ld	ra,56(sp)
    80206b4e:	7442                	ld	s0,48(sp)
    80206b50:	74a2                	ld	s1,40(sp)
    80206b52:	7902                	ld	s2,32(sp)
    80206b54:	69e2                	ld	s3,24(sp)
    80206b56:	6121                	addi	sp,sp,64
    80206b58:	8082                	ret
        memmove(temp, d->lne.name1, sizeof(temp));
    80206b5a:	4629                	li	a2,10
    80206b5c:	0585                	addi	a1,a1,1
    80206b5e:	fc040993          	addi	s3,s0,-64
    80206b62:	854e                	mv	a0,s3
    80206b64:	ffffa097          	auipc	ra,0xffffa
    80206b68:	c5a080e7          	jalr	-934(ra) # 802007be <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80206b6c:	4615                	li	a2,5
    80206b6e:	85ce                	mv	a1,s3
    80206b70:	8526                	mv	a0,s1
    80206b72:	ffffa097          	auipc	ra,0xffffa
    80206b76:	dd0080e7          	jalr	-560(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80206b7a:	4619                	li	a2,6
    80206b7c:	00e90593          	addi	a1,s2,14
    80206b80:	00548513          	addi	a0,s1,5
    80206b84:	ffffa097          	auipc	ra,0xffffa
    80206b88:	dbe080e7          	jalr	-578(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80206b8c:	4609                	li	a2,2
    80206b8e:	01c90593          	addi	a1,s2,28
    80206b92:	00b48513          	addi	a0,s1,11
    80206b96:	ffffa097          	auipc	ra,0xffffa
    80206b9a:	dac080e7          	jalr	-596(ra) # 80200942 <snstr>
    80206b9e:	b77d                	j	80206b4c <read_entry_name+0x94>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206ba0:	4681                	li	a3,0
    80206ba2:	bf85                	j	80206b12 <read_entry_name+0x5a>

0000000080206ba4 <fat32_init>:
{
    80206ba4:	7139                	addi	sp,sp,-64
    80206ba6:	fc06                	sd	ra,56(sp)
    80206ba8:	f822                	sd	s0,48(sp)
    80206baa:	f426                	sd	s1,40(sp)
    80206bac:	f04a                	sd	s2,32(sp)
    80206bae:	ec4e                	sd	s3,24(sp)
    80206bb0:	e852                	sd	s4,16(sp)
    80206bb2:	e456                	sd	s5,8(sp)
    80206bb4:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206bb6:	4581                	li	a1,0
    80206bb8:	4501                	li	a0,0
    80206bba:	ffffd097          	auipc	ra,0xffffd
    80206bbe:	340080e7          	jalr	832(ra) # 80203efa <bread>
    80206bc2:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206bc4:	4615                	li	a2,5
    80206bc6:	00004597          	auipc	a1,0x4
    80206bca:	2ca58593          	addi	a1,a1,714 # 8020ae90 <digits+0xb10>
    80206bce:	0aa50513          	addi	a0,a0,170
    80206bd2:	ffffa097          	auipc	ra,0xffffa
    80206bd6:	c68080e7          	jalr	-920(ra) # 8020083a <strncmp>
    80206bda:	16051863          	bnez	a0,80206d4a <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80206bde:	0002d497          	auipc	s1,0x2d
    80206be2:	12a48493          	addi	s1,s1,298 # 80233d08 <fat>
    80206be6:	4609                	li	a2,2
    80206be8:	06390593          	addi	a1,s2,99
    80206bec:	0002d517          	auipc	a0,0x2d
    80206bf0:	12c50513          	addi	a0,a0,300 # 80233d18 <fat+0x10>
    80206bf4:	ffffa097          	auipc	ra,0xffffa
    80206bf8:	bca080e7          	jalr	-1078(ra) # 802007be <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206bfc:	06594683          	lbu	a3,101(s2)
    80206c00:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206c04:	06695603          	lhu	a2,102(s2)
    80206c08:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206c0c:	06894703          	lbu	a4,104(s2)
    80206c10:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206c14:	07492783          	lw	a5,116(s2)
    80206c18:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206c1a:	07892783          	lw	a5,120(s2)
    80206c1e:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80206c20:	07c92583          	lw	a1,124(s2)
    80206c24:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206c26:	08492503          	lw	a0,132(s2)
    80206c2a:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206c2c:	02b7073b          	mulw	a4,a4,a1
    80206c30:	9f31                	addw	a4,a4,a2
    80206c32:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80206c34:	9f99                	subw	a5,a5,a4
    80206c36:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80206c38:	02d7d7bb          	divuw	a5,a5,a3
    80206c3c:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80206c3e:	0104d783          	lhu	a5,16(s1)
    80206c42:	02d787bb          	mulw	a5,a5,a3
    80206c46:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80206c48:	854a                	mv	a0,s2
    80206c4a:	ffffd097          	auipc	ra,0xffffd
    80206c4e:	3dc080e7          	jalr	988(ra) # 80204026 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80206c52:	0104d703          	lhu	a4,16(s1)
    80206c56:	20000793          	li	a5,512
    80206c5a:	10f71063          	bne	a4,a5,80206d5a <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80206c5e:	00004597          	auipc	a1,0x4
    80206c62:	26a58593          	addi	a1,a1,618 # 8020aec8 <digits+0xb48>
    80206c66:	0002d517          	auipc	a0,0x2d
    80206c6a:	23250513          	addi	a0,a0,562 # 80233e98 <ecache>
    80206c6e:	ffffa097          	auipc	ra,0xffffa
    80206c72:	a14080e7          	jalr	-1516(ra) # 80200682 <initlock>
    memset(&root, 0, sizeof(root));
    80206c76:	0002d497          	auipc	s1,0x2d
    80206c7a:	09248493          	addi	s1,s1,146 # 80233d08 <fat>
    80206c7e:	0002d917          	auipc	s2,0x2d
    80206c82:	0b290913          	addi	s2,s2,178 # 80233d30 <root>
    80206c86:	16800613          	li	a2,360
    80206c8a:	4581                	li	a1,0
    80206c8c:	854a                	mv	a0,s2
    80206c8e:	ffffa097          	auipc	ra,0xffffa
    80206c92:	ad4080e7          	jalr	-1324(ra) # 80200762 <memset>
    initsleeplock(&root.lock, "entry");
    80206c96:	00004597          	auipc	a1,0x4
    80206c9a:	23a58593          	addi	a1,a1,570 # 8020aed0 <digits+0xb50>
    80206c9e:	0002d517          	auipc	a0,0x2d
    80206ca2:	1ca50513          	addi	a0,a0,458 # 80233e68 <root+0x138>
    80206ca6:	ffffd097          	auipc	ra,0xffffd
    80206caa:	496080e7          	jalr	1174(ra) # 8020413c <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80206cae:	47d1                	li	a5,20
    80206cb0:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206cb4:	50dc                	lw	a5,36(s1)
    80206cb6:	12f4aa23          	sw	a5,308(s1)
    80206cba:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80206cbe:	4785                	li	a5,1
    80206cc0:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206cc4:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206cc8:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206ccc:	0002d497          	auipc	s1,0x2d
    80206cd0:	1e448493          	addi	s1,s1,484 # 80233eb0 <ecache+0x18>
        de->next = root.next;
    80206cd4:	0002d917          	auipc	s2,0x2d
    80206cd8:	03490913          	addi	s2,s2,52 # 80233d08 <fat>
        de->prev = &root;
    80206cdc:	0002da97          	auipc	s5,0x2d
    80206ce0:	054a8a93          	addi	s5,s5,84 # 80233d30 <root>
        initsleeplock(&de->lock, "entry");
    80206ce4:	00004a17          	auipc	s4,0x4
    80206ce8:	1eca0a13          	addi	s4,s4,492 # 8020aed0 <digits+0xb50>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206cec:	00032997          	auipc	s3,0x32
    80206cf0:	81498993          	addi	s3,s3,-2028 # 80238500 <cons>
        de->dev = 0;
    80206cf4:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206cf8:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206cfc:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80206d00:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206d04:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206d08:	15093783          	ld	a5,336(s2)
    80206d0c:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80206d10:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206d14:	85d2                	mv	a1,s4
    80206d16:	13848513          	addi	a0,s1,312
    80206d1a:	ffffd097          	auipc	ra,0xffffd
    80206d1e:	422080e7          	jalr	1058(ra) # 8020413c <initsleeplock>
        root.next->prev = de;
    80206d22:	15093783          	ld	a5,336(s2)
    80206d26:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206d2a:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206d2e:	16848493          	addi	s1,s1,360
    80206d32:	fd3491e3          	bne	s1,s3,80206cf4 <fat32_init+0x150>
}
    80206d36:	4501                	li	a0,0
    80206d38:	70e2                	ld	ra,56(sp)
    80206d3a:	7442                	ld	s0,48(sp)
    80206d3c:	74a2                	ld	s1,40(sp)
    80206d3e:	7902                	ld	s2,32(sp)
    80206d40:	69e2                	ld	s3,24(sp)
    80206d42:	6a42                	ld	s4,16(sp)
    80206d44:	6aa2                	ld	s5,8(sp)
    80206d46:	6121                	addi	sp,sp,64
    80206d48:	8082                	ret
        panic("not FAT32 volume");
    80206d4a:	00004517          	auipc	a0,0x4
    80206d4e:	14e50513          	addi	a0,a0,334 # 8020ae98 <digits+0xb18>
    80206d52:	ffff9097          	auipc	ra,0xffff9
    80206d56:	3f2080e7          	jalr	1010(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80206d5a:	00004517          	auipc	a0,0x4
    80206d5e:	15650513          	addi	a0,a0,342 # 8020aeb0 <digits+0xb30>
    80206d62:	ffff9097          	auipc	ra,0xffff9
    80206d66:	3e2080e7          	jalr	994(ra) # 80200144 <panic>

0000000080206d6a <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d6a:	10852783          	lw	a5,264(a0)
    80206d6e:	0ed7e863          	bltu	a5,a3,80206e5e <eread+0xf4>
{
    80206d72:	711d                	addi	sp,sp,-96
    80206d74:	ec86                	sd	ra,88(sp)
    80206d76:	e8a2                	sd	s0,80(sp)
    80206d78:	e4a6                	sd	s1,72(sp)
    80206d7a:	e0ca                	sd	s2,64(sp)
    80206d7c:	fc4e                	sd	s3,56(sp)
    80206d7e:	f852                	sd	s4,48(sp)
    80206d80:	f456                	sd	s5,40(sp)
    80206d82:	f05a                	sd	s6,32(sp)
    80206d84:	ec5e                	sd	s7,24(sp)
    80206d86:	e862                	sd	s8,16(sp)
    80206d88:	e466                	sd	s9,8(sp)
    80206d8a:	e06a                	sd	s10,0(sp)
    80206d8c:	1080                	addi	s0,sp,96
    80206d8e:	8a2a                	mv	s4,a0
    80206d90:	8bae                	mv	s7,a1
    80206d92:	8ab2                	mv	s5,a2
    80206d94:	8936                	mv	s2,a3
    80206d96:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d98:	9eb9                	addw	a3,a3,a4
        return 0;
    80206d9a:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d9c:	0b26e163          	bltu	a3,s2,80206e3e <eread+0xd4>
    80206da0:	100a4703          	lbu	a4,256(s4)
    80206da4:	8b41                	andi	a4,a4,16
    80206da6:	ef41                	bnez	a4,80206e3e <eread+0xd4>
    if (off + n > entry->file_size) {
    80206da8:	00d7f463          	bgeu	a5,a3,80206db0 <eread+0x46>
        n = entry->file_size - off;
    80206dac:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206db0:	10ca2703          	lw	a4,268(s4)
    80206db4:	100007b7          	lui	a5,0x10000
    80206db8:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80206dba:	06e7ef63          	bltu	a5,a4,80206e38 <eread+0xce>
    80206dbe:	080b0e63          	beqz	s6,80206e5a <eread+0xf0>
    80206dc2:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206dc4:	0002dc97          	auipc	s9,0x2d
    80206dc8:	f44c8c93          	addi	s9,s9,-188 # 80233d08 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206dcc:	8c3e                	mv	s8,a5
    80206dce:	a82d                	j	80206e08 <eread+0x9e>
    80206dd0:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80206dd4:	87ea                	mv	a5,s10
    80206dd6:	86d6                	mv	a3,s5
    80206dd8:	865e                	mv	a2,s7
    80206dda:	4581                	li	a1,0
    80206ddc:	10ca2503          	lw	a0,268(s4)
    80206de0:	00000097          	auipc	ra,0x0
    80206de4:	a7e080e7          	jalr	-1410(ra) # 8020685e <rw_clus>
    80206de8:	2501                	sext.w	a0,a0
    80206dea:	04ad1863          	bne	s10,a0,80206e3a <eread+0xd0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206dee:	013489bb          	addw	s3,s1,s3
    80206df2:	0124893b          	addw	s2,s1,s2
    80206df6:	1482                	slli	s1,s1,0x20
    80206df8:	9081                	srli	s1,s1,0x20
    80206dfa:	9aa6                	add	s5,s5,s1
    80206dfc:	10ca2783          	lw	a5,268(s4)
    80206e00:	02fc6d63          	bltu	s8,a5,80206e3a <eread+0xd0>
    80206e04:	0369fb63          	bgeu	s3,s6,80206e3a <eread+0xd0>
        reloc_clus(entry, off, 0);
    80206e08:	4601                	li	a2,0
    80206e0a:	85ca                	mv	a1,s2
    80206e0c:	8552                	mv	a0,s4
    80206e0e:	00000097          	auipc	ra,0x0
    80206e12:	948080e7          	jalr	-1720(ra) # 80206756 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206e16:	00cca683          	lw	a3,12(s9)
    80206e1a:	02d9763b          	remuw	a2,s2,a3
    80206e1e:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206e22:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206e26:	9e91                	subw	a3,a3,a2
    80206e28:	84be                	mv	s1,a5
    80206e2a:	2781                	sext.w	a5,a5
    80206e2c:	0006861b          	sext.w	a2,a3
    80206e30:	faf670e3          	bgeu	a2,a5,80206dd0 <eread+0x66>
    80206e34:	84b6                	mv	s1,a3
    80206e36:	bf69                	j	80206dd0 <eread+0x66>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206e38:	4981                	li	s3,0
    return tot;
    80206e3a:	0009851b          	sext.w	a0,s3
}
    80206e3e:	60e6                	ld	ra,88(sp)
    80206e40:	6446                	ld	s0,80(sp)
    80206e42:	64a6                	ld	s1,72(sp)
    80206e44:	6906                	ld	s2,64(sp)
    80206e46:	79e2                	ld	s3,56(sp)
    80206e48:	7a42                	ld	s4,48(sp)
    80206e4a:	7aa2                	ld	s5,40(sp)
    80206e4c:	7b02                	ld	s6,32(sp)
    80206e4e:	6be2                	ld	s7,24(sp)
    80206e50:	6c42                	ld	s8,16(sp)
    80206e52:	6ca2                	ld	s9,8(sp)
    80206e54:	6d02                	ld	s10,0(sp)
    80206e56:	6125                	addi	sp,sp,96
    80206e58:	8082                	ret
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206e5a:	89da                	mv	s3,s6
    80206e5c:	bff9                	j	80206e3a <eread+0xd0>
        return 0;
    80206e5e:	4501                	li	a0,0
}
    80206e60:	8082                	ret

0000000080206e62 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206e62:	10852783          	lw	a5,264(a0)
    80206e66:	0ed7e463          	bltu	a5,a3,80206f4e <ewrite+0xec>
{
    80206e6a:	711d                	addi	sp,sp,-96
    80206e6c:	ec86                	sd	ra,88(sp)
    80206e6e:	e8a2                	sd	s0,80(sp)
    80206e70:	e4a6                	sd	s1,72(sp)
    80206e72:	e0ca                	sd	s2,64(sp)
    80206e74:	fc4e                	sd	s3,56(sp)
    80206e76:	f852                	sd	s4,48(sp)
    80206e78:	f456                	sd	s5,40(sp)
    80206e7a:	f05a                	sd	s6,32(sp)
    80206e7c:	ec5e                	sd	s7,24(sp)
    80206e7e:	e862                	sd	s8,16(sp)
    80206e80:	e466                	sd	s9,8(sp)
    80206e82:	1080                	addi	s0,sp,96
    80206e84:	8aaa                	mv	s5,a0
    80206e86:	8bae                	mv	s7,a1
    80206e88:	8a32                	mv	s4,a2
    80206e8a:	8936                	mv	s2,a3
    80206e8c:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206e8e:	00e687bb          	addw	a5,a3,a4
    80206e92:	0cd7e063          	bltu	a5,a3,80206f52 <ewrite+0xf0>
    80206e96:	02069793          	slli	a5,a3,0x20
    80206e9a:	9381                	srli	a5,a5,0x20
    80206e9c:	1702                	slli	a4,a4,0x20
    80206e9e:	9301                	srli	a4,a4,0x20
    80206ea0:	97ba                	add	a5,a5,a4
    80206ea2:	577d                	li	a4,-1
    80206ea4:	9301                	srli	a4,a4,0x20
    80206ea6:	0af76863          	bltu	a4,a5,80206f56 <ewrite+0xf4>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80206eaa:	10054783          	lbu	a5,256(a0)
    80206eae:	8b85                	andi	a5,a5,1
    80206eb0:	e7cd                	bnez	a5,80206f5a <ewrite+0xf8>
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80206eb2:	10452783          	lw	a5,260(a0)
    80206eb6:	cb89                	beqz	a5,80206ec8 <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206eb8:	080b0963          	beqz	s6,80206f4a <ewrite+0xe8>
    80206ebc:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206ebe:	0002dc17          	auipc	s8,0x2d
    80206ec2:	e4ac0c13          	addi	s8,s8,-438 # 80233d08 <fat>
    80206ec6:	a891                	j	80206f1a <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80206ec8:	11454503          	lbu	a0,276(a0)
    80206ecc:	fffff097          	auipc	ra,0xfffff
    80206ed0:	6c8080e7          	jalr	1736(ra) # 80206594 <alloc_clus>
    80206ed4:	2501                	sext.w	a0,a0
    80206ed6:	10aaa223          	sw	a0,260(s5)
    80206eda:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80206ede:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80206ee2:	4785                	li	a5,1
    80206ee4:	10fa8aa3          	sb	a5,277(s5)
    80206ee8:	bfc1                	j	80206eb8 <ewrite+0x56>
    80206eea:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80206eee:	87e6                	mv	a5,s9
    80206ef0:	86d2                	mv	a3,s4
    80206ef2:	865e                	mv	a2,s7
    80206ef4:	4585                	li	a1,1
    80206ef6:	10caa503          	lw	a0,268(s5)
    80206efa:	00000097          	auipc	ra,0x0
    80206efe:	964080e7          	jalr	-1692(ra) # 8020685e <rw_clus>
    80206f02:	2501                	sext.w	a0,a0
    80206f04:	04ac9d63          	bne	s9,a0,80206f5e <ewrite+0xfc>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206f08:	013489bb          	addw	s3,s1,s3
    80206f0c:	0124893b          	addw	s2,s1,s2
    80206f10:	1482                	slli	s1,s1,0x20
    80206f12:	9081                	srli	s1,s1,0x20
    80206f14:	9a26                	add	s4,s4,s1
    80206f16:	0569f463          	bgeu	s3,s6,80206f5e <ewrite+0xfc>
        reloc_clus(entry, off, 1);
    80206f1a:	4605                	li	a2,1
    80206f1c:	85ca                	mv	a1,s2
    80206f1e:	8556                	mv	a0,s5
    80206f20:	00000097          	auipc	ra,0x0
    80206f24:	836080e7          	jalr	-1994(ra) # 80206756 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f28:	00cc2683          	lw	a3,12(s8)
    80206f2c:	02d9763b          	remuw	a2,s2,a3
    80206f30:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206f34:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f38:	9e91                	subw	a3,a3,a2
    80206f3a:	84be                	mv	s1,a5
    80206f3c:	2781                	sext.w	a5,a5
    80206f3e:	0006861b          	sext.w	a2,a3
    80206f42:	faf674e3          	bgeu	a2,a5,80206eea <ewrite+0x88>
    80206f46:	84b6                	mv	s1,a3
    80206f48:	b74d                	j	80206eea <ewrite+0x88>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206f4a:	89da                	mv	s3,s6
    80206f4c:	a015                	j	80206f70 <ewrite+0x10e>
        return -1;
    80206f4e:	557d                	li	a0,-1
}
    80206f50:	8082                	ret
        return -1;
    80206f52:	557d                	li	a0,-1
    80206f54:	a005                	j	80206f74 <ewrite+0x112>
    80206f56:	557d                	li	a0,-1
    80206f58:	a831                	j	80206f74 <ewrite+0x112>
    80206f5a:	557d                	li	a0,-1
    80206f5c:	a821                	j	80206f74 <ewrite+0x112>
        if(off > entry->file_size) {
    80206f5e:	108aa783          	lw	a5,264(s5)
    80206f62:	0127f763          	bgeu	a5,s2,80206f70 <ewrite+0x10e>
            entry->file_size = off;
    80206f66:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80206f6a:	4785                	li	a5,1
    80206f6c:	10fa8aa3          	sb	a5,277(s5)
    return tot;
    80206f70:	0009851b          	sext.w	a0,s3
}
    80206f74:	60e6                	ld	ra,88(sp)
    80206f76:	6446                	ld	s0,80(sp)
    80206f78:	64a6                	ld	s1,72(sp)
    80206f7a:	6906                	ld	s2,64(sp)
    80206f7c:	79e2                	ld	s3,56(sp)
    80206f7e:	7a42                	ld	s4,48(sp)
    80206f80:	7aa2                	ld	s5,40(sp)
    80206f82:	7b02                	ld	s6,32(sp)
    80206f84:	6be2                	ld	s7,24(sp)
    80206f86:	6c42                	ld	s8,16(sp)
    80206f88:	6ca2                	ld	s9,8(sp)
    80206f8a:	6125                	addi	sp,sp,96
    80206f8c:	8082                	ret

0000000080206f8e <formatname>:
{
    80206f8e:	7179                	addi	sp,sp,-48
    80206f90:	f406                	sd	ra,40(sp)
    80206f92:	f022                	sd	s0,32(sp)
    80206f94:	ec26                	sd	s1,24(sp)
    80206f96:	e84a                	sd	s2,16(sp)
    80206f98:	e44e                	sd	s3,8(sp)
    80206f9a:	e052                	sd	s4,0(sp)
    80206f9c:	1800                	addi	s0,sp,48
    80206f9e:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80206fa0:	02000793          	li	a5,32
    80206fa4:	02e00713          	li	a4,46
    80206fa8:	a011                	j	80206fac <formatname+0x1e>
    80206faa:	0485                	addi	s1,s1,1
    80206fac:	0004c583          	lbu	a1,0(s1)
    80206fb0:	fef58de3          	beq	a1,a5,80206faa <formatname+0x1c>
    80206fb4:	fee58be3          	beq	a1,a4,80206faa <formatname+0x1c>
    for (p = name; *p; p++) {
    80206fb8:	c1b9                	beqz	a1,80206ffe <formatname+0x70>
    80206fba:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80206fbc:	49fd                	li	s3,31
    80206fbe:	00008a17          	auipc	s4,0x8
    80206fc2:	d92a0a13          	addi	s4,s4,-622 # 8020ed50 <illegal.1>
    80206fc6:	02b9fe63          	bgeu	s3,a1,80207002 <formatname+0x74>
    80206fca:	8552                	mv	a0,s4
    80206fcc:	ffffa097          	auipc	ra,0xffffa
    80206fd0:	9f4080e7          	jalr	-1548(ra) # 802009c0 <strchr>
    80206fd4:	e121                	bnez	a0,80207014 <formatname+0x86>
    for (p = name; *p; p++) {
    80206fd6:	0905                	addi	s2,s2,1
    80206fd8:	00094583          	lbu	a1,0(s2)
    80206fdc:	f5ed                	bnez	a1,80206fc6 <formatname+0x38>
        if (*p != ' ') {
    80206fde:	02000693          	li	a3,32
    80206fe2:	874a                	mv	a4,s2
    while (p-- > name) {
    80206fe4:	0124fb63          	bgeu	s1,s2,80206ffa <formatname+0x6c>
        if (*p != ' ') {
    80206fe8:	197d                	addi	s2,s2,-1
    80206fea:	00094783          	lbu	a5,0(s2)
    80206fee:	fed78ae3          	beq	a5,a3,80206fe2 <formatname+0x54>
            p[1] = '\0';
    80206ff2:	00070023          	sb	zero,0(a4)
            break;
    80206ff6:	8526                	mv	a0,s1
    80206ff8:	a031                	j	80207004 <formatname+0x76>
    80206ffa:	8526                	mv	a0,s1
    80206ffc:	a021                	j	80207004 <formatname+0x76>
    for (p = name; *p; p++) {
    80206ffe:	8526                	mv	a0,s1
    80207000:	a011                	j	80207004 <formatname+0x76>
            return 0;
    80207002:	4501                	li	a0,0
}
    80207004:	70a2                	ld	ra,40(sp)
    80207006:	7402                	ld	s0,32(sp)
    80207008:	64e2                	ld	s1,24(sp)
    8020700a:	6942                	ld	s2,16(sp)
    8020700c:	69a2                	ld	s3,8(sp)
    8020700e:	6a02                	ld	s4,0(sp)
    80207010:	6145                	addi	sp,sp,48
    80207012:	8082                	ret
            return 0;
    80207014:	4501                	li	a0,0
    80207016:	b7fd                	j	80207004 <formatname+0x76>

0000000080207018 <cal_checksum>:
{
    80207018:	1141                	addi	sp,sp,-16
    8020701a:	e422                	sd	s0,8(sp)
    8020701c:	0800                	addi	s0,sp,16
    8020701e:	87aa                	mv	a5,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80207020:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80207024:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80207026:	0075171b          	slliw	a4,a0,0x7
    8020702a:	0785                	addi	a5,a5,1
    8020702c:	0015551b          	srliw	a0,a0,0x1
    80207030:	fff7c683          	lbu	a3,-1(a5)
    80207034:	9d35                	addw	a0,a0,a3
    80207036:	953a                	add	a0,a0,a4
    80207038:	0ff57513          	zext.b	a0,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    8020703c:	fef615e3          	bne	a2,a5,80207026 <cal_checksum+0xe>
}
    80207040:	6422                	ld	s0,8(sp)
    80207042:	0141                	addi	sp,sp,16
    80207044:	8082                	ret

0000000080207046 <emake>:
{
    80207046:	7131                	addi	sp,sp,-192
    80207048:	fd06                	sd	ra,184(sp)
    8020704a:	f922                	sd	s0,176(sp)
    8020704c:	f526                	sd	s1,168(sp)
    8020704e:	f14a                	sd	s2,160(sp)
    80207050:	ed4e                	sd	s3,152(sp)
    80207052:	e952                	sd	s4,144(sp)
    80207054:	e556                	sd	s5,136(sp)
    80207056:	e15a                	sd	s6,128(sp)
    80207058:	fcde                	sd	s7,120(sp)
    8020705a:	f8e2                	sd	s8,112(sp)
    8020705c:	f4e6                	sd	s9,104(sp)
    8020705e:	f0ea                	sd	s10,96(sp)
    80207060:	ecee                	sd	s11,88(sp)
    80207062:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207064:	10054783          	lbu	a5,256(a0)
    80207068:	8bc1                	andi	a5,a5,16
    8020706a:	c3d5                	beqz	a5,8020710e <emake+0xc8>
    8020706c:	8b2a                	mv	s6,a0
    8020706e:	8d2e                	mv	s10,a1
    80207070:	8cb2                	mv	s9,a2
    if (off % sizeof(union dentry))
    80207072:	01f67793          	andi	a5,a2,31
    80207076:	e7c5                	bnez	a5,8020711e <emake+0xd8>
    memset(&de, 0, sizeof(de));
    80207078:	02000613          	li	a2,32
    8020707c:	4581                	li	a1,0
    8020707e:	f7040513          	addi	a0,s0,-144
    80207082:	ffff9097          	auipc	ra,0xffff9
    80207086:	6e0080e7          	jalr	1760(ra) # 80200762 <memset>
    if (off <= 32) {
    8020708a:	02000793          	li	a5,32
    8020708e:	0b97ec63          	bltu	a5,s9,80207146 <emake+0x100>
        if (off == 0) {
    80207092:	080c9e63          	bnez	s9,8020712e <emake+0xe8>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80207096:	462d                	li	a2,11
    80207098:	00004597          	auipc	a1,0x4
    8020709c:	e6858593          	addi	a1,a1,-408 # 8020af00 <digits+0xb80>
    802070a0:	f7040513          	addi	a0,s0,-144
    802070a4:	ffff9097          	auipc	ra,0xffff9
    802070a8:	7d2080e7          	jalr	2002(ra) # 80200876 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    802070ac:	47c1                	li	a5,16
    802070ae:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    802070b2:	104d2783          	lw	a5,260(s10) # fffffffffffff104 <ebss_clear+0xffffffff7fdc3104>
    802070b6:	0107d71b          	srliw	a4,a5,0x10
    802070ba:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    802070be:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    802070c2:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    802070c6:	4605                	li	a2,1
    802070c8:	85e6                	mv	a1,s9
    802070ca:	855a                	mv	a0,s6
    802070cc:	fffff097          	auipc	ra,0xfffff
    802070d0:	68a080e7          	jalr	1674(ra) # 80206756 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802070d4:	02000793          	li	a5,32
    802070d8:	0005071b          	sext.w	a4,a0
    802070dc:	f7040693          	addi	a3,s0,-144
    802070e0:	4601                	li	a2,0
    802070e2:	4585                	li	a1,1
    802070e4:	10cb2503          	lw	a0,268(s6)
    802070e8:	fffff097          	auipc	ra,0xfffff
    802070ec:	776080e7          	jalr	1910(ra) # 8020685e <rw_clus>
}
    802070f0:	70ea                	ld	ra,184(sp)
    802070f2:	744a                	ld	s0,176(sp)
    802070f4:	74aa                	ld	s1,168(sp)
    802070f6:	790a                	ld	s2,160(sp)
    802070f8:	69ea                	ld	s3,152(sp)
    802070fa:	6a4a                	ld	s4,144(sp)
    802070fc:	6aaa                	ld	s5,136(sp)
    802070fe:	6b0a                	ld	s6,128(sp)
    80207100:	7be6                	ld	s7,120(sp)
    80207102:	7c46                	ld	s8,112(sp)
    80207104:	7ca6                	ld	s9,104(sp)
    80207106:	7d06                	ld	s10,96(sp)
    80207108:	6de6                	ld	s11,88(sp)
    8020710a:	6129                	addi	sp,sp,192
    8020710c:	8082                	ret
        panic("emake: not dir");
    8020710e:	00004517          	auipc	a0,0x4
    80207112:	dca50513          	addi	a0,a0,-566 # 8020aed8 <digits+0xb58>
    80207116:	ffff9097          	auipc	ra,0xffff9
    8020711a:	02e080e7          	jalr	46(ra) # 80200144 <panic>
        panic("emake: not aligned");
    8020711e:	00004517          	auipc	a0,0x4
    80207122:	dca50513          	addi	a0,a0,-566 # 8020aee8 <digits+0xb68>
    80207126:	ffff9097          	auipc	ra,0xffff9
    8020712a:	01e080e7          	jalr	30(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    8020712e:	462d                	li	a2,11
    80207130:	00004597          	auipc	a1,0x4
    80207134:	de058593          	addi	a1,a1,-544 # 8020af10 <digits+0xb90>
    80207138:	f7040513          	addi	a0,s0,-144
    8020713c:	ffff9097          	auipc	ra,0xffff9
    80207140:	73a080e7          	jalr	1850(ra) # 80200876 <strncpy>
    80207144:	b7a5                	j	802070ac <emake+0x66>
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    80207146:	896a                	mv	s2,s10
    80207148:	856a                	mv	a0,s10
    8020714a:	ffff9097          	auipc	ra,0xffff9
    8020714e:	79c080e7          	jalr	1948(ra) # 802008e6 <strlen>
    80207152:	f4a43423          	sd	a0,-184(s0)
    80207156:	00c5071b          	addiw	a4,a0,12
    8020715a:	47b5                	li	a5,13
    8020715c:	02f747bb          	divw	a5,a4,a5
    80207160:	f4f42c23          	sw	a5,-168(s0)
    80207164:	00078d9b          	sext.w	s11,a5
        memset(shortname, 0, sizeof(shortname));
    80207168:	4631                	li	a2,12
    8020716a:	4581                	li	a1,0
    8020716c:	f6040513          	addi	a0,s0,-160
    80207170:	ffff9097          	auipc	ra,0xffff9
    80207174:	5f2080e7          	jalr	1522(ra) # 80200762 <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80207178:	856a                	mv	a0,s10
    8020717a:	ffff9097          	auipc	ra,0xffff9
    8020717e:	76c080e7          	jalr	1900(ra) # 802008e6 <strlen>
    80207182:	fff5079b          	addiw	a5,a0,-1
    80207186:	0207cf63          	bltz	a5,802071c4 <emake+0x17e>
    8020718a:	97ea                	add	a5,a5,s10
    8020718c:	ffed0693          	addi	a3,s10,-2
    80207190:	96aa                	add	a3,a3,a0
    80207192:	fff5071b          	addiw	a4,a0,-1
    80207196:	1702                	slli	a4,a4,0x20
    80207198:	9301                	srli	a4,a4,0x20
    8020719a:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    8020719c:	02e00613          	li	a2,46
    802071a0:	89be                	mv	s3,a5
    802071a2:	0007c703          	lbu	a4,0(a5)
    802071a6:	00c70663          	beq	a4,a2,802071b2 <emake+0x16c>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802071aa:	17fd                	addi	a5,a5,-1
    802071ac:	fed79ae3          	bne	a5,a3,802071a0 <emake+0x15a>
    char c, *p = name;
    802071b0:	89ea                	mv	s3,s10
        shortname[i++] = c;
    802071b2:	4481                	li	s1,0
        if (i == 8 && p) {
    802071b4:	4aa1                	li	s5,8
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802071b6:	4ba9                	li	s7,10
        if (c >= 'a' && c <= 'z') {
    802071b8:	4c65                	li	s8,25
                memset(shortname + i, ' ', 8 - i);
    802071ba:	f6040793          	addi	a5,s0,-160
    802071be:	f4f43823          	sd	a5,-176(s0)
    802071c2:	a8d9                	j	80207298 <emake+0x252>
    char c, *p = name;
    802071c4:	89ea                	mv	s3,s10
    802071c6:	b7f5                	j	802071b2 <emake+0x16c>
        if (i == 8 && p) {
    802071c8:	22098b63          	beqz	s3,802073fe <emake+0x3b8>
            if (p + 1 < name) { break; }            // no '.'
    802071cc:	0985                	addi	s3,s3,1
    802071ce:	0949fc63          	bgeu	s3,s4,80207266 <emake+0x220>
    802071d2:	f6040793          	addi	a5,s0,-160
    802071d6:	97a6                	add	a5,a5,s1
        shortname[i++] = ' ';
    802071d8:	02000693          	li	a3,32
    while (i < CHAR_SHORT_NAME) {
    802071dc:	4729                	li	a4,10
        shortname[i++] = ' ';
    802071de:	2485                	addiw	s1,s1,1
    802071e0:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    802071e4:	0785                	addi	a5,a5,1
    802071e6:	fe975ce3          	bge	a4,s1,802071de <emake+0x198>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    802071ea:	f6040513          	addi	a0,s0,-160
    802071ee:	00000097          	auipc	ra,0x0
    802071f2:	e2a080e7          	jalr	-470(ra) # 80207018 <cal_checksum>
    802071f6:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    802071fa:	47bd                	li	a5,15
    802071fc:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80207200:	f4843783          	ld	a5,-184(s0)
    80207204:	14f05c63          	blez	a5,8020735c <emake+0x316>
    80207208:	f5842783          	lw	a5,-168(s0)
    8020720c:	37fd                	addiw	a5,a5,-1
    8020720e:	f4f42223          	sw	a5,-188(s0)
    80207212:	00179b9b          	slliw	s7,a5,0x1
    80207216:	00fb8bbb          	addw	s7,s7,a5
    8020721a:	002b9b9b          	slliw	s7,s7,0x2
    8020721e:	00fb8bbb          	addw	s7,s7,a5
    80207222:	9bea                	add	s7,s7,s10
    80207224:	8aee                	mv	s5,s11
    80207226:	8c66                	mv	s8,s9
            int end = 0;
    80207228:	4981                	li	s3,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020722a:	f7140793          	addi	a5,s0,-143
    8020722e:	f4f43823          	sd	a5,-176(s0)
    80207232:	0ff00913          	li	s2,255
                    case 5:     w = (uint8 *)de.lne.name2; break;
    80207236:	f7e40793          	addi	a5,s0,-130
    8020723a:	f4f43c23          	sd	a5,-168(s0)
                switch (j) {
    8020723e:	44ad                	li	s1,11
    80207240:	f8c40a13          	addi	s4,s0,-116
    80207244:	a0c5                	j	80207324 <emake+0x2de>
            if (name > p) {                    // last '.'
    80207246:	0549f663          	bgeu	s3,s4,80207292 <emake+0x24c>
                memset(shortname + i, ' ', 8 - i);
    8020724a:	47a1                	li	a5,8
    8020724c:	4097863b          	subw	a2,a5,s1
    80207250:	02000593          	li	a1,32
    80207254:	f5043783          	ld	a5,-176(s0)
    80207258:	00978533          	add	a0,a5,s1
    8020725c:	ffff9097          	auipc	ra,0xffff9
    80207260:	506080e7          	jalr	1286(ra) # 80200762 <memset>
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207264:	89d2                	mv	s3,s4
        shortname[i++] = c;
    80207266:	8a4e                	mv	s4,s3
    80207268:	84d6                	mv	s1,s5
    8020726a:	4981                	li	s3,0
    8020726c:	a02d                	j	80207296 <emake+0x250>
            if (strchr(illegal, c) != NULL) {
    8020726e:	85ca                	mv	a1,s2
    80207270:	00008517          	auipc	a0,0x8
    80207274:	af050513          	addi	a0,a0,-1296 # 8020ed60 <illegal.0>
    80207278:	ffff9097          	auipc	ra,0xffff9
    8020727c:	748080e7          	jalr	1864(ra) # 802009c0 <strchr>
    80207280:	c119                	beqz	a0,80207286 <emake+0x240>
                c = '_';
    80207282:	05f00913          	li	s2,95
        shortname[i++] = c;
    80207286:	f9048793          	addi	a5,s1,-112
    8020728a:	97a2                	add	a5,a5,s0
    8020728c:	fd278823          	sb	s2,-48(a5)
    80207290:	2485                	addiw	s1,s1,1
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207292:	f49bcce3          	blt	s7,s1,802071ea <emake+0x1a4>
        shortname[i++] = c;
    80207296:	8952                	mv	s2,s4
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207298:	00190a13          	addi	s4,s2,1
    8020729c:	00094903          	lbu	s2,0(s2)
    802072a0:	02090663          	beqz	s2,802072cc <emake+0x286>
        if (i == 8 && p) {
    802072a4:	f35482e3          	beq	s1,s5,802071c8 <emake+0x182>
        if (c == ' ') { continue; }
    802072a8:	02000793          	li	a5,32
    802072ac:	fef903e3          	beq	s2,a5,80207292 <emake+0x24c>
        if (c == '.') {
    802072b0:	02e00793          	li	a5,46
    802072b4:	f8f909e3          	beq	s2,a5,80207246 <emake+0x200>
        if (c >= 'a' && c <= 'z') {
    802072b8:	f9f9079b          	addiw	a5,s2,-97
    802072bc:	0ff7f793          	zext.b	a5,a5
    802072c0:	fafc67e3          	bltu	s8,a5,8020726e <emake+0x228>
            c += 'A' - 'a';
    802072c4:	3901                	addiw	s2,s2,-32
    802072c6:	0ff97913          	zext.b	s2,s2
    802072ca:	bf75                	j	80207286 <emake+0x240>
    while (i < CHAR_SHORT_NAME) {
    802072cc:	47a9                	li	a5,10
    802072ce:	f097d2e3          	bge	a5,s1,802071d2 <emake+0x18c>
    802072d2:	bf21                	j	802071ea <emake+0x1a4>
                de.lne.order |= LAST_LONG_ENTRY;
    802072d4:	0407e793          	ori	a5,a5,64
    802072d8:	f6f40823          	sb	a5,-144(s0)
    802072dc:	a891                	j	80207330 <emake+0x2ea>
                    if ((*w++ = *p++) == 0) {
    802072de:	00084603          	lbu	a2,0(a6)
                        end = 1;
    802072e2:	00163513          	seqz	a0,a2
                    *w++ = 0;
    802072e6:	00278893          	addi	a7,a5,2
                    if ((*w++ = *p++) == 0) {
    802072ea:	0805                	addi	a6,a6,1
                    *w++ = 0;
    802072ec:	85ce                	mv	a1,s3
    802072ee:	a8d5                	j	802073e2 <emake+0x39c>
            uint off2 = reloc_clus(dp, off, 1);
    802072f0:	4605                	li	a2,1
    802072f2:	85e2                	mv	a1,s8
    802072f4:	855a                	mv	a0,s6
    802072f6:	fffff097          	auipc	ra,0xfffff
    802072fa:	460080e7          	jalr	1120(ra) # 80206756 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802072fe:	02000793          	li	a5,32
    80207302:	0005071b          	sext.w	a4,a0
    80207306:	f7040693          	addi	a3,s0,-144
    8020730a:	864e                	mv	a2,s3
    8020730c:	4585                	li	a1,1
    8020730e:	10cb2503          	lw	a0,268(s6)
    80207312:	fffff097          	auipc	ra,0xfffff
    80207316:	54c080e7          	jalr	1356(ra) # 8020685e <rw_clus>
            off += sizeof(de);
    8020731a:	020c0c1b          	addiw	s8,s8,32
        for (int i = entcnt; i > 0; i--) {
    8020731e:	1bcd                	addi	s7,s7,-13
    80207320:	03505163          	blez	s5,80207342 <emake+0x2fc>
            if ((de.lne.order = i) == entcnt) {
    80207324:	0ffaf793          	zext.b	a5,s5
    80207328:	fafd86e3          	beq	s11,a5,802072d4 <emake+0x28e>
    8020732c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80207330:	3afd                	addiw	s5,s5,-1
    80207332:	885e                	mv	a6,s7
    80207334:	4709                	li	a4,2
            int end = 0;
    80207336:	854e                	mv	a0,s3
            uint8 *w = (uint8 *)de.lne.name1;
    80207338:	f5043783          	ld	a5,-176(s0)
                switch (j) {
    8020733c:	4315                	li	t1,5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020733e:	4e35                	li	t3,13
    80207340:	a851                	j	802073d4 <emake+0x38e>
    80207342:	020c8c9b          	addiw	s9,s9,32
            off += sizeof(de);
    80207346:	4781                	li	a5,0
    80207348:	f4843703          	ld	a4,-184(s0)
    8020734c:	00e05663          	blez	a4,80207358 <emake+0x312>
    80207350:	f4442783          	lw	a5,-188(s0)
    80207354:	0057979b          	slliw	a5,a5,0x5
    80207358:	01978cbb          	addw	s9,a5,s9
        memset(&de, 0, sizeof(de));
    8020735c:	02000613          	li	a2,32
    80207360:	4581                	li	a1,0
    80207362:	f7040493          	addi	s1,s0,-144
    80207366:	8526                	mv	a0,s1
    80207368:	ffff9097          	auipc	ra,0xffff9
    8020736c:	3fa080e7          	jalr	1018(ra) # 80200762 <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80207370:	462d                	li	a2,11
    80207372:	f6040593          	addi	a1,s0,-160
    80207376:	8526                	mv	a0,s1
    80207378:	ffff9097          	auipc	ra,0xffff9
    8020737c:	4fe080e7          	jalr	1278(ra) # 80200876 <strncpy>
        de.sne.attr = ep->attribute;
    80207380:	100d4783          	lbu	a5,256(s10)
    80207384:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80207388:	104d2783          	lw	a5,260(s10)
    8020738c:	0107d71b          	srliw	a4,a5,0x10
    80207390:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    80207394:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80207398:	108d2783          	lw	a5,264(s10)
    8020739c:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    802073a0:	4605                	li	a2,1
    802073a2:	85e6                	mv	a1,s9
    802073a4:	855a                	mv	a0,s6
    802073a6:	fffff097          	auipc	ra,0xfffff
    802073aa:	3b0080e7          	jalr	944(ra) # 80206756 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802073ae:	02000793          	li	a5,32
    802073b2:	0005071b          	sext.w	a4,a0
    802073b6:	86a6                	mv	a3,s1
    802073b8:	4601                	li	a2,0
    802073ba:	4585                	li	a1,1
    802073bc:	10cb2503          	lw	a0,268(s6)
    802073c0:	fffff097          	auipc	ra,0xfffff
    802073c4:	49e080e7          	jalr	1182(ra) # 8020685e <rw_clus>
}
    802073c8:	b325                	j	802070f0 <emake+0xaa>
                    case 5:     w = (uint8 *)de.lne.name2; break;
    802073ca:	f5843783          	ld	a5,-168(s0)
    802073ce:	a011                	j	802073d2 <emake+0x38c>
                switch (j) {
    802073d0:	87d2                	mv	a5,s4
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802073d2:	2705                	addiw	a4,a4,1
    802073d4:	fff7069b          	addiw	a3,a4,-1
                if (end) {
    802073d8:	d119                	beqz	a0,802072de <emake+0x298>
                    *w++ = 0xff;
    802073da:	00278893          	addi	a7,a5,2
    802073de:	864a                	mv	a2,s2
    802073e0:	85ca                	mv	a1,s2
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802073e2:	00c78023          	sb	a2,0(a5)
                    *w++ = 0xff;
    802073e6:	00b780a3          	sb	a1,1(a5)
                switch (j) {
    802073ea:	fe6680e3          	beq	a3,t1,802073ca <emake+0x384>
    802073ee:	fe9681e3          	beq	a3,s1,802073d0 <emake+0x38a>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802073f2:	0007079b          	sext.w	a5,a4
    802073f6:	eefe4de3          	blt	t3,a5,802072f0 <emake+0x2aa>
    802073fa:	87c6                	mv	a5,a7
    802073fc:	bfd9                	j	802073d2 <emake+0x38c>
        if (c == ' ') { continue; }
    802073fe:	02000793          	li	a5,32
    80207402:	e8f90ae3          	beq	s2,a5,80207296 <emake+0x250>
        if (c == '.') {
    80207406:	02e00793          	li	a5,46
    8020740a:	eaf917e3          	bne	s2,a5,802072b8 <emake+0x272>
    8020740e:	bd35                	j	8020724a <emake+0x204>

0000000080207410 <edup>:
{
    80207410:	1101                	addi	sp,sp,-32
    80207412:	ec06                	sd	ra,24(sp)
    80207414:	e822                	sd	s0,16(sp)
    80207416:	e426                	sd	s1,8(sp)
    80207418:	1000                	addi	s0,sp,32
    8020741a:	84aa                	mv	s1,a0
    if (entry != 0) {
    8020741c:	c515                	beqz	a0,80207448 <edup+0x38>
        acquire(&ecache.lock);
    8020741e:	0002d517          	auipc	a0,0x2d
    80207422:	a7a50513          	addi	a0,a0,-1414 # 80233e98 <ecache>
    80207426:	ffff9097          	auipc	ra,0xffff9
    8020742a:	2a0080e7          	jalr	672(ra) # 802006c6 <acquire>
        entry->ref++;
    8020742e:	1184a783          	lw	a5,280(s1)
    80207432:	2785                	addiw	a5,a5,1
    80207434:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    80207438:	0002d517          	auipc	a0,0x2d
    8020743c:	a6050513          	addi	a0,a0,-1440 # 80233e98 <ecache>
    80207440:	ffff9097          	auipc	ra,0xffff9
    80207444:	2da080e7          	jalr	730(ra) # 8020071a <release>
}
    80207448:	8526                	mv	a0,s1
    8020744a:	60e2                	ld	ra,24(sp)
    8020744c:	6442                	ld	s0,16(sp)
    8020744e:	64a2                	ld	s1,8(sp)
    80207450:	6105                	addi	sp,sp,32
    80207452:	8082                	ret

0000000080207454 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80207454:	11554783          	lbu	a5,277(a0)
    80207458:	c3e5                	beqz	a5,80207538 <eupdate+0xe4>
{
    8020745a:	711d                	addi	sp,sp,-96
    8020745c:	ec86                	sd	ra,88(sp)
    8020745e:	e8a2                	sd	s0,80(sp)
    80207460:	e4a6                	sd	s1,72(sp)
    80207462:	e0ca                	sd	s2,64(sp)
    80207464:	fc4e                	sd	s3,56(sp)
    80207466:	1080                	addi	s0,sp,96
    80207468:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    8020746a:	11651703          	lh	a4,278(a0)
    8020746e:	4785                	li	a5,1
    80207470:	00f70963          	beq	a4,a5,80207482 <eupdate+0x2e>
}
    80207474:	60e6                	ld	ra,88(sp)
    80207476:	6446                	ld	s0,80(sp)
    80207478:	64a6                	ld	s1,72(sp)
    8020747a:	6906                	ld	s2,64(sp)
    8020747c:	79e2                	ld	s3,56(sp)
    8020747e:	6125                	addi	sp,sp,96
    80207480:	8082                	ret
    uint entcnt = 0;
    80207482:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80207486:	4601                	li	a2,0
    80207488:	11c52583          	lw	a1,284(a0)
    8020748c:	12053503          	ld	a0,288(a0)
    80207490:	fffff097          	auipc	ra,0xfffff
    80207494:	2c6080e7          	jalr	710(ra) # 80206756 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80207498:	1204b803          	ld	a6,288(s1)
    8020749c:	4785                	li	a5,1
    8020749e:	0005071b          	sext.w	a4,a0
    802074a2:	fcc40693          	addi	a3,s0,-52
    802074a6:	4601                	li	a2,0
    802074a8:	4581                	li	a1,0
    802074aa:	10c82503          	lw	a0,268(a6)
    802074ae:	fffff097          	auipc	ra,0xfffff
    802074b2:	3b0080e7          	jalr	944(ra) # 8020685e <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802074b6:	fcc42583          	lw	a1,-52(s0)
    802074ba:	fbf5f593          	andi	a1,a1,-65
    802074be:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    802074c2:	0055959b          	slliw	a1,a1,0x5
    802074c6:	11c4a783          	lw	a5,284(s1)
    802074ca:	4601                	li	a2,0
    802074cc:	9dbd                	addw	a1,a1,a5
    802074ce:	1204b503          	ld	a0,288(s1)
    802074d2:	fffff097          	auipc	ra,0xfffff
    802074d6:	284080e7          	jalr	644(ra) # 80206756 <reloc_clus>
    802074da:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    802074de:	1204b503          	ld	a0,288(s1)
    802074e2:	02000793          	li	a5,32
    802074e6:	874e                	mv	a4,s3
    802074e8:	fa840913          	addi	s2,s0,-88
    802074ec:	86ca                	mv	a3,s2
    802074ee:	4601                	li	a2,0
    802074f0:	4581                	li	a1,0
    802074f2:	10c52503          	lw	a0,268(a0)
    802074f6:	fffff097          	auipc	ra,0xfffff
    802074fa:	368080e7          	jalr	872(ra) # 8020685e <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802074fe:	1044a783          	lw	a5,260(s1)
    80207502:	0107d71b          	srliw	a4,a5,0x10
    80207506:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    8020750a:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    8020750e:	1084a783          	lw	a5,264(s1)
    80207512:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207516:	1204b503          	ld	a0,288(s1)
    8020751a:	02000793          	li	a5,32
    8020751e:	874e                	mv	a4,s3
    80207520:	86ca                	mv	a3,s2
    80207522:	4601                	li	a2,0
    80207524:	4585                	li	a1,1
    80207526:	10c52503          	lw	a0,268(a0)
    8020752a:	fffff097          	auipc	ra,0xfffff
    8020752e:	334080e7          	jalr	820(ra) # 8020685e <rw_clus>
    entry->dirty = 0;
    80207532:	10048aa3          	sb	zero,277(s1)
    80207536:	bf3d                	j	80207474 <eupdate+0x20>
    80207538:	8082                	ret

000000008020753a <eremove>:
    if (entry->valid != 1) { return; }
    8020753a:	11651703          	lh	a4,278(a0)
    8020753e:	4785                	li	a5,1
    80207540:	00f70363          	beq	a4,a5,80207546 <eremove+0xc>
    80207544:	8082                	ret
{
    80207546:	715d                	addi	sp,sp,-80
    80207548:	e486                	sd	ra,72(sp)
    8020754a:	e0a2                	sd	s0,64(sp)
    8020754c:	fc26                	sd	s1,56(sp)
    8020754e:	f84a                	sd	s2,48(sp)
    80207550:	f44e                	sd	s3,40(sp)
    80207552:	f052                	sd	s4,32(sp)
    80207554:	ec56                	sd	s5,24(sp)
    80207556:	0880                	addi	s0,sp,80
    80207558:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020755a:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    8020755e:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207562:	4601                	li	a2,0
    80207564:	85d2                	mv	a1,s4
    80207566:	12053503          	ld	a0,288(a0)
    8020756a:	fffff097          	auipc	ra,0xfffff
    8020756e:	1ec080e7          	jalr	492(ra) # 80206756 <reloc_clus>
    80207572:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80207576:	1209b503          	ld	a0,288(s3)
    8020757a:	4785                	li	a5,1
    8020757c:	8726                	mv	a4,s1
    8020757e:	fbc40693          	addi	a3,s0,-68
    80207582:	4601                	li	a2,0
    80207584:	4581                	li	a1,0
    80207586:	10c52503          	lw	a0,268(a0)
    8020758a:	fffff097          	auipc	ra,0xfffff
    8020758e:	2d4080e7          	jalr	724(ra) # 8020685e <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207592:	fbc42783          	lw	a5,-68(s0)
    80207596:	fbf7f793          	andi	a5,a5,-65
    8020759a:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    8020759e:	5795                	li	a5,-27
    802075a0:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    802075a4:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    802075a6:	fbb40a93          	addi	s5,s0,-69
    802075aa:	1209b503          	ld	a0,288(s3)
    802075ae:	4785                	li	a5,1
    802075b0:	8726                	mv	a4,s1
    802075b2:	86d6                	mv	a3,s5
    802075b4:	4601                	li	a2,0
    802075b6:	4585                	li	a1,1
    802075b8:	10c52503          	lw	a0,268(a0)
    802075bc:	fffff097          	auipc	ra,0xfffff
    802075c0:	2a2080e7          	jalr	674(ra) # 8020685e <rw_clus>
        off += 32;
    802075c4:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    802075c8:	4601                	li	a2,0
    802075ca:	85d2                	mv	a1,s4
    802075cc:	1209b503          	ld	a0,288(s3)
    802075d0:	fffff097          	auipc	ra,0xfffff
    802075d4:	186080e7          	jalr	390(ra) # 80206756 <reloc_clus>
    802075d8:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    802075dc:	0019079b          	addiw	a5,s2,1
    802075e0:	0007891b          	sext.w	s2,a5
    802075e4:	fbc42703          	lw	a4,-68(s0)
    802075e8:	fd2771e3          	bgeu	a4,s2,802075aa <eremove+0x70>
    entry->valid = -1;
    802075ec:	57fd                	li	a5,-1
    802075ee:	10f99b23          	sh	a5,278(s3)
}
    802075f2:	60a6                	ld	ra,72(sp)
    802075f4:	6406                	ld	s0,64(sp)
    802075f6:	74e2                	ld	s1,56(sp)
    802075f8:	7942                	ld	s2,48(sp)
    802075fa:	79a2                	ld	s3,40(sp)
    802075fc:	7a02                	ld	s4,32(sp)
    802075fe:	6ae2                	ld	s5,24(sp)
    80207600:	6161                	addi	sp,sp,80
    80207602:	8082                	ret

0000000080207604 <etrunc>:
{
    80207604:	7179                	addi	sp,sp,-48
    80207606:	f406                	sd	ra,40(sp)
    80207608:	f022                	sd	s0,32(sp)
    8020760a:	ec26                	sd	s1,24(sp)
    8020760c:	e84a                	sd	s2,16(sp)
    8020760e:	e44e                	sd	s3,8(sp)
    80207610:	e052                	sd	s4,0(sp)
    80207612:	1800                	addi	s0,sp,48
    80207614:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207616:	10452483          	lw	s1,260(a0)
    8020761a:	ffe4871b          	addiw	a4,s1,-2
    8020761e:	100007b7          	lui	a5,0x10000
    80207622:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80207624:	02e7e663          	bltu	a5,a4,80207650 <etrunc+0x4c>
    80207628:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    8020762a:	0004891b          	sext.w	s2,s1
    8020762e:	8526                	mv	a0,s1
    80207630:	fffff097          	auipc	ra,0xfffff
    80207634:	eee080e7          	jalr	-274(ra) # 8020651e <read_fat>
    80207638:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020763c:	4581                	li	a1,0
    8020763e:	854a                	mv	a0,s2
    80207640:	fffff097          	auipc	ra,0xfffff
    80207644:	096080e7          	jalr	150(ra) # 802066d6 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207648:	ffe4879b          	addiw	a5,s1,-2
    8020764c:	fcf9ffe3          	bgeu	s3,a5,8020762a <etrunc+0x26>
    entry->file_size = 0;
    80207650:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    80207654:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    80207658:	4785                	li	a5,1
    8020765a:	10fa0aa3          	sb	a5,277(s4)
}
    8020765e:	70a2                	ld	ra,40(sp)
    80207660:	7402                	ld	s0,32(sp)
    80207662:	64e2                	ld	s1,24(sp)
    80207664:	6942                	ld	s2,16(sp)
    80207666:	69a2                	ld	s3,8(sp)
    80207668:	6a02                	ld	s4,0(sp)
    8020766a:	6145                	addi	sp,sp,48
    8020766c:	8082                	ret

000000008020766e <elock>:
{
    8020766e:	1141                	addi	sp,sp,-16
    80207670:	e406                	sd	ra,8(sp)
    80207672:	e022                	sd	s0,0(sp)
    80207674:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80207676:	cd19                	beqz	a0,80207694 <elock+0x26>
    80207678:	11852783          	lw	a5,280(a0)
    8020767c:	00f05c63          	blez	a5,80207694 <elock+0x26>
    acquiresleep(&entry->lock);
    80207680:	13850513          	addi	a0,a0,312
    80207684:	ffffd097          	auipc	ra,0xffffd
    80207688:	af2080e7          	jalr	-1294(ra) # 80204176 <acquiresleep>
}
    8020768c:	60a2                	ld	ra,8(sp)
    8020768e:	6402                	ld	s0,0(sp)
    80207690:	0141                	addi	sp,sp,16
    80207692:	8082                	ret
        panic("elock");
    80207694:	00004517          	auipc	a0,0x4
    80207698:	88c50513          	addi	a0,a0,-1908 # 8020af20 <digits+0xba0>
    8020769c:	ffff9097          	auipc	ra,0xffff9
    802076a0:	aa8080e7          	jalr	-1368(ra) # 80200144 <panic>

00000000802076a4 <eunlock>:
{
    802076a4:	1101                	addi	sp,sp,-32
    802076a6:	ec06                	sd	ra,24(sp)
    802076a8:	e822                	sd	s0,16(sp)
    802076aa:	e426                	sd	s1,8(sp)
    802076ac:	e04a                	sd	s2,0(sp)
    802076ae:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    802076b0:	c90d                	beqz	a0,802076e2 <eunlock+0x3e>
    802076b2:	84aa                	mv	s1,a0
    802076b4:	13850913          	addi	s2,a0,312
    802076b8:	854a                	mv	a0,s2
    802076ba:	ffffd097          	auipc	ra,0xffffd
    802076be:	b56080e7          	jalr	-1194(ra) # 80204210 <holdingsleep>
    802076c2:	c105                	beqz	a0,802076e2 <eunlock+0x3e>
    802076c4:	1184a783          	lw	a5,280(s1)
    802076c8:	00f05d63          	blez	a5,802076e2 <eunlock+0x3e>
    releasesleep(&entry->lock);
    802076cc:	854a                	mv	a0,s2
    802076ce:	ffffd097          	auipc	ra,0xffffd
    802076d2:	afe080e7          	jalr	-1282(ra) # 802041cc <releasesleep>
}
    802076d6:	60e2                	ld	ra,24(sp)
    802076d8:	6442                	ld	s0,16(sp)
    802076da:	64a2                	ld	s1,8(sp)
    802076dc:	6902                	ld	s2,0(sp)
    802076de:	6105                	addi	sp,sp,32
    802076e0:	8082                	ret
        panic("eunlock");
    802076e2:	00004517          	auipc	a0,0x4
    802076e6:	84650513          	addi	a0,a0,-1978 # 8020af28 <digits+0xba8>
    802076ea:	ffff9097          	auipc	ra,0xffff9
    802076ee:	a5a080e7          	jalr	-1446(ra) # 80200144 <panic>

00000000802076f2 <eput>:
{
    802076f2:	1101                	addi	sp,sp,-32
    802076f4:	ec06                	sd	ra,24(sp)
    802076f6:	e822                	sd	s0,16(sp)
    802076f8:	e426                	sd	s1,8(sp)
    802076fa:	e04a                	sd	s2,0(sp)
    802076fc:	1000                	addi	s0,sp,32
    802076fe:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80207700:	0002c517          	auipc	a0,0x2c
    80207704:	79850513          	addi	a0,a0,1944 # 80233e98 <ecache>
    80207708:	ffff9097          	auipc	ra,0xffff9
    8020770c:	fbe080e7          	jalr	-66(ra) # 802006c6 <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    80207710:	0002c797          	auipc	a5,0x2c
    80207714:	62078793          	addi	a5,a5,1568 # 80233d30 <root>
    80207718:	00f48a63          	beq	s1,a5,8020772c <eput+0x3a>
    8020771c:	11649783          	lh	a5,278(s1)
    80207720:	c791                	beqz	a5,8020772c <eput+0x3a>
    80207722:	1184a703          	lw	a4,280(s1)
    80207726:	4785                	li	a5,1
    80207728:	02f70563          	beq	a4,a5,80207752 <eput+0x60>
    entry->ref--;
    8020772c:	1184a783          	lw	a5,280(s1)
    80207730:	37fd                	addiw	a5,a5,-1
    80207732:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80207736:	0002c517          	auipc	a0,0x2c
    8020773a:	76250513          	addi	a0,a0,1890 # 80233e98 <ecache>
    8020773e:	ffff9097          	auipc	ra,0xffff9
    80207742:	fdc080e7          	jalr	-36(ra) # 8020071a <release>
}
    80207746:	60e2                	ld	ra,24(sp)
    80207748:	6442                	ld	s0,16(sp)
    8020774a:	64a2                	ld	s1,8(sp)
    8020774c:	6902                	ld	s2,0(sp)
    8020774e:	6105                	addi	sp,sp,32
    80207750:	8082                	ret
        acquiresleep(&entry->lock);
    80207752:	13848913          	addi	s2,s1,312
    80207756:	854a                	mv	a0,s2
    80207758:	ffffd097          	auipc	ra,0xffffd
    8020775c:	a1e080e7          	jalr	-1506(ra) # 80204176 <acquiresleep>
        entry->next->prev = entry->prev;
    80207760:	1284b703          	ld	a4,296(s1)
    80207764:	1304b783          	ld	a5,304(s1)
    80207768:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020776c:	1284b703          	ld	a4,296(s1)
    80207770:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80207774:	0002c797          	auipc	a5,0x2c
    80207778:	59478793          	addi	a5,a5,1428 # 80233d08 <fat>
    8020777c:	1507b703          	ld	a4,336(a5)
    80207780:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80207784:	0002c697          	auipc	a3,0x2c
    80207788:	5ac68693          	addi	a3,a3,1452 # 80233d30 <root>
    8020778c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80207790:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80207794:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80207798:	0002c517          	auipc	a0,0x2c
    8020779c:	70050513          	addi	a0,a0,1792 # 80233e98 <ecache>
    802077a0:	ffff9097          	auipc	ra,0xffff9
    802077a4:	f7a080e7          	jalr	-134(ra) # 8020071a <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    802077a8:	11649703          	lh	a4,278(s1)
    802077ac:	57fd                	li	a5,-1
    802077ae:	06f70863          	beq	a4,a5,8020781e <eput+0x12c>
            elock(entry->parent);
    802077b2:	1204b503          	ld	a0,288(s1)
    802077b6:	00000097          	auipc	ra,0x0
    802077ba:	eb8080e7          	jalr	-328(ra) # 8020766e <elock>
            eupdate(entry);
    802077be:	8526                	mv	a0,s1
    802077c0:	00000097          	auipc	ra,0x0
    802077c4:	c94080e7          	jalr	-876(ra) # 80207454 <eupdate>
            eunlock(entry->parent);
    802077c8:	1204b503          	ld	a0,288(s1)
    802077cc:	00000097          	auipc	ra,0x0
    802077d0:	ed8080e7          	jalr	-296(ra) # 802076a4 <eunlock>
        releasesleep(&entry->lock);
    802077d4:	854a                	mv	a0,s2
    802077d6:	ffffd097          	auipc	ra,0xffffd
    802077da:	9f6080e7          	jalr	-1546(ra) # 802041cc <releasesleep>
        struct dirent *eparent = entry->parent;
    802077de:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    802077e2:	0002c517          	auipc	a0,0x2c
    802077e6:	6b650513          	addi	a0,a0,1718 # 80233e98 <ecache>
    802077ea:	ffff9097          	auipc	ra,0xffff9
    802077ee:	edc080e7          	jalr	-292(ra) # 802006c6 <acquire>
        entry->ref--;
    802077f2:	1184a783          	lw	a5,280(s1)
    802077f6:	37fd                	addiw	a5,a5,-1
    802077f8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802077fc:	0002c517          	auipc	a0,0x2c
    80207800:	69c50513          	addi	a0,a0,1692 # 80233e98 <ecache>
    80207804:	ffff9097          	auipc	ra,0xffff9
    80207808:	f16080e7          	jalr	-234(ra) # 8020071a <release>
        if (entry->ref == 0) {
    8020780c:	1184a783          	lw	a5,280(s1)
    80207810:	fb9d                	bnez	a5,80207746 <eput+0x54>
            eput(eparent);
    80207812:	854a                	mv	a0,s2
    80207814:	00000097          	auipc	ra,0x0
    80207818:	ede080e7          	jalr	-290(ra) # 802076f2 <eput>
    8020781c:	b72d                	j	80207746 <eput+0x54>
            etrunc(entry);
    8020781e:	8526                	mv	a0,s1
    80207820:	00000097          	auipc	ra,0x0
    80207824:	de4080e7          	jalr	-540(ra) # 80207604 <etrunc>
    80207828:	b775                	j	802077d4 <eput+0xe2>

000000008020782a <estat>:
{
    8020782a:	1141                	addi	sp,sp,-16
    8020782c:	e422                	sd	s0,8(sp)
    8020782e:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    80207830:	11454783          	lbu	a5,276(a0)
    80207834:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    80207836:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    8020783a:	10054783          	lbu	a5,256(a0)
    8020783e:	8bc1                	andi	a5,a5,16
    80207840:	0017b793          	seqz	a5,a5
    80207844:	0785                	addi	a5,a5,1
    80207846:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    80207848:	4785                	li	a5,1
    8020784a:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    8020784c:	10856783          	lwu	a5,264(a0)
    80207850:	f99c                	sd	a5,48(a1)
}
    80207852:	6422                	ld	s0,8(sp)
    80207854:	0141                	addi	sp,sp,16
    80207856:	8082                	ret

0000000080207858 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80207858:	7119                	addi	sp,sp,-128
    8020785a:	fc86                	sd	ra,120(sp)
    8020785c:	f8a2                	sd	s0,112(sp)
    8020785e:	f4a6                	sd	s1,104(sp)
    80207860:	f0ca                	sd	s2,96(sp)
    80207862:	ecce                	sd	s3,88(sp)
    80207864:	e8d2                	sd	s4,80(sp)
    80207866:	e4d6                	sd	s5,72(sp)
    80207868:	e0da                	sd	s6,64(sp)
    8020786a:	fc5e                	sd	s7,56(sp)
    8020786c:	f862                	sd	s8,48(sp)
    8020786e:	f466                	sd	s9,40(sp)
    80207870:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207872:	10054783          	lbu	a5,256(a0)
    80207876:	8bc1                	andi	a5,a5,16
    80207878:	cf95                	beqz	a5,802078b4 <enext+0x5c>
    8020787a:	892a                	mv	s2,a0
    8020787c:	89ae                	mv	s3,a1
    8020787e:	84b2                	mv	s1,a2
    80207880:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80207882:	11659783          	lh	a5,278(a1)
    80207886:	ef9d                	bnez	a5,802078c4 <enext+0x6c>
        panic("enext ep valid");
    if (off % 32)
    80207888:	01f67793          	andi	a5,a2,31
    8020788c:	e7a1                	bnez	a5,802078d4 <enext+0x7c>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    8020788e:	11651703          	lh	a4,278(a0)
    80207892:	4785                	li	a5,1
    80207894:	557d                	li	a0,-1
    80207896:	04f70763          	beq	a4,a5,802078e4 <enext+0x8c>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    8020789a:	70e6                	ld	ra,120(sp)
    8020789c:	7446                	ld	s0,112(sp)
    8020789e:	74a6                	ld	s1,104(sp)
    802078a0:	7906                	ld	s2,96(sp)
    802078a2:	69e6                	ld	s3,88(sp)
    802078a4:	6a46                	ld	s4,80(sp)
    802078a6:	6aa6                	ld	s5,72(sp)
    802078a8:	6b06                	ld	s6,64(sp)
    802078aa:	7be2                	ld	s7,56(sp)
    802078ac:	7c42                	ld	s8,48(sp)
    802078ae:	7ca2                	ld	s9,40(sp)
    802078b0:	6109                	addi	sp,sp,128
    802078b2:	8082                	ret
        panic("enext not dir");
    802078b4:	00003517          	auipc	a0,0x3
    802078b8:	67c50513          	addi	a0,a0,1660 # 8020af30 <digits+0xbb0>
    802078bc:	ffff9097          	auipc	ra,0xffff9
    802078c0:	888080e7          	jalr	-1912(ra) # 80200144 <panic>
        panic("enext ep valid");
    802078c4:	00003517          	auipc	a0,0x3
    802078c8:	67c50513          	addi	a0,a0,1660 # 8020af40 <digits+0xbc0>
    802078cc:	ffff9097          	auipc	ra,0xffff9
    802078d0:	878080e7          	jalr	-1928(ra) # 80200144 <panic>
        panic("enext not align");
    802078d4:	00003517          	auipc	a0,0x3
    802078d8:	67c50513          	addi	a0,a0,1660 # 8020af50 <digits+0xbd0>
    802078dc:	ffff9097          	auipc	ra,0xffff9
    802078e0:	868080e7          	jalr	-1944(ra) # 80200144 <panic>
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802078e4:	10000613          	li	a2,256
    802078e8:	4581                	li	a1,0
    802078ea:	854e                	mv	a0,s3
    802078ec:	ffff9097          	auipc	ra,0xffff9
    802078f0:	e76080e7          	jalr	-394(ra) # 80200762 <memset>
    int cnt = 0;
    802078f4:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802078f6:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802078f8:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802078fc:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207900:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207902:	a03d                	j	80207930 <enext+0xd8>
            cnt++;
    80207904:	2b05                	addiw	s6,s6,1
            continue;
    80207906:	a01d                	j	8020792c <enext+0xd4>
            *count = cnt;
    80207908:	016aa023          	sw	s6,0(s5)
            return 0;
    8020790c:	4501                	li	a0,0
    8020790e:	b771                	j	8020789a <enext+0x42>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80207910:	fff7079b          	addiw	a5,a4,-1
    80207914:	0017951b          	slliw	a0,a5,0x1
    80207918:	9d3d                	addw	a0,a0,a5
    8020791a:	0025151b          	slliw	a0,a0,0x2
    8020791e:	9d3d                	addw	a0,a0,a5
    80207920:	85d2                	mv	a1,s4
    80207922:	954e                	add	a0,a0,s3
    80207924:	fffff097          	auipc	ra,0xfffff
    80207928:	194080e7          	jalr	404(ra) # 80206ab8 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    8020792c:	0204849b          	addiw	s1,s1,32
    80207930:	4601                	li	a2,0
    80207932:	85a6                	mv	a1,s1
    80207934:	854a                	mv	a0,s2
    80207936:	fffff097          	auipc	ra,0xfffff
    8020793a:	e20080e7          	jalr	-480(ra) # 80206756 <reloc_clus>
    8020793e:	f5750ee3          	beq	a0,s7,8020789a <enext+0x42>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207942:	02000793          	li	a5,32
    80207946:	0005071b          	sext.w	a4,a0
    8020794a:	86d2                	mv	a3,s4
    8020794c:	4601                	li	a2,0
    8020794e:	4581                	li	a1,0
    80207950:	10c92503          	lw	a0,268(s2)
    80207954:	fffff097          	auipc	ra,0xfffff
    80207958:	f0a080e7          	jalr	-246(ra) # 8020685e <rw_clus>
    8020795c:	2501                	sext.w	a0,a0
    8020795e:	02000793          	li	a5,32
    80207962:	06f51c63          	bne	a0,a5,802079da <enext+0x182>
    80207966:	f8044783          	lbu	a5,-128(s0)
    8020796a:	cbb5                	beqz	a5,802079de <enext+0x186>
        if (de.lne.order == EMPTY_ENTRY) {
    8020796c:	f9878ce3          	beq	a5,s8,80207904 <enext+0xac>
        } else if (cnt) {
    80207970:	f80b1ce3          	bnez	s6,80207908 <enext+0xb0>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207974:	f8b44703          	lbu	a4,-117(s0)
    80207978:	01971d63          	bne	a4,s9,80207992 <enext+0x13a>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    8020797c:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207980:	0407f793          	andi	a5,a5,64
    80207984:	d7d1                	beqz	a5,80207910 <enext+0xb8>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207986:	0017079b          	addiw	a5,a4,1
    8020798a:	00faa023          	sw	a5,0(s5)
                count = 0;
    8020798e:	4a81                	li	s5,0
    80207990:	b741                	j	80207910 <enext+0xb8>
            if (count) {
    80207992:	000a8c63          	beqz	s5,802079aa <enext+0x152>
                *count = 1;
    80207996:	4785                	li	a5,1
    80207998:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    8020799c:	f8040593          	addi	a1,s0,-128
    802079a0:	854e                	mv	a0,s3
    802079a2:	fffff097          	auipc	ra,0xfffff
    802079a6:	116080e7          	jalr	278(ra) # 80206ab8 <read_entry_name>
    entry->attribute = d->sne.attr;
    802079aa:	f8b44783          	lbu	a5,-117(s0)
    802079ae:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    802079b2:	f9445783          	lhu	a5,-108(s0)
    802079b6:	0107979b          	slliw	a5,a5,0x10
    802079ba:	f9a45703          	lhu	a4,-102(s0)
    802079be:	8fd9                	or	a5,a5,a4
    802079c0:	2781                	sext.w	a5,a5
    802079c2:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    802079c6:	f9c42703          	lw	a4,-100(s0)
    802079ca:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    802079ce:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    802079d2:	1009a823          	sw	zero,272(s3)
            return 1;
    802079d6:	4505                	li	a0,1
}
    802079d8:	b5c9                	j	8020789a <enext+0x42>
            return -1;
    802079da:	557d                	li	a0,-1
    802079dc:	bd7d                	j	8020789a <enext+0x42>
    802079de:	557d                	li	a0,-1
    802079e0:	bd6d                	j	8020789a <enext+0x42>

00000000802079e2 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    802079e2:	711d                	addi	sp,sp,-96
    802079e4:	ec86                	sd	ra,88(sp)
    802079e6:	e8a2                	sd	s0,80(sp)
    802079e8:	e4a6                	sd	s1,72(sp)
    802079ea:	e0ca                	sd	s2,64(sp)
    802079ec:	fc4e                	sd	s3,56(sp)
    802079ee:	f852                	sd	s4,48(sp)
    802079f0:	f456                	sd	s5,40(sp)
    802079f2:	f05a                	sd	s6,32(sp)
    802079f4:	ec5e                	sd	s7,24(sp)
    802079f6:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    802079f8:	10054783          	lbu	a5,256(a0)
    802079fc:	8bc1                	andi	a5,a5,16
    802079fe:	cbb1                	beqz	a5,80207a52 <dirlookup+0x70>
    80207a00:	84aa                	mv	s1,a0
    80207a02:	89ae                	mv	s3,a1
    80207a04:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80207a06:	0ff00613          	li	a2,255
    80207a0a:	00003597          	auipc	a1,0x3
    80207a0e:	56e58593          	addi	a1,a1,1390 # 8020af78 <digits+0xbf8>
    80207a12:	854e                	mv	a0,s3
    80207a14:	ffff9097          	auipc	ra,0xffff9
    80207a18:	e26080e7          	jalr	-474(ra) # 8020083a <strncmp>
    80207a1c:	c139                	beqz	a0,80207a62 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80207a1e:	0ff00613          	li	a2,255
    80207a22:	00003597          	auipc	a1,0x3
    80207a26:	55e58593          	addi	a1,a1,1374 # 8020af80 <digits+0xc00>
    80207a2a:	854e                	mv	a0,s3
    80207a2c:	ffff9097          	auipc	ra,0xffff9
    80207a30:	e0e080e7          	jalr	-498(ra) # 8020083a <strncmp>
    80207a34:	e125                	bnez	a0,80207a94 <dirlookup+0xb2>
        if (dp == &root) {
    80207a36:	0002c797          	auipc	a5,0x2c
    80207a3a:	2fa78793          	addi	a5,a5,762 # 80233d30 <root>
    80207a3e:	04f48463          	beq	s1,a5,80207a86 <dirlookup+0xa4>
            return edup(&root);
        }
        return edup(dp->parent);
    80207a42:	1204b503          	ld	a0,288(s1)
    80207a46:	00000097          	auipc	ra,0x0
    80207a4a:	9ca080e7          	jalr	-1590(ra) # 80207410 <edup>
    80207a4e:	892a                	mv	s2,a0
    80207a50:	a839                	j	80207a6e <dirlookup+0x8c>
        panic("dirlookup not DIR");
    80207a52:	00003517          	auipc	a0,0x3
    80207a56:	50e50513          	addi	a0,a0,1294 # 8020af60 <digits+0xbe0>
    80207a5a:	ffff8097          	auipc	ra,0xffff8
    80207a5e:	6ea080e7          	jalr	1770(ra) # 80200144 <panic>
        return edup(dp);
    80207a62:	8526                	mv	a0,s1
    80207a64:	00000097          	auipc	ra,0x0
    80207a68:	9ac080e7          	jalr	-1620(ra) # 80207410 <edup>
    80207a6c:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207a6e:	854a                	mv	a0,s2
    80207a70:	60e6                	ld	ra,88(sp)
    80207a72:	6446                	ld	s0,80(sp)
    80207a74:	64a6                	ld	s1,72(sp)
    80207a76:	6906                	ld	s2,64(sp)
    80207a78:	79e2                	ld	s3,56(sp)
    80207a7a:	7a42                	ld	s4,48(sp)
    80207a7c:	7aa2                	ld	s5,40(sp)
    80207a7e:	7b02                	ld	s6,32(sp)
    80207a80:	6be2                	ld	s7,24(sp)
    80207a82:	6125                	addi	sp,sp,96
    80207a84:	8082                	ret
            return edup(&root);
    80207a86:	853e                	mv	a0,a5
    80207a88:	00000097          	auipc	ra,0x0
    80207a8c:	988080e7          	jalr	-1656(ra) # 80207410 <edup>
    80207a90:	892a                	mv	s2,a0
    80207a92:	bff1                	j	80207a6e <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207a94:	11649703          	lh	a4,278(s1)
    80207a98:	4785                	li	a5,1
        return NULL;
    80207a9a:	4901                	li	s2,0
    if (dp->valid != 1) {
    80207a9c:	fcf719e3          	bne	a4,a5,80207a6e <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207aa0:	85ce                	mv	a1,s3
    80207aa2:	8526                	mv	a0,s1
    80207aa4:	fffff097          	auipc	ra,0xfffff
    80207aa8:	f06080e7          	jalr	-250(ra) # 802069aa <eget>
    80207aac:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80207aae:	11651703          	lh	a4,278(a0)
    80207ab2:	4785                	li	a5,1
    80207ab4:	faf70de3          	beq	a4,a5,80207a6e <dirlookup+0x8c>
    int len = strlen(filename);
    80207ab8:	854e                	mv	a0,s3
    80207aba:	ffff9097          	auipc	ra,0xffff9
    80207abe:	e2c080e7          	jalr	-468(ra) # 802008e6 <strlen>
    int count = 0;
    80207ac2:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80207ac6:	4601                	li	a2,0
    80207ac8:	4581                	li	a1,0
    80207aca:	8526                	mv	a0,s1
    80207acc:	fffff097          	auipc	ra,0xfffff
    80207ad0:	c8a080e7          	jalr	-886(ra) # 80206756 <reloc_clus>
    uint off = 0;
    80207ad4:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80207ad6:	fac40b93          	addi	s7,s0,-84
    80207ada:	5b7d                	li	s6,-1
    80207adc:	86de                	mv	a3,s7
    80207ade:	8652                	mv	a2,s4
    80207ae0:	85ca                	mv	a1,s2
    80207ae2:	8526                	mv	a0,s1
    80207ae4:	00000097          	auipc	ra,0x0
    80207ae8:	d74080e7          	jalr	-652(ra) # 80207858 <enext>
    80207aec:	03650f63          	beq	a0,s6,80207b2a <dirlookup+0x148>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80207af0:	0ff00613          	li	a2,255
    80207af4:	85ca                	mv	a1,s2
    80207af6:	854e                	mv	a0,s3
    80207af8:	ffff9097          	auipc	ra,0xffff9
    80207afc:	d42080e7          	jalr	-702(ra) # 8020083a <strncmp>
    80207b00:	c901                	beqz	a0,80207b10 <dirlookup+0x12e>
        off += count << 5;
    80207b02:	fac42783          	lw	a5,-84(s0)
    80207b06:	0057979b          	slliw	a5,a5,0x5
    80207b0a:	01478a3b          	addw	s4,a5,s4
    80207b0e:	b7f9                	j	80207adc <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207b10:	8526                	mv	a0,s1
    80207b12:	00000097          	auipc	ra,0x0
    80207b16:	8fe080e7          	jalr	-1794(ra) # 80207410 <edup>
    80207b1a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207b1e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207b22:	4785                	li	a5,1
    80207b24:	10f91b23          	sh	a5,278(s2)
            return ep;
    80207b28:	b799                	j	80207a6e <dirlookup+0x8c>
    if (poff) {
    80207b2a:	000a8463          	beqz	s5,80207b32 <dirlookup+0x150>
        *poff = off;
    80207b2e:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80207b32:	854a                	mv	a0,s2
    80207b34:	00000097          	auipc	ra,0x0
    80207b38:	bbe080e7          	jalr	-1090(ra) # 802076f2 <eput>
    return NULL;
    80207b3c:	4901                	li	s2,0
    80207b3e:	bf05                	j	80207a6e <dirlookup+0x8c>

0000000080207b40 <ealloc>:
{
    80207b40:	715d                	addi	sp,sp,-80
    80207b42:	e486                	sd	ra,72(sp)
    80207b44:	e0a2                	sd	s0,64(sp)
    80207b46:	fc26                	sd	s1,56(sp)
    80207b48:	f84a                	sd	s2,48(sp)
    80207b4a:	f44e                	sd	s3,40(sp)
    80207b4c:	f052                	sd	s4,32(sp)
    80207b4e:	ec56                	sd	s5,24(sp)
    80207b50:	0880                	addi	s0,sp,80
    80207b52:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80207b54:	10054783          	lbu	a5,256(a0)
    80207b58:	8bc1                	andi	a5,a5,16
    80207b5a:	c7b1                	beqz	a5,80207ba6 <ealloc+0x66>
    80207b5c:	852e                	mv	a0,a1
    80207b5e:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207b60:	11691703          	lh	a4,278(s2)
    80207b64:	4785                	li	a5,1
        return NULL;
    80207b66:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207b68:	02f71563          	bne	a4,a5,80207b92 <ealloc+0x52>
    80207b6c:	fffff097          	auipc	ra,0xfffff
    80207b70:	422080e7          	jalr	1058(ra) # 80206f8e <formatname>
    80207b74:	89aa                	mv	s3,a0
    80207b76:	10050663          	beqz	a0,80207c82 <ealloc+0x142>
    uint off = 0;
    80207b7a:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80207b7e:	fbc40613          	addi	a2,s0,-68
    80207b82:	85aa                	mv	a1,a0
    80207b84:	854a                	mv	a0,s2
    80207b86:	00000097          	auipc	ra,0x0
    80207b8a:	e5c080e7          	jalr	-420(ra) # 802079e2 <dirlookup>
    80207b8e:	84aa                	mv	s1,a0
    80207b90:	c11d                	beqz	a0,80207bb6 <ealloc+0x76>
}
    80207b92:	8526                	mv	a0,s1
    80207b94:	60a6                	ld	ra,72(sp)
    80207b96:	6406                	ld	s0,64(sp)
    80207b98:	74e2                	ld	s1,56(sp)
    80207b9a:	7942                	ld	s2,48(sp)
    80207b9c:	79a2                	ld	s3,40(sp)
    80207b9e:	7a02                	ld	s4,32(sp)
    80207ba0:	6ae2                	ld	s5,24(sp)
    80207ba2:	6161                	addi	sp,sp,80
    80207ba4:	8082                	ret
        panic("ealloc not dir");
    80207ba6:	00003517          	auipc	a0,0x3
    80207baa:	3e250513          	addi	a0,a0,994 # 8020af88 <digits+0xc08>
    80207bae:	ffff8097          	auipc	ra,0xffff8
    80207bb2:	596080e7          	jalr	1430(ra) # 80200144 <panic>
    ep = eget(dp, name);
    80207bb6:	85ce                	mv	a1,s3
    80207bb8:	854a                	mv	a0,s2
    80207bba:	fffff097          	auipc	ra,0xfffff
    80207bbe:	df0080e7          	jalr	-528(ra) # 802069aa <eget>
    80207bc2:	84aa                	mv	s1,a0
    elock(ep);
    80207bc4:	00000097          	auipc	ra,0x0
    80207bc8:	aaa080e7          	jalr	-1366(ra) # 8020766e <elock>
    ep->attribute = attr;
    80207bcc:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80207bd0:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80207bd4:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80207bd8:	854a                	mv	a0,s2
    80207bda:	00000097          	auipc	ra,0x0
    80207bde:	836080e7          	jalr	-1994(ra) # 80207410 <edup>
    80207be2:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80207be6:	fbc42a83          	lw	s5,-68(s0)
    80207bea:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80207bee:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80207bf2:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80207bf6:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207bfa:	0ff00613          	li	a2,255
    80207bfe:	85ce                	mv	a1,s3
    80207c00:	8526                	mv	a0,s1
    80207c02:	ffff9097          	auipc	ra,0xffff9
    80207c06:	c74080e7          	jalr	-908(ra) # 80200876 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207c0a:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207c0e:	47c1                	li	a5,16
    80207c10:	02fa0863          	beq	s4,a5,80207c40 <ealloc+0x100>
        ep->attribute |= ATTR_ARCHIVE;
    80207c14:	1004c783          	lbu	a5,256(s1)
    80207c18:	0207e793          	ori	a5,a5,32
    80207c1c:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207c20:	8656                	mv	a2,s5
    80207c22:	85a6                	mv	a1,s1
    80207c24:	854a                	mv	a0,s2
    80207c26:	fffff097          	auipc	ra,0xfffff
    80207c2a:	420080e7          	jalr	1056(ra) # 80207046 <emake>
    ep->valid = 1;
    80207c2e:	4785                	li	a5,1
    80207c30:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80207c34:	8526                	mv	a0,s1
    80207c36:	00000097          	auipc	ra,0x0
    80207c3a:	a6e080e7          	jalr	-1426(ra) # 802076a4 <eunlock>
    return ep;
    80207c3e:	bf91                	j	80207b92 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80207c40:	1004c783          	lbu	a5,256(s1)
    80207c44:	0107e793          	ori	a5,a5,16
    80207c48:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207c4c:	11494503          	lbu	a0,276(s2)
    80207c50:	fffff097          	auipc	ra,0xfffff
    80207c54:	944080e7          	jalr	-1724(ra) # 80206594 <alloc_clus>
    80207c58:	2501                	sext.w	a0,a0
    80207c5a:	10a4a223          	sw	a0,260(s1)
    80207c5e:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80207c62:	4601                	li	a2,0
    80207c64:	85a6                	mv	a1,s1
    80207c66:	8526                	mv	a0,s1
    80207c68:	fffff097          	auipc	ra,0xfffff
    80207c6c:	3de080e7          	jalr	990(ra) # 80207046 <emake>
        emake(ep, dp, 32);
    80207c70:	02000613          	li	a2,32
    80207c74:	85ca                	mv	a1,s2
    80207c76:	8526                	mv	a0,s1
    80207c78:	fffff097          	auipc	ra,0xfffff
    80207c7c:	3ce080e7          	jalr	974(ra) # 80207046 <emake>
    80207c80:	b745                	j	80207c20 <ealloc+0xe0>
        return NULL;
    80207c82:	84aa                	mv	s1,a0
    80207c84:	b739                	j	80207b92 <ealloc+0x52>

0000000080207c86 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80207c86:	715d                	addi	sp,sp,-80
    80207c88:	e486                	sd	ra,72(sp)
    80207c8a:	e0a2                	sd	s0,64(sp)
    80207c8c:	fc26                	sd	s1,56(sp)
    80207c8e:	f84a                	sd	s2,48(sp)
    80207c90:	f44e                	sd	s3,40(sp)
    80207c92:	f052                	sd	s4,32(sp)
    80207c94:	ec56                	sd	s5,24(sp)
    80207c96:	e85a                	sd	s6,16(sp)
    80207c98:	e45e                	sd	s7,8(sp)
    80207c9a:	e062                	sd	s8,0(sp)
    80207c9c:	0880                	addi	s0,sp,80
    80207c9e:	892a                	mv	s2,a0
    80207ca0:	8b2e                	mv	s6,a1
    80207ca2:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80207ca4:	00054783          	lbu	a5,0(a0)
    80207ca8:	02f00713          	li	a4,47
    80207cac:	02e78663          	beq	a5,a4,80207cd8 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80207cb0:	4a01                	li	s4,0
    } else if (*path != '\0') {
    80207cb2:	cba1                	beqz	a5,80207d02 <lookup_path+0x7c>
        entry = edup(myproc()->cwd);
    80207cb4:	ffffa097          	auipc	ra,0xffffa
    80207cb8:	f1a080e7          	jalr	-230(ra) # 80201bce <myproc>
    80207cbc:	44853503          	ld	a0,1096(a0)
    80207cc0:	fffff097          	auipc	ra,0xfffff
    80207cc4:	750080e7          	jalr	1872(ra) # 80207410 <edup>
    80207cc8:	8a2a                	mv	s4,a0
    while (*path == '/') {
    80207cca:	02f00993          	li	s3,47
    80207cce:	0ff00b93          	li	s7,255
    80207cd2:	0ff00c13          	li	s8,255
    80207cd6:	a0e5                	j	80207dbe <lookup_path+0x138>
        entry = edup(&root);
    80207cd8:	0002c517          	auipc	a0,0x2c
    80207cdc:	05850513          	addi	a0,a0,88 # 80233d30 <root>
    80207ce0:	fffff097          	auipc	ra,0xfffff
    80207ce4:	730080e7          	jalr	1840(ra) # 80207410 <edup>
    80207ce8:	8a2a                	mv	s4,a0
    80207cea:	b7c5                	j	80207cca <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80207cec:	8552                	mv	a0,s4
    80207cee:	00000097          	auipc	ra,0x0
    80207cf2:	9b6080e7          	jalr	-1610(ra) # 802076a4 <eunlock>
            eput(entry);
    80207cf6:	8552                	mv	a0,s4
    80207cf8:	00000097          	auipc	ra,0x0
    80207cfc:	9fa080e7          	jalr	-1542(ra) # 802076f2 <eput>
            return NULL;
    80207d00:	4a01                	li	s4,0
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80207d02:	8552                	mv	a0,s4
    80207d04:	60a6                	ld	ra,72(sp)
    80207d06:	6406                	ld	s0,64(sp)
    80207d08:	74e2                	ld	s1,56(sp)
    80207d0a:	7942                	ld	s2,48(sp)
    80207d0c:	79a2                	ld	s3,40(sp)
    80207d0e:	7a02                	ld	s4,32(sp)
    80207d10:	6ae2                	ld	s5,24(sp)
    80207d12:	6b42                	ld	s6,16(sp)
    80207d14:	6ba2                	ld	s7,8(sp)
    80207d16:	6c02                	ld	s8,0(sp)
    80207d18:	6161                	addi	sp,sp,80
    80207d1a:	8082                	ret
            eunlock(entry);
    80207d1c:	8552                	mv	a0,s4
    80207d1e:	00000097          	auipc	ra,0x0
    80207d22:	986080e7          	jalr	-1658(ra) # 802076a4 <eunlock>
            return entry;
    80207d26:	bff1                	j	80207d02 <lookup_path+0x7c>
            eunlock(entry);
    80207d28:	8552                	mv	a0,s4
    80207d2a:	00000097          	auipc	ra,0x0
    80207d2e:	97a080e7          	jalr	-1670(ra) # 802076a4 <eunlock>
            eput(entry);
    80207d32:	8552                	mv	a0,s4
    80207d34:	00000097          	auipc	ra,0x0
    80207d38:	9be080e7          	jalr	-1602(ra) # 802076f2 <eput>
            return NULL;
    80207d3c:	8a4a                	mv	s4,s2
    80207d3e:	b7d1                	j	80207d02 <lookup_path+0x7c>
    int len = path - s;
    80207d40:	412487b3          	sub	a5,s1,s2
    80207d44:	863e                	mv	a2,a5
    80207d46:	2781                	sext.w	a5,a5
    80207d48:	00fbd363          	bge	s7,a5,80207d4e <lookup_path+0xc8>
    80207d4c:	8662                	mv	a2,s8
    80207d4e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80207d52:	97d6                	add	a5,a5,s5
    80207d54:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80207d58:	2601                	sext.w	a2,a2
    80207d5a:	85ca                	mv	a1,s2
    80207d5c:	8556                	mv	a0,s5
    80207d5e:	ffff9097          	auipc	ra,0xffff9
    80207d62:	a60080e7          	jalr	-1440(ra) # 802007be <memmove>
    while (*path == '/') {
    80207d66:	0004c783          	lbu	a5,0(s1)
    80207d6a:	01379763          	bne	a5,s3,80207d78 <lookup_path+0xf2>
        path++;
    80207d6e:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80207d70:	0004c783          	lbu	a5,0(s1)
    80207d74:	ff378de3          	beq	a5,s3,80207d6e <lookup_path+0xe8>
        elock(entry);
    80207d78:	8552                	mv	a0,s4
    80207d7a:	00000097          	auipc	ra,0x0
    80207d7e:	8f4080e7          	jalr	-1804(ra) # 8020766e <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80207d82:	100a4783          	lbu	a5,256(s4)
    80207d86:	8bc1                	andi	a5,a5,16
    80207d88:	d3b5                	beqz	a5,80207cec <lookup_path+0x66>
        if (parent && *path == '\0') {
    80207d8a:	000b0563          	beqz	s6,80207d94 <lookup_path+0x10e>
    80207d8e:	0004c783          	lbu	a5,0(s1)
    80207d92:	d7c9                	beqz	a5,80207d1c <lookup_path+0x96>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80207d94:	4601                	li	a2,0
    80207d96:	85d6                	mv	a1,s5
    80207d98:	8552                	mv	a0,s4
    80207d9a:	00000097          	auipc	ra,0x0
    80207d9e:	c48080e7          	jalr	-952(ra) # 802079e2 <dirlookup>
    80207da2:	892a                	mv	s2,a0
    80207da4:	d151                	beqz	a0,80207d28 <lookup_path+0xa2>
        eunlock(entry);
    80207da6:	8552                	mv	a0,s4
    80207da8:	00000097          	auipc	ra,0x0
    80207dac:	8fc080e7          	jalr	-1796(ra) # 802076a4 <eunlock>
        eput(entry);
    80207db0:	8552                	mv	a0,s4
    80207db2:	00000097          	auipc	ra,0x0
    80207db6:	940080e7          	jalr	-1728(ra) # 802076f2 <eput>
        entry = next;
    80207dba:	8a4a                	mv	s4,s2
        eput(entry);
    80207dbc:	8926                	mv	s2,s1
    while (*path == '/') {
    80207dbe:	00094783          	lbu	a5,0(s2)
    80207dc2:	03379363          	bne	a5,s3,80207de8 <lookup_path+0x162>
        path++;
    80207dc6:	0905                	addi	s2,s2,1
    while (*path == '/') {
    80207dc8:	00094783          	lbu	a5,0(s2)
    80207dcc:	ff378de3          	beq	a5,s3,80207dc6 <lookup_path+0x140>
    if (*path == 0) { return NULL; }
    80207dd0:	cf89                	beqz	a5,80207dea <lookup_path+0x164>
        path++;
    80207dd2:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207dd4:	f73786e3          	beq	a5,s3,80207d40 <lookup_path+0xba>
        eput(entry);
    80207dd8:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207dda:	d3bd                	beqz	a5,80207d40 <lookup_path+0xba>
        path++;
    80207ddc:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80207dde:	0004c783          	lbu	a5,0(s1)
    80207de2:	ff379ce3          	bne	a5,s3,80207dda <lookup_path+0x154>
    80207de6:	bfa9                	j	80207d40 <lookup_path+0xba>
    if (*path == 0) { return NULL; }
    80207de8:	fbe5                	bnez	a5,80207dd8 <lookup_path+0x152>
    if (parent) {
    80207dea:	f00b0ce3          	beqz	s6,80207d02 <lookup_path+0x7c>
        eput(entry);
    80207dee:	8552                	mv	a0,s4
    80207df0:	00000097          	auipc	ra,0x0
    80207df4:	902080e7          	jalr	-1790(ra) # 802076f2 <eput>
        return NULL;
    80207df8:	4a01                	li	s4,0
    80207dfa:	b721                	j	80207d02 <lookup_path+0x7c>

0000000080207dfc <ename>:

struct dirent *ename(char *path)
{
    80207dfc:	716d                	addi	sp,sp,-272
    80207dfe:	e606                	sd	ra,264(sp)
    80207e00:	e222                	sd	s0,256(sp)
    80207e02:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80207e04:	ef040613          	addi	a2,s0,-272
    80207e08:	4581                	li	a1,0
    80207e0a:	00000097          	auipc	ra,0x0
    80207e0e:	e7c080e7          	jalr	-388(ra) # 80207c86 <lookup_path>
}
    80207e12:	60b2                	ld	ra,264(sp)
    80207e14:	6412                	ld	s0,256(sp)
    80207e16:	6151                	addi	sp,sp,272
    80207e18:	8082                	ret

0000000080207e1a <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80207e1a:	1141                	addi	sp,sp,-16
    80207e1c:	e406                	sd	ra,8(sp)
    80207e1e:	e022                	sd	s0,0(sp)
    80207e20:	0800                	addi	s0,sp,16
    80207e22:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80207e24:	4585                	li	a1,1
    80207e26:	00000097          	auipc	ra,0x0
    80207e2a:	e60080e7          	jalr	-416(ra) # 80207c86 <lookup_path>
}
    80207e2e:	60a2                	ld	ra,8(sp)
    80207e30:	6402                	ld	s0,0(sp)
    80207e32:	0141                	addi	sp,sp,16
    80207e34:	8082                	ret

0000000080207e36 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80207e36:	1141                	addi	sp,sp,-16
    80207e38:	e422                	sd	s0,8(sp)
    80207e3a:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80207e3c:	00fc37b7          	lui	a5,0xfc3
    80207e40:	07ba                	slli	a5,a5,0xe
    80207e42:	4705                	li	a4,1
    80207e44:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80207e46:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80207e48:	6422                	ld	s0,8(sp)
    80207e4a:	0141                	addi	sp,sp,16
    80207e4c:	8082                	ret

0000000080207e4e <plicinithart>:

void
plicinithart(void)
{
    80207e4e:	1141                	addi	sp,sp,-16
    80207e50:	e406                	sd	ra,8(sp)
    80207e52:	e022                	sd	s0,0(sp)
    80207e54:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207e56:	ffffa097          	auipc	ra,0xffffa
    80207e5a:	d4c080e7          	jalr	-692(ra) # 80201ba2 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80207e5e:	0085171b          	slliw	a4,a0,0x8
    80207e62:	01f867b7          	lui	a5,0x1f86
    80207e66:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80207e68:	07b6                	slli	a5,a5,0xd
    80207e6a:	97ba                	add	a5,a5,a4
    80207e6c:	40200713          	li	a4,1026
    80207e70:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80207e74:	00d5151b          	slliw	a0,a0,0xd
    80207e78:	03f0c7b7          	lui	a5,0x3f0c
    80207e7c:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207e80:	07b2                	slli	a5,a5,0xc
    80207e82:	97aa                	add	a5,a5,a0
    80207e84:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80207e88:	60a2                	ld	ra,8(sp)
    80207e8a:	6402                	ld	s0,0(sp)
    80207e8c:	0141                	addi	sp,sp,16
    80207e8e:	8082                	ret

0000000080207e90 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80207e90:	1141                	addi	sp,sp,-16
    80207e92:	e406                	sd	ra,8(sp)
    80207e94:	e022                	sd	s0,0(sp)
    80207e96:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207e98:	ffffa097          	auipc	ra,0xffffa
    80207e9c:	d0a080e7          	jalr	-758(ra) # 80201ba2 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80207ea0:	00d5151b          	slliw	a0,a0,0xd
    80207ea4:	03f0c7b7          	lui	a5,0x3f0c
    80207ea8:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207eac:	07b2                	slli	a5,a5,0xc
    80207eae:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80207eb0:	43c8                	lw	a0,4(a5)
    80207eb2:	60a2                	ld	ra,8(sp)
    80207eb4:	6402                	ld	s0,0(sp)
    80207eb6:	0141                	addi	sp,sp,16
    80207eb8:	8082                	ret

0000000080207eba <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80207eba:	1101                	addi	sp,sp,-32
    80207ebc:	ec06                	sd	ra,24(sp)
    80207ebe:	e822                	sd	s0,16(sp)
    80207ec0:	e426                	sd	s1,8(sp)
    80207ec2:	1000                	addi	s0,sp,32
    80207ec4:	84aa                	mv	s1,a0
  int hart = cpuid();
    80207ec6:	ffffa097          	auipc	ra,0xffffa
    80207eca:	cdc080e7          	jalr	-804(ra) # 80201ba2 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80207ece:	00d5151b          	slliw	a0,a0,0xd
    80207ed2:	03f0c7b7          	lui	a5,0x3f0c
    80207ed6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207eda:	07b2                	slli	a5,a5,0xc
    80207edc:	97aa                	add	a5,a5,a0
    80207ede:	c3c4                	sw	s1,4(a5)
  #endif
}
    80207ee0:	60e2                	ld	ra,24(sp)
    80207ee2:	6442                	ld	s0,16(sp)
    80207ee4:	64a2                	ld	s1,8(sp)
    80207ee6:	6105                	addi	sp,sp,32
    80207ee8:	8082                	ret

0000000080207eea <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80207eea:	715d                	addi	sp,sp,-80
    80207eec:	e486                	sd	ra,72(sp)
    80207eee:	e0a2                	sd	s0,64(sp)
    80207ef0:	fc26                	sd	s1,56(sp)
    80207ef2:	f84a                	sd	s2,48(sp)
    80207ef4:	f44e                	sd	s3,40(sp)
    80207ef6:	f052                	sd	s4,32(sp)
    80207ef8:	ec56                	sd	s5,24(sp)
    80207efa:	e85a                	sd	s6,16(sp)
    80207efc:	0880                	addi	s0,sp,80
    80207efe:	8a2a                	mv	s4,a0
    80207f00:	84ae                	mv	s1,a1
    80207f02:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80207f04:	00030517          	auipc	a0,0x30
    80207f08:	5fc50513          	addi	a0,a0,1532 # 80238500 <cons>
    80207f0c:	ffff8097          	auipc	ra,0xffff8
    80207f10:	7ba080e7          	jalr	1978(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    80207f14:	07305063          	blez	s3,80207f74 <consolewrite+0x8a>
    80207f18:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80207f1a:	fbf40b13          	addi	s6,s0,-65
    80207f1e:	5afd                	li	s5,-1
    80207f20:	4685                	li	a3,1
    80207f22:	8626                	mv	a2,s1
    80207f24:	85d2                	mv	a1,s4
    80207f26:	855a                	mv	a0,s6
    80207f28:	ffffb097          	auipc	ra,0xffffb
    80207f2c:	840080e7          	jalr	-1984(ra) # 80202768 <either_copyin>
    80207f30:	01550f63          	beq	a0,s5,80207f4e <consolewrite+0x64>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80207f34:	fbf44503          	lbu	a0,-65(s0)
    80207f38:	4581                	li	a1,0
    80207f3a:	4601                	li	a2,0
    80207f3c:	4681                	li	a3,0
    80207f3e:	4885                	li	a7,1
    80207f40:	00000073          	ecall
  for(i = 0; i < n; i++){
    80207f44:	2905                	addiw	s2,s2,1
    80207f46:	0485                	addi	s1,s1,1
    80207f48:	fd299ce3          	bne	s3,s2,80207f20 <consolewrite+0x36>
    80207f4c:	894e                	mv	s2,s3
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80207f4e:	00030517          	auipc	a0,0x30
    80207f52:	5b250513          	addi	a0,a0,1458 # 80238500 <cons>
    80207f56:	ffff8097          	auipc	ra,0xffff8
    80207f5a:	7c4080e7          	jalr	1988(ra) # 8020071a <release>

  return i;
}
    80207f5e:	854a                	mv	a0,s2
    80207f60:	60a6                	ld	ra,72(sp)
    80207f62:	6406                	ld	s0,64(sp)
    80207f64:	74e2                	ld	s1,56(sp)
    80207f66:	7942                	ld	s2,48(sp)
    80207f68:	79a2                	ld	s3,40(sp)
    80207f6a:	7a02                	ld	s4,32(sp)
    80207f6c:	6ae2                	ld	s5,24(sp)
    80207f6e:	6b42                	ld	s6,16(sp)
    80207f70:	6161                	addi	sp,sp,80
    80207f72:	8082                	ret
  for(i = 0; i < n; i++){
    80207f74:	4901                	li	s2,0
    80207f76:	bfe1                	j	80207f4e <consolewrite+0x64>

0000000080207f78 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80207f78:	7119                	addi	sp,sp,-128
    80207f7a:	fc86                	sd	ra,120(sp)
    80207f7c:	f8a2                	sd	s0,112(sp)
    80207f7e:	f4a6                	sd	s1,104(sp)
    80207f80:	f0ca                	sd	s2,96(sp)
    80207f82:	ecce                	sd	s3,88(sp)
    80207f84:	e8d2                	sd	s4,80(sp)
    80207f86:	e4d6                	sd	s5,72(sp)
    80207f88:	e0da                	sd	s6,64(sp)
    80207f8a:	fc5e                	sd	s7,56(sp)
    80207f8c:	f862                	sd	s8,48(sp)
    80207f8e:	f466                	sd	s9,40(sp)
    80207f90:	f06a                	sd	s10,32(sp)
    80207f92:	ec6e                	sd	s11,24(sp)
    80207f94:	0100                	addi	s0,sp,128
    80207f96:	8aaa                	mv	s5,a0
    80207f98:	8a2e                	mv	s4,a1
    80207f9a:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80207f9c:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80207fa0:	00030517          	auipc	a0,0x30
    80207fa4:	56050513          	addi	a0,a0,1376 # 80238500 <cons>
    80207fa8:	ffff8097          	auipc	ra,0xffff8
    80207fac:	71e080e7          	jalr	1822(ra) # 802006c6 <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80207fb0:	00030497          	auipc	s1,0x30
    80207fb4:	55048493          	addi	s1,s1,1360 # 80238500 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80207fb8:	00030917          	auipc	s2,0x30
    80207fbc:	5e090913          	addi	s2,s2,1504 # 80238598 <cons+0x98>
    }

    c = cons.buf[cons.r++ % INPUT_BUF];

    if(c == C('D')){  // end-of-file
    80207fc0:	4c11                	li	s8,4
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207fc2:	f8f40d13          	addi	s10,s0,-113
    80207fc6:	5cfd                	li	s9,-1
      break;

    dst++;
    --n;

    if(c == '\n'){
    80207fc8:	4da9                	li	s11,10
  while(n > 0){
    80207fca:	07305763          	blez	s3,80208038 <consoleread+0xc0>
    while(cons.r == cons.w){
    80207fce:	0984a783          	lw	a5,152(s1)
    80207fd2:	09c4a703          	lw	a4,156(s1)
    80207fd6:	02f71463          	bne	a4,a5,80207ffe <consoleread+0x86>
      if(myproc()->killed){
    80207fda:	ffffa097          	auipc	ra,0xffffa
    80207fde:	bf4080e7          	jalr	-1036(ra) # 80201bce <myproc>
    80207fe2:	591c                	lw	a5,48(a0)
    80207fe4:	e7ad                	bnez	a5,8020804e <consoleread+0xd6>
      sleep(&cons.r, &cons.lock);
    80207fe6:	85a6                	mv	a1,s1
    80207fe8:	854a                	mv	a0,s2
    80207fea:	ffffa097          	auipc	ra,0xffffa
    80207fee:	4f2080e7          	jalr	1266(ra) # 802024dc <sleep>
    while(cons.r == cons.w){
    80207ff2:	0984a783          	lw	a5,152(s1)
    80207ff6:	09c4a703          	lw	a4,156(s1)
    80207ffa:	fef700e3          	beq	a4,a5,80207fda <consoleread+0x62>
    c = cons.buf[cons.r++ % INPUT_BUF];
    80207ffe:	0017871b          	addiw	a4,a5,1
    80208002:	08e4ac23          	sw	a4,152(s1)
    80208006:	07f7f713          	andi	a4,a5,127
    8020800a:	9726                	add	a4,a4,s1
    8020800c:	01874703          	lbu	a4,24(a4)
    80208010:	00070b9b          	sext.w	s7,a4
    if(c == C('D')){  // end-of-file
    80208014:	078b8563          	beq	s7,s8,8020807e <consoleread+0x106>
    cbuf = c;
    80208018:	f8e407a3          	sb	a4,-113(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    8020801c:	4685                	li	a3,1
    8020801e:	866a                	mv	a2,s10
    80208020:	85d2                	mv	a1,s4
    80208022:	8556                	mv	a0,s5
    80208024:	ffffa097          	auipc	ra,0xffffa
    80208028:	70e080e7          	jalr	1806(ra) # 80202732 <either_copyout>
    8020802c:	01950663          	beq	a0,s9,80208038 <consoleread+0xc0>
    dst++;
    80208030:	0a05                	addi	s4,s4,1
    --n;
    80208032:	39fd                	addiw	s3,s3,-1
    if(c == '\n'){
    80208034:	f9bb9be3          	bne	s7,s11,80207fca <consoleread+0x52>
      // a whole line has arrived, return to
      // the user-level read().
      break;
    }
  }
  release(&cons.lock);
    80208038:	00030517          	auipc	a0,0x30
    8020803c:	4c850513          	addi	a0,a0,1224 # 80238500 <cons>
    80208040:	ffff8097          	auipc	ra,0xffff8
    80208044:	6da080e7          	jalr	1754(ra) # 8020071a <release>

  return target - n;
    80208048:	413b053b          	subw	a0,s6,s3
    8020804c:	a811                	j	80208060 <consoleread+0xe8>
        release(&cons.lock);
    8020804e:	00030517          	auipc	a0,0x30
    80208052:	4b250513          	addi	a0,a0,1202 # 80238500 <cons>
    80208056:	ffff8097          	auipc	ra,0xffff8
    8020805a:	6c4080e7          	jalr	1732(ra) # 8020071a <release>
        return -1;
    8020805e:	557d                	li	a0,-1
}
    80208060:	70e6                	ld	ra,120(sp)
    80208062:	7446                	ld	s0,112(sp)
    80208064:	74a6                	ld	s1,104(sp)
    80208066:	7906                	ld	s2,96(sp)
    80208068:	69e6                	ld	s3,88(sp)
    8020806a:	6a46                	ld	s4,80(sp)
    8020806c:	6aa6                	ld	s5,72(sp)
    8020806e:	6b06                	ld	s6,64(sp)
    80208070:	7be2                	ld	s7,56(sp)
    80208072:	7c42                	ld	s8,48(sp)
    80208074:	7ca2                	ld	s9,40(sp)
    80208076:	7d02                	ld	s10,32(sp)
    80208078:	6de2                	ld	s11,24(sp)
    8020807a:	6109                	addi	sp,sp,128
    8020807c:	8082                	ret
      if(n < target){
    8020807e:	0009871b          	sext.w	a4,s3
    80208082:	fb677be3          	bgeu	a4,s6,80208038 <consoleread+0xc0>
        cons.r--;
    80208086:	00030717          	auipc	a4,0x30
    8020808a:	50f72923          	sw	a5,1298(a4) # 80238598 <cons+0x98>
    8020808e:	b76d                	j	80208038 <consoleread+0xc0>

0000000080208090 <consputc>:
void consputc(int c) {
    80208090:	1141                	addi	sp,sp,-16
    80208092:	e422                	sd	s0,8(sp)
    80208094:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80208096:	10000793          	li	a5,256
    8020809a:	00f50b63          	beq	a0,a5,802080b0 <consputc+0x20>
    8020809e:	4581                	li	a1,0
    802080a0:	4601                	li	a2,0
    802080a2:	4681                	li	a3,0
    802080a4:	4885                	li	a7,1
    802080a6:	00000073          	ecall
}
    802080aa:	6422                	ld	s0,8(sp)
    802080ac:	0141                	addi	sp,sp,16
    802080ae:	8082                	ret
    802080b0:	4521                	li	a0,8
    802080b2:	4581                	li	a1,0
    802080b4:	4601                	li	a2,0
    802080b6:	4681                	li	a3,0
    802080b8:	4885                	li	a7,1
    802080ba:	00000073          	ecall
    802080be:	02000513          	li	a0,32
    802080c2:	00000073          	ecall
    802080c6:	4521                	li	a0,8
    802080c8:	00000073          	ecall
}
    802080cc:	bff9                	j	802080aa <consputc+0x1a>

00000000802080ce <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    802080ce:	1101                	addi	sp,sp,-32
    802080d0:	ec06                	sd	ra,24(sp)
    802080d2:	e822                	sd	s0,16(sp)
    802080d4:	e426                	sd	s1,8(sp)
    802080d6:	e04a                	sd	s2,0(sp)
    802080d8:	1000                	addi	s0,sp,32
    802080da:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    802080dc:	00030517          	auipc	a0,0x30
    802080e0:	42450513          	addi	a0,a0,1060 # 80238500 <cons>
    802080e4:	ffff8097          	auipc	ra,0xffff8
    802080e8:	5e2080e7          	jalr	1506(ra) # 802006c6 <acquire>

  switch(c){
    802080ec:	47d5                	li	a5,21
    802080ee:	0af48663          	beq	s1,a5,8020819a <consoleintr+0xcc>
    802080f2:	0297ca63          	blt	a5,s1,80208126 <consoleintr+0x58>
    802080f6:	47a1                	li	a5,8
    802080f8:	0ef48763          	beq	s1,a5,802081e6 <consoleintr+0x118>
    802080fc:	47c1                	li	a5,16
    802080fe:	10f49a63          	bne	s1,a5,80208212 <consoleintr+0x144>
  case C('P'):  // Print process list.
    procdump();
    80208102:	ffffa097          	auipc	ra,0xffffa
    80208106:	69a080e7          	jalr	1690(ra) # 8020279c <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    8020810a:	00030517          	auipc	a0,0x30
    8020810e:	3f650513          	addi	a0,a0,1014 # 80238500 <cons>
    80208112:	ffff8097          	auipc	ra,0xffff8
    80208116:	608080e7          	jalr	1544(ra) # 8020071a <release>
}
    8020811a:	60e2                	ld	ra,24(sp)
    8020811c:	6442                	ld	s0,16(sp)
    8020811e:	64a2                	ld	s1,8(sp)
    80208120:	6902                	ld	s2,0(sp)
    80208122:	6105                	addi	sp,sp,32
    80208124:	8082                	ret
  switch(c){
    80208126:	07f00793          	li	a5,127
    8020812a:	0af48e63          	beq	s1,a5,802081e6 <consoleintr+0x118>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    8020812e:	00030717          	auipc	a4,0x30
    80208132:	3d270713          	addi	a4,a4,978 # 80238500 <cons>
    80208136:	0a072783          	lw	a5,160(a4)
    8020813a:	09872703          	lw	a4,152(a4)
    8020813e:	9f99                	subw	a5,a5,a4
    80208140:	07f00713          	li	a4,127
    80208144:	fcf763e3          	bltu	a4,a5,8020810a <consoleintr+0x3c>
      c = (c == '\r') ? '\n' : c;
    80208148:	47b5                	li	a5,13
    8020814a:	0cf48763          	beq	s1,a5,80208218 <consoleintr+0x14a>
      consputc(c);
    8020814e:	8526                	mv	a0,s1
    80208150:	00000097          	auipc	ra,0x0
    80208154:	f40080e7          	jalr	-192(ra) # 80208090 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208158:	00030797          	auipc	a5,0x30
    8020815c:	3a878793          	addi	a5,a5,936 # 80238500 <cons>
    80208160:	0a07a703          	lw	a4,160(a5)
    80208164:	0017069b          	addiw	a3,a4,1
    80208168:	0006861b          	sext.w	a2,a3
    8020816c:	0ad7a023          	sw	a3,160(a5)
    80208170:	07f77713          	andi	a4,a4,127
    80208174:	97ba                	add	a5,a5,a4
    80208176:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    8020817a:	47a9                	li	a5,10
    8020817c:	0cf48563          	beq	s1,a5,80208246 <consoleintr+0x178>
    80208180:	4791                	li	a5,4
    80208182:	0cf48263          	beq	s1,a5,80208246 <consoleintr+0x178>
    80208186:	00030797          	auipc	a5,0x30
    8020818a:	4127a783          	lw	a5,1042(a5) # 80238598 <cons+0x98>
    8020818e:	0807879b          	addiw	a5,a5,128
    80208192:	f6f61ce3          	bne	a2,a5,8020810a <consoleintr+0x3c>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208196:	863e                	mv	a2,a5
    80208198:	a07d                	j	80208246 <consoleintr+0x178>
    while(cons.e != cons.w &&
    8020819a:	00030717          	auipc	a4,0x30
    8020819e:	36670713          	addi	a4,a4,870 # 80238500 <cons>
    802081a2:	0a072783          	lw	a5,160(a4)
    802081a6:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    802081aa:	00030497          	auipc	s1,0x30
    802081ae:	35648493          	addi	s1,s1,854 # 80238500 <cons>
    while(cons.e != cons.w &&
    802081b2:	4929                	li	s2,10
    802081b4:	f4f70be3          	beq	a4,a5,8020810a <consoleintr+0x3c>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    802081b8:	37fd                	addiw	a5,a5,-1
    802081ba:	07f7f713          	andi	a4,a5,127
    802081be:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    802081c0:	01874703          	lbu	a4,24(a4)
    802081c4:	f52703e3          	beq	a4,s2,8020810a <consoleintr+0x3c>
      cons.e--;
    802081c8:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    802081cc:	10000513          	li	a0,256
    802081d0:	00000097          	auipc	ra,0x0
    802081d4:	ec0080e7          	jalr	-320(ra) # 80208090 <consputc>
    while(cons.e != cons.w &&
    802081d8:	0a04a783          	lw	a5,160(s1)
    802081dc:	09c4a703          	lw	a4,156(s1)
    802081e0:	fcf71ce3          	bne	a4,a5,802081b8 <consoleintr+0xea>
    802081e4:	b71d                	j	8020810a <consoleintr+0x3c>
    if(cons.e != cons.w){
    802081e6:	00030717          	auipc	a4,0x30
    802081ea:	31a70713          	addi	a4,a4,794 # 80238500 <cons>
    802081ee:	0a072783          	lw	a5,160(a4)
    802081f2:	09c72703          	lw	a4,156(a4)
    802081f6:	f0f70ae3          	beq	a4,a5,8020810a <consoleintr+0x3c>
      cons.e--;
    802081fa:	37fd                	addiw	a5,a5,-1
    802081fc:	00030717          	auipc	a4,0x30
    80208200:	3af72223          	sw	a5,932(a4) # 802385a0 <cons+0xa0>
      consputc(BACKSPACE);
    80208204:	10000513          	li	a0,256
    80208208:	00000097          	auipc	ra,0x0
    8020820c:	e88080e7          	jalr	-376(ra) # 80208090 <consputc>
    80208210:	bded                	j	8020810a <consoleintr+0x3c>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208212:	ee048ce3          	beqz	s1,8020810a <consoleintr+0x3c>
    80208216:	bf21                	j	8020812e <consoleintr+0x60>
      consputc(c);
    80208218:	4529                	li	a0,10
    8020821a:	00000097          	auipc	ra,0x0
    8020821e:	e76080e7          	jalr	-394(ra) # 80208090 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208222:	00030797          	auipc	a5,0x30
    80208226:	2de78793          	addi	a5,a5,734 # 80238500 <cons>
    8020822a:	0a07a703          	lw	a4,160(a5)
    8020822e:	0017069b          	addiw	a3,a4,1
    80208232:	0006861b          	sext.w	a2,a3
    80208236:	0ad7a023          	sw	a3,160(a5)
    8020823a:	07f77713          	andi	a4,a4,127
    8020823e:	97ba                	add	a5,a5,a4
    80208240:	4729                	li	a4,10
    80208242:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    80208246:	00030797          	auipc	a5,0x30
    8020824a:	34c7ab23          	sw	a2,854(a5) # 8023859c <cons+0x9c>
        wakeup(&cons.r);
    8020824e:	00030517          	auipc	a0,0x30
    80208252:	34a50513          	addi	a0,a0,842 # 80238598 <cons+0x98>
    80208256:	ffffa097          	auipc	ra,0xffffa
    8020825a:	402080e7          	jalr	1026(ra) # 80202658 <wakeup>
    8020825e:	b575                	j	8020810a <consoleintr+0x3c>

0000000080208260 <consoleinit>:

void
consoleinit(void)
{
    80208260:	1101                	addi	sp,sp,-32
    80208262:	ec06                	sd	ra,24(sp)
    80208264:	e822                	sd	s0,16(sp)
    80208266:	e426                	sd	s1,8(sp)
    80208268:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    8020826a:	00030497          	auipc	s1,0x30
    8020826e:	29648493          	addi	s1,s1,662 # 80238500 <cons>
    80208272:	00003597          	auipc	a1,0x3
    80208276:	d2658593          	addi	a1,a1,-730 # 8020af98 <digits+0xc18>
    8020827a:	8526                	mv	a0,s1
    8020827c:	ffff8097          	auipc	ra,0xffff8
    80208280:	406080e7          	jalr	1030(ra) # 80200682 <initlock>

  cons.e = cons.w = cons.r = 0;
    80208284:	0804ac23          	sw	zero,152(s1)
    80208288:	0804ae23          	sw	zero,156(s1)
    8020828c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208290:	00007797          	auipc	a5,0x7
    80208294:	b307b783          	ld	a5,-1232(a5) # 8020edc0 <_GLOBAL_OFFSET_TABLE_+0x58>
    80208298:	00000717          	auipc	a4,0x0
    8020829c:	ce070713          	addi	a4,a4,-800 # 80207f78 <consoleread>
    802082a0:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    802082a2:	00000717          	auipc	a4,0x0
    802082a6:	c4870713          	addi	a4,a4,-952 # 80207eea <consolewrite>
    802082aa:	ef98                	sd	a4,24(a5)
}
    802082ac:	60e2                	ld	ra,24(sp)
    802082ae:	6442                	ld	s0,16(sp)
    802082b0:	64a2                	ld	s1,8(sp)
    802082b2:	6105                	addi	sp,sp,32
    802082b4:	8082                	ret

00000000802082b6 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    802082b6:	1141                	addi	sp,sp,-16
    802082b8:	e406                	sd	ra,8(sp)
    802082ba:	e022                	sd	s0,0(sp)
    802082bc:	0800                	addi	s0,sp,16
  if(i >= NUM)
    802082be:	479d                	li	a5,7
    802082c0:	04a7cb63          	blt	a5,a0,80208316 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    802082c4:	00031717          	auipc	a4,0x31
    802082c8:	d3c70713          	addi	a4,a4,-708 # 80239000 <disk>
    802082cc:	972a                	add	a4,a4,a0
    802082ce:	6789                	lui	a5,0x2
    802082d0:	97ba                	add	a5,a5,a4
    802082d2:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    802082d6:	eba1                	bnez	a5,80208326 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    802082d8:	00451713          	slli	a4,a0,0x4
    802082dc:	00033797          	auipc	a5,0x33
    802082e0:	d247b783          	ld	a5,-732(a5) # 8023b000 <disk+0x2000>
    802082e4:	97ba                	add	a5,a5,a4
    802082e6:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    802082ea:	00031717          	auipc	a4,0x31
    802082ee:	d1670713          	addi	a4,a4,-746 # 80239000 <disk>
    802082f2:	972a                	add	a4,a4,a0
    802082f4:	6789                	lui	a5,0x2
    802082f6:	97ba                	add	a5,a5,a4
    802082f8:	4705                	li	a4,1
    802082fa:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802082fe:	00033517          	auipc	a0,0x33
    80208302:	d1a50513          	addi	a0,a0,-742 # 8023b018 <disk+0x2018>
    80208306:	ffffa097          	auipc	ra,0xffffa
    8020830a:	352080e7          	jalr	850(ra) # 80202658 <wakeup>
}
    8020830e:	60a2                	ld	ra,8(sp)
    80208310:	6402                	ld	s0,0(sp)
    80208312:	0141                	addi	sp,sp,16
    80208314:	8082                	ret
    panic("virtio_disk_intr 1");
    80208316:	00003517          	auipc	a0,0x3
    8020831a:	c8a50513          	addi	a0,a0,-886 # 8020afa0 <digits+0xc20>
    8020831e:	ffff8097          	auipc	ra,0xffff8
    80208322:	e26080e7          	jalr	-474(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    80208326:	00003517          	auipc	a0,0x3
    8020832a:	c9250513          	addi	a0,a0,-878 # 8020afb8 <digits+0xc38>
    8020832e:	ffff8097          	auipc	ra,0xffff8
    80208332:	e16080e7          	jalr	-490(ra) # 80200144 <panic>

0000000080208336 <virtio_disk_init>:
{
    80208336:	1141                	addi	sp,sp,-16
    80208338:	e406                	sd	ra,8(sp)
    8020833a:	e022                	sd	s0,0(sp)
    8020833c:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    8020833e:	00003597          	auipc	a1,0x3
    80208342:	c9258593          	addi	a1,a1,-878 # 8020afd0 <digits+0xc50>
    80208346:	00033517          	auipc	a0,0x33
    8020834a:	d6250513          	addi	a0,a0,-670 # 8023b0a8 <disk+0x20a8>
    8020834e:	ffff8097          	auipc	ra,0xffff8
    80208352:	334080e7          	jalr	820(ra) # 80200682 <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80208356:	03f107b7          	lui	a5,0x3f10
    8020835a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020835c:	07b2                	slli	a5,a5,0xc
    8020835e:	4398                	lw	a4,0(a5)
    80208360:	2701                	sext.w	a4,a4
    80208362:	747277b7          	lui	a5,0x74727
    80208366:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    8020836a:	12f71163          	bne	a4,a5,8020848c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020836e:	00003797          	auipc	a5,0x3
    80208372:	cea7b783          	ld	a5,-790(a5) # 8020b058 <digits+0xcd8>
    80208376:	439c                	lw	a5,0(a5)
    80208378:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020837a:	4705                	li	a4,1
    8020837c:	10e79863          	bne	a5,a4,8020848c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208380:	00003797          	auipc	a5,0x3
    80208384:	ce07b783          	ld	a5,-800(a5) # 8020b060 <digits+0xce0>
    80208388:	439c                	lw	a5,0(a5)
    8020838a:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020838c:	4709                	li	a4,2
    8020838e:	0ee79f63          	bne	a5,a4,8020848c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80208392:	00003797          	auipc	a5,0x3
    80208396:	cd67b783          	ld	a5,-810(a5) # 8020b068 <digits+0xce8>
    8020839a:	4398                	lw	a4,0(a5)
    8020839c:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    8020839e:	554d47b7          	lui	a5,0x554d4
    802083a2:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    802083a6:	0ef71363          	bne	a4,a5,8020848c <virtio_disk_init+0x156>
  *R(VIRTIO_MMIO_STATUS) = status;
    802083aa:	00003797          	auipc	a5,0x3
    802083ae:	cc67b783          	ld	a5,-826(a5) # 8020b070 <digits+0xcf0>
    802083b2:	4705                	li	a4,1
    802083b4:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802083b6:	470d                	li	a4,3
    802083b8:	c398                	sw	a4,0(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    802083ba:	00003717          	auipc	a4,0x3
    802083be:	cbe73703          	ld	a4,-834(a4) # 8020b078 <digits+0xcf8>
    802083c2:	4318                	lw	a4,0(a4)
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    802083c4:	c7ffe6b7          	lui	a3,0xc7ffe
    802083c8:	75f68693          	addi	a3,a3,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc275f>
    802083cc:	8f75                	and	a4,a4,a3
    802083ce:	00003697          	auipc	a3,0x3
    802083d2:	cb26b683          	ld	a3,-846(a3) # 8020b080 <digits+0xd00>
    802083d6:	c298                	sw	a4,0(a3)
  *R(VIRTIO_MMIO_STATUS) = status;
    802083d8:	472d                	li	a4,11
    802083da:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802083dc:	473d                	li	a4,15
    802083de:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    802083e0:	00003797          	auipc	a5,0x3
    802083e4:	ca87b783          	ld	a5,-856(a5) # 8020b088 <digits+0xd08>
    802083e8:	6705                	lui	a4,0x1
    802083ea:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802083ec:	00003797          	auipc	a5,0x3
    802083f0:	ca47b783          	ld	a5,-860(a5) # 8020b090 <digits+0xd10>
    802083f4:	0007a023          	sw	zero,0(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802083f8:	00003797          	auipc	a5,0x3
    802083fc:	ca07b783          	ld	a5,-864(a5) # 8020b098 <digits+0xd18>
    80208400:	439c                	lw	a5,0(a5)
    80208402:	2781                	sext.w	a5,a5
  if(max == 0)
    80208404:	cfc1                	beqz	a5,8020849c <virtio_disk_init+0x166>
  if(max < NUM)
    80208406:	471d                	li	a4,7
    80208408:	0af77263          	bgeu	a4,a5,802084ac <virtio_disk_init+0x176>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    8020840c:	00003797          	auipc	a5,0x3
    80208410:	c947b783          	ld	a5,-876(a5) # 8020b0a0 <digits+0xd20>
    80208414:	4721                	li	a4,8
    80208416:	c398                	sw	a4,0(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80208418:	6609                	lui	a2,0x2
    8020841a:	4581                	li	a1,0
    8020841c:	00031517          	auipc	a0,0x31
    80208420:	be450513          	addi	a0,a0,-1052 # 80239000 <disk>
    80208424:	ffff8097          	auipc	ra,0xffff8
    80208428:	33e080e7          	jalr	830(ra) # 80200762 <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    8020842c:	00031717          	auipc	a4,0x31
    80208430:	bd470713          	addi	a4,a4,-1068 # 80239000 <disk>
    80208434:	00c75793          	srli	a5,a4,0xc
    80208438:	2781                	sext.w	a5,a5
    8020843a:	00003697          	auipc	a3,0x3
    8020843e:	c6e6b683          	ld	a3,-914(a3) # 8020b0a8 <digits+0xd28>
    80208442:	c29c                	sw	a5,0(a3)
  disk.desc = (struct VRingDesc *) disk.pages;
    80208444:	00033797          	auipc	a5,0x33
    80208448:	bbc78793          	addi	a5,a5,-1092 # 8023b000 <disk+0x2000>
    8020844c:	e398                	sd	a4,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    8020844e:	00031717          	auipc	a4,0x31
    80208452:	c3270713          	addi	a4,a4,-974 # 80239080 <disk+0x80>
    80208456:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80208458:	00032717          	auipc	a4,0x32
    8020845c:	ba870713          	addi	a4,a4,-1112 # 8023a000 <disk+0x1000>
    80208460:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    80208462:	4705                	li	a4,1
    80208464:	00e78c23          	sb	a4,24(a5)
    80208468:	00e78ca3          	sb	a4,25(a5)
    8020846c:	00e78d23          	sb	a4,26(a5)
    80208470:	00e78da3          	sb	a4,27(a5)
    80208474:	00e78e23          	sb	a4,28(a5)
    80208478:	00e78ea3          	sb	a4,29(a5)
    8020847c:	00e78f23          	sb	a4,30(a5)
    80208480:	00e78fa3          	sb	a4,31(a5)
}
    80208484:	60a2                	ld	ra,8(sp)
    80208486:	6402                	ld	s0,0(sp)
    80208488:	0141                	addi	sp,sp,16
    8020848a:	8082                	ret
    panic("could not find virtio disk");
    8020848c:	00003517          	auipc	a0,0x3
    80208490:	b5450513          	addi	a0,a0,-1196 # 8020afe0 <digits+0xc60>
    80208494:	ffff8097          	auipc	ra,0xffff8
    80208498:	cb0080e7          	jalr	-848(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    8020849c:	00003517          	auipc	a0,0x3
    802084a0:	b6450513          	addi	a0,a0,-1180 # 8020b000 <digits+0xc80>
    802084a4:	ffff8097          	auipc	ra,0xffff8
    802084a8:	ca0080e7          	jalr	-864(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    802084ac:	00003517          	auipc	a0,0x3
    802084b0:	b7450513          	addi	a0,a0,-1164 # 8020b020 <digits+0xca0>
    802084b4:	ffff8097          	auipc	ra,0xffff8
    802084b8:	c90080e7          	jalr	-880(ra) # 80200144 <panic>

00000000802084bc <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    802084bc:	7175                	addi	sp,sp,-144
    802084be:	e506                	sd	ra,136(sp)
    802084c0:	e122                	sd	s0,128(sp)
    802084c2:	fca6                	sd	s1,120(sp)
    802084c4:	f8ca                	sd	s2,112(sp)
    802084c6:	f4ce                	sd	s3,104(sp)
    802084c8:	f0d2                	sd	s4,96(sp)
    802084ca:	ecd6                	sd	s5,88(sp)
    802084cc:	e8da                	sd	s6,80(sp)
    802084ce:	e4de                	sd	s7,72(sp)
    802084d0:	e0e2                	sd	s8,64(sp)
    802084d2:	fc66                	sd	s9,56(sp)
    802084d4:	f86a                	sd	s10,48(sp)
    802084d6:	f46e                	sd	s11,40(sp)
    802084d8:	0900                	addi	s0,sp,144
    802084da:	8aaa                	mv	s5,a0
    802084dc:	8cae                	mv	s9,a1
  uint64 sector = b->sectorno;
    802084de:	00c56d03          	lwu	s10,12(a0)

  acquire(&disk.vdisk_lock);
    802084e2:	00033517          	auipc	a0,0x33
    802084e6:	bc650513          	addi	a0,a0,-1082 # 8023b0a8 <disk+0x20a8>
    802084ea:	ffff8097          	auipc	ra,0xffff8
    802084ee:	1dc080e7          	jalr	476(ra) # 802006c6 <acquire>
  for(int i = 0; i < 3; i++){
    802084f2:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    802084f4:	44a1                	li	s1,8
      disk.free[i] = 0;
    802084f6:	00031c17          	auipc	s8,0x31
    802084fa:	b0ac0c13          	addi	s8,s8,-1270 # 80239000 <disk>
    802084fe:	6b89                	lui	s7,0x2
  for(int i = 0; i < 3; i++){
    80208500:	4b0d                	li	s6,3
    80208502:	a0ad                	j	8020856c <virtio_disk_rw+0xb0>
      disk.free[i] = 0;
    80208504:	00fc0733          	add	a4,s8,a5
    80208508:	975e                	add	a4,a4,s7
    8020850a:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    8020850e:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80208510:	0207c563          	bltz	a5,8020853a <virtio_disk_rw+0x7e>
  for(int i = 0; i < 3; i++){
    80208514:	2905                	addiw	s2,s2,1
    80208516:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    80208518:	19690e63          	beq	s2,s6,802086b4 <virtio_disk_rw+0x1f8>
    idx[i] = alloc_desc();
    8020851c:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    8020851e:	00033717          	auipc	a4,0x33
    80208522:	afa70713          	addi	a4,a4,-1286 # 8023b018 <disk+0x2018>
    80208526:	87ce                	mv	a5,s3
    if(disk.free[i]){
    80208528:	00074683          	lbu	a3,0(a4)
    8020852c:	fee1                	bnez	a3,80208504 <virtio_disk_rw+0x48>
  for(int i = 0; i < NUM; i++){
    8020852e:	2785                	addiw	a5,a5,1
    80208530:	0705                	addi	a4,a4,1
    80208532:	fe979be3          	bne	a5,s1,80208528 <virtio_disk_rw+0x6c>
    idx[i] = alloc_desc();
    80208536:	57fd                	li	a5,-1
    80208538:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    8020853a:	01205d63          	blez	s2,80208554 <virtio_disk_rw+0x98>
    8020853e:	8dce                	mv	s11,s3
        free_desc(idx[j]);
    80208540:	000a2503          	lw	a0,0(s4)
    80208544:	00000097          	auipc	ra,0x0
    80208548:	d72080e7          	jalr	-654(ra) # 802082b6 <free_desc>
      for(int j = 0; j < i; j++)
    8020854c:	2d85                	addiw	s11,s11,1
    8020854e:	0a11                	addi	s4,s4,4
    80208550:	ff2d98e3          	bne	s11,s2,80208540 <virtio_disk_rw+0x84>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80208554:	00033597          	auipc	a1,0x33
    80208558:	b5458593          	addi	a1,a1,-1196 # 8023b0a8 <disk+0x20a8>
    8020855c:	00033517          	auipc	a0,0x33
    80208560:	abc50513          	addi	a0,a0,-1348 # 8023b018 <disk+0x2018>
    80208564:	ffffa097          	auipc	ra,0xffffa
    80208568:	f78080e7          	jalr	-136(ra) # 802024dc <sleep>
  for(int i = 0; i < 3; i++){
    8020856c:	f8040a13          	addi	s4,s0,-128
{
    80208570:	8652                	mv	a2,s4
  for(int i = 0; i < 3; i++){
    80208572:	894e                	mv	s2,s3
    80208574:	b765                	j	8020851c <virtio_disk_rw+0x60>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80208576:	00033717          	auipc	a4,0x33
    8020857a:	a8a73703          	ld	a4,-1398(a4) # 8023b000 <disk+0x2000>
    8020857e:	973e                	add	a4,a4,a5
    80208580:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80208584:	00031517          	auipc	a0,0x31
    80208588:	a7c50513          	addi	a0,a0,-1412 # 80239000 <disk>
    8020858c:	00033717          	auipc	a4,0x33
    80208590:	a7470713          	addi	a4,a4,-1420 # 8023b000 <disk+0x2000>
    80208594:	6314                	ld	a3,0(a4)
    80208596:	96be                	add	a3,a3,a5
    80208598:	00c6d603          	lhu	a2,12(a3)
    8020859c:	00166613          	ori	a2,a2,1
    802085a0:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    802085a4:	f8842683          	lw	a3,-120(s0)
    802085a8:	6310                	ld	a2,0(a4)
    802085aa:	97b2                	add	a5,a5,a2
    802085ac:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    802085b0:	20048613          	addi	a2,s1,512
    802085b4:	0612                	slli	a2,a2,0x4
    802085b6:	962a                	add	a2,a2,a0
    802085b8:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    802085bc:	00469793          	slli	a5,a3,0x4
    802085c0:	630c                	ld	a1,0(a4)
    802085c2:	95be                	add	a1,a1,a5
    802085c4:	6689                	lui	a3,0x2
    802085c6:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    802085ca:	96ca                	add	a3,a3,s2
    802085cc:	96aa                	add	a3,a3,a0
    802085ce:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    802085d0:	6314                	ld	a3,0(a4)
    802085d2:	96be                	add	a3,a3,a5
    802085d4:	4585                	li	a1,1
    802085d6:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    802085d8:	6314                	ld	a3,0(a4)
    802085da:	96be                	add	a3,a3,a5
    802085dc:	4509                	li	a0,2
    802085de:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    802085e2:	6314                	ld	a3,0(a4)
    802085e4:	97b6                	add	a5,a5,a3
    802085e6:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    802085ea:	00baa223          	sw	a1,4(s5)
  disk.info[idx[0]].b = b;
    802085ee:	03563423          	sd	s5,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    802085f2:	6714                	ld	a3,8(a4)
    802085f4:	0026d783          	lhu	a5,2(a3)
    802085f8:	8b9d                	andi	a5,a5,7
    802085fa:	0789                	addi	a5,a5,2
    802085fc:	0786                	slli	a5,a5,0x1
    802085fe:	96be                	add	a3,a3,a5
    80208600:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    80208604:	0ff0000f          	fence
  disk.avail[1] = disk.avail[1] + 1;
    80208608:	6718                	ld	a4,8(a4)
    8020860a:	00275783          	lhu	a5,2(a4)
    8020860e:	2785                	addiw	a5,a5,1
    80208610:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80208614:	00003797          	auipc	a5,0x3
    80208618:	a9c7b783          	ld	a5,-1380(a5) # 8020b0b0 <digits+0xd30>
    8020861c:	0007a023          	sw	zero,0(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80208620:	004aa783          	lw	a5,4(s5)
    80208624:	02b79163          	bne	a5,a1,80208646 <virtio_disk_rw+0x18a>
    sleep(b, &disk.vdisk_lock);
    80208628:	00033917          	auipc	s2,0x33
    8020862c:	a8090913          	addi	s2,s2,-1408 # 8023b0a8 <disk+0x20a8>
  while(b->disk == 1) {
    80208630:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    80208632:	85ca                	mv	a1,s2
    80208634:	8556                	mv	a0,s5
    80208636:	ffffa097          	auipc	ra,0xffffa
    8020863a:	ea6080e7          	jalr	-346(ra) # 802024dc <sleep>
  while(b->disk == 1) {
    8020863e:	004aa783          	lw	a5,4(s5)
    80208642:	fe9788e3          	beq	a5,s1,80208632 <virtio_disk_rw+0x176>
  }

  disk.info[idx[0]].b = 0;
    80208646:	f8042483          	lw	s1,-128(s0)
    8020864a:	20048713          	addi	a4,s1,512
    8020864e:	0712                	slli	a4,a4,0x4
    80208650:	00031797          	auipc	a5,0x31
    80208654:	9b078793          	addi	a5,a5,-1616 # 80239000 <disk>
    80208658:	97ba                	add	a5,a5,a4
    8020865a:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    8020865e:	00033917          	auipc	s2,0x33
    80208662:	9a290913          	addi	s2,s2,-1630 # 8023b000 <disk+0x2000>
    80208666:	a019                	j	8020866c <virtio_disk_rw+0x1b0>
      i = disk.desc[i].next;
    80208668:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    8020866c:	8526                	mv	a0,s1
    8020866e:	00000097          	auipc	ra,0x0
    80208672:	c48080e7          	jalr	-952(ra) # 802082b6 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208676:	0492                	slli	s1,s1,0x4
    80208678:	00093783          	ld	a5,0(s2)
    8020867c:	97a6                	add	a5,a5,s1
    8020867e:	00c7d703          	lhu	a4,12(a5)
    80208682:	8b05                	andi	a4,a4,1
    80208684:	f375                	bnez	a4,80208668 <virtio_disk_rw+0x1ac>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80208686:	00033517          	auipc	a0,0x33
    8020868a:	a2250513          	addi	a0,a0,-1502 # 8023b0a8 <disk+0x20a8>
    8020868e:	ffff8097          	auipc	ra,0xffff8
    80208692:	08c080e7          	jalr	140(ra) # 8020071a <release>
}
    80208696:	60aa                	ld	ra,136(sp)
    80208698:	640a                	ld	s0,128(sp)
    8020869a:	74e6                	ld	s1,120(sp)
    8020869c:	7946                	ld	s2,112(sp)
    8020869e:	79a6                	ld	s3,104(sp)
    802086a0:	7a06                	ld	s4,96(sp)
    802086a2:	6ae6                	ld	s5,88(sp)
    802086a4:	6b46                	ld	s6,80(sp)
    802086a6:	6ba6                	ld	s7,72(sp)
    802086a8:	6c06                	ld	s8,64(sp)
    802086aa:	7ce2                	ld	s9,56(sp)
    802086ac:	7d42                	ld	s10,48(sp)
    802086ae:	7da2                	ld	s11,40(sp)
    802086b0:	6149                	addi	sp,sp,144
    802086b2:	8082                	ret
  if(write)
    802086b4:	019037b3          	snez	a5,s9
    802086b8:	f6f42823          	sw	a5,-144(s0)
  buf0.reserved = 0;
    802086bc:	f6042a23          	sw	zero,-140(s0)
  buf0.sector = sector;
    802086c0:	f7a43c23          	sd	s10,-136(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    802086c4:	ffff9097          	auipc	ra,0xffff9
    802086c8:	50a080e7          	jalr	1290(ra) # 80201bce <myproc>
    802086cc:	f8042483          	lw	s1,-128(s0)
    802086d0:	00449913          	slli	s2,s1,0x4
    802086d4:	00033997          	auipc	s3,0x33
    802086d8:	92c98993          	addi	s3,s3,-1748 # 8023b000 <disk+0x2000>
    802086dc:	0009ba03          	ld	s4,0(s3)
    802086e0:	9a4a                	add	s4,s4,s2
    802086e2:	f7040593          	addi	a1,s0,-144
    802086e6:	6d28                	ld	a0,88(a0)
    802086e8:	ffff8097          	auipc	ra,0xffff8
    802086ec:	508080e7          	jalr	1288(ra) # 80200bf0 <kwalkaddr>
    802086f0:	00aa3023          	sd	a0,0(s4)
  disk.desc[idx[0]].len = sizeof(buf0);
    802086f4:	0009b783          	ld	a5,0(s3)
    802086f8:	97ca                	add	a5,a5,s2
    802086fa:	4741                	li	a4,16
    802086fc:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    802086fe:	0009b783          	ld	a5,0(s3)
    80208702:	97ca                	add	a5,a5,s2
    80208704:	4705                	li	a4,1
    80208706:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    8020870a:	f8442783          	lw	a5,-124(s0)
    8020870e:	0009b703          	ld	a4,0(s3)
    80208712:	974a                	add	a4,a4,s2
    80208714:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    80208718:	0792                	slli	a5,a5,0x4
    8020871a:	0009b703          	ld	a4,0(s3)
    8020871e:	973e                	add	a4,a4,a5
    80208720:	058a8693          	addi	a3,s5,88
    80208724:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    80208726:	0009b703          	ld	a4,0(s3)
    8020872a:	973e                	add	a4,a4,a5
    8020872c:	20000693          	li	a3,512
    80208730:	c714                	sw	a3,8(a4)
  if(write)
    80208732:	e40c92e3          	bnez	s9,80208576 <virtio_disk_rw+0xba>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    80208736:	00033717          	auipc	a4,0x33
    8020873a:	8ca73703          	ld	a4,-1846(a4) # 8023b000 <disk+0x2000>
    8020873e:	973e                	add	a4,a4,a5
    80208740:	4689                	li	a3,2
    80208742:	00d71623          	sh	a3,12(a4)
    80208746:	bd3d                	j	80208584 <virtio_disk_rw+0xc8>

0000000080208748 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80208748:	1101                	addi	sp,sp,-32
    8020874a:	ec06                	sd	ra,24(sp)
    8020874c:	e822                	sd	s0,16(sp)
    8020874e:	e426                	sd	s1,8(sp)
    80208750:	e04a                	sd	s2,0(sp)
    80208752:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80208754:	00033517          	auipc	a0,0x33
    80208758:	95450513          	addi	a0,a0,-1708 # 8023b0a8 <disk+0x20a8>
    8020875c:	ffff8097          	auipc	ra,0xffff8
    80208760:	f6a080e7          	jalr	-150(ra) # 802006c6 <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208764:	00033717          	auipc	a4,0x33
    80208768:	89c70713          	addi	a4,a4,-1892 # 8023b000 <disk+0x2000>
    8020876c:	02075783          	lhu	a5,32(a4)
    80208770:	6b18                	ld	a4,16(a4)
    80208772:	00275683          	lhu	a3,2(a4)
    80208776:	8ebd                	xor	a3,a3,a5
    80208778:	8a9d                	andi	a3,a3,7
    8020877a:	cab9                	beqz	a3,802087d0 <virtio_disk_intr+0x88>
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    8020877c:	00031917          	auipc	s2,0x31
    80208780:	88490913          	addi	s2,s2,-1916 # 80239000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208784:	00033497          	auipc	s1,0x33
    80208788:	87c48493          	addi	s1,s1,-1924 # 8023b000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    8020878c:	078e                	slli	a5,a5,0x3
    8020878e:	973e                	add	a4,a4,a5
    80208790:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80208792:	20078713          	addi	a4,a5,512
    80208796:	0712                	slli	a4,a4,0x4
    80208798:	974a                	add	a4,a4,s2
    8020879a:	03074703          	lbu	a4,48(a4)
    8020879e:	e335                	bnez	a4,80208802 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    802087a0:	20078793          	addi	a5,a5,512
    802087a4:	0792                	slli	a5,a5,0x4
    802087a6:	97ca                	add	a5,a5,s2
    802087a8:	7798                	ld	a4,40(a5)
    802087aa:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    802087ae:	7788                	ld	a0,40(a5)
    802087b0:	ffffa097          	auipc	ra,0xffffa
    802087b4:	ea8080e7          	jalr	-344(ra) # 80202658 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    802087b8:	0204d783          	lhu	a5,32(s1)
    802087bc:	2785                	addiw	a5,a5,1
    802087be:	8b9d                	andi	a5,a5,7
    802087c0:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802087c4:	6898                	ld	a4,16(s1)
    802087c6:	00275683          	lhu	a3,2(a4)
    802087ca:	8a9d                	andi	a3,a3,7
    802087cc:	fcf690e3          	bne	a3,a5,8020878c <virtio_disk_intr+0x44>
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    802087d0:	00003797          	auipc	a5,0x3
    802087d4:	8e87b783          	ld	a5,-1816(a5) # 8020b0b8 <digits+0xd38>
    802087d8:	439c                	lw	a5,0(a5)
    802087da:	8b8d                	andi	a5,a5,3
    802087dc:	00003717          	auipc	a4,0x3
    802087e0:	8e473703          	ld	a4,-1820(a4) # 8020b0c0 <digits+0xd40>
    802087e4:	c31c                	sw	a5,0(a4)

  release(&disk.vdisk_lock);
    802087e6:	00033517          	auipc	a0,0x33
    802087ea:	8c250513          	addi	a0,a0,-1854 # 8023b0a8 <disk+0x20a8>
    802087ee:	ffff8097          	auipc	ra,0xffff8
    802087f2:	f2c080e7          	jalr	-212(ra) # 8020071a <release>
}
    802087f6:	60e2                	ld	ra,24(sp)
    802087f8:	6442                	ld	s0,16(sp)
    802087fa:	64a2                	ld	s1,8(sp)
    802087fc:	6902                	ld	s2,0(sp)
    802087fe:	6105                	addi	sp,sp,32
    80208800:	8082                	ret
      panic("virtio_disk_intr status");
    80208802:	00003517          	auipc	a0,0x3
    80208806:	83e50513          	addi	a0,a0,-1986 # 8020b040 <digits+0xcc0>
    8020880a:	ffff8097          	auipc	ra,0xffff8
    8020880e:	93a080e7          	jalr	-1734(ra) # 80200144 <panic>
	...

0000000080209000 <_trampoline>:
    80209000:	14051573          	csrrw	a0,sscratch,a0
    80209004:	02153423          	sd	ra,40(a0)
    80209008:	02253823          	sd	sp,48(a0)
    8020900c:	02353c23          	sd	gp,56(a0)
    80209010:	04453023          	sd	tp,64(a0)
    80209014:	04553423          	sd	t0,72(a0)
    80209018:	04653823          	sd	t1,80(a0)
    8020901c:	04753c23          	sd	t2,88(a0)
    80209020:	f120                	sd	s0,96(a0)
    80209022:	f524                	sd	s1,104(a0)
    80209024:	fd2c                	sd	a1,120(a0)
    80209026:	e150                	sd	a2,128(a0)
    80209028:	e554                	sd	a3,136(a0)
    8020902a:	e958                	sd	a4,144(a0)
    8020902c:	ed5c                	sd	a5,152(a0)
    8020902e:	0b053023          	sd	a6,160(a0)
    80209032:	0b153423          	sd	a7,168(a0)
    80209036:	0b253823          	sd	s2,176(a0)
    8020903a:	0b353c23          	sd	s3,184(a0)
    8020903e:	0d453023          	sd	s4,192(a0)
    80209042:	0d553423          	sd	s5,200(a0)
    80209046:	0d653823          	sd	s6,208(a0)
    8020904a:	0d753c23          	sd	s7,216(a0)
    8020904e:	0f853023          	sd	s8,224(a0)
    80209052:	0f953423          	sd	s9,232(a0)
    80209056:	0fa53823          	sd	s10,240(a0)
    8020905a:	0fb53c23          	sd	s11,248(a0)
    8020905e:	11c53023          	sd	t3,256(a0)
    80209062:	11d53423          	sd	t4,264(a0)
    80209066:	11e53823          	sd	t5,272(a0)
    8020906a:	11f53c23          	sd	t6,280(a0)
    8020906e:	140022f3          	csrr	t0,sscratch
    80209072:	06553823          	sd	t0,112(a0)
    80209076:	00853103          	ld	sp,8(a0)
    8020907a:	02053203          	ld	tp,32(a0)
    8020907e:	01053283          	ld	t0,16(a0)
    80209082:	00053303          	ld	t1,0(a0)
    80209086:	18031073          	csrw	satp,t1
    8020908a:	12000073          	sfence.vma
    8020908e:	8282                	jr	t0

0000000080209090 <userret>:
    80209090:	18059073          	csrw	satp,a1
    80209094:	12000073          	sfence.vma
    80209098:	07053283          	ld	t0,112(a0)
    8020909c:	14029073          	csrw	sscratch,t0
    802090a0:	02853083          	ld	ra,40(a0)
    802090a4:	03053103          	ld	sp,48(a0)
    802090a8:	03853183          	ld	gp,56(a0)
    802090ac:	04053203          	ld	tp,64(a0)
    802090b0:	04853283          	ld	t0,72(a0)
    802090b4:	05053303          	ld	t1,80(a0)
    802090b8:	05853383          	ld	t2,88(a0)
    802090bc:	7120                	ld	s0,96(a0)
    802090be:	7524                	ld	s1,104(a0)
    802090c0:	7d2c                	ld	a1,120(a0)
    802090c2:	6150                	ld	a2,128(a0)
    802090c4:	6554                	ld	a3,136(a0)
    802090c6:	6958                	ld	a4,144(a0)
    802090c8:	6d5c                	ld	a5,152(a0)
    802090ca:	0a053803          	ld	a6,160(a0)
    802090ce:	0a853883          	ld	a7,168(a0)
    802090d2:	0b053903          	ld	s2,176(a0)
    802090d6:	0b853983          	ld	s3,184(a0)
    802090da:	0c053a03          	ld	s4,192(a0)
    802090de:	0c853a83          	ld	s5,200(a0)
    802090e2:	0d053b03          	ld	s6,208(a0)
    802090e6:	0d853b83          	ld	s7,216(a0)
    802090ea:	0e053c03          	ld	s8,224(a0)
    802090ee:	0e853c83          	ld	s9,232(a0)
    802090f2:	0f053d03          	ld	s10,240(a0)
    802090f6:	0f853d83          	ld	s11,248(a0)
    802090fa:	10053e03          	ld	t3,256(a0)
    802090fe:	10853e83          	ld	t4,264(a0)
    80209102:	11053f03          	ld	t5,272(a0)
    80209106:	11853f83          	ld	t6,280(a0)
    8020910a:	14051573          	csrrw	a0,sscratch,a0
    8020910e:	10200073          	sret
	...
