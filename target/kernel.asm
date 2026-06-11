
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	cca13103          	ld	sp,-822(sp) # 8020ecd0 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    8020009a:	fba080e7          	jalr	-70(ra) # 80208050 <consputc>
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
    802000d0:	f84080e7          	jalr	-124(ra) # 80208050 <consputc>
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
    80200224:	e30080e7          	jalr	-464(ra) # 80208050 <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    80200228:	2985                	addiw	s3,s3,1
    8020022a:	013a07b3          	add	a5,s4,s3
    8020022e:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdcc000>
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
    802002b6:	d9e080e7          	jalr	-610(ra) # 80208050 <consputc>
  consputc('x');
    802002ba:	07800513          	li	a0,120
    802002be:	00008097          	auipc	ra,0x8
    802002c2:	d92080e7          	jalr	-622(ra) # 80208050 <consputc>
    802002c6:	84ea                	mv	s1,s10
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002c8:	03c95793          	srli	a5,s2,0x3c
    802002cc:	97da                	add	a5,a5,s6
    802002ce:	0007c503          	lbu	a0,0(a5)
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	d7e080e7          	jalr	-642(ra) # 80208050 <consputc>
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
    802002fc:	d58080e7          	jalr	-680(ra) # 80208050 <consputc>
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
    8020031e:	d36080e7          	jalr	-714(ra) # 80208050 <consputc>
      break;
    80200322:	b719                	j	80200228 <printf+0x9a>
      consputc('%');
    80200324:	8556                	mv	a0,s5
    80200326:	00008097          	auipc	ra,0x8
    8020032a:	d2a080e7          	jalr	-726(ra) # 80208050 <consputc>
      consputc(c);
    8020032e:	8526                	mv	a0,s1
    80200330:	00008097          	auipc	ra,0x8
    80200334:	d20080e7          	jalr	-736(ra) # 80208050 <consputc>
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
    80200458:	8547b783          	ld	a5,-1964(a5) # 8020eca8 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200540:	0000e517          	auipc	a0,0xe
    80200544:	76853503          	ld	a0,1896(a0) # 8020eca8 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200812:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdcbfff>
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
    80200a1a:	3f8080e7          	jalr	1016(ra) # 80207e0e <plicinithart>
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
    80200a36:	00007097          	auipc	ra,0x7
    80200a3a:	7ea080e7          	jalr	2026(ra) # 80208220 <consoleinit>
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
    80200a6a:	978080e7          	jalr	-1672(ra) # 802063de <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a6e:	00002097          	auipc	ra,0x2
    80200a72:	fb4080e7          	jalr	-76(ra) # 80202a22 <trapinithart>
    procinit();
    80200a76:	00001097          	auipc	ra,0x1
    80200a7a:	0b6080e7          	jalr	182(ra) # 80201b2c <procinit>
    plicinit();
    80200a7e:	00007097          	auipc	ra,0x7
    80200a82:	378080e7          	jalr	888(ra) # 80207df6 <plicinit>
    plicinithart();
    80200a86:	00007097          	auipc	ra,0x7
    80200a8a:	388080e7          	jalr	904(ra) # 80207e0e <plicinithart>
    disk_init();
    80200a8e:	00006097          	auipc	ra,0x6
    80200a92:	9ec080e7          	jalr	-1556(ra) # 8020647a <disk_init>
    binit();         // buffer cache
    80200a96:	00003097          	auipc	ra,0x3
    80200a9a:	3c2080e7          	jalr	962(ra) # 80203e58 <binit>
    fileinit();      // file table
    80200a9e:	00003097          	auipc	ra,0x3
    80200aa2:	7c6080e7          	jalr	1990(ra) # 80204264 <fileinit>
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
    80200b68:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdcbff7>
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
    80200dc8:	edc4b483          	ld	s1,-292(s1) # 8020eca0 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e04:	e885b583          	ld	a1,-376(a1) # 8020ec88 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    8020152c:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdcc000>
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
    802017aa:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdcc008>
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
    802017ea:	0ba1                	addi	s7,s7,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdcc008>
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
    802018d0:	d62080e7          	jalr	-670(ra) # 8020762e <elock>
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
    802018fa:	52c080e7          	jalr	1324(ra) # 80206e22 <ewrite>
    eunlock(v->vm_file->ep);
    802018fe:	709c                	ld	a5,32(s1)
    80201900:	6f88                	ld	a0,24(a5)
    80201902:	00006097          	auipc	ra,0x6
    80201906:	d62080e7          	jalr	-670(ra) # 80207664 <eunlock>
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
    80201920:	17850493          	addi	s1,a0,376
    80201924:	47850a13          	addi	s4,a0,1144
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
    8020196c:	a10080e7          	jalr	-1520(ra) # 80204378 <fileclose>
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
    802019a8:	47880613          	addi	a2,a6,1144
    int conflict = 0;
    for (int i = 0; i < NVMA; i++) {
    802019ac:	17880793          	addi	a5,a6,376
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
    80201b62:	00023917          	auipc	s2,0x23
    80201b66:	58e90913          	addi	s2,s2,1422 # 802250f0 <bcache>
      initlock(&p->lock, "proc");
    80201b6a:	85ce                	mv	a1,s3
    80201b6c:	8526                	mv	a0,s1
    80201b6e:	fffff097          	auipc	ra,0xfffff
    80201b72:	b14080e7          	jalr	-1260(ra) # 80200682 <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b76:	47848493          	addi	s1,s1,1144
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
    80201c48:	f20080e7          	jalr	-224(ra) # 80206b64 <fat32_init>
    myproc()->cwd = ename("/");
    80201c4c:	00000097          	auipc	ra,0x0
    80201c50:	f82080e7          	jalr	-126(ra) # 80201bce <myproc>
    80201c54:	84aa                	mv	s1,a0
    80201c56:	00009517          	auipc	a0,0x9
    80201c5a:	9da50513          	addi	a0,a0,-1574 # 8020a630 <digits+0x2b0>
    80201c5e:	00006097          	auipc	ra,0x6
    80201c62:	15e080e7          	jalr	350(ra) # 80207dbc <ename>
    80201c66:	14a4bc23          	sd	a0,344(s1)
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
    80201cd2:	fba6b683          	ld	a3,-70(a3) # 8020ec88 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201dec:	16048023          	sb	zero,352(s1)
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
    80201e20:	00023997          	auipc	s3,0x23
    80201e24:	2d098993          	addi	s3,s3,720 # 802250f0 <bcache>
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
    80201e40:	47848493          	addi	s1,s1,1144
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
    80201e86:	17848793          	addi	a5,s1,376
    80201e8a:	47848913          	addi	s2,s1,1144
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
    80201f14:	bf890693          	addi	a3,s2,-1032 # bf8 <_entry-0x801ff408>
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
    80201f46:	16048513          	addi	a0,s1,352
    80201f4a:	fffff097          	auipc	ra,0xfffff
    80201f4e:	96a080e7          	jalr	-1686(ra) # 802008b4 <safestrcpy>
  p->state = RUNNABLE;
    80201f52:	4789                	li	a5,2
    80201f54:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201f56:	1604a823          	sw	zero,368(s1)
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
    80202008:	8a2a                	mv	s4,a0
  if((np = allocproc()) == 0){
    8020200a:	00000097          	auipc	ra,0x0
    8020200e:	e00080e7          	jalr	-512(ra) # 80201e0a <allocproc>
    80202012:	14050d63          	beqz	a0,8020216c <clone+0x180>
    80202016:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80202018:	048a3683          	ld	a3,72(s4)
    8020201c:	6d30                	ld	a2,88(a0)
    8020201e:	692c                	ld	a1,80(a0)
    80202020:	050a3503          	ld	a0,80(s4)
    80202024:	fffff097          	auipc	ra,0xfffff
    80202028:	198080e7          	jalr	408(ra) # 802011bc <uvmcopy>
    8020202c:	04054e63          	bltz	a0,80202088 <clone+0x9c>
  np->sz = p->sz;
    80202030:	048a3783          	ld	a5,72(s4)
    80202034:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    80202038:	060a3683          	ld	a3,96(s4)
    8020203c:	87b6                	mv	a5,a3
    8020203e:	0609b703          	ld	a4,96(s3)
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
    8020206a:	0609b783          	ld	a5,96(s3)
    8020206e:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    80202072:	c481                	beqz	s1,8020207a <clone+0x8e>
    np->trapframe->sp = stack;
    80202074:	0609b783          	ld	a5,96(s3)
    80202078:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    8020207a:	0d8a0493          	addi	s1,s4,216
    8020207e:	0d898913          	addi	s2,s3,216
    80202082:	158a0a93          	addi	s5,s4,344
    80202086:	a00d                	j	802020a8 <clone+0xbc>
    freeproc(np);
    80202088:	854e                	mv	a0,s3
    8020208a:	00000097          	auipc	ra,0x0
    8020208e:	d16080e7          	jalr	-746(ra) # 80201da0 <freeproc>
    release(&np->lock);
    80202092:	854e                	mv	a0,s3
    80202094:	ffffe097          	auipc	ra,0xffffe
    80202098:	686080e7          	jalr	1670(ra) # 8020071a <release>
    return -1;
    8020209c:	54fd                	li	s1,-1
    8020209e:	a86d                	j	80202158 <clone+0x16c>
  for(int i = 0; i < NOFILE; i++)
    802020a0:	04a1                	addi	s1,s1,8
    802020a2:	0921                	addi	s2,s2,8
    802020a4:	01548b63          	beq	s1,s5,802020ba <clone+0xce>
    if(p->ofile[i])
    802020a8:	6088                	ld	a0,0(s1)
    802020aa:	d97d                	beqz	a0,802020a0 <clone+0xb4>
      np->ofile[i] = filedup(p->ofile[i]);
    802020ac:	00002097          	auipc	ra,0x2
    802020b0:	27a080e7          	jalr	634(ra) # 80204326 <filedup>
    802020b4:	00a93023          	sd	a0,0(s2)
    802020b8:	b7e5                	j	802020a0 <clone+0xb4>
  np->cwd = edup(p->cwd);
    802020ba:	158a3503          	ld	a0,344(s4)
    802020be:	00005097          	auipc	ra,0x5
    802020c2:	312080e7          	jalr	786(ra) # 802073d0 <edup>
    802020c6:	14a9bc23          	sd	a0,344(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    802020ca:	4641                	li	a2,16
    802020cc:	160a0593          	addi	a1,s4,352
    802020d0:	16098513          	addi	a0,s3,352
    802020d4:	ffffe097          	auipc	ra,0xffffe
    802020d8:	7e0080e7          	jalr	2016(ra) # 802008b4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    802020dc:	178a0913          	addi	s2,s4,376
    802020e0:	17898493          	addi	s1,s3,376
    802020e4:	47898a93          	addi	s5,s3,1144
    802020e8:	a039                	j	802020f6 <clone+0x10a>
    802020ea:	03090913          	addi	s2,s2,48
    802020ee:	03048493          	addi	s1,s1,48
    802020f2:	03548d63          	beq	s1,s5,8020212c <clone+0x140>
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
    80202126:	204080e7          	jalr	516(ra) # 80204326 <filedup>
    8020212a:	b7c1                	j	802020ea <clone+0xfe>
  pid = np->pid;
    8020212c:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    80202130:	854e                	mv	a0,s3
    80202132:	ffffe097          	auipc	ra,0xffffe
    80202136:	5e8080e7          	jalr	1512(ra) # 8020071a <release>
  np->parent = p;
    8020213a:	0349b023          	sd	s4,32(s3)
  acquire(&np->lock);
    8020213e:	854e                	mv	a0,s3
    80202140:	ffffe097          	auipc	ra,0xffffe
    80202144:	586080e7          	jalr	1414(ra) # 802006c6 <acquire>
  np->state = RUNNABLE;
    80202148:	4789                	li	a5,2
    8020214a:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    8020214e:	854e                	mv	a0,s3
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
    80202192:	00023997          	auipc	s3,0x23
    80202196:	f5e98993          	addi	s3,s3,-162 # 802250f0 <bcache>
    8020219a:	a029                	j	802021a4 <reparent+0x34>
    8020219c:	47848493          	addi	s1,s1,1144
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
    80202222:	aaabbb83          	ld	s7,-1366(s7) # 8020ecc8 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202226:	a8a5                	j	8020229e <scheduler+0xc8>
      release(&p->lock);
    80202228:	8526                	mv	a0,s1
    8020222a:	ffffe097          	auipc	ra,0xffffe
    8020222e:	4f0080e7          	jalr	1264(ra) # 8020071a <release>
    for(p = proc; p < &proc[NPROC]; p++){
    80202232:	47848493          	addi	s1,s1,1144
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
    802022b6:	00023917          	auipc	s2,0x23
    802022ba:	e3a90913          	addi	s2,s2,-454 # 802250f0 <bcache>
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
    802023be:	15850913          	addi	s2,a0,344
    802023c2:	02a79363          	bne	a5,a0,802023e8 <exit+0x52>
    panic("init exiting");
    802023c6:	00008517          	auipc	a0,0x8
    802023ca:	2ca50513          	addi	a0,a0,714 # 8020a690 <digits+0x310>
    802023ce:	ffffe097          	auipc	ra,0xffffe
    802023d2:	d76080e7          	jalr	-650(ra) # 80200144 <panic>
      fileclose(f);
    802023d6:	00002097          	auipc	ra,0x2
    802023da:	fa2080e7          	jalr	-94(ra) # 80204378 <fileclose>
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
    802023ee:	1589b503          	ld	a0,344(s3)
    802023f2:	00005097          	auipc	ra,0x5
    802023f6:	2c0080e7          	jalr	704(ra) # 802076b2 <eput>
  p->cwd = 0;
    802023fa:	1409bc23          	sd	zero,344(s3)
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
    8020258a:	00023997          	auipc	s3,0x23
    8020258e:	b6698993          	addi	s3,s3,-1178 # 802250f0 <bcache>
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
    802025f2:	47848493          	addi	s1,s1,1144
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
    80202678:	00023917          	auipc	s2,0x23
    8020267c:	a7890913          	addi	s2,s2,-1416 # 802250f0 <bcache>
    80202680:	a811                	j	80202694 <wakeup+0x3c>
    release(&p->lock);
    80202682:	8526                	mv	a0,s1
    80202684:	ffffe097          	auipc	ra,0xffffe
    80202688:	096080e7          	jalr	150(ra) # 8020071a <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    8020268c:	47848493          	addi	s1,s1,1144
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
    802026da:	00023997          	auipc	s3,0x23
    802026de:	a1698993          	addi	s3,s3,-1514 # 802250f0 <bcache>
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
    802026fc:	47848493          	addi	s1,s1,1144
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
    802027c6:	b1e48493          	addi	s1,s1,-1250 # 802172e0 <proc+0x160>
    802027ca:	00023917          	auipc	s2,0x23
    802027ce:	a8690913          	addi	s2,s2,-1402 # 80225250 <bcache+0x160>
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
    802027f0:	414b8b93          	addi	s7,s7,1044 # 8020cc00 <states.0>
    802027f4:	a01d                	j	8020281a <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    802027f6:	ee86b703          	ld	a4,-280(a3)
    802027fa:	ed86a583          	lw	a1,-296(a3)
    802027fe:	8556                	mv	a0,s5
    80202800:	ffffe097          	auipc	ra,0xffffe
    80202804:	98e080e7          	jalr	-1650(ra) # 8020018e <printf>
    printf("\n");
    80202808:	8552                	mv	a0,s4
    8020280a:	ffffe097          	auipc	ra,0xffffe
    8020280e:	984080e7          	jalr	-1660(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202812:	47848493          	addi	s1,s1,1144
    80202816:	03248263          	beq	s1,s2,8020283a <procdump+0x9e>
    if(p->state == UNUSED)
    8020281a:	86a6                	mv	a3,s1
    8020281c:	eb84a783          	lw	a5,-328(s1)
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
    80202860:	00023697          	auipc	a3,0x23
    80202864:	89068693          	addi	a3,a3,-1904 # 802250f0 <bcache>
    80202868:	a029                	j	80202872 <procnum+0x22>
    8020286a:	47878793          	addi	a5,a5,1144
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
    802028ba:	00023997          	auipc	s3,0x23
    802028be:	83698993          	addi	s3,s3,-1994 # 802250f0 <bcache>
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
    802028ee:	47848493          	addi	s1,s1,1144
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
    80202a2e:	26e7b783          	ld	a5,622(a5) # 8020ec98 <_GLOBAL_OFFSET_TABLE_+0x18>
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
    80202a52:	9b8080e7          	jalr	-1608(ra) # 80206406 <set_next_timeout>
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
    80202a7c:	2106b683          	ld	a3,528(a3) # 8020ec88 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202a80:	0000c717          	auipc	a4,0xc
    80202a84:	23873703          	ld	a4,568(a4) # 8020ecb8 <_GLOBAL_OFFSET_TABLE_+0x38>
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
    80202adc:	1b873703          	ld	a4,440(a4) # 8020ec90 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    80202b32:	322080e7          	jalr	802(ra) # 80207e50 <plic_claim>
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
    80202b78:	306080e7          	jalr	774(ra) # 80207e7a <plic_complete>
		return 1;
    80202b7c:	4505                	li	a0,1
    80202b7e:	bf71                	j	80202b1a <devintr+0x1e>
				consoleintr(c);
    80202b80:	00005097          	auipc	ra,0x5
    80202b84:	50e080e7          	jalr	1294(ra) # 8020808e <consoleintr>
    80202b88:	b7ed                	j	80202b72 <devintr+0x76>
			disk_intr();
    80202b8a:	00004097          	auipc	ra,0x4
    80202b8e:	93c080e7          	jalr	-1732(ra) # 802064c6 <disk_intr>
    80202b92:	b7c5                	j	80202b72 <devintr+0x76>
		timer_tick();
    80202b94:	00004097          	auipc	ra,0x4
    80202b98:	898080e7          	jalr	-1896(ra) # 8020642c <timer_tick>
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
    80202bc2:	0da7b783          	ld	a5,218(a5) # 8020ec98 <_GLOBAL_OFFSET_TABLE_+0x18>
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
    80202c6e:	17890793          	addi	a5,s2,376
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
    80202cae:	1907a783          	lw	a5,400(a5)
    80202cb2:	8b89                	andi	a5,a5,2
    80202cb4:	eb85                	bnez	a5,80202ce4 <usertrap+0x144>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202cb6:	86d2                	mv	a3,s4
    80202cb8:	16090613          	addi	a2,s2,352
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
    80202cdc:	1907a783          	lw	a5,400(a5)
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
    80202d0c:	1987b783          	ld	a5,408(a5) # fffffffffffff198 <ebss_clear+0xffffffff7fdcc198>
    80202d10:	cfb9                	beqz	a5,80202d6e <usertrap+0x1ce>
              elock(v->vm_file->ep); // 必须加锁
    80202d12:	6f88                	ld	a0,24(a5)
    80202d14:	00005097          	auipc	ra,0x5
    80202d18:	91a080e7          	jalr	-1766(ra) # 8020762e <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80202d1c:	00149b13          	slli	s6,s1,0x1
    80202d20:	9b26                	add	s6,s6,s1
    80202d22:	0b12                	slli	s6,s6,0x4
    80202d24:	9b4a                	add	s6,s6,s2
    80202d26:	1a0b3783          	ld	a5,416(s6)
    80202d2a:	97d2                	add	a5,a5,s4
    80202d2c:	180b3683          	ld	a3,384(s6)
              v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    80202d30:	198b3703          	ld	a4,408(s6)
    80202d34:	6f18                	ld	a4,24(a4)
    80202d36:	10472603          	lw	a2,260(a4)
    80202d3a:	10c72623          	sw	a2,268(a4)
              v->vm_file->ep->clus_cnt = 0;
    80202d3e:	198b3703          	ld	a4,408(s6)
    80202d42:	6f18                	ld	a4,24(a4)
    80202d44:	10072823          	sw	zero,272(a4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80202d48:	198b3503          	ld	a0,408(s6)
    80202d4c:	6705                	lui	a4,0x1
    80202d4e:	40d786bb          	subw	a3,a5,a3
    80202d52:	8656                	mv	a2,s5
    80202d54:	4581                	li	a1,0
    80202d56:	6d08                	ld	a0,24(a0)
    80202d58:	00004097          	auipc	ra,0x4
    80202d5c:	fd2080e7          	jalr	-46(ra) # 80206d2a <eread>
              eunlock(v->vm_file->ep);
    80202d60:	198b3783          	ld	a5,408(s6)
    80202d64:	6f88                	ld	a0,24(a5)
    80202d66:	00005097          	auipc	ra,0x5
    80202d6a:	8fe080e7          	jalr	-1794(ra) # 80207664 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202d6e:	00149793          	slli	a5,s1,0x1
    80202d72:	97a6                	add	a5,a5,s1
    80202d74:	0792                	slli	a5,a5,0x4
    80202d76:	97ca                	add	a5,a5,s2
    80202d78:	1907a783          	lw	a5,400(a5)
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
    80202dc4:	1907a783          	lw	a5,400(a5)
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
    80202e18:	16090693          	addi	a3,s2,352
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
    80202e76:	16090613          	addi	a2,s2,352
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
    80202f34:	16050613          	addi	a2,a0,352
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
    802033f8:	83478793          	addi	a5,a5,-1996 # 8020cc28 <syscalls>
    802033fc:	97ba                	add	a5,a5,a4
    802033fe:	639c                	ld	a5,0(a5)
    80203400:	c3a1                	beqz	a5,80203440 <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    80203402:	9782                	jalr	a5
    80203404:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    80203408:	47fd                	li	a5,31
    8020340a:	0537ca63          	blt	a5,s3,8020345e <syscall+0x9c>
    8020340e:	1704a783          	lw	a5,368(s1)
    80203412:	4137d7bb          	sraw	a5,a5,s3
    80203416:	8b85                	andi	a5,a5,1
    80203418:	c3b9                	beqz	a5,8020345e <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    8020341a:	70b8                	ld	a4,96(s1)
    8020341c:	098e                	slli	s3,s3,0x3
    8020341e:	0000b797          	auipc	a5,0xb
    80203422:	82a78793          	addi	a5,a5,-2006 # 8020dc48 <sysnames>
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
    80203442:	16048613          	addi	a2,s1,352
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
    80203562:	4dc080e7          	jalr	1244(ra) # 80204a3a <exec>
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
    80203720:	59453503          	ld	a0,1428(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203724:	ffffd097          	auipc	ra,0xffffd
    80203728:	fa2080e7          	jalr	-94(ra) # 802006c6 <acquire>
  ticks0 = ticks;
    8020372c:	0000b797          	auipc	a5,0xb
    80203730:	5947b783          	ld	a5,1428(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80203742:	5729b983          	ld	s3,1394(s3) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203746:	0000b497          	auipc	s1,0xb
    8020374a:	57a4b483          	ld	s1,1402(s1) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80203778:	53c53503          	ld	a0,1340(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    8020379a:	51a53503          	ld	a0,1306(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    802037ea:	4ca53503          	ld	a0,1226(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037ee:	ffffd097          	auipc	ra,0xffffd
    802037f2:	ed8080e7          	jalr	-296(ra) # 802006c6 <acquire>
  xticks = ticks;
    802037f6:	0000b797          	auipc	a5,0xb
    802037fa:	4ca7b783          	ld	a5,1226(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
    802037fe:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203800:	0000b517          	auipc	a0,0xb
    80203804:	4b053503          	ld	a0,1200(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203848:	16f52823          	sw	a5,368(a0)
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
    80203878:	44c7b783          	ld	a5,1100(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    802038ac:	4187b783          	ld	a5,1048(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80203a5a:	25a53503          	ld	a0,602(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a5e:	ffffd097          	auipc	ra,0xffffd
    80203a62:	c68080e7          	jalr	-920(ra) # 802006c6 <acquire>
  uint t = ticks;
    80203a66:	0000b797          	auipc	a5,0xb
    80203a6a:	25a7b783          	ld	a5,602(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203a6e:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203a70:	0000b517          	auipc	a0,0xb
    80203a74:	24053503          	ld	a0,576(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203b28:	18c53503          	ld	a0,396(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b2c:	ffffd097          	auipc	ra,0xffffd
    80203b30:	b9a080e7          	jalr	-1126(ra) # 802006c6 <acquire>
  uint ticks0 = ticks;
    80203b34:	0000b797          	auipc	a5,0xb
    80203b38:	18c7b783          	ld	a5,396(a5) # 8020ecc0 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203b3c:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    80203b40:	02090a63          	beqz	s2,80203b74 <sys_nanosleep+0xae>
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203b44:	0000ba17          	auipc	s4,0xb
    80203b48:	16ca3a03          	ld	s4,364(s4) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203b78:	13c53503          	ld	a0,316(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203b9c:	11853503          	ld	a0,280(a0) # 8020ecb0 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203bd4:	10054f63          	bltz	a0,80203cf2 <sys_mmap+0x146>
    80203bd8:	fc040593          	addi	a1,s0,-64
    80203bdc:	4505                	li	a0,1
    80203bde:	fffff097          	auipc	ra,0xfffff
    80203be2:	792080e7          	jalr	1938(ra) # 80203370 <argaddr>
    80203be6:	10054663          	bltz	a0,80203cf2 <sys_mmap+0x146>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203bea:	fbc40593          	addi	a1,s0,-68
    80203bee:	4509                	li	a0,2
    80203bf0:	fffff097          	auipc	ra,0xfffff
    80203bf4:	71e080e7          	jalr	1822(ra) # 8020330e <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203bf8:	0e054d63          	bltz	a0,80203cf2 <sys_mmap+0x146>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203bfc:	fb840593          	addi	a1,s0,-72
    80203c00:	450d                	li	a0,3
    80203c02:	fffff097          	auipc	ra,0xfffff
    80203c06:	70c080e7          	jalr	1804(ra) # 8020330e <argint>
    80203c0a:	0e054463          	bltz	a0,80203cf2 <sys_mmap+0x146>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c0e:	fb440593          	addi	a1,s0,-76
    80203c12:	4511                	li	a0,4
    80203c14:	fffff097          	auipc	ra,0xfffff
    80203c18:	6fa080e7          	jalr	1786(ra) # 8020330e <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203c1c:	0c054b63          	bltz	a0,80203cf2 <sys_mmap+0x146>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c20:	fb040593          	addi	a1,s0,-80
    80203c24:	4515                	li	a0,5
    80203c26:	fffff097          	auipc	ra,0xfffff
    80203c2a:	6e8080e7          	jalr	1768(ra) # 8020330e <argint>
    80203c2e:	0c054a63          	bltz	a0,80203d02 <sys_mmap+0x156>

  if (len == 0 || offset % PGSIZE != 0)
    80203c32:	fc043583          	ld	a1,-64(s0)
    80203c36:	cdd5                	beqz	a1,80203cf2 <sys_mmap+0x146>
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
    80203c4c:	0a091363          	bnez	s2,80203cf2 <sys_mmap+0x146>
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
    80203c5e:	17898793          	addi	a5,s3,376
    80203c62:	46c1                	li	a3,16
    if (!p->vmas[i].valid) {
    80203c64:	4398                	lw	a4,0(a5)
    80203c66:	cb01                	beqz	a4,80203c76 <sys_mmap+0xca>
  for (int i = 0; i < NVMA; i++) {
    80203c68:	2905                	addiw	s2,s2,1
    80203c6a:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdcc030>
    80203c6e:	fed91be3          	bne	s2,a3,80203c64 <sys_mmap+0xb8>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203c72:	54fd                	li	s1,-1
    80203c74:	a8bd                	j	80203cf2 <sys_mmap+0x146>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203c76:	854e                	mv	a0,s3
    80203c78:	ffffe097          	auipc	ra,0xffffe
    80203c7c:	d0e080e7          	jalr	-754(ra) # 80201986 <mmap_find_addr>
    80203c80:	84aa                	mv	s1,a0
  if (va == 0)
    80203c82:	c151                	beqz	a0,80203d06 <sys_mmap+0x15a>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203c84:	fb842703          	lw	a4,-72(s0)
    80203c88:	02077793          	andi	a5,a4,32
    80203c8c:	e3d9                	bnez	a5,80203d12 <sys_mmap+0x166>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203c8e:	fb442783          	lw	a5,-76(s0)
    80203c92:	0007861b          	sext.w	a2,a5
    80203c96:	46bd                	li	a3,15
    80203c98:	06c6e963          	bltu	a3,a2,80203d0a <sys_mmap+0x15e>
    80203c9c:	07e9                	addi	a5,a5,26
    80203c9e:	078e                	slli	a5,a5,0x3
    80203ca0:	97ce                	add	a5,a5,s3
    80203ca2:	6788                	ld	a0,8(a5)
    80203ca4:	c52d                	beqz	a0,80203d0e <sys_mmap+0x162>
      return -1;
  }

  v->start = va;
    80203ca6:	00191793          	slli	a5,s2,0x1
    80203caa:	97ca                	add	a5,a5,s2
    80203cac:	0792                	slli	a5,a5,0x4
    80203cae:	97ce                	add	a5,a5,s3
    80203cb0:	1897b023          	sd	s1,384(a5)
  v->end   = va + len;
    80203cb4:	fc043683          	ld	a3,-64(s0)
    80203cb8:	96a6                	add	a3,a3,s1
    80203cba:	18d7b423          	sd	a3,392(a5)
  v->prot  = prot;
    80203cbe:	fbc42683          	lw	a3,-68(s0)
    80203cc2:	18d7a823          	sw	a3,400(a5)
  v->flags = flags;
    80203cc6:	18e7aa23          	sw	a4,404(a5)
  v->offset = offset;
    80203cca:	fb042703          	lw	a4,-80(s0)
    80203cce:	1ae7b023          	sd	a4,416(a5)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203cd2:	00000097          	auipc	ra,0x0
    80203cd6:	654080e7          	jalr	1620(ra) # 80204326 <filedup>
    80203cda:	00191793          	slli	a5,s2,0x1
    80203cde:	01278733          	add	a4,a5,s2
    80203ce2:	0712                	slli	a4,a4,0x4
    80203ce4:	974e                	add	a4,a4,s3
    80203ce6:	18a73c23          	sd	a0,408(a4)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203cea:	87ba                	mv	a5,a4
    80203cec:	4705                	li	a4,1
    80203cee:	16e7ac23          	sw	a4,376(a5)

  return va;                   // 返回映射的起始地址
}
    80203cf2:	8526                	mv	a0,s1
    80203cf4:	60a6                	ld	ra,72(sp)
    80203cf6:	6406                	ld	s0,64(sp)
    80203cf8:	74e2                	ld	s1,56(sp)
    80203cfa:	7942                	ld	s2,48(sp)
    80203cfc:	79a2                	ld	s3,40(sp)
    80203cfe:	6161                	addi	sp,sp,80
    80203d00:	8082                	ret
    return -1;
    80203d02:	54fd                	li	s1,-1
    80203d04:	b7fd                	j	80203cf2 <sys_mmap+0x146>
    return -1;
    80203d06:	54fd                	li	s1,-1
    80203d08:	b7ed                	j	80203cf2 <sys_mmap+0x146>
      return -1;
    80203d0a:	54fd                	li	s1,-1
    80203d0c:	b7dd                	j	80203cf2 <sys_mmap+0x146>
    80203d0e:	54fd                	li	s1,-1
    80203d10:	b7cd                	j	80203cf2 <sys_mmap+0x146>
  v->start = va;
    80203d12:	00191793          	slli	a5,s2,0x1
    80203d16:	97ca                	add	a5,a5,s2
    80203d18:	0792                	slli	a5,a5,0x4
    80203d1a:	97ce                	add	a5,a5,s3
    80203d1c:	18a7b023          	sd	a0,384(a5)
  v->end   = va + len;
    80203d20:	fc043683          	ld	a3,-64(s0)
    80203d24:	96aa                	add	a3,a3,a0
    80203d26:	18d7b423          	sd	a3,392(a5)
  v->prot  = prot;
    80203d2a:	fbc42683          	lw	a3,-68(s0)
    80203d2e:	18d7a823          	sw	a3,400(a5)
  v->flags = flags;
    80203d32:	18e7aa23          	sw	a4,404(a5)
  v->offset = offset;
    80203d36:	fb042703          	lw	a4,-80(s0)
    80203d3a:	1ae7b023          	sd	a4,416(a5)
    80203d3e:	4501                	li	a0,0
    80203d40:	bf69                	j	80203cda <sys_mmap+0x12e>

0000000080203d42 <sys_munmap>:

uint64
sys_munmap(void)
{
    80203d42:	7139                	addi	sp,sp,-64
    80203d44:	fc06                	sd	ra,56(sp)
    80203d46:	f822                	sd	s0,48(sp)
    80203d48:	f426                	sd	s1,40(sp)
    80203d4a:	f04a                	sd	s2,32(sp)
    80203d4c:	ec4e                	sd	s3,24(sp)
    80203d4e:	e852                	sd	s4,16(sp)
    80203d50:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203d52:	ffffe097          	auipc	ra,0xffffe
    80203d56:	e7c080e7          	jalr	-388(ra) # 80201bce <myproc>
    80203d5a:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203d5c:	fc840593          	addi	a1,s0,-56
    80203d60:	4501                	li	a0,0
    80203d62:	fffff097          	auipc	ra,0xfffff
    80203d66:	60e080e7          	jalr	1550(ra) # 80203370 <argaddr>
    return -1;
    80203d6a:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203d6c:	0c054963          	bltz	a0,80203e3e <sys_munmap+0xfc>
    80203d70:	fc440593          	addi	a1,s0,-60
    80203d74:	4505                	li	a0,1
    80203d76:	fffff097          	auipc	ra,0xfffff
    80203d7a:	598080e7          	jalr	1432(ra) # 8020330e <argint>
    80203d7e:	0c054963          	bltz	a0,80203e50 <sys_munmap+0x10e>

  if (addr % PGSIZE != 0)
    80203d82:	fc843503          	ld	a0,-56(s0)
    80203d86:	03451793          	slli	a5,a0,0x34
    80203d8a:	0347d993          	srli	s3,a5,0x34
    80203d8e:	e3f9                	bnez	a5,80203e54 <sys_munmap+0x112>
    return -1;
  len = PGROUNDUP(len);
    80203d90:	fc442783          	lw	a5,-60(s0)
    80203d94:	6685                	lui	a3,0x1
    80203d96:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203d98:	9ebd                	addw	a3,a3,a5
    80203d9a:	77fd                	lui	a5,0xfffff
    80203d9c:	8efd                	and	a3,a3,a5
    80203d9e:	2681                	sext.w	a3,a3
    80203da0:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203da4:	cec9                	beqz	a3,80203e3e <sys_munmap+0xfc>
    80203da6:	17890793          	addi	a5,s2,376
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203daa:	4481                	li	s1,0
    80203dac:	45c1                	li	a1,16
    80203dae:	a031                	j	80203dba <sys_munmap+0x78>
    80203db0:	2485                	addiw	s1,s1,1
    80203db2:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdcc030>
    80203db6:	08b48363          	beq	s1,a1,80203e3c <sys_munmap+0xfa>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203dba:	4398                	lw	a4,0(a5)
    80203dbc:	db75                	beqz	a4,80203db0 <sys_munmap+0x6e>
    80203dbe:	6798                	ld	a4,8(a5)
    80203dc0:	fee518e3          	bne	a0,a4,80203db0 <sys_munmap+0x6e>
    80203dc4:	6b90                	ld	a2,16(a5)
    80203dc6:	40e60733          	sub	a4,a2,a4
    80203dca:	fed713e3          	bne	a4,a3,80203db0 <sys_munmap+0x6e>
    struct vma *v = &p->vmas[i];
    80203dce:	00149a13          	slli	s4,s1,0x1
    80203dd2:	009a05b3          	add	a1,s4,s1
    80203dd6:	0592                	slli	a1,a1,0x4
    80203dd8:	17858593          	addi	a1,a1,376
      vma_writeback(p, v);    // 写回共享映射
    80203ddc:	95ca                	add	a1,a1,s2
    80203dde:	854a                	mv	a0,s2
    80203de0:	ffffe097          	auipc	ra,0xffffe
    80203de4:	a72080e7          	jalr	-1422(ra) # 80201852 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203de8:	9a26                	add	s4,s4,s1
    80203dea:	0a12                	slli	s4,s4,0x4
    80203dec:	9a4a                	add	s4,s4,s2
    80203dee:	194a2683          	lw	a3,404(s4)
    80203df2:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203df6:	fc442783          	lw	a5,-60(s0)
    80203dfa:	41f7d61b          	sraiw	a2,a5,0x1f
    80203dfe:	0146561b          	srliw	a2,a2,0x14
    80203e02:	9e3d                	addw	a2,a2,a5
    80203e04:	8a85                	andi	a3,a3,1
    80203e06:	40c6561b          	sraiw	a2,a2,0xc
    80203e0a:	fc843583          	ld	a1,-56(s0)
    80203e0e:	05093503          	ld	a0,80(s2)
    80203e12:	ffffd097          	auipc	ra,0xffffd
    80203e16:	010080e7          	jalr	16(ra) # 80200e22 <vmunmap>

      if (v->vm_file) {
    80203e1a:	198a3503          	ld	a0,408(s4)
    80203e1e:	c519                	beqz	a0,80203e2c <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203e20:	00000097          	auipc	ra,0x0
    80203e24:	558080e7          	jalr	1368(ra) # 80204378 <fileclose>
        v->vm_file = 0;
    80203e28:	180a3c23          	sd	zero,408(s4)
      }
      v->valid = 0;
    80203e2c:	00149793          	slli	a5,s1,0x1
    80203e30:	97a6                	add	a5,a5,s1
    80203e32:	0792                	slli	a5,a5,0x4
    80203e34:	993e                	add	s2,s2,a5
    80203e36:	16092c23          	sw	zero,376(s2)
      return 0;
    80203e3a:	a011                	j	80203e3e <sys_munmap+0xfc>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203e3c:	59fd                	li	s3,-1
}
    80203e3e:	854e                	mv	a0,s3
    80203e40:	70e2                	ld	ra,56(sp)
    80203e42:	7442                	ld	s0,48(sp)
    80203e44:	74a2                	ld	s1,40(sp)
    80203e46:	7902                	ld	s2,32(sp)
    80203e48:	69e2                	ld	s3,24(sp)
    80203e4a:	6a42                	ld	s4,16(sp)
    80203e4c:	6121                	addi	sp,sp,64
    80203e4e:	8082                	ret
    return -1;
    80203e50:	59fd                	li	s3,-1
    80203e52:	b7f5                	j	80203e3e <sys_munmap+0xfc>
    return -1;
    80203e54:	59fd                	li	s3,-1
    80203e56:	b7e5                	j	80203e3e <sys_munmap+0xfc>

0000000080203e58 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203e58:	7139                	addi	sp,sp,-64
    80203e5a:	fc06                	sd	ra,56(sp)
    80203e5c:	f822                	sd	s0,48(sp)
    80203e5e:	f426                	sd	s1,40(sp)
    80203e60:	f04a                	sd	s2,32(sp)
    80203e62:	ec4e                	sd	s3,24(sp)
    80203e64:	e852                	sd	s4,16(sp)
    80203e66:	e456                	sd	s5,8(sp)
    80203e68:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203e6a:	00007597          	auipc	a1,0x7
    80203e6e:	f0e58593          	addi	a1,a1,-242 # 8020ad78 <digits+0x9f8>
    80203e72:	00021517          	auipc	a0,0x21
    80203e76:	27e50513          	addi	a0,a0,638 # 802250f0 <bcache>
    80203e7a:	ffffd097          	auipc	ra,0xffffd
    80203e7e:	808080e7          	jalr	-2040(ra) # 80200682 <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203e82:	00025797          	auipc	a5,0x25
    80203e86:	26e78793          	addi	a5,a5,622 # 802290f0 <bcache+0x4000>
    80203e8a:	00026717          	auipc	a4,0x26
    80203e8e:	8ce70713          	addi	a4,a4,-1842 # 80229758 <bcache+0x4668>
    80203e92:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203e96:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203e9a:	00021497          	auipc	s1,0x21
    80203e9e:	26e48493          	addi	s1,s1,622 # 80225108 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203ea2:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203ea4:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203ea6:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203ea8:	00007a97          	auipc	s5,0x7
    80203eac:	ed8a8a93          	addi	s5,s5,-296 # 8020ad80 <digits+0xa00>
    b->refcnt = 0;
    80203eb0:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203eb4:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203eb8:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203ebc:	6b893783          	ld	a5,1720(s2)
    80203ec0:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203ec2:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203ec6:	85d6                	mv	a1,s5
    80203ec8:	01048513          	addi	a0,s1,16
    80203ecc:	00000097          	auipc	ra,0x0
    80203ed0:	26e080e7          	jalr	622(ra) # 8020413a <initsleeplock>
    bcache.head.next->prev = b;
    80203ed4:	6b893783          	ld	a5,1720(s2)
    80203ed8:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203eda:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203ede:	25848493          	addi	s1,s1,600
    80203ee2:	fd3497e3          	bne	s1,s3,80203eb0 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203ee6:	70e2                	ld	ra,56(sp)
    80203ee8:	7442                	ld	s0,48(sp)
    80203eea:	74a2                	ld	s1,40(sp)
    80203eec:	7902                	ld	s2,32(sp)
    80203eee:	69e2                	ld	s3,24(sp)
    80203ef0:	6a42                	ld	s4,16(sp)
    80203ef2:	6aa2                	ld	s5,8(sp)
    80203ef4:	6121                	addi	sp,sp,64
    80203ef6:	8082                	ret

0000000080203ef8 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203ef8:	7179                	addi	sp,sp,-48
    80203efa:	f406                	sd	ra,40(sp)
    80203efc:	f022                	sd	s0,32(sp)
    80203efe:	ec26                	sd	s1,24(sp)
    80203f00:	e84a                	sd	s2,16(sp)
    80203f02:	e44e                	sd	s3,8(sp)
    80203f04:	1800                	addi	s0,sp,48
    80203f06:	892a                	mv	s2,a0
    80203f08:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203f0a:	00021517          	auipc	a0,0x21
    80203f0e:	1e650513          	addi	a0,a0,486 # 802250f0 <bcache>
    80203f12:	ffffc097          	auipc	ra,0xffffc
    80203f16:	7b4080e7          	jalr	1972(ra) # 802006c6 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203f1a:	00026497          	auipc	s1,0x26
    80203f1e:	88e4b483          	ld	s1,-1906(s1) # 802297a8 <bcache+0x46b8>
    80203f22:	00026797          	auipc	a5,0x26
    80203f26:	83678793          	addi	a5,a5,-1994 # 80229758 <bcache+0x4668>
    80203f2a:	02f48f63          	beq	s1,a5,80203f68 <bread+0x70>
    80203f2e:	873e                	mv	a4,a5
    80203f30:	a021                	j	80203f38 <bread+0x40>
    80203f32:	68a4                	ld	s1,80(s1)
    80203f34:	02e48a63          	beq	s1,a4,80203f68 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80203f38:	449c                	lw	a5,8(s1)
    80203f3a:	ff279ce3          	bne	a5,s2,80203f32 <bread+0x3a>
    80203f3e:	44dc                	lw	a5,12(s1)
    80203f40:	ff3799e3          	bne	a5,s3,80203f32 <bread+0x3a>
      b->refcnt++;
    80203f44:	40bc                	lw	a5,64(s1)
    80203f46:	2785                	addiw	a5,a5,1
    80203f48:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203f4a:	00021517          	auipc	a0,0x21
    80203f4e:	1a650513          	addi	a0,a0,422 # 802250f0 <bcache>
    80203f52:	ffffc097          	auipc	ra,0xffffc
    80203f56:	7c8080e7          	jalr	1992(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203f5a:	01048513          	addi	a0,s1,16
    80203f5e:	00000097          	auipc	ra,0x0
    80203f62:	216080e7          	jalr	534(ra) # 80204174 <acquiresleep>
      return b;
    80203f66:	a8b9                	j	80203fc4 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203f68:	00026497          	auipc	s1,0x26
    80203f6c:	8384b483          	ld	s1,-1992(s1) # 802297a0 <bcache+0x46b0>
    80203f70:	00025797          	auipc	a5,0x25
    80203f74:	7e878793          	addi	a5,a5,2024 # 80229758 <bcache+0x4668>
    80203f78:	00f48863          	beq	s1,a5,80203f88 <bread+0x90>
    80203f7c:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203f7e:	40bc                	lw	a5,64(s1)
    80203f80:	cf81                	beqz	a5,80203f98 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203f82:	64a4                	ld	s1,72(s1)
    80203f84:	fee49de3          	bne	s1,a4,80203f7e <bread+0x86>
  panic("bget: no buffers");
    80203f88:	00007517          	auipc	a0,0x7
    80203f8c:	e0050513          	addi	a0,a0,-512 # 8020ad88 <digits+0xa08>
    80203f90:	ffffc097          	auipc	ra,0xffffc
    80203f94:	1b4080e7          	jalr	436(ra) # 80200144 <panic>
      b->dev = dev;
    80203f98:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203f9c:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203fa0:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203fa4:	4785                	li	a5,1
    80203fa6:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203fa8:	00021517          	auipc	a0,0x21
    80203fac:	14850513          	addi	a0,a0,328 # 802250f0 <bcache>
    80203fb0:	ffffc097          	auipc	ra,0xffffc
    80203fb4:	76a080e7          	jalr	1898(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203fb8:	01048513          	addi	a0,s1,16
    80203fbc:	00000097          	auipc	ra,0x0
    80203fc0:	1b8080e7          	jalr	440(ra) # 80204174 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203fc4:	409c                	lw	a5,0(s1)
    80203fc6:	cb89                	beqz	a5,80203fd8 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203fc8:	8526                	mv	a0,s1
    80203fca:	70a2                	ld	ra,40(sp)
    80203fcc:	7402                	ld	s0,32(sp)
    80203fce:	64e2                	ld	s1,24(sp)
    80203fd0:	6942                	ld	s2,16(sp)
    80203fd2:	69a2                	ld	s3,8(sp)
    80203fd4:	6145                	addi	sp,sp,48
    80203fd6:	8082                	ret
    disk_read(b);
    80203fd8:	8526                	mv	a0,s1
    80203fda:	00002097          	auipc	ra,0x2
    80203fde:	4b8080e7          	jalr	1208(ra) # 80206492 <disk_read>
    b->valid = 1;
    80203fe2:	4785                	li	a5,1
    80203fe4:	c09c                	sw	a5,0(s1)
  return b;
    80203fe6:	b7cd                	j	80203fc8 <bread+0xd0>

0000000080203fe8 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80203fe8:	1101                	addi	sp,sp,-32
    80203fea:	ec06                	sd	ra,24(sp)
    80203fec:	e822                	sd	s0,16(sp)
    80203fee:	e426                	sd	s1,8(sp)
    80203ff0:	1000                	addi	s0,sp,32
    80203ff2:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203ff4:	0541                	addi	a0,a0,16
    80203ff6:	00000097          	auipc	ra,0x0
    80203ffa:	218080e7          	jalr	536(ra) # 8020420e <holdingsleep>
    80203ffe:	c919                	beqz	a0,80204014 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80204000:	8526                	mv	a0,s1
    80204002:	00002097          	auipc	ra,0x2
    80204006:	4aa080e7          	jalr	1194(ra) # 802064ac <disk_write>
}
    8020400a:	60e2                	ld	ra,24(sp)
    8020400c:	6442                	ld	s0,16(sp)
    8020400e:	64a2                	ld	s1,8(sp)
    80204010:	6105                	addi	sp,sp,32
    80204012:	8082                	ret
    panic("bwrite");
    80204014:	00007517          	auipc	a0,0x7
    80204018:	d8c50513          	addi	a0,a0,-628 # 8020ada0 <digits+0xa20>
    8020401c:	ffffc097          	auipc	ra,0xffffc
    80204020:	128080e7          	jalr	296(ra) # 80200144 <panic>

0000000080204024 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80204024:	1101                	addi	sp,sp,-32
    80204026:	ec06                	sd	ra,24(sp)
    80204028:	e822                	sd	s0,16(sp)
    8020402a:	e426                	sd	s1,8(sp)
    8020402c:	e04a                	sd	s2,0(sp)
    8020402e:	1000                	addi	s0,sp,32
    80204030:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80204032:	01050913          	addi	s2,a0,16
    80204036:	854a                	mv	a0,s2
    80204038:	00000097          	auipc	ra,0x0
    8020403c:	1d6080e7          	jalr	470(ra) # 8020420e <holdingsleep>
    80204040:	c92d                	beqz	a0,802040b2 <brelse+0x8e>
    panic("brelse");

  releasesleep(&b->lock);
    80204042:	854a                	mv	a0,s2
    80204044:	00000097          	auipc	ra,0x0
    80204048:	186080e7          	jalr	390(ra) # 802041ca <releasesleep>

  acquire(&bcache.lock);
    8020404c:	00021517          	auipc	a0,0x21
    80204050:	0a450513          	addi	a0,a0,164 # 802250f0 <bcache>
    80204054:	ffffc097          	auipc	ra,0xffffc
    80204058:	672080e7          	jalr	1650(ra) # 802006c6 <acquire>
  b->refcnt--;
    8020405c:	40bc                	lw	a5,64(s1)
    8020405e:	37fd                	addiw	a5,a5,-1
    80204060:	0007871b          	sext.w	a4,a5
    80204064:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80204066:	eb05                	bnez	a4,80204096 <brelse+0x72>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80204068:	68bc                	ld	a5,80(s1)
    8020406a:	64b8                	ld	a4,72(s1)
    8020406c:	e7b8                	sd	a4,72(a5)
    b->prev->next = b->next;
    8020406e:	64bc                	ld	a5,72(s1)
    80204070:	68b8                	ld	a4,80(s1)
    80204072:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80204074:	00025797          	auipc	a5,0x25
    80204078:	07c78793          	addi	a5,a5,124 # 802290f0 <bcache+0x4000>
    8020407c:	6b87b703          	ld	a4,1720(a5)
    80204080:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80204082:	00025717          	auipc	a4,0x25
    80204086:	6d670713          	addi	a4,a4,1750 # 80229758 <bcache+0x4668>
    8020408a:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8020408c:	6b87b703          	ld	a4,1720(a5)
    80204090:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80204092:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80204096:	00021517          	auipc	a0,0x21
    8020409a:	05a50513          	addi	a0,a0,90 # 802250f0 <bcache>
    8020409e:	ffffc097          	auipc	ra,0xffffc
    802040a2:	67c080e7          	jalr	1660(ra) # 8020071a <release>
}
    802040a6:	60e2                	ld	ra,24(sp)
    802040a8:	6442                	ld	s0,16(sp)
    802040aa:	64a2                	ld	s1,8(sp)
    802040ac:	6902                	ld	s2,0(sp)
    802040ae:	6105                	addi	sp,sp,32
    802040b0:	8082                	ret
    panic("brelse");
    802040b2:	00007517          	auipc	a0,0x7
    802040b6:	cf650513          	addi	a0,a0,-778 # 8020ada8 <digits+0xa28>
    802040ba:	ffffc097          	auipc	ra,0xffffc
    802040be:	08a080e7          	jalr	138(ra) # 80200144 <panic>

00000000802040c2 <bpin>:

void
bpin(struct buf *b) {
    802040c2:	1101                	addi	sp,sp,-32
    802040c4:	ec06                	sd	ra,24(sp)
    802040c6:	e822                	sd	s0,16(sp)
    802040c8:	e426                	sd	s1,8(sp)
    802040ca:	1000                	addi	s0,sp,32
    802040cc:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802040ce:	00021517          	auipc	a0,0x21
    802040d2:	02250513          	addi	a0,a0,34 # 802250f0 <bcache>
    802040d6:	ffffc097          	auipc	ra,0xffffc
    802040da:	5f0080e7          	jalr	1520(ra) # 802006c6 <acquire>
  b->refcnt++;
    802040de:	40bc                	lw	a5,64(s1)
    802040e0:	2785                	addiw	a5,a5,1
    802040e2:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802040e4:	00021517          	auipc	a0,0x21
    802040e8:	00c50513          	addi	a0,a0,12 # 802250f0 <bcache>
    802040ec:	ffffc097          	auipc	ra,0xffffc
    802040f0:	62e080e7          	jalr	1582(ra) # 8020071a <release>
}
    802040f4:	60e2                	ld	ra,24(sp)
    802040f6:	6442                	ld	s0,16(sp)
    802040f8:	64a2                	ld	s1,8(sp)
    802040fa:	6105                	addi	sp,sp,32
    802040fc:	8082                	ret

00000000802040fe <bunpin>:

void
bunpin(struct buf *b) {
    802040fe:	1101                	addi	sp,sp,-32
    80204100:	ec06                	sd	ra,24(sp)
    80204102:	e822                	sd	s0,16(sp)
    80204104:	e426                	sd	s1,8(sp)
    80204106:	1000                	addi	s0,sp,32
    80204108:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020410a:	00021517          	auipc	a0,0x21
    8020410e:	fe650513          	addi	a0,a0,-26 # 802250f0 <bcache>
    80204112:	ffffc097          	auipc	ra,0xffffc
    80204116:	5b4080e7          	jalr	1460(ra) # 802006c6 <acquire>
  b->refcnt--;
    8020411a:	40bc                	lw	a5,64(s1)
    8020411c:	37fd                	addiw	a5,a5,-1
    8020411e:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80204120:	00021517          	auipc	a0,0x21
    80204124:	fd050513          	addi	a0,a0,-48 # 802250f0 <bcache>
    80204128:	ffffc097          	auipc	ra,0xffffc
    8020412c:	5f2080e7          	jalr	1522(ra) # 8020071a <release>
}
    80204130:	60e2                	ld	ra,24(sp)
    80204132:	6442                	ld	s0,16(sp)
    80204134:	64a2                	ld	s1,8(sp)
    80204136:	6105                	addi	sp,sp,32
    80204138:	8082                	ret

000000008020413a <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    8020413a:	1101                	addi	sp,sp,-32
    8020413c:	ec06                	sd	ra,24(sp)
    8020413e:	e822                	sd	s0,16(sp)
    80204140:	e426                	sd	s1,8(sp)
    80204142:	e04a                	sd	s2,0(sp)
    80204144:	1000                	addi	s0,sp,32
    80204146:	84aa                	mv	s1,a0
    80204148:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    8020414a:	00007597          	auipc	a1,0x7
    8020414e:	c6658593          	addi	a1,a1,-922 # 8020adb0 <digits+0xa30>
    80204152:	0521                	addi	a0,a0,8
    80204154:	ffffc097          	auipc	ra,0xffffc
    80204158:	52e080e7          	jalr	1326(ra) # 80200682 <initlock>
  lk->name = name;
    8020415c:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80204160:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80204164:	0204a423          	sw	zero,40(s1)
}
    80204168:	60e2                	ld	ra,24(sp)
    8020416a:	6442                	ld	s0,16(sp)
    8020416c:	64a2                	ld	s1,8(sp)
    8020416e:	6902                	ld	s2,0(sp)
    80204170:	6105                	addi	sp,sp,32
    80204172:	8082                	ret

0000000080204174 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80204174:	1101                	addi	sp,sp,-32
    80204176:	ec06                	sd	ra,24(sp)
    80204178:	e822                	sd	s0,16(sp)
    8020417a:	e426                	sd	s1,8(sp)
    8020417c:	e04a                	sd	s2,0(sp)
    8020417e:	1000                	addi	s0,sp,32
    80204180:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80204182:	00850913          	addi	s2,a0,8
    80204186:	854a                	mv	a0,s2
    80204188:	ffffc097          	auipc	ra,0xffffc
    8020418c:	53e080e7          	jalr	1342(ra) # 802006c6 <acquire>
  while (lk->locked) {
    80204190:	409c                	lw	a5,0(s1)
    80204192:	cb89                	beqz	a5,802041a4 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80204194:	85ca                	mv	a1,s2
    80204196:	8526                	mv	a0,s1
    80204198:	ffffe097          	auipc	ra,0xffffe
    8020419c:	344080e7          	jalr	836(ra) # 802024dc <sleep>
  while (lk->locked) {
    802041a0:	409c                	lw	a5,0(s1)
    802041a2:	fbed                	bnez	a5,80204194 <acquiresleep+0x20>
  }
  lk->locked = 1;
    802041a4:	4785                	li	a5,1
    802041a6:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    802041a8:	ffffe097          	auipc	ra,0xffffe
    802041ac:	a26080e7          	jalr	-1498(ra) # 80201bce <myproc>
    802041b0:	5d1c                	lw	a5,56(a0)
    802041b2:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    802041b4:	854a                	mv	a0,s2
    802041b6:	ffffc097          	auipc	ra,0xffffc
    802041ba:	564080e7          	jalr	1380(ra) # 8020071a <release>
}
    802041be:	60e2                	ld	ra,24(sp)
    802041c0:	6442                	ld	s0,16(sp)
    802041c2:	64a2                	ld	s1,8(sp)
    802041c4:	6902                	ld	s2,0(sp)
    802041c6:	6105                	addi	sp,sp,32
    802041c8:	8082                	ret

00000000802041ca <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    802041ca:	1101                	addi	sp,sp,-32
    802041cc:	ec06                	sd	ra,24(sp)
    802041ce:	e822                	sd	s0,16(sp)
    802041d0:	e426                	sd	s1,8(sp)
    802041d2:	e04a                	sd	s2,0(sp)
    802041d4:	1000                	addi	s0,sp,32
    802041d6:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802041d8:	00850913          	addi	s2,a0,8
    802041dc:	854a                	mv	a0,s2
    802041de:	ffffc097          	auipc	ra,0xffffc
    802041e2:	4e8080e7          	jalr	1256(ra) # 802006c6 <acquire>
  lk->locked = 0;
    802041e6:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802041ea:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802041ee:	8526                	mv	a0,s1
    802041f0:	ffffe097          	auipc	ra,0xffffe
    802041f4:	468080e7          	jalr	1128(ra) # 80202658 <wakeup>
  release(&lk->lk);
    802041f8:	854a                	mv	a0,s2
    802041fa:	ffffc097          	auipc	ra,0xffffc
    802041fe:	520080e7          	jalr	1312(ra) # 8020071a <release>
}
    80204202:	60e2                	ld	ra,24(sp)
    80204204:	6442                	ld	s0,16(sp)
    80204206:	64a2                	ld	s1,8(sp)
    80204208:	6902                	ld	s2,0(sp)
    8020420a:	6105                	addi	sp,sp,32
    8020420c:	8082                	ret

000000008020420e <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    8020420e:	7179                	addi	sp,sp,-48
    80204210:	f406                	sd	ra,40(sp)
    80204212:	f022                	sd	s0,32(sp)
    80204214:	ec26                	sd	s1,24(sp)
    80204216:	e84a                	sd	s2,16(sp)
    80204218:	e44e                	sd	s3,8(sp)
    8020421a:	1800                	addi	s0,sp,48
    8020421c:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    8020421e:	00850913          	addi	s2,a0,8
    80204222:	854a                	mv	a0,s2
    80204224:	ffffc097          	auipc	ra,0xffffc
    80204228:	4a2080e7          	jalr	1186(ra) # 802006c6 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    8020422c:	409c                	lw	a5,0(s1)
    8020422e:	ef99                	bnez	a5,8020424c <holdingsleep+0x3e>
    80204230:	4481                	li	s1,0
  release(&lk->lk);
    80204232:	854a                	mv	a0,s2
    80204234:	ffffc097          	auipc	ra,0xffffc
    80204238:	4e6080e7          	jalr	1254(ra) # 8020071a <release>
  return r;
}
    8020423c:	8526                	mv	a0,s1
    8020423e:	70a2                	ld	ra,40(sp)
    80204240:	7402                	ld	s0,32(sp)
    80204242:	64e2                	ld	s1,24(sp)
    80204244:	6942                	ld	s2,16(sp)
    80204246:	69a2                	ld	s3,8(sp)
    80204248:	6145                	addi	sp,sp,48
    8020424a:	8082                	ret
  r = lk->locked && (lk->pid == myproc()->pid);
    8020424c:	0284a983          	lw	s3,40(s1)
    80204250:	ffffe097          	auipc	ra,0xffffe
    80204254:	97e080e7          	jalr	-1666(ra) # 80201bce <myproc>
    80204258:	5d04                	lw	s1,56(a0)
    8020425a:	413484b3          	sub	s1,s1,s3
    8020425e:	0014b493          	seqz	s1,s1
    80204262:	bfc1                	j	80204232 <holdingsleep+0x24>

0000000080204264 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80204264:	1101                	addi	sp,sp,-32
    80204266:	ec06                	sd	ra,24(sp)
    80204268:	e822                	sd	s0,16(sp)
    8020426a:	e426                	sd	s1,8(sp)
    8020426c:	e04a                	sd	s2,0(sp)
    8020426e:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80204270:	00007597          	auipc	a1,0x7
    80204274:	b5058593          	addi	a1,a1,-1200 # 8020adc0 <digits+0xa40>
    80204278:	00025517          	auipc	a0,0x25
    8020427c:	7d850513          	addi	a0,a0,2008 # 80229a50 <ftable>
    80204280:	ffffc097          	auipc	ra,0xffffc
    80204284:	402080e7          	jalr	1026(ra) # 80200682 <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204288:	00025497          	auipc	s1,0x25
    8020428c:	7e048493          	addi	s1,s1,2016 # 80229a68 <ftable+0x18>
    80204290:	00026917          	auipc	s2,0x26
    80204294:	77890913          	addi	s2,s2,1912 # 8022aa08 <tickslock>
    memset(f, 0, sizeof(struct file));
    80204298:	02800613          	li	a2,40
    8020429c:	4581                	li	a1,0
    8020429e:	8526                	mv	a0,s1
    802042a0:	ffffc097          	auipc	ra,0xffffc
    802042a4:	4c2080e7          	jalr	1218(ra) # 80200762 <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042a8:	02848493          	addi	s1,s1,40
    802042ac:	ff2496e3          	bne	s1,s2,80204298 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    802042b0:	60e2                	ld	ra,24(sp)
    802042b2:	6442                	ld	s0,16(sp)
    802042b4:	64a2                	ld	s1,8(sp)
    802042b6:	6902                	ld	s2,0(sp)
    802042b8:	6105                	addi	sp,sp,32
    802042ba:	8082                	ret

00000000802042bc <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    802042bc:	1101                	addi	sp,sp,-32
    802042be:	ec06                	sd	ra,24(sp)
    802042c0:	e822                	sd	s0,16(sp)
    802042c2:	e426                	sd	s1,8(sp)
    802042c4:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    802042c6:	00025517          	auipc	a0,0x25
    802042ca:	78a50513          	addi	a0,a0,1930 # 80229a50 <ftable>
    802042ce:	ffffc097          	auipc	ra,0xffffc
    802042d2:	3f8080e7          	jalr	1016(ra) # 802006c6 <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042d6:	00025497          	auipc	s1,0x25
    802042da:	79248493          	addi	s1,s1,1938 # 80229a68 <ftable+0x18>
    802042de:	00026717          	auipc	a4,0x26
    802042e2:	72a70713          	addi	a4,a4,1834 # 8022aa08 <tickslock>
    if(f->ref == 0){
    802042e6:	40dc                	lw	a5,4(s1)
    802042e8:	cf99                	beqz	a5,80204306 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042ea:	02848493          	addi	s1,s1,40
    802042ee:	fee49ce3          	bne	s1,a4,802042e6 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802042f2:	00025517          	auipc	a0,0x25
    802042f6:	75e50513          	addi	a0,a0,1886 # 80229a50 <ftable>
    802042fa:	ffffc097          	auipc	ra,0xffffc
    802042fe:	420080e7          	jalr	1056(ra) # 8020071a <release>
  return NULL;
    80204302:	4481                	li	s1,0
    80204304:	a819                	j	8020431a <filealloc+0x5e>
      f->ref = 1;
    80204306:	4785                	li	a5,1
    80204308:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    8020430a:	00025517          	auipc	a0,0x25
    8020430e:	74650513          	addi	a0,a0,1862 # 80229a50 <ftable>
    80204312:	ffffc097          	auipc	ra,0xffffc
    80204316:	408080e7          	jalr	1032(ra) # 8020071a <release>
}
    8020431a:	8526                	mv	a0,s1
    8020431c:	60e2                	ld	ra,24(sp)
    8020431e:	6442                	ld	s0,16(sp)
    80204320:	64a2                	ld	s1,8(sp)
    80204322:	6105                	addi	sp,sp,32
    80204324:	8082                	ret

0000000080204326 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80204326:	1101                	addi	sp,sp,-32
    80204328:	ec06                	sd	ra,24(sp)
    8020432a:	e822                	sd	s0,16(sp)
    8020432c:	e426                	sd	s1,8(sp)
    8020432e:	1000                	addi	s0,sp,32
    80204330:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80204332:	00025517          	auipc	a0,0x25
    80204336:	71e50513          	addi	a0,a0,1822 # 80229a50 <ftable>
    8020433a:	ffffc097          	auipc	ra,0xffffc
    8020433e:	38c080e7          	jalr	908(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    80204342:	40dc                	lw	a5,4(s1)
    80204344:	02f05263          	blez	a5,80204368 <filedup+0x42>
    panic("filedup");
  f->ref++;
    80204348:	2785                	addiw	a5,a5,1
    8020434a:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    8020434c:	00025517          	auipc	a0,0x25
    80204350:	70450513          	addi	a0,a0,1796 # 80229a50 <ftable>
    80204354:	ffffc097          	auipc	ra,0xffffc
    80204358:	3c6080e7          	jalr	966(ra) # 8020071a <release>
  return f;
}
    8020435c:	8526                	mv	a0,s1
    8020435e:	60e2                	ld	ra,24(sp)
    80204360:	6442                	ld	s0,16(sp)
    80204362:	64a2                	ld	s1,8(sp)
    80204364:	6105                	addi	sp,sp,32
    80204366:	8082                	ret
    panic("filedup");
    80204368:	00007517          	auipc	a0,0x7
    8020436c:	a6050513          	addi	a0,a0,-1440 # 8020adc8 <digits+0xa48>
    80204370:	ffffc097          	auipc	ra,0xffffc
    80204374:	dd4080e7          	jalr	-556(ra) # 80200144 <panic>

0000000080204378 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80204378:	7139                	addi	sp,sp,-64
    8020437a:	fc06                	sd	ra,56(sp)
    8020437c:	f822                	sd	s0,48(sp)
    8020437e:	f426                	sd	s1,40(sp)
    80204380:	f04a                	sd	s2,32(sp)
    80204382:	ec4e                	sd	s3,24(sp)
    80204384:	e852                	sd	s4,16(sp)
    80204386:	e456                	sd	s5,8(sp)
    80204388:	0080                	addi	s0,sp,64
    8020438a:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    8020438c:	00025517          	auipc	a0,0x25
    80204390:	6c450513          	addi	a0,a0,1732 # 80229a50 <ftable>
    80204394:	ffffc097          	auipc	ra,0xffffc
    80204398:	332080e7          	jalr	818(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    8020439c:	40dc                	lw	a5,4(s1)
    8020439e:	04f05863          	blez	a5,802043ee <fileclose+0x76>
    panic("fileclose");
  if(--f->ref > 0){
    802043a2:	37fd                	addiw	a5,a5,-1
    802043a4:	0007871b          	sext.w	a4,a5
    802043a8:	c0dc                	sw	a5,4(s1)
    802043aa:	04e04a63          	bgtz	a4,802043fe <fileclose+0x86>
    release(&ftable.lock);
    return;
  }
  ff = *f;
    802043ae:	0004a903          	lw	s2,0(s1)
    802043b2:	0094ca03          	lbu	s4,9(s1)
    802043b6:	0104b983          	ld	s3,16(s1)
    802043ba:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    802043be:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    802043c2:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    802043c6:	00025517          	auipc	a0,0x25
    802043ca:	68a50513          	addi	a0,a0,1674 # 80229a50 <ftable>
    802043ce:	ffffc097          	auipc	ra,0xffffc
    802043d2:	34c080e7          	jalr	844(ra) # 8020071a <release>

  if(ff.type == FD_PIPE){
    802043d6:	4785                	li	a5,1
    802043d8:	04f90463          	beq	s2,a5,80204420 <fileclose+0xa8>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    802043dc:	4789                	li	a5,2
    802043de:	02f91863          	bne	s2,a5,8020440e <fileclose+0x96>
    eput(ff.ep);
    802043e2:	8556                	mv	a0,s5
    802043e4:	00003097          	auipc	ra,0x3
    802043e8:	2ce080e7          	jalr	718(ra) # 802076b2 <eput>
    802043ec:	a00d                	j	8020440e <fileclose+0x96>
    panic("fileclose");
    802043ee:	00007517          	auipc	a0,0x7
    802043f2:	9e250513          	addi	a0,a0,-1566 # 8020add0 <digits+0xa50>
    802043f6:	ffffc097          	auipc	ra,0xffffc
    802043fa:	d4e080e7          	jalr	-690(ra) # 80200144 <panic>
    release(&ftable.lock);
    802043fe:	00025517          	auipc	a0,0x25
    80204402:	65250513          	addi	a0,a0,1618 # 80229a50 <ftable>
    80204406:	ffffc097          	auipc	ra,0xffffc
    8020440a:	314080e7          	jalr	788(ra) # 8020071a <release>
  } else if (ff.type == FD_DEVICE) {

  }
}
    8020440e:	70e2                	ld	ra,56(sp)
    80204410:	7442                	ld	s0,48(sp)
    80204412:	74a2                	ld	s1,40(sp)
    80204414:	7902                	ld	s2,32(sp)
    80204416:	69e2                	ld	s3,24(sp)
    80204418:	6a42                	ld	s4,16(sp)
    8020441a:	6aa2                	ld	s5,8(sp)
    8020441c:	6121                	addi	sp,sp,64
    8020441e:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80204420:	85d2                	mv	a1,s4
    80204422:	854e                	mv	a0,s3
    80204424:	00000097          	auipc	ra,0x0
    80204428:	3bc080e7          	jalr	956(ra) # 802047e0 <pipeclose>
    8020442c:	b7cd                	j	8020440e <fileclose+0x96>

000000008020442e <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    8020442e:	4118                	lw	a4,0(a0)
    80204430:	4789                	li	a5,2
    80204432:	04f71e63          	bne	a4,a5,8020448e <filestat+0x60>
{
    80204436:	7171                	addi	sp,sp,-176
    80204438:	f506                	sd	ra,168(sp)
    8020443a:	f122                	sd	s0,160(sp)
    8020443c:	ed26                	sd	s1,152(sp)
    8020443e:	e94a                	sd	s2,144(sp)
    80204440:	e54e                	sd	s3,136(sp)
    80204442:	1900                	addi	s0,sp,176
    80204444:	84aa                	mv	s1,a0
    80204446:	892e                	mv	s2,a1
    elock(f->ep);
    80204448:	6d08                	ld	a0,24(a0)
    8020444a:	00003097          	auipc	ra,0x3
    8020444e:	1e4080e7          	jalr	484(ra) # 8020762e <elock>
    estat(f->ep, &st);
    80204452:	f5840993          	addi	s3,s0,-168
    80204456:	85ce                	mv	a1,s3
    80204458:	6c88                	ld	a0,24(s1)
    8020445a:	00003097          	auipc	ra,0x3
    8020445e:	390080e7          	jalr	912(ra) # 802077ea <estat>
    eunlock(f->ep);
    80204462:	6c88                	ld	a0,24(s1)
    80204464:	00003097          	auipc	ra,0x3
    80204468:	200080e7          	jalr	512(ra) # 80207664 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    8020446c:	07800613          	li	a2,120
    80204470:	85ce                	mv	a1,s3
    80204472:	854a                	mv	a0,s2
    80204474:	ffffd097          	auipc	ra,0xffffd
    80204478:	f14080e7          	jalr	-236(ra) # 80201388 <copyout2>
    8020447c:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204480:	70aa                	ld	ra,168(sp)
    80204482:	740a                	ld	s0,160(sp)
    80204484:	64ea                	ld	s1,152(sp)
    80204486:	694a                	ld	s2,144(sp)
    80204488:	69aa                	ld	s3,136(sp)
    8020448a:	614d                	addi	sp,sp,176
    8020448c:	8082                	ret
  return -1;
    8020448e:	557d                	li	a0,-1
}
    80204490:	8082                	ret

0000000080204492 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204492:	7179                	addi	sp,sp,-48
    80204494:	f406                	sd	ra,40(sp)
    80204496:	f022                	sd	s0,32(sp)
    80204498:	ec26                	sd	s1,24(sp)
    8020449a:	e84a                	sd	s2,16(sp)
    8020449c:	e44e                	sd	s3,8(sp)
    8020449e:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    802044a0:	00854783          	lbu	a5,8(a0)
    802044a4:	c3d5                	beqz	a5,80204548 <fileread+0xb6>
    802044a6:	84aa                	mv	s1,a0
    802044a8:	89ae                	mv	s3,a1
    802044aa:	8932                	mv	s2,a2
    return -1;

  switch (f->type) {
    802044ac:	411c                	lw	a5,0(a0)
    802044ae:	4709                	li	a4,2
    802044b0:	06e78263          	beq	a5,a4,80204514 <fileread+0x82>
    802044b4:	470d                	li	a4,3
    802044b6:	02e78b63          	beq	a5,a4,802044ec <fileread+0x5a>
    802044ba:	4705                	li	a4,1
    802044bc:	00e78a63          	beq	a5,a4,802044d0 <fileread+0x3e>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
            f->off += r;
        eunlock(f->ep);
        break;
    default:
      panic("fileread");
    802044c0:	00007517          	auipc	a0,0x7
    802044c4:	92050513          	addi	a0,a0,-1760 # 8020ade0 <digits+0xa60>
    802044c8:	ffffc097          	auipc	ra,0xffffc
    802044cc:	c7c080e7          	jalr	-900(ra) # 80200144 <panic>
        r = piperead(f->pipe, addr, n);
    802044d0:	6908                	ld	a0,16(a0)
    802044d2:	00000097          	auipc	ra,0x0
    802044d6:	482080e7          	jalr	1154(ra) # 80204954 <piperead>
    802044da:	892a                	mv	s2,a0
  }

  return r;
}
    802044dc:	854a                	mv	a0,s2
    802044de:	70a2                	ld	ra,40(sp)
    802044e0:	7402                	ld	s0,32(sp)
    802044e2:	64e2                	ld	s1,24(sp)
    802044e4:	6942                	ld	s2,16(sp)
    802044e6:	69a2                	ld	s3,8(sp)
    802044e8:	6145                	addi	sp,sp,48
    802044ea:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    802044ec:	02451783          	lh	a5,36(a0)
    802044f0:	03079693          	slli	a3,a5,0x30
    802044f4:	92c1                	srli	a3,a3,0x30
    802044f6:	4725                	li	a4,9
    802044f8:	04d76a63          	bltu	a4,a3,8020454c <fileread+0xba>
    802044fc:	0792                	slli	a5,a5,0x4
    802044fe:	00025717          	auipc	a4,0x25
    80204502:	4b270713          	addi	a4,a4,1202 # 802299b0 <devsw>
    80204506:	97ba                	add	a5,a5,a4
    80204508:	639c                	ld	a5,0(a5)
    8020450a:	c3b9                	beqz	a5,80204550 <fileread+0xbe>
        r = devsw[f->major].read(1, addr, n);
    8020450c:	4505                	li	a0,1
    8020450e:	9782                	jalr	a5
    80204510:	892a                	mv	s2,a0
        break;
    80204512:	b7e9                	j	802044dc <fileread+0x4a>
        elock(f->ep);
    80204514:	6d08                	ld	a0,24(a0)
    80204516:	00003097          	auipc	ra,0x3
    8020451a:	118080e7          	jalr	280(ra) # 8020762e <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    8020451e:	874a                	mv	a4,s2
    80204520:	5094                	lw	a3,32(s1)
    80204522:	864e                	mv	a2,s3
    80204524:	4585                	li	a1,1
    80204526:	6c88                	ld	a0,24(s1)
    80204528:	00003097          	auipc	ra,0x3
    8020452c:	802080e7          	jalr	-2046(ra) # 80206d2a <eread>
    80204530:	892a                	mv	s2,a0
    80204532:	00a05563          	blez	a0,8020453c <fileread+0xaa>
            f->off += r;
    80204536:	509c                	lw	a5,32(s1)
    80204538:	9fa9                	addw	a5,a5,a0
    8020453a:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    8020453c:	6c88                	ld	a0,24(s1)
    8020453e:	00003097          	auipc	ra,0x3
    80204542:	126080e7          	jalr	294(ra) # 80207664 <eunlock>
        break;
    80204546:	bf59                	j	802044dc <fileread+0x4a>
    return -1;
    80204548:	597d                	li	s2,-1
    8020454a:	bf49                	j	802044dc <fileread+0x4a>
          return -1;
    8020454c:	597d                	li	s2,-1
    8020454e:	b779                	j	802044dc <fileread+0x4a>
    80204550:	597d                	li	s2,-1
    80204552:	b769                	j	802044dc <fileread+0x4a>

0000000080204554 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80204554:	7179                	addi	sp,sp,-48
    80204556:	f406                	sd	ra,40(sp)
    80204558:	f022                	sd	s0,32(sp)
    8020455a:	ec26                	sd	s1,24(sp)
    8020455c:	e84a                	sd	s2,16(sp)
    8020455e:	e44e                	sd	s3,8(sp)
    80204560:	e052                	sd	s4,0(sp)
    80204562:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80204564:	00954783          	lbu	a5,9(a0)
    80204568:	cbc5                	beqz	a5,80204618 <filewrite+0xc4>
    8020456a:	84aa                	mv	s1,a0
    8020456c:	892e                	mv	s2,a1
    8020456e:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80204570:	411c                	lw	a5,0(a0)
    80204572:	4705                	li	a4,1
    80204574:	04e78963          	beq	a5,a4,802045c6 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80204578:	470d                	li	a4,3
    8020457a:	04e78d63          	beq	a5,a4,802045d4 <filewrite+0x80>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    8020457e:	4709                	li	a4,2
    80204580:	08e79463          	bne	a5,a4,80204608 <filewrite+0xb4>
    elock(f->ep);
    80204584:	6d08                	ld	a0,24(a0)
    80204586:	00003097          	auipc	ra,0x3
    8020458a:	0a8080e7          	jalr	168(ra) # 8020762e <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020458e:	00098a1b          	sext.w	s4,s3
    80204592:	8752                	mv	a4,s4
    80204594:	5094                	lw	a3,32(s1)
    80204596:	864a                	mv	a2,s2
    80204598:	4585                	li	a1,1
    8020459a:	6c88                	ld	a0,24(s1)
    8020459c:	00003097          	auipc	ra,0x3
    802045a0:	886080e7          	jalr	-1914(ra) # 80206e22 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    802045a4:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    802045a6:	05350b63          	beq	a0,s3,802045fc <filewrite+0xa8>
    }
    eunlock(f->ep);
    802045aa:	6c88                	ld	a0,24(s1)
    802045ac:	00003097          	auipc	ra,0x3
    802045b0:	0b8080e7          	jalr	184(ra) # 80207664 <eunlock>
  } else {
    panic("filewrite");
  }

  return ret;
}
    802045b4:	854a                	mv	a0,s2
    802045b6:	70a2                	ld	ra,40(sp)
    802045b8:	7402                	ld	s0,32(sp)
    802045ba:	64e2                	ld	s1,24(sp)
    802045bc:	6942                	ld	s2,16(sp)
    802045be:	69a2                	ld	s3,8(sp)
    802045c0:	6a02                	ld	s4,0(sp)
    802045c2:	6145                	addi	sp,sp,48
    802045c4:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    802045c6:	6908                	ld	a0,16(a0)
    802045c8:	00000097          	auipc	ra,0x0
    802045cc:	288080e7          	jalr	648(ra) # 80204850 <pipewrite>
    802045d0:	892a                	mv	s2,a0
    802045d2:	b7cd                	j	802045b4 <filewrite+0x60>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    802045d4:	02451783          	lh	a5,36(a0)
    802045d8:	03079693          	slli	a3,a5,0x30
    802045dc:	92c1                	srli	a3,a3,0x30
    802045de:	4725                	li	a4,9
    802045e0:	02d76e63          	bltu	a4,a3,8020461c <filewrite+0xc8>
    802045e4:	0792                	slli	a5,a5,0x4
    802045e6:	00025717          	auipc	a4,0x25
    802045ea:	3ca70713          	addi	a4,a4,970 # 802299b0 <devsw>
    802045ee:	97ba                	add	a5,a5,a4
    802045f0:	679c                	ld	a5,8(a5)
    802045f2:	c79d                	beqz	a5,80204620 <filewrite+0xcc>
    ret = devsw[f->major].write(1, addr, n);
    802045f4:	4505                	li	a0,1
    802045f6:	9782                	jalr	a5
    802045f8:	892a                	mv	s2,a0
    802045fa:	bf6d                	j	802045b4 <filewrite+0x60>
      f->off += n;
    802045fc:	509c                	lw	a5,32(s1)
    802045fe:	014787bb          	addw	a5,a5,s4
    80204602:	d09c                	sw	a5,32(s1)
      ret = n;
    80204604:	894e                	mv	s2,s3
    80204606:	b755                	j	802045aa <filewrite+0x56>
    panic("filewrite");
    80204608:	00006517          	auipc	a0,0x6
    8020460c:	7e850513          	addi	a0,a0,2024 # 8020adf0 <digits+0xa70>
    80204610:	ffffc097          	auipc	ra,0xffffc
    80204614:	b34080e7          	jalr	-1228(ra) # 80200144 <panic>
    return -1;
    80204618:	597d                	li	s2,-1
    8020461a:	bf69                	j	802045b4 <filewrite+0x60>
      return -1;
    8020461c:	597d                	li	s2,-1
    8020461e:	bf59                	j	802045b4 <filewrite+0x60>
    80204620:	597d                	li	s2,-1
    80204622:	bf49                	j	802045b4 <filewrite+0x60>

0000000080204624 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204624:	00854783          	lbu	a5,8(a0)
    80204628:	cfe9                	beqz	a5,80204702 <dirnext+0xde>
{
    8020462a:	dd010113          	addi	sp,sp,-560
    8020462e:	22113423          	sd	ra,552(sp)
    80204632:	22813023          	sd	s0,544(sp)
    80204636:	20913c23          	sd	s1,536(sp)
    8020463a:	21213823          	sd	s2,528(sp)
    8020463e:	21313423          	sd	s3,520(sp)
    80204642:	21413023          	sd	s4,512(sp)
    80204646:	ffd6                	sd	s5,504(sp)
    80204648:	1c00                	addi	s0,sp,560
    8020464a:	84aa                	mv	s1,a0
    8020464c:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    8020464e:	6d18                	ld	a4,24(a0)
    80204650:	10074783          	lbu	a5,256(a4)
    80204654:	8bc1                	andi	a5,a5,16
    return -1;
    80204656:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204658:	e38d                	bnez	a5,8020467a <dirnext+0x56>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    8020465a:	22813083          	ld	ra,552(sp)
    8020465e:	22013403          	ld	s0,544(sp)
    80204662:	21813483          	ld	s1,536(sp)
    80204666:	21013903          	ld	s2,528(sp)
    8020466a:	20813983          	ld	s3,520(sp)
    8020466e:	20013a03          	ld	s4,512(sp)
    80204672:	7afe                	ld	s5,504(sp)
    80204674:	23010113          	addi	sp,sp,560
    80204678:	8082                	ret
  int count = 0;
    8020467a:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    8020467e:	853a                	mv	a0,a4
    80204680:	00003097          	auipc	ra,0x3
    80204684:	fae080e7          	jalr	-82(ra) # 8020762e <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204688:	ddc40a13          	addi	s4,s0,-548
    8020468c:	e5840993          	addi	s3,s0,-424
    80204690:	a801                	j	802046a0 <dirnext+0x7c>
    f->off += count * 32;
    80204692:	ddc42783          	lw	a5,-548(s0)
    80204696:	0057979b          	slliw	a5,a5,0x5
    8020469a:	5098                	lw	a4,32(s1)
    8020469c:	9fb9                	addw	a5,a5,a4
    8020469e:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    802046a0:	86d2                	mv	a3,s4
    802046a2:	5090                	lw	a2,32(s1)
    802046a4:	85ce                	mv	a1,s3
    802046a6:	6c88                	ld	a0,24(s1)
    802046a8:	00003097          	auipc	ra,0x3
    802046ac:	170080e7          	jalr	368(ra) # 80207818 <enext>
    802046b0:	892a                	mv	s2,a0
    802046b2:	d165                	beqz	a0,80204692 <dirnext+0x6e>
  eunlock(f->ep);
    802046b4:	6c88                	ld	a0,24(s1)
    802046b6:	00003097          	auipc	ra,0x3
    802046ba:	fae080e7          	jalr	-82(ra) # 80207664 <eunlock>
  if (ret == -1)
    802046be:	57fd                	li	a5,-1
    return 0;
    802046c0:	4501                	li	a0,0
  if (ret == -1)
    802046c2:	f8f90ce3          	beq	s2,a5,8020465a <dirnext+0x36>
  f->off += count * 32;
    802046c6:	ddc42783          	lw	a5,-548(s0)
    802046ca:	0057979b          	slliw	a5,a5,0x5
    802046ce:	5098                	lw	a4,32(s1)
    802046d0:	9fb9                	addw	a5,a5,a4
    802046d2:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    802046d4:	de040493          	addi	s1,s0,-544
    802046d8:	85a6                	mv	a1,s1
    802046da:	e5840513          	addi	a0,s0,-424
    802046de:	00003097          	auipc	ra,0x3
    802046e2:	10c080e7          	jalr	268(ra) # 802077ea <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    802046e6:	07800613          	li	a2,120
    802046ea:	85a6                	mv	a1,s1
    802046ec:	8556                	mv	a0,s5
    802046ee:	ffffd097          	auipc	ra,0xffffd
    802046f2:	c9a080e7          	jalr	-870(ra) # 80201388 <copyout2>
    return -1;
    802046f6:	fff54513          	not	a0,a0
    802046fa:	957d                	srai	a0,a0,0x3f
    802046fc:	8909                	andi	a0,a0,2
    802046fe:	157d                	addi	a0,a0,-1
    80204700:	bfa9                	j	8020465a <dirnext+0x36>
    return -1;
    80204702:	557d                	li	a0,-1
    80204704:	8082                	ret

0000000080204706 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80204706:	7179                	addi	sp,sp,-48
    80204708:	f406                	sd	ra,40(sp)
    8020470a:	f022                	sd	s0,32(sp)
    8020470c:	ec26                	sd	s1,24(sp)
    8020470e:	e84a                	sd	s2,16(sp)
    80204710:	e44e                	sd	s3,8(sp)
    80204712:	e052                	sd	s4,0(sp)
    80204714:	1800                	addi	s0,sp,48
    80204716:	84aa                	mv	s1,a0
    80204718:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    8020471a:	0005b023          	sd	zero,0(a1)
    8020471e:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80204722:	00000097          	auipc	ra,0x0
    80204726:	b9a080e7          	jalr	-1126(ra) # 802042bc <filealloc>
    8020472a:	e088                	sd	a0,0(s1)
    8020472c:	c551                	beqz	a0,802047b8 <pipealloc+0xb2>
    8020472e:	00000097          	auipc	ra,0x0
    80204732:	b8e080e7          	jalr	-1138(ra) # 802042bc <filealloc>
    80204736:	00aa3023          	sd	a0,0(s4)
    8020473a:	c92d                	beqz	a0,802047ac <pipealloc+0xa6>
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    8020473c:	ffffc097          	auipc	ra,0xffffc
    80204740:	e1e080e7          	jalr	-482(ra) # 8020055a <kalloc>
    80204744:	892a                	mv	s2,a0
    80204746:	c125                	beqz	a0,802047a6 <pipealloc+0xa0>
    goto bad;
  pi->readopen = 1;
    80204748:	4985                	li	s3,1
    8020474a:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    8020474e:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204752:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204756:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    8020475a:	00006597          	auipc	a1,0x6
    8020475e:	32e58593          	addi	a1,a1,814 # 8020aa88 <digits+0x708>
    80204762:	ffffc097          	auipc	ra,0xffffc
    80204766:	f20080e7          	jalr	-224(ra) # 80200682 <initlock>
  (*f0)->type = FD_PIPE;
    8020476a:	609c                	ld	a5,0(s1)
    8020476c:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204770:	609c                	ld	a5,0(s1)
    80204772:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204776:	609c                	ld	a5,0(s1)
    80204778:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    8020477c:	609c                	ld	a5,0(s1)
    8020477e:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204782:	000a3783          	ld	a5,0(s4)
    80204786:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    8020478a:	000a3783          	ld	a5,0(s4)
    8020478e:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204792:	000a3783          	ld	a5,0(s4)
    80204796:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    8020479a:	000a3783          	ld	a5,0(s4)
    8020479e:	0127b823          	sd	s2,16(a5)
  return 0;
    802047a2:	4501                	li	a0,0
    802047a4:	a025                	j	802047cc <pipealloc+0xc6>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    802047a6:	6088                	ld	a0,0(s1)
    802047a8:	e501                	bnez	a0,802047b0 <pipealloc+0xaa>
    802047aa:	a039                	j	802047b8 <pipealloc+0xb2>
    802047ac:	6088                	ld	a0,0(s1)
    802047ae:	c51d                	beqz	a0,802047dc <pipealloc+0xd6>
    fileclose(*f0);
    802047b0:	00000097          	auipc	ra,0x0
    802047b4:	bc8080e7          	jalr	-1080(ra) # 80204378 <fileclose>
  if(*f1)
    802047b8:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    802047bc:	557d                	li	a0,-1
  if(*f1)
    802047be:	c799                	beqz	a5,802047cc <pipealloc+0xc6>
    fileclose(*f1);
    802047c0:	853e                	mv	a0,a5
    802047c2:	00000097          	auipc	ra,0x0
    802047c6:	bb6080e7          	jalr	-1098(ra) # 80204378 <fileclose>
  return -1;
    802047ca:	557d                	li	a0,-1
}
    802047cc:	70a2                	ld	ra,40(sp)
    802047ce:	7402                	ld	s0,32(sp)
    802047d0:	64e2                	ld	s1,24(sp)
    802047d2:	6942                	ld	s2,16(sp)
    802047d4:	69a2                	ld	s3,8(sp)
    802047d6:	6a02                	ld	s4,0(sp)
    802047d8:	6145                	addi	sp,sp,48
    802047da:	8082                	ret
  return -1;
    802047dc:	557d                	li	a0,-1
    802047de:	b7fd                	j	802047cc <pipealloc+0xc6>

00000000802047e0 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    802047e0:	1101                	addi	sp,sp,-32
    802047e2:	ec06                	sd	ra,24(sp)
    802047e4:	e822                	sd	s0,16(sp)
    802047e6:	e426                	sd	s1,8(sp)
    802047e8:	e04a                	sd	s2,0(sp)
    802047ea:	1000                	addi	s0,sp,32
    802047ec:	84aa                	mv	s1,a0
    802047ee:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802047f0:	ffffc097          	auipc	ra,0xffffc
    802047f4:	ed6080e7          	jalr	-298(ra) # 802006c6 <acquire>
  if(writable){
    802047f8:	02090d63          	beqz	s2,80204832 <pipeclose+0x52>
    pi->writeopen = 0;
    802047fc:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80204800:	21848513          	addi	a0,s1,536
    80204804:	ffffe097          	auipc	ra,0xffffe
    80204808:	e54080e7          	jalr	-428(ra) # 80202658 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    8020480c:	2204b783          	ld	a5,544(s1)
    80204810:	eb95                	bnez	a5,80204844 <pipeclose+0x64>
    release(&pi->lock);
    80204812:	8526                	mv	a0,s1
    80204814:	ffffc097          	auipc	ra,0xffffc
    80204818:	f06080e7          	jalr	-250(ra) # 8020071a <release>
    kfree((char*)pi);
    8020481c:	8526                	mv	a0,s1
    8020481e:	ffffc097          	auipc	ra,0xffffc
    80204822:	c22080e7          	jalr	-990(ra) # 80200440 <kfree>
  } else
    release(&pi->lock);
}
    80204826:	60e2                	ld	ra,24(sp)
    80204828:	6442                	ld	s0,16(sp)
    8020482a:	64a2                	ld	s1,8(sp)
    8020482c:	6902                	ld	s2,0(sp)
    8020482e:	6105                	addi	sp,sp,32
    80204830:	8082                	ret
    pi->readopen = 0;
    80204832:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80204836:	21c48513          	addi	a0,s1,540
    8020483a:	ffffe097          	auipc	ra,0xffffe
    8020483e:	e1e080e7          	jalr	-482(ra) # 80202658 <wakeup>
    80204842:	b7e9                	j	8020480c <pipeclose+0x2c>
    release(&pi->lock);
    80204844:	8526                	mv	a0,s1
    80204846:	ffffc097          	auipc	ra,0xffffc
    8020484a:	ed4080e7          	jalr	-300(ra) # 8020071a <release>
}
    8020484e:	bfe1                	j	80204826 <pipeclose+0x46>

0000000080204850 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204850:	7159                	addi	sp,sp,-112
    80204852:	f486                	sd	ra,104(sp)
    80204854:	f0a2                	sd	s0,96(sp)
    80204856:	eca6                	sd	s1,88(sp)
    80204858:	e8ca                	sd	s2,80(sp)
    8020485a:	e4ce                	sd	s3,72(sp)
    8020485c:	e0d2                	sd	s4,64(sp)
    8020485e:	fc56                	sd	s5,56(sp)
    80204860:	f85a                	sd	s6,48(sp)
    80204862:	f45e                	sd	s7,40(sp)
    80204864:	f062                	sd	s8,32(sp)
    80204866:	ec66                	sd	s9,24(sp)
    80204868:	1880                	addi	s0,sp,112
    8020486a:	84aa                	mv	s1,a0
    8020486c:	8b2e                	mv	s6,a1
    8020486e:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204870:	ffffd097          	auipc	ra,0xffffd
    80204874:	35e080e7          	jalr	862(ra) # 80201bce <myproc>
    80204878:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020487a:	8526                	mv	a0,s1
    8020487c:	ffffc097          	auipc	ra,0xffffc
    80204880:	e4a080e7          	jalr	-438(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    80204884:	09505763          	blez	s5,80204912 <pipewrite+0xc2>
    80204888:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    8020488a:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    8020488e:	21c48993          	addi	s3,s1,540
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204892:	f9f40c93          	addi	s9,s0,-97
    80204896:	5c7d                	li	s8,-1
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204898:	2184a783          	lw	a5,536(s1)
    8020489c:	21c4a703          	lw	a4,540(s1)
    802048a0:	2007879b          	addiw	a5,a5,512
    802048a4:	02f71b63          	bne	a4,a5,802048da <pipewrite+0x8a>
      if(pi->readopen == 0 || pr->killed){
    802048a8:	2204a783          	lw	a5,544(s1)
    802048ac:	c3c1                	beqz	a5,8020492c <pipewrite+0xdc>
    802048ae:	03092783          	lw	a5,48(s2)
    802048b2:	efad                	bnez	a5,8020492c <pipewrite+0xdc>
      wakeup(&pi->nread);
    802048b4:	8552                	mv	a0,s4
    802048b6:	ffffe097          	auipc	ra,0xffffe
    802048ba:	da2080e7          	jalr	-606(ra) # 80202658 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    802048be:	85a6                	mv	a1,s1
    802048c0:	854e                	mv	a0,s3
    802048c2:	ffffe097          	auipc	ra,0xffffe
    802048c6:	c1a080e7          	jalr	-998(ra) # 802024dc <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802048ca:	2184a783          	lw	a5,536(s1)
    802048ce:	21c4a703          	lw	a4,540(s1)
    802048d2:	2007879b          	addiw	a5,a5,512
    802048d6:	fcf709e3          	beq	a4,a5,802048a8 <pipewrite+0x58>
    if(copyin2(&ch, addr + i, 1) == -1)
    802048da:	4605                	li	a2,1
    802048dc:	85da                	mv	a1,s6
    802048de:	8566                	mv	a0,s9
    802048e0:	ffffd097          	auipc	ra,0xffffd
    802048e4:	b74080e7          	jalr	-1164(ra) # 80201454 <copyin2>
    802048e8:	03850663          	beq	a0,s8,80204914 <pipewrite+0xc4>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    802048ec:	21c4a783          	lw	a5,540(s1)
    802048f0:	0017871b          	addiw	a4,a5,1
    802048f4:	20e4ae23          	sw	a4,540(s1)
    802048f8:	1ff7f793          	andi	a5,a5,511
    802048fc:	97a6                	add	a5,a5,s1
    802048fe:	f9f44703          	lbu	a4,-97(s0)
    80204902:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80204906:	2b85                	addiw	s7,s7,1
    80204908:	0b05                	addi	s6,s6,1
    8020490a:	f97a97e3          	bne	s5,s7,80204898 <pipewrite+0x48>
    8020490e:	8bd6                	mv	s7,s5
    80204910:	a011                	j	80204914 <pipewrite+0xc4>
    80204912:	4b81                	li	s7,0
  }
  wakeup(&pi->nread);
    80204914:	21848513          	addi	a0,s1,536
    80204918:	ffffe097          	auipc	ra,0xffffe
    8020491c:	d40080e7          	jalr	-704(ra) # 80202658 <wakeup>
  release(&pi->lock);
    80204920:	8526                	mv	a0,s1
    80204922:	ffffc097          	auipc	ra,0xffffc
    80204926:	df8080e7          	jalr	-520(ra) # 8020071a <release>
  return i;
    8020492a:	a039                	j	80204938 <pipewrite+0xe8>
        release(&pi->lock);
    8020492c:	8526                	mv	a0,s1
    8020492e:	ffffc097          	auipc	ra,0xffffc
    80204932:	dec080e7          	jalr	-532(ra) # 8020071a <release>
        return -1;
    80204936:	5bfd                	li	s7,-1
}
    80204938:	855e                	mv	a0,s7
    8020493a:	70a6                	ld	ra,104(sp)
    8020493c:	7406                	ld	s0,96(sp)
    8020493e:	64e6                	ld	s1,88(sp)
    80204940:	6946                	ld	s2,80(sp)
    80204942:	69a6                	ld	s3,72(sp)
    80204944:	6a06                	ld	s4,64(sp)
    80204946:	7ae2                	ld	s5,56(sp)
    80204948:	7b42                	ld	s6,48(sp)
    8020494a:	7ba2                	ld	s7,40(sp)
    8020494c:	7c02                	ld	s8,32(sp)
    8020494e:	6ce2                	ld	s9,24(sp)
    80204950:	6165                	addi	sp,sp,112
    80204952:	8082                	ret

0000000080204954 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204954:	715d                	addi	sp,sp,-80
    80204956:	e486                	sd	ra,72(sp)
    80204958:	e0a2                	sd	s0,64(sp)
    8020495a:	fc26                	sd	s1,56(sp)
    8020495c:	f84a                	sd	s2,48(sp)
    8020495e:	f44e                	sd	s3,40(sp)
    80204960:	f052                	sd	s4,32(sp)
    80204962:	ec56                	sd	s5,24(sp)
    80204964:	e85a                	sd	s6,16(sp)
    80204966:	0880                	addi	s0,sp,80
    80204968:	84aa                	mv	s1,a0
    8020496a:	892e                	mv	s2,a1
    8020496c:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    8020496e:	ffffd097          	auipc	ra,0xffffd
    80204972:	260080e7          	jalr	608(ra) # 80201bce <myproc>
    80204976:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204978:	8526                	mv	a0,s1
    8020497a:	ffffc097          	auipc	ra,0xffffc
    8020497e:	d4c080e7          	jalr	-692(ra) # 802006c6 <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204982:	2184a703          	lw	a4,536(s1)
    80204986:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020498a:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020498e:	02f71463          	bne	a4,a5,802049b6 <piperead+0x62>
    80204992:	2244a783          	lw	a5,548(s1)
    80204996:	c385                	beqz	a5,802049b6 <piperead+0x62>
    if(pr->killed){
    80204998:	0309a783          	lw	a5,48(s3)
    8020499c:	ebc1                	bnez	a5,80204a2c <piperead+0xd8>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020499e:	85a6                	mv	a1,s1
    802049a0:	8556                	mv	a0,s5
    802049a2:	ffffe097          	auipc	ra,0xffffe
    802049a6:	b3a080e7          	jalr	-1222(ra) # 802024dc <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    802049aa:	2184a703          	lw	a4,536(s1)
    802049ae:	21c4a783          	lw	a5,540(s1)
    802049b2:	fef700e3          	beq	a4,a5,80204992 <piperead+0x3e>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049b6:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    802049b8:	fbf40b13          	addi	s6,s0,-65
    802049bc:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049be:	05405163          	blez	s4,80204a00 <piperead+0xac>
    if(pi->nread == pi->nwrite)
    802049c2:	2184a783          	lw	a5,536(s1)
    802049c6:	21c4a703          	lw	a4,540(s1)
    802049ca:	02f70b63          	beq	a4,a5,80204a00 <piperead+0xac>
    ch = pi->data[pi->nread++ % PIPESIZE];
    802049ce:	0017871b          	addiw	a4,a5,1
    802049d2:	20e4ac23          	sw	a4,536(s1)
    802049d6:	1ff7f793          	andi	a5,a5,511
    802049da:	97a6                	add	a5,a5,s1
    802049dc:	0187c783          	lbu	a5,24(a5)
    802049e0:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    802049e4:	4605                	li	a2,1
    802049e6:	85da                	mv	a1,s6
    802049e8:	854a                	mv	a0,s2
    802049ea:	ffffd097          	auipc	ra,0xffffd
    802049ee:	99e080e7          	jalr	-1634(ra) # 80201388 <copyout2>
    802049f2:	01550763          	beq	a0,s5,80204a00 <piperead+0xac>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802049f6:	2985                	addiw	s3,s3,1
    802049f8:	0905                	addi	s2,s2,1
    802049fa:	fd3a14e3          	bne	s4,s3,802049c2 <piperead+0x6e>
    802049fe:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204a00:	21c48513          	addi	a0,s1,540
    80204a04:	ffffe097          	auipc	ra,0xffffe
    80204a08:	c54080e7          	jalr	-940(ra) # 80202658 <wakeup>
  release(&pi->lock);
    80204a0c:	8526                	mv	a0,s1
    80204a0e:	ffffc097          	auipc	ra,0xffffc
    80204a12:	d0c080e7          	jalr	-756(ra) # 8020071a <release>
  return i;
}
    80204a16:	854e                	mv	a0,s3
    80204a18:	60a6                	ld	ra,72(sp)
    80204a1a:	6406                	ld	s0,64(sp)
    80204a1c:	74e2                	ld	s1,56(sp)
    80204a1e:	7942                	ld	s2,48(sp)
    80204a20:	79a2                	ld	s3,40(sp)
    80204a22:	7a02                	ld	s4,32(sp)
    80204a24:	6ae2                	ld	s5,24(sp)
    80204a26:	6b42                	ld	s6,16(sp)
    80204a28:	6161                	addi	sp,sp,80
    80204a2a:	8082                	ret
      release(&pi->lock);
    80204a2c:	8526                	mv	a0,s1
    80204a2e:	ffffc097          	auipc	ra,0xffffc
    80204a32:	cec080e7          	jalr	-788(ra) # 8020071a <release>
      return -1;
    80204a36:	59fd                	li	s3,-1
    80204a38:	bff9                	j	80204a16 <piperead+0xc2>

0000000080204a3a <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204a3a:	dd010113          	addi	sp,sp,-560
    80204a3e:	22113423          	sd	ra,552(sp)
    80204a42:	22813023          	sd	s0,544(sp)
    80204a46:	20913c23          	sd	s1,536(sp)
    80204a4a:	21213823          	sd	s2,528(sp)
    80204a4e:	21313423          	sd	s3,520(sp)
    80204a52:	21413023          	sd	s4,512(sp)
    80204a56:	ffd6                	sd	s5,504(sp)
    80204a58:	fbda                	sd	s6,496(sp)
    80204a5a:	f7de                	sd	s7,488(sp)
    80204a5c:	f3e2                	sd	s8,480(sp)
    80204a5e:	efe6                	sd	s9,472(sp)
    80204a60:	ebea                	sd	s10,464(sp)
    80204a62:	e7ee                	sd	s11,456(sp)
    80204a64:	1c00                	addi	s0,sp,560
    80204a66:	892a                	mv	s2,a0
    80204a68:	dca43c23          	sd	a0,-552(s0)
    80204a6c:	deb43423          	sd	a1,-536(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204a70:	ffffd097          	auipc	ra,0xffffd
    80204a74:	15e080e7          	jalr	350(ra) # 80201bce <myproc>
    80204a78:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204a7a:	ffffc097          	auipc	ra,0xffffc
    80204a7e:	ae0080e7          	jalr	-1312(ra) # 8020055a <kalloc>
    80204a82:	2a050863          	beqz	a0,80204d32 <exec+0x2f8>
    80204a86:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204a88:	6605                	lui	a2,0x1
    80204a8a:	6cac                	ld	a1,88(s1)
    80204a8c:	ffffc097          	auipc	ra,0xffffc
    80204a90:	d32080e7          	jalr	-718(ra) # 802007be <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204a94:	000b3023          	sd	zero,0(s6)
    80204a98:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204a9c:	854a                	mv	a0,s2
    80204a9e:	00003097          	auipc	ra,0x3
    80204aa2:	31e080e7          	jalr	798(ra) # 80207dbc <ename>
    80204aa6:	8a2a                	mv	s4,a0
    80204aa8:	3a050e63          	beqz	a0,80204e64 <exec+0x42a>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204aac:	00003097          	auipc	ra,0x3
    80204ab0:	b82080e7          	jalr	-1150(ra) # 8020762e <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204ab4:	04000713          	li	a4,64
    80204ab8:	4681                	li	a3,0
    80204aba:	e4840613          	addi	a2,s0,-440
    80204abe:	4581                	li	a1,0
    80204ac0:	8552                	mv	a0,s4
    80204ac2:	00002097          	auipc	ra,0x2
    80204ac6:	268080e7          	jalr	616(ra) # 80206d2a <eread>
    80204aca:	04000793          	li	a5,64
    80204ace:	00f51a63          	bne	a0,a5,80204ae2 <exec+0xa8>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204ad2:	e4842703          	lw	a4,-440(s0)
    80204ad6:	464c47b7          	lui	a5,0x464c4
    80204ada:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204ade:	00f70963          	beq	a4,a5,80204af0 <exec+0xb6>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204ae2:	4581                	li	a1,0
    80204ae4:	855a                	mv	a0,s6
    80204ae6:	ffffd097          	auipc	ra,0xffffd
    80204aea:	b8e080e7          	jalr	-1138(ra) # 80201674 <kvmfree>
  if(ep){
    80204aee:	a4bd                	j	80204d5c <exec+0x322>
  if((pagetable = proc_pagetable(p)) == NULL)
    80204af0:	8526                	mv	a0,s1
    80204af2:	ffffd097          	auipc	ra,0xffffd
    80204af6:	1c0080e7          	jalr	448(ra) # 80201cb2 <proc_pagetable>
    80204afa:	e0a43423          	sd	a0,-504(s0)
    80204afe:	d175                	beqz	a0,80204ae2 <exec+0xa8>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204b00:	e6842783          	lw	a5,-408(s0)
    80204b04:	e8045703          	lhu	a4,-384(s0)
    80204b08:	cb3d                	beqz	a4,80204b7e <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204b0a:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204b0c:	e0043023          	sd	zero,-512(s0)
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204b10:	e1040713          	addi	a4,s0,-496
    80204b14:	dee43023          	sd	a4,-544(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204b18:	6a85                	lui	s5,0x1
    80204b1a:	fffa8713          	addi	a4,s5,-1 # fff <_entry-0x801ff001>
    80204b1e:	dce43823          	sd	a4,-560(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204b22:	6d85                	lui	s11,0x1
    80204b24:	7d7d                	lui	s10,0xfffff
    80204b26:	a4c9                	j	80204de8 <exec+0x3ae>
      panic("loadseg: address should exist");
    80204b28:	00006517          	auipc	a0,0x6
    80204b2c:	2d850513          	addi	a0,a0,728 # 8020ae00 <digits+0xa80>
    80204b30:	ffffb097          	auipc	ra,0xffffb
    80204b34:	614080e7          	jalr	1556(ra) # 80200144 <panic>
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204b38:	874a                	mv	a4,s2
    80204b3a:	009c86bb          	addw	a3,s9,s1
    80204b3e:	4581                	li	a1,0
    80204b40:	8552                	mv	a0,s4
    80204b42:	00002097          	auipc	ra,0x2
    80204b46:	1e8080e7          	jalr	488(ra) # 80206d2a <eread>
    80204b4a:	2501                	sext.w	a0,a0
    80204b4c:	1ea91763          	bne	s2,a0,80204d3a <exec+0x300>
  for(i = 0; i < sz; i += PGSIZE){
    80204b50:	009d84bb          	addw	s1,s11,s1
    80204b54:	013d09bb          	addw	s3,s10,s3
    80204b58:	2774f863          	bgeu	s1,s7,80204dc8 <exec+0x38e>
    pa = walkaddr(pagetable, va + i);
    80204b5c:	02049593          	slli	a1,s1,0x20
    80204b60:	9181                	srli	a1,a1,0x20
    80204b62:	95e2                	add	a1,a1,s8
    80204b64:	e0843503          	ld	a0,-504(s0)
    80204b68:	ffffc097          	auipc	ra,0xffffc
    80204b6c:	046080e7          	jalr	70(ra) # 80200bae <walkaddr>
    80204b70:	862a                	mv	a2,a0
    if(pa == NULL)
    80204b72:	d95d                	beqz	a0,80204b28 <exec+0xee>
      n = PGSIZE;
    80204b74:	8956                	mv	s2,s5
    if(sz - i < PGSIZE)
    80204b76:	fd59f1e3          	bgeu	s3,s5,80204b38 <exec+0xfe>
      n = sz - i;
    80204b7a:	894e                	mv	s2,s3
    80204b7c:	bf75                	j	80204b38 <exec+0xfe>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204b7e:	4481                	li	s1,0
  eunlock(ep);
    80204b80:	8552                	mv	a0,s4
    80204b82:	00003097          	auipc	ra,0x3
    80204b86:	ae2080e7          	jalr	-1310(ra) # 80207664 <eunlock>
  eput(ep);
    80204b8a:	8552                	mv	a0,s4
    80204b8c:	00003097          	auipc	ra,0x3
    80204b90:	b26080e7          	jalr	-1242(ra) # 802076b2 <eput>
  p = myproc();
    80204b94:	ffffd097          	auipc	ra,0xffffd
    80204b98:	03a080e7          	jalr	58(ra) # 80201bce <myproc>
    80204b9c:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204b9e:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204ba2:	6785                	lui	a5,0x1
    80204ba4:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80204ba6:	97a6                	add	a5,a5,s1
    80204ba8:	777d                	lui	a4,0xfffff
    80204baa:	8ff9                	and	a5,a5,a4
    80204bac:	def43823          	sd	a5,-528(s0)
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204bb0:	6689                	lui	a3,0x2
    80204bb2:	96be                	add	a3,a3,a5
    80204bb4:	863e                	mv	a2,a5
    80204bb6:	85da                	mv	a1,s6
    80204bb8:	e0843483          	ld	s1,-504(s0)
    80204bbc:	8526                	mv	a0,s1
    80204bbe:	ffffc097          	auipc	ra,0xffffc
    80204bc2:	462080e7          	jalr	1122(ra) # 80201020 <uvmalloc>
    80204bc6:	8caa                	mv	s9,a0
  ep = 0;
    80204bc8:	4a01                	li	s4,0
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204bca:	16050863          	beqz	a0,80204d3a <exec+0x300>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204bce:	75f9                	lui	a1,0xffffe
    80204bd0:	95aa                	add	a1,a1,a0
    80204bd2:	8526                	mv	a0,s1
    80204bd4:	ffffc097          	auipc	ra,0xffffc
    80204bd8:	6f6080e7          	jalr	1782(ra) # 802012ca <uvmclear>
  stackbase = sp - PGSIZE;
    80204bdc:	7bfd                	lui	s7,0xfffff
    80204bde:	9be6                	add	s7,s7,s9
  for(argc = 0; argv[argc]; argc++) {
    80204be0:	de843783          	ld	a5,-536(s0)
    80204be4:	6388                	ld	a0,0(a5)
    80204be6:	c92d                	beqz	a0,80204c58 <exec+0x21e>
    80204be8:	e8840993          	addi	s3,s0,-376
    80204bec:	f8840c13          	addi	s8,s0,-120
  sp = sz;
    80204bf0:	8966                	mv	s2,s9
  for(argc = 0; argv[argc]; argc++) {
    80204bf2:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204bf4:	ffffc097          	auipc	ra,0xffffc
    80204bf8:	cf2080e7          	jalr	-782(ra) # 802008e6 <strlen>
    80204bfc:	0015079b          	addiw	a5,a0,1
    80204c00:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204c04:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204c08:	1b796463          	bltu	s2,s7,80204db0 <exec+0x376>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204c0c:	de843d83          	ld	s11,-536(s0)
    80204c10:	000dba03          	ld	s4,0(s11) # 1000 <_entry-0x801ff000>
    80204c14:	8552                	mv	a0,s4
    80204c16:	ffffc097          	auipc	ra,0xffffc
    80204c1a:	cd0080e7          	jalr	-816(ra) # 802008e6 <strlen>
    80204c1e:	0015069b          	addiw	a3,a0,1
    80204c22:	8652                	mv	a2,s4
    80204c24:	85ca                	mv	a1,s2
    80204c26:	e0843503          	ld	a0,-504(s0)
    80204c2a:	ffffc097          	auipc	ra,0xffffc
    80204c2e:	6d2080e7          	jalr	1746(ra) # 802012fc <copyout>
    80204c32:	18054363          	bltz	a0,80204db8 <exec+0x37e>
    ustack[argc] = sp;
    80204c36:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204c3a:	0485                	addi	s1,s1,1
    80204c3c:	008d8793          	addi	a5,s11,8
    80204c40:	def43423          	sd	a5,-536(s0)
    80204c44:	008db503          	ld	a0,8(s11)
    80204c48:	c911                	beqz	a0,80204c5c <exec+0x222>
    if(argc >= MAXARG)
    80204c4a:	09a1                	addi	s3,s3,8
    80204c4c:	fb3c14e3          	bne	s8,s3,80204bf4 <exec+0x1ba>
  sz = sz1;
    80204c50:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204c54:	4a01                	li	s4,0
    80204c56:	a0d5                	j	80204d3a <exec+0x300>
  sp = sz;
    80204c58:	8966                	mv	s2,s9
  for(argc = 0; argv[argc]; argc++) {
    80204c5a:	4481                	li	s1,0
  ustack[argc] = 0;
    80204c5c:	00349793          	slli	a5,s1,0x3
    80204c60:	f9078793          	addi	a5,a5,-112
    80204c64:	97a2                	add	a5,a5,s0
    80204c66:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80204c6a:	00148693          	addi	a3,s1,1
    80204c6e:	068e                	slli	a3,a3,0x3
    80204c70:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204c74:	ff097913          	andi	s2,s2,-16
  if(sp < stackbase)
    80204c78:	01797663          	bgeu	s2,s7,80204c84 <exec+0x24a>
  sz = sz1;
    80204c7c:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204c80:	4a01                	li	s4,0
    80204c82:	a865                	j	80204d3a <exec+0x300>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204c84:	e8840613          	addi	a2,s0,-376
    80204c88:	85ca                	mv	a1,s2
    80204c8a:	e0843503          	ld	a0,-504(s0)
    80204c8e:	ffffc097          	auipc	ra,0xffffc
    80204c92:	66e080e7          	jalr	1646(ra) # 802012fc <copyout>
    80204c96:	12054563          	bltz	a0,80204dc0 <exec+0x386>
  p->trapframe->a1 = sp;
    80204c9a:	060ab783          	ld	a5,96(s5)
    80204c9e:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204ca2:	dd843783          	ld	a5,-552(s0)
    80204ca6:	0007c703          	lbu	a4,0(a5)
    80204caa:	cf11                	beqz	a4,80204cc6 <exec+0x28c>
    80204cac:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204cae:	02f00693          	li	a3,47
    80204cb2:	a039                	j	80204cc0 <exec+0x286>
      last = s+1;
    80204cb4:	dcf43c23          	sd	a5,-552(s0)
  for(last=s=path; *s; s++)
    80204cb8:	0785                	addi	a5,a5,1
    80204cba:	fff7c703          	lbu	a4,-1(a5)
    80204cbe:	c701                	beqz	a4,80204cc6 <exec+0x28c>
    if(*s == '/')
    80204cc0:	fed71ce3          	bne	a4,a3,80204cb8 <exec+0x27e>
    80204cc4:	bfc5                	j	80204cb4 <exec+0x27a>
  safestrcpy(p->name, last, sizeof(p->name));
    80204cc6:	4641                	li	a2,16
    80204cc8:	dd843583          	ld	a1,-552(s0)
    80204ccc:	160a8513          	addi	a0,s5,352
    80204cd0:	ffffc097          	auipc	ra,0xffffc
    80204cd4:	be4080e7          	jalr	-1052(ra) # 802008b4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204cd8:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204cdc:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204ce0:	e0843783          	ld	a5,-504(s0)
    80204ce4:	04fab823          	sd	a5,80(s5)
  p->kpagetable = kpagetable;
    80204ce8:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204cec:	059ab423          	sd	s9,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204cf0:	060ab783          	ld	a5,96(s5)
    80204cf4:	e6043703          	ld	a4,-416(s0)
    80204cf8:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204cfa:	060ab783          	ld	a5,96(s5)
    80204cfe:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204d02:	85ea                	mv	a1,s10
    80204d04:	ffffd097          	auipc	ra,0xffffd
    80204d08:	04a080e7          	jalr	74(ra) # 80201d4e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204d0c:	058ab783          	ld	a5,88(s5)
    80204d10:	83b1                	srli	a5,a5,0xc
    80204d12:	577d                	li	a4,-1
    80204d14:	177e                	slli	a4,a4,0x3f
    80204d16:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204d18:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204d1c:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204d20:	4581                	li	a1,0
    80204d22:	854e                	mv	a0,s3
    80204d24:	ffffd097          	auipc	ra,0xffffd
    80204d28:	950080e7          	jalr	-1712(ra) # 80201674 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204d2c:	0004851b          	sext.w	a0,s1
    80204d30:	a089                	j	80204d72 <exec+0x338>
    return -1;
    80204d32:	557d                	li	a0,-1
    80204d34:	a83d                	j	80204d72 <exec+0x338>
    80204d36:	de943823          	sd	s1,-528(s0)
    proc_freepagetable(pagetable, sz);
    80204d3a:	df043583          	ld	a1,-528(s0)
    80204d3e:	e0843503          	ld	a0,-504(s0)
    80204d42:	ffffd097          	auipc	ra,0xffffd
    80204d46:	00c080e7          	jalr	12(ra) # 80201d4e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204d4a:	4581                	li	a1,0
    80204d4c:	855a                	mv	a0,s6
    80204d4e:	ffffd097          	auipc	ra,0xffffd
    80204d52:	926080e7          	jalr	-1754(ra) # 80201674 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204d56:	557d                	li	a0,-1
  if(ep){
    80204d58:	000a0d63          	beqz	s4,80204d72 <exec+0x338>
    eunlock(ep);
    80204d5c:	8552                	mv	a0,s4
    80204d5e:	00003097          	auipc	ra,0x3
    80204d62:	906080e7          	jalr	-1786(ra) # 80207664 <eunlock>
    eput(ep);
    80204d66:	8552                	mv	a0,s4
    80204d68:	00003097          	auipc	ra,0x3
    80204d6c:	94a080e7          	jalr	-1718(ra) # 802076b2 <eput>
  return -1;
    80204d70:	557d                	li	a0,-1
}
    80204d72:	22813083          	ld	ra,552(sp)
    80204d76:	22013403          	ld	s0,544(sp)
    80204d7a:	21813483          	ld	s1,536(sp)
    80204d7e:	21013903          	ld	s2,528(sp)
    80204d82:	20813983          	ld	s3,520(sp)
    80204d86:	20013a03          	ld	s4,512(sp)
    80204d8a:	7afe                	ld	s5,504(sp)
    80204d8c:	7b5e                	ld	s6,496(sp)
    80204d8e:	7bbe                	ld	s7,488(sp)
    80204d90:	7c1e                	ld	s8,480(sp)
    80204d92:	6cfe                	ld	s9,472(sp)
    80204d94:	6d5e                	ld	s10,464(sp)
    80204d96:	6dbe                	ld	s11,456(sp)
    80204d98:	23010113          	addi	sp,sp,560
    80204d9c:	8082                	ret
    80204d9e:	de943823          	sd	s1,-528(s0)
    80204da2:	bf61                	j	80204d3a <exec+0x300>
    80204da4:	de943823          	sd	s1,-528(s0)
    80204da8:	bf49                	j	80204d3a <exec+0x300>
    80204daa:	de943823          	sd	s1,-528(s0)
    80204dae:	b771                	j	80204d3a <exec+0x300>
  sz = sz1;
    80204db0:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204db4:	4a01                	li	s4,0
    80204db6:	b751                	j	80204d3a <exec+0x300>
  sz = sz1;
    80204db8:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204dbc:	4a01                	li	s4,0
    80204dbe:	bfb5                	j	80204d3a <exec+0x300>
  sz = sz1;
    80204dc0:	df943823          	sd	s9,-528(s0)
  ep = 0;
    80204dc4:	4a01                	li	s4,0
    80204dc6:	bf95                	j	80204d3a <exec+0x300>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204dc8:	df043483          	ld	s1,-528(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204dcc:	e0043783          	ld	a5,-512(s0)
    80204dd0:	0017869b          	addiw	a3,a5,1
    80204dd4:	e0d43023          	sd	a3,-512(s0)
    80204dd8:	df843783          	ld	a5,-520(s0)
    80204ddc:	0387879b          	addiw	a5,a5,56
    80204de0:	e8045703          	lhu	a4,-384(s0)
    80204de4:	d8e6dee3          	bge	a3,a4,80204b80 <exec+0x146>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204de8:	2781                	sext.w	a5,a5
    80204dea:	def43c23          	sd	a5,-520(s0)
    80204dee:	03800713          	li	a4,56
    80204df2:	86be                	mv	a3,a5
    80204df4:	de043603          	ld	a2,-544(s0)
    80204df8:	4581                	li	a1,0
    80204dfa:	8552                	mv	a0,s4
    80204dfc:	00002097          	auipc	ra,0x2
    80204e00:	f2e080e7          	jalr	-210(ra) # 80206d2a <eread>
    80204e04:	03800793          	li	a5,56
    80204e08:	f2f517e3          	bne	a0,a5,80204d36 <exec+0x2fc>
    if(ph.type != ELF_PROG_LOAD)
    80204e0c:	e1042783          	lw	a5,-496(s0)
    80204e10:	4705                	li	a4,1
    80204e12:	fae79de3          	bne	a5,a4,80204dcc <exec+0x392>
    if(ph.memsz < ph.filesz)
    80204e16:	e3843683          	ld	a3,-456(s0)
    80204e1a:	e3043783          	ld	a5,-464(s0)
    80204e1e:	f8f6e0e3          	bltu	a3,a5,80204d9e <exec+0x364>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204e22:	e2043783          	ld	a5,-480(s0)
    80204e26:	96be                	add	a3,a3,a5
    80204e28:	f6f6eee3          	bltu	a3,a5,80204da4 <exec+0x36a>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204e2c:	8626                	mv	a2,s1
    80204e2e:	85da                	mv	a1,s6
    80204e30:	e0843503          	ld	a0,-504(s0)
    80204e34:	ffffc097          	auipc	ra,0xffffc
    80204e38:	1ec080e7          	jalr	492(ra) # 80201020 <uvmalloc>
    80204e3c:	dea43823          	sd	a0,-528(s0)
    80204e40:	d52d                	beqz	a0,80204daa <exec+0x370>
    if(ph.vaddr % PGSIZE != 0)
    80204e42:	e2043c03          	ld	s8,-480(s0)
    80204e46:	dd043783          	ld	a5,-560(s0)
    80204e4a:	00fc77b3          	and	a5,s8,a5
    80204e4e:	ee0796e3          	bnez	a5,80204d3a <exec+0x300>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204e52:	e1842c83          	lw	s9,-488(s0)
    80204e56:	e3042b83          	lw	s7,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204e5a:	f60b87e3          	beqz	s7,80204dc8 <exec+0x38e>
    80204e5e:	89de                	mv	s3,s7
    80204e60:	4481                	li	s1,0
    80204e62:	b9ed                	j	80204b5c <exec+0x122>
    kvmfree(kpagetable, 0);
    80204e64:	4581                	li	a1,0
    80204e66:	855a                	mv	a0,s6
    80204e68:	ffffd097          	auipc	ra,0xffffd
    80204e6c:	80c080e7          	jalr	-2036(ra) # 80201674 <kvmfree>
  return -1;
    80204e70:	557d                	li	a0,-1
    80204e72:	b701                	j	80204d72 <exec+0x338>

0000000080204e74 <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204e74:	7179                	addi	sp,sp,-48
    80204e76:	f406                	sd	ra,40(sp)
    80204e78:	f022                	sd	s0,32(sp)
    80204e7a:	ec26                	sd	s1,24(sp)
    80204e7c:	e84a                	sd	s2,16(sp)
    80204e7e:	1800                	addi	s0,sp,48
    80204e80:	892e                	mv	s2,a1
    80204e82:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204e84:	fdc40593          	addi	a1,s0,-36
    80204e88:	ffffe097          	auipc	ra,0xffffe
    80204e8c:	486080e7          	jalr	1158(ra) # 8020330e <argint>
    80204e90:	04054063          	bltz	a0,80204ed0 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204e94:	fdc42703          	lw	a4,-36(s0)
    80204e98:	47bd                	li	a5,15
    80204e9a:	02e7ed63          	bltu	a5,a4,80204ed4 <argfd+0x60>
    80204e9e:	ffffd097          	auipc	ra,0xffffd
    80204ea2:	d30080e7          	jalr	-720(ra) # 80201bce <myproc>
    80204ea6:	fdc42703          	lw	a4,-36(s0)
    80204eaa:	01a70793          	addi	a5,a4,26 # fffffffffffff01a <ebss_clear+0xffffffff7fdcc01a>
    80204eae:	078e                	slli	a5,a5,0x3
    80204eb0:	953e                	add	a0,a0,a5
    80204eb2:	651c                	ld	a5,8(a0)
    80204eb4:	c395                	beqz	a5,80204ed8 <argfd+0x64>
    return -1;
  if(pfd)
    80204eb6:	00090463          	beqz	s2,80204ebe <argfd+0x4a>
    *pfd = fd;
    80204eba:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204ebe:	4501                	li	a0,0
  if(pf)
    80204ec0:	c091                	beqz	s1,80204ec4 <argfd+0x50>
    *pf = f;
    80204ec2:	e09c                	sd	a5,0(s1)
}
    80204ec4:	70a2                	ld	ra,40(sp)
    80204ec6:	7402                	ld	s0,32(sp)
    80204ec8:	64e2                	ld	s1,24(sp)
    80204eca:	6942                	ld	s2,16(sp)
    80204ecc:	6145                	addi	sp,sp,48
    80204ece:	8082                	ret
    return -1;
    80204ed0:	557d                	li	a0,-1
    80204ed2:	bfcd                	j	80204ec4 <argfd+0x50>
    return -1;
    80204ed4:	557d                	li	a0,-1
    80204ed6:	b7fd                	j	80204ec4 <argfd+0x50>
    80204ed8:	557d                	li	a0,-1
    80204eda:	b7ed                	j	80204ec4 <argfd+0x50>

0000000080204edc <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204edc:	1101                	addi	sp,sp,-32
    80204ede:	ec06                	sd	ra,24(sp)
    80204ee0:	e822                	sd	s0,16(sp)
    80204ee2:	e426                	sd	s1,8(sp)
    80204ee4:	1000                	addi	s0,sp,32
    80204ee6:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204ee8:	ffffd097          	auipc	ra,0xffffd
    80204eec:	ce6080e7          	jalr	-794(ra) # 80201bce <myproc>
    80204ef0:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204ef2:	0d850793          	addi	a5,a0,216
    80204ef6:	4501                	li	a0,0
    80204ef8:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    80204efa:	6398                	ld	a4,0(a5)
    80204efc:	cb19                	beqz	a4,80204f12 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    80204efe:	2505                	addiw	a0,a0,1
    80204f00:	07a1                	addi	a5,a5,8
    80204f02:	fed51ce3          	bne	a0,a3,80204efa <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204f06:	557d                	li	a0,-1
}
    80204f08:	60e2                	ld	ra,24(sp)
    80204f0a:	6442                	ld	s0,16(sp)
    80204f0c:	64a2                	ld	s1,8(sp)
    80204f0e:	6105                	addi	sp,sp,32
    80204f10:	8082                	ret
      p->ofile[fd] = f;
    80204f12:	01a50793          	addi	a5,a0,26
    80204f16:	078e                	slli	a5,a5,0x3
    80204f18:	963e                	add	a2,a2,a5
    80204f1a:	e604                	sd	s1,8(a2)
      return fd;
    80204f1c:	b7f5                	j	80204f08 <fdalloc+0x2c>

0000000080204f1e <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    80204f1e:	7109                	addi	sp,sp,-384
    80204f20:	fe86                	sd	ra,376(sp)
    80204f22:	faa2                	sd	s0,368(sp)
    80204f24:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    80204f26:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204f2a:	e8440693          	addi	a3,s0,-380
    80204f2e:	04000613          	li	a2,64
    80204f32:	e8840593          	addi	a1,s0,-376
    80204f36:	00003097          	auipc	ra,0x3
    80204f3a:	8e2080e7          	jalr	-1822(ra) # 80207818 <enext>
  return ret == -1;
    80204f3e:	0505                	addi	a0,a0,1
}
    80204f40:	00153513          	seqz	a0,a0
    80204f44:	70f6                	ld	ra,376(sp)
    80204f46:	7456                	ld	s0,368(sp)
    80204f48:	6119                	addi	sp,sp,384
    80204f4a:	8082                	ret

0000000080204f4c <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80204f4c:	7179                	addi	sp,sp,-48
    80204f4e:	f406                	sd	ra,40(sp)
    80204f50:	f022                	sd	s0,32(sp)
    80204f52:	ec26                	sd	s1,24(sp)
    80204f54:	e84a                	sd	s2,16(sp)
    80204f56:	e44e                	sd	s3,8(sp)
    80204f58:	1800                	addi	s0,sp,48
    80204f5a:	84ae                	mv	s1,a1
    80204f5c:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80204f5e:	c931                	beqz	a0,80204fb2 <get_abspath+0x66>
    80204f60:	89aa                	mv	s3,a0
    80204f62:	12053503          	ld	a0,288(a0)
    80204f66:	c531                	beqz	a0,80204fb2 <get_abspath+0x66>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204f68:	00000097          	auipc	ra,0x0
    80204f6c:	fe4080e7          	jalr	-28(ra) # 80204f4c <get_abspath>
    80204f70:	06054863          	bltz	a0,80204fe0 <get_abspath+0x94>
    int len = strlen(buf);
    80204f74:	8526                	mv	a0,s1
    80204f76:	ffffc097          	auipc	ra,0xffffc
    80204f7a:	970080e7          	jalr	-1680(ra) # 802008e6 <strlen>
    80204f7e:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    80204f80:	4705                	li	a4,1
    80204f82:	00a75e63          	bge	a4,a0,80204f9e <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    80204f86:	2505                	addiw	a0,a0,1
    80204f88:	05255e63          	bge	a0,s2,80204fe4 <get_abspath+0x98>
        buf[len++] = '/';
    80204f8c:	97a6                	add	a5,a5,s1
    80204f8e:	02f00713          	li	a4,47
    80204f92:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    80204f96:	00a487b3          	add	a5,s1,a0
    80204f9a:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80204f9e:	40a9063b          	subw	a2,s2,a0
    80204fa2:	85ce                	mv	a1,s3
    80204fa4:	9526                	add	a0,a0,s1
    80204fa6:	ffffc097          	auipc	ra,0xffffc
    80204faa:	90e080e7          	jalr	-1778(ra) # 802008b4 <safestrcpy>
    return 0;
    80204fae:	4501                	li	a0,0
    80204fb0:	a839                	j	80204fce <get_abspath+0x82>
        if (size < 2) return -1;
    80204fb2:	4785                	li	a5,1
    80204fb4:	0327d463          	bge	a5,s2,80204fdc <get_abspath+0x90>
        strncpy(buf, "/", size);
    80204fb8:	864a                	mv	a2,s2
    80204fba:	00005597          	auipc	a1,0x5
    80204fbe:	67658593          	addi	a1,a1,1654 # 8020a630 <digits+0x2b0>
    80204fc2:	8526                	mv	a0,s1
    80204fc4:	ffffc097          	auipc	ra,0xffffc
    80204fc8:	8b2080e7          	jalr	-1870(ra) # 80200876 <strncpy>
        return 0;
    80204fcc:	4501                	li	a0,0
}
    80204fce:	70a2                	ld	ra,40(sp)
    80204fd0:	7402                	ld	s0,32(sp)
    80204fd2:	64e2                	ld	s1,24(sp)
    80204fd4:	6942                	ld	s2,16(sp)
    80204fd6:	69a2                	ld	s3,8(sp)
    80204fd8:	6145                	addi	sp,sp,48
    80204fda:	8082                	ret
        if (size < 2) return -1;
    80204fdc:	557d                	li	a0,-1
    80204fde:	bfc5                	j	80204fce <get_abspath+0x82>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204fe0:	557d                	li	a0,-1
    80204fe2:	b7f5                	j	80204fce <get_abspath+0x82>
        if (len + 1 >= size) return -1;
    80204fe4:	557d                	li	a0,-1
    80204fe6:	b7e5                	j	80204fce <get_abspath+0x82>

0000000080204fe8 <sys_dup>:
{
    80204fe8:	7179                	addi	sp,sp,-48
    80204fea:	f406                	sd	ra,40(sp)
    80204fec:	f022                	sd	s0,32(sp)
    80204fee:	ec26                	sd	s1,24(sp)
    80204ff0:	e84a                	sd	s2,16(sp)
    80204ff2:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80204ff4:	fd840613          	addi	a2,s0,-40
    80204ff8:	4581                	li	a1,0
    80204ffa:	4501                	li	a0,0
    80204ffc:	00000097          	auipc	ra,0x0
    80205000:	e78080e7          	jalr	-392(ra) # 80204e74 <argfd>
    return -1;
    80205004:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    80205006:	02054363          	bltz	a0,8020502c <sys_dup+0x44>
  if((fd=fdalloc(f)) < 0)
    8020500a:	fd843903          	ld	s2,-40(s0)
    8020500e:	854a                	mv	a0,s2
    80205010:	00000097          	auipc	ra,0x0
    80205014:	ecc080e7          	jalr	-308(ra) # 80204edc <fdalloc>
    80205018:	84aa                	mv	s1,a0
    return -1;
    8020501a:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    8020501c:	00054863          	bltz	a0,8020502c <sys_dup+0x44>
  filedup(f);
    80205020:	854a                	mv	a0,s2
    80205022:	fffff097          	auipc	ra,0xfffff
    80205026:	304080e7          	jalr	772(ra) # 80204326 <filedup>
  return fd;
    8020502a:	87a6                	mv	a5,s1
}
    8020502c:	853e                	mv	a0,a5
    8020502e:	70a2                	ld	ra,40(sp)
    80205030:	7402                	ld	s0,32(sp)
    80205032:	64e2                	ld	s1,24(sp)
    80205034:	6942                	ld	s2,16(sp)
    80205036:	6145                	addi	sp,sp,48
    80205038:	8082                	ret

000000008020503a <sys_dup2>:
{
    8020503a:	7179                	addi	sp,sp,-48
    8020503c:	f406                	sd	ra,40(sp)
    8020503e:	f022                	sd	s0,32(sp)
    80205040:	ec26                	sd	s1,24(sp)
    80205042:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80205044:	ffffd097          	auipc	ra,0xffffd
    80205048:	b8a080e7          	jalr	-1142(ra) # 80201bce <myproc>
    8020504c:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    8020504e:	fd040613          	addi	a2,s0,-48
    80205052:	fdc40593          	addi	a1,s0,-36
    80205056:	4501                	li	a0,0
    80205058:	00000097          	auipc	ra,0x0
    8020505c:	e1c080e7          	jalr	-484(ra) # 80204e74 <argfd>
    return -1;
    80205060:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205062:	06054063          	bltz	a0,802050c2 <sys_dup2+0x88>
    80205066:	fd840593          	addi	a1,s0,-40
    8020506a:	4505                	li	a0,1
    8020506c:	ffffe097          	auipc	ra,0xffffe
    80205070:	2a2080e7          	jalr	674(ra) # 8020330e <argint>
    80205074:	04054f63          	bltz	a0,802050d2 <sys_dup2+0x98>
  if(newfd < 0 || newfd >= NOFILE)
    80205078:	fd842783          	lw	a5,-40(s0)
    8020507c:	0007861b          	sext.w	a2,a5
    80205080:	46bd                	li	a3,15
    return -1;
    80205082:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    80205084:	02c6ef63          	bltu	a3,a2,802050c2 <sys_dup2+0x88>
  if(oldfd == newfd)
    80205088:	fdc42703          	lw	a4,-36(s0)
    8020508c:	04f70163          	beq	a4,a5,802050ce <sys_dup2+0x94>
  if(p->ofile[newfd]){
    80205090:	078e                	slli	a5,a5,0x3
    80205092:	97a6                	add	a5,a5,s1
    80205094:	6fe8                	ld	a0,216(a5)
    80205096:	c519                	beqz	a0,802050a4 <sys_dup2+0x6a>
    p->ofile[newfd] = 0;
    80205098:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    8020509c:	fffff097          	auipc	ra,0xfffff
    802050a0:	2dc080e7          	jalr	732(ra) # 80204378 <fileclose>
  p->ofile[newfd] = f;
    802050a4:	fd043503          	ld	a0,-48(s0)
    802050a8:	fd842703          	lw	a4,-40(s0)
    802050ac:	0769                	addi	a4,a4,26
    802050ae:	070e                	slli	a4,a4,0x3
    802050b0:	00e487b3          	add	a5,s1,a4
    802050b4:	e788                	sd	a0,8(a5)
  filedup(f);
    802050b6:	fffff097          	auipc	ra,0xfffff
    802050ba:	270080e7          	jalr	624(ra) # 80204326 <filedup>
  return newfd;
    802050be:	fd842703          	lw	a4,-40(s0)
}
    802050c2:	853a                	mv	a0,a4
    802050c4:	70a2                	ld	ra,40(sp)
    802050c6:	7402                	ld	s0,32(sp)
    802050c8:	64e2                	ld	s1,24(sp)
    802050ca:	6145                	addi	sp,sp,48
    802050cc:	8082                	ret
    return newfd;
    802050ce:	873e                	mv	a4,a5
    802050d0:	bfcd                	j	802050c2 <sys_dup2+0x88>
    return -1;
    802050d2:	577d                	li	a4,-1
    802050d4:	b7fd                	j	802050c2 <sys_dup2+0x88>

00000000802050d6 <sys_dup3>:
{
    802050d6:	7179                	addi	sp,sp,-48
    802050d8:	f406                	sd	ra,40(sp)
    802050da:	f022                	sd	s0,32(sp)
    802050dc:	ec26                	sd	s1,24(sp)
    802050de:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802050e0:	ffffd097          	auipc	ra,0xffffd
    802050e4:	aee080e7          	jalr	-1298(ra) # 80201bce <myproc>
    802050e8:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802050ea:	fd040613          	addi	a2,s0,-48
    802050ee:	fdc40593          	addi	a1,s0,-36
    802050f2:	4501                	li	a0,0
    802050f4:	00000097          	auipc	ra,0x0
    802050f8:	d80080e7          	jalr	-640(ra) # 80204e74 <argfd>
    return -1;
    802050fc:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802050fe:	06054063          	bltz	a0,8020515e <sys_dup3+0x88>
    80205102:	fd840593          	addi	a1,s0,-40
    80205106:	4505                	li	a0,1
    80205108:	ffffe097          	auipc	ra,0xffffe
    8020510c:	206080e7          	jalr	518(ra) # 8020330e <argint>
    80205110:	04054d63          	bltz	a0,8020516a <sys_dup3+0x94>
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    80205114:	fd842783          	lw	a5,-40(s0)
    80205118:	0007861b          	sext.w	a2,a5
    8020511c:	46bd                	li	a3,15
    return -1;
    8020511e:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    80205120:	02c6ef63          	bltu	a3,a2,8020515e <sys_dup3+0x88>
    80205124:	fdc42703          	lw	a4,-36(s0)
    80205128:	04f70363          	beq	a4,a5,8020516e <sys_dup3+0x98>
  if(p->ofile[newfd]) {
    8020512c:	078e                	slli	a5,a5,0x3
    8020512e:	97a6                	add	a5,a5,s1
    80205130:	6fe8                	ld	a0,216(a5)
    80205132:	c519                	beqz	a0,80205140 <sys_dup3+0x6a>
    p->ofile[newfd] = 0;
    80205134:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    80205138:	fffff097          	auipc	ra,0xfffff
    8020513c:	240080e7          	jalr	576(ra) # 80204378 <fileclose>
  p->ofile[newfd] = f;
    80205140:	fd043503          	ld	a0,-48(s0)
    80205144:	fd842703          	lw	a4,-40(s0)
    80205148:	0769                	addi	a4,a4,26
    8020514a:	070e                	slli	a4,a4,0x3
    8020514c:	00e487b3          	add	a5,s1,a4
    80205150:	e788                	sd	a0,8(a5)
  filedup(f);
    80205152:	fffff097          	auipc	ra,0xfffff
    80205156:	1d4080e7          	jalr	468(ra) # 80204326 <filedup>
  return newfd;
    8020515a:	fd842703          	lw	a4,-40(s0)
}
    8020515e:	853a                	mv	a0,a4
    80205160:	70a2                	ld	ra,40(sp)
    80205162:	7402                	ld	s0,32(sp)
    80205164:	64e2                	ld	s1,24(sp)
    80205166:	6145                	addi	sp,sp,48
    80205168:	8082                	ret
    return -1;
    8020516a:	577d                	li	a4,-1
    8020516c:	bfcd                	j	8020515e <sys_dup3+0x88>
    return -1;
    8020516e:	577d                	li	a4,-1
    80205170:	b7fd                	j	8020515e <sys_dup3+0x88>

0000000080205172 <sys_read>:
{
    80205172:	7179                	addi	sp,sp,-48
    80205174:	f406                	sd	ra,40(sp)
    80205176:	f022                	sd	s0,32(sp)
    80205178:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020517a:	fe840613          	addi	a2,s0,-24
    8020517e:	4581                	li	a1,0
    80205180:	4501                	li	a0,0
    80205182:	00000097          	auipc	ra,0x0
    80205186:	cf2080e7          	jalr	-782(ra) # 80204e74 <argfd>
    return -1;
    8020518a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020518c:	04054163          	bltz	a0,802051ce <sys_read+0x5c>
    80205190:	fe440593          	addi	a1,s0,-28
    80205194:	4509                	li	a0,2
    80205196:	ffffe097          	auipc	ra,0xffffe
    8020519a:	178080e7          	jalr	376(ra) # 8020330e <argint>
    return -1;
    8020519e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051a0:	02054763          	bltz	a0,802051ce <sys_read+0x5c>
    802051a4:	fd840593          	addi	a1,s0,-40
    802051a8:	4505                	li	a0,1
    802051aa:	ffffe097          	auipc	ra,0xffffe
    802051ae:	1c6080e7          	jalr	454(ra) # 80203370 <argaddr>
    return -1;
    802051b2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051b4:	00054d63          	bltz	a0,802051ce <sys_read+0x5c>
  return fileread(f, p, n);
    802051b8:	fe442603          	lw	a2,-28(s0)
    802051bc:	fd843583          	ld	a1,-40(s0)
    802051c0:	fe843503          	ld	a0,-24(s0)
    802051c4:	fffff097          	auipc	ra,0xfffff
    802051c8:	2ce080e7          	jalr	718(ra) # 80204492 <fileread>
    802051cc:	87aa                	mv	a5,a0
}
    802051ce:	853e                	mv	a0,a5
    802051d0:	70a2                	ld	ra,40(sp)
    802051d2:	7402                	ld	s0,32(sp)
    802051d4:	6145                	addi	sp,sp,48
    802051d6:	8082                	ret

00000000802051d8 <sys_write>:
{
    802051d8:	7179                	addi	sp,sp,-48
    802051da:	f406                	sd	ra,40(sp)
    802051dc:	f022                	sd	s0,32(sp)
    802051de:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051e0:	fe840613          	addi	a2,s0,-24
    802051e4:	4581                	li	a1,0
    802051e6:	4501                	li	a0,0
    802051e8:	00000097          	auipc	ra,0x0
    802051ec:	c8c080e7          	jalr	-884(ra) # 80204e74 <argfd>
    return -1;
    802051f0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051f2:	04054163          	bltz	a0,80205234 <sys_write+0x5c>
    802051f6:	fe440593          	addi	a1,s0,-28
    802051fa:	4509                	li	a0,2
    802051fc:	ffffe097          	auipc	ra,0xffffe
    80205200:	112080e7          	jalr	274(ra) # 8020330e <argint>
    return -1;
    80205204:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205206:	02054763          	bltz	a0,80205234 <sys_write+0x5c>
    8020520a:	fd840593          	addi	a1,s0,-40
    8020520e:	4505                	li	a0,1
    80205210:	ffffe097          	auipc	ra,0xffffe
    80205214:	160080e7          	jalr	352(ra) # 80203370 <argaddr>
    return -1;
    80205218:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020521a:	00054d63          	bltz	a0,80205234 <sys_write+0x5c>
  return filewrite(f, p, n);
    8020521e:	fe442603          	lw	a2,-28(s0)
    80205222:	fd843583          	ld	a1,-40(s0)
    80205226:	fe843503          	ld	a0,-24(s0)
    8020522a:	fffff097          	auipc	ra,0xfffff
    8020522e:	32a080e7          	jalr	810(ra) # 80204554 <filewrite>
    80205232:	87aa                	mv	a5,a0
}
    80205234:	853e                	mv	a0,a5
    80205236:	70a2                	ld	ra,40(sp)
    80205238:	7402                	ld	s0,32(sp)
    8020523a:	6145                	addi	sp,sp,48
    8020523c:	8082                	ret

000000008020523e <sys_close>:
{
    8020523e:	1101                	addi	sp,sp,-32
    80205240:	ec06                	sd	ra,24(sp)
    80205242:	e822                	sd	s0,16(sp)
    80205244:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80205246:	fe040613          	addi	a2,s0,-32
    8020524a:	fec40593          	addi	a1,s0,-20
    8020524e:	4501                	li	a0,0
    80205250:	00000097          	auipc	ra,0x0
    80205254:	c24080e7          	jalr	-988(ra) # 80204e74 <argfd>
    return -1;
    80205258:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    8020525a:	02054463          	bltz	a0,80205282 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    8020525e:	ffffd097          	auipc	ra,0xffffd
    80205262:	970080e7          	jalr	-1680(ra) # 80201bce <myproc>
    80205266:	fec42783          	lw	a5,-20(s0)
    8020526a:	07e9                	addi	a5,a5,26
    8020526c:	078e                	slli	a5,a5,0x3
    8020526e:	953e                	add	a0,a0,a5
    80205270:	00053423          	sd	zero,8(a0)
  fileclose(f);
    80205274:	fe043503          	ld	a0,-32(s0)
    80205278:	fffff097          	auipc	ra,0xfffff
    8020527c:	100080e7          	jalr	256(ra) # 80204378 <fileclose>
  return 0;
    80205280:	4781                	li	a5,0
}
    80205282:	853e                	mv	a0,a5
    80205284:	60e2                	ld	ra,24(sp)
    80205286:	6442                	ld	s0,16(sp)
    80205288:	6105                	addi	sp,sp,32
    8020528a:	8082                	ret

000000008020528c <sys_fstat>:
{
    8020528c:	1101                	addi	sp,sp,-32
    8020528e:	ec06                	sd	ra,24(sp)
    80205290:	e822                	sd	s0,16(sp)
    80205292:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205294:	fe840613          	addi	a2,s0,-24
    80205298:	4581                	li	a1,0
    8020529a:	4501                	li	a0,0
    8020529c:	00000097          	auipc	ra,0x0
    802052a0:	bd8080e7          	jalr	-1064(ra) # 80204e74 <argfd>
    return -1;
    802052a4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052a6:	02054563          	bltz	a0,802052d0 <sys_fstat+0x44>
    802052aa:	fe040593          	addi	a1,s0,-32
    802052ae:	4505                	li	a0,1
    802052b0:	ffffe097          	auipc	ra,0xffffe
    802052b4:	0c0080e7          	jalr	192(ra) # 80203370 <argaddr>
    return -1;
    802052b8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052ba:	00054b63          	bltz	a0,802052d0 <sys_fstat+0x44>
  return filestat(f, st);
    802052be:	fe043583          	ld	a1,-32(s0)
    802052c2:	fe843503          	ld	a0,-24(s0)
    802052c6:	fffff097          	auipc	ra,0xfffff
    802052ca:	168080e7          	jalr	360(ra) # 8020442e <filestat>
    802052ce:	87aa                	mv	a5,a0
}
    802052d0:	853e                	mv	a0,a5
    802052d2:	60e2                	ld	ra,24(sp)
    802052d4:	6442                	ld	s0,16(sp)
    802052d6:	6105                	addi	sp,sp,32
    802052d8:	8082                	ret

00000000802052da <create>:
{
    802052da:	7169                	addi	sp,sp,-304
    802052dc:	f606                	sd	ra,296(sp)
    802052de:	f222                	sd	s0,288(sp)
    802052e0:	ee26                	sd	s1,280(sp)
    802052e2:	ea4a                	sd	s2,272(sp)
    802052e4:	e64e                	sd	s3,264(sp)
    802052e6:	1a00                	addi	s0,sp,304
    802052e8:	892e                	mv	s2,a1
  if((dp = enameparent(path, name)) == NULL)
    802052ea:	ed040593          	addi	a1,s0,-304
    802052ee:	00003097          	auipc	ra,0x3
    802052f2:	aec080e7          	jalr	-1300(ra) # 80207dda <enameparent>
    802052f6:	84aa                	mv	s1,a0
    802052f8:	c945                	beqz	a0,802053a8 <create+0xce>
  elock(dp);
    802052fa:	00002097          	auipc	ra,0x2
    802052fe:	334080e7          	jalr	820(ra) # 8020762e <elock>
  if (type == T_DIR) {
    80205302:	fff90613          	addi	a2,s2,-1
    80205306:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    8020530a:	0046161b          	slliw	a2,a2,0x4
    8020530e:	ed040593          	addi	a1,s0,-304
    80205312:	8526                	mv	a0,s1
    80205314:	00002097          	auipc	ra,0x2
    80205318:	7ec080e7          	jalr	2028(ra) # 80207b00 <ealloc>
    8020531c:	89aa                	mv	s3,a0
    8020531e:	c529                	beqz	a0,80205368 <create+0x8e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205320:	0009079b          	sext.w	a5,s2
    80205324:	4705                	li	a4,1
    80205326:	04e78c63          	beq	a5,a4,8020537e <create+0xa4>
    8020532a:	2901                	sext.w	s2,s2
    8020532c:	4789                	li	a5,2
    8020532e:	00f91663          	bne	s2,a5,8020533a <create+0x60>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80205332:	10054783          	lbu	a5,256(a0)
    80205336:	8bc1                	andi	a5,a5,16
    80205338:	e7b9                	bnez	a5,80205386 <create+0xac>
  eunlock(dp);
    8020533a:	8526                	mv	a0,s1
    8020533c:	00002097          	auipc	ra,0x2
    80205340:	328080e7          	jalr	808(ra) # 80207664 <eunlock>
  eput(dp);
    80205344:	8526                	mv	a0,s1
    80205346:	00002097          	auipc	ra,0x2
    8020534a:	36c080e7          	jalr	876(ra) # 802076b2 <eput>
  elock(ep);
    8020534e:	854e                	mv	a0,s3
    80205350:	00002097          	auipc	ra,0x2
    80205354:	2de080e7          	jalr	734(ra) # 8020762e <elock>
}
    80205358:	854e                	mv	a0,s3
    8020535a:	70b2                	ld	ra,296(sp)
    8020535c:	7412                	ld	s0,288(sp)
    8020535e:	64f2                	ld	s1,280(sp)
    80205360:	6952                	ld	s2,272(sp)
    80205362:	69b2                	ld	s3,264(sp)
    80205364:	6155                	addi	sp,sp,304
    80205366:	8082                	ret
    eunlock(dp);
    80205368:	8526                	mv	a0,s1
    8020536a:	00002097          	auipc	ra,0x2
    8020536e:	2fa080e7          	jalr	762(ra) # 80207664 <eunlock>
    eput(dp);
    80205372:	8526                	mv	a0,s1
    80205374:	00002097          	auipc	ra,0x2
    80205378:	33e080e7          	jalr	830(ra) # 802076b2 <eput>
    return NULL;
    8020537c:	bff1                	j	80205358 <create+0x7e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020537e:	10054783          	lbu	a5,256(a0)
    80205382:	8bc1                	andi	a5,a5,16
    80205384:	fbdd                	bnez	a5,8020533a <create+0x60>
    eunlock(dp);
    80205386:	8526                	mv	a0,s1
    80205388:	00002097          	auipc	ra,0x2
    8020538c:	2dc080e7          	jalr	732(ra) # 80207664 <eunlock>
    eput(ep);
    80205390:	854e                	mv	a0,s3
    80205392:	00002097          	auipc	ra,0x2
    80205396:	320080e7          	jalr	800(ra) # 802076b2 <eput>
    eput(dp);
    8020539a:	8526                	mv	a0,s1
    8020539c:	00002097          	auipc	ra,0x2
    802053a0:	316080e7          	jalr	790(ra) # 802076b2 <eput>
    return NULL;
    802053a4:	4981                	li	s3,0
    802053a6:	bf4d                	j	80205358 <create+0x7e>
    return NULL;
    802053a8:	89aa                	mv	s3,a0
    802053aa:	b77d                	j	80205358 <create+0x7e>

00000000802053ac <sys_open>:
{
    802053ac:	7129                	addi	sp,sp,-320
    802053ae:	fe06                	sd	ra,312(sp)
    802053b0:	fa22                	sd	s0,304(sp)
    802053b2:	f626                	sd	s1,296(sp)
    802053b4:	f24a                	sd	s2,288(sp)
    802053b6:	ee4e                	sd	s3,280(sp)
    802053b8:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053ba:	10400613          	li	a2,260
    802053be:	ec840593          	addi	a1,s0,-312
    802053c2:	4501                	li	a0,0
    802053c4:	ffffe097          	auipc	ra,0xffffe
    802053c8:	fce080e7          	jalr	-50(ra) # 80203392 <argstr>
    802053cc:	87aa                	mv	a5,a0
    return -1;
    802053ce:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053d0:	0807ce63          	bltz	a5,8020546c <sys_open+0xc0>
    802053d4:	ec440593          	addi	a1,s0,-316
    802053d8:	4505                	li	a0,1
    802053da:	ffffe097          	auipc	ra,0xffffe
    802053de:	f34080e7          	jalr	-204(ra) # 8020330e <argint>
    802053e2:	0e054163          	bltz	a0,802054c4 <sys_open+0x118>
  if(omode & O_CREATE){
    802053e6:	ec442603          	lw	a2,-316(s0)
    802053ea:	20067793          	andi	a5,a2,512
    802053ee:	c7d1                	beqz	a5,8020547a <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802053f0:	4589                	li	a1,2
    802053f2:	ec840513          	addi	a0,s0,-312
    802053f6:	00000097          	auipc	ra,0x0
    802053fa:	ee4080e7          	jalr	-284(ra) # 802052da <create>
    802053fe:	892a                	mv	s2,a0
    if(ep == NULL){
    80205400:	c561                	beqz	a0,802054c8 <sys_open+0x11c>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205402:	fffff097          	auipc	ra,0xfffff
    80205406:	eba080e7          	jalr	-326(ra) # 802042bc <filealloc>
    8020540a:	89aa                	mv	s3,a0
    8020540c:	c579                	beqz	a0,802054da <sys_open+0x12e>
    8020540e:	00000097          	auipc	ra,0x0
    80205412:	ace080e7          	jalr	-1330(ra) # 80204edc <fdalloc>
    80205416:	84aa                	mv	s1,a0
    80205418:	0a054c63          	bltz	a0,802054d0 <sys_open+0x124>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    8020541c:	10094783          	lbu	a5,256(s2)
    80205420:	8bc1                	andi	a5,a5,16
    80205422:	e791                	bnez	a5,8020542e <sys_open+0x82>
    80205424:	ec442783          	lw	a5,-316(s0)
    80205428:	4007f793          	andi	a5,a5,1024
    8020542c:	e7d1                	bnez	a5,802054b8 <sys_open+0x10c>
  f->type = FD_ENTRY;
    8020542e:	4789                	li	a5,2
    80205430:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80205434:	ec442783          	lw	a5,-316(s0)
    80205438:	0047f693          	andi	a3,a5,4
    8020543c:	4701                	li	a4,0
    8020543e:	c299                	beqz	a3,80205444 <sys_open+0x98>
    80205440:	10892703          	lw	a4,264(s2)
    80205444:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80205448:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    8020544c:	0017c713          	xori	a4,a5,1
    80205450:	8b05                	andi	a4,a4,1
    80205452:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205456:	8b8d                	andi	a5,a5,3
    80205458:	00f037b3          	snez	a5,a5
    8020545c:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205460:	854a                	mv	a0,s2
    80205462:	00002097          	auipc	ra,0x2
    80205466:	202080e7          	jalr	514(ra) # 80207664 <eunlock>
  return fd;
    8020546a:	8526                	mv	a0,s1
}
    8020546c:	70f2                	ld	ra,312(sp)
    8020546e:	7452                	ld	s0,304(sp)
    80205470:	74b2                	ld	s1,296(sp)
    80205472:	7912                	ld	s2,288(sp)
    80205474:	69f2                	ld	s3,280(sp)
    80205476:	6131                	addi	sp,sp,320
    80205478:	8082                	ret
    if((ep = ename(path)) == NULL){
    8020547a:	ec840513          	addi	a0,s0,-312
    8020547e:	00003097          	auipc	ra,0x3
    80205482:	93e080e7          	jalr	-1730(ra) # 80207dbc <ename>
    80205486:	892a                	mv	s2,a0
    80205488:	c131                	beqz	a0,802054cc <sys_open+0x120>
    elock(ep);
    8020548a:	00002097          	auipc	ra,0x2
    8020548e:	1a4080e7          	jalr	420(ra) # 8020762e <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80205492:	10094783          	lbu	a5,256(s2)
    80205496:	8bc1                	andi	a5,a5,16
    80205498:	d7ad                	beqz	a5,80205402 <sys_open+0x56>
    8020549a:	ec442783          	lw	a5,-316(s0)
    8020549e:	d3b5                	beqz	a5,80205402 <sys_open+0x56>
      eunlock(ep);
    802054a0:	854a                	mv	a0,s2
    802054a2:	00002097          	auipc	ra,0x2
    802054a6:	1c2080e7          	jalr	450(ra) # 80207664 <eunlock>
      eput(ep);
    802054aa:	854a                	mv	a0,s2
    802054ac:	00002097          	auipc	ra,0x2
    802054b0:	206080e7          	jalr	518(ra) # 802076b2 <eput>
      return -1;
    802054b4:	557d                	li	a0,-1
    802054b6:	bf5d                	j	8020546c <sys_open+0xc0>
    etrunc(ep);
    802054b8:	854a                	mv	a0,s2
    802054ba:	00002097          	auipc	ra,0x2
    802054be:	10a080e7          	jalr	266(ra) # 802075c4 <etrunc>
    802054c2:	b7b5                	j	8020542e <sys_open+0x82>
    return -1;
    802054c4:	557d                	li	a0,-1
    802054c6:	b75d                	j	8020546c <sys_open+0xc0>
      return -1;
    802054c8:	557d                	li	a0,-1
    802054ca:	b74d                	j	8020546c <sys_open+0xc0>
      return -1;
    802054cc:	557d                	li	a0,-1
    802054ce:	bf79                	j	8020546c <sys_open+0xc0>
      fileclose(f);
    802054d0:	854e                	mv	a0,s3
    802054d2:	fffff097          	auipc	ra,0xfffff
    802054d6:	ea6080e7          	jalr	-346(ra) # 80204378 <fileclose>
    eunlock(ep);
    802054da:	854a                	mv	a0,s2
    802054dc:	00002097          	auipc	ra,0x2
    802054e0:	188080e7          	jalr	392(ra) # 80207664 <eunlock>
    eput(ep);
    802054e4:	854a                	mv	a0,s2
    802054e6:	00002097          	auipc	ra,0x2
    802054ea:	1cc080e7          	jalr	460(ra) # 802076b2 <eput>
    return -1;
    802054ee:	557d                	li	a0,-1
    802054f0:	bfb5                	j	8020546c <sys_open+0xc0>

00000000802054f2 <sys_mkdir>:
{
    802054f2:	7169                	addi	sp,sp,-304
    802054f4:	f606                	sd	ra,296(sp)
    802054f6:	f222                	sd	s0,288(sp)
    802054f8:	ee26                	sd	s1,280(sp)
    802054fa:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802054fc:	10400613          	li	a2,260
    80205500:	ed840593          	addi	a1,s0,-296
    80205504:	4501                	li	a0,0
    80205506:	ffffe097          	auipc	ra,0xffffe
    8020550a:	e8c080e7          	jalr	-372(ra) # 80203392 <argstr>
    return -1;
    8020550e:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80205510:	02054663          	bltz	a0,8020553c <sys_mkdir+0x4a>
    80205514:	4601                	li	a2,0
    80205516:	4585                	li	a1,1
    80205518:	ed840513          	addi	a0,s0,-296
    8020551c:	00000097          	auipc	ra,0x0
    80205520:	dbe080e7          	jalr	-578(ra) # 802052da <create>
    80205524:	84aa                	mv	s1,a0
    80205526:	c10d                	beqz	a0,80205548 <sys_mkdir+0x56>
  eunlock(ep);
    80205528:	00002097          	auipc	ra,0x2
    8020552c:	13c080e7          	jalr	316(ra) # 80207664 <eunlock>
  eput(ep);
    80205530:	8526                	mv	a0,s1
    80205532:	00002097          	auipc	ra,0x2
    80205536:	180080e7          	jalr	384(ra) # 802076b2 <eput>
  return 0;
    8020553a:	4781                	li	a5,0
}
    8020553c:	853e                	mv	a0,a5
    8020553e:	70b2                	ld	ra,296(sp)
    80205540:	7412                	ld	s0,288(sp)
    80205542:	64f2                	ld	s1,280(sp)
    80205544:	6155                	addi	sp,sp,304
    80205546:	8082                	ret
    return -1;
    80205548:	57fd                	li	a5,-1
    8020554a:	bfcd                	j	8020553c <sys_mkdir+0x4a>

000000008020554c <sys_chdir>:
{
    8020554c:	7169                	addi	sp,sp,-304
    8020554e:	f606                	sd	ra,296(sp)
    80205550:	f222                	sd	s0,288(sp)
    80205552:	ee26                	sd	s1,280(sp)
    80205554:	ea4a                	sd	s2,272(sp)
    80205556:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    80205558:	ffffc097          	auipc	ra,0xffffc
    8020555c:	676080e7          	jalr	1654(ra) # 80201bce <myproc>
    80205560:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205562:	10400613          	li	a2,260
    80205566:	ed840593          	addi	a1,s0,-296
    8020556a:	4501                	li	a0,0
    8020556c:	ffffe097          	auipc	ra,0xffffe
    80205570:	e26080e7          	jalr	-474(ra) # 80203392 <argstr>
    return -1;
    80205574:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205576:	04054063          	bltz	a0,802055b6 <sys_chdir+0x6a>
    8020557a:	ed840513          	addi	a0,s0,-296
    8020557e:	00003097          	auipc	ra,0x3
    80205582:	83e080e7          	jalr	-1986(ra) # 80207dbc <ename>
    80205586:	84aa                	mv	s1,a0
    80205588:	c931                	beqz	a0,802055dc <sys_chdir+0x90>
  elock(ep);
    8020558a:	00002097          	auipc	ra,0x2
    8020558e:	0a4080e7          	jalr	164(ra) # 8020762e <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80205592:	1004c783          	lbu	a5,256(s1)
    80205596:	8bc1                	andi	a5,a5,16
    80205598:	c795                	beqz	a5,802055c4 <sys_chdir+0x78>
  eunlock(ep);
    8020559a:	8526                	mv	a0,s1
    8020559c:	00002097          	auipc	ra,0x2
    802055a0:	0c8080e7          	jalr	200(ra) # 80207664 <eunlock>
  eput(p->cwd);
    802055a4:	15893503          	ld	a0,344(s2)
    802055a8:	00002097          	auipc	ra,0x2
    802055ac:	10a080e7          	jalr	266(ra) # 802076b2 <eput>
  p->cwd = ep;
    802055b0:	14993c23          	sd	s1,344(s2)
  return 0;
    802055b4:	4781                	li	a5,0
}
    802055b6:	853e                	mv	a0,a5
    802055b8:	70b2                	ld	ra,296(sp)
    802055ba:	7412                	ld	s0,288(sp)
    802055bc:	64f2                	ld	s1,280(sp)
    802055be:	6952                	ld	s2,272(sp)
    802055c0:	6155                	addi	sp,sp,304
    802055c2:	8082                	ret
    eunlock(ep);
    802055c4:	8526                	mv	a0,s1
    802055c6:	00002097          	auipc	ra,0x2
    802055ca:	09e080e7          	jalr	158(ra) # 80207664 <eunlock>
    eput(ep);
    802055ce:	8526                	mv	a0,s1
    802055d0:	00002097          	auipc	ra,0x2
    802055d4:	0e2080e7          	jalr	226(ra) # 802076b2 <eput>
    return -1;
    802055d8:	57fd                	li	a5,-1
    802055da:	bff1                	j	802055b6 <sys_chdir+0x6a>
    return -1;
    802055dc:	57fd                	li	a5,-1
    802055de:	bfe1                	j	802055b6 <sys_chdir+0x6a>

00000000802055e0 <sys_pipe>:
{
    802055e0:	7139                	addi	sp,sp,-64
    802055e2:	fc06                	sd	ra,56(sp)
    802055e4:	f822                	sd	s0,48(sp)
    802055e6:	f426                	sd	s1,40(sp)
    802055e8:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    802055ea:	ffffc097          	auipc	ra,0xffffc
    802055ee:	5e4080e7          	jalr	1508(ra) # 80201bce <myproc>
    802055f2:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    802055f4:	fd840593          	addi	a1,s0,-40
    802055f8:	4501                	li	a0,0
    802055fa:	ffffe097          	auipc	ra,0xffffe
    802055fe:	d76080e7          	jalr	-650(ra) # 80203370 <argaddr>
    return -1;
    80205602:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80205604:	0c054e63          	bltz	a0,802056e0 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    80205608:	fc840593          	addi	a1,s0,-56
    8020560c:	fd040513          	addi	a0,s0,-48
    80205610:	fffff097          	auipc	ra,0xfffff
    80205614:	0f6080e7          	jalr	246(ra) # 80204706 <pipealloc>
    return -1;
    80205618:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    8020561a:	0c054363          	bltz	a0,802056e0 <sys_pipe+0x100>
  fd0 = -1;
    8020561e:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80205622:	fd043503          	ld	a0,-48(s0)
    80205626:	00000097          	auipc	ra,0x0
    8020562a:	8b6080e7          	jalr	-1866(ra) # 80204edc <fdalloc>
    8020562e:	fca42223          	sw	a0,-60(s0)
    80205632:	08054a63          	bltz	a0,802056c6 <sys_pipe+0xe6>
    80205636:	fc843503          	ld	a0,-56(s0)
    8020563a:	00000097          	auipc	ra,0x0
    8020563e:	8a2080e7          	jalr	-1886(ra) # 80204edc <fdalloc>
    80205642:	fca42023          	sw	a0,-64(s0)
    80205646:	06054763          	bltz	a0,802056b4 <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8020564a:	4611                	li	a2,4
    8020564c:	fc440593          	addi	a1,s0,-60
    80205650:	fd843503          	ld	a0,-40(s0)
    80205654:	ffffc097          	auipc	ra,0xffffc
    80205658:	d34080e7          	jalr	-716(ra) # 80201388 <copyout2>
    8020565c:	00054f63          	bltz	a0,8020567a <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205660:	4611                	li	a2,4
    80205662:	fc040593          	addi	a1,s0,-64
    80205666:	fd843503          	ld	a0,-40(s0)
    8020566a:	0511                	addi	a0,a0,4
    8020566c:	ffffc097          	auipc	ra,0xffffc
    80205670:	d1c080e7          	jalr	-740(ra) # 80201388 <copyout2>
  return 0;
    80205674:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205676:	06055563          	bgez	a0,802056e0 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    8020567a:	fc442783          	lw	a5,-60(s0)
    8020567e:	07e9                	addi	a5,a5,26
    80205680:	078e                	slli	a5,a5,0x3
    80205682:	97a6                	add	a5,a5,s1
    80205684:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80205688:	fc042783          	lw	a5,-64(s0)
    8020568c:	07e9                	addi	a5,a5,26
    8020568e:	078e                	slli	a5,a5,0x3
    80205690:	00f48533          	add	a0,s1,a5
    80205694:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80205698:	fd043503          	ld	a0,-48(s0)
    8020569c:	fffff097          	auipc	ra,0xfffff
    802056a0:	cdc080e7          	jalr	-804(ra) # 80204378 <fileclose>
    fileclose(wf);
    802056a4:	fc843503          	ld	a0,-56(s0)
    802056a8:	fffff097          	auipc	ra,0xfffff
    802056ac:	cd0080e7          	jalr	-816(ra) # 80204378 <fileclose>
    return -1;
    802056b0:	57fd                	li	a5,-1
    802056b2:	a03d                	j	802056e0 <sys_pipe+0x100>
    if(fd0 >= 0)
    802056b4:	fc442783          	lw	a5,-60(s0)
    802056b8:	0007c763          	bltz	a5,802056c6 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    802056bc:	07e9                	addi	a5,a5,26
    802056be:	078e                	slli	a5,a5,0x3
    802056c0:	97a6                	add	a5,a5,s1
    802056c2:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    802056c6:	fd043503          	ld	a0,-48(s0)
    802056ca:	fffff097          	auipc	ra,0xfffff
    802056ce:	cae080e7          	jalr	-850(ra) # 80204378 <fileclose>
    fileclose(wf);
    802056d2:	fc843503          	ld	a0,-56(s0)
    802056d6:	fffff097          	auipc	ra,0xfffff
    802056da:	ca2080e7          	jalr	-862(ra) # 80204378 <fileclose>
    return -1;
    802056de:	57fd                	li	a5,-1
}
    802056e0:	853e                	mv	a0,a5
    802056e2:	70e2                	ld	ra,56(sp)
    802056e4:	7442                	ld	s0,48(sp)
    802056e6:	74a2                	ld	s1,40(sp)
    802056e8:	6121                	addi	sp,sp,64
    802056ea:	8082                	ret

00000000802056ec <sys_dev>:
{
    802056ec:	7179                	addi	sp,sp,-48
    802056ee:	f406                	sd	ra,40(sp)
    802056f0:	f022                	sd	s0,32(sp)
    802056f2:	ec26                	sd	s1,24(sp)
    802056f4:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    802056f6:	fdc40593          	addi	a1,s0,-36
    802056fa:	4501                	li	a0,0
    802056fc:	ffffe097          	auipc	ra,0xffffe
    80205700:	c12080e7          	jalr	-1006(ra) # 8020330e <argint>
    80205704:	08054a63          	bltz	a0,80205798 <sys_dev+0xac>
    80205708:	fd840593          	addi	a1,s0,-40
    8020570c:	4505                	li	a0,1
    8020570e:	ffffe097          	auipc	ra,0xffffe
    80205712:	c00080e7          	jalr	-1024(ra) # 8020330e <argint>
    80205716:	08054763          	bltz	a0,802057a4 <sys_dev+0xb8>
    8020571a:	fd440593          	addi	a1,s0,-44
    8020571e:	4509                	li	a0,2
    80205720:	ffffe097          	auipc	ra,0xffffe
    80205724:	bee080e7          	jalr	-1042(ra) # 8020330e <argint>
    80205728:	08054063          	bltz	a0,802057a8 <sys_dev+0xbc>
  if(omode & O_CREATE){
    8020572c:	fdc42783          	lw	a5,-36(s0)
    80205730:	2007f793          	andi	a5,a5,512
    80205734:	ebb1                	bnez	a5,80205788 <sys_dev+0x9c>
  if(major < 0 || major >= NDEV)
    80205736:	fd842703          	lw	a4,-40(s0)
    8020573a:	47a5                	li	a5,9
    return -1;
    8020573c:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    8020573e:	04e7ee63          	bltu	a5,a4,8020579a <sys_dev+0xae>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205742:	fffff097          	auipc	ra,0xfffff
    80205746:	b7a080e7          	jalr	-1158(ra) # 802042bc <filealloc>
    8020574a:	84aa                	mv	s1,a0
    8020574c:	c125                	beqz	a0,802057ac <sys_dev+0xc0>
    8020574e:	fffff097          	auipc	ra,0xfffff
    80205752:	78e080e7          	jalr	1934(ra) # 80204edc <fdalloc>
    80205756:	04054d63          	bltz	a0,802057b0 <sys_dev+0xc4>
  f->type = FD_DEVICE;
    8020575a:	478d                	li	a5,3
    8020575c:	c09c                	sw	a5,0(s1)
  f->off = 0;
    8020575e:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205762:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80205766:	fd842783          	lw	a5,-40(s0)
    8020576a:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    8020576e:	fdc42783          	lw	a5,-36(s0)
    80205772:	0017c713          	xori	a4,a5,1
    80205776:	8b05                	andi	a4,a4,1
    80205778:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020577c:	8b8d                	andi	a5,a5,3
    8020577e:	00f037b3          	snez	a5,a5
    80205782:	00f484a3          	sb	a5,9(s1)
  return fd;
    80205786:	a811                	j	8020579a <sys_dev+0xae>
    panic("dev file on FAT");
    80205788:	00005517          	auipc	a0,0x5
    8020578c:	69850513          	addi	a0,a0,1688 # 8020ae20 <digits+0xaa0>
    80205790:	ffffb097          	auipc	ra,0xffffb
    80205794:	9b4080e7          	jalr	-1612(ra) # 80200144 <panic>
    return -1;
    80205798:	557d                	li	a0,-1
}
    8020579a:	70a2                	ld	ra,40(sp)
    8020579c:	7402                	ld	s0,32(sp)
    8020579e:	64e2                	ld	s1,24(sp)
    802057a0:	6145                	addi	sp,sp,48
    802057a2:	8082                	ret
    return -1;
    802057a4:	557d                	li	a0,-1
    802057a6:	bfd5                	j	8020579a <sys_dev+0xae>
    802057a8:	557d                	li	a0,-1
    802057aa:	bfc5                	j	8020579a <sys_dev+0xae>
    return -1;
    802057ac:	557d                	li	a0,-1
    802057ae:	b7f5                	j	8020579a <sys_dev+0xae>
      fileclose(f);
    802057b0:	8526                	mv	a0,s1
    802057b2:	fffff097          	auipc	ra,0xfffff
    802057b6:	bc6080e7          	jalr	-1082(ra) # 80204378 <fileclose>
    return -1;
    802057ba:	557d                	li	a0,-1
    802057bc:	bff9                	j	8020579a <sys_dev+0xae>

00000000802057be <sys_readdir>:
{
    802057be:	1101                	addi	sp,sp,-32
    802057c0:	ec06                	sd	ra,24(sp)
    802057c2:	e822                	sd	s0,16(sp)
    802057c4:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802057c6:	fe840613          	addi	a2,s0,-24
    802057ca:	4581                	li	a1,0
    802057cc:	4501                	li	a0,0
    802057ce:	fffff097          	auipc	ra,0xfffff
    802057d2:	6a6080e7          	jalr	1702(ra) # 80204e74 <argfd>
    return -1;
    802057d6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802057d8:	02054563          	bltz	a0,80205802 <sys_readdir+0x44>
    802057dc:	fe040593          	addi	a1,s0,-32
    802057e0:	4505                	li	a0,1
    802057e2:	ffffe097          	auipc	ra,0xffffe
    802057e6:	b8e080e7          	jalr	-1138(ra) # 80203370 <argaddr>
    return -1;
    802057ea:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802057ec:	00054b63          	bltz	a0,80205802 <sys_readdir+0x44>
  return dirnext(f, p);
    802057f0:	fe043583          	ld	a1,-32(s0)
    802057f4:	fe843503          	ld	a0,-24(s0)
    802057f8:	fffff097          	auipc	ra,0xfffff
    802057fc:	e2c080e7          	jalr	-468(ra) # 80204624 <dirnext>
    80205800:	87aa                	mv	a5,a0
}
    80205802:	853e                	mv	a0,a5
    80205804:	60e2                	ld	ra,24(sp)
    80205806:	6442                	ld	s0,16(sp)
    80205808:	6105                	addi	sp,sp,32
    8020580a:	8082                	ret

000000008020580c <sys_getdents>:
{
    8020580c:	cf010113          	addi	sp,sp,-784
    80205810:	30113423          	sd	ra,776(sp)
    80205814:	30813023          	sd	s0,768(sp)
    80205818:	2e913c23          	sd	s1,760(sp)
    8020581c:	2f213823          	sd	s2,752(sp)
    80205820:	2f313423          	sd	s3,744(sp)
    80205824:	2f413023          	sd	s4,736(sp)
    80205828:	2d513c23          	sd	s5,728(sp)
    8020582c:	2d613823          	sd	s6,720(sp)
    80205830:	2d713423          	sd	s7,712(sp)
    80205834:	2d813023          	sd	s8,704(sp)
    80205838:	2b913c23          	sd	s9,696(sp)
    8020583c:	2ba13823          	sd	s10,688(sp)
    80205840:	2bb13423          	sd	s11,680(sp)
    80205844:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205846:	f8840613          	addi	a2,s0,-120
    8020584a:	4581                	li	a1,0
    8020584c:	4501                	li	a0,0
    8020584e:	fffff097          	auipc	ra,0xfffff
    80205852:	626080e7          	jalr	1574(ra) # 80204e74 <argfd>
    return -1;
    80205856:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205858:	14054763          	bltz	a0,802059a6 <sys_getdents+0x19a>
    8020585c:	f8040593          	addi	a1,s0,-128
    80205860:	4505                	li	a0,1
    80205862:	ffffe097          	auipc	ra,0xffffe
    80205866:	b0e080e7          	jalr	-1266(ra) # 80203370 <argaddr>
    8020586a:	12054e63          	bltz	a0,802059a6 <sys_getdents+0x19a>
    8020586e:	f7c40593          	addi	a1,s0,-132
    80205872:	4509                	li	a0,2
    80205874:	ffffe097          	auipc	ra,0xffffe
    80205878:	a9a080e7          	jalr	-1382(ra) # 8020330e <argint>
    8020587c:	16054363          	bltz	a0,802059e2 <sys_getdents+0x1d6>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205880:	f7c42783          	lw	a5,-132(s0)
    80205884:	16f05163          	blez	a5,802059e6 <sys_getdents+0x1da>
    80205888:	f8843483          	ld	s1,-120(s0)
    8020588c:	0084c783          	lbu	a5,8(s1)
    80205890:	10078b63          	beqz	a5,802059a6 <sys_getdents+0x19a>
    80205894:	6c88                	ld	a0,24(s1)
    80205896:	10054783          	lbu	a5,256(a0)
    8020589a:	8bc1                	andi	a5,a5,16
    8020589c:	10078563          	beqz	a5,802059a6 <sys_getdents+0x19a>
  elock(f->ep);
    802058a0:	00002097          	auipc	ra,0x2
    802058a4:	d8e080e7          	jalr	-626(ra) # 8020762e <elock>
  int used = 0;
    802058a8:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    802058aa:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802058ae:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    802058b2:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    802058b4:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    802058b8:	4c11                	li	s8,4
    802058ba:	4ca1                	li	s9,8
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    802058bc:	d0b40b93          	addi	s7,s0,-757
    802058c0:	a865                	j	80205978 <sys_getdents+0x16c>
      f->off += count * 32;
    802058c2:	cf442783          	lw	a5,-780(s0)
    802058c6:	0057979b          	slliw	a5,a5,0x5
    802058ca:	5098                	lw	a4,32(s1)
    802058cc:	9fb9                	addw	a5,a5,a4
    802058ce:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802058d0:	86ce                	mv	a3,s3
    802058d2:	5090                	lw	a2,32(s1)
    802058d4:	85ca                	mv	a1,s2
    802058d6:	6c88                	ld	a0,24(s1)
    802058d8:	00002097          	auipc	ra,0x2
    802058dc:	f40080e7          	jalr	-192(ra) # 80207818 <enext>
    802058e0:	d16d                	beqz	a0,802058c2 <sys_getdents+0xb6>
    if(ret == -1)
    802058e2:	0b650d63          	beq	a0,s6,8020599c <sys_getdents+0x190>
    int namelen = strlen(de.filename);
    802058e6:	854a                	mv	a0,s2
    802058e8:	ffffb097          	auipc	ra,0xffffb
    802058ec:	ffe080e7          	jalr	-2(ra) # 802008e6 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    802058f0:	01b50d1b          	addiw	s10,a0,27
    802058f4:	ff8d7d13          	andi	s10,s10,-8
    802058f8:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    802058fc:	01aa0d3b          	addw	s10,s4,s10
    80205900:	f7c42783          	lw	a5,-132(s0)
    80205904:	09a7cc63          	blt	a5,s10,8020599c <sys_getdents+0x190>
    memset(&out, 0, sizeof(out));
    80205908:	11800613          	li	a2,280
    8020590c:	4581                	li	a1,0
    8020590e:	8556                	mv	a0,s5
    80205910:	ffffb097          	auipc	ra,0xffffb
    80205914:	e52080e7          	jalr	-430(ra) # 80200762 <memset>
    out.d_ino = f->off / 32 + 1;
    80205918:	5098                	lw	a4,32(s1)
    8020591a:	0057579b          	srliw	a5,a4,0x5
    8020591e:	2785                	addiw	a5,a5,1
    80205920:	1782                	slli	a5,a5,0x20
    80205922:	9381                	srli	a5,a5,0x20
    80205924:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    80205928:	cf442783          	lw	a5,-780(s0)
    8020592c:	0057979b          	slliw	a5,a5,0x5
    80205930:	9fb9                	addw	a5,a5,a4
    80205932:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    80205934:	1782                	slli	a5,a5,0x20
    80205936:	9381                	srli	a5,a5,0x20
    80205938:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    8020593c:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205940:	f1044783          	lbu	a5,-240(s0)
    80205944:	8bc1                	andi	a5,a5,16
    80205946:	8762                	mv	a4,s8
    80205948:	e391                	bnez	a5,8020594c <sys_getdents+0x140>
    8020594a:	8766                	mv	a4,s9
    8020594c:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205950:	10000613          	li	a2,256
    80205954:	85ca                	mv	a1,s2
    80205956:	855e                	mv	a0,s7
    80205958:	ffffb097          	auipc	ra,0xffffb
    8020595c:	f5c080e7          	jalr	-164(ra) # 802008b4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    80205960:	866e                	mv	a2,s11
    80205962:	85d6                	mv	a1,s5
    80205964:	f8043503          	ld	a0,-128(s0)
    80205968:	9552                	add	a0,a0,s4
    8020596a:	ffffc097          	auipc	ra,0xffffc
    8020596e:	a1e080e7          	jalr	-1506(ra) # 80201388 <copyout2>
    80205972:	00054e63          	bltz	a0,8020598e <sys_getdents+0x182>
    used += reclen;
    80205976:	8a6a                	mv	s4,s10
    int count = 0;
    80205978:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    8020597c:	16800613          	li	a2,360
    80205980:	4581                	li	a1,0
    80205982:	854a                	mv	a0,s2
    80205984:	ffffb097          	auipc	ra,0xffffb
    80205988:	dde080e7          	jalr	-546(ra) # 80200762 <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    8020598c:	b791                	j	802058d0 <sys_getdents+0xc4>
      eunlock(f->ep);
    8020598e:	6c88                	ld	a0,24(s1)
    80205990:	00002097          	auipc	ra,0x2
    80205994:	cd4080e7          	jalr	-812(ra) # 80207664 <eunlock>
      return -1;
    80205998:	5a7d                	li	s4,-1
    8020599a:	a031                	j	802059a6 <sys_getdents+0x19a>
  eunlock(f->ep);
    8020599c:	6c88                	ld	a0,24(s1)
    8020599e:	00002097          	auipc	ra,0x2
    802059a2:	cc6080e7          	jalr	-826(ra) # 80207664 <eunlock>
}
    802059a6:	8552                	mv	a0,s4
    802059a8:	30813083          	ld	ra,776(sp)
    802059ac:	30013403          	ld	s0,768(sp)
    802059b0:	2f813483          	ld	s1,760(sp)
    802059b4:	2f013903          	ld	s2,752(sp)
    802059b8:	2e813983          	ld	s3,744(sp)
    802059bc:	2e013a03          	ld	s4,736(sp)
    802059c0:	2d813a83          	ld	s5,728(sp)
    802059c4:	2d013b03          	ld	s6,720(sp)
    802059c8:	2c813b83          	ld	s7,712(sp)
    802059cc:	2c013c03          	ld	s8,704(sp)
    802059d0:	2b813c83          	ld	s9,696(sp)
    802059d4:	2b013d03          	ld	s10,688(sp)
    802059d8:	2a813d83          	ld	s11,680(sp)
    802059dc:	31010113          	addi	sp,sp,784
    802059e0:	8082                	ret
    return -1;
    802059e2:	5a7d                	li	s4,-1
    802059e4:	b7c9                	j	802059a6 <sys_getdents+0x19a>
    return -1;
    802059e6:	5a7d                	li	s4,-1
    802059e8:	bf7d                	j	802059a6 <sys_getdents+0x19a>

00000000802059ea <sys_getcwd>:
sys_getcwd(void) {
    802059ea:	714d                	addi	sp,sp,-336
    802059ec:	e686                	sd	ra,328(sp)
    802059ee:	e2a2                	sd	s0,320(sp)
    802059f0:	fe26                	sd	s1,312(sp)
    802059f2:	fa4a                	sd	s2,304(sp)
    802059f4:	f64e                	sd	s3,296(sp)
    802059f6:	f252                	sd	s4,288(sp)
    802059f8:	ee56                	sd	s5,280(sp)
    802059fa:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    802059fc:	fb840593          	addi	a1,s0,-72
    80205a00:	4501                	li	a0,0
    80205a02:	ffffe097          	auipc	ra,0xffffe
    80205a06:	96e080e7          	jalr	-1682(ra) # 80203370 <argaddr>
    return 0;
    80205a0a:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a0c:	0a054663          	bltz	a0,80205ab8 <sys_getcwd+0xce>
    80205a10:	fb440593          	addi	a1,s0,-76
    80205a14:	4505                	li	a0,1
    80205a16:	ffffe097          	auipc	ra,0xffffe
    80205a1a:	8f8080e7          	jalr	-1800(ra) # 8020330e <argint>
    return 0;
    80205a1e:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a20:	08054c63          	bltz	a0,80205ab8 <sys_getcwd+0xce>
  struct dirent* de = myproc()->cwd;
    80205a24:	ffffc097          	auipc	ra,0xffffc
    80205a28:	1aa080e7          	jalr	426(ra) # 80201bce <myproc>
    80205a2c:	15853483          	ld	s1,344(a0)
  *s = '\0';
    80205a30:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205a34:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80205a38:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205a3c:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205a40:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205a44:	cf95                	beqz	a5,80205a80 <sys_getcwd+0x96>
      int len = strlen(de->filename);
    80205a46:	8526                	mv	a0,s1
    80205a48:	ffffb097          	auipc	ra,0xffffb
    80205a4c:	e9e080e7          	jalr	-354(ra) # 802008e6 <strlen>
      s -= len;
    80205a50:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205a54:	09496b63          	bltu	s2,s4,80205aea <sys_getcwd+0x100>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205a58:	0005061b          	sext.w	a2,a0
    80205a5c:	85a6                	mv	a1,s1
    80205a5e:	854a                	mv	a0,s2
    80205a60:	ffffb097          	auipc	ra,0xffffb
    80205a64:	d5e080e7          	jalr	-674(ra) # 802007be <memmove>
      s--;
    80205a68:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205a6c:	0949e163          	bltu	s3,s4,80205aee <sys_getcwd+0x104>
      *s = '/'; // 加上分隔符
    80205a70:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205a74:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205a78:	1204b783          	ld	a5,288(s1)
    80205a7c:	f7e9                	bnez	a5,80205a46 <sys_getcwd+0x5c>
    80205a7e:	a039                	j	80205a8c <sys_getcwd+0xa2>
    *s = '/';
    80205a80:	02f00793          	li	a5,47
    80205a84:	faf40923          	sb	a5,-78(s0)
    s--;
    80205a88:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205a8c:	854e                	mv	a0,s3
    80205a8e:	ffffb097          	auipc	ra,0xffffb
    80205a92:	e58080e7          	jalr	-424(ra) # 802008e6 <strlen>
    80205a96:	0015061b          	addiw	a2,a0,1
    80205a9a:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205a9e:	8626                	mv	a2,s1
    80205aa0:	85ce                	mv	a1,s3
    80205aa2:	eb040513          	addi	a0,s0,-336
    80205aa6:	ffffb097          	auipc	ra,0xffffb
    80205aaa:	d18080e7          	jalr	-744(ra) # 802007be <memmove>
  if (actual_len > size) {
    80205aae:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205ab2:	4781                	li	a5,0
  if (actual_len > size) {
    80205ab4:	00975c63          	bge	a4,s1,80205acc <sys_getcwd+0xe2>
}
    80205ab8:	853e                	mv	a0,a5
    80205aba:	60b6                	ld	ra,328(sp)
    80205abc:	6416                	ld	s0,320(sp)
    80205abe:	74f2                	ld	s1,312(sp)
    80205ac0:	7952                	ld	s2,304(sp)
    80205ac2:	79b2                	ld	s3,296(sp)
    80205ac4:	7a12                	ld	s4,288(sp)
    80205ac6:	6af2                	ld	s5,280(sp)
    80205ac8:	6171                	addi	sp,sp,336
    80205aca:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80205acc:	8626                	mv	a2,s1
    80205ace:	eb040593          	addi	a1,s0,-336
    80205ad2:	fb843503          	ld	a0,-72(s0)
    80205ad6:	ffffc097          	auipc	ra,0xffffc
    80205ada:	8b2080e7          	jalr	-1870(ra) # 80201388 <copyout2>
    return 0;
    80205ade:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80205ae0:	fc054ce3          	bltz	a0,80205ab8 <sys_getcwd+0xce>
  return addr;
    80205ae4:	fb843783          	ld	a5,-72(s0)
    80205ae8:	bfc1                	j	80205ab8 <sys_getcwd+0xce>
        return 0;
    80205aea:	4781                	li	a5,0
    80205aec:	b7f1                	j	80205ab8 <sys_getcwd+0xce>
        return 0;
    80205aee:	4781                	li	a5,0
    80205af0:	b7e1                	j	80205ab8 <sys_getcwd+0xce>

0000000080205af2 <sys_remove>:
{
    80205af2:	7169                	addi	sp,sp,-304
    80205af4:	f606                	sd	ra,296(sp)
    80205af6:	f222                	sd	s0,288(sp)
    80205af8:	ee26                	sd	s1,280(sp)
    80205afa:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205afc:	10400613          	li	a2,260
    80205b00:	ed840593          	addi	a1,s0,-296
    80205b04:	4501                	li	a0,0
    80205b06:	ffffe097          	auipc	ra,0xffffe
    80205b0a:	88c080e7          	jalr	-1908(ra) # 80203392 <argstr>
    80205b0e:	0ca05c63          	blez	a0,80205be6 <sys_remove+0xf4>
  char *s = path + len - 1;
    80205b12:	157d                	addi	a0,a0,-1
    80205b14:	ed840713          	addi	a4,s0,-296
    80205b18:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205b1c:	02f00693          	li	a3,47
    80205b20:	863a                	mv	a2,a4
    80205b22:	00e7e963          	bltu	a5,a4,80205b34 <sys_remove+0x42>
    80205b26:	0007c703          	lbu	a4,0(a5)
    80205b2a:	06d71c63          	bne	a4,a3,80205ba2 <sys_remove+0xb0>
    s--;
    80205b2e:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205b30:	fec7fbe3          	bgeu	a5,a2,80205b26 <sys_remove+0x34>
  if((ep = ename(path)) == NULL){
    80205b34:	ed840513          	addi	a0,s0,-296
    80205b38:	00002097          	auipc	ra,0x2
    80205b3c:	284080e7          	jalr	644(ra) # 80207dbc <ename>
    80205b40:	84aa                	mv	s1,a0
    80205b42:	c555                	beqz	a0,80205bee <sys_remove+0xfc>
  elock(ep);
    80205b44:	00002097          	auipc	ra,0x2
    80205b48:	aea080e7          	jalr	-1302(ra) # 8020762e <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205b4c:	1004c783          	lbu	a5,256(s1)
    80205b50:	8bc1                	andi	a5,a5,16
    80205b52:	c799                	beqz	a5,80205b60 <sys_remove+0x6e>
    80205b54:	8526                	mv	a0,s1
    80205b56:	fffff097          	auipc	ra,0xfffff
    80205b5a:	3c8080e7          	jalr	968(ra) # 80204f1e <isdirempty>
    80205b5e:	c925                	beqz	a0,80205bce <sys_remove+0xdc>
  elock(ep->parent);      // Will this lead to deadlock?
    80205b60:	1204b503          	ld	a0,288(s1)
    80205b64:	00002097          	auipc	ra,0x2
    80205b68:	aca080e7          	jalr	-1334(ra) # 8020762e <elock>
  eremove(ep);
    80205b6c:	8526                	mv	a0,s1
    80205b6e:	00002097          	auipc	ra,0x2
    80205b72:	98c080e7          	jalr	-1652(ra) # 802074fa <eremove>
  eunlock(ep->parent);
    80205b76:	1204b503          	ld	a0,288(s1)
    80205b7a:	00002097          	auipc	ra,0x2
    80205b7e:	aea080e7          	jalr	-1302(ra) # 80207664 <eunlock>
  eunlock(ep);
    80205b82:	8526                	mv	a0,s1
    80205b84:	00002097          	auipc	ra,0x2
    80205b88:	ae0080e7          	jalr	-1312(ra) # 80207664 <eunlock>
  eput(ep);
    80205b8c:	8526                	mv	a0,s1
    80205b8e:	00002097          	auipc	ra,0x2
    80205b92:	b24080e7          	jalr	-1244(ra) # 802076b2 <eput>
  return 0;
    80205b96:	4501                	li	a0,0
}
    80205b98:	70b2                	ld	ra,296(sp)
    80205b9a:	7412                	ld	s0,288(sp)
    80205b9c:	64f2                	ld	s1,280(sp)
    80205b9e:	6155                	addi	sp,sp,304
    80205ba0:	8082                	ret
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205ba2:	ed840713          	addi	a4,s0,-296
    80205ba6:	f8e7e7e3          	bltu	a5,a4,80205b34 <sys_remove+0x42>
    80205baa:	0007c683          	lbu	a3,0(a5)
    80205bae:	02e00713          	li	a4,46
    80205bb2:	f8e691e3          	bne	a3,a4,80205b34 <sys_remove+0x42>
    80205bb6:	ed840713          	addi	a4,s0,-296
    80205bba:	02e78863          	beq	a5,a4,80205bea <sys_remove+0xf8>
    80205bbe:	fff7c703          	lbu	a4,-1(a5)
    80205bc2:	02f00793          	li	a5,47
    80205bc6:	f6f717e3          	bne	a4,a5,80205b34 <sys_remove+0x42>
    return -1;
    80205bca:	557d                	li	a0,-1
    80205bcc:	b7f1                	j	80205b98 <sys_remove+0xa6>
      eunlock(ep);
    80205bce:	8526                	mv	a0,s1
    80205bd0:	00002097          	auipc	ra,0x2
    80205bd4:	a94080e7          	jalr	-1388(ra) # 80207664 <eunlock>
      eput(ep);
    80205bd8:	8526                	mv	a0,s1
    80205bda:	00002097          	auipc	ra,0x2
    80205bde:	ad8080e7          	jalr	-1320(ra) # 802076b2 <eput>
      return -1;
    80205be2:	557d                	li	a0,-1
    80205be4:	bf55                	j	80205b98 <sys_remove+0xa6>
    return -1;
    80205be6:	557d                	li	a0,-1
    80205be8:	bf45                	j	80205b98 <sys_remove+0xa6>
    return -1;
    80205bea:	557d                	li	a0,-1
    80205bec:	b775                	j	80205b98 <sys_remove+0xa6>
    return -1;
    80205bee:	557d                	li	a0,-1
    80205bf0:	b765                	j	80205b98 <sys_remove+0xa6>

0000000080205bf2 <sys_rename>:
{
    80205bf2:	db010113          	addi	sp,sp,-592
    80205bf6:	24113423          	sd	ra,584(sp)
    80205bfa:	24813023          	sd	s0,576(sp)
    80205bfe:	22913c23          	sd	s1,568(sp)
    80205c02:	23213823          	sd	s2,560(sp)
    80205c06:	23313423          	sd	s3,552(sp)
    80205c0a:	23413023          	sd	s4,544(sp)
    80205c0e:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c10:	10400613          	li	a2,260
    80205c14:	ec840593          	addi	a1,s0,-312
    80205c18:	4501                	li	a0,0
    80205c1a:	ffffd097          	auipc	ra,0xffffd
    80205c1e:	778080e7          	jalr	1912(ra) # 80203392 <argstr>
      return -1;
    80205c22:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c24:	0c054d63          	bltz	a0,80205cfe <sys_rename+0x10c>
    80205c28:	10400613          	li	a2,260
    80205c2c:	dc040593          	addi	a1,s0,-576
    80205c30:	4505                	li	a0,1
    80205c32:	ffffd097          	auipc	ra,0xffffd
    80205c36:	760080e7          	jalr	1888(ra) # 80203392 <argstr>
      return -1;
    80205c3a:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205c3c:	0c054163          	bltz	a0,80205cfe <sys_rename+0x10c>
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205c40:	ec840513          	addi	a0,s0,-312
    80205c44:	00002097          	auipc	ra,0x2
    80205c48:	178080e7          	jalr	376(ra) # 80207dbc <ename>
    80205c4c:	84aa                	mv	s1,a0
    80205c4e:	1a050f63          	beqz	a0,80205e0c <sys_rename+0x21a>
    80205c52:	ec840593          	addi	a1,s0,-312
    80205c56:	dc040513          	addi	a0,s0,-576
    80205c5a:	00002097          	auipc	ra,0x2
    80205c5e:	180080e7          	jalr	384(ra) # 80207dda <enameparent>
    80205c62:	892a                	mv	s2,a0
    80205c64:	cd35                	beqz	a0,80205ce0 <sys_rename+0xee>
      || (name = formatname(old)) == NULL) {
    80205c66:	ec840513          	addi	a0,s0,-312
    80205c6a:	00001097          	auipc	ra,0x1
    80205c6e:	2e4080e7          	jalr	740(ra) # 80206f4e <formatname>
    80205c72:	89aa                	mv	s3,a0
    80205c74:	c535                	beqz	a0,80205ce0 <sys_rename+0xee>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205c76:	07248563          	beq	s1,s2,80205ce0 <sys_rename+0xee>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205c7a:	87ca                	mv	a5,s2
    80205c7c:	1207b783          	ld	a5,288(a5)
    80205c80:	c781                	beqz	a5,80205c88 <sys_rename+0x96>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205c82:	fef49de3          	bne	s1,a5,80205c7c <sys_rename+0x8a>
    80205c86:	a8a9                	j	80205ce0 <sys_rename+0xee>
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80205c88:	8526                	mv	a0,s1
    80205c8a:	00002097          	auipc	ra,0x2
    80205c8e:	9a4080e7          	jalr	-1628(ra) # 8020762e <elock>
  elock(pdst);
    80205c92:	854a                	mv	a0,s2
    80205c94:	00002097          	auipc	ra,0x2
    80205c98:	99a080e7          	jalr	-1638(ra) # 8020762e <elock>
  dst = dirlookup(pdst, name, &off);
    80205c9c:	dbc40613          	addi	a2,s0,-580
    80205ca0:	85ce                	mv	a1,s3
    80205ca2:	854a                	mv	a0,s2
    80205ca4:	00002097          	auipc	ra,0x2
    80205ca8:	cfe080e7          	jalr	-770(ra) # 802079a2 <dirlookup>
    80205cac:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205cae:	c155                	beqz	a0,80205d52 <sys_rename+0x160>
    eunlock(pdst);
    80205cb0:	854a                	mv	a0,s2
    80205cb2:	00002097          	auipc	ra,0x2
    80205cb6:	9b2080e7          	jalr	-1614(ra) # 80207664 <eunlock>
    if (src == dst) {
    80205cba:	01448963          	beq	s1,s4,80205ccc <sys_rename+0xda>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205cbe:	1004c783          	lbu	a5,256(s1)
    80205cc2:	100a4703          	lbu	a4,256(s4)
    80205cc6:	8ff9                	and	a5,a5,a4
    80205cc8:	8bc1                	andi	a5,a5,16
    80205cca:	ebb1                	bnez	a5,80205d1e <sys_rename+0x12c>
    eunlock(src);
    80205ccc:	8526                	mv	a0,s1
    80205cce:	00002097          	auipc	ra,0x2
    80205cd2:	996080e7          	jalr	-1642(ra) # 80207664 <eunlock>
    eput(dst);
    80205cd6:	8552                	mv	a0,s4
    80205cd8:	00002097          	auipc	ra,0x2
    80205cdc:	9da080e7          	jalr	-1574(ra) # 802076b2 <eput>
  if (pdst)
    80205ce0:	00090763          	beqz	s2,80205cee <sys_rename+0xfc>
    eput(pdst);
    80205ce4:	854a                	mv	a0,s2
    80205ce6:	00002097          	auipc	ra,0x2
    80205cea:	9cc080e7          	jalr	-1588(ra) # 802076b2 <eput>
  return -1;
    80205cee:	57fd                	li	a5,-1
  if (src)
    80205cf0:	c499                	beqz	s1,80205cfe <sys_rename+0x10c>
    eput(src);
    80205cf2:	8526                	mv	a0,s1
    80205cf4:	00002097          	auipc	ra,0x2
    80205cf8:	9be080e7          	jalr	-1602(ra) # 802076b2 <eput>
  return -1;
    80205cfc:	57fd                	li	a5,-1
}
    80205cfe:	853e                	mv	a0,a5
    80205d00:	24813083          	ld	ra,584(sp)
    80205d04:	24013403          	ld	s0,576(sp)
    80205d08:	23813483          	ld	s1,568(sp)
    80205d0c:	23013903          	ld	s2,560(sp)
    80205d10:	22813983          	ld	s3,552(sp)
    80205d14:	22013a03          	ld	s4,544(sp)
    80205d18:	25010113          	addi	sp,sp,592
    80205d1c:	8082                	ret
      elock(dst);
    80205d1e:	8552                	mv	a0,s4
    80205d20:	00002097          	auipc	ra,0x2
    80205d24:	90e080e7          	jalr	-1778(ra) # 8020762e <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205d28:	8552                	mv	a0,s4
    80205d2a:	fffff097          	auipc	ra,0xfffff
    80205d2e:	1f4080e7          	jalr	500(ra) # 80204f1e <isdirempty>
    80205d32:	c579                	beqz	a0,80205e00 <sys_rename+0x20e>
      elock(pdst);
    80205d34:	854a                	mv	a0,s2
    80205d36:	00002097          	auipc	ra,0x2
    80205d3a:	8f8080e7          	jalr	-1800(ra) # 8020762e <elock>
    eremove(dst);
    80205d3e:	8552                	mv	a0,s4
    80205d40:	00001097          	auipc	ra,0x1
    80205d44:	7ba080e7          	jalr	1978(ra) # 802074fa <eremove>
    eunlock(dst);
    80205d48:	8552                	mv	a0,s4
    80205d4a:	00002097          	auipc	ra,0x2
    80205d4e:	91a080e7          	jalr	-1766(ra) # 80207664 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80205d52:	0ff00613          	li	a2,255
    80205d56:	85ce                	mv	a1,s3
    80205d58:	8526                	mv	a0,s1
    80205d5a:	ffffb097          	auipc	ra,0xffffb
    80205d5e:	a64080e7          	jalr	-1436(ra) # 802007be <memmove>
  emake(pdst, src, off);
    80205d62:	dbc42603          	lw	a2,-580(s0)
    80205d66:	85a6                	mv	a1,s1
    80205d68:	854a                	mv	a0,s2
    80205d6a:	00001097          	auipc	ra,0x1
    80205d6e:	29c080e7          	jalr	668(ra) # 80207006 <emake>
  if (src->parent != pdst) {
    80205d72:	1204b783          	ld	a5,288(s1)
    80205d76:	01278d63          	beq	a5,s2,80205d90 <sys_rename+0x19e>
    eunlock(pdst);
    80205d7a:	854a                	mv	a0,s2
    80205d7c:	00002097          	auipc	ra,0x2
    80205d80:	8e8080e7          	jalr	-1816(ra) # 80207664 <eunlock>
    elock(src->parent);
    80205d84:	1204b503          	ld	a0,288(s1)
    80205d88:	00002097          	auipc	ra,0x2
    80205d8c:	8a6080e7          	jalr	-1882(ra) # 8020762e <elock>
  eremove(src);
    80205d90:	8526                	mv	a0,s1
    80205d92:	00001097          	auipc	ra,0x1
    80205d96:	768080e7          	jalr	1896(ra) # 802074fa <eremove>
  eunlock(src->parent);
    80205d9a:	1204b503          	ld	a0,288(s1)
    80205d9e:	00002097          	auipc	ra,0x2
    80205da2:	8c6080e7          	jalr	-1850(ra) # 80207664 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205da6:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205daa:	854a                	mv	a0,s2
    80205dac:	00001097          	auipc	ra,0x1
    80205db0:	624080e7          	jalr	1572(ra) # 802073d0 <edup>
    80205db4:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205db8:	dbc42783          	lw	a5,-580(s0)
    80205dbc:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205dc0:	4785                	li	a5,1
    80205dc2:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205dc6:	8526                	mv	a0,s1
    80205dc8:	00002097          	auipc	ra,0x2
    80205dcc:	89c080e7          	jalr	-1892(ra) # 80207664 <eunlock>
  eput(psrc);
    80205dd0:	854e                	mv	a0,s3
    80205dd2:	00002097          	auipc	ra,0x2
    80205dd6:	8e0080e7          	jalr	-1824(ra) # 802076b2 <eput>
  if (dst) {
    80205dda:	000a0763          	beqz	s4,80205de8 <sys_rename+0x1f6>
    eput(dst);
    80205dde:	8552                	mv	a0,s4
    80205de0:	00002097          	auipc	ra,0x2
    80205de4:	8d2080e7          	jalr	-1838(ra) # 802076b2 <eput>
  eput(pdst);
    80205de8:	854a                	mv	a0,s2
    80205dea:	00002097          	auipc	ra,0x2
    80205dee:	8c8080e7          	jalr	-1848(ra) # 802076b2 <eput>
  eput(src);
    80205df2:	8526                	mv	a0,s1
    80205df4:	00002097          	auipc	ra,0x2
    80205df8:	8be080e7          	jalr	-1858(ra) # 802076b2 <eput>
  return 0;
    80205dfc:	4781                	li	a5,0
    80205dfe:	b701                	j	80205cfe <sys_rename+0x10c>
        eunlock(dst);
    80205e00:	8552                	mv	a0,s4
    80205e02:	00002097          	auipc	ra,0x2
    80205e06:	862080e7          	jalr	-1950(ra) # 80207664 <eunlock>
        goto fail;
    80205e0a:	b5c9                	j	80205ccc <sys_rename+0xda>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205e0c:	892a                	mv	s2,a0
  if (dst)
    80205e0e:	bdc9                	j	80205ce0 <sys_rename+0xee>

0000000080205e10 <sys_shutdown>:
uint64 sys_shutdown() {
    80205e10:	1141                	addi	sp,sp,-16
    80205e12:	e422                	sd	s0,8(sp)
    80205e14:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205e16:	4501                	li	a0,0
    80205e18:	4581                	li	a1,0
    80205e1a:	4601                	li	a2,0
    80205e1c:	4681                	li	a3,0
    80205e1e:	48a1                	li	a7,8
    80205e20:	00000073          	ecall
}
    80205e24:	4501                	li	a0,0
    80205e26:	6422                	ld	s0,8(sp)
    80205e28:	0141                	addi	sp,sp,16
    80205e2a:	8082                	ret

0000000080205e2c <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80205e2c:	14050863          	beqz	a0,80205f7c <get_path+0x150>
int get_path(char *path, int fd) {
    80205e30:	dc010113          	addi	sp,sp,-576
    80205e34:	22113c23          	sd	ra,568(sp)
    80205e38:	22813823          	sd	s0,560(sp)
    80205e3c:	22913423          	sd	s1,552(sp)
    80205e40:	23213023          	sd	s2,544(sp)
    80205e44:	21313c23          	sd	s3,536(sp)
    80205e48:	0480                	addi	s0,sp,576
    80205e4a:	89aa                	mv	s3,a0
    80205e4c:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    80205e4e:	00054783          	lbu	a5,0(a0)
    80205e52:	02f00713          	li	a4,47
    80205e56:	4501                	li	a0,0
    80205e58:	0ee78c63          	beq	a5,a4,80205f50 <get_path+0x124>

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    80205e5c:	02e00613          	li	a2,46
    char *rel = path;
    80205e60:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    80205e62:	02e00693          	li	a3,46
    80205e66:	00c79b63          	bne	a5,a2,80205e7c <get_path+0x50>
    80205e6a:	0014c783          	lbu	a5,1(s1)
    80205e6e:	00e79763          	bne	a5,a4,80205e7c <get_path+0x50>
        rel += 2;
    80205e72:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    80205e74:	0004c783          	lbu	a5,0(s1)
    80205e78:	fed789e3          	beq	a5,a3,80205e6a <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80205e7c:	f9c00793          	li	a5,-100
    80205e80:	0ef90563          	beq	s2,a5,80205f6a <get_path+0x13e>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80205e84:	0009079b          	sext.w	a5,s2
    80205e88:	473d                	li	a4,15
    80205e8a:	0ef76b63          	bltu	a4,a5,80205f80 <get_path+0x154>
        struct file *f = myproc()->ofile[fd];
    80205e8e:	ffffc097          	auipc	ra,0xffffc
    80205e92:	d40080e7          	jalr	-704(ra) # 80201bce <myproc>
    80205e96:	0969                	addi	s2,s2,26
    80205e98:	090e                	slli	s2,s2,0x3
    80205e9a:	954a                	add	a0,a0,s2
    80205e9c:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205e9e:	c3fd                	beqz	a5,80205f84 <get_path+0x158>
    80205ea0:	6f88                	ld	a0,24(a5)
    80205ea2:	10054783          	lbu	a5,256(a0)
    80205ea6:	8bc1                	andi	a5,a5,16
    80205ea8:	c3e5                	beqz	a5,80205f88 <get_path+0x15c>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205eaa:	10400613          	li	a2,260
    80205eae:	ec840593          	addi	a1,s0,-312
    80205eb2:	fffff097          	auipc	ra,0xfffff
    80205eb6:	09a080e7          	jalr	154(ra) # 80204f4c <get_abspath>
    80205eba:	0c054963          	bltz	a0,80205f8c <get_path+0x160>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    80205ebe:	10400613          	li	a2,260
    80205ec2:	ec840593          	addi	a1,s0,-312
    80205ec6:	dc040913          	addi	s2,s0,-576
    80205eca:	854a                	mv	a0,s2
    80205ecc:	ffffb097          	auipc	ra,0xffffb
    80205ed0:	9e8080e7          	jalr	-1560(ra) # 802008b4 <safestrcpy>
    int len = strlen(final);
    80205ed4:	854a                	mv	a0,s2
    80205ed6:	ffffb097          	auipc	ra,0xffffb
    80205eda:	a10080e7          	jalr	-1520(ra) # 802008e6 <strlen>
    if (len > 1) {
    80205ede:	4785                	li	a5,1
    80205ee0:	08a7dc63          	bge	a5,a0,80205f78 <get_path+0x14c>
        if (len + 1 >= sizeof(final)) return -1;
    80205ee4:	0015079b          	addiw	a5,a0,1
    80205ee8:	0007891b          	sext.w	s2,a5
    80205eec:	10300713          	li	a4,259
    80205ef0:	0b276063          	bltu	a4,s2,80205f90 <get_path+0x164>
        final[len++] = '/';
    80205ef4:	fd050793          	addi	a5,a0,-48
    80205ef8:	00878533          	add	a0,a5,s0
    80205efc:	02f00793          	li	a5,47
    80205f00:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    80205f04:	fd090793          	addi	a5,s2,-48
    80205f08:	97a2                	add	a5,a5,s0
    80205f0a:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205f0e:	8526                	mv	a0,s1
    80205f10:	ffffb097          	auipc	ra,0xffffb
    80205f14:	9d6080e7          	jalr	-1578(ra) # 802008e6 <strlen>
    80205f18:	0125053b          	addw	a0,a0,s2
    80205f1c:	10300793          	li	a5,259
    80205f20:	06a7ca63          	blt	a5,a0,80205f94 <get_path+0x168>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    80205f24:	10400613          	li	a2,260
    80205f28:	4126063b          	subw	a2,a2,s2
    80205f2c:	85a6                	mv	a1,s1
    80205f2e:	dc040493          	addi	s1,s0,-576
    80205f32:	01248533          	add	a0,s1,s2
    80205f36:	ffffb097          	auipc	ra,0xffffb
    80205f3a:	97e080e7          	jalr	-1666(ra) # 802008b4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    80205f3e:	10400613          	li	a2,260
    80205f42:	85a6                	mv	a1,s1
    80205f44:	854e                	mv	a0,s3
    80205f46:	ffffb097          	auipc	ra,0xffffb
    80205f4a:	96e080e7          	jalr	-1682(ra) # 802008b4 <safestrcpy>
    return 0;
    80205f4e:	4501                	li	a0,0
}
    80205f50:	23813083          	ld	ra,568(sp)
    80205f54:	23013403          	ld	s0,560(sp)
    80205f58:	22813483          	ld	s1,552(sp)
    80205f5c:	22013903          	ld	s2,544(sp)
    80205f60:	21813983          	ld	s3,536(sp)
    80205f64:	24010113          	addi	sp,sp,576
    80205f68:	8082                	ret
        base_de = myproc()->cwd;
    80205f6a:	ffffc097          	auipc	ra,0xffffc
    80205f6e:	c64080e7          	jalr	-924(ra) # 80201bce <myproc>
    80205f72:	15853503          	ld	a0,344(a0)
    80205f76:	bf15                	j	80205eaa <get_path+0x7e>
    int len = strlen(final);
    80205f78:	892a                	mv	s2,a0
    80205f7a:	bf51                	j	80205f0e <get_path+0xe2>
    if (path == 0) return -1;
    80205f7c:	557d                	li	a0,-1
}
    80205f7e:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    80205f80:	557d                	li	a0,-1
    80205f82:	b7f9                	j	80205f50 <get_path+0x124>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205f84:	557d                	li	a0,-1
    80205f86:	b7e9                	j	80205f50 <get_path+0x124>
    80205f88:	557d                	li	a0,-1
    80205f8a:	b7d9                	j	80205f50 <get_path+0x124>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205f8c:	557d                	li	a0,-1
    80205f8e:	b7c9                	j	80205f50 <get_path+0x124>
        if (len + 1 >= sizeof(final)) return -1;
    80205f90:	557d                	li	a0,-1
    80205f92:	bf7d                	j	80205f50 <get_path+0x124>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205f94:	557d                	li	a0,-1
    80205f96:	bf6d                	j	80205f50 <get_path+0x124>

0000000080205f98 <sys_openat>:


  uint64
sys_openat(void)
{
    80205f98:	714d                	addi	sp,sp,-336
    80205f9a:	e686                	sd	ra,328(sp)
    80205f9c:	e2a2                	sd	s0,320(sp)
    80205f9e:	fe26                	sd	s1,312(sp)
    80205fa0:	fa4a                	sd	s2,304(sp)
    80205fa2:	f64e                	sd	s3,296(sp)
    80205fa4:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80205fa6:	ec440593          	addi	a1,s0,-316
    80205faa:	4501                	li	a0,0
    80205fac:	ffffd097          	auipc	ra,0xffffd
    80205fb0:	362080e7          	jalr	866(ra) # 8020330e <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    80205fb4:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    80205fb6:	0e054d63          	bltz	a0,802060b0 <sys_openat+0x118>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205fba:	10400613          	li	a2,260
    80205fbe:	ec840593          	addi	a1,s0,-312
    80205fc2:	4505                	li	a0,1
    80205fc4:	ffffd097          	auipc	ra,0xffffd
    80205fc8:	3ce080e7          	jalr	974(ra) # 80203392 <argstr>
    if (argint(0, &dirfd) < 0 ||
    80205fcc:	0e054263          	bltz	a0,802060b0 <sys_openat+0x118>
        argint(2, &flags) < 0 ||
    80205fd0:	ec040593          	addi	a1,s0,-320
    80205fd4:	4509                	li	a0,2
    80205fd6:	ffffd097          	auipc	ra,0xffffd
    80205fda:	338080e7          	jalr	824(ra) # 8020330e <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205fde:	0c054963          	bltz	a0,802060b0 <sys_openat+0x118>
        argint(3, &mode) < 0)
    80205fe2:	ebc40593          	addi	a1,s0,-324
    80205fe6:	450d                	li	a0,3
    80205fe8:	ffffd097          	auipc	ra,0xffffd
    80205fec:	326080e7          	jalr	806(ra) # 8020330e <argint>
        argint(2, &flags) < 0 ||
    80205ff0:	0c054063          	bltz	a0,802060b0 <sys_openat+0x118>
    if (strlen(path) == 0)
    80205ff4:	ec840513          	addi	a0,s0,-312
    80205ff8:	ffffb097          	auipc	ra,0xffffb
    80205ffc:	8ee080e7          	jalr	-1810(ra) # 802008e6 <strlen>
    80206000:	c945                	beqz	a0,802060b0 <sys_openat+0x118>
        return -1;

    if (get_path(path, dirfd) < 0)
    80206002:	ec442583          	lw	a1,-316(s0)
    80206006:	ec840513          	addi	a0,s0,-312
    8020600a:	00000097          	auipc	ra,0x0
    8020600e:	e22080e7          	jalr	-478(ra) # 80205e2c <get_path>
    80206012:	0e054d63          	bltz	a0,8020610c <sys_openat+0x174>
        return -1;

    if (flags & LINUX_O_CREAT) {
    80206016:	ec042783          	lw	a5,-320(s0)
    8020601a:	0407f713          	andi	a4,a5,64
    8020601e:	c709                	beqz	a4,80206028 <sys_openat+0x90>
        flags |= O_CREATE; 
    80206020:	2007e793          	ori	a5,a5,512
    80206024:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    80206028:	ec042783          	lw	a5,-320(s0)
    8020602c:	2007f793          	andi	a5,a5,512
    80206030:	cbc1                	beqz	a5,802060c0 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    80206032:	ebc42603          	lw	a2,-324(s0)
    80206036:	4589                	li	a1,2
    80206038:	ec840513          	addi	a0,s0,-312
    8020603c:	fffff097          	auipc	ra,0xfffff
    80206040:	29e080e7          	jalr	670(ra) # 802052da <create>
    80206044:	892a                	mv	s2,a0
        if (ep == 0)
    80206046:	c569                	beqz	a0,80206110 <sys_openat+0x178>
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80206048:	ffffe097          	auipc	ra,0xffffe
    8020604c:	274080e7          	jalr	628(ra) # 802042bc <filealloc>
    80206050:	89aa                	mv	s3,a0
    80206052:	c961                	beqz	a0,80206122 <sys_openat+0x18a>
    80206054:	fffff097          	auipc	ra,0xfffff
    80206058:	e88080e7          	jalr	-376(ra) # 80204edc <fdalloc>
    8020605c:	84aa                	mv	s1,a0
    8020605e:	0a054d63          	bltz	a0,80206118 <sys_openat+0x180>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    80206062:	10094783          	lbu	a5,256(s2)
    80206066:	8bc1                	andi	a5,a5,16
    80206068:	e791                	bnez	a5,80206074 <sys_openat+0xdc>
    8020606a:	ec042783          	lw	a5,-320(s0)
    8020606e:	4007f793          	andi	a5,a5,1024
    80206072:	e7d9                	bnez	a5,80206100 <sys_openat+0x168>
        etrunc(ep);

    f->type = FD_ENTRY;
    80206074:	4789                	li	a5,2
    80206076:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    8020607a:	ec042783          	lw	a5,-320(s0)
    8020607e:	0047f693          	andi	a3,a5,4
    80206082:	4701                	li	a4,0
    80206084:	c299                	beqz	a3,8020608a <sys_openat+0xf2>
    80206086:	10892703          	lw	a4,264(s2)
    8020608a:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    8020608e:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80206092:	0017c713          	xori	a4,a5,1
    80206096:	8b05                	andi	a4,a4,1
    80206098:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    8020609c:	8b8d                	andi	a5,a5,3
    8020609e:	00f037b3          	snez	a5,a5
    802060a2:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    802060a6:	854a                	mv	a0,s2
    802060a8:	00001097          	auipc	ra,0x1
    802060ac:	5bc080e7          	jalr	1468(ra) # 80207664 <eunlock>
    return fd;
}
    802060b0:	8526                	mv	a0,s1
    802060b2:	60b6                	ld	ra,328(sp)
    802060b4:	6416                	ld	s0,320(sp)
    802060b6:	74f2                	ld	s1,312(sp)
    802060b8:	7952                	ld	s2,304(sp)
    802060ba:	79b2                	ld	s3,296(sp)
    802060bc:	6171                	addi	sp,sp,336
    802060be:	8082                	ret
        if ((ep = ename(path)) == 0)
    802060c0:	ec840513          	addi	a0,s0,-312
    802060c4:	00002097          	auipc	ra,0x2
    802060c8:	cf8080e7          	jalr	-776(ra) # 80207dbc <ename>
    802060cc:	892a                	mv	s2,a0
    802060ce:	c139                	beqz	a0,80206114 <sys_openat+0x17c>
        elock(ep);
    802060d0:	00001097          	auipc	ra,0x1
    802060d4:	55e080e7          	jalr	1374(ra) # 8020762e <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    802060d8:	10094783          	lbu	a5,256(s2)
    802060dc:	8bc1                	andi	a5,a5,16
    802060de:	d7ad                	beqz	a5,80206048 <sys_openat+0xb0>
    802060e0:	ec042783          	lw	a5,-320(s0)
    802060e4:	8b8d                	andi	a5,a5,3
    802060e6:	d3ad                	beqz	a5,80206048 <sys_openat+0xb0>
            eunlock(ep);
    802060e8:	854a                	mv	a0,s2
    802060ea:	00001097          	auipc	ra,0x1
    802060ee:	57a080e7          	jalr	1402(ra) # 80207664 <eunlock>
            eput(ep);
    802060f2:	854a                	mv	a0,s2
    802060f4:	00001097          	auipc	ra,0x1
    802060f8:	5be080e7          	jalr	1470(ra) # 802076b2 <eput>
            return -1;
    802060fc:	54fd                	li	s1,-1
    802060fe:	bf4d                	j	802060b0 <sys_openat+0x118>
        etrunc(ep);
    80206100:	854a                	mv	a0,s2
    80206102:	00001097          	auipc	ra,0x1
    80206106:	4c2080e7          	jalr	1218(ra) # 802075c4 <etrunc>
    8020610a:	b7ad                	j	80206074 <sys_openat+0xdc>
        return -1;
    8020610c:	54fd                	li	s1,-1
    8020610e:	b74d                	j	802060b0 <sys_openat+0x118>
            return -1;
    80206110:	54fd                	li	s1,-1
    80206112:	bf79                	j	802060b0 <sys_openat+0x118>
            return -1;
    80206114:	54fd                	li	s1,-1
    80206116:	bf69                	j	802060b0 <sys_openat+0x118>
        if (f) fileclose(f);
    80206118:	854e                	mv	a0,s3
    8020611a:	ffffe097          	auipc	ra,0xffffe
    8020611e:	25e080e7          	jalr	606(ra) # 80204378 <fileclose>
        eunlock(ep);
    80206122:	854a                	mv	a0,s2
    80206124:	00001097          	auipc	ra,0x1
    80206128:	540080e7          	jalr	1344(ra) # 80207664 <eunlock>
        eput(ep);
    8020612c:	854a                	mv	a0,s2
    8020612e:	00001097          	auipc	ra,0x1
    80206132:	584080e7          	jalr	1412(ra) # 802076b2 <eput>
        return -1;
    80206136:	54fd                	li	s1,-1
    80206138:	bfa5                	j	802060b0 <sys_openat+0x118>

000000008020613a <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    8020613a:	7169                	addi	sp,sp,-304
    8020613c:	f606                	sd	ra,296(sp)
    8020613e:	f222                	sd	s0,288(sp)
    80206140:	ee26                	sd	s1,280(sp)
    80206142:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206144:	fdc40593          	addi	a1,s0,-36
    80206148:	4501                	li	a0,0
    8020614a:	ffffd097          	auipc	ra,0xffffd
    8020614e:	1c4080e7          	jalr	452(ra) # 8020330e <argint>
    return -1;
    80206152:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206154:	06054863          	bltz	a0,802061c4 <sys_mkdirat+0x8a>
    80206158:	10400613          	li	a2,260
    8020615c:	ed040593          	addi	a1,s0,-304
    80206160:	4505                	li	a0,1
    80206162:	ffffd097          	auipc	ra,0xffffd
    80206166:	230080e7          	jalr	560(ra) # 80203392 <argstr>
    return -1;
    8020616a:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    8020616c:	04054c63          	bltz	a0,802061c4 <sys_mkdirat+0x8a>
    80206170:	fd840593          	addi	a1,s0,-40
    80206174:	4509                	li	a0,2
    80206176:	ffffd097          	auipc	ra,0xffffd
    8020617a:	198080e7          	jalr	408(ra) # 8020330e <argint>
    return -1;
    8020617e:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206180:	04054263          	bltz	a0,802061c4 <sys_mkdirat+0x8a>
  if(get_path(path, dirfd) < 0)
    80206184:	fdc42583          	lw	a1,-36(s0)
    80206188:	ed040513          	addi	a0,s0,-304
    8020618c:	00000097          	auipc	ra,0x0
    80206190:	ca0080e7          	jalr	-864(ra) # 80205e2c <get_path>
    return -1;
    80206194:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206196:	02054763          	bltz	a0,802061c4 <sys_mkdirat+0x8a>
  if((ep = create(path, T_DIR, mode)) == 0)
    8020619a:	fd842603          	lw	a2,-40(s0)
    8020619e:	4585                	li	a1,1
    802061a0:	ed040513          	addi	a0,s0,-304
    802061a4:	fffff097          	auipc	ra,0xfffff
    802061a8:	136080e7          	jalr	310(ra) # 802052da <create>
    802061ac:	84aa                	mv	s1,a0
    802061ae:	c10d                	beqz	a0,802061d0 <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    802061b0:	00001097          	auipc	ra,0x1
    802061b4:	4b4080e7          	jalr	1204(ra) # 80207664 <eunlock>
  eput(ep);
    802061b8:	8526                	mv	a0,s1
    802061ba:	00001097          	auipc	ra,0x1
    802061be:	4f8080e7          	jalr	1272(ra) # 802076b2 <eput>
  return 0;
    802061c2:	4781                	li	a5,0
}
    802061c4:	853e                	mv	a0,a5
    802061c6:	70b2                	ld	ra,296(sp)
    802061c8:	7412                	ld	s0,288(sp)
    802061ca:	64f2                	ld	s1,280(sp)
    802061cc:	6155                	addi	sp,sp,304
    802061ce:	8082                	ret
    return -1;
    802061d0:	57fd                	li	a5,-1
    802061d2:	bfcd                	j	802061c4 <sys_mkdirat+0x8a>

00000000802061d4 <sys_unlink>:

uint64
sys_unlink(void)
{
    802061d4:	7169                	addi	sp,sp,-304
    802061d6:	f606                	sd	ra,296(sp)
    802061d8:	f222                	sd	s0,288(sp)
    802061da:	ee26                	sd	s1,280(sp)
    802061dc:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802061de:	fdc40593          	addi	a1,s0,-36
    802061e2:	4501                	li	a0,0
    802061e4:	ffffd097          	auipc	ra,0xffffd
    802061e8:	12a080e7          	jalr	298(ra) # 8020330e <argint>
    return -1;
    802061ec:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802061ee:	02054d63          	bltz	a0,80206228 <sys_unlink+0x54>
    802061f2:	10400613          	li	a2,260
    802061f6:	ed040593          	addi	a1,s0,-304
    802061fa:	4505                	li	a0,1
    802061fc:	ffffd097          	auipc	ra,0xffffd
    80206200:	196080e7          	jalr	406(ra) # 80203392 <argstr>
    return -1;
    80206204:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206206:	02054163          	bltz	a0,80206228 <sys_unlink+0x54>
    8020620a:	fd840593          	addi	a1,s0,-40
    8020620e:	4509                	li	a0,2
    80206210:	ffffd097          	auipc	ra,0xffffd
    80206214:	0fe080e7          	jalr	254(ra) # 8020330e <argint>
    80206218:	10054363          	bltz	a0,8020631e <sys_unlink+0x14a>
  if(flags != 0 && flags != 0x200)
    8020621c:	fd842703          	lw	a4,-40(s0)
    80206220:	dff77713          	andi	a4,a4,-513
    return -1;
    80206224:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    80206226:	c719                	beqz	a4,80206234 <sys_unlink+0x60>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    80206228:	853e                	mv	a0,a5
    8020622a:	70b2                	ld	ra,296(sp)
    8020622c:	7412                	ld	s0,288(sp)
    8020622e:	64f2                	ld	s1,280(sp)
    80206230:	6155                	addi	sp,sp,304
    80206232:	8082                	ret
  if(get_path(path, dirfd) < 0)
    80206234:	fdc42583          	lw	a1,-36(s0)
    80206238:	ed040513          	addi	a0,s0,-304
    8020623c:	00000097          	auipc	ra,0x0
    80206240:	bf0080e7          	jalr	-1040(ra) # 80205e2c <get_path>
    return -1;
    80206244:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206246:	fe0541e3          	bltz	a0,80206228 <sys_unlink+0x54>
  int len = strlen(path);
    8020624a:	ed040493          	addi	s1,s0,-304
    8020624e:	8526                	mv	a0,s1
    80206250:	ffffa097          	auipc	ra,0xffffa
    80206254:	696080e7          	jalr	1686(ra) # 802008e6 <strlen>
  char *s = path + len - 1;
    80206258:	157d                	addi	a0,a0,-1
    8020625a:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    8020625c:	02f00713          	li	a4,47
    80206260:	86a6                	mv	a3,s1
    80206262:	00956963          	bltu	a0,s1,80206274 <sys_unlink+0xa0>
    80206266:	00054783          	lbu	a5,0(a0)
    8020626a:	06e79863          	bne	a5,a4,802062da <sys_unlink+0x106>
    s--;
    8020626e:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    80206270:	fed57be3          	bgeu	a0,a3,80206266 <sys_unlink+0x92>
  if((ep = ename(path)) == NULL)
    80206274:	ed040513          	addi	a0,s0,-304
    80206278:	00002097          	auipc	ra,0x2
    8020627c:	b44080e7          	jalr	-1212(ra) # 80207dbc <ename>
    80206280:	84aa                	mv	s1,a0
    80206282:	c155                	beqz	a0,80206326 <sys_unlink+0x152>
  elock(ep);
    80206284:	00001097          	auipc	ra,0x1
    80206288:	3aa080e7          	jalr	938(ra) # 8020762e <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020628c:	1004c783          	lbu	a5,256(s1)
    80206290:	8bc1                	andi	a5,a5,16
    80206292:	c799                	beqz	a5,802062a0 <sys_unlink+0xcc>
    80206294:	8526                	mv	a0,s1
    80206296:	fffff097          	auipc	ra,0xfffff
    8020629a:	c88080e7          	jalr	-888(ra) # 80204f1e <isdirempty>
    8020629e:	c525                	beqz	a0,80206306 <sys_unlink+0x132>
  elock(ep->parent);
    802062a0:	1204b503          	ld	a0,288(s1)
    802062a4:	00001097          	auipc	ra,0x1
    802062a8:	38a080e7          	jalr	906(ra) # 8020762e <elock>
  eremove(ep);
    802062ac:	8526                	mv	a0,s1
    802062ae:	00001097          	auipc	ra,0x1
    802062b2:	24c080e7          	jalr	588(ra) # 802074fa <eremove>
  eunlock(ep->parent);
    802062b6:	1204b503          	ld	a0,288(s1)
    802062ba:	00001097          	auipc	ra,0x1
    802062be:	3aa080e7          	jalr	938(ra) # 80207664 <eunlock>
  eunlock(ep);
    802062c2:	8526                	mv	a0,s1
    802062c4:	00001097          	auipc	ra,0x1
    802062c8:	3a0080e7          	jalr	928(ra) # 80207664 <eunlock>
  eput(ep);
    802062cc:	8526                	mv	a0,s1
    802062ce:	00001097          	auipc	ra,0x1
    802062d2:	3e4080e7          	jalr	996(ra) # 802076b2 <eput>
  return 0;
    802062d6:	4781                	li	a5,0
    802062d8:	bf81                	j	80206228 <sys_unlink+0x54>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    802062da:	ed040793          	addi	a5,s0,-304
    802062de:	f8f56be3          	bltu	a0,a5,80206274 <sys_unlink+0xa0>
    802062e2:	00054703          	lbu	a4,0(a0)
    802062e6:	02e00793          	li	a5,46
    802062ea:	f8f715e3          	bne	a4,a5,80206274 <sys_unlink+0xa0>
    802062ee:	ed040793          	addi	a5,s0,-304
    802062f2:	02f50863          	beq	a0,a5,80206322 <sys_unlink+0x14e>
    802062f6:	fff54703          	lbu	a4,-1(a0)
    802062fa:	02f00793          	li	a5,47
    802062fe:	f6f71be3          	bne	a4,a5,80206274 <sys_unlink+0xa0>
    return -1;
    80206302:	57fd                	li	a5,-1
    80206304:	b715                	j	80206228 <sys_unlink+0x54>
    eunlock(ep);
    80206306:	8526                	mv	a0,s1
    80206308:	00001097          	auipc	ra,0x1
    8020630c:	35c080e7          	jalr	860(ra) # 80207664 <eunlock>
    eput(ep);
    80206310:	8526                	mv	a0,s1
    80206312:	00001097          	auipc	ra,0x1
    80206316:	3a0080e7          	jalr	928(ra) # 802076b2 <eput>
    return -1;
    8020631a:	57fd                	li	a5,-1
    8020631c:	b731                	j	80206228 <sys_unlink+0x54>
    return -1;
    8020631e:	57fd                	li	a5,-1
    80206320:	b721                	j	80206228 <sys_unlink+0x54>
    return -1;
    80206322:	57fd                	li	a5,-1
    80206324:	b711                	j	80206228 <sys_unlink+0x54>
    return -1;
    80206326:	57fd                	li	a5,-1
    80206328:	b701                	j	80206228 <sys_unlink+0x54>

000000008020632a <sys_mount>:

uint64
sys_mount(void)
{
    8020632a:	1141                	addi	sp,sp,-16
    8020632c:	e422                	sd	s0,8(sp)
    8020632e:	0800                	addi	s0,sp,16
  return 0;
}
    80206330:	4501                	li	a0,0
    80206332:	6422                	ld	s0,8(sp)
    80206334:	0141                	addi	sp,sp,16
    80206336:	8082                	ret

0000000080206338 <sys_umount>:

uint64
sys_umount(void)
{
    80206338:	1141                	addi	sp,sp,-16
    8020633a:	e422                	sd	s0,8(sp)
    8020633c:	0800                	addi	s0,sp,16
  return 0;
}
    8020633e:	4501                	li	a0,0
    80206340:	6422                	ld	s0,8(sp)
    80206342:	0141                	addi	sp,sp,16
    80206344:	8082                	ret
	...

0000000080206350 <kernelvec>:
    80206350:	7111                	addi	sp,sp,-256
    80206352:	e006                	sd	ra,0(sp)
    80206354:	e40a                	sd	sp,8(sp)
    80206356:	e80e                	sd	gp,16(sp)
    80206358:	ec12                	sd	tp,24(sp)
    8020635a:	f016                	sd	t0,32(sp)
    8020635c:	f41a                	sd	t1,40(sp)
    8020635e:	f81e                	sd	t2,48(sp)
    80206360:	fc22                	sd	s0,56(sp)
    80206362:	e0a6                	sd	s1,64(sp)
    80206364:	e4aa                	sd	a0,72(sp)
    80206366:	e8ae                	sd	a1,80(sp)
    80206368:	ecb2                	sd	a2,88(sp)
    8020636a:	f0b6                	sd	a3,96(sp)
    8020636c:	f4ba                	sd	a4,104(sp)
    8020636e:	f8be                	sd	a5,112(sp)
    80206370:	fcc2                	sd	a6,120(sp)
    80206372:	e146                	sd	a7,128(sp)
    80206374:	e54a                	sd	s2,136(sp)
    80206376:	e94e                	sd	s3,144(sp)
    80206378:	ed52                	sd	s4,152(sp)
    8020637a:	f156                	sd	s5,160(sp)
    8020637c:	f55a                	sd	s6,168(sp)
    8020637e:	f95e                	sd	s7,176(sp)
    80206380:	fd62                	sd	s8,184(sp)
    80206382:	e1e6                	sd	s9,192(sp)
    80206384:	e5ea                	sd	s10,200(sp)
    80206386:	e9ee                	sd	s11,208(sp)
    80206388:	edf2                	sd	t3,216(sp)
    8020638a:	f1f6                	sd	t4,224(sp)
    8020638c:	f5fa                	sd	t5,232(sp)
    8020638e:	f9fe                	sd	t6,240(sp)
    80206390:	b01fc0ef          	jal	ra,80202e90 <kerneltrap>
    80206394:	6082                	ld	ra,0(sp)
    80206396:	6122                	ld	sp,8(sp)
    80206398:	61c2                	ld	gp,16(sp)
    8020639a:	7282                	ld	t0,32(sp)
    8020639c:	7322                	ld	t1,40(sp)
    8020639e:	73c2                	ld	t2,48(sp)
    802063a0:	7462                	ld	s0,56(sp)
    802063a2:	6486                	ld	s1,64(sp)
    802063a4:	6526                	ld	a0,72(sp)
    802063a6:	65c6                	ld	a1,80(sp)
    802063a8:	6666                	ld	a2,88(sp)
    802063aa:	7686                	ld	a3,96(sp)
    802063ac:	7726                	ld	a4,104(sp)
    802063ae:	77c6                	ld	a5,112(sp)
    802063b0:	7866                	ld	a6,120(sp)
    802063b2:	688a                	ld	a7,128(sp)
    802063b4:	692a                	ld	s2,136(sp)
    802063b6:	69ca                	ld	s3,144(sp)
    802063b8:	6a6a                	ld	s4,152(sp)
    802063ba:	7a8a                	ld	s5,160(sp)
    802063bc:	7b2a                	ld	s6,168(sp)
    802063be:	7bca                	ld	s7,176(sp)
    802063c0:	7c6a                	ld	s8,184(sp)
    802063c2:	6c8e                	ld	s9,192(sp)
    802063c4:	6d2e                	ld	s10,200(sp)
    802063c6:	6dce                	ld	s11,208(sp)
    802063c8:	6e6e                	ld	t3,216(sp)
    802063ca:	7e8e                	ld	t4,224(sp)
    802063cc:	7f2e                	ld	t5,232(sp)
    802063ce:	7fce                	ld	t6,240(sp)
    802063d0:	6111                	addi	sp,sp,256
    802063d2:	10200073          	sret
	...

00000000802063de <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    802063de:	1141                	addi	sp,sp,-16
    802063e0:	e406                	sd	ra,8(sp)
    802063e2:	e022                	sd	s0,0(sp)
    802063e4:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    802063e6:	00005597          	auipc	a1,0x5
    802063ea:	a4a58593          	addi	a1,a1,-1462 # 8020ae30 <digits+0xab0>
    802063ee:	00024517          	auipc	a0,0x24
    802063f2:	61a50513          	addi	a0,a0,1562 # 8022aa08 <tickslock>
    802063f6:	ffffa097          	auipc	ra,0xffffa
    802063fa:	28c080e7          	jalr	652(ra) # 80200682 <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    802063fe:	60a2                	ld	ra,8(sp)
    80206400:	6402                	ld	s0,0(sp)
    80206402:	0141                	addi	sp,sp,16
    80206404:	8082                	ret

0000000080206406 <set_next_timeout>:

void
set_next_timeout() {
    80206406:	1141                	addi	sp,sp,-16
    80206408:	e422                	sd	s0,8(sp)
    8020640a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020640c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80206410:	001dc7b7          	lui	a5,0x1dc
    80206414:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80206418:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020641a:	4581                	li	a1,0
    8020641c:	4601                	li	a2,0
    8020641e:	4681                	li	a3,0
    80206420:	4881                	li	a7,0
    80206422:	00000073          	ecall
}
    80206426:	6422                	ld	s0,8(sp)
    80206428:	0141                	addi	sp,sp,16
    8020642a:	8082                	ret

000000008020642c <timer_tick>:

void timer_tick() {
    8020642c:	1101                	addi	sp,sp,-32
    8020642e:	ec06                	sd	ra,24(sp)
    80206430:	e822                	sd	s0,16(sp)
    80206432:	e426                	sd	s1,8(sp)
    80206434:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80206436:	00024497          	auipc	s1,0x24
    8020643a:	5d248493          	addi	s1,s1,1490 # 8022aa08 <tickslock>
    8020643e:	8526                	mv	a0,s1
    80206440:	ffffa097          	auipc	ra,0xffffa
    80206444:	286080e7          	jalr	646(ra) # 802006c6 <acquire>
    ticks++;
    80206448:	4c9c                	lw	a5,24(s1)
    8020644a:	2785                	addiw	a5,a5,1
    8020644c:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    8020644e:	00024517          	auipc	a0,0x24
    80206452:	5d250513          	addi	a0,a0,1490 # 8022aa20 <ticks>
    80206456:	ffffc097          	auipc	ra,0xffffc
    8020645a:	202080e7          	jalr	514(ra) # 80202658 <wakeup>
    release(&tickslock);
    8020645e:	8526                	mv	a0,s1
    80206460:	ffffa097          	auipc	ra,0xffffa
    80206464:	2ba080e7          	jalr	698(ra) # 8020071a <release>
    set_next_timeout();
    80206468:	00000097          	auipc	ra,0x0
    8020646c:	f9e080e7          	jalr	-98(ra) # 80206406 <set_next_timeout>
}
    80206470:	60e2                	ld	ra,24(sp)
    80206472:	6442                	ld	s0,16(sp)
    80206474:	64a2                	ld	s1,8(sp)
    80206476:	6105                	addi	sp,sp,32
    80206478:	8082                	ret

000000008020647a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020647a:	1141                	addi	sp,sp,-16
    8020647c:	e406                	sd	ra,8(sp)
    8020647e:	e022                	sd	s0,0(sp)
    80206480:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80206482:	00002097          	auipc	ra,0x2
    80206486:	e74080e7          	jalr	-396(ra) # 802082f6 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020648a:	60a2                	ld	ra,8(sp)
    8020648c:	6402                	ld	s0,0(sp)
    8020648e:	0141                	addi	sp,sp,16
    80206490:	8082                	ret

0000000080206492 <disk_read>:

void disk_read(struct buf *b)
{
    80206492:	1141                	addi	sp,sp,-16
    80206494:	e406                	sd	ra,8(sp)
    80206496:	e022                	sd	s0,0(sp)
    80206498:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020649a:	4581                	li	a1,0
    8020649c:	00002097          	auipc	ra,0x2
    802064a0:	fe0080e7          	jalr	-32(ra) # 8020847c <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    802064a4:	60a2                	ld	ra,8(sp)
    802064a6:	6402                	ld	s0,0(sp)
    802064a8:	0141                	addi	sp,sp,16
    802064aa:	8082                	ret

00000000802064ac <disk_write>:

void disk_write(struct buf *b)
{
    802064ac:	1141                	addi	sp,sp,-16
    802064ae:	e406                	sd	ra,8(sp)
    802064b0:	e022                	sd	s0,0(sp)
    802064b2:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    802064b4:	4585                	li	a1,1
    802064b6:	00002097          	auipc	ra,0x2
    802064ba:	fc6080e7          	jalr	-58(ra) # 8020847c <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    802064be:	60a2                	ld	ra,8(sp)
    802064c0:	6402                	ld	s0,0(sp)
    802064c2:	0141                	addi	sp,sp,16
    802064c4:	8082                	ret

00000000802064c6 <disk_intr>:

void disk_intr(void)
{
    802064c6:	1141                	addi	sp,sp,-16
    802064c8:	e406                	sd	ra,8(sp)
    802064ca:	e022                	sd	s0,0(sp)
    802064cc:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    802064ce:	00002097          	auipc	ra,0x2
    802064d2:	23a080e7          	jalr	570(ra) # 80208708 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    802064d6:	60a2                	ld	ra,8(sp)
    802064d8:	6402                	ld	s0,0(sp)
    802064da:	0141                	addi	sp,sp,16
    802064dc:	8082                	ret

00000000802064de <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    802064de:	1101                	addi	sp,sp,-32
    802064e0:	ec06                	sd	ra,24(sp)
    802064e2:	e822                	sd	s0,16(sp)
    802064e4:	e426                	sd	s1,8(sp)
    802064e6:	e04a                	sd	s2,0(sp)
    802064e8:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    802064ea:	100007b7          	lui	a5,0x10000
    802064ee:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    802064f0:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    802064f2:	00a7ea63          	bltu	a5,a0,80206506 <read_fat+0x28>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802064f6:	00024797          	auipc	a5,0x24
    802064fa:	53a7a783          	lw	a5,1338(a5) # 8022aa30 <fat+0x8>
    802064fe:	2785                	addiw	a5,a5,1
        return 0;
    80206500:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206502:	00a7f963          	bgeu	a5,a0,80206514 <read_fat+0x36>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80206506:	8526                	mv	a0,s1
    80206508:	60e2                	ld	ra,24(sp)
    8020650a:	6442                	ld	s0,16(sp)
    8020650c:	64a2                	ld	s1,8(sp)
    8020650e:	6902                	ld	s2,0(sp)
    80206510:	6105                	addi	sp,sp,32
    80206512:	8082                	ret
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206514:	0025149b          	slliw	s1,a0,0x2
    80206518:	00024917          	auipc	s2,0x24
    8020651c:	51090913          	addi	s2,s2,1296 # 8022aa28 <fat>
    80206520:	01095783          	lhu	a5,16(s2)
    80206524:	02f4d7bb          	divuw	a5,s1,a5
    80206528:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    8020652c:	9dbd                	addw	a1,a1,a5
    8020652e:	4501                	li	a0,0
    80206530:	ffffe097          	auipc	ra,0xffffe
    80206534:	9c8080e7          	jalr	-1592(ra) # 80203ef8 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80206538:	01095783          	lhu	a5,16(s2)
    8020653c:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    80206540:	1482                	slli	s1,s1,0x20
    80206542:	9081                	srli	s1,s1,0x20
    80206544:	009507b3          	add	a5,a0,s1
    80206548:	4fa4                	lw	s1,88(a5)
    brelse(b);
    8020654a:	ffffe097          	auipc	ra,0xffffe
    8020654e:	ada080e7          	jalr	-1318(ra) # 80204024 <brelse>
    return next_clus;
    80206552:	bf55                	j	80206506 <read_fat+0x28>

0000000080206554 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80206554:	711d                	addi	sp,sp,-96
    80206556:	ec86                	sd	ra,88(sp)
    80206558:	e8a2                	sd	s0,80(sp)
    8020655a:	e4a6                	sd	s1,72(sp)
    8020655c:	e0ca                	sd	s2,64(sp)
    8020655e:	fc4e                	sd	s3,56(sp)
    80206560:	f852                	sd	s4,48(sp)
    80206562:	f456                	sd	s5,40(sp)
    80206564:	f05a                	sd	s6,32(sp)
    80206566:	ec5e                	sd	s7,24(sp)
    80206568:	e862                	sd	s8,16(sp)
    8020656a:	e466                	sd	s9,8(sp)
    8020656c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020656e:	00024797          	auipc	a5,0x24
    80206572:	4ba78793          	addi	a5,a5,1210 # 8022aa28 <fat>
    80206576:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020657a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020657e:	539c                	lw	a5,32(a5)
    80206580:	10078363          	beqz	a5,80206686 <alloc_clus+0x132>
    80206584:	0029591b          	srliw	s2,s2,0x2
    80206588:	0009099b          	sext.w	s3,s2
    8020658c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020658e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206592:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206594:	00024c97          	auipc	s9,0x24
    80206598:	494c8c93          	addi	s9,s9,1172 # 8022aa28 <fat>
    8020659c:	a0c9                	j	8020665e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020659e:	100007b7          	lui	a5,0x10000
    802065a2:	17fd                	addi	a5,a5,-1 # fffffff <_entry-0x70200001>
    802065a4:	c29c                	sw	a5,0(a3)
                bwrite(b);
    802065a6:	8552                	mv	a0,s4
    802065a8:	ffffe097          	auipc	ra,0xffffe
    802065ac:	a40080e7          	jalr	-1472(ra) # 80203fe8 <bwrite>
                brelse(b);
    802065b0:	8552                	mv	a0,s4
    802065b2:	ffffe097          	auipc	ra,0xffffe
    802065b6:	a72080e7          	jalr	-1422(ra) # 80204024 <brelse>
                uint32 clus = i * ent_per_sec + j;
    802065ba:	0369093b          	mulw	s2,s2,s6
    802065be:	0099093b          	addw	s2,s2,s1
    802065c2:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802065c6:	00024717          	auipc	a4,0x24
    802065ca:	46270713          	addi	a4,a4,1122 # 8022aa28 <fat>
    802065ce:	01274783          	lbu	a5,18(a4)
    802065d2:	ffe9099b          	addiw	s3,s2,-2
    802065d6:	02f989bb          	mulw	s3,s3,a5
    802065da:	4318                	lw	a4,0(a4)
    802065dc:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802065e0:	c7b1                	beqz	a5,8020662c <alloc_clus+0xd8>
    802065e2:	4901                	li	s2,0
    802065e4:	00024a17          	auipc	s4,0x24
    802065e8:	444a0a13          	addi	s4,s4,1092 # 8022aa28 <fat>
        b = bread(0, sec++);
    802065ec:	013905bb          	addw	a1,s2,s3
    802065f0:	4501                	li	a0,0
    802065f2:	ffffe097          	auipc	ra,0xffffe
    802065f6:	906080e7          	jalr	-1786(ra) # 80203ef8 <bread>
    802065fa:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    802065fc:	20000613          	li	a2,512
    80206600:	4581                	li	a1,0
    80206602:	05850513          	addi	a0,a0,88
    80206606:	ffffa097          	auipc	ra,0xffffa
    8020660a:	15c080e7          	jalr	348(ra) # 80200762 <memset>
        bwrite(b);
    8020660e:	8526                	mv	a0,s1
    80206610:	ffffe097          	auipc	ra,0xffffe
    80206614:	9d8080e7          	jalr	-1576(ra) # 80203fe8 <bwrite>
        brelse(b);
    80206618:	8526                	mv	a0,s1
    8020661a:	ffffe097          	auipc	ra,0xffffe
    8020661e:	a0a080e7          	jalr	-1526(ra) # 80204024 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206622:	2905                	addiw	s2,s2,1
    80206624:	012a4783          	lbu	a5,18(s4)
    80206628:	fcf942e3          	blt	s2,a5,802065ec <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020662c:	8556                	mv	a0,s5
    8020662e:	60e6                	ld	ra,88(sp)
    80206630:	6446                	ld	s0,80(sp)
    80206632:	64a6                	ld	s1,72(sp)
    80206634:	6906                	ld	s2,64(sp)
    80206636:	79e2                	ld	s3,56(sp)
    80206638:	7a42                	ld	s4,48(sp)
    8020663a:	7aa2                	ld	s5,40(sp)
    8020663c:	7b02                	ld	s6,32(sp)
    8020663e:	6be2                	ld	s7,24(sp)
    80206640:	6c42                	ld	s8,16(sp)
    80206642:	6ca2                	ld	s9,8(sp)
    80206644:	6125                	addi	sp,sp,96
    80206646:	8082                	ret
        brelse(b);
    80206648:	8552                	mv	a0,s4
    8020664a:	ffffe097          	auipc	ra,0xffffe
    8020664e:	9da080e7          	jalr	-1574(ra) # 80204024 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206652:	2b05                	addiw	s6,s6,1
    80206654:	2b85                	addiw	s7,s7,1 # fffffffffffff001 <ebss_clear+0xffffffff7fdcc001>
    80206656:	020ca783          	lw	a5,32(s9)
    8020665a:	02fb7663          	bgeu	s6,a5,80206686 <alloc_clus+0x132>
        b = bread(dev, sec);
    8020665e:	85de                	mv	a1,s7
    80206660:	8556                	mv	a0,s5
    80206662:	ffffe097          	auipc	ra,0xffffe
    80206666:	896080e7          	jalr	-1898(ra) # 80203ef8 <bread>
    8020666a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020666c:	fc098ee3          	beqz	s3,80206648 <alloc_clus+0xf4>
    80206670:	05850793          	addi	a5,a0,88
    80206674:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80206676:	86be                	mv	a3,a5
    80206678:	4398                	lw	a4,0(a5)
    8020667a:	d315                	beqz	a4,8020659e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020667c:	2485                	addiw	s1,s1,1
    8020667e:	0791                	addi	a5,a5,4
    80206680:	fe999be3          	bne	s3,s1,80206676 <alloc_clus+0x122>
    80206684:	b7d1                	j	80206648 <alloc_clus+0xf4>
    panic("no clusters");
    80206686:	00004517          	auipc	a0,0x4
    8020668a:	7b250513          	addi	a0,a0,1970 # 8020ae38 <digits+0xab8>
    8020668e:	ffffa097          	auipc	ra,0xffffa
    80206692:	ab6080e7          	jalr	-1354(ra) # 80200144 <panic>

0000000080206696 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206696:	00024797          	auipc	a5,0x24
    8020669a:	39a7a783          	lw	a5,922(a5) # 8022aa30 <fat+0x8>
    8020669e:	2785                	addiw	a5,a5,1
    802066a0:	06a7e963          	bltu	a5,a0,80206712 <write_fat+0x7c>
{
    802066a4:	7179                	addi	sp,sp,-48
    802066a6:	f406                	sd	ra,40(sp)
    802066a8:	f022                	sd	s0,32(sp)
    802066aa:	ec26                	sd	s1,24(sp)
    802066ac:	e84a                	sd	s2,16(sp)
    802066ae:	e44e                	sd	s3,8(sp)
    802066b0:	e052                	sd	s4,0(sp)
    802066b2:	1800                	addi	s0,sp,48
    802066b4:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802066b6:	0025149b          	slliw	s1,a0,0x2
    802066ba:	00024a17          	auipc	s4,0x24
    802066be:	36ea0a13          	addi	s4,s4,878 # 8022aa28 <fat>
    802066c2:	010a5783          	lhu	a5,16(s4)
    802066c6:	02f4d7bb          	divuw	a5,s1,a5
    802066ca:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    802066ce:	9dbd                	addw	a1,a1,a5
    802066d0:	4501                	li	a0,0
    802066d2:	ffffe097          	auipc	ra,0xffffe
    802066d6:	826080e7          	jalr	-2010(ra) # 80203ef8 <bread>
    802066da:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802066dc:	010a5783          	lhu	a5,16(s4)
    802066e0:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    802066e4:	1482                	slli	s1,s1,0x20
    802066e6:	9081                	srli	s1,s1,0x20
    802066e8:	94aa                	add	s1,s1,a0
    802066ea:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    802066ee:	ffffe097          	auipc	ra,0xffffe
    802066f2:	8fa080e7          	jalr	-1798(ra) # 80203fe8 <bwrite>
    brelse(b);
    802066f6:	854a                	mv	a0,s2
    802066f8:	ffffe097          	auipc	ra,0xffffe
    802066fc:	92c080e7          	jalr	-1748(ra) # 80204024 <brelse>
    return 0;
    80206700:	4501                	li	a0,0
}
    80206702:	70a2                	ld	ra,40(sp)
    80206704:	7402                	ld	s0,32(sp)
    80206706:	64e2                	ld	s1,24(sp)
    80206708:	6942                	ld	s2,16(sp)
    8020670a:	69a2                	ld	s3,8(sp)
    8020670c:	6a02                	ld	s4,0(sp)
    8020670e:	6145                	addi	sp,sp,48
    80206710:	8082                	ret
        return -1;
    80206712:	557d                	li	a0,-1
}
    80206714:	8082                	ret

0000000080206716 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80206716:	715d                	addi	sp,sp,-80
    80206718:	e486                	sd	ra,72(sp)
    8020671a:	e0a2                	sd	s0,64(sp)
    8020671c:	fc26                	sd	s1,56(sp)
    8020671e:	f84a                	sd	s2,48(sp)
    80206720:	f44e                	sd	s3,40(sp)
    80206722:	f052                	sd	s4,32(sp)
    80206724:	ec56                	sd	s5,24(sp)
    80206726:	e85a                	sd	s6,16(sp)
    80206728:	e45e                	sd	s7,8(sp)
    8020672a:	0880                	addi	s0,sp,80
    8020672c:	84aa                	mv	s1,a0
    8020672e:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    80206730:	00024b97          	auipc	s7,0x24
    80206734:	304bab83          	lw	s7,772(s7) # 8022aa34 <fat+0xc>
    80206738:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    8020673c:	11052703          	lw	a4,272(a0)
    80206740:	07377563          	bgeu	a4,s3,802067aa <reloc_clus+0x94>
    80206744:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    80206746:	10000ab7          	lui	s5,0x10000
    8020674a:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    8020674c:	a81d                	j	80206782 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    8020674e:	1144c503          	lbu	a0,276(s1)
    80206752:	00000097          	auipc	ra,0x0
    80206756:	e02080e7          	jalr	-510(ra) # 80206554 <alloc_clus>
    8020675a:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    8020675e:	85ca                	mv	a1,s2
    80206760:	10c4a503          	lw	a0,268(s1)
    80206764:	00000097          	auipc	ra,0x0
    80206768:	f32080e7          	jalr	-206(ra) # 80206696 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    8020676c:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    80206770:	1104a783          	lw	a5,272(s1)
    80206774:	2785                	addiw	a5,a5,1
    80206776:	0007871b          	sext.w	a4,a5
    8020677a:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    8020677e:	03377663          	bgeu	a4,s3,802067aa <reloc_clus+0x94>
        int clus = read_fat(entry->cur_clus);
    80206782:	10c4a503          	lw	a0,268(s1)
    80206786:	00000097          	auipc	ra,0x0
    8020678a:	d58080e7          	jalr	-680(ra) # 802064de <read_fat>
    8020678e:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206792:	fd2adde3          	bge	s5,s2,8020676c <reloc_clus+0x56>
            if (alloc) {
    80206796:	fa0b1ce3          	bnez	s6,8020674e <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    8020679a:	1044a783          	lw	a5,260(s1)
    8020679e:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    802067a2:	1004a823          	sw	zero,272(s1)
                return -1;
    802067a6:	557d                	li	a0,-1
    802067a8:	a881                	j	802067f8 <reloc_clus+0xe2>
    }
    if (clus_num < entry->clus_cnt) {
    802067aa:	04e9f163          	bgeu	s3,a4,802067ec <reloc_clus+0xd6>
        entry->cur_clus = entry->first_clus;
    802067ae:	1044a783          	lw	a5,260(s1)
    802067b2:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    802067b6:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    802067ba:	037a6963          	bltu	s4,s7,802067ec <reloc_clus+0xd6>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    802067be:	10000937          	lui	s2,0x10000
    802067c2:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    802067c4:	10c4a503          	lw	a0,268(s1)
    802067c8:	00000097          	auipc	ra,0x0
    802067cc:	d16080e7          	jalr	-746(ra) # 802064de <read_fat>
    802067d0:	2501                	sext.w	a0,a0
    802067d2:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    802067d6:	02a96c63          	bltu	s2,a0,8020680e <reloc_clus+0xf8>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    802067da:	1104a783          	lw	a5,272(s1)
    802067de:	2785                	addiw	a5,a5,1
    802067e0:	0007871b          	sext.w	a4,a5
    802067e4:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    802067e8:	fd376ee3          	bltu	a4,s3,802067c4 <reloc_clus+0xae>
        }
    }
    return off % fat.byts_per_clus;
    802067ec:	00024797          	auipc	a5,0x24
    802067f0:	2487a783          	lw	a5,584(a5) # 8022aa34 <fat+0xc>
    802067f4:	02fa753b          	remuw	a0,s4,a5
}
    802067f8:	60a6                	ld	ra,72(sp)
    802067fa:	6406                	ld	s0,64(sp)
    802067fc:	74e2                	ld	s1,56(sp)
    802067fe:	7942                	ld	s2,48(sp)
    80206800:	79a2                	ld	s3,40(sp)
    80206802:	7a02                	ld	s4,32(sp)
    80206804:	6ae2                	ld	s5,24(sp)
    80206806:	6b42                	ld	s6,16(sp)
    80206808:	6ba2                	ld	s7,8(sp)
    8020680a:	6161                	addi	sp,sp,80
    8020680c:	8082                	ret
                panic("reloc_clus");
    8020680e:	00004517          	auipc	a0,0x4
    80206812:	63a50513          	addi	a0,a0,1594 # 8020ae48 <digits+0xac8>
    80206816:	ffffa097          	auipc	ra,0xffffa
    8020681a:	92e080e7          	jalr	-1746(ra) # 80200144 <panic>

000000008020681e <rw_clus>:
{
    8020681e:	7119                	addi	sp,sp,-128
    80206820:	fc86                	sd	ra,120(sp)
    80206822:	f8a2                	sd	s0,112(sp)
    80206824:	f4a6                	sd	s1,104(sp)
    80206826:	f0ca                	sd	s2,96(sp)
    80206828:	ecce                	sd	s3,88(sp)
    8020682a:	e8d2                	sd	s4,80(sp)
    8020682c:	e4d6                	sd	s5,72(sp)
    8020682e:	e0da                	sd	s6,64(sp)
    80206830:	fc5e                	sd	s7,56(sp)
    80206832:	f862                	sd	s8,48(sp)
    80206834:	f466                	sd	s9,40(sp)
    80206836:	f06a                	sd	s10,32(sp)
    80206838:	ec6e                	sd	s11,24(sp)
    8020683a:	0100                	addi	s0,sp,128
    8020683c:	f8c43423          	sd	a2,-120(s0)
    80206840:	8b36                	mv	s6,a3
    80206842:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80206844:	00f706bb          	addw	a3,a4,a5
    80206848:	00024797          	auipc	a5,0x24
    8020684c:	1ec7a783          	lw	a5,492(a5) # 8022aa34 <fat+0xc>
    80206850:	02d7ef63          	bltu	a5,a3,8020688e <rw_clus+0x70>
    80206854:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206856:	00024797          	auipc	a5,0x24
    8020685a:	1d278793          	addi	a5,a5,466 # 8022aa28 <fat>
    8020685e:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206862:	ffe5099b          	addiw	s3,a0,-2
    80206866:	0127c603          	lbu	a2,18(a5)
    8020686a:	02c989bb          	mulw	s3,s3,a2
    8020686e:	439c                	lw	a5,0(a5)
    80206870:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206874:	02d757bb          	divuw	a5,a4,a3
    80206878:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    8020687c:	02d77abb          	remuw	s5,a4,a3
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206880:	0e0c0363          	beqz	s8,80206966 <rw_clus+0x148>
    80206884:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206886:	20000d93          	li	s11,512
        if (bad == -1) {
    8020688a:	5d7d                	li	s10,-1
    8020688c:	a095                	j	802068f0 <rw_clus+0xd2>
        panic("offset out of range");
    8020688e:	00004517          	auipc	a0,0x4
    80206892:	5ca50513          	addi	a0,a0,1482 # 8020ae58 <digits+0xad8>
    80206896:	ffffa097          	auipc	ra,0xffffa
    8020689a:	8ae080e7          	jalr	-1874(ra) # 80200144 <panic>
                bwrite(bp);
    8020689e:	854a                	mv	a0,s2
    802068a0:	ffffd097          	auipc	ra,0xffffd
    802068a4:	748080e7          	jalr	1864(ra) # 80203fe8 <bwrite>
        brelse(bp);
    802068a8:	854a                	mv	a0,s2
    802068aa:	ffffd097          	auipc	ra,0xffffd
    802068ae:	77a080e7          	jalr	1914(ra) # 80204024 <brelse>
        if (bad == -1) {
    802068b2:	a02d                	j	802068dc <rw_clus+0xbe>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    802068b4:	05890613          	addi	a2,s2,88
    802068b8:	1682                	slli	a3,a3,0x20
    802068ba:	9281                	srli	a3,a3,0x20
    802068bc:	963a                	add	a2,a2,a4
    802068be:	85da                	mv	a1,s6
    802068c0:	f8843503          	ld	a0,-120(s0)
    802068c4:	ffffc097          	auipc	ra,0xffffc
    802068c8:	e6e080e7          	jalr	-402(ra) # 80202732 <either_copyout>
    802068cc:	8baa                	mv	s7,a0
        brelse(bp);
    802068ce:	854a                	mv	a0,s2
    802068d0:	ffffd097          	auipc	ra,0xffffd
    802068d4:	754080e7          	jalr	1876(ra) # 80204024 <brelse>
        if (bad == -1) {
    802068d8:	07ab8763          	beq	s7,s10,80206946 <rw_clus+0x128>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802068dc:	01448a3b          	addw	s4,s1,s4
    802068e0:	01548abb          	addw	s5,s1,s5
    802068e4:	1482                	slli	s1,s1,0x20
    802068e6:	9081                	srli	s1,s1,0x20
    802068e8:	9b26                	add	s6,s6,s1
    802068ea:	2985                	addiw	s3,s3,1
    802068ec:	058a7d63          	bgeu	s4,s8,80206946 <rw_clus+0x128>
        bp = bread(0, sec);
    802068f0:	85ce                	mv	a1,s3
    802068f2:	4501                	li	a0,0
    802068f4:	ffffd097          	auipc	ra,0xffffd
    802068f8:	604080e7          	jalr	1540(ra) # 80203ef8 <bread>
    802068fc:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    802068fe:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206902:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206906:	40ed863b          	subw	a2,s11,a4
    8020690a:	86be                	mv	a3,a5
    8020690c:	2781                	sext.w	a5,a5
    8020690e:	0006059b          	sext.w	a1,a2
    80206912:	00f5f363          	bgeu	a1,a5,80206918 <rw_clus+0xfa>
    80206916:	86b2                	mv	a3,a2
    80206918:	0006849b          	sext.w	s1,a3
        if (write) {
    8020691c:	f80c8ce3          	beqz	s9,802068b4 <rw_clus+0x96>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206920:	05890513          	addi	a0,s2,88
    80206924:	1682                	slli	a3,a3,0x20
    80206926:	9281                	srli	a3,a3,0x20
    80206928:	865a                	mv	a2,s6
    8020692a:	f8843583          	ld	a1,-120(s0)
    8020692e:	953a                	add	a0,a0,a4
    80206930:	ffffc097          	auipc	ra,0xffffc
    80206934:	e38080e7          	jalr	-456(ra) # 80202768 <either_copyin>
    80206938:	f7a513e3          	bne	a0,s10,8020689e <rw_clus+0x80>
        brelse(bp);
    8020693c:	854a                	mv	a0,s2
    8020693e:	ffffd097          	auipc	ra,0xffffd
    80206942:	6e6080e7          	jalr	1766(ra) # 80204024 <brelse>
}
    80206946:	8552                	mv	a0,s4
    80206948:	70e6                	ld	ra,120(sp)
    8020694a:	7446                	ld	s0,112(sp)
    8020694c:	74a6                	ld	s1,104(sp)
    8020694e:	7906                	ld	s2,96(sp)
    80206950:	69e6                	ld	s3,88(sp)
    80206952:	6a46                	ld	s4,80(sp)
    80206954:	6aa6                	ld	s5,72(sp)
    80206956:	6b06                	ld	s6,64(sp)
    80206958:	7be2                	ld	s7,56(sp)
    8020695a:	7c42                	ld	s8,48(sp)
    8020695c:	7ca2                	ld	s9,40(sp)
    8020695e:	7d02                	ld	s10,32(sp)
    80206960:	6de2                	ld	s11,24(sp)
    80206962:	6109                	addi	sp,sp,128
    80206964:	8082                	ret
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206966:	8a62                	mv	s4,s8
    80206968:	bff9                	j	80206946 <rw_clus+0x128>

000000008020696a <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    8020696a:	7139                	addi	sp,sp,-64
    8020696c:	fc06                	sd	ra,56(sp)
    8020696e:	f822                	sd	s0,48(sp)
    80206970:	f426                	sd	s1,40(sp)
    80206972:	f04a                	sd	s2,32(sp)
    80206974:	ec4e                	sd	s3,24(sp)
    80206976:	e852                	sd	s4,16(sp)
    80206978:	e456                	sd	s5,8(sp)
    8020697a:	0080                	addi	s0,sp,64
    8020697c:	8a2a                	mv	s4,a0
    8020697e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206980:	00024517          	auipc	a0,0x24
    80206984:	23850513          	addi	a0,a0,568 # 8022abb8 <ecache>
    80206988:	ffffa097          	auipc	ra,0xffffa
    8020698c:	d3e080e7          	jalr	-706(ra) # 802006c6 <acquire>
    if (name) {
    80206990:	060a8b63          	beqz	s5,80206a06 <eget+0x9c>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206994:	00024497          	auipc	s1,0x24
    80206998:	1e44b483          	ld	s1,484(s1) # 8022ab78 <root+0x128>
    8020699c:	00024797          	auipc	a5,0x24
    802069a0:	0b478793          	addi	a5,a5,180 # 8022aa50 <root>
    802069a4:	06f48163          	beq	s1,a5,80206a06 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    802069a8:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    802069aa:	89be                	mv	s3,a5
    802069ac:	a029                	j	802069b6 <eget+0x4c>
    802069ae:	1284b483          	ld	s1,296(s1)
    802069b2:	05348a63          	beq	s1,s3,80206a06 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    802069b6:	11649783          	lh	a5,278(s1)
    802069ba:	ff279ae3          	bne	a5,s2,802069ae <eget+0x44>
    802069be:	1204b783          	ld	a5,288(s1)
    802069c2:	ff4796e3          	bne	a5,s4,802069ae <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    802069c6:	0ff00613          	li	a2,255
    802069ca:	85d6                	mv	a1,s5
    802069cc:	8526                	mv	a0,s1
    802069ce:	ffffa097          	auipc	ra,0xffffa
    802069d2:	e6c080e7          	jalr	-404(ra) # 8020083a <strncmp>
    802069d6:	fd61                	bnez	a0,802069ae <eget+0x44>
                if (ep->ref++ == 0) {
    802069d8:	1184a783          	lw	a5,280(s1)
    802069dc:	0017871b          	addiw	a4,a5,1
    802069e0:	10e4ac23          	sw	a4,280(s1)
    802069e4:	eb81                	bnez	a5,802069f4 <eget+0x8a>
                    ep->parent->ref++;
    802069e6:	1204b703          	ld	a4,288(s1)
    802069ea:	11872783          	lw	a5,280(a4)
    802069ee:	2785                	addiw	a5,a5,1
    802069f0:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    802069f4:	00024517          	auipc	a0,0x24
    802069f8:	1c450513          	addi	a0,a0,452 # 8022abb8 <ecache>
    802069fc:	ffffa097          	auipc	ra,0xffffa
    80206a00:	d1e080e7          	jalr	-738(ra) # 8020071a <release>
                // edup(ep->parent);
                return ep;
    80206a04:	a085                	j	80206a64 <eget+0xfa>
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206a06:	00024497          	auipc	s1,0x24
    80206a0a:	17a4b483          	ld	s1,378(s1) # 8022ab80 <root+0x130>
    80206a0e:	00024797          	auipc	a5,0x24
    80206a12:	04278793          	addi	a5,a5,66 # 8022aa50 <root>
    80206a16:	00f48a63          	beq	s1,a5,80206a2a <eget+0xc0>
    80206a1a:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206a1c:	1184a783          	lw	a5,280(s1)
    80206a20:	cf89                	beqz	a5,80206a3a <eget+0xd0>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206a22:	1304b483          	ld	s1,304(s1)
    80206a26:	fee49be3          	bne	s1,a4,80206a1c <eget+0xb2>
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206a2a:	00004517          	auipc	a0,0x4
    80206a2e:	44650513          	addi	a0,a0,1094 # 8020ae70 <digits+0xaf0>
    80206a32:	ffff9097          	auipc	ra,0xffff9
    80206a36:	712080e7          	jalr	1810(ra) # 80200144 <panic>
            ep->ref = 1;
    80206a3a:	4785                	li	a5,1
    80206a3c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206a40:	114a4783          	lbu	a5,276(s4)
    80206a44:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206a48:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206a4c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206a50:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206a54:	00024517          	auipc	a0,0x24
    80206a58:	16450513          	addi	a0,a0,356 # 8022abb8 <ecache>
    80206a5c:	ffffa097          	auipc	ra,0xffffa
    80206a60:	cbe080e7          	jalr	-834(ra) # 8020071a <release>
    return 0;
}
    80206a64:	8526                	mv	a0,s1
    80206a66:	70e2                	ld	ra,56(sp)
    80206a68:	7442                	ld	s0,48(sp)
    80206a6a:	74a2                	ld	s1,40(sp)
    80206a6c:	7902                	ld	s2,32(sp)
    80206a6e:	69e2                	ld	s3,24(sp)
    80206a70:	6a42                	ld	s4,16(sp)
    80206a72:	6aa2                	ld	s5,8(sp)
    80206a74:	6121                	addi	sp,sp,64
    80206a76:	8082                	ret

0000000080206a78 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206a78:	7139                	addi	sp,sp,-64
    80206a7a:	fc06                	sd	ra,56(sp)
    80206a7c:	f822                	sd	s0,48(sp)
    80206a7e:	f426                	sd	s1,40(sp)
    80206a80:	f04a                	sd	s2,32(sp)
    80206a82:	ec4e                	sd	s3,24(sp)
    80206a84:	0080                	addi	s0,sp,64
    80206a86:	84aa                	mv	s1,a0
    80206a88:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206a8a:	00b5c703          	lbu	a4,11(a1)
    80206a8e:	47bd                	li	a5,15
    80206a90:	08f70563          	beq	a4,a5,80206b1a <read_entry_name+0xa2>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206a94:	4635                	li	a2,13
    80206a96:	4581                	li	a1,0
    80206a98:	ffffa097          	auipc	ra,0xffffa
    80206a9c:	cca080e7          	jalr	-822(ra) # 80200762 <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206aa0:	00094703          	lbu	a4,0(s2)
    80206aa4:	02000793          	li	a5,32
    80206aa8:	0af70c63          	beq	a4,a5,80206b60 <read_entry_name+0xe8>
    80206aac:	4785                	li	a5,1
    80206aae:	02000613          	li	a2,32
    80206ab2:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206ab4:	00f486b3          	add	a3,s1,a5
    80206ab8:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206abc:	0007869b          	sext.w	a3,a5
    80206ac0:	00f90733          	add	a4,s2,a5
    80206ac4:	00074703          	lbu	a4,0(a4)
    80206ac8:	00c70563          	beq	a4,a2,80206ad2 <read_entry_name+0x5a>
    80206acc:	0785                	addi	a5,a5,1
    80206ace:	feb793e3          	bne	a5,a1,80206ab4 <read_entry_name+0x3c>
        }
        if (d->sne.name[8] != ' ') {
    80206ad2:	00894703          	lbu	a4,8(s2)
    80206ad6:	02000793          	li	a5,32
    80206ada:	00f70963          	beq	a4,a5,80206aec <read_entry_name+0x74>
            buffer[i++] = '.';
    80206ade:	00d487b3          	add	a5,s1,a3
    80206ae2:	02e00713          	li	a4,46
    80206ae6:	00e78023          	sb	a4,0(a5)
    80206aea:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206aec:	00890793          	addi	a5,s2,8
    80206af0:	94b6                	add	s1,s1,a3
    80206af2:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80206af4:	02000693          	li	a3,32
    80206af8:	0007c703          	lbu	a4,0(a5)
    80206afc:	00d70863          	beq	a4,a3,80206b0c <read_entry_name+0x94>
            buffer[i] = d->sne.name[j];
    80206b00:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206b04:	0785                	addi	a5,a5,1
    80206b06:	0485                	addi	s1,s1,1
    80206b08:	ff2798e3          	bne	a5,s2,80206af8 <read_entry_name+0x80>
        }
    }
}
    80206b0c:	70e2                	ld	ra,56(sp)
    80206b0e:	7442                	ld	s0,48(sp)
    80206b10:	74a2                	ld	s1,40(sp)
    80206b12:	7902                	ld	s2,32(sp)
    80206b14:	69e2                	ld	s3,24(sp)
    80206b16:	6121                	addi	sp,sp,64
    80206b18:	8082                	ret
        memmove(temp, d->lne.name1, sizeof(temp));
    80206b1a:	4629                	li	a2,10
    80206b1c:	0585                	addi	a1,a1,1
    80206b1e:	fc040993          	addi	s3,s0,-64
    80206b22:	854e                	mv	a0,s3
    80206b24:	ffffa097          	auipc	ra,0xffffa
    80206b28:	c9a080e7          	jalr	-870(ra) # 802007be <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80206b2c:	4615                	li	a2,5
    80206b2e:	85ce                	mv	a1,s3
    80206b30:	8526                	mv	a0,s1
    80206b32:	ffffa097          	auipc	ra,0xffffa
    80206b36:	e10080e7          	jalr	-496(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80206b3a:	4619                	li	a2,6
    80206b3c:	00e90593          	addi	a1,s2,14
    80206b40:	00548513          	addi	a0,s1,5
    80206b44:	ffffa097          	auipc	ra,0xffffa
    80206b48:	dfe080e7          	jalr	-514(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80206b4c:	4609                	li	a2,2
    80206b4e:	01c90593          	addi	a1,s2,28
    80206b52:	00b48513          	addi	a0,s1,11
    80206b56:	ffffa097          	auipc	ra,0xffffa
    80206b5a:	dec080e7          	jalr	-532(ra) # 80200942 <snstr>
    80206b5e:	b77d                	j	80206b0c <read_entry_name+0x94>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206b60:	4681                	li	a3,0
    80206b62:	bf85                	j	80206ad2 <read_entry_name+0x5a>

0000000080206b64 <fat32_init>:
{
    80206b64:	7139                	addi	sp,sp,-64
    80206b66:	fc06                	sd	ra,56(sp)
    80206b68:	f822                	sd	s0,48(sp)
    80206b6a:	f426                	sd	s1,40(sp)
    80206b6c:	f04a                	sd	s2,32(sp)
    80206b6e:	ec4e                	sd	s3,24(sp)
    80206b70:	e852                	sd	s4,16(sp)
    80206b72:	e456                	sd	s5,8(sp)
    80206b74:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206b76:	4581                	li	a1,0
    80206b78:	4501                	li	a0,0
    80206b7a:	ffffd097          	auipc	ra,0xffffd
    80206b7e:	37e080e7          	jalr	894(ra) # 80203ef8 <bread>
    80206b82:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206b84:	4615                	li	a2,5
    80206b86:	00004597          	auipc	a1,0x4
    80206b8a:	30a58593          	addi	a1,a1,778 # 8020ae90 <digits+0xb10>
    80206b8e:	0aa50513          	addi	a0,a0,170
    80206b92:	ffffa097          	auipc	ra,0xffffa
    80206b96:	ca8080e7          	jalr	-856(ra) # 8020083a <strncmp>
    80206b9a:	16051863          	bnez	a0,80206d0a <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80206b9e:	00024497          	auipc	s1,0x24
    80206ba2:	e8a48493          	addi	s1,s1,-374 # 8022aa28 <fat>
    80206ba6:	4609                	li	a2,2
    80206ba8:	06390593          	addi	a1,s2,99
    80206bac:	00024517          	auipc	a0,0x24
    80206bb0:	e8c50513          	addi	a0,a0,-372 # 8022aa38 <fat+0x10>
    80206bb4:	ffffa097          	auipc	ra,0xffffa
    80206bb8:	c0a080e7          	jalr	-1014(ra) # 802007be <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206bbc:	06594683          	lbu	a3,101(s2)
    80206bc0:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206bc4:	06695603          	lhu	a2,102(s2)
    80206bc8:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206bcc:	06894703          	lbu	a4,104(s2)
    80206bd0:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206bd4:	07492783          	lw	a5,116(s2)
    80206bd8:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206bda:	07892783          	lw	a5,120(s2)
    80206bde:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80206be0:	07c92583          	lw	a1,124(s2)
    80206be4:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206be6:	08492503          	lw	a0,132(s2)
    80206bea:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206bec:	02b7073b          	mulw	a4,a4,a1
    80206bf0:	9f31                	addw	a4,a4,a2
    80206bf2:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80206bf4:	9f99                	subw	a5,a5,a4
    80206bf6:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80206bf8:	02d7d7bb          	divuw	a5,a5,a3
    80206bfc:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80206bfe:	0104d783          	lhu	a5,16(s1)
    80206c02:	02d787bb          	mulw	a5,a5,a3
    80206c06:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80206c08:	854a                	mv	a0,s2
    80206c0a:	ffffd097          	auipc	ra,0xffffd
    80206c0e:	41a080e7          	jalr	1050(ra) # 80204024 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80206c12:	0104d703          	lhu	a4,16(s1)
    80206c16:	20000793          	li	a5,512
    80206c1a:	10f71063          	bne	a4,a5,80206d1a <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80206c1e:	00004597          	auipc	a1,0x4
    80206c22:	2aa58593          	addi	a1,a1,682 # 8020aec8 <digits+0xb48>
    80206c26:	00024517          	auipc	a0,0x24
    80206c2a:	f9250513          	addi	a0,a0,-110 # 8022abb8 <ecache>
    80206c2e:	ffffa097          	auipc	ra,0xffffa
    80206c32:	a54080e7          	jalr	-1452(ra) # 80200682 <initlock>
    memset(&root, 0, sizeof(root));
    80206c36:	00024497          	auipc	s1,0x24
    80206c3a:	df248493          	addi	s1,s1,-526 # 8022aa28 <fat>
    80206c3e:	00024917          	auipc	s2,0x24
    80206c42:	e1290913          	addi	s2,s2,-494 # 8022aa50 <root>
    80206c46:	16800613          	li	a2,360
    80206c4a:	4581                	li	a1,0
    80206c4c:	854a                	mv	a0,s2
    80206c4e:	ffffa097          	auipc	ra,0xffffa
    80206c52:	b14080e7          	jalr	-1260(ra) # 80200762 <memset>
    initsleeplock(&root.lock, "entry");
    80206c56:	00004597          	auipc	a1,0x4
    80206c5a:	27a58593          	addi	a1,a1,634 # 8020aed0 <digits+0xb50>
    80206c5e:	00024517          	auipc	a0,0x24
    80206c62:	f2a50513          	addi	a0,a0,-214 # 8022ab88 <root+0x138>
    80206c66:	ffffd097          	auipc	ra,0xffffd
    80206c6a:	4d4080e7          	jalr	1236(ra) # 8020413a <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80206c6e:	47d1                	li	a5,20
    80206c70:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206c74:	50dc                	lw	a5,36(s1)
    80206c76:	12f4aa23          	sw	a5,308(s1)
    80206c7a:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80206c7e:	4785                	li	a5,1
    80206c80:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206c84:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206c88:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206c8c:	00024497          	auipc	s1,0x24
    80206c90:	f4448493          	addi	s1,s1,-188 # 8022abd0 <ecache+0x18>
        de->next = root.next;
    80206c94:	00024917          	auipc	s2,0x24
    80206c98:	d9490913          	addi	s2,s2,-620 # 8022aa28 <fat>
        de->prev = &root;
    80206c9c:	00024a97          	auipc	s5,0x24
    80206ca0:	db4a8a93          	addi	s5,s5,-588 # 8022aa50 <root>
        initsleeplock(&de->lock, "entry");
    80206ca4:	00004a17          	auipc	s4,0x4
    80206ca8:	22ca0a13          	addi	s4,s4,556 # 8020aed0 <digits+0xb50>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206cac:	00028997          	auipc	s3,0x28
    80206cb0:	57498993          	addi	s3,s3,1396 # 8022f220 <cons>
        de->dev = 0;
    80206cb4:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206cb8:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206cbc:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80206cc0:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206cc4:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206cc8:	15093783          	ld	a5,336(s2)
    80206ccc:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80206cd0:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206cd4:	85d2                	mv	a1,s4
    80206cd6:	13848513          	addi	a0,s1,312
    80206cda:	ffffd097          	auipc	ra,0xffffd
    80206cde:	460080e7          	jalr	1120(ra) # 8020413a <initsleeplock>
        root.next->prev = de;
    80206ce2:	15093783          	ld	a5,336(s2)
    80206ce6:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206cea:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206cee:	16848493          	addi	s1,s1,360
    80206cf2:	fd3491e3          	bne	s1,s3,80206cb4 <fat32_init+0x150>
}
    80206cf6:	4501                	li	a0,0
    80206cf8:	70e2                	ld	ra,56(sp)
    80206cfa:	7442                	ld	s0,48(sp)
    80206cfc:	74a2                	ld	s1,40(sp)
    80206cfe:	7902                	ld	s2,32(sp)
    80206d00:	69e2                	ld	s3,24(sp)
    80206d02:	6a42                	ld	s4,16(sp)
    80206d04:	6aa2                	ld	s5,8(sp)
    80206d06:	6121                	addi	sp,sp,64
    80206d08:	8082                	ret
        panic("not FAT32 volume");
    80206d0a:	00004517          	auipc	a0,0x4
    80206d0e:	18e50513          	addi	a0,a0,398 # 8020ae98 <digits+0xb18>
    80206d12:	ffff9097          	auipc	ra,0xffff9
    80206d16:	432080e7          	jalr	1074(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80206d1a:	00004517          	auipc	a0,0x4
    80206d1e:	19650513          	addi	a0,a0,406 # 8020aeb0 <digits+0xb30>
    80206d22:	ffff9097          	auipc	ra,0xffff9
    80206d26:	422080e7          	jalr	1058(ra) # 80200144 <panic>

0000000080206d2a <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d2a:	10852783          	lw	a5,264(a0)
    80206d2e:	0ed7e863          	bltu	a5,a3,80206e1e <eread+0xf4>
{
    80206d32:	711d                	addi	sp,sp,-96
    80206d34:	ec86                	sd	ra,88(sp)
    80206d36:	e8a2                	sd	s0,80(sp)
    80206d38:	e4a6                	sd	s1,72(sp)
    80206d3a:	e0ca                	sd	s2,64(sp)
    80206d3c:	fc4e                	sd	s3,56(sp)
    80206d3e:	f852                	sd	s4,48(sp)
    80206d40:	f456                	sd	s5,40(sp)
    80206d42:	f05a                	sd	s6,32(sp)
    80206d44:	ec5e                	sd	s7,24(sp)
    80206d46:	e862                	sd	s8,16(sp)
    80206d48:	e466                	sd	s9,8(sp)
    80206d4a:	e06a                	sd	s10,0(sp)
    80206d4c:	1080                	addi	s0,sp,96
    80206d4e:	8a2a                	mv	s4,a0
    80206d50:	8bae                	mv	s7,a1
    80206d52:	8ab2                	mv	s5,a2
    80206d54:	8936                	mv	s2,a3
    80206d56:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d58:	9eb9                	addw	a3,a3,a4
        return 0;
    80206d5a:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206d5c:	0b26e163          	bltu	a3,s2,80206dfe <eread+0xd4>
    80206d60:	100a4703          	lbu	a4,256(s4)
    80206d64:	8b41                	andi	a4,a4,16
    80206d66:	ef41                	bnez	a4,80206dfe <eread+0xd4>
    if (off + n > entry->file_size) {
    80206d68:	00d7f463          	bgeu	a5,a3,80206d70 <eread+0x46>
        n = entry->file_size - off;
    80206d6c:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206d70:	10ca2703          	lw	a4,268(s4)
    80206d74:	100007b7          	lui	a5,0x10000
    80206d78:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80206d7a:	06e7ef63          	bltu	a5,a4,80206df8 <eread+0xce>
    80206d7e:	080b0e63          	beqz	s6,80206e1a <eread+0xf0>
    80206d82:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206d84:	00024c97          	auipc	s9,0x24
    80206d88:	ca4c8c93          	addi	s9,s9,-860 # 8022aa28 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206d8c:	8c3e                	mv	s8,a5
    80206d8e:	a82d                	j	80206dc8 <eread+0x9e>
    80206d90:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80206d94:	87ea                	mv	a5,s10
    80206d96:	86d6                	mv	a3,s5
    80206d98:	865e                	mv	a2,s7
    80206d9a:	4581                	li	a1,0
    80206d9c:	10ca2503          	lw	a0,268(s4)
    80206da0:	00000097          	auipc	ra,0x0
    80206da4:	a7e080e7          	jalr	-1410(ra) # 8020681e <rw_clus>
    80206da8:	2501                	sext.w	a0,a0
    80206daa:	04ad1863          	bne	s10,a0,80206dfa <eread+0xd0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206dae:	013489bb          	addw	s3,s1,s3
    80206db2:	0124893b          	addw	s2,s1,s2
    80206db6:	1482                	slli	s1,s1,0x20
    80206db8:	9081                	srli	s1,s1,0x20
    80206dba:	9aa6                	add	s5,s5,s1
    80206dbc:	10ca2783          	lw	a5,268(s4)
    80206dc0:	02fc6d63          	bltu	s8,a5,80206dfa <eread+0xd0>
    80206dc4:	0369fb63          	bgeu	s3,s6,80206dfa <eread+0xd0>
        reloc_clus(entry, off, 0);
    80206dc8:	4601                	li	a2,0
    80206dca:	85ca                	mv	a1,s2
    80206dcc:	8552                	mv	a0,s4
    80206dce:	00000097          	auipc	ra,0x0
    80206dd2:	948080e7          	jalr	-1720(ra) # 80206716 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206dd6:	00cca683          	lw	a3,12(s9)
    80206dda:	02d9763b          	remuw	a2,s2,a3
    80206dde:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206de2:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206de6:	9e91                	subw	a3,a3,a2
    80206de8:	84be                	mv	s1,a5
    80206dea:	2781                	sext.w	a5,a5
    80206dec:	0006861b          	sext.w	a2,a3
    80206df0:	faf670e3          	bgeu	a2,a5,80206d90 <eread+0x66>
    80206df4:	84b6                	mv	s1,a3
    80206df6:	bf69                	j	80206d90 <eread+0x66>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206df8:	4981                	li	s3,0
    return tot;
    80206dfa:	0009851b          	sext.w	a0,s3
}
    80206dfe:	60e6                	ld	ra,88(sp)
    80206e00:	6446                	ld	s0,80(sp)
    80206e02:	64a6                	ld	s1,72(sp)
    80206e04:	6906                	ld	s2,64(sp)
    80206e06:	79e2                	ld	s3,56(sp)
    80206e08:	7a42                	ld	s4,48(sp)
    80206e0a:	7aa2                	ld	s5,40(sp)
    80206e0c:	7b02                	ld	s6,32(sp)
    80206e0e:	6be2                	ld	s7,24(sp)
    80206e10:	6c42                	ld	s8,16(sp)
    80206e12:	6ca2                	ld	s9,8(sp)
    80206e14:	6d02                	ld	s10,0(sp)
    80206e16:	6125                	addi	sp,sp,96
    80206e18:	8082                	ret
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206e1a:	89da                	mv	s3,s6
    80206e1c:	bff9                	j	80206dfa <eread+0xd0>
        return 0;
    80206e1e:	4501                	li	a0,0
}
    80206e20:	8082                	ret

0000000080206e22 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206e22:	10852783          	lw	a5,264(a0)
    80206e26:	0ed7e463          	bltu	a5,a3,80206f0e <ewrite+0xec>
{
    80206e2a:	711d                	addi	sp,sp,-96
    80206e2c:	ec86                	sd	ra,88(sp)
    80206e2e:	e8a2                	sd	s0,80(sp)
    80206e30:	e4a6                	sd	s1,72(sp)
    80206e32:	e0ca                	sd	s2,64(sp)
    80206e34:	fc4e                	sd	s3,56(sp)
    80206e36:	f852                	sd	s4,48(sp)
    80206e38:	f456                	sd	s5,40(sp)
    80206e3a:	f05a                	sd	s6,32(sp)
    80206e3c:	ec5e                	sd	s7,24(sp)
    80206e3e:	e862                	sd	s8,16(sp)
    80206e40:	e466                	sd	s9,8(sp)
    80206e42:	1080                	addi	s0,sp,96
    80206e44:	8aaa                	mv	s5,a0
    80206e46:	8bae                	mv	s7,a1
    80206e48:	8a32                	mv	s4,a2
    80206e4a:	8936                	mv	s2,a3
    80206e4c:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206e4e:	00e687bb          	addw	a5,a3,a4
    80206e52:	0cd7e063          	bltu	a5,a3,80206f12 <ewrite+0xf0>
    80206e56:	02069793          	slli	a5,a3,0x20
    80206e5a:	9381                	srli	a5,a5,0x20
    80206e5c:	1702                	slli	a4,a4,0x20
    80206e5e:	9301                	srli	a4,a4,0x20
    80206e60:	97ba                	add	a5,a5,a4
    80206e62:	577d                	li	a4,-1
    80206e64:	9301                	srli	a4,a4,0x20
    80206e66:	0af76863          	bltu	a4,a5,80206f16 <ewrite+0xf4>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80206e6a:	10054783          	lbu	a5,256(a0)
    80206e6e:	8b85                	andi	a5,a5,1
    80206e70:	e7cd                	bnez	a5,80206f1a <ewrite+0xf8>
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80206e72:	10452783          	lw	a5,260(a0)
    80206e76:	cb89                	beqz	a5,80206e88 <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206e78:	080b0963          	beqz	s6,80206f0a <ewrite+0xe8>
    80206e7c:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206e7e:	00024c17          	auipc	s8,0x24
    80206e82:	baac0c13          	addi	s8,s8,-1110 # 8022aa28 <fat>
    80206e86:	a891                	j	80206eda <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80206e88:	11454503          	lbu	a0,276(a0)
    80206e8c:	fffff097          	auipc	ra,0xfffff
    80206e90:	6c8080e7          	jalr	1736(ra) # 80206554 <alloc_clus>
    80206e94:	2501                	sext.w	a0,a0
    80206e96:	10aaa223          	sw	a0,260(s5)
    80206e9a:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80206e9e:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80206ea2:	4785                	li	a5,1
    80206ea4:	10fa8aa3          	sb	a5,277(s5)
    80206ea8:	bfc1                	j	80206e78 <ewrite+0x56>
    80206eaa:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80206eae:	87e6                	mv	a5,s9
    80206eb0:	86d2                	mv	a3,s4
    80206eb2:	865e                	mv	a2,s7
    80206eb4:	4585                	li	a1,1
    80206eb6:	10caa503          	lw	a0,268(s5)
    80206eba:	00000097          	auipc	ra,0x0
    80206ebe:	964080e7          	jalr	-1692(ra) # 8020681e <rw_clus>
    80206ec2:	2501                	sext.w	a0,a0
    80206ec4:	04ac9d63          	bne	s9,a0,80206f1e <ewrite+0xfc>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206ec8:	013489bb          	addw	s3,s1,s3
    80206ecc:	0124893b          	addw	s2,s1,s2
    80206ed0:	1482                	slli	s1,s1,0x20
    80206ed2:	9081                	srli	s1,s1,0x20
    80206ed4:	9a26                	add	s4,s4,s1
    80206ed6:	0569f463          	bgeu	s3,s6,80206f1e <ewrite+0xfc>
        reloc_clus(entry, off, 1);
    80206eda:	4605                	li	a2,1
    80206edc:	85ca                	mv	a1,s2
    80206ede:	8556                	mv	a0,s5
    80206ee0:	00000097          	auipc	ra,0x0
    80206ee4:	836080e7          	jalr	-1994(ra) # 80206716 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206ee8:	00cc2683          	lw	a3,12(s8)
    80206eec:	02d9763b          	remuw	a2,s2,a3
    80206ef0:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206ef4:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206ef8:	9e91                	subw	a3,a3,a2
    80206efa:	84be                	mv	s1,a5
    80206efc:	2781                	sext.w	a5,a5
    80206efe:	0006861b          	sext.w	a2,a3
    80206f02:	faf674e3          	bgeu	a2,a5,80206eaa <ewrite+0x88>
    80206f06:	84b6                	mv	s1,a3
    80206f08:	b74d                	j	80206eaa <ewrite+0x88>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206f0a:	89da                	mv	s3,s6
    80206f0c:	a015                	j	80206f30 <ewrite+0x10e>
        return -1;
    80206f0e:	557d                	li	a0,-1
}
    80206f10:	8082                	ret
        return -1;
    80206f12:	557d                	li	a0,-1
    80206f14:	a005                	j	80206f34 <ewrite+0x112>
    80206f16:	557d                	li	a0,-1
    80206f18:	a831                	j	80206f34 <ewrite+0x112>
    80206f1a:	557d                	li	a0,-1
    80206f1c:	a821                	j	80206f34 <ewrite+0x112>
        if(off > entry->file_size) {
    80206f1e:	108aa783          	lw	a5,264(s5)
    80206f22:	0127f763          	bgeu	a5,s2,80206f30 <ewrite+0x10e>
            entry->file_size = off;
    80206f26:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80206f2a:	4785                	li	a5,1
    80206f2c:	10fa8aa3          	sb	a5,277(s5)
    return tot;
    80206f30:	0009851b          	sext.w	a0,s3
}
    80206f34:	60e6                	ld	ra,88(sp)
    80206f36:	6446                	ld	s0,80(sp)
    80206f38:	64a6                	ld	s1,72(sp)
    80206f3a:	6906                	ld	s2,64(sp)
    80206f3c:	79e2                	ld	s3,56(sp)
    80206f3e:	7a42                	ld	s4,48(sp)
    80206f40:	7aa2                	ld	s5,40(sp)
    80206f42:	7b02                	ld	s6,32(sp)
    80206f44:	6be2                	ld	s7,24(sp)
    80206f46:	6c42                	ld	s8,16(sp)
    80206f48:	6ca2                	ld	s9,8(sp)
    80206f4a:	6125                	addi	sp,sp,96
    80206f4c:	8082                	ret

0000000080206f4e <formatname>:
{
    80206f4e:	7179                	addi	sp,sp,-48
    80206f50:	f406                	sd	ra,40(sp)
    80206f52:	f022                	sd	s0,32(sp)
    80206f54:	ec26                	sd	s1,24(sp)
    80206f56:	e84a                	sd	s2,16(sp)
    80206f58:	e44e                	sd	s3,8(sp)
    80206f5a:	e052                	sd	s4,0(sp)
    80206f5c:	1800                	addi	s0,sp,48
    80206f5e:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80206f60:	02000793          	li	a5,32
    80206f64:	02e00713          	li	a4,46
    80206f68:	a011                	j	80206f6c <formatname+0x1e>
    80206f6a:	0485                	addi	s1,s1,1
    80206f6c:	0004c583          	lbu	a1,0(s1)
    80206f70:	fef58de3          	beq	a1,a5,80206f6a <formatname+0x1c>
    80206f74:	fee58be3          	beq	a1,a4,80206f6a <formatname+0x1c>
    for (p = name; *p; p++) {
    80206f78:	c1b9                	beqz	a1,80206fbe <formatname+0x70>
    80206f7a:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80206f7c:	49fd                	li	s3,31
    80206f7e:	00008a17          	auipc	s4,0x8
    80206f82:	ceaa0a13          	addi	s4,s4,-790 # 8020ec68 <illegal.1>
    80206f86:	02b9fe63          	bgeu	s3,a1,80206fc2 <formatname+0x74>
    80206f8a:	8552                	mv	a0,s4
    80206f8c:	ffffa097          	auipc	ra,0xffffa
    80206f90:	a34080e7          	jalr	-1484(ra) # 802009c0 <strchr>
    80206f94:	e121                	bnez	a0,80206fd4 <formatname+0x86>
    for (p = name; *p; p++) {
    80206f96:	0905                	addi	s2,s2,1
    80206f98:	00094583          	lbu	a1,0(s2)
    80206f9c:	f5ed                	bnez	a1,80206f86 <formatname+0x38>
        if (*p != ' ') {
    80206f9e:	02000693          	li	a3,32
    80206fa2:	874a                	mv	a4,s2
    while (p-- > name) {
    80206fa4:	0124fb63          	bgeu	s1,s2,80206fba <formatname+0x6c>
        if (*p != ' ') {
    80206fa8:	197d                	addi	s2,s2,-1
    80206faa:	00094783          	lbu	a5,0(s2)
    80206fae:	fed78ae3          	beq	a5,a3,80206fa2 <formatname+0x54>
            p[1] = '\0';
    80206fb2:	00070023          	sb	zero,0(a4)
            break;
    80206fb6:	8526                	mv	a0,s1
    80206fb8:	a031                	j	80206fc4 <formatname+0x76>
    80206fba:	8526                	mv	a0,s1
    80206fbc:	a021                	j	80206fc4 <formatname+0x76>
    for (p = name; *p; p++) {
    80206fbe:	8526                	mv	a0,s1
    80206fc0:	a011                	j	80206fc4 <formatname+0x76>
            return 0;
    80206fc2:	4501                	li	a0,0
}
    80206fc4:	70a2                	ld	ra,40(sp)
    80206fc6:	7402                	ld	s0,32(sp)
    80206fc8:	64e2                	ld	s1,24(sp)
    80206fca:	6942                	ld	s2,16(sp)
    80206fcc:	69a2                	ld	s3,8(sp)
    80206fce:	6a02                	ld	s4,0(sp)
    80206fd0:	6145                	addi	sp,sp,48
    80206fd2:	8082                	ret
            return 0;
    80206fd4:	4501                	li	a0,0
    80206fd6:	b7fd                	j	80206fc4 <formatname+0x76>

0000000080206fd8 <cal_checksum>:
{
    80206fd8:	1141                	addi	sp,sp,-16
    80206fda:	e422                	sd	s0,8(sp)
    80206fdc:	0800                	addi	s0,sp,16
    80206fde:	87aa                	mv	a5,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80206fe0:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80206fe4:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80206fe6:	0075171b          	slliw	a4,a0,0x7
    80206fea:	0785                	addi	a5,a5,1
    80206fec:	0015551b          	srliw	a0,a0,0x1
    80206ff0:	fff7c683          	lbu	a3,-1(a5)
    80206ff4:	9d35                	addw	a0,a0,a3
    80206ff6:	953a                	add	a0,a0,a4
    80206ff8:	0ff57513          	zext.b	a0,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80206ffc:	fef615e3          	bne	a2,a5,80206fe6 <cal_checksum+0xe>
}
    80207000:	6422                	ld	s0,8(sp)
    80207002:	0141                	addi	sp,sp,16
    80207004:	8082                	ret

0000000080207006 <emake>:
{
    80207006:	7131                	addi	sp,sp,-192
    80207008:	fd06                	sd	ra,184(sp)
    8020700a:	f922                	sd	s0,176(sp)
    8020700c:	f526                	sd	s1,168(sp)
    8020700e:	f14a                	sd	s2,160(sp)
    80207010:	ed4e                	sd	s3,152(sp)
    80207012:	e952                	sd	s4,144(sp)
    80207014:	e556                	sd	s5,136(sp)
    80207016:	e15a                	sd	s6,128(sp)
    80207018:	fcde                	sd	s7,120(sp)
    8020701a:	f8e2                	sd	s8,112(sp)
    8020701c:	f4e6                	sd	s9,104(sp)
    8020701e:	f0ea                	sd	s10,96(sp)
    80207020:	ecee                	sd	s11,88(sp)
    80207022:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207024:	10054783          	lbu	a5,256(a0)
    80207028:	8bc1                	andi	a5,a5,16
    8020702a:	c3d5                	beqz	a5,802070ce <emake+0xc8>
    8020702c:	8b2a                	mv	s6,a0
    8020702e:	8d2e                	mv	s10,a1
    80207030:	8cb2                	mv	s9,a2
    if (off % sizeof(union dentry))
    80207032:	01f67793          	andi	a5,a2,31
    80207036:	e7c5                	bnez	a5,802070de <emake+0xd8>
    memset(&de, 0, sizeof(de));
    80207038:	02000613          	li	a2,32
    8020703c:	4581                	li	a1,0
    8020703e:	f7040513          	addi	a0,s0,-144
    80207042:	ffff9097          	auipc	ra,0xffff9
    80207046:	720080e7          	jalr	1824(ra) # 80200762 <memset>
    if (off <= 32) {
    8020704a:	02000793          	li	a5,32
    8020704e:	0b97ec63          	bltu	a5,s9,80207106 <emake+0x100>
        if (off == 0) {
    80207052:	080c9e63          	bnez	s9,802070ee <emake+0xe8>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80207056:	462d                	li	a2,11
    80207058:	00004597          	auipc	a1,0x4
    8020705c:	ea858593          	addi	a1,a1,-344 # 8020af00 <digits+0xb80>
    80207060:	f7040513          	addi	a0,s0,-144
    80207064:	ffffa097          	auipc	ra,0xffffa
    80207068:	812080e7          	jalr	-2030(ra) # 80200876 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    8020706c:	47c1                	li	a5,16
    8020706e:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80207072:	104d2783          	lw	a5,260(s10) # fffffffffffff104 <ebss_clear+0xffffffff7fdcc104>
    80207076:	0107d71b          	srliw	a4,a5,0x10
    8020707a:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    8020707e:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80207082:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207086:	4605                	li	a2,1
    80207088:	85e6                	mv	a1,s9
    8020708a:	855a                	mv	a0,s6
    8020708c:	fffff097          	auipc	ra,0xfffff
    80207090:	68a080e7          	jalr	1674(ra) # 80206716 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207094:	02000793          	li	a5,32
    80207098:	0005071b          	sext.w	a4,a0
    8020709c:	f7040693          	addi	a3,s0,-144
    802070a0:	4601                	li	a2,0
    802070a2:	4585                	li	a1,1
    802070a4:	10cb2503          	lw	a0,268(s6)
    802070a8:	fffff097          	auipc	ra,0xfffff
    802070ac:	776080e7          	jalr	1910(ra) # 8020681e <rw_clus>
}
    802070b0:	70ea                	ld	ra,184(sp)
    802070b2:	744a                	ld	s0,176(sp)
    802070b4:	74aa                	ld	s1,168(sp)
    802070b6:	790a                	ld	s2,160(sp)
    802070b8:	69ea                	ld	s3,152(sp)
    802070ba:	6a4a                	ld	s4,144(sp)
    802070bc:	6aaa                	ld	s5,136(sp)
    802070be:	6b0a                	ld	s6,128(sp)
    802070c0:	7be6                	ld	s7,120(sp)
    802070c2:	7c46                	ld	s8,112(sp)
    802070c4:	7ca6                	ld	s9,104(sp)
    802070c6:	7d06                	ld	s10,96(sp)
    802070c8:	6de6                	ld	s11,88(sp)
    802070ca:	6129                	addi	sp,sp,192
    802070cc:	8082                	ret
        panic("emake: not dir");
    802070ce:	00004517          	auipc	a0,0x4
    802070d2:	e0a50513          	addi	a0,a0,-502 # 8020aed8 <digits+0xb58>
    802070d6:	ffff9097          	auipc	ra,0xffff9
    802070da:	06e080e7          	jalr	110(ra) # 80200144 <panic>
        panic("emake: not aligned");
    802070de:	00004517          	auipc	a0,0x4
    802070e2:	e0a50513          	addi	a0,a0,-502 # 8020aee8 <digits+0xb68>
    802070e6:	ffff9097          	auipc	ra,0xffff9
    802070ea:	05e080e7          	jalr	94(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    802070ee:	462d                	li	a2,11
    802070f0:	00004597          	auipc	a1,0x4
    802070f4:	e2058593          	addi	a1,a1,-480 # 8020af10 <digits+0xb90>
    802070f8:	f7040513          	addi	a0,s0,-144
    802070fc:	ffff9097          	auipc	ra,0xffff9
    80207100:	77a080e7          	jalr	1914(ra) # 80200876 <strncpy>
    80207104:	b7a5                	j	8020706c <emake+0x66>
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    80207106:	896a                	mv	s2,s10
    80207108:	856a                	mv	a0,s10
    8020710a:	ffff9097          	auipc	ra,0xffff9
    8020710e:	7dc080e7          	jalr	2012(ra) # 802008e6 <strlen>
    80207112:	f4a43423          	sd	a0,-184(s0)
    80207116:	00c5071b          	addiw	a4,a0,12
    8020711a:	47b5                	li	a5,13
    8020711c:	02f747bb          	divw	a5,a4,a5
    80207120:	f4f42c23          	sw	a5,-168(s0)
    80207124:	00078d9b          	sext.w	s11,a5
        memset(shortname, 0, sizeof(shortname));
    80207128:	4631                	li	a2,12
    8020712a:	4581                	li	a1,0
    8020712c:	f6040513          	addi	a0,s0,-160
    80207130:	ffff9097          	auipc	ra,0xffff9
    80207134:	632080e7          	jalr	1586(ra) # 80200762 <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80207138:	856a                	mv	a0,s10
    8020713a:	ffff9097          	auipc	ra,0xffff9
    8020713e:	7ac080e7          	jalr	1964(ra) # 802008e6 <strlen>
    80207142:	fff5079b          	addiw	a5,a0,-1
    80207146:	0207cf63          	bltz	a5,80207184 <emake+0x17e>
    8020714a:	97ea                	add	a5,a5,s10
    8020714c:	ffed0693          	addi	a3,s10,-2
    80207150:	96aa                	add	a3,a3,a0
    80207152:	fff5071b          	addiw	a4,a0,-1
    80207156:	1702                	slli	a4,a4,0x20
    80207158:	9301                	srli	a4,a4,0x20
    8020715a:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    8020715c:	02e00613          	li	a2,46
    80207160:	89be                	mv	s3,a5
    80207162:	0007c703          	lbu	a4,0(a5)
    80207166:	00c70663          	beq	a4,a2,80207172 <emake+0x16c>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    8020716a:	17fd                	addi	a5,a5,-1
    8020716c:	fed79ae3          	bne	a5,a3,80207160 <emake+0x15a>
    char c, *p = name;
    80207170:	89ea                	mv	s3,s10
        shortname[i++] = c;
    80207172:	4481                	li	s1,0
        if (i == 8 && p) {
    80207174:	4aa1                	li	s5,8
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207176:	4ba9                	li	s7,10
        if (c >= 'a' && c <= 'z') {
    80207178:	4c65                	li	s8,25
                memset(shortname + i, ' ', 8 - i);
    8020717a:	f6040793          	addi	a5,s0,-160
    8020717e:	f4f43823          	sd	a5,-176(s0)
    80207182:	a8d9                	j	80207258 <emake+0x252>
    char c, *p = name;
    80207184:	89ea                	mv	s3,s10
    80207186:	b7f5                	j	80207172 <emake+0x16c>
        if (i == 8 && p) {
    80207188:	22098b63          	beqz	s3,802073be <emake+0x3b8>
            if (p + 1 < name) { break; }            // no '.'
    8020718c:	0985                	addi	s3,s3,1
    8020718e:	0949fc63          	bgeu	s3,s4,80207226 <emake+0x220>
    80207192:	f6040793          	addi	a5,s0,-160
    80207196:	97a6                	add	a5,a5,s1
        shortname[i++] = ' ';
    80207198:	02000693          	li	a3,32
    while (i < CHAR_SHORT_NAME) {
    8020719c:	4729                	li	a4,10
        shortname[i++] = ' ';
    8020719e:	2485                	addiw	s1,s1,1
    802071a0:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    802071a4:	0785                	addi	a5,a5,1
    802071a6:	fe975ce3          	bge	a4,s1,8020719e <emake+0x198>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    802071aa:	f6040513          	addi	a0,s0,-160
    802071ae:	00000097          	auipc	ra,0x0
    802071b2:	e2a080e7          	jalr	-470(ra) # 80206fd8 <cal_checksum>
    802071b6:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    802071ba:	47bd                	li	a5,15
    802071bc:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    802071c0:	f4843783          	ld	a5,-184(s0)
    802071c4:	14f05c63          	blez	a5,8020731c <emake+0x316>
    802071c8:	f5842783          	lw	a5,-168(s0)
    802071cc:	37fd                	addiw	a5,a5,-1
    802071ce:	f4f42223          	sw	a5,-188(s0)
    802071d2:	00179b9b          	slliw	s7,a5,0x1
    802071d6:	00fb8bbb          	addw	s7,s7,a5
    802071da:	002b9b9b          	slliw	s7,s7,0x2
    802071de:	00fb8bbb          	addw	s7,s7,a5
    802071e2:	9bea                	add	s7,s7,s10
    802071e4:	8aee                	mv	s5,s11
    802071e6:	8c66                	mv	s8,s9
            int end = 0;
    802071e8:	4981                	li	s3,0
            uint8 *w = (uint8 *)de.lne.name1;
    802071ea:	f7140793          	addi	a5,s0,-143
    802071ee:	f4f43823          	sd	a5,-176(s0)
    802071f2:	0ff00913          	li	s2,255
                    case 5:     w = (uint8 *)de.lne.name2; break;
    802071f6:	f7e40793          	addi	a5,s0,-130
    802071fa:	f4f43c23          	sd	a5,-168(s0)
                switch (j) {
    802071fe:	44ad                	li	s1,11
    80207200:	f8c40a13          	addi	s4,s0,-116
    80207204:	a0c5                	j	802072e4 <emake+0x2de>
            if (name > p) {                    // last '.'
    80207206:	0549f663          	bgeu	s3,s4,80207252 <emake+0x24c>
                memset(shortname + i, ' ', 8 - i);
    8020720a:	47a1                	li	a5,8
    8020720c:	4097863b          	subw	a2,a5,s1
    80207210:	02000593          	li	a1,32
    80207214:	f5043783          	ld	a5,-176(s0)
    80207218:	00978533          	add	a0,a5,s1
    8020721c:	ffff9097          	auipc	ra,0xffff9
    80207220:	546080e7          	jalr	1350(ra) # 80200762 <memset>
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207224:	89d2                	mv	s3,s4
        shortname[i++] = c;
    80207226:	8a4e                	mv	s4,s3
    80207228:	84d6                	mv	s1,s5
    8020722a:	4981                	li	s3,0
    8020722c:	a02d                	j	80207256 <emake+0x250>
            if (strchr(illegal, c) != NULL) {
    8020722e:	85ca                	mv	a1,s2
    80207230:	00008517          	auipc	a0,0x8
    80207234:	a4850513          	addi	a0,a0,-1464 # 8020ec78 <illegal.0>
    80207238:	ffff9097          	auipc	ra,0xffff9
    8020723c:	788080e7          	jalr	1928(ra) # 802009c0 <strchr>
    80207240:	c119                	beqz	a0,80207246 <emake+0x240>
                c = '_';
    80207242:	05f00913          	li	s2,95
        shortname[i++] = c;
    80207246:	f9048793          	addi	a5,s1,-112
    8020724a:	97a2                	add	a5,a5,s0
    8020724c:	fd278823          	sb	s2,-48(a5)
    80207250:	2485                	addiw	s1,s1,1
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207252:	f49bcce3          	blt	s7,s1,802071aa <emake+0x1a4>
        shortname[i++] = c;
    80207256:	8952                	mv	s2,s4
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207258:	00190a13          	addi	s4,s2,1
    8020725c:	00094903          	lbu	s2,0(s2)
    80207260:	02090663          	beqz	s2,8020728c <emake+0x286>
        if (i == 8 && p) {
    80207264:	f35482e3          	beq	s1,s5,80207188 <emake+0x182>
        if (c == ' ') { continue; }
    80207268:	02000793          	li	a5,32
    8020726c:	fef903e3          	beq	s2,a5,80207252 <emake+0x24c>
        if (c == '.') {
    80207270:	02e00793          	li	a5,46
    80207274:	f8f909e3          	beq	s2,a5,80207206 <emake+0x200>
        if (c >= 'a' && c <= 'z') {
    80207278:	f9f9079b          	addiw	a5,s2,-97
    8020727c:	0ff7f793          	zext.b	a5,a5
    80207280:	fafc67e3          	bltu	s8,a5,8020722e <emake+0x228>
            c += 'A' - 'a';
    80207284:	3901                	addiw	s2,s2,-32
    80207286:	0ff97913          	zext.b	s2,s2
    8020728a:	bf75                	j	80207246 <emake+0x240>
    while (i < CHAR_SHORT_NAME) {
    8020728c:	47a9                	li	a5,10
    8020728e:	f097d2e3          	bge	a5,s1,80207192 <emake+0x18c>
    80207292:	bf21                	j	802071aa <emake+0x1a4>
                de.lne.order |= LAST_LONG_ENTRY;
    80207294:	0407e793          	ori	a5,a5,64
    80207298:	f6f40823          	sb	a5,-144(s0)
    8020729c:	a891                	j	802072f0 <emake+0x2ea>
                    if ((*w++ = *p++) == 0) {
    8020729e:	00084603          	lbu	a2,0(a6)
                        end = 1;
    802072a2:	00163513          	seqz	a0,a2
                    *w++ = 0;
    802072a6:	00278893          	addi	a7,a5,2
                    if ((*w++ = *p++) == 0) {
    802072aa:	0805                	addi	a6,a6,1
                    *w++ = 0;
    802072ac:	85ce                	mv	a1,s3
    802072ae:	a8d5                	j	802073a2 <emake+0x39c>
            uint off2 = reloc_clus(dp, off, 1);
    802072b0:	4605                	li	a2,1
    802072b2:	85e2                	mv	a1,s8
    802072b4:	855a                	mv	a0,s6
    802072b6:	fffff097          	auipc	ra,0xfffff
    802072ba:	460080e7          	jalr	1120(ra) # 80206716 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802072be:	02000793          	li	a5,32
    802072c2:	0005071b          	sext.w	a4,a0
    802072c6:	f7040693          	addi	a3,s0,-144
    802072ca:	864e                	mv	a2,s3
    802072cc:	4585                	li	a1,1
    802072ce:	10cb2503          	lw	a0,268(s6)
    802072d2:	fffff097          	auipc	ra,0xfffff
    802072d6:	54c080e7          	jalr	1356(ra) # 8020681e <rw_clus>
            off += sizeof(de);
    802072da:	020c0c1b          	addiw	s8,s8,32
        for (int i = entcnt; i > 0; i--) {
    802072de:	1bcd                	addi	s7,s7,-13
    802072e0:	03505163          	blez	s5,80207302 <emake+0x2fc>
            if ((de.lne.order = i) == entcnt) {
    802072e4:	0ffaf793          	zext.b	a5,s5
    802072e8:	fafd86e3          	beq	s11,a5,80207294 <emake+0x28e>
    802072ec:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    802072f0:	3afd                	addiw	s5,s5,-1
    802072f2:	885e                	mv	a6,s7
    802072f4:	4709                	li	a4,2
            int end = 0;
    802072f6:	854e                	mv	a0,s3
            uint8 *w = (uint8 *)de.lne.name1;
    802072f8:	f5043783          	ld	a5,-176(s0)
                switch (j) {
    802072fc:	4315                	li	t1,5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802072fe:	4e35                	li	t3,13
    80207300:	a851                	j	80207394 <emake+0x38e>
    80207302:	020c8c9b          	addiw	s9,s9,32
            off += sizeof(de);
    80207306:	4781                	li	a5,0
    80207308:	f4843703          	ld	a4,-184(s0)
    8020730c:	00e05663          	blez	a4,80207318 <emake+0x312>
    80207310:	f4442783          	lw	a5,-188(s0)
    80207314:	0057979b          	slliw	a5,a5,0x5
    80207318:	01978cbb          	addw	s9,a5,s9
        memset(&de, 0, sizeof(de));
    8020731c:	02000613          	li	a2,32
    80207320:	4581                	li	a1,0
    80207322:	f7040493          	addi	s1,s0,-144
    80207326:	8526                	mv	a0,s1
    80207328:	ffff9097          	auipc	ra,0xffff9
    8020732c:	43a080e7          	jalr	1082(ra) # 80200762 <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80207330:	462d                	li	a2,11
    80207332:	f6040593          	addi	a1,s0,-160
    80207336:	8526                	mv	a0,s1
    80207338:	ffff9097          	auipc	ra,0xffff9
    8020733c:	53e080e7          	jalr	1342(ra) # 80200876 <strncpy>
        de.sne.attr = ep->attribute;
    80207340:	100d4783          	lbu	a5,256(s10)
    80207344:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80207348:	104d2783          	lw	a5,260(s10)
    8020734c:	0107d71b          	srliw	a4,a5,0x10
    80207350:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    80207354:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80207358:	108d2783          	lw	a5,264(s10)
    8020735c:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207360:	4605                	li	a2,1
    80207362:	85e6                	mv	a1,s9
    80207364:	855a                	mv	a0,s6
    80207366:	fffff097          	auipc	ra,0xfffff
    8020736a:	3b0080e7          	jalr	944(ra) # 80206716 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    8020736e:	02000793          	li	a5,32
    80207372:	0005071b          	sext.w	a4,a0
    80207376:	86a6                	mv	a3,s1
    80207378:	4601                	li	a2,0
    8020737a:	4585                	li	a1,1
    8020737c:	10cb2503          	lw	a0,268(s6)
    80207380:	fffff097          	auipc	ra,0xfffff
    80207384:	49e080e7          	jalr	1182(ra) # 8020681e <rw_clus>
}
    80207388:	b325                	j	802070b0 <emake+0xaa>
                    case 5:     w = (uint8 *)de.lne.name2; break;
    8020738a:	f5843783          	ld	a5,-168(s0)
    8020738e:	a011                	j	80207392 <emake+0x38c>
                switch (j) {
    80207390:	87d2                	mv	a5,s4
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207392:	2705                	addiw	a4,a4,1
    80207394:	fff7069b          	addiw	a3,a4,-1
                if (end) {
    80207398:	d119                	beqz	a0,8020729e <emake+0x298>
                    *w++ = 0xff;
    8020739a:	00278893          	addi	a7,a5,2
    8020739e:	864a                	mv	a2,s2
    802073a0:	85ca                	mv	a1,s2
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802073a2:	00c78023          	sb	a2,0(a5)
                    *w++ = 0xff;
    802073a6:	00b780a3          	sb	a1,1(a5)
                switch (j) {
    802073aa:	fe6680e3          	beq	a3,t1,8020738a <emake+0x384>
    802073ae:	fe9681e3          	beq	a3,s1,80207390 <emake+0x38a>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802073b2:	0007079b          	sext.w	a5,a4
    802073b6:	eefe4de3          	blt	t3,a5,802072b0 <emake+0x2aa>
    802073ba:	87c6                	mv	a5,a7
    802073bc:	bfd9                	j	80207392 <emake+0x38c>
        if (c == ' ') { continue; }
    802073be:	02000793          	li	a5,32
    802073c2:	e8f90ae3          	beq	s2,a5,80207256 <emake+0x250>
        if (c == '.') {
    802073c6:	02e00793          	li	a5,46
    802073ca:	eaf917e3          	bne	s2,a5,80207278 <emake+0x272>
    802073ce:	bd35                	j	8020720a <emake+0x204>

00000000802073d0 <edup>:
{
    802073d0:	1101                	addi	sp,sp,-32
    802073d2:	ec06                	sd	ra,24(sp)
    802073d4:	e822                	sd	s0,16(sp)
    802073d6:	e426                	sd	s1,8(sp)
    802073d8:	1000                	addi	s0,sp,32
    802073da:	84aa                	mv	s1,a0
    if (entry != 0) {
    802073dc:	c515                	beqz	a0,80207408 <edup+0x38>
        acquire(&ecache.lock);
    802073de:	00023517          	auipc	a0,0x23
    802073e2:	7da50513          	addi	a0,a0,2010 # 8022abb8 <ecache>
    802073e6:	ffff9097          	auipc	ra,0xffff9
    802073ea:	2e0080e7          	jalr	736(ra) # 802006c6 <acquire>
        entry->ref++;
    802073ee:	1184a783          	lw	a5,280(s1)
    802073f2:	2785                	addiw	a5,a5,1
    802073f4:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802073f8:	00023517          	auipc	a0,0x23
    802073fc:	7c050513          	addi	a0,a0,1984 # 8022abb8 <ecache>
    80207400:	ffff9097          	auipc	ra,0xffff9
    80207404:	31a080e7          	jalr	794(ra) # 8020071a <release>
}
    80207408:	8526                	mv	a0,s1
    8020740a:	60e2                	ld	ra,24(sp)
    8020740c:	6442                	ld	s0,16(sp)
    8020740e:	64a2                	ld	s1,8(sp)
    80207410:	6105                	addi	sp,sp,32
    80207412:	8082                	ret

0000000080207414 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80207414:	11554783          	lbu	a5,277(a0)
    80207418:	c3e5                	beqz	a5,802074f8 <eupdate+0xe4>
{
    8020741a:	711d                	addi	sp,sp,-96
    8020741c:	ec86                	sd	ra,88(sp)
    8020741e:	e8a2                	sd	s0,80(sp)
    80207420:	e4a6                	sd	s1,72(sp)
    80207422:	e0ca                	sd	s2,64(sp)
    80207424:	fc4e                	sd	s3,56(sp)
    80207426:	1080                	addi	s0,sp,96
    80207428:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    8020742a:	11651703          	lh	a4,278(a0)
    8020742e:	4785                	li	a5,1
    80207430:	00f70963          	beq	a4,a5,80207442 <eupdate+0x2e>
}
    80207434:	60e6                	ld	ra,88(sp)
    80207436:	6446                	ld	s0,80(sp)
    80207438:	64a6                	ld	s1,72(sp)
    8020743a:	6906                	ld	s2,64(sp)
    8020743c:	79e2                	ld	s3,56(sp)
    8020743e:	6125                	addi	sp,sp,96
    80207440:	8082                	ret
    uint entcnt = 0;
    80207442:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80207446:	4601                	li	a2,0
    80207448:	11c52583          	lw	a1,284(a0)
    8020744c:	12053503          	ld	a0,288(a0)
    80207450:	fffff097          	auipc	ra,0xfffff
    80207454:	2c6080e7          	jalr	710(ra) # 80206716 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80207458:	1204b803          	ld	a6,288(s1)
    8020745c:	4785                	li	a5,1
    8020745e:	0005071b          	sext.w	a4,a0
    80207462:	fcc40693          	addi	a3,s0,-52
    80207466:	4601                	li	a2,0
    80207468:	4581                	li	a1,0
    8020746a:	10c82503          	lw	a0,268(a6)
    8020746e:	fffff097          	auipc	ra,0xfffff
    80207472:	3b0080e7          	jalr	944(ra) # 8020681e <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207476:	fcc42583          	lw	a1,-52(s0)
    8020747a:	fbf5f593          	andi	a1,a1,-65
    8020747e:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80207482:	0055959b          	slliw	a1,a1,0x5
    80207486:	11c4a783          	lw	a5,284(s1)
    8020748a:	4601                	li	a2,0
    8020748c:	9dbd                	addw	a1,a1,a5
    8020748e:	1204b503          	ld	a0,288(s1)
    80207492:	fffff097          	auipc	ra,0xfffff
    80207496:	284080e7          	jalr	644(ra) # 80206716 <reloc_clus>
    8020749a:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020749e:	1204b503          	ld	a0,288(s1)
    802074a2:	02000793          	li	a5,32
    802074a6:	874e                	mv	a4,s3
    802074a8:	fa840913          	addi	s2,s0,-88
    802074ac:	86ca                	mv	a3,s2
    802074ae:	4601                	li	a2,0
    802074b0:	4581                	li	a1,0
    802074b2:	10c52503          	lw	a0,268(a0)
    802074b6:	fffff097          	auipc	ra,0xfffff
    802074ba:	368080e7          	jalr	872(ra) # 8020681e <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802074be:	1044a783          	lw	a5,260(s1)
    802074c2:	0107d71b          	srliw	a4,a5,0x10
    802074c6:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    802074ca:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    802074ce:	1084a783          	lw	a5,264(s1)
    802074d2:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802074d6:	1204b503          	ld	a0,288(s1)
    802074da:	02000793          	li	a5,32
    802074de:	874e                	mv	a4,s3
    802074e0:	86ca                	mv	a3,s2
    802074e2:	4601                	li	a2,0
    802074e4:	4585                	li	a1,1
    802074e6:	10c52503          	lw	a0,268(a0)
    802074ea:	fffff097          	auipc	ra,0xfffff
    802074ee:	334080e7          	jalr	820(ra) # 8020681e <rw_clus>
    entry->dirty = 0;
    802074f2:	10048aa3          	sb	zero,277(s1)
    802074f6:	bf3d                	j	80207434 <eupdate+0x20>
    802074f8:	8082                	ret

00000000802074fa <eremove>:
    if (entry->valid != 1) { return; }
    802074fa:	11651703          	lh	a4,278(a0)
    802074fe:	4785                	li	a5,1
    80207500:	00f70363          	beq	a4,a5,80207506 <eremove+0xc>
    80207504:	8082                	ret
{
    80207506:	715d                	addi	sp,sp,-80
    80207508:	e486                	sd	ra,72(sp)
    8020750a:	e0a2                	sd	s0,64(sp)
    8020750c:	fc26                	sd	s1,56(sp)
    8020750e:	f84a                	sd	s2,48(sp)
    80207510:	f44e                	sd	s3,40(sp)
    80207512:	f052                	sd	s4,32(sp)
    80207514:	ec56                	sd	s5,24(sp)
    80207516:	0880                	addi	s0,sp,80
    80207518:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020751a:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    8020751e:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207522:	4601                	li	a2,0
    80207524:	85d2                	mv	a1,s4
    80207526:	12053503          	ld	a0,288(a0)
    8020752a:	fffff097          	auipc	ra,0xfffff
    8020752e:	1ec080e7          	jalr	492(ra) # 80206716 <reloc_clus>
    80207532:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80207536:	1209b503          	ld	a0,288(s3)
    8020753a:	4785                	li	a5,1
    8020753c:	8726                	mv	a4,s1
    8020753e:	fbc40693          	addi	a3,s0,-68
    80207542:	4601                	li	a2,0
    80207544:	4581                	li	a1,0
    80207546:	10c52503          	lw	a0,268(a0)
    8020754a:	fffff097          	auipc	ra,0xfffff
    8020754e:	2d4080e7          	jalr	724(ra) # 8020681e <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207552:	fbc42783          	lw	a5,-68(s0)
    80207556:	fbf7f793          	andi	a5,a5,-65
    8020755a:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    8020755e:	5795                	li	a5,-27
    80207560:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80207564:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80207566:	fbb40a93          	addi	s5,s0,-69
    8020756a:	1209b503          	ld	a0,288(s3)
    8020756e:	4785                	li	a5,1
    80207570:	8726                	mv	a4,s1
    80207572:	86d6                	mv	a3,s5
    80207574:	4601                	li	a2,0
    80207576:	4585                	li	a1,1
    80207578:	10c52503          	lw	a0,268(a0)
    8020757c:	fffff097          	auipc	ra,0xfffff
    80207580:	2a2080e7          	jalr	674(ra) # 8020681e <rw_clus>
        off += 32;
    80207584:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    80207588:	4601                	li	a2,0
    8020758a:	85d2                	mv	a1,s4
    8020758c:	1209b503          	ld	a0,288(s3)
    80207590:	fffff097          	auipc	ra,0xfffff
    80207594:	186080e7          	jalr	390(ra) # 80206716 <reloc_clus>
    80207598:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020759c:	0019079b          	addiw	a5,s2,1
    802075a0:	0007891b          	sext.w	s2,a5
    802075a4:	fbc42703          	lw	a4,-68(s0)
    802075a8:	fd2771e3          	bgeu	a4,s2,8020756a <eremove+0x70>
    entry->valid = -1;
    802075ac:	57fd                	li	a5,-1
    802075ae:	10f99b23          	sh	a5,278(s3)
}
    802075b2:	60a6                	ld	ra,72(sp)
    802075b4:	6406                	ld	s0,64(sp)
    802075b6:	74e2                	ld	s1,56(sp)
    802075b8:	7942                	ld	s2,48(sp)
    802075ba:	79a2                	ld	s3,40(sp)
    802075bc:	7a02                	ld	s4,32(sp)
    802075be:	6ae2                	ld	s5,24(sp)
    802075c0:	6161                	addi	sp,sp,80
    802075c2:	8082                	ret

00000000802075c4 <etrunc>:
{
    802075c4:	7179                	addi	sp,sp,-48
    802075c6:	f406                	sd	ra,40(sp)
    802075c8:	f022                	sd	s0,32(sp)
    802075ca:	ec26                	sd	s1,24(sp)
    802075cc:	e84a                	sd	s2,16(sp)
    802075ce:	e44e                	sd	s3,8(sp)
    802075d0:	e052                	sd	s4,0(sp)
    802075d2:	1800                	addi	s0,sp,48
    802075d4:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802075d6:	10452483          	lw	s1,260(a0)
    802075da:	ffe4871b          	addiw	a4,s1,-2
    802075de:	100007b7          	lui	a5,0x10000
    802075e2:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802075e4:	02e7e663          	bltu	a5,a4,80207610 <etrunc+0x4c>
    802075e8:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802075ea:	0004891b          	sext.w	s2,s1
    802075ee:	8526                	mv	a0,s1
    802075f0:	fffff097          	auipc	ra,0xfffff
    802075f4:	eee080e7          	jalr	-274(ra) # 802064de <read_fat>
    802075f8:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    802075fc:	4581                	li	a1,0
    802075fe:	854a                	mv	a0,s2
    80207600:	fffff097          	auipc	ra,0xfffff
    80207604:	096080e7          	jalr	150(ra) # 80206696 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207608:	ffe4879b          	addiw	a5,s1,-2
    8020760c:	fcf9ffe3          	bgeu	s3,a5,802075ea <etrunc+0x26>
    entry->file_size = 0;
    80207610:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    80207614:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    80207618:	4785                	li	a5,1
    8020761a:	10fa0aa3          	sb	a5,277(s4)
}
    8020761e:	70a2                	ld	ra,40(sp)
    80207620:	7402                	ld	s0,32(sp)
    80207622:	64e2                	ld	s1,24(sp)
    80207624:	6942                	ld	s2,16(sp)
    80207626:	69a2                	ld	s3,8(sp)
    80207628:	6a02                	ld	s4,0(sp)
    8020762a:	6145                	addi	sp,sp,48
    8020762c:	8082                	ret

000000008020762e <elock>:
{
    8020762e:	1141                	addi	sp,sp,-16
    80207630:	e406                	sd	ra,8(sp)
    80207632:	e022                	sd	s0,0(sp)
    80207634:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80207636:	cd19                	beqz	a0,80207654 <elock+0x26>
    80207638:	11852783          	lw	a5,280(a0)
    8020763c:	00f05c63          	blez	a5,80207654 <elock+0x26>
    acquiresleep(&entry->lock);
    80207640:	13850513          	addi	a0,a0,312
    80207644:	ffffd097          	auipc	ra,0xffffd
    80207648:	b30080e7          	jalr	-1232(ra) # 80204174 <acquiresleep>
}
    8020764c:	60a2                	ld	ra,8(sp)
    8020764e:	6402                	ld	s0,0(sp)
    80207650:	0141                	addi	sp,sp,16
    80207652:	8082                	ret
        panic("elock");
    80207654:	00004517          	auipc	a0,0x4
    80207658:	8cc50513          	addi	a0,a0,-1844 # 8020af20 <digits+0xba0>
    8020765c:	ffff9097          	auipc	ra,0xffff9
    80207660:	ae8080e7          	jalr	-1304(ra) # 80200144 <panic>

0000000080207664 <eunlock>:
{
    80207664:	1101                	addi	sp,sp,-32
    80207666:	ec06                	sd	ra,24(sp)
    80207668:	e822                	sd	s0,16(sp)
    8020766a:	e426                	sd	s1,8(sp)
    8020766c:	e04a                	sd	s2,0(sp)
    8020766e:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80207670:	c90d                	beqz	a0,802076a2 <eunlock+0x3e>
    80207672:	84aa                	mv	s1,a0
    80207674:	13850913          	addi	s2,a0,312
    80207678:	854a                	mv	a0,s2
    8020767a:	ffffd097          	auipc	ra,0xffffd
    8020767e:	b94080e7          	jalr	-1132(ra) # 8020420e <holdingsleep>
    80207682:	c105                	beqz	a0,802076a2 <eunlock+0x3e>
    80207684:	1184a783          	lw	a5,280(s1)
    80207688:	00f05d63          	blez	a5,802076a2 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020768c:	854a                	mv	a0,s2
    8020768e:	ffffd097          	auipc	ra,0xffffd
    80207692:	b3c080e7          	jalr	-1220(ra) # 802041ca <releasesleep>
}
    80207696:	60e2                	ld	ra,24(sp)
    80207698:	6442                	ld	s0,16(sp)
    8020769a:	64a2                	ld	s1,8(sp)
    8020769c:	6902                	ld	s2,0(sp)
    8020769e:	6105                	addi	sp,sp,32
    802076a0:	8082                	ret
        panic("eunlock");
    802076a2:	00004517          	auipc	a0,0x4
    802076a6:	88650513          	addi	a0,a0,-1914 # 8020af28 <digits+0xba8>
    802076aa:	ffff9097          	auipc	ra,0xffff9
    802076ae:	a9a080e7          	jalr	-1382(ra) # 80200144 <panic>

00000000802076b2 <eput>:
{
    802076b2:	1101                	addi	sp,sp,-32
    802076b4:	ec06                	sd	ra,24(sp)
    802076b6:	e822                	sd	s0,16(sp)
    802076b8:	e426                	sd	s1,8(sp)
    802076ba:	e04a                	sd	s2,0(sp)
    802076bc:	1000                	addi	s0,sp,32
    802076be:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802076c0:	00023517          	auipc	a0,0x23
    802076c4:	4f850513          	addi	a0,a0,1272 # 8022abb8 <ecache>
    802076c8:	ffff9097          	auipc	ra,0xffff9
    802076cc:	ffe080e7          	jalr	-2(ra) # 802006c6 <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802076d0:	00023797          	auipc	a5,0x23
    802076d4:	38078793          	addi	a5,a5,896 # 8022aa50 <root>
    802076d8:	00f48a63          	beq	s1,a5,802076ec <eput+0x3a>
    802076dc:	11649783          	lh	a5,278(s1)
    802076e0:	c791                	beqz	a5,802076ec <eput+0x3a>
    802076e2:	1184a703          	lw	a4,280(s1)
    802076e6:	4785                	li	a5,1
    802076e8:	02f70563          	beq	a4,a5,80207712 <eput+0x60>
    entry->ref--;
    802076ec:	1184a783          	lw	a5,280(s1)
    802076f0:	37fd                	addiw	a5,a5,-1
    802076f2:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    802076f6:	00023517          	auipc	a0,0x23
    802076fa:	4c250513          	addi	a0,a0,1218 # 8022abb8 <ecache>
    802076fe:	ffff9097          	auipc	ra,0xffff9
    80207702:	01c080e7          	jalr	28(ra) # 8020071a <release>
}
    80207706:	60e2                	ld	ra,24(sp)
    80207708:	6442                	ld	s0,16(sp)
    8020770a:	64a2                	ld	s1,8(sp)
    8020770c:	6902                	ld	s2,0(sp)
    8020770e:	6105                	addi	sp,sp,32
    80207710:	8082                	ret
        acquiresleep(&entry->lock);
    80207712:	13848913          	addi	s2,s1,312
    80207716:	854a                	mv	a0,s2
    80207718:	ffffd097          	auipc	ra,0xffffd
    8020771c:	a5c080e7          	jalr	-1444(ra) # 80204174 <acquiresleep>
        entry->next->prev = entry->prev;
    80207720:	1284b703          	ld	a4,296(s1)
    80207724:	1304b783          	ld	a5,304(s1)
    80207728:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020772c:	1284b703          	ld	a4,296(s1)
    80207730:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80207734:	00023797          	auipc	a5,0x23
    80207738:	2f478793          	addi	a5,a5,756 # 8022aa28 <fat>
    8020773c:	1507b703          	ld	a4,336(a5)
    80207740:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80207744:	00023697          	auipc	a3,0x23
    80207748:	30c68693          	addi	a3,a3,780 # 8022aa50 <root>
    8020774c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80207750:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80207754:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80207758:	00023517          	auipc	a0,0x23
    8020775c:	46050513          	addi	a0,a0,1120 # 8022abb8 <ecache>
    80207760:	ffff9097          	auipc	ra,0xffff9
    80207764:	fba080e7          	jalr	-70(ra) # 8020071a <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80207768:	11649703          	lh	a4,278(s1)
    8020776c:	57fd                	li	a5,-1
    8020776e:	06f70863          	beq	a4,a5,802077de <eput+0x12c>
            elock(entry->parent);
    80207772:	1204b503          	ld	a0,288(s1)
    80207776:	00000097          	auipc	ra,0x0
    8020777a:	eb8080e7          	jalr	-328(ra) # 8020762e <elock>
            eupdate(entry);
    8020777e:	8526                	mv	a0,s1
    80207780:	00000097          	auipc	ra,0x0
    80207784:	c94080e7          	jalr	-876(ra) # 80207414 <eupdate>
            eunlock(entry->parent);
    80207788:	1204b503          	ld	a0,288(s1)
    8020778c:	00000097          	auipc	ra,0x0
    80207790:	ed8080e7          	jalr	-296(ra) # 80207664 <eunlock>
        releasesleep(&entry->lock);
    80207794:	854a                	mv	a0,s2
    80207796:	ffffd097          	auipc	ra,0xffffd
    8020779a:	a34080e7          	jalr	-1484(ra) # 802041ca <releasesleep>
        struct dirent *eparent = entry->parent;
    8020779e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    802077a2:	00023517          	auipc	a0,0x23
    802077a6:	41650513          	addi	a0,a0,1046 # 8022abb8 <ecache>
    802077aa:	ffff9097          	auipc	ra,0xffff9
    802077ae:	f1c080e7          	jalr	-228(ra) # 802006c6 <acquire>
        entry->ref--;
    802077b2:	1184a783          	lw	a5,280(s1)
    802077b6:	37fd                	addiw	a5,a5,-1
    802077b8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802077bc:	00023517          	auipc	a0,0x23
    802077c0:	3fc50513          	addi	a0,a0,1020 # 8022abb8 <ecache>
    802077c4:	ffff9097          	auipc	ra,0xffff9
    802077c8:	f56080e7          	jalr	-170(ra) # 8020071a <release>
        if (entry->ref == 0) {
    802077cc:	1184a783          	lw	a5,280(s1)
    802077d0:	fb9d                	bnez	a5,80207706 <eput+0x54>
            eput(eparent);
    802077d2:	854a                	mv	a0,s2
    802077d4:	00000097          	auipc	ra,0x0
    802077d8:	ede080e7          	jalr	-290(ra) # 802076b2 <eput>
    802077dc:	b72d                	j	80207706 <eput+0x54>
            etrunc(entry);
    802077de:	8526                	mv	a0,s1
    802077e0:	00000097          	auipc	ra,0x0
    802077e4:	de4080e7          	jalr	-540(ra) # 802075c4 <etrunc>
    802077e8:	b775                	j	80207794 <eput+0xe2>

00000000802077ea <estat>:
{
    802077ea:	1141                	addi	sp,sp,-16
    802077ec:	e422                	sd	s0,8(sp)
    802077ee:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    802077f0:	11454783          	lbu	a5,276(a0)
    802077f4:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    802077f6:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    802077fa:	10054783          	lbu	a5,256(a0)
    802077fe:	8bc1                	andi	a5,a5,16
    80207800:	0017b793          	seqz	a5,a5
    80207804:	0785                	addi	a5,a5,1
    80207806:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    80207808:	4785                	li	a5,1
    8020780a:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    8020780c:	10856783          	lwu	a5,264(a0)
    80207810:	f99c                	sd	a5,48(a1)
}
    80207812:	6422                	ld	s0,8(sp)
    80207814:	0141                	addi	sp,sp,16
    80207816:	8082                	ret

0000000080207818 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80207818:	7119                	addi	sp,sp,-128
    8020781a:	fc86                	sd	ra,120(sp)
    8020781c:	f8a2                	sd	s0,112(sp)
    8020781e:	f4a6                	sd	s1,104(sp)
    80207820:	f0ca                	sd	s2,96(sp)
    80207822:	ecce                	sd	s3,88(sp)
    80207824:	e8d2                	sd	s4,80(sp)
    80207826:	e4d6                	sd	s5,72(sp)
    80207828:	e0da                	sd	s6,64(sp)
    8020782a:	fc5e                	sd	s7,56(sp)
    8020782c:	f862                	sd	s8,48(sp)
    8020782e:	f466                	sd	s9,40(sp)
    80207830:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207832:	10054783          	lbu	a5,256(a0)
    80207836:	8bc1                	andi	a5,a5,16
    80207838:	cf95                	beqz	a5,80207874 <enext+0x5c>
    8020783a:	892a                	mv	s2,a0
    8020783c:	89ae                	mv	s3,a1
    8020783e:	84b2                	mv	s1,a2
    80207840:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80207842:	11659783          	lh	a5,278(a1)
    80207846:	ef9d                	bnez	a5,80207884 <enext+0x6c>
        panic("enext ep valid");
    if (off % 32)
    80207848:	01f67793          	andi	a5,a2,31
    8020784c:	e7a1                	bnez	a5,80207894 <enext+0x7c>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    8020784e:	11651703          	lh	a4,278(a0)
    80207852:	4785                	li	a5,1
    80207854:	557d                	li	a0,-1
    80207856:	04f70763          	beq	a4,a5,802078a4 <enext+0x8c>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    8020785a:	70e6                	ld	ra,120(sp)
    8020785c:	7446                	ld	s0,112(sp)
    8020785e:	74a6                	ld	s1,104(sp)
    80207860:	7906                	ld	s2,96(sp)
    80207862:	69e6                	ld	s3,88(sp)
    80207864:	6a46                	ld	s4,80(sp)
    80207866:	6aa6                	ld	s5,72(sp)
    80207868:	6b06                	ld	s6,64(sp)
    8020786a:	7be2                	ld	s7,56(sp)
    8020786c:	7c42                	ld	s8,48(sp)
    8020786e:	7ca2                	ld	s9,40(sp)
    80207870:	6109                	addi	sp,sp,128
    80207872:	8082                	ret
        panic("enext not dir");
    80207874:	00003517          	auipc	a0,0x3
    80207878:	6bc50513          	addi	a0,a0,1724 # 8020af30 <digits+0xbb0>
    8020787c:	ffff9097          	auipc	ra,0xffff9
    80207880:	8c8080e7          	jalr	-1848(ra) # 80200144 <panic>
        panic("enext ep valid");
    80207884:	00003517          	auipc	a0,0x3
    80207888:	6bc50513          	addi	a0,a0,1724 # 8020af40 <digits+0xbc0>
    8020788c:	ffff9097          	auipc	ra,0xffff9
    80207890:	8b8080e7          	jalr	-1864(ra) # 80200144 <panic>
        panic("enext not align");
    80207894:	00003517          	auipc	a0,0x3
    80207898:	6bc50513          	addi	a0,a0,1724 # 8020af50 <digits+0xbd0>
    8020789c:	ffff9097          	auipc	ra,0xffff9
    802078a0:	8a8080e7          	jalr	-1880(ra) # 80200144 <panic>
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802078a4:	10000613          	li	a2,256
    802078a8:	4581                	li	a1,0
    802078aa:	854e                	mv	a0,s3
    802078ac:	ffff9097          	auipc	ra,0xffff9
    802078b0:	eb6080e7          	jalr	-330(ra) # 80200762 <memset>
    int cnt = 0;
    802078b4:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802078b6:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802078b8:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802078bc:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    802078c0:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802078c2:	a03d                	j	802078f0 <enext+0xd8>
            cnt++;
    802078c4:	2b05                	addiw	s6,s6,1
            continue;
    802078c6:	a01d                	j	802078ec <enext+0xd4>
            *count = cnt;
    802078c8:	016aa023          	sw	s6,0(s5)
            return 0;
    802078cc:	4501                	li	a0,0
    802078ce:	b771                	j	8020785a <enext+0x42>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    802078d0:	fff7079b          	addiw	a5,a4,-1
    802078d4:	0017951b          	slliw	a0,a5,0x1
    802078d8:	9d3d                	addw	a0,a0,a5
    802078da:	0025151b          	slliw	a0,a0,0x2
    802078de:	9d3d                	addw	a0,a0,a5
    802078e0:	85d2                	mv	a1,s4
    802078e2:	954e                	add	a0,a0,s3
    802078e4:	fffff097          	auipc	ra,0xfffff
    802078e8:	194080e7          	jalr	404(ra) # 80206a78 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802078ec:	0204849b          	addiw	s1,s1,32
    802078f0:	4601                	li	a2,0
    802078f2:	85a6                	mv	a1,s1
    802078f4:	854a                	mv	a0,s2
    802078f6:	fffff097          	auipc	ra,0xfffff
    802078fa:	e20080e7          	jalr	-480(ra) # 80206716 <reloc_clus>
    802078fe:	f5750ee3          	beq	a0,s7,8020785a <enext+0x42>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207902:	02000793          	li	a5,32
    80207906:	0005071b          	sext.w	a4,a0
    8020790a:	86d2                	mv	a3,s4
    8020790c:	4601                	li	a2,0
    8020790e:	4581                	li	a1,0
    80207910:	10c92503          	lw	a0,268(s2)
    80207914:	fffff097          	auipc	ra,0xfffff
    80207918:	f0a080e7          	jalr	-246(ra) # 8020681e <rw_clus>
    8020791c:	2501                	sext.w	a0,a0
    8020791e:	02000793          	li	a5,32
    80207922:	06f51c63          	bne	a0,a5,8020799a <enext+0x182>
    80207926:	f8044783          	lbu	a5,-128(s0)
    8020792a:	cbb5                	beqz	a5,8020799e <enext+0x186>
        if (de.lne.order == EMPTY_ENTRY) {
    8020792c:	f9878ce3          	beq	a5,s8,802078c4 <enext+0xac>
        } else if (cnt) {
    80207930:	f80b1ce3          	bnez	s6,802078c8 <enext+0xb0>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207934:	f8b44703          	lbu	a4,-117(s0)
    80207938:	01971d63          	bne	a4,s9,80207952 <enext+0x13a>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    8020793c:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207940:	0407f793          	andi	a5,a5,64
    80207944:	d7d1                	beqz	a5,802078d0 <enext+0xb8>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207946:	0017079b          	addiw	a5,a4,1
    8020794a:	00faa023          	sw	a5,0(s5)
                count = 0;
    8020794e:	4a81                	li	s5,0
    80207950:	b741                	j	802078d0 <enext+0xb8>
            if (count) {
    80207952:	000a8c63          	beqz	s5,8020796a <enext+0x152>
                *count = 1;
    80207956:	4785                	li	a5,1
    80207958:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    8020795c:	f8040593          	addi	a1,s0,-128
    80207960:	854e                	mv	a0,s3
    80207962:	fffff097          	auipc	ra,0xfffff
    80207966:	116080e7          	jalr	278(ra) # 80206a78 <read_entry_name>
    entry->attribute = d->sne.attr;
    8020796a:	f8b44783          	lbu	a5,-117(s0)
    8020796e:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80207972:	f9445783          	lhu	a5,-108(s0)
    80207976:	0107979b          	slliw	a5,a5,0x10
    8020797a:	f9a45703          	lhu	a4,-102(s0)
    8020797e:	8fd9                	or	a5,a5,a4
    80207980:	2781                	sext.w	a5,a5
    80207982:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207986:	f9c42703          	lw	a4,-100(s0)
    8020798a:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    8020798e:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80207992:	1009a823          	sw	zero,272(s3)
            return 1;
    80207996:	4505                	li	a0,1
}
    80207998:	b5c9                	j	8020785a <enext+0x42>
            return -1;
    8020799a:	557d                	li	a0,-1
    8020799c:	bd7d                	j	8020785a <enext+0x42>
    8020799e:	557d                	li	a0,-1
    802079a0:	bd6d                	j	8020785a <enext+0x42>

00000000802079a2 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    802079a2:	711d                	addi	sp,sp,-96
    802079a4:	ec86                	sd	ra,88(sp)
    802079a6:	e8a2                	sd	s0,80(sp)
    802079a8:	e4a6                	sd	s1,72(sp)
    802079aa:	e0ca                	sd	s2,64(sp)
    802079ac:	fc4e                	sd	s3,56(sp)
    802079ae:	f852                	sd	s4,48(sp)
    802079b0:	f456                	sd	s5,40(sp)
    802079b2:	f05a                	sd	s6,32(sp)
    802079b4:	ec5e                	sd	s7,24(sp)
    802079b6:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    802079b8:	10054783          	lbu	a5,256(a0)
    802079bc:	8bc1                	andi	a5,a5,16
    802079be:	cbb1                	beqz	a5,80207a12 <dirlookup+0x70>
    802079c0:	84aa                	mv	s1,a0
    802079c2:	89ae                	mv	s3,a1
    802079c4:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    802079c6:	0ff00613          	li	a2,255
    802079ca:	00003597          	auipc	a1,0x3
    802079ce:	5ae58593          	addi	a1,a1,1454 # 8020af78 <digits+0xbf8>
    802079d2:	854e                	mv	a0,s3
    802079d4:	ffff9097          	auipc	ra,0xffff9
    802079d8:	e66080e7          	jalr	-410(ra) # 8020083a <strncmp>
    802079dc:	c139                	beqz	a0,80207a22 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    802079de:	0ff00613          	li	a2,255
    802079e2:	00003597          	auipc	a1,0x3
    802079e6:	59e58593          	addi	a1,a1,1438 # 8020af80 <digits+0xc00>
    802079ea:	854e                	mv	a0,s3
    802079ec:	ffff9097          	auipc	ra,0xffff9
    802079f0:	e4e080e7          	jalr	-434(ra) # 8020083a <strncmp>
    802079f4:	e125                	bnez	a0,80207a54 <dirlookup+0xb2>
        if (dp == &root) {
    802079f6:	00023797          	auipc	a5,0x23
    802079fa:	05a78793          	addi	a5,a5,90 # 8022aa50 <root>
    802079fe:	04f48463          	beq	s1,a5,80207a46 <dirlookup+0xa4>
            return edup(&root);
        }
        return edup(dp->parent);
    80207a02:	1204b503          	ld	a0,288(s1)
    80207a06:	00000097          	auipc	ra,0x0
    80207a0a:	9ca080e7          	jalr	-1590(ra) # 802073d0 <edup>
    80207a0e:	892a                	mv	s2,a0
    80207a10:	a839                	j	80207a2e <dirlookup+0x8c>
        panic("dirlookup not DIR");
    80207a12:	00003517          	auipc	a0,0x3
    80207a16:	54e50513          	addi	a0,a0,1358 # 8020af60 <digits+0xbe0>
    80207a1a:	ffff8097          	auipc	ra,0xffff8
    80207a1e:	72a080e7          	jalr	1834(ra) # 80200144 <panic>
        return edup(dp);
    80207a22:	8526                	mv	a0,s1
    80207a24:	00000097          	auipc	ra,0x0
    80207a28:	9ac080e7          	jalr	-1620(ra) # 802073d0 <edup>
    80207a2c:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207a2e:	854a                	mv	a0,s2
    80207a30:	60e6                	ld	ra,88(sp)
    80207a32:	6446                	ld	s0,80(sp)
    80207a34:	64a6                	ld	s1,72(sp)
    80207a36:	6906                	ld	s2,64(sp)
    80207a38:	79e2                	ld	s3,56(sp)
    80207a3a:	7a42                	ld	s4,48(sp)
    80207a3c:	7aa2                	ld	s5,40(sp)
    80207a3e:	7b02                	ld	s6,32(sp)
    80207a40:	6be2                	ld	s7,24(sp)
    80207a42:	6125                	addi	sp,sp,96
    80207a44:	8082                	ret
            return edup(&root);
    80207a46:	853e                	mv	a0,a5
    80207a48:	00000097          	auipc	ra,0x0
    80207a4c:	988080e7          	jalr	-1656(ra) # 802073d0 <edup>
    80207a50:	892a                	mv	s2,a0
    80207a52:	bff1                	j	80207a2e <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207a54:	11649703          	lh	a4,278(s1)
    80207a58:	4785                	li	a5,1
        return NULL;
    80207a5a:	4901                	li	s2,0
    if (dp->valid != 1) {
    80207a5c:	fcf719e3          	bne	a4,a5,80207a2e <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207a60:	85ce                	mv	a1,s3
    80207a62:	8526                	mv	a0,s1
    80207a64:	fffff097          	auipc	ra,0xfffff
    80207a68:	f06080e7          	jalr	-250(ra) # 8020696a <eget>
    80207a6c:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80207a6e:	11651703          	lh	a4,278(a0)
    80207a72:	4785                	li	a5,1
    80207a74:	faf70de3          	beq	a4,a5,80207a2e <dirlookup+0x8c>
    int len = strlen(filename);
    80207a78:	854e                	mv	a0,s3
    80207a7a:	ffff9097          	auipc	ra,0xffff9
    80207a7e:	e6c080e7          	jalr	-404(ra) # 802008e6 <strlen>
    int count = 0;
    80207a82:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80207a86:	4601                	li	a2,0
    80207a88:	4581                	li	a1,0
    80207a8a:	8526                	mv	a0,s1
    80207a8c:	fffff097          	auipc	ra,0xfffff
    80207a90:	c8a080e7          	jalr	-886(ra) # 80206716 <reloc_clus>
    uint off = 0;
    80207a94:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80207a96:	fac40b93          	addi	s7,s0,-84
    80207a9a:	5b7d                	li	s6,-1
    80207a9c:	86de                	mv	a3,s7
    80207a9e:	8652                	mv	a2,s4
    80207aa0:	85ca                	mv	a1,s2
    80207aa2:	8526                	mv	a0,s1
    80207aa4:	00000097          	auipc	ra,0x0
    80207aa8:	d74080e7          	jalr	-652(ra) # 80207818 <enext>
    80207aac:	03650f63          	beq	a0,s6,80207aea <dirlookup+0x148>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80207ab0:	0ff00613          	li	a2,255
    80207ab4:	85ca                	mv	a1,s2
    80207ab6:	854e                	mv	a0,s3
    80207ab8:	ffff9097          	auipc	ra,0xffff9
    80207abc:	d82080e7          	jalr	-638(ra) # 8020083a <strncmp>
    80207ac0:	c901                	beqz	a0,80207ad0 <dirlookup+0x12e>
        off += count << 5;
    80207ac2:	fac42783          	lw	a5,-84(s0)
    80207ac6:	0057979b          	slliw	a5,a5,0x5
    80207aca:	01478a3b          	addw	s4,a5,s4
    80207ace:	b7f9                	j	80207a9c <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207ad0:	8526                	mv	a0,s1
    80207ad2:	00000097          	auipc	ra,0x0
    80207ad6:	8fe080e7          	jalr	-1794(ra) # 802073d0 <edup>
    80207ada:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207ade:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207ae2:	4785                	li	a5,1
    80207ae4:	10f91b23          	sh	a5,278(s2)
            return ep;
    80207ae8:	b799                	j	80207a2e <dirlookup+0x8c>
    if (poff) {
    80207aea:	000a8463          	beqz	s5,80207af2 <dirlookup+0x150>
        *poff = off;
    80207aee:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80207af2:	854a                	mv	a0,s2
    80207af4:	00000097          	auipc	ra,0x0
    80207af8:	bbe080e7          	jalr	-1090(ra) # 802076b2 <eput>
    return NULL;
    80207afc:	4901                	li	s2,0
    80207afe:	bf05                	j	80207a2e <dirlookup+0x8c>

0000000080207b00 <ealloc>:
{
    80207b00:	715d                	addi	sp,sp,-80
    80207b02:	e486                	sd	ra,72(sp)
    80207b04:	e0a2                	sd	s0,64(sp)
    80207b06:	fc26                	sd	s1,56(sp)
    80207b08:	f84a                	sd	s2,48(sp)
    80207b0a:	f44e                	sd	s3,40(sp)
    80207b0c:	f052                	sd	s4,32(sp)
    80207b0e:	ec56                	sd	s5,24(sp)
    80207b10:	0880                	addi	s0,sp,80
    80207b12:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80207b14:	10054783          	lbu	a5,256(a0)
    80207b18:	8bc1                	andi	a5,a5,16
    80207b1a:	c7b1                	beqz	a5,80207b66 <ealloc+0x66>
    80207b1c:	852e                	mv	a0,a1
    80207b1e:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207b20:	11691703          	lh	a4,278(s2)
    80207b24:	4785                	li	a5,1
        return NULL;
    80207b26:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207b28:	02f71563          	bne	a4,a5,80207b52 <ealloc+0x52>
    80207b2c:	fffff097          	auipc	ra,0xfffff
    80207b30:	422080e7          	jalr	1058(ra) # 80206f4e <formatname>
    80207b34:	89aa                	mv	s3,a0
    80207b36:	10050663          	beqz	a0,80207c42 <ealloc+0x142>
    uint off = 0;
    80207b3a:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80207b3e:	fbc40613          	addi	a2,s0,-68
    80207b42:	85aa                	mv	a1,a0
    80207b44:	854a                	mv	a0,s2
    80207b46:	00000097          	auipc	ra,0x0
    80207b4a:	e5c080e7          	jalr	-420(ra) # 802079a2 <dirlookup>
    80207b4e:	84aa                	mv	s1,a0
    80207b50:	c11d                	beqz	a0,80207b76 <ealloc+0x76>
}
    80207b52:	8526                	mv	a0,s1
    80207b54:	60a6                	ld	ra,72(sp)
    80207b56:	6406                	ld	s0,64(sp)
    80207b58:	74e2                	ld	s1,56(sp)
    80207b5a:	7942                	ld	s2,48(sp)
    80207b5c:	79a2                	ld	s3,40(sp)
    80207b5e:	7a02                	ld	s4,32(sp)
    80207b60:	6ae2                	ld	s5,24(sp)
    80207b62:	6161                	addi	sp,sp,80
    80207b64:	8082                	ret
        panic("ealloc not dir");
    80207b66:	00003517          	auipc	a0,0x3
    80207b6a:	42250513          	addi	a0,a0,1058 # 8020af88 <digits+0xc08>
    80207b6e:	ffff8097          	auipc	ra,0xffff8
    80207b72:	5d6080e7          	jalr	1494(ra) # 80200144 <panic>
    ep = eget(dp, name);
    80207b76:	85ce                	mv	a1,s3
    80207b78:	854a                	mv	a0,s2
    80207b7a:	fffff097          	auipc	ra,0xfffff
    80207b7e:	df0080e7          	jalr	-528(ra) # 8020696a <eget>
    80207b82:	84aa                	mv	s1,a0
    elock(ep);
    80207b84:	00000097          	auipc	ra,0x0
    80207b88:	aaa080e7          	jalr	-1366(ra) # 8020762e <elock>
    ep->attribute = attr;
    80207b8c:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80207b90:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80207b94:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80207b98:	854a                	mv	a0,s2
    80207b9a:	00000097          	auipc	ra,0x0
    80207b9e:	836080e7          	jalr	-1994(ra) # 802073d0 <edup>
    80207ba2:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80207ba6:	fbc42a83          	lw	s5,-68(s0)
    80207baa:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80207bae:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80207bb2:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80207bb6:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207bba:	0ff00613          	li	a2,255
    80207bbe:	85ce                	mv	a1,s3
    80207bc0:	8526                	mv	a0,s1
    80207bc2:	ffff9097          	auipc	ra,0xffff9
    80207bc6:	cb4080e7          	jalr	-844(ra) # 80200876 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207bca:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207bce:	47c1                	li	a5,16
    80207bd0:	02fa0863          	beq	s4,a5,80207c00 <ealloc+0x100>
        ep->attribute |= ATTR_ARCHIVE;
    80207bd4:	1004c783          	lbu	a5,256(s1)
    80207bd8:	0207e793          	ori	a5,a5,32
    80207bdc:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207be0:	8656                	mv	a2,s5
    80207be2:	85a6                	mv	a1,s1
    80207be4:	854a                	mv	a0,s2
    80207be6:	fffff097          	auipc	ra,0xfffff
    80207bea:	420080e7          	jalr	1056(ra) # 80207006 <emake>
    ep->valid = 1;
    80207bee:	4785                	li	a5,1
    80207bf0:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80207bf4:	8526                	mv	a0,s1
    80207bf6:	00000097          	auipc	ra,0x0
    80207bfa:	a6e080e7          	jalr	-1426(ra) # 80207664 <eunlock>
    return ep;
    80207bfe:	bf91                	j	80207b52 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80207c00:	1004c783          	lbu	a5,256(s1)
    80207c04:	0107e793          	ori	a5,a5,16
    80207c08:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207c0c:	11494503          	lbu	a0,276(s2)
    80207c10:	fffff097          	auipc	ra,0xfffff
    80207c14:	944080e7          	jalr	-1724(ra) # 80206554 <alloc_clus>
    80207c18:	2501                	sext.w	a0,a0
    80207c1a:	10a4a223          	sw	a0,260(s1)
    80207c1e:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80207c22:	4601                	li	a2,0
    80207c24:	85a6                	mv	a1,s1
    80207c26:	8526                	mv	a0,s1
    80207c28:	fffff097          	auipc	ra,0xfffff
    80207c2c:	3de080e7          	jalr	990(ra) # 80207006 <emake>
        emake(ep, dp, 32);
    80207c30:	02000613          	li	a2,32
    80207c34:	85ca                	mv	a1,s2
    80207c36:	8526                	mv	a0,s1
    80207c38:	fffff097          	auipc	ra,0xfffff
    80207c3c:	3ce080e7          	jalr	974(ra) # 80207006 <emake>
    80207c40:	b745                	j	80207be0 <ealloc+0xe0>
        return NULL;
    80207c42:	84aa                	mv	s1,a0
    80207c44:	b739                	j	80207b52 <ealloc+0x52>

0000000080207c46 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80207c46:	715d                	addi	sp,sp,-80
    80207c48:	e486                	sd	ra,72(sp)
    80207c4a:	e0a2                	sd	s0,64(sp)
    80207c4c:	fc26                	sd	s1,56(sp)
    80207c4e:	f84a                	sd	s2,48(sp)
    80207c50:	f44e                	sd	s3,40(sp)
    80207c52:	f052                	sd	s4,32(sp)
    80207c54:	ec56                	sd	s5,24(sp)
    80207c56:	e85a                	sd	s6,16(sp)
    80207c58:	e45e                	sd	s7,8(sp)
    80207c5a:	e062                	sd	s8,0(sp)
    80207c5c:	0880                	addi	s0,sp,80
    80207c5e:	892a                	mv	s2,a0
    80207c60:	8b2e                	mv	s6,a1
    80207c62:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80207c64:	00054783          	lbu	a5,0(a0)
    80207c68:	02f00713          	li	a4,47
    80207c6c:	02e78663          	beq	a5,a4,80207c98 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80207c70:	4a01                	li	s4,0
    } else if (*path != '\0') {
    80207c72:	cba1                	beqz	a5,80207cc2 <lookup_path+0x7c>
        entry = edup(myproc()->cwd);
    80207c74:	ffffa097          	auipc	ra,0xffffa
    80207c78:	f5a080e7          	jalr	-166(ra) # 80201bce <myproc>
    80207c7c:	15853503          	ld	a0,344(a0)
    80207c80:	fffff097          	auipc	ra,0xfffff
    80207c84:	750080e7          	jalr	1872(ra) # 802073d0 <edup>
    80207c88:	8a2a                	mv	s4,a0
    while (*path == '/') {
    80207c8a:	02f00993          	li	s3,47
    80207c8e:	0ff00b93          	li	s7,255
    80207c92:	0ff00c13          	li	s8,255
    80207c96:	a0e5                	j	80207d7e <lookup_path+0x138>
        entry = edup(&root);
    80207c98:	00023517          	auipc	a0,0x23
    80207c9c:	db850513          	addi	a0,a0,-584 # 8022aa50 <root>
    80207ca0:	fffff097          	auipc	ra,0xfffff
    80207ca4:	730080e7          	jalr	1840(ra) # 802073d0 <edup>
    80207ca8:	8a2a                	mv	s4,a0
    80207caa:	b7c5                	j	80207c8a <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80207cac:	8552                	mv	a0,s4
    80207cae:	00000097          	auipc	ra,0x0
    80207cb2:	9b6080e7          	jalr	-1610(ra) # 80207664 <eunlock>
            eput(entry);
    80207cb6:	8552                	mv	a0,s4
    80207cb8:	00000097          	auipc	ra,0x0
    80207cbc:	9fa080e7          	jalr	-1542(ra) # 802076b2 <eput>
            return NULL;
    80207cc0:	4a01                	li	s4,0
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80207cc2:	8552                	mv	a0,s4
    80207cc4:	60a6                	ld	ra,72(sp)
    80207cc6:	6406                	ld	s0,64(sp)
    80207cc8:	74e2                	ld	s1,56(sp)
    80207cca:	7942                	ld	s2,48(sp)
    80207ccc:	79a2                	ld	s3,40(sp)
    80207cce:	7a02                	ld	s4,32(sp)
    80207cd0:	6ae2                	ld	s5,24(sp)
    80207cd2:	6b42                	ld	s6,16(sp)
    80207cd4:	6ba2                	ld	s7,8(sp)
    80207cd6:	6c02                	ld	s8,0(sp)
    80207cd8:	6161                	addi	sp,sp,80
    80207cda:	8082                	ret
            eunlock(entry);
    80207cdc:	8552                	mv	a0,s4
    80207cde:	00000097          	auipc	ra,0x0
    80207ce2:	986080e7          	jalr	-1658(ra) # 80207664 <eunlock>
            return entry;
    80207ce6:	bff1                	j	80207cc2 <lookup_path+0x7c>
            eunlock(entry);
    80207ce8:	8552                	mv	a0,s4
    80207cea:	00000097          	auipc	ra,0x0
    80207cee:	97a080e7          	jalr	-1670(ra) # 80207664 <eunlock>
            eput(entry);
    80207cf2:	8552                	mv	a0,s4
    80207cf4:	00000097          	auipc	ra,0x0
    80207cf8:	9be080e7          	jalr	-1602(ra) # 802076b2 <eput>
            return NULL;
    80207cfc:	8a4a                	mv	s4,s2
    80207cfe:	b7d1                	j	80207cc2 <lookup_path+0x7c>
    int len = path - s;
    80207d00:	412487b3          	sub	a5,s1,s2
    80207d04:	863e                	mv	a2,a5
    80207d06:	2781                	sext.w	a5,a5
    80207d08:	00fbd363          	bge	s7,a5,80207d0e <lookup_path+0xc8>
    80207d0c:	8662                	mv	a2,s8
    80207d0e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80207d12:	97d6                	add	a5,a5,s5
    80207d14:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80207d18:	2601                	sext.w	a2,a2
    80207d1a:	85ca                	mv	a1,s2
    80207d1c:	8556                	mv	a0,s5
    80207d1e:	ffff9097          	auipc	ra,0xffff9
    80207d22:	aa0080e7          	jalr	-1376(ra) # 802007be <memmove>
    while (*path == '/') {
    80207d26:	0004c783          	lbu	a5,0(s1)
    80207d2a:	01379763          	bne	a5,s3,80207d38 <lookup_path+0xf2>
        path++;
    80207d2e:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80207d30:	0004c783          	lbu	a5,0(s1)
    80207d34:	ff378de3          	beq	a5,s3,80207d2e <lookup_path+0xe8>
        elock(entry);
    80207d38:	8552                	mv	a0,s4
    80207d3a:	00000097          	auipc	ra,0x0
    80207d3e:	8f4080e7          	jalr	-1804(ra) # 8020762e <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80207d42:	100a4783          	lbu	a5,256(s4)
    80207d46:	8bc1                	andi	a5,a5,16
    80207d48:	d3b5                	beqz	a5,80207cac <lookup_path+0x66>
        if (parent && *path == '\0') {
    80207d4a:	000b0563          	beqz	s6,80207d54 <lookup_path+0x10e>
    80207d4e:	0004c783          	lbu	a5,0(s1)
    80207d52:	d7c9                	beqz	a5,80207cdc <lookup_path+0x96>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80207d54:	4601                	li	a2,0
    80207d56:	85d6                	mv	a1,s5
    80207d58:	8552                	mv	a0,s4
    80207d5a:	00000097          	auipc	ra,0x0
    80207d5e:	c48080e7          	jalr	-952(ra) # 802079a2 <dirlookup>
    80207d62:	892a                	mv	s2,a0
    80207d64:	d151                	beqz	a0,80207ce8 <lookup_path+0xa2>
        eunlock(entry);
    80207d66:	8552                	mv	a0,s4
    80207d68:	00000097          	auipc	ra,0x0
    80207d6c:	8fc080e7          	jalr	-1796(ra) # 80207664 <eunlock>
        eput(entry);
    80207d70:	8552                	mv	a0,s4
    80207d72:	00000097          	auipc	ra,0x0
    80207d76:	940080e7          	jalr	-1728(ra) # 802076b2 <eput>
        entry = next;
    80207d7a:	8a4a                	mv	s4,s2
        eput(entry);
    80207d7c:	8926                	mv	s2,s1
    while (*path == '/') {
    80207d7e:	00094783          	lbu	a5,0(s2)
    80207d82:	03379363          	bne	a5,s3,80207da8 <lookup_path+0x162>
        path++;
    80207d86:	0905                	addi	s2,s2,1
    while (*path == '/') {
    80207d88:	00094783          	lbu	a5,0(s2)
    80207d8c:	ff378de3          	beq	a5,s3,80207d86 <lookup_path+0x140>
    if (*path == 0) { return NULL; }
    80207d90:	cf89                	beqz	a5,80207daa <lookup_path+0x164>
        path++;
    80207d92:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207d94:	f73786e3          	beq	a5,s3,80207d00 <lookup_path+0xba>
        eput(entry);
    80207d98:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207d9a:	d3bd                	beqz	a5,80207d00 <lookup_path+0xba>
        path++;
    80207d9c:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80207d9e:	0004c783          	lbu	a5,0(s1)
    80207da2:	ff379ce3          	bne	a5,s3,80207d9a <lookup_path+0x154>
    80207da6:	bfa9                	j	80207d00 <lookup_path+0xba>
    if (*path == 0) { return NULL; }
    80207da8:	fbe5                	bnez	a5,80207d98 <lookup_path+0x152>
    if (parent) {
    80207daa:	f00b0ce3          	beqz	s6,80207cc2 <lookup_path+0x7c>
        eput(entry);
    80207dae:	8552                	mv	a0,s4
    80207db0:	00000097          	auipc	ra,0x0
    80207db4:	902080e7          	jalr	-1790(ra) # 802076b2 <eput>
        return NULL;
    80207db8:	4a01                	li	s4,0
    80207dba:	b721                	j	80207cc2 <lookup_path+0x7c>

0000000080207dbc <ename>:

struct dirent *ename(char *path)
{
    80207dbc:	716d                	addi	sp,sp,-272
    80207dbe:	e606                	sd	ra,264(sp)
    80207dc0:	e222                	sd	s0,256(sp)
    80207dc2:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80207dc4:	ef040613          	addi	a2,s0,-272
    80207dc8:	4581                	li	a1,0
    80207dca:	00000097          	auipc	ra,0x0
    80207dce:	e7c080e7          	jalr	-388(ra) # 80207c46 <lookup_path>
}
    80207dd2:	60b2                	ld	ra,264(sp)
    80207dd4:	6412                	ld	s0,256(sp)
    80207dd6:	6151                	addi	sp,sp,272
    80207dd8:	8082                	ret

0000000080207dda <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80207dda:	1141                	addi	sp,sp,-16
    80207ddc:	e406                	sd	ra,8(sp)
    80207dde:	e022                	sd	s0,0(sp)
    80207de0:	0800                	addi	s0,sp,16
    80207de2:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80207de4:	4585                	li	a1,1
    80207de6:	00000097          	auipc	ra,0x0
    80207dea:	e60080e7          	jalr	-416(ra) # 80207c46 <lookup_path>
}
    80207dee:	60a2                	ld	ra,8(sp)
    80207df0:	6402                	ld	s0,0(sp)
    80207df2:	0141                	addi	sp,sp,16
    80207df4:	8082                	ret

0000000080207df6 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80207df6:	1141                	addi	sp,sp,-16
    80207df8:	e422                	sd	s0,8(sp)
    80207dfa:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80207dfc:	00fc37b7          	lui	a5,0xfc3
    80207e00:	07ba                	slli	a5,a5,0xe
    80207e02:	4705                	li	a4,1
    80207e04:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80207e06:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80207e08:	6422                	ld	s0,8(sp)
    80207e0a:	0141                	addi	sp,sp,16
    80207e0c:	8082                	ret

0000000080207e0e <plicinithart>:

void
plicinithart(void)
{
    80207e0e:	1141                	addi	sp,sp,-16
    80207e10:	e406                	sd	ra,8(sp)
    80207e12:	e022                	sd	s0,0(sp)
    80207e14:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207e16:	ffffa097          	auipc	ra,0xffffa
    80207e1a:	d8c080e7          	jalr	-628(ra) # 80201ba2 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80207e1e:	0085171b          	slliw	a4,a0,0x8
    80207e22:	01f867b7          	lui	a5,0x1f86
    80207e26:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80207e28:	07b6                	slli	a5,a5,0xd
    80207e2a:	97ba                	add	a5,a5,a4
    80207e2c:	40200713          	li	a4,1026
    80207e30:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80207e34:	00d5151b          	slliw	a0,a0,0xd
    80207e38:	03f0c7b7          	lui	a5,0x3f0c
    80207e3c:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207e40:	07b2                	slli	a5,a5,0xc
    80207e42:	97aa                	add	a5,a5,a0
    80207e44:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80207e48:	60a2                	ld	ra,8(sp)
    80207e4a:	6402                	ld	s0,0(sp)
    80207e4c:	0141                	addi	sp,sp,16
    80207e4e:	8082                	ret

0000000080207e50 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80207e50:	1141                	addi	sp,sp,-16
    80207e52:	e406                	sd	ra,8(sp)
    80207e54:	e022                	sd	s0,0(sp)
    80207e56:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207e58:	ffffa097          	auipc	ra,0xffffa
    80207e5c:	d4a080e7          	jalr	-694(ra) # 80201ba2 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80207e60:	00d5151b          	slliw	a0,a0,0xd
    80207e64:	03f0c7b7          	lui	a5,0x3f0c
    80207e68:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207e6c:	07b2                	slli	a5,a5,0xc
    80207e6e:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80207e70:	43c8                	lw	a0,4(a5)
    80207e72:	60a2                	ld	ra,8(sp)
    80207e74:	6402                	ld	s0,0(sp)
    80207e76:	0141                	addi	sp,sp,16
    80207e78:	8082                	ret

0000000080207e7a <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80207e7a:	1101                	addi	sp,sp,-32
    80207e7c:	ec06                	sd	ra,24(sp)
    80207e7e:	e822                	sd	s0,16(sp)
    80207e80:	e426                	sd	s1,8(sp)
    80207e82:	1000                	addi	s0,sp,32
    80207e84:	84aa                	mv	s1,a0
  int hart = cpuid();
    80207e86:	ffffa097          	auipc	ra,0xffffa
    80207e8a:	d1c080e7          	jalr	-740(ra) # 80201ba2 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80207e8e:	00d5151b          	slliw	a0,a0,0xd
    80207e92:	03f0c7b7          	lui	a5,0x3f0c
    80207e96:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207e9a:	07b2                	slli	a5,a5,0xc
    80207e9c:	97aa                	add	a5,a5,a0
    80207e9e:	c3c4                	sw	s1,4(a5)
  #endif
}
    80207ea0:	60e2                	ld	ra,24(sp)
    80207ea2:	6442                	ld	s0,16(sp)
    80207ea4:	64a2                	ld	s1,8(sp)
    80207ea6:	6105                	addi	sp,sp,32
    80207ea8:	8082                	ret

0000000080207eaa <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80207eaa:	715d                	addi	sp,sp,-80
    80207eac:	e486                	sd	ra,72(sp)
    80207eae:	e0a2                	sd	s0,64(sp)
    80207eb0:	fc26                	sd	s1,56(sp)
    80207eb2:	f84a                	sd	s2,48(sp)
    80207eb4:	f44e                	sd	s3,40(sp)
    80207eb6:	f052                	sd	s4,32(sp)
    80207eb8:	ec56                	sd	s5,24(sp)
    80207eba:	e85a                	sd	s6,16(sp)
    80207ebc:	0880                	addi	s0,sp,80
    80207ebe:	8a2a                	mv	s4,a0
    80207ec0:	84ae                	mv	s1,a1
    80207ec2:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80207ec4:	00027517          	auipc	a0,0x27
    80207ec8:	35c50513          	addi	a0,a0,860 # 8022f220 <cons>
    80207ecc:	ffff8097          	auipc	ra,0xffff8
    80207ed0:	7fa080e7          	jalr	2042(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    80207ed4:	07305063          	blez	s3,80207f34 <consolewrite+0x8a>
    80207ed8:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80207eda:	fbf40b13          	addi	s6,s0,-65
    80207ede:	5afd                	li	s5,-1
    80207ee0:	4685                	li	a3,1
    80207ee2:	8626                	mv	a2,s1
    80207ee4:	85d2                	mv	a1,s4
    80207ee6:	855a                	mv	a0,s6
    80207ee8:	ffffb097          	auipc	ra,0xffffb
    80207eec:	880080e7          	jalr	-1920(ra) # 80202768 <either_copyin>
    80207ef0:	01550f63          	beq	a0,s5,80207f0e <consolewrite+0x64>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80207ef4:	fbf44503          	lbu	a0,-65(s0)
    80207ef8:	4581                	li	a1,0
    80207efa:	4601                	li	a2,0
    80207efc:	4681                	li	a3,0
    80207efe:	4885                	li	a7,1
    80207f00:	00000073          	ecall
  for(i = 0; i < n; i++){
    80207f04:	2905                	addiw	s2,s2,1
    80207f06:	0485                	addi	s1,s1,1
    80207f08:	fd299ce3          	bne	s3,s2,80207ee0 <consolewrite+0x36>
    80207f0c:	894e                	mv	s2,s3
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80207f0e:	00027517          	auipc	a0,0x27
    80207f12:	31250513          	addi	a0,a0,786 # 8022f220 <cons>
    80207f16:	ffff9097          	auipc	ra,0xffff9
    80207f1a:	804080e7          	jalr	-2044(ra) # 8020071a <release>

  return i;
}
    80207f1e:	854a                	mv	a0,s2
    80207f20:	60a6                	ld	ra,72(sp)
    80207f22:	6406                	ld	s0,64(sp)
    80207f24:	74e2                	ld	s1,56(sp)
    80207f26:	7942                	ld	s2,48(sp)
    80207f28:	79a2                	ld	s3,40(sp)
    80207f2a:	7a02                	ld	s4,32(sp)
    80207f2c:	6ae2                	ld	s5,24(sp)
    80207f2e:	6b42                	ld	s6,16(sp)
    80207f30:	6161                	addi	sp,sp,80
    80207f32:	8082                	ret
  for(i = 0; i < n; i++){
    80207f34:	4901                	li	s2,0
    80207f36:	bfe1                	j	80207f0e <consolewrite+0x64>

0000000080207f38 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80207f38:	7119                	addi	sp,sp,-128
    80207f3a:	fc86                	sd	ra,120(sp)
    80207f3c:	f8a2                	sd	s0,112(sp)
    80207f3e:	f4a6                	sd	s1,104(sp)
    80207f40:	f0ca                	sd	s2,96(sp)
    80207f42:	ecce                	sd	s3,88(sp)
    80207f44:	e8d2                	sd	s4,80(sp)
    80207f46:	e4d6                	sd	s5,72(sp)
    80207f48:	e0da                	sd	s6,64(sp)
    80207f4a:	fc5e                	sd	s7,56(sp)
    80207f4c:	f862                	sd	s8,48(sp)
    80207f4e:	f466                	sd	s9,40(sp)
    80207f50:	f06a                	sd	s10,32(sp)
    80207f52:	ec6e                	sd	s11,24(sp)
    80207f54:	0100                	addi	s0,sp,128
    80207f56:	8aaa                	mv	s5,a0
    80207f58:	8a2e                	mv	s4,a1
    80207f5a:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80207f5c:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80207f60:	00027517          	auipc	a0,0x27
    80207f64:	2c050513          	addi	a0,a0,704 # 8022f220 <cons>
    80207f68:	ffff8097          	auipc	ra,0xffff8
    80207f6c:	75e080e7          	jalr	1886(ra) # 802006c6 <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80207f70:	00027497          	auipc	s1,0x27
    80207f74:	2b048493          	addi	s1,s1,688 # 8022f220 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80207f78:	00027917          	auipc	s2,0x27
    80207f7c:	34090913          	addi	s2,s2,832 # 8022f2b8 <cons+0x98>
    }

    c = cons.buf[cons.r++ % INPUT_BUF];

    if(c == C('D')){  // end-of-file
    80207f80:	4c11                	li	s8,4
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207f82:	f8f40d13          	addi	s10,s0,-113
    80207f86:	5cfd                	li	s9,-1
      break;

    dst++;
    --n;

    if(c == '\n'){
    80207f88:	4da9                	li	s11,10
  while(n > 0){
    80207f8a:	07305763          	blez	s3,80207ff8 <consoleread+0xc0>
    while(cons.r == cons.w){
    80207f8e:	0984a783          	lw	a5,152(s1)
    80207f92:	09c4a703          	lw	a4,156(s1)
    80207f96:	02f71463          	bne	a4,a5,80207fbe <consoleread+0x86>
      if(myproc()->killed){
    80207f9a:	ffffa097          	auipc	ra,0xffffa
    80207f9e:	c34080e7          	jalr	-972(ra) # 80201bce <myproc>
    80207fa2:	591c                	lw	a5,48(a0)
    80207fa4:	e7ad                	bnez	a5,8020800e <consoleread+0xd6>
      sleep(&cons.r, &cons.lock);
    80207fa6:	85a6                	mv	a1,s1
    80207fa8:	854a                	mv	a0,s2
    80207faa:	ffffa097          	auipc	ra,0xffffa
    80207fae:	532080e7          	jalr	1330(ra) # 802024dc <sleep>
    while(cons.r == cons.w){
    80207fb2:	0984a783          	lw	a5,152(s1)
    80207fb6:	09c4a703          	lw	a4,156(s1)
    80207fba:	fef700e3          	beq	a4,a5,80207f9a <consoleread+0x62>
    c = cons.buf[cons.r++ % INPUT_BUF];
    80207fbe:	0017871b          	addiw	a4,a5,1
    80207fc2:	08e4ac23          	sw	a4,152(s1)
    80207fc6:	07f7f713          	andi	a4,a5,127
    80207fca:	9726                	add	a4,a4,s1
    80207fcc:	01874703          	lbu	a4,24(a4)
    80207fd0:	00070b9b          	sext.w	s7,a4
    if(c == C('D')){  // end-of-file
    80207fd4:	078b8563          	beq	s7,s8,8020803e <consoleread+0x106>
    cbuf = c;
    80207fd8:	f8e407a3          	sb	a4,-113(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207fdc:	4685                	li	a3,1
    80207fde:	866a                	mv	a2,s10
    80207fe0:	85d2                	mv	a1,s4
    80207fe2:	8556                	mv	a0,s5
    80207fe4:	ffffa097          	auipc	ra,0xffffa
    80207fe8:	74e080e7          	jalr	1870(ra) # 80202732 <either_copyout>
    80207fec:	01950663          	beq	a0,s9,80207ff8 <consoleread+0xc0>
    dst++;
    80207ff0:	0a05                	addi	s4,s4,1
    --n;
    80207ff2:	39fd                	addiw	s3,s3,-1
    if(c == '\n'){
    80207ff4:	f9bb9be3          	bne	s7,s11,80207f8a <consoleread+0x52>
      // a whole line has arrived, return to
      // the user-level read().
      break;
    }
  }
  release(&cons.lock);
    80207ff8:	00027517          	auipc	a0,0x27
    80207ffc:	22850513          	addi	a0,a0,552 # 8022f220 <cons>
    80208000:	ffff8097          	auipc	ra,0xffff8
    80208004:	71a080e7          	jalr	1818(ra) # 8020071a <release>

  return target - n;
    80208008:	413b053b          	subw	a0,s6,s3
    8020800c:	a811                	j	80208020 <consoleread+0xe8>
        release(&cons.lock);
    8020800e:	00027517          	auipc	a0,0x27
    80208012:	21250513          	addi	a0,a0,530 # 8022f220 <cons>
    80208016:	ffff8097          	auipc	ra,0xffff8
    8020801a:	704080e7          	jalr	1796(ra) # 8020071a <release>
        return -1;
    8020801e:	557d                	li	a0,-1
}
    80208020:	70e6                	ld	ra,120(sp)
    80208022:	7446                	ld	s0,112(sp)
    80208024:	74a6                	ld	s1,104(sp)
    80208026:	7906                	ld	s2,96(sp)
    80208028:	69e6                	ld	s3,88(sp)
    8020802a:	6a46                	ld	s4,80(sp)
    8020802c:	6aa6                	ld	s5,72(sp)
    8020802e:	6b06                	ld	s6,64(sp)
    80208030:	7be2                	ld	s7,56(sp)
    80208032:	7c42                	ld	s8,48(sp)
    80208034:	7ca2                	ld	s9,40(sp)
    80208036:	7d02                	ld	s10,32(sp)
    80208038:	6de2                	ld	s11,24(sp)
    8020803a:	6109                	addi	sp,sp,128
    8020803c:	8082                	ret
      if(n < target){
    8020803e:	0009871b          	sext.w	a4,s3
    80208042:	fb677be3          	bgeu	a4,s6,80207ff8 <consoleread+0xc0>
        cons.r--;
    80208046:	00027717          	auipc	a4,0x27
    8020804a:	26f72923          	sw	a5,626(a4) # 8022f2b8 <cons+0x98>
    8020804e:	b76d                	j	80207ff8 <consoleread+0xc0>

0000000080208050 <consputc>:
void consputc(int c) {
    80208050:	1141                	addi	sp,sp,-16
    80208052:	e422                	sd	s0,8(sp)
    80208054:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80208056:	10000793          	li	a5,256
    8020805a:	00f50b63          	beq	a0,a5,80208070 <consputc+0x20>
    8020805e:	4581                	li	a1,0
    80208060:	4601                	li	a2,0
    80208062:	4681                	li	a3,0
    80208064:	4885                	li	a7,1
    80208066:	00000073          	ecall
}
    8020806a:	6422                	ld	s0,8(sp)
    8020806c:	0141                	addi	sp,sp,16
    8020806e:	8082                	ret
    80208070:	4521                	li	a0,8
    80208072:	4581                	li	a1,0
    80208074:	4601                	li	a2,0
    80208076:	4681                	li	a3,0
    80208078:	4885                	li	a7,1
    8020807a:	00000073          	ecall
    8020807e:	02000513          	li	a0,32
    80208082:	00000073          	ecall
    80208086:	4521                	li	a0,8
    80208088:	00000073          	ecall
}
    8020808c:	bff9                	j	8020806a <consputc+0x1a>

000000008020808e <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    8020808e:	1101                	addi	sp,sp,-32
    80208090:	ec06                	sd	ra,24(sp)
    80208092:	e822                	sd	s0,16(sp)
    80208094:	e426                	sd	s1,8(sp)
    80208096:	e04a                	sd	s2,0(sp)
    80208098:	1000                	addi	s0,sp,32
    8020809a:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    8020809c:	00027517          	auipc	a0,0x27
    802080a0:	18450513          	addi	a0,a0,388 # 8022f220 <cons>
    802080a4:	ffff8097          	auipc	ra,0xffff8
    802080a8:	622080e7          	jalr	1570(ra) # 802006c6 <acquire>

  switch(c){
    802080ac:	47d5                	li	a5,21
    802080ae:	0af48663          	beq	s1,a5,8020815a <consoleintr+0xcc>
    802080b2:	0297ca63          	blt	a5,s1,802080e6 <consoleintr+0x58>
    802080b6:	47a1                	li	a5,8
    802080b8:	0ef48763          	beq	s1,a5,802081a6 <consoleintr+0x118>
    802080bc:	47c1                	li	a5,16
    802080be:	10f49a63          	bne	s1,a5,802081d2 <consoleintr+0x144>
  case C('P'):  // Print process list.
    procdump();
    802080c2:	ffffa097          	auipc	ra,0xffffa
    802080c6:	6da080e7          	jalr	1754(ra) # 8020279c <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    802080ca:	00027517          	auipc	a0,0x27
    802080ce:	15650513          	addi	a0,a0,342 # 8022f220 <cons>
    802080d2:	ffff8097          	auipc	ra,0xffff8
    802080d6:	648080e7          	jalr	1608(ra) # 8020071a <release>
}
    802080da:	60e2                	ld	ra,24(sp)
    802080dc:	6442                	ld	s0,16(sp)
    802080de:	64a2                	ld	s1,8(sp)
    802080e0:	6902                	ld	s2,0(sp)
    802080e2:	6105                	addi	sp,sp,32
    802080e4:	8082                	ret
  switch(c){
    802080e6:	07f00793          	li	a5,127
    802080ea:	0af48e63          	beq	s1,a5,802081a6 <consoleintr+0x118>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802080ee:	00027717          	auipc	a4,0x27
    802080f2:	13270713          	addi	a4,a4,306 # 8022f220 <cons>
    802080f6:	0a072783          	lw	a5,160(a4)
    802080fa:	09872703          	lw	a4,152(a4)
    802080fe:	9f99                	subw	a5,a5,a4
    80208100:	07f00713          	li	a4,127
    80208104:	fcf763e3          	bltu	a4,a5,802080ca <consoleintr+0x3c>
      c = (c == '\r') ? '\n' : c;
    80208108:	47b5                	li	a5,13
    8020810a:	0cf48763          	beq	s1,a5,802081d8 <consoleintr+0x14a>
      consputc(c);
    8020810e:	8526                	mv	a0,s1
    80208110:	00000097          	auipc	ra,0x0
    80208114:	f40080e7          	jalr	-192(ra) # 80208050 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208118:	00027797          	auipc	a5,0x27
    8020811c:	10878793          	addi	a5,a5,264 # 8022f220 <cons>
    80208120:	0a07a703          	lw	a4,160(a5)
    80208124:	0017069b          	addiw	a3,a4,1
    80208128:	0006861b          	sext.w	a2,a3
    8020812c:	0ad7a023          	sw	a3,160(a5)
    80208130:	07f77713          	andi	a4,a4,127
    80208134:	97ba                	add	a5,a5,a4
    80208136:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    8020813a:	47a9                	li	a5,10
    8020813c:	0cf48563          	beq	s1,a5,80208206 <consoleintr+0x178>
    80208140:	4791                	li	a5,4
    80208142:	0cf48263          	beq	s1,a5,80208206 <consoleintr+0x178>
    80208146:	00027797          	auipc	a5,0x27
    8020814a:	1727a783          	lw	a5,370(a5) # 8022f2b8 <cons+0x98>
    8020814e:	0807879b          	addiw	a5,a5,128
    80208152:	f6f61ce3          	bne	a2,a5,802080ca <consoleintr+0x3c>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208156:	863e                	mv	a2,a5
    80208158:	a07d                	j	80208206 <consoleintr+0x178>
    while(cons.e != cons.w &&
    8020815a:	00027717          	auipc	a4,0x27
    8020815e:	0c670713          	addi	a4,a4,198 # 8022f220 <cons>
    80208162:	0a072783          	lw	a5,160(a4)
    80208166:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020816a:	00027497          	auipc	s1,0x27
    8020816e:	0b648493          	addi	s1,s1,182 # 8022f220 <cons>
    while(cons.e != cons.w &&
    80208172:	4929                	li	s2,10
    80208174:	f4f70be3          	beq	a4,a5,802080ca <consoleintr+0x3c>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208178:	37fd                	addiw	a5,a5,-1
    8020817a:	07f7f713          	andi	a4,a5,127
    8020817e:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80208180:	01874703          	lbu	a4,24(a4)
    80208184:	f52703e3          	beq	a4,s2,802080ca <consoleintr+0x3c>
      cons.e--;
    80208188:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    8020818c:	10000513          	li	a0,256
    80208190:	00000097          	auipc	ra,0x0
    80208194:	ec0080e7          	jalr	-320(ra) # 80208050 <consputc>
    while(cons.e != cons.w &&
    80208198:	0a04a783          	lw	a5,160(s1)
    8020819c:	09c4a703          	lw	a4,156(s1)
    802081a0:	fcf71ce3          	bne	a4,a5,80208178 <consoleintr+0xea>
    802081a4:	b71d                	j	802080ca <consoleintr+0x3c>
    if(cons.e != cons.w){
    802081a6:	00027717          	auipc	a4,0x27
    802081aa:	07a70713          	addi	a4,a4,122 # 8022f220 <cons>
    802081ae:	0a072783          	lw	a5,160(a4)
    802081b2:	09c72703          	lw	a4,156(a4)
    802081b6:	f0f70ae3          	beq	a4,a5,802080ca <consoleintr+0x3c>
      cons.e--;
    802081ba:	37fd                	addiw	a5,a5,-1
    802081bc:	00027717          	auipc	a4,0x27
    802081c0:	10f72223          	sw	a5,260(a4) # 8022f2c0 <cons+0xa0>
      consputc(BACKSPACE);
    802081c4:	10000513          	li	a0,256
    802081c8:	00000097          	auipc	ra,0x0
    802081cc:	e88080e7          	jalr	-376(ra) # 80208050 <consputc>
    802081d0:	bded                	j	802080ca <consoleintr+0x3c>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802081d2:	ee048ce3          	beqz	s1,802080ca <consoleintr+0x3c>
    802081d6:	bf21                	j	802080ee <consoleintr+0x60>
      consputc(c);
    802081d8:	4529                	li	a0,10
    802081da:	00000097          	auipc	ra,0x0
    802081de:	e76080e7          	jalr	-394(ra) # 80208050 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802081e2:	00027797          	auipc	a5,0x27
    802081e6:	03e78793          	addi	a5,a5,62 # 8022f220 <cons>
    802081ea:	0a07a703          	lw	a4,160(a5)
    802081ee:	0017069b          	addiw	a3,a4,1
    802081f2:	0006861b          	sext.w	a2,a3
    802081f6:	0ad7a023          	sw	a3,160(a5)
    802081fa:	07f77713          	andi	a4,a4,127
    802081fe:	97ba                	add	a5,a5,a4
    80208200:	4729                	li	a4,10
    80208202:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    80208206:	00027797          	auipc	a5,0x27
    8020820a:	0ac7ab23          	sw	a2,182(a5) # 8022f2bc <cons+0x9c>
        wakeup(&cons.r);
    8020820e:	00027517          	auipc	a0,0x27
    80208212:	0aa50513          	addi	a0,a0,170 # 8022f2b8 <cons+0x98>
    80208216:	ffffa097          	auipc	ra,0xffffa
    8020821a:	442080e7          	jalr	1090(ra) # 80202658 <wakeup>
    8020821e:	b575                	j	802080ca <consoleintr+0x3c>

0000000080208220 <consoleinit>:

void
consoleinit(void)
{
    80208220:	1101                	addi	sp,sp,-32
    80208222:	ec06                	sd	ra,24(sp)
    80208224:	e822                	sd	s0,16(sp)
    80208226:	e426                	sd	s1,8(sp)
    80208228:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    8020822a:	00027497          	auipc	s1,0x27
    8020822e:	ff648493          	addi	s1,s1,-10 # 8022f220 <cons>
    80208232:	00003597          	auipc	a1,0x3
    80208236:	d6658593          	addi	a1,a1,-666 # 8020af98 <digits+0xc18>
    8020823a:	8526                	mv	a0,s1
    8020823c:	ffff8097          	auipc	ra,0xffff8
    80208240:	446080e7          	jalr	1094(ra) # 80200682 <initlock>

  cons.e = cons.w = cons.r = 0;
    80208244:	0804ac23          	sw	zero,152(s1)
    80208248:	0804ae23          	sw	zero,156(s1)
    8020824c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208250:	00007797          	auipc	a5,0x7
    80208254:	a887b783          	ld	a5,-1400(a5) # 8020ecd8 <_GLOBAL_OFFSET_TABLE_+0x58>
    80208258:	00000717          	auipc	a4,0x0
    8020825c:	ce070713          	addi	a4,a4,-800 # 80207f38 <consoleread>
    80208260:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80208262:	00000717          	auipc	a4,0x0
    80208266:	c4870713          	addi	a4,a4,-952 # 80207eaa <consolewrite>
    8020826a:	ef98                	sd	a4,24(a5)
}
    8020826c:	60e2                	ld	ra,24(sp)
    8020826e:	6442                	ld	s0,16(sp)
    80208270:	64a2                	ld	s1,8(sp)
    80208272:	6105                	addi	sp,sp,32
    80208274:	8082                	ret

0000000080208276 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80208276:	1141                	addi	sp,sp,-16
    80208278:	e406                	sd	ra,8(sp)
    8020827a:	e022                	sd	s0,0(sp)
    8020827c:	0800                	addi	s0,sp,16
  if(i >= NUM)
    8020827e:	479d                	li	a5,7
    80208280:	04a7cb63          	blt	a5,a0,802082d6 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80208284:	00028717          	auipc	a4,0x28
    80208288:	d7c70713          	addi	a4,a4,-644 # 80230000 <disk>
    8020828c:	972a                	add	a4,a4,a0
    8020828e:	6789                	lui	a5,0x2
    80208290:	97ba                	add	a5,a5,a4
    80208292:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80208296:	eba1                	bnez	a5,802082e6 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80208298:	00451713          	slli	a4,a0,0x4
    8020829c:	0002a797          	auipc	a5,0x2a
    802082a0:	d647b783          	ld	a5,-668(a5) # 80232000 <disk+0x2000>
    802082a4:	97ba                	add	a5,a5,a4
    802082a6:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    802082aa:	00028717          	auipc	a4,0x28
    802082ae:	d5670713          	addi	a4,a4,-682 # 80230000 <disk>
    802082b2:	972a                	add	a4,a4,a0
    802082b4:	6789                	lui	a5,0x2
    802082b6:	97ba                	add	a5,a5,a4
    802082b8:	4705                	li	a4,1
    802082ba:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802082be:	0002a517          	auipc	a0,0x2a
    802082c2:	d5a50513          	addi	a0,a0,-678 # 80232018 <disk+0x2018>
    802082c6:	ffffa097          	auipc	ra,0xffffa
    802082ca:	392080e7          	jalr	914(ra) # 80202658 <wakeup>
}
    802082ce:	60a2                	ld	ra,8(sp)
    802082d0:	6402                	ld	s0,0(sp)
    802082d2:	0141                	addi	sp,sp,16
    802082d4:	8082                	ret
    panic("virtio_disk_intr 1");
    802082d6:	00003517          	auipc	a0,0x3
    802082da:	cca50513          	addi	a0,a0,-822 # 8020afa0 <digits+0xc20>
    802082de:	ffff8097          	auipc	ra,0xffff8
    802082e2:	e66080e7          	jalr	-410(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    802082e6:	00003517          	auipc	a0,0x3
    802082ea:	cd250513          	addi	a0,a0,-814 # 8020afb8 <digits+0xc38>
    802082ee:	ffff8097          	auipc	ra,0xffff8
    802082f2:	e56080e7          	jalr	-426(ra) # 80200144 <panic>

00000000802082f6 <virtio_disk_init>:
{
    802082f6:	1141                	addi	sp,sp,-16
    802082f8:	e406                	sd	ra,8(sp)
    802082fa:	e022                	sd	s0,0(sp)
    802082fc:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802082fe:	00003597          	auipc	a1,0x3
    80208302:	cd258593          	addi	a1,a1,-814 # 8020afd0 <digits+0xc50>
    80208306:	0002a517          	auipc	a0,0x2a
    8020830a:	da250513          	addi	a0,a0,-606 # 802320a8 <disk+0x20a8>
    8020830e:	ffff8097          	auipc	ra,0xffff8
    80208312:	374080e7          	jalr	884(ra) # 80200682 <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80208316:	03f107b7          	lui	a5,0x3f10
    8020831a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020831c:	07b2                	slli	a5,a5,0xc
    8020831e:	4398                	lw	a4,0(a5)
    80208320:	2701                	sext.w	a4,a4
    80208322:	747277b7          	lui	a5,0x74727
    80208326:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    8020832a:	12f71163          	bne	a4,a5,8020844c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020832e:	00003797          	auipc	a5,0x3
    80208332:	d2a7b783          	ld	a5,-726(a5) # 8020b058 <digits+0xcd8>
    80208336:	439c                	lw	a5,0(a5)
    80208338:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020833a:	4705                	li	a4,1
    8020833c:	10e79863          	bne	a5,a4,8020844c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208340:	00003797          	auipc	a5,0x3
    80208344:	d207b783          	ld	a5,-736(a5) # 8020b060 <digits+0xce0>
    80208348:	439c                	lw	a5,0(a5)
    8020834a:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020834c:	4709                	li	a4,2
    8020834e:	0ee79f63          	bne	a5,a4,8020844c <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80208352:	00003797          	auipc	a5,0x3
    80208356:	d167b783          	ld	a5,-746(a5) # 8020b068 <digits+0xce8>
    8020835a:	4398                	lw	a4,0(a5)
    8020835c:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    8020835e:	554d47b7          	lui	a5,0x554d4
    80208362:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    80208366:	0ef71363          	bne	a4,a5,8020844c <virtio_disk_init+0x156>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020836a:	00003797          	auipc	a5,0x3
    8020836e:	d067b783          	ld	a5,-762(a5) # 8020b070 <digits+0xcf0>
    80208372:	4705                	li	a4,1
    80208374:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208376:	470d                	li	a4,3
    80208378:	c398                	sw	a4,0(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8020837a:	00003717          	auipc	a4,0x3
    8020837e:	cfe73703          	ld	a4,-770(a4) # 8020b078 <digits+0xcf8>
    80208382:	4318                	lw	a4,0(a4)
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80208384:	c7ffe6b7          	lui	a3,0xc7ffe
    80208388:	75f68693          	addi	a3,a3,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dcb75f>
    8020838c:	8f75                	and	a4,a4,a3
    8020838e:	00003697          	auipc	a3,0x3
    80208392:	cf26b683          	ld	a3,-782(a3) # 8020b080 <digits+0xd00>
    80208396:	c298                	sw	a4,0(a3)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208398:	472d                	li	a4,11
    8020839a:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020839c:	473d                	li	a4,15
    8020839e:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    802083a0:	00003797          	auipc	a5,0x3
    802083a4:	ce87b783          	ld	a5,-792(a5) # 8020b088 <digits+0xd08>
    802083a8:	6705                	lui	a4,0x1
    802083aa:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802083ac:	00003797          	auipc	a5,0x3
    802083b0:	ce47b783          	ld	a5,-796(a5) # 8020b090 <digits+0xd10>
    802083b4:	0007a023          	sw	zero,0(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802083b8:	00003797          	auipc	a5,0x3
    802083bc:	ce07b783          	ld	a5,-800(a5) # 8020b098 <digits+0xd18>
    802083c0:	439c                	lw	a5,0(a5)
    802083c2:	2781                	sext.w	a5,a5
  if(max == 0)
    802083c4:	cfc1                	beqz	a5,8020845c <virtio_disk_init+0x166>
  if(max < NUM)
    802083c6:	471d                	li	a4,7
    802083c8:	0af77263          	bgeu	a4,a5,8020846c <virtio_disk_init+0x176>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    802083cc:	00003797          	auipc	a5,0x3
    802083d0:	cd47b783          	ld	a5,-812(a5) # 8020b0a0 <digits+0xd20>
    802083d4:	4721                	li	a4,8
    802083d6:	c398                	sw	a4,0(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    802083d8:	6609                	lui	a2,0x2
    802083da:	4581                	li	a1,0
    802083dc:	00028517          	auipc	a0,0x28
    802083e0:	c2450513          	addi	a0,a0,-988 # 80230000 <disk>
    802083e4:	ffff8097          	auipc	ra,0xffff8
    802083e8:	37e080e7          	jalr	894(ra) # 80200762 <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802083ec:	00028717          	auipc	a4,0x28
    802083f0:	c1470713          	addi	a4,a4,-1004 # 80230000 <disk>
    802083f4:	00c75793          	srli	a5,a4,0xc
    802083f8:	2781                	sext.w	a5,a5
    802083fa:	00003697          	auipc	a3,0x3
    802083fe:	cae6b683          	ld	a3,-850(a3) # 8020b0a8 <digits+0xd28>
    80208402:	c29c                	sw	a5,0(a3)
  disk.desc = (struct VRingDesc *) disk.pages;
    80208404:	0002a797          	auipc	a5,0x2a
    80208408:	bfc78793          	addi	a5,a5,-1028 # 80232000 <disk+0x2000>
    8020840c:	e398                	sd	a4,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    8020840e:	00028717          	auipc	a4,0x28
    80208412:	c7270713          	addi	a4,a4,-910 # 80230080 <disk+0x80>
    80208416:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80208418:	00029717          	auipc	a4,0x29
    8020841c:	be870713          	addi	a4,a4,-1048 # 80231000 <disk+0x1000>
    80208420:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    80208422:	4705                	li	a4,1
    80208424:	00e78c23          	sb	a4,24(a5)
    80208428:	00e78ca3          	sb	a4,25(a5)
    8020842c:	00e78d23          	sb	a4,26(a5)
    80208430:	00e78da3          	sb	a4,27(a5)
    80208434:	00e78e23          	sb	a4,28(a5)
    80208438:	00e78ea3          	sb	a4,29(a5)
    8020843c:	00e78f23          	sb	a4,30(a5)
    80208440:	00e78fa3          	sb	a4,31(a5)
}
    80208444:	60a2                	ld	ra,8(sp)
    80208446:	6402                	ld	s0,0(sp)
    80208448:	0141                	addi	sp,sp,16
    8020844a:	8082                	ret
    panic("could not find virtio disk");
    8020844c:	00003517          	auipc	a0,0x3
    80208450:	b9450513          	addi	a0,a0,-1132 # 8020afe0 <digits+0xc60>
    80208454:	ffff8097          	auipc	ra,0xffff8
    80208458:	cf0080e7          	jalr	-784(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    8020845c:	00003517          	auipc	a0,0x3
    80208460:	ba450513          	addi	a0,a0,-1116 # 8020b000 <digits+0xc80>
    80208464:	ffff8097          	auipc	ra,0xffff8
    80208468:	ce0080e7          	jalr	-800(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    8020846c:	00003517          	auipc	a0,0x3
    80208470:	bb450513          	addi	a0,a0,-1100 # 8020b020 <digits+0xca0>
    80208474:	ffff8097          	auipc	ra,0xffff8
    80208478:	cd0080e7          	jalr	-816(ra) # 80200144 <panic>

000000008020847c <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    8020847c:	7175                	addi	sp,sp,-144
    8020847e:	e506                	sd	ra,136(sp)
    80208480:	e122                	sd	s0,128(sp)
    80208482:	fca6                	sd	s1,120(sp)
    80208484:	f8ca                	sd	s2,112(sp)
    80208486:	f4ce                	sd	s3,104(sp)
    80208488:	f0d2                	sd	s4,96(sp)
    8020848a:	ecd6                	sd	s5,88(sp)
    8020848c:	e8da                	sd	s6,80(sp)
    8020848e:	e4de                	sd	s7,72(sp)
    80208490:	e0e2                	sd	s8,64(sp)
    80208492:	fc66                	sd	s9,56(sp)
    80208494:	f86a                	sd	s10,48(sp)
    80208496:	f46e                	sd	s11,40(sp)
    80208498:	0900                	addi	s0,sp,144
    8020849a:	8aaa                	mv	s5,a0
    8020849c:	8cae                	mv	s9,a1
  uint64 sector = b->sectorno;
    8020849e:	00c56d03          	lwu	s10,12(a0)

  acquire(&disk.vdisk_lock);
    802084a2:	0002a517          	auipc	a0,0x2a
    802084a6:	c0650513          	addi	a0,a0,-1018 # 802320a8 <disk+0x20a8>
    802084aa:	ffff8097          	auipc	ra,0xffff8
    802084ae:	21c080e7          	jalr	540(ra) # 802006c6 <acquire>
  for(int i = 0; i < 3; i++){
    802084b2:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    802084b4:	44a1                	li	s1,8
      disk.free[i] = 0;
    802084b6:	00028c17          	auipc	s8,0x28
    802084ba:	b4ac0c13          	addi	s8,s8,-1206 # 80230000 <disk>
    802084be:	6b89                	lui	s7,0x2
  for(int i = 0; i < 3; i++){
    802084c0:	4b0d                	li	s6,3
    802084c2:	a0ad                	j	8020852c <virtio_disk_rw+0xb0>
      disk.free[i] = 0;
    802084c4:	00fc0733          	add	a4,s8,a5
    802084c8:	975e                	add	a4,a4,s7
    802084ca:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    802084ce:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    802084d0:	0207c563          	bltz	a5,802084fa <virtio_disk_rw+0x7e>
  for(int i = 0; i < 3; i++){
    802084d4:	2905                	addiw	s2,s2,1
    802084d6:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    802084d8:	19690e63          	beq	s2,s6,80208674 <virtio_disk_rw+0x1f8>
    idx[i] = alloc_desc();
    802084dc:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    802084de:	0002a717          	auipc	a4,0x2a
    802084e2:	b3a70713          	addi	a4,a4,-1222 # 80232018 <disk+0x2018>
    802084e6:	87ce                	mv	a5,s3
    if(disk.free[i]){
    802084e8:	00074683          	lbu	a3,0(a4)
    802084ec:	fee1                	bnez	a3,802084c4 <virtio_disk_rw+0x48>
  for(int i = 0; i < NUM; i++){
    802084ee:	2785                	addiw	a5,a5,1
    802084f0:	0705                	addi	a4,a4,1
    802084f2:	fe979be3          	bne	a5,s1,802084e8 <virtio_disk_rw+0x6c>
    idx[i] = alloc_desc();
    802084f6:	57fd                	li	a5,-1
    802084f8:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802084fa:	01205d63          	blez	s2,80208514 <virtio_disk_rw+0x98>
    802084fe:	8dce                	mv	s11,s3
        free_desc(idx[j]);
    80208500:	000a2503          	lw	a0,0(s4)
    80208504:	00000097          	auipc	ra,0x0
    80208508:	d72080e7          	jalr	-654(ra) # 80208276 <free_desc>
      for(int j = 0; j < i; j++)
    8020850c:	2d85                	addiw	s11,s11,1
    8020850e:	0a11                	addi	s4,s4,4
    80208510:	ff2d98e3          	bne	s11,s2,80208500 <virtio_disk_rw+0x84>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80208514:	0002a597          	auipc	a1,0x2a
    80208518:	b9458593          	addi	a1,a1,-1132 # 802320a8 <disk+0x20a8>
    8020851c:	0002a517          	auipc	a0,0x2a
    80208520:	afc50513          	addi	a0,a0,-1284 # 80232018 <disk+0x2018>
    80208524:	ffffa097          	auipc	ra,0xffffa
    80208528:	fb8080e7          	jalr	-72(ra) # 802024dc <sleep>
  for(int i = 0; i < 3; i++){
    8020852c:	f8040a13          	addi	s4,s0,-128
{
    80208530:	8652                	mv	a2,s4
  for(int i = 0; i < 3; i++){
    80208532:	894e                	mv	s2,s3
    80208534:	b765                	j	802084dc <virtio_disk_rw+0x60>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80208536:	0002a717          	auipc	a4,0x2a
    8020853a:	aca73703          	ld	a4,-1334(a4) # 80232000 <disk+0x2000>
    8020853e:	973e                	add	a4,a4,a5
    80208540:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80208544:	00028517          	auipc	a0,0x28
    80208548:	abc50513          	addi	a0,a0,-1348 # 80230000 <disk>
    8020854c:	0002a717          	auipc	a4,0x2a
    80208550:	ab470713          	addi	a4,a4,-1356 # 80232000 <disk+0x2000>
    80208554:	6314                	ld	a3,0(a4)
    80208556:	96be                	add	a3,a3,a5
    80208558:	00c6d603          	lhu	a2,12(a3)
    8020855c:	00166613          	ori	a2,a2,1
    80208560:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    80208564:	f8842683          	lw	a3,-120(s0)
    80208568:	6310                	ld	a2,0(a4)
    8020856a:	97b2                	add	a5,a5,a2
    8020856c:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    80208570:	20048613          	addi	a2,s1,512
    80208574:	0612                	slli	a2,a2,0x4
    80208576:	962a                	add	a2,a2,a0
    80208578:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    8020857c:	00469793          	slli	a5,a3,0x4
    80208580:	630c                	ld	a1,0(a4)
    80208582:	95be                	add	a1,a1,a5
    80208584:	6689                	lui	a3,0x2
    80208586:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    8020858a:	96ca                	add	a3,a3,s2
    8020858c:	96aa                	add	a3,a3,a0
    8020858e:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    80208590:	6314                	ld	a3,0(a4)
    80208592:	96be                	add	a3,a3,a5
    80208594:	4585                	li	a1,1
    80208596:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80208598:	6314                	ld	a3,0(a4)
    8020859a:	96be                	add	a3,a3,a5
    8020859c:	4509                	li	a0,2
    8020859e:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    802085a2:	6314                	ld	a3,0(a4)
    802085a4:	97b6                	add	a5,a5,a3
    802085a6:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    802085aa:	00baa223          	sw	a1,4(s5)
  disk.info[idx[0]].b = b;
    802085ae:	03563423          	sd	s5,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    802085b2:	6714                	ld	a3,8(a4)
    802085b4:	0026d783          	lhu	a5,2(a3)
    802085b8:	8b9d                	andi	a5,a5,7
    802085ba:	0789                	addi	a5,a5,2
    802085bc:	0786                	slli	a5,a5,0x1
    802085be:	96be                	add	a3,a3,a5
    802085c0:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    802085c4:	0ff0000f          	fence
  disk.avail[1] = disk.avail[1] + 1;
    802085c8:	6718                	ld	a4,8(a4)
    802085ca:	00275783          	lhu	a5,2(a4)
    802085ce:	2785                	addiw	a5,a5,1
    802085d0:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    802085d4:	00003797          	auipc	a5,0x3
    802085d8:	adc7b783          	ld	a5,-1316(a5) # 8020b0b0 <digits+0xd30>
    802085dc:	0007a023          	sw	zero,0(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    802085e0:	004aa783          	lw	a5,4(s5)
    802085e4:	02b79163          	bne	a5,a1,80208606 <virtio_disk_rw+0x18a>
    sleep(b, &disk.vdisk_lock);
    802085e8:	0002a917          	auipc	s2,0x2a
    802085ec:	ac090913          	addi	s2,s2,-1344 # 802320a8 <disk+0x20a8>
  while(b->disk == 1) {
    802085f0:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802085f2:	85ca                	mv	a1,s2
    802085f4:	8556                	mv	a0,s5
    802085f6:	ffffa097          	auipc	ra,0xffffa
    802085fa:	ee6080e7          	jalr	-282(ra) # 802024dc <sleep>
  while(b->disk == 1) {
    802085fe:	004aa783          	lw	a5,4(s5)
    80208602:	fe9788e3          	beq	a5,s1,802085f2 <virtio_disk_rw+0x176>
  }

  disk.info[idx[0]].b = 0;
    80208606:	f8042483          	lw	s1,-128(s0)
    8020860a:	20048713          	addi	a4,s1,512
    8020860e:	0712                	slli	a4,a4,0x4
    80208610:	00028797          	auipc	a5,0x28
    80208614:	9f078793          	addi	a5,a5,-1552 # 80230000 <disk>
    80208618:	97ba                	add	a5,a5,a4
    8020861a:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    8020861e:	0002a917          	auipc	s2,0x2a
    80208622:	9e290913          	addi	s2,s2,-1566 # 80232000 <disk+0x2000>
    80208626:	a019                	j	8020862c <virtio_disk_rw+0x1b0>
      i = disk.desc[i].next;
    80208628:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    8020862c:	8526                	mv	a0,s1
    8020862e:	00000097          	auipc	ra,0x0
    80208632:	c48080e7          	jalr	-952(ra) # 80208276 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208636:	0492                	slli	s1,s1,0x4
    80208638:	00093783          	ld	a5,0(s2)
    8020863c:	97a6                	add	a5,a5,s1
    8020863e:	00c7d703          	lhu	a4,12(a5)
    80208642:	8b05                	andi	a4,a4,1
    80208644:	f375                	bnez	a4,80208628 <virtio_disk_rw+0x1ac>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80208646:	0002a517          	auipc	a0,0x2a
    8020864a:	a6250513          	addi	a0,a0,-1438 # 802320a8 <disk+0x20a8>
    8020864e:	ffff8097          	auipc	ra,0xffff8
    80208652:	0cc080e7          	jalr	204(ra) # 8020071a <release>
}
    80208656:	60aa                	ld	ra,136(sp)
    80208658:	640a                	ld	s0,128(sp)
    8020865a:	74e6                	ld	s1,120(sp)
    8020865c:	7946                	ld	s2,112(sp)
    8020865e:	79a6                	ld	s3,104(sp)
    80208660:	7a06                	ld	s4,96(sp)
    80208662:	6ae6                	ld	s5,88(sp)
    80208664:	6b46                	ld	s6,80(sp)
    80208666:	6ba6                	ld	s7,72(sp)
    80208668:	6c06                	ld	s8,64(sp)
    8020866a:	7ce2                	ld	s9,56(sp)
    8020866c:	7d42                	ld	s10,48(sp)
    8020866e:	7da2                	ld	s11,40(sp)
    80208670:	6149                	addi	sp,sp,144
    80208672:	8082                	ret
  if(write)
    80208674:	019037b3          	snez	a5,s9
    80208678:	f6f42823          	sw	a5,-144(s0)
  buf0.reserved = 0;
    8020867c:	f6042a23          	sw	zero,-140(s0)
  buf0.sector = sector;
    80208680:	f7a43c23          	sd	s10,-136(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    80208684:	ffff9097          	auipc	ra,0xffff9
    80208688:	54a080e7          	jalr	1354(ra) # 80201bce <myproc>
    8020868c:	f8042483          	lw	s1,-128(s0)
    80208690:	00449913          	slli	s2,s1,0x4
    80208694:	0002a997          	auipc	s3,0x2a
    80208698:	96c98993          	addi	s3,s3,-1684 # 80232000 <disk+0x2000>
    8020869c:	0009ba03          	ld	s4,0(s3)
    802086a0:	9a4a                	add	s4,s4,s2
    802086a2:	f7040593          	addi	a1,s0,-144
    802086a6:	6d28                	ld	a0,88(a0)
    802086a8:	ffff8097          	auipc	ra,0xffff8
    802086ac:	548080e7          	jalr	1352(ra) # 80200bf0 <kwalkaddr>
    802086b0:	00aa3023          	sd	a0,0(s4)
  disk.desc[idx[0]].len = sizeof(buf0);
    802086b4:	0009b783          	ld	a5,0(s3)
    802086b8:	97ca                	add	a5,a5,s2
    802086ba:	4741                	li	a4,16
    802086bc:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    802086be:	0009b783          	ld	a5,0(s3)
    802086c2:	97ca                	add	a5,a5,s2
    802086c4:	4705                	li	a4,1
    802086c6:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    802086ca:	f8442783          	lw	a5,-124(s0)
    802086ce:	0009b703          	ld	a4,0(s3)
    802086d2:	974a                	add	a4,a4,s2
    802086d4:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    802086d8:	0792                	slli	a5,a5,0x4
    802086da:	0009b703          	ld	a4,0(s3)
    802086de:	973e                	add	a4,a4,a5
    802086e0:	058a8693          	addi	a3,s5,88
    802086e4:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    802086e6:	0009b703          	ld	a4,0(s3)
    802086ea:	973e                	add	a4,a4,a5
    802086ec:	20000693          	li	a3,512
    802086f0:	c714                	sw	a3,8(a4)
  if(write)
    802086f2:	e40c92e3          	bnez	s9,80208536 <virtio_disk_rw+0xba>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    802086f6:	0002a717          	auipc	a4,0x2a
    802086fa:	90a73703          	ld	a4,-1782(a4) # 80232000 <disk+0x2000>
    802086fe:	973e                	add	a4,a4,a5
    80208700:	4689                	li	a3,2
    80208702:	00d71623          	sh	a3,12(a4)
    80208706:	bd3d                	j	80208544 <virtio_disk_rw+0xc8>

0000000080208708 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80208708:	1101                	addi	sp,sp,-32
    8020870a:	ec06                	sd	ra,24(sp)
    8020870c:	e822                	sd	s0,16(sp)
    8020870e:	e426                	sd	s1,8(sp)
    80208710:	e04a                	sd	s2,0(sp)
    80208712:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80208714:	0002a517          	auipc	a0,0x2a
    80208718:	99450513          	addi	a0,a0,-1644 # 802320a8 <disk+0x20a8>
    8020871c:	ffff8097          	auipc	ra,0xffff8
    80208720:	faa080e7          	jalr	-86(ra) # 802006c6 <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208724:	0002a717          	auipc	a4,0x2a
    80208728:	8dc70713          	addi	a4,a4,-1828 # 80232000 <disk+0x2000>
    8020872c:	02075783          	lhu	a5,32(a4)
    80208730:	6b18                	ld	a4,16(a4)
    80208732:	00275683          	lhu	a3,2(a4)
    80208736:	8ebd                	xor	a3,a3,a5
    80208738:	8a9d                	andi	a3,a3,7
    8020873a:	cab9                	beqz	a3,80208790 <virtio_disk_intr+0x88>
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    8020873c:	00028917          	auipc	s2,0x28
    80208740:	8c490913          	addi	s2,s2,-1852 # 80230000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208744:	0002a497          	auipc	s1,0x2a
    80208748:	8bc48493          	addi	s1,s1,-1860 # 80232000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    8020874c:	078e                	slli	a5,a5,0x3
    8020874e:	973e                	add	a4,a4,a5
    80208750:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80208752:	20078713          	addi	a4,a5,512
    80208756:	0712                	slli	a4,a4,0x4
    80208758:	974a                	add	a4,a4,s2
    8020875a:	03074703          	lbu	a4,48(a4)
    8020875e:	e335                	bnez	a4,802087c2 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80208760:	20078793          	addi	a5,a5,512
    80208764:	0792                	slli	a5,a5,0x4
    80208766:	97ca                	add	a5,a5,s2
    80208768:	7798                	ld	a4,40(a5)
    8020876a:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    8020876e:	7788                	ld	a0,40(a5)
    80208770:	ffffa097          	auipc	ra,0xffffa
    80208774:	ee8080e7          	jalr	-280(ra) # 80202658 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208778:	0204d783          	lhu	a5,32(s1)
    8020877c:	2785                	addiw	a5,a5,1
    8020877e:	8b9d                	andi	a5,a5,7
    80208780:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208784:	6898                	ld	a4,16(s1)
    80208786:	00275683          	lhu	a3,2(a4)
    8020878a:	8a9d                	andi	a3,a3,7
    8020878c:	fcf690e3          	bne	a3,a5,8020874c <virtio_disk_intr+0x44>
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80208790:	00003797          	auipc	a5,0x3
    80208794:	9287b783          	ld	a5,-1752(a5) # 8020b0b8 <digits+0xd38>
    80208798:	439c                	lw	a5,0(a5)
    8020879a:	8b8d                	andi	a5,a5,3
    8020879c:	00003717          	auipc	a4,0x3
    802087a0:	92473703          	ld	a4,-1756(a4) # 8020b0c0 <digits+0xd40>
    802087a4:	c31c                	sw	a5,0(a4)

  release(&disk.vdisk_lock);
    802087a6:	0002a517          	auipc	a0,0x2a
    802087aa:	90250513          	addi	a0,a0,-1790 # 802320a8 <disk+0x20a8>
    802087ae:	ffff8097          	auipc	ra,0xffff8
    802087b2:	f6c080e7          	jalr	-148(ra) # 8020071a <release>
}
    802087b6:	60e2                	ld	ra,24(sp)
    802087b8:	6442                	ld	s0,16(sp)
    802087ba:	64a2                	ld	s1,8(sp)
    802087bc:	6902                	ld	s2,0(sp)
    802087be:	6105                	addi	sp,sp,32
    802087c0:	8082                	ret
      panic("virtio_disk_intr status");
    802087c2:	00003517          	auipc	a0,0x3
    802087c6:	87e50513          	addi	a0,a0,-1922 # 8020b040 <digits+0xcc0>
    802087ca:	ffff8097          	auipc	ra,0xffff8
    802087ce:	97a080e7          	jalr	-1670(ra) # 80200144 <panic>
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
