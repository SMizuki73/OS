
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000e117          	auipc	sp,0xe
    8020000a:	dba13103          	ld	sp,-582(sp) # 8020ddc0 <_GLOBAL_OFFSET_TABLE_+0x58>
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
    8020009a:	270080e7          	jalr	624(ra) # 80208306 <consputc>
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
    802000d0:	23a080e7          	jalr	570(ra) # 80208306 <consputc>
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
    80200184:	00016717          	auipc	a4,0x16
    80200188:	e6f72e23          	sw	a5,-388(a4) # 80216000 <panicked>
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
    802001c0:	00016d97          	auipc	s11,0x16
    802001c4:	e60dad83          	lw	s11,-416(s11) # 80216020 <pr+0x18>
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
    802001fe:	00016517          	auipc	a0,0x16
    80200202:	e0a50513          	addi	a0,a0,-502 # 80216008 <pr>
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
    80200224:	0e6080e7          	jalr	230(ra) # 80208306 <consputc>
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
    802002b6:	054080e7          	jalr	84(ra) # 80208306 <consputc>
  consputc('x');
    802002ba:	07800513          	li	a0,120
    802002be:	00008097          	auipc	ra,0x8
    802002c2:	048080e7          	jalr	72(ra) # 80208306 <consputc>
    802002c6:	84ea                	mv	s1,s10
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002c8:	03c95793          	srli	a5,s2,0x3c
    802002cc:	97da                	add	a5,a5,s6
    802002ce:	0007c503          	lbu	a0,0(a5)
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	034080e7          	jalr	52(ra) # 80208306 <consputc>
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
    802002fc:	00e080e7          	jalr	14(ra) # 80208306 <consputc>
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
    8020031e:	fec080e7          	jalr	-20(ra) # 80208306 <consputc>
      break;
    80200322:	b719                	j	80200228 <printf+0x9a>
      consputc('%');
    80200324:	8556                	mv	a0,s5
    80200326:	00008097          	auipc	ra,0x8
    8020032a:	fe0080e7          	jalr	-32(ra) # 80208306 <consputc>
      consputc(c);
    8020032e:	8526                	mv	a0,s1
    80200330:	00008097          	auipc	ra,0x8
    80200334:	fd6080e7          	jalr	-42(ra) # 80208306 <consputc>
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
    8020035c:	00016517          	auipc	a0,0x16
    80200360:	cac50513          	addi	a0,a0,-852 # 80216008 <pr>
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
    8020037e:	00016517          	auipc	a0,0x16
    80200382:	c8a50513          	addi	a0,a0,-886 # 80216008 <pr>
    80200386:	00000097          	auipc	ra,0x0
    8020038a:	2fc080e7          	jalr	764(ra) # 80200682 <initlock>
  pr.locking = 1;   // changed, used to be 1
    8020038e:	4785                	li	a5,1
    80200390:	00016717          	auipc	a4,0x16
    80200394:	c8f72823          	sw	a5,-880(a4) # 80216020 <pr+0x18>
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
    80200454:	0000e797          	auipc	a5,0xe
    80200458:	9447b783          	ld	a5,-1724(a5) # 8020dd98 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80200476:	00016917          	auipc	s2,0x16
    8020047a:	bb290913          	addi	s2,s2,-1102 # 80216028 <kmem>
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
    80200518:	00016497          	auipc	s1,0x16
    8020051c:	b1048493          	addi	s1,s1,-1264 # 80216028 <kmem>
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
    80200544:	85853503          	ld	a0,-1960(a0) # 8020dd98 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80200564:	00016497          	auipc	s1,0x16
    80200568:	ac448493          	addi	s1,s1,-1340 # 80216028 <kmem>
    8020056c:	8526                	mv	a0,s1
    8020056e:	00000097          	auipc	ra,0x0
    80200572:	158080e7          	jalr	344(ra) # 802006c6 <acquire>
  r = kmem.freelist;
    80200576:	6c84                	ld	s1,24(s1)
  if(r) {
    80200578:	c89d                	beqz	s1,802005ae <kalloc+0x54>
    kmem.freelist = r->next;
    8020057a:	609c                	ld	a5,0(s1)
    8020057c:	00016517          	auipc	a0,0x16
    80200580:	aac50513          	addi	a0,a0,-1364 # 80216028 <kmem>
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
    802005ae:	00016517          	auipc	a0,0x16
    802005b2:	a7a50513          	addi	a0,a0,-1414 # 80216028 <kmem>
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
    802005c6:	00016517          	auipc	a0,0x16
    802005ca:	a8253503          	ld	a0,-1406(a0) # 80216048 <kmem+0x20>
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
    802009f2:	00015717          	auipc	a4,0x15
    802009f6:	65e70713          	addi	a4,a4,1630 # 80216050 <started>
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
    80200a1a:	6ae080e7          	jalr	1710(ra) # 802080c4 <plicinithart>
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
    80200a3a:	aa0080e7          	jalr	-1376(ra) # 802084d6 <consoleinit>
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
    80200a6a:	b18080e7          	jalr	-1256(ra) # 8020657e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a6e:	00002097          	auipc	ra,0x2
    80200a72:	fb4080e7          	jalr	-76(ra) # 80202a22 <trapinithart>
    procinit();
    80200a76:	00001097          	auipc	ra,0x1
    80200a7a:	0b6080e7          	jalr	182(ra) # 80201b2c <procinit>
    plicinit();
    80200a7e:	00007097          	auipc	ra,0x7
    80200a82:	62e080e7          	jalr	1582(ra) # 802080ac <plicinit>
    plicinithart();
    80200a86:	00007097          	auipc	ra,0x7
    80200a8a:	63e080e7          	jalr	1598(ra) # 802080c4 <plicinithart>
    disk_init();
    80200a8e:	00006097          	auipc	ra,0x6
    80200a92:	b8c080e7          	jalr	-1140(ra) # 8020661a <disk_init>
    binit();         // buffer cache
    80200a96:	00003097          	auipc	ra,0x3
    80200a9a:	172080e7          	jalr	370(ra) # 80203c08 <binit>
    fileinit();      // file table
    80200a9e:	00003097          	auipc	ra,0x3
    80200aa2:	576080e7          	jalr	1398(ra) # 80204014 <fileinit>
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
    80200ada:	00015717          	auipc	a4,0x15
    80200ade:	56f72b23          	sw	a5,1398(a4) # 80216050 <started>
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
    80200aea:	00015797          	auipc	a5,0x15
    80200aee:	56e7b783          	ld	a5,1390(a5) # 80216058 <kernel_pagetable>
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
    80200c50:	00015517          	auipc	a0,0x15
    80200c54:	40853503          	ld	a0,1032(a0) # 80216058 <kernel_pagetable>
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
    80200d04:	00015517          	auipc	a0,0x15
    80200d08:	35453503          	ld	a0,852(a0) # 80216058 <kernel_pagetable>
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
    80200d40:	00015717          	auipc	a4,0x15
    80200d44:	30a73c23          	sd	a0,792(a4) # 80216058 <kernel_pagetable>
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
    80200dc4:	0000d497          	auipc	s1,0xd
    80200dc8:	fcc4b483          	ld	s1,-52(s1) # 8020dd90 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200e00:	0000d597          	auipc	a1,0xd
    80200e04:	f705b583          	ld	a1,-144(a1) # 8020dd70 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    802016e6:	00015597          	auipc	a1,0x15
    802016ea:	9725b583          	ld	a1,-1678(a1) # 80216058 <kernel_pagetable>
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
    802018d0:	f02080e7          	jalr	-254(ra) # 802077ce <elock>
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
    802018fa:	6cc080e7          	jalr	1740(ra) # 80206fc2 <ewrite>
    eunlock(v->vm_file->ep);
    802018fe:	709c                	ld	a5,32(s1)
    80201900:	6f88                	ld	a0,24(a5)
    80201902:	00006097          	auipc	ra,0x6
    80201906:	f02080e7          	jalr	-254(ra) # 80207804 <eunlock>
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
    80201968:	00002097          	auipc	ra,0x2
    8020196c:	7c0080e7          	jalr	1984(ra) # 80204128 <fileclose>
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
    80201b42:	00014517          	auipc	a0,0x14
    80201b46:	51e50513          	addi	a0,a0,1310 # 80216060 <pid_lock>
    80201b4a:	fffff097          	auipc	ra,0xfffff
    80201b4e:	b38080e7          	jalr	-1224(ra) # 80200682 <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b52:	00014497          	auipc	s1,0x14
    80201b56:	62e48493          	addi	s1,s1,1582 # 80216180 <proc>
      initlock(&p->lock, "proc");
    80201b5a:	00009997          	auipc	s3,0x9
    80201b5e:	ace98993          	addi	s3,s3,-1330 # 8020a628 <digits+0x2a8>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b62:	0002c917          	auipc	s2,0x2c
    80201b66:	86e90913          	addi	s2,s2,-1938 # 8022d3d0 <bcache>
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
    80201b84:	00014517          	auipc	a0,0x14
    80201b88:	4f450513          	addi	a0,a0,1268 # 80216078 <cpus>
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
    80201bbe:	00014517          	auipc	a0,0x14
    80201bc2:	4ba50513          	addi	a0,a0,1210 # 80216078 <cpus>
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
    80201be6:	00014717          	auipc	a4,0x14
    80201bea:	47a70713          	addi	a4,a4,1146 # 80216060 <pid_lock>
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
    80201c20:	00009797          	auipc	a5,0x9
    80201c24:	3e07a783          	lw	a5,992(a5) # 8020b000 <first.1>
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
    80201c3c:	00009797          	auipc	a5,0x9
    80201c40:	3c07a223          	sw	zero,964(a5) # 8020b000 <first.1>
    fat32_init();
    80201c44:	00005097          	auipc	ra,0x5
    80201c48:	0c0080e7          	jalr	192(ra) # 80206d04 <fat32_init>
    myproc()->cwd = ename("/");
    80201c4c:	00000097          	auipc	ra,0x0
    80201c50:	f82080e7          	jalr	-126(ra) # 80201bce <myproc>
    80201c54:	84aa                	mv	s1,a0
    80201c56:	00009517          	auipc	a0,0x9
    80201c5a:	9da50513          	addi	a0,a0,-1574 # 8020a630 <digits+0x2b0>
    80201c5e:	00006097          	auipc	ra,0x6
    80201c62:	414080e7          	jalr	1044(ra) # 80208072 <ename>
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
    80201c78:	00014917          	auipc	s2,0x14
    80201c7c:	3e890913          	addi	s2,s2,1000 # 80216060 <pid_lock>
    80201c80:	854a                	mv	a0,s2
    80201c82:	fffff097          	auipc	ra,0xfffff
    80201c86:	a44080e7          	jalr	-1468(ra) # 802006c6 <acquire>
  pid = nextpid;
    80201c8a:	00009797          	auipc	a5,0x9
    80201c8e:	37678793          	addi	a5,a5,886 # 8020b000 <first.1>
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
    80201cce:	0000c697          	auipc	a3,0xc
    80201cd2:	0a26b683          	ld	a3,162(a3) # 8020dd70 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201e18:	00014497          	auipc	s1,0x14
    80201e1c:	36848493          	addi	s1,s1,872 # 80216180 <proc>
    80201e20:	0002b997          	auipc	s3,0x2b
    80201e24:	5b098993          	addi	s3,s3,1456 # 8022d3d0 <bcache>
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
    80201f0a:	00014797          	auipc	a5,0x14
    80201f0e:	26a7b723          	sd	a0,622(a5) # 80216178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201f12:	6905                	lui	s2,0x1
    80201f14:	ce090693          	addi	a3,s2,-800 # ce0 <_entry-0x801ff320>
    80201f18:	00009617          	auipc	a2,0x9
    80201f1c:	0f060613          	addi	a2,a2,240 # 8020b008 <initcode>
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
    802020a4:	036080e7          	jalr	54(ra) # 802040d6 <filedup>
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
    802020c2:	4b2080e7          	jalr	1202(ra) # 80207570 <edup>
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
    80202126:	fb4080e7          	jalr	-76(ra) # 802040d6 <filedup>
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
    80202182:	00014497          	auipc	s1,0x14
    80202186:	ffe48493          	addi	s1,s1,-2 # 80216180 <proc>
      pp->parent = initproc;
    8020218a:	00014a17          	auipc	s4,0x14
    8020218e:	ed6a0a13          	addi	s4,s4,-298 # 80216060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80202192:	0002b997          	auipc	s3,0x2b
    80202196:	23e98993          	addi	s3,s3,574 # 8022d3d0 <bcache>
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
    802021f6:	00014717          	auipc	a4,0x14
    802021fa:	e6a70713          	addi	a4,a4,-406 # 80216060 <pid_lock>
    802021fe:	975a                	add	a4,a4,s6
    80202200:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    80202204:	00014717          	auipc	a4,0x14
    80202208:	e7c70713          	addi	a4,a4,-388 # 80216080 <cpus+0x8>
    8020220c:	9b3a                	add	s6,s6,a4
        c->proc = p;
    8020220e:	079e                	slli	a5,a5,0x7
    80202210:	00014a97          	auipc	s5,0x14
    80202214:	e50a8a93          	addi	s5,s5,-432 # 80216060 <pid_lock>
    80202218:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    8020221a:	5a7d                	li	s4,-1
    8020221c:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    8020221e:	0000cb97          	auipc	s7,0xc
    80202222:	b9abbb83          	ld	s7,-1126(s7) # 8020ddb8 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    802022ac:	00014497          	auipc	s1,0x14
    802022b0:	ed448493          	addi	s1,s1,-300 # 80216180 <proc>
      if(p->state == RUNNABLE){
    802022b4:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++){
    802022b6:	0002b917          	auipc	s2,0x2b
    802022ba:	11a90913          	addi	s2,s2,282 # 8022d3d0 <bcache>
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
    802022e8:	00014717          	auipc	a4,0x14
    802022ec:	d7870713          	addi	a4,a4,-648 # 80216060 <pid_lock>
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
    8020230e:	00014917          	auipc	s2,0x14
    80202312:	d5290913          	addi	s2,s2,-686 # 80216060 <pid_lock>
    80202316:	2781                	sext.w	a5,a5
    80202318:	079e                	slli	a5,a5,0x7
    8020231a:	97ca                	add	a5,a5,s2
    8020231c:	0947a983          	lw	s3,148(a5)
    80202320:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80202322:	2781                	sext.w	a5,a5
    80202324:	079e                	slli	a5,a5,0x7
    80202326:	00014597          	auipc	a1,0x14
    8020232a:	d5a58593          	addi	a1,a1,-678 # 80216080 <cpus+0x8>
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
    802023b2:	00014797          	auipc	a5,0x14
    802023b6:	dc67b783          	ld	a5,-570(a5) # 80216178 <initproc>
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
    802023da:	d52080e7          	jalr	-686(ra) # 80204128 <fileclose>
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
    802023f6:	460080e7          	jalr	1120(ra) # 80207852 <eput>
  p->cwd = 0;
    802023fa:	4409b423          	sd	zero,1096(s3)
  vma_free(p);
    802023fe:	854e                	mv	a0,s3
    80202400:	fffff097          	auipc	ra,0xfffff
    80202404:	50e080e7          	jalr	1294(ra) # 8020190e <vma_free>
  acquire(&initproc->lock);
    80202408:	00014497          	auipc	s1,0x14
    8020240c:	c5848493          	addi	s1,s1,-936 # 80216060 <pid_lock>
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
    8020258a:	0002b997          	auipc	s3,0x2b
    8020258e:	e4698993          	addi	s3,s3,-442 # 8022d3d0 <bcache>
    havekids = 0;
    80202592:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    80202594:	00014497          	auipc	s1,0x14
    80202598:	bec48493          	addi	s1,s1,-1044 # 80216180 <proc>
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
    8020266c:	00014497          	auipc	s1,0x14
    80202670:	b1448493          	addi	s1,s1,-1260 # 80216180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    80202674:	4985                	li	s3,1
      p->state = RUNNABLE;
    80202676:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    80202678:	0002b917          	auipc	s2,0x2b
    8020267c:	d5890913          	addi	s2,s2,-680 # 8022d3d0 <bcache>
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
    802026d2:	00014497          	auipc	s1,0x14
    802026d6:	aae48493          	addi	s1,s1,-1362 # 80216180 <proc>
    802026da:	0002b997          	auipc	s3,0x2b
    802026de:	cf698993          	addi	s3,s3,-778 # 8022d3d0 <bcache>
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
    802027c2:	00014497          	auipc	s1,0x14
    802027c6:	e0e48493          	addi	s1,s1,-498 # 802165d0 <proc+0x450>
    802027ca:	0002b917          	auipc	s2,0x2b
    802027ce:	05690913          	addi	s2,s2,86 # 8022d820 <bcache+0x450>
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
    802027ec:	00009b97          	auipc	s7,0x9
    802027f0:	4fcb8b93          	addi	s7,s7,1276 # 8020bce8 <states.0>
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
    80202856:	00014797          	auipc	a5,0x14
    8020285a:	92a78793          	addi	a5,a5,-1750 # 80216180 <proc>
  int num = 0;
    8020285e:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    80202860:	0002b697          	auipc	a3,0x2b
    80202864:	b7068693          	addi	a3,a3,-1168 # 8022d3d0 <bcache>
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
    802028ba:	0002b997          	auipc	s3,0x2b
    802028be:	b1698993          	addi	s3,s3,-1258 # 8022d3d0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    802028c2:	001bfb93          	andi	s7,s7,1
    havekids = 0;
    802028c6:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802028c8:	00014497          	auipc	s1,0x14
    802028cc:	8b848493          	addi	s1,s1,-1864 # 80216180 <proc>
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
    80202a2a:	0000b797          	auipc	a5,0xb
    80202a2e:	35e7b783          	ld	a5,862(a5) # 8020dd88 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80202a52:	b58080e7          	jalr	-1192(ra) # 802065a6 <set_next_timeout>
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
    80202a78:	0000b697          	auipc	a3,0xb
    80202a7c:	2f86b683          	ld	a3,760(a3) # 8020dd70 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202a80:	0000b717          	auipc	a4,0xb
    80202a84:	32873703          	ld	a4,808(a4) # 8020dda8 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80202ad8:	0000b717          	auipc	a4,0xb
    80202adc:	2a873703          	ld	a4,680(a4) # 8020dd80 <_GLOBAL_OFFSET_TABLE_+0x18>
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
    80202b32:	5d8080e7          	jalr	1496(ra) # 80208106 <plic_claim>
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
    80202b78:	5bc080e7          	jalr	1468(ra) # 80208130 <plic_complete>
		return 1;
    80202b7c:	4505                	li	a0,1
    80202b7e:	bf71                	j	80202b1a <devintr+0x1e>
				consoleintr(c);
    80202b80:	00005097          	auipc	ra,0x5
    80202b84:	7c4080e7          	jalr	1988(ra) # 80208344 <consoleintr>
    80202b88:	b7ed                	j	80202b72 <devintr+0x76>
			disk_intr();
    80202b8a:	00004097          	auipc	ra,0x4
    80202b8e:	adc080e7          	jalr	-1316(ra) # 80206666 <disk_intr>
    80202b92:	b7c5                	j	80202b72 <devintr+0x76>
		timer_tick();
    80202b94:	00004097          	auipc	ra,0x4
    80202b98:	a38080e7          	jalr	-1480(ra) # 802065cc <timer_tick>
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
    80202bbe:	0000b797          	auipc	a5,0xb
    80202bc2:	1ca7b783          	ld	a5,458(a5) # 8020dd88 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80202c04:	570080e7          	jalr	1392(ra) # 80203170 <syscall>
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
    80202d18:	aba080e7          	jalr	-1350(ra) # 802077ce <elock>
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
    80202d5c:	172080e7          	jalr	370(ra) # 80206eca <eread>
              eunlock(v->vm_file->ep);
    80202d60:	488b3783          	ld	a5,1160(s6)
    80202d64:	6f88                	ld	a0,24(a5)
    80202d66:	00005097          	auipc	ra,0x5
    80202d6a:	a9e080e7          	jalr	-1378(ra) # 80207804 <eunlock>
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
    80202f7e:	1141                	addi	sp,sp,-16
    80202f80:	e422                	sd	s0,8(sp)
    80202f82:	0800                	addi	s0,sp,16
  printf("sp: %p\t", tf->sp);
  printf("gp: %p\t", tf->gp);
  printf("tp: %p\t", tf->tp);
  printf("epc: %p\n", tf->epc);
#endif
}
    80202f84:	6422                	ld	s0,8(sp)
    80202f86:	0141                	addi	sp,sp,16
    80202f88:	8082                	ret

0000000080202f8a <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80202f8a:	1101                	addi	sp,sp,-32
    80202f8c:	ec06                	sd	ra,24(sp)
    80202f8e:	e822                	sd	s0,16(sp)
    80202f90:	e426                	sd	s1,8(sp)
    80202f92:	1000                	addi	s0,sp,32
    80202f94:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202f96:	fffff097          	auipc	ra,0xfffff
    80202f9a:	c38080e7          	jalr	-968(ra) # 80201bce <myproc>
  switch (n) {
    80202f9e:	4795                	li	a5,5
    80202fa0:	0497e163          	bltu	a5,s1,80202fe2 <argraw+0x58>
    80202fa4:	048a                	slli	s1,s1,0x2
    80202fa6:	00008717          	auipc	a4,0x8
    80202faa:	b2270713          	addi	a4,a4,-1246 # 8020aac8 <digits+0x748>
    80202fae:	94ba                	add	s1,s1,a4
    80202fb0:	409c                	lw	a5,0(s1)
    80202fb2:	97ba                	add	a5,a5,a4
    80202fb4:	8782                	jr	a5
  case 0: return p->trapframe->a0;
    80202fb6:	713c                	ld	a5,96(a0)
    80202fb8:	7ba8                	ld	a0,112(a5)
  case 4: return p->trapframe->a4;
  case 5: return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80202fba:	60e2                	ld	ra,24(sp)
    80202fbc:	6442                	ld	s0,16(sp)
    80202fbe:	64a2                	ld	s1,8(sp)
    80202fc0:	6105                	addi	sp,sp,32
    80202fc2:	8082                	ret
  case 1: return p->trapframe->a1;
    80202fc4:	713c                	ld	a5,96(a0)
    80202fc6:	7fa8                	ld	a0,120(a5)
    80202fc8:	bfcd                	j	80202fba <argraw+0x30>
  case 2: return p->trapframe->a2;
    80202fca:	713c                	ld	a5,96(a0)
    80202fcc:	63c8                	ld	a0,128(a5)
    80202fce:	b7f5                	j	80202fba <argraw+0x30>
  case 3: return p->trapframe->a3;
    80202fd0:	713c                	ld	a5,96(a0)
    80202fd2:	67c8                	ld	a0,136(a5)
    80202fd4:	b7dd                	j	80202fba <argraw+0x30>
  case 4: return p->trapframe->a4;
    80202fd6:	713c                	ld	a5,96(a0)
    80202fd8:	6bc8                	ld	a0,144(a5)
    80202fda:	b7c5                	j	80202fba <argraw+0x30>
  case 5: return p->trapframe->a5;
    80202fdc:	713c                	ld	a5,96(a0)
    80202fde:	6fc8                	ld	a0,152(a5)
    80202fe0:	bfe9                	j	80202fba <argraw+0x30>
  panic("argraw");
    80202fe2:	00008517          	auipc	a0,0x8
    80202fe6:	8ce50513          	addi	a0,a0,-1842 # 8020a8b0 <digits+0x530>
    80202fea:	ffffd097          	auipc	ra,0xffffd
    80202fee:	15a080e7          	jalr	346(ra) # 80200144 <panic>

0000000080202ff2 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80202ff2:	7179                	addi	sp,sp,-48
    80202ff4:	f406                	sd	ra,40(sp)
    80202ff6:	f022                	sd	s0,32(sp)
    80202ff8:	ec26                	sd	s1,24(sp)
    80202ffa:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    80202ffc:	4501                	li	a0,0
    80202ffe:	00000097          	auipc	ra,0x0
    80203002:	f8c080e7          	jalr	-116(ra) # 80202f8a <argraw>
    80203006:	84aa                	mv	s1,a0
  uint64 addr;
  if (argaddr(0, &addr) < 0) return -1;
  struct sysinfo info;
  info.freemem = freemem_amount();
    80203008:	ffffd097          	auipc	ra,0xffffd
    8020300c:	5b8080e7          	jalr	1464(ra) # 802005c0 <freemem_amount>
    80203010:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80203014:	00000097          	auipc	ra,0x0
    80203018:	83c080e7          	jalr	-1988(ra) # 80202850 <procnum>
    8020301c:	fca43c23          	sd	a0,-40(s0)
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) return -1;
    80203020:	4641                	li	a2,16
    80203022:	fd040593          	addi	a1,s0,-48
    80203026:	8526                	mv	a0,s1
    80203028:	ffffe097          	auipc	ra,0xffffe
    8020302c:	360080e7          	jalr	864(ra) # 80201388 <copyout2>
  return 0;
    80203030:	957d                	srai	a0,a0,0x3f
    80203032:	70a2                	ld	ra,40(sp)
    80203034:	7402                	ld	s0,32(sp)
    80203036:	64e2                	ld	s1,24(sp)
    80203038:	6145                	addi	sp,sp,48
    8020303a:	8082                	ret

000000008020303c <fetchaddr>:
{
    8020303c:	1101                	addi	sp,sp,-32
    8020303e:	ec06                	sd	ra,24(sp)
    80203040:	e822                	sd	s0,16(sp)
    80203042:	e426                	sd	s1,8(sp)
    80203044:	e04a                	sd	s2,0(sp)
    80203046:	1000                	addi	s0,sp,32
    80203048:	84aa                	mv	s1,a0
    8020304a:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020304c:	fffff097          	auipc	ra,0xfffff
    80203050:	b82080e7          	jalr	-1150(ra) # 80201bce <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80203054:	653c                	ld	a5,72(a0)
    80203056:	02f4f763          	bgeu	s1,a5,80203084 <fetchaddr+0x48>
    8020305a:	00848713          	addi	a4,s1,8
    8020305e:	02e7e563          	bltu	a5,a4,80203088 <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80203062:	4621                	li	a2,8
    80203064:	85a6                	mv	a1,s1
    80203066:	854a                	mv	a0,s2
    80203068:	ffffe097          	auipc	ra,0xffffe
    8020306c:	3ec080e7          	jalr	1004(ra) # 80201454 <copyin2>
    80203070:	00a03533          	snez	a0,a0
    80203074:	40a00533          	neg	a0,a0
}
    80203078:	60e2                	ld	ra,24(sp)
    8020307a:	6442                	ld	s0,16(sp)
    8020307c:	64a2                	ld	s1,8(sp)
    8020307e:	6902                	ld	s2,0(sp)
    80203080:	6105                	addi	sp,sp,32
    80203082:	8082                	ret
    return -1;
    80203084:	557d                	li	a0,-1
    80203086:	bfcd                	j	80203078 <fetchaddr+0x3c>
    80203088:	557d                	li	a0,-1
    8020308a:	b7fd                	j	80203078 <fetchaddr+0x3c>

000000008020308c <fetchstr>:
{
    8020308c:	1101                	addi	sp,sp,-32
    8020308e:	ec06                	sd	ra,24(sp)
    80203090:	e822                	sd	s0,16(sp)
    80203092:	e426                	sd	s1,8(sp)
    80203094:	1000                	addi	s0,sp,32
    80203096:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80203098:	85aa                	mv	a1,a0
    8020309a:	8526                	mv	a0,s1
    8020309c:	ffffe097          	auipc	ra,0xffffe
    802030a0:	4ba080e7          	jalr	1210(ra) # 80201556 <copyinstr2>
  if(err < 0)
    802030a4:	00054763          	bltz	a0,802030b2 <fetchstr+0x26>
  return strlen(buf);
    802030a8:	8526                	mv	a0,s1
    802030aa:	ffffe097          	auipc	ra,0xffffe
    802030ae:	83c080e7          	jalr	-1988(ra) # 802008e6 <strlen>
}
    802030b2:	60e2                	ld	ra,24(sp)
    802030b4:	6442                	ld	s0,16(sp)
    802030b6:	64a2                	ld	s1,8(sp)
    802030b8:	6105                	addi	sp,sp,32
    802030ba:	8082                	ret

00000000802030bc <argint>:
{
    802030bc:	1101                	addi	sp,sp,-32
    802030be:	ec06                	sd	ra,24(sp)
    802030c0:	e822                	sd	s0,16(sp)
    802030c2:	e426                	sd	s1,8(sp)
    802030c4:	1000                	addi	s0,sp,32
    802030c6:	84ae                	mv	s1,a1
  *ip = argraw(n);
    802030c8:	00000097          	auipc	ra,0x0
    802030cc:	ec2080e7          	jalr	-318(ra) # 80202f8a <argraw>
    802030d0:	c088                	sw	a0,0(s1)
}
    802030d2:	4501                	li	a0,0
    802030d4:	60e2                	ld	ra,24(sp)
    802030d6:	6442                	ld	s0,16(sp)
    802030d8:	64a2                	ld	s1,8(sp)
    802030da:	6105                	addi	sp,sp,32
    802030dc:	8082                	ret

00000000802030de <sys_test_proc>:
sys_test_proc(void) {
    802030de:	1101                	addi	sp,sp,-32
    802030e0:	ec06                	sd	ra,24(sp)
    802030e2:	e822                	sd	s0,16(sp)
    802030e4:	1000                	addi	s0,sp,32
    argint(0, &n);
    802030e6:	fec40593          	addi	a1,s0,-20
    802030ea:	4501                	li	a0,0
    802030ec:	00000097          	auipc	ra,0x0
    802030f0:	fd0080e7          	jalr	-48(ra) # 802030bc <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    802030f4:	fffff097          	auipc	ra,0xfffff
    802030f8:	ada080e7          	jalr	-1318(ra) # 80201bce <myproc>
    802030fc:	8612                	mv	a2,tp
    802030fe:	fec42683          	lw	a3,-20(s0)
    80203102:	5d0c                	lw	a1,56(a0)
    80203104:	00007517          	auipc	a0,0x7
    80203108:	7b450513          	addi	a0,a0,1972 # 8020a8b8 <digits+0x538>
    8020310c:	ffffd097          	auipc	ra,0xffffd
    80203110:	082080e7          	jalr	130(ra) # 8020018e <printf>
}
    80203114:	4501                	li	a0,0
    80203116:	60e2                	ld	ra,24(sp)
    80203118:	6442                	ld	s0,16(sp)
    8020311a:	6105                	addi	sp,sp,32
    8020311c:	8082                	ret

000000008020311e <argaddr>:
{
    8020311e:	1101                	addi	sp,sp,-32
    80203120:	ec06                	sd	ra,24(sp)
    80203122:	e822                	sd	s0,16(sp)
    80203124:	e426                	sd	s1,8(sp)
    80203126:	1000                	addi	s0,sp,32
    80203128:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8020312a:	00000097          	auipc	ra,0x0
    8020312e:	e60080e7          	jalr	-416(ra) # 80202f8a <argraw>
    80203132:	e088                	sd	a0,0(s1)
}
    80203134:	4501                	li	a0,0
    80203136:	60e2                	ld	ra,24(sp)
    80203138:	6442                	ld	s0,16(sp)
    8020313a:	64a2                	ld	s1,8(sp)
    8020313c:	6105                	addi	sp,sp,32
    8020313e:	8082                	ret

0000000080203140 <argstr>:
{
    80203140:	1101                	addi	sp,sp,-32
    80203142:	ec06                	sd	ra,24(sp)
    80203144:	e822                	sd	s0,16(sp)
    80203146:	e426                	sd	s1,8(sp)
    80203148:	e04a                	sd	s2,0(sp)
    8020314a:	1000                	addi	s0,sp,32
    8020314c:	84ae                	mv	s1,a1
    8020314e:	8932                	mv	s2,a2
  *ip = argraw(n);
    80203150:	00000097          	auipc	ra,0x0
    80203154:	e3a080e7          	jalr	-454(ra) # 80202f8a <argraw>
  return fetchstr(addr, buf, max);
    80203158:	864a                	mv	a2,s2
    8020315a:	85a6                	mv	a1,s1
    8020315c:	00000097          	auipc	ra,0x0
    80203160:	f30080e7          	jalr	-208(ra) # 8020308c <fetchstr>
}
    80203164:	60e2                	ld	ra,24(sp)
    80203166:	6442                	ld	s0,16(sp)
    80203168:	64a2                	ld	s1,8(sp)
    8020316a:	6902                	ld	s2,0(sp)
    8020316c:	6105                	addi	sp,sp,32
    8020316e:	8082                	ret

0000000080203170 <syscall>:
{
    80203170:	7179                	addi	sp,sp,-48
    80203172:	f406                	sd	ra,40(sp)
    80203174:	f022                	sd	s0,32(sp)
    80203176:	ec26                	sd	s1,24(sp)
    80203178:	e84a                	sd	s2,16(sp)
    8020317a:	e44e                	sd	s3,8(sp)
    8020317c:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020317e:	fffff097          	auipc	ra,0xfffff
    80203182:	a50080e7          	jalr	-1456(ra) # 80201bce <myproc>
    80203186:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    80203188:	06053903          	ld	s2,96(a0)
    8020318c:	0a893783          	ld	a5,168(s2)
    80203190:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80203194:	37fd                	addiw	a5,a5,-1
    80203196:	20200713          	li	a4,514
    8020319a:	04f76a63          	bltu	a4,a5,802031ee <syscall+0x7e>
    8020319e:	00399713          	slli	a4,s3,0x3
    802031a2:	00009797          	auipc	a5,0x9
    802031a6:	b6e78793          	addi	a5,a5,-1170 # 8020bd10 <syscalls>
    802031aa:	97ba                	add	a5,a5,a4
    802031ac:	639c                	ld	a5,0(a5)
    802031ae:	c3a1                	beqz	a5,802031ee <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    802031b0:	9782                	jalr	a5
    802031b2:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    802031b6:	47fd                	li	a5,31
    802031b8:	0537ca63          	blt	a5,s3,8020320c <syscall+0x9c>
    802031bc:	4604a783          	lw	a5,1120(s1)
    802031c0:	4137d7bb          	sraw	a5,a5,s3
    802031c4:	8b85                	andi	a5,a5,1
    802031c6:	c3b9                	beqz	a5,8020320c <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    802031c8:	70b8                	ld	a4,96(s1)
    802031ca:	098e                	slli	s3,s3,0x3
    802031cc:	0000a797          	auipc	a5,0xa
    802031d0:	b6478793          	addi	a5,a5,-1180 # 8020cd30 <sysnames>
    802031d4:	97ce                	add	a5,a5,s3
    802031d6:	7b34                	ld	a3,112(a4)
    802031d8:	6390                	ld	a2,0(a5)
    802031da:	5c8c                	lw	a1,56(s1)
    802031dc:	00007517          	auipc	a0,0x7
    802031e0:	70c50513          	addi	a0,a0,1804 # 8020a8e8 <digits+0x568>
    802031e4:	ffffd097          	auipc	ra,0xffffd
    802031e8:	faa080e7          	jalr	-86(ra) # 8020018e <printf>
    802031ec:	a005                	j	8020320c <syscall+0x9c>
    printf("pid %d %s: unknown sys call %d\n", p->pid, p->name, num);
    802031ee:	86ce                	mv	a3,s3
    802031f0:	45048613          	addi	a2,s1,1104
    802031f4:	5c8c                	lw	a1,56(s1)
    802031f6:	00007517          	auipc	a0,0x7
    802031fa:	70a50513          	addi	a0,a0,1802 # 8020a900 <digits+0x580>
    802031fe:	ffffd097          	auipc	ra,0xffffd
    80203202:	f90080e7          	jalr	-112(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80203206:	70bc                	ld	a5,96(s1)
    80203208:	577d                	li	a4,-1
    8020320a:	fbb8                	sd	a4,112(a5)
}
    8020320c:	70a2                	ld	ra,40(sp)
    8020320e:	7402                	ld	s0,32(sp)
    80203210:	64e2                	ld	s1,24(sp)
    80203212:	6942                	ld	s2,16(sp)
    80203214:	69a2                	ld	s3,8(sp)
    80203216:	6145                	addi	sp,sp,48
    80203218:	8082                	ret

000000008020321a <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    8020321a:	d9010113          	addi	sp,sp,-624
    8020321e:	26113423          	sd	ra,616(sp)
    80203222:	26813023          	sd	s0,608(sp)
    80203226:	24913c23          	sd	s1,600(sp)
    8020322a:	25213823          	sd	s2,592(sp)
    8020322e:	25313423          	sd	s3,584(sp)
    80203232:	25413023          	sd	s4,576(sp)
    80203236:	23513c23          	sd	s5,568(sp)
    8020323a:	23613823          	sd	s6,560(sp)
    8020323e:	23713423          	sd	s7,552(sp)
    80203242:	1c80                	addi	s0,sp,624
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203244:	10400613          	li	a2,260
    80203248:	ea840593          	addi	a1,s0,-344
    8020324c:	4501                	li	a0,0
    8020324e:	00000097          	auipc	ra,0x0
    80203252:	ef2080e7          	jalr	-270(ra) # 80203140 <argstr>
    return -1;
    80203256:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203258:	0c054c63          	bltz	a0,80203330 <sys_exec+0x116>
    8020325c:	da040593          	addi	a1,s0,-608
    80203260:	4505                	li	a0,1
    80203262:	00000097          	auipc	ra,0x0
    80203266:	ebc080e7          	jalr	-324(ra) # 8020311e <argaddr>
    8020326a:	0c054363          	bltz	a0,80203330 <sys_exec+0x116>
  }
  memset(argv, 0, sizeof(argv));
    8020326e:	da840a13          	addi	s4,s0,-600
    80203272:	10000613          	li	a2,256
    80203276:	4581                	li	a1,0
    80203278:	8552                	mv	a0,s4
    8020327a:	ffffd097          	auipc	ra,0xffffd
    8020327e:	4e8080e7          	jalr	1256(ra) # 80200762 <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    80203282:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80203284:	89d2                	mv	s3,s4
    80203286:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203288:	d9840a93          	addi	s5,s0,-616
    if(i >= NELEM(argv)){
    8020328c:	02000b13          	li	s6,32
    80203290:	00090b9b          	sext.w	s7,s2
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203294:	00391513          	slli	a0,s2,0x3
    80203298:	85d6                	mv	a1,s5
    8020329a:	da043783          	ld	a5,-608(s0)
    8020329e:	953e                	add	a0,a0,a5
    802032a0:	00000097          	auipc	ra,0x0
    802032a4:	d9c080e7          	jalr	-612(ra) # 8020303c <fetchaddr>
    802032a8:	02054a63          	bltz	a0,802032dc <sys_exec+0xc2>
      goto bad;
    }
    if(uarg == 0){
    802032ac:	d9843783          	ld	a5,-616(s0)
    802032b0:	c3b9                	beqz	a5,802032f6 <sys_exec+0xdc>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    802032b2:	ffffd097          	auipc	ra,0xffffd
    802032b6:	2a8080e7          	jalr	680(ra) # 8020055a <kalloc>
    802032ba:	85aa                	mv	a1,a0
    802032bc:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    802032c0:	cd11                	beqz	a0,802032dc <sys_exec+0xc2>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    802032c2:	6605                	lui	a2,0x1
    802032c4:	d9843503          	ld	a0,-616(s0)
    802032c8:	00000097          	auipc	ra,0x0
    802032cc:	dc4080e7          	jalr	-572(ra) # 8020308c <fetchstr>
    802032d0:	00054663          	bltz	a0,802032dc <sys_exec+0xc2>
    if(i >= NELEM(argv)){
    802032d4:	0905                	addi	s2,s2,1
    802032d6:	09a1                	addi	s3,s3,8
    802032d8:	fb691ce3          	bne	s2,s6,80203290 <sys_exec+0x76>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802032dc:	100a0a13          	addi	s4,s4,256
    802032e0:	6088                	ld	a0,0(s1)
    802032e2:	c531                	beqz	a0,8020332e <sys_exec+0x114>
    kfree(argv[i]);
    802032e4:	ffffd097          	auipc	ra,0xffffd
    802032e8:	15c080e7          	jalr	348(ra) # 80200440 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802032ec:	04a1                	addi	s1,s1,8
    802032ee:	ff4499e3          	bne	s1,s4,802032e0 <sys_exec+0xc6>
  return -1;
    802032f2:	597d                	li	s2,-1
    802032f4:	a835                	j	80203330 <sys_exec+0x116>
      argv[i] = 0;
    802032f6:	0b8e                	slli	s7,s7,0x3
    802032f8:	fb0b8793          	addi	a5,s7,-80
    802032fc:	00878bb3          	add	s7,a5,s0
    80203300:	de0bbc23          	sd	zero,-520(s7)
  int ret = exec(path, argv);
    80203304:	da840593          	addi	a1,s0,-600
    80203308:	ea840513          	addi	a0,s0,-344
    8020330c:	00001097          	auipc	ra,0x1
    80203310:	4de080e7          	jalr	1246(ra) # 802047ea <exec>
    80203314:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203316:	100a0a13          	addi	s4,s4,256
    8020331a:	6088                	ld	a0,0(s1)
    8020331c:	c911                	beqz	a0,80203330 <sys_exec+0x116>
    kfree(argv[i]);
    8020331e:	ffffd097          	auipc	ra,0xffffd
    80203322:	122080e7          	jalr	290(ra) # 80200440 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203326:	04a1                	addi	s1,s1,8
    80203328:	ff4499e3          	bne	s1,s4,8020331a <sys_exec+0x100>
    8020332c:	a011                	j	80203330 <sys_exec+0x116>
  return -1;
    8020332e:	597d                	li	s2,-1
}
    80203330:	854a                	mv	a0,s2
    80203332:	26813083          	ld	ra,616(sp)
    80203336:	26013403          	ld	s0,608(sp)
    8020333a:	25813483          	ld	s1,600(sp)
    8020333e:	25013903          	ld	s2,592(sp)
    80203342:	24813983          	ld	s3,584(sp)
    80203346:	24013a03          	ld	s4,576(sp)
    8020334a:	23813a83          	ld	s5,568(sp)
    8020334e:	23013b03          	ld	s6,560(sp)
    80203352:	22813b83          	ld	s7,552(sp)
    80203356:	27010113          	addi	sp,sp,624
    8020335a:	8082                	ret

000000008020335c <sys_exit>:

uint64
sys_exit(void)
{
    8020335c:	1101                	addi	sp,sp,-32
    8020335e:	ec06                	sd	ra,24(sp)
    80203360:	e822                	sd	s0,16(sp)
    80203362:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    80203364:	fec40593          	addi	a1,s0,-20
    80203368:	4501                	li	a0,0
    8020336a:	00000097          	auipc	ra,0x0
    8020336e:	d52080e7          	jalr	-686(ra) # 802030bc <argint>
    return -1;
    80203372:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203374:	00054963          	bltz	a0,80203386 <sys_exit+0x2a>
  exit(n);
    80203378:	fec42503          	lw	a0,-20(s0)
    8020337c:	fffff097          	auipc	ra,0xfffff
    80203380:	01a080e7          	jalr	26(ra) # 80202396 <exit>
  return 0;  // not reached
    80203384:	4781                	li	a5,0
}
    80203386:	853e                	mv	a0,a5
    80203388:	60e2                	ld	ra,24(sp)
    8020338a:	6442                	ld	s0,16(sp)
    8020338c:	6105                	addi	sp,sp,32
    8020338e:	8082                	ret

0000000080203390 <sys_getpid>:

uint64
sys_getpid(void)
{
    80203390:	1141                	addi	sp,sp,-16
    80203392:	e406                	sd	ra,8(sp)
    80203394:	e022                	sd	s0,0(sp)
    80203396:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80203398:	fffff097          	auipc	ra,0xfffff
    8020339c:	836080e7          	jalr	-1994(ra) # 80201bce <myproc>
}
    802033a0:	5d08                	lw	a0,56(a0)
    802033a2:	60a2                	ld	ra,8(sp)
    802033a4:	6402                	ld	s0,0(sp)
    802033a6:	0141                	addi	sp,sp,16
    802033a8:	8082                	ret

00000000802033aa <sys_fork>:

uint64
sys_fork(void)
{
    802033aa:	1141                	addi	sp,sp,-16
    802033ac:	e406                	sd	ra,8(sp)
    802033ae:	e022                	sd	s0,0(sp)
    802033b0:	0800                	addi	s0,sp,16
  return clone(17, 0);
    802033b2:	4581                	li	a1,0
    802033b4:	4545                	li	a0,17
    802033b6:	fffff097          	auipc	ra,0xfffff
    802033ba:	c36080e7          	jalr	-970(ra) # 80201fec <clone>
}
    802033be:	60a2                	ld	ra,8(sp)
    802033c0:	6402                	ld	s0,0(sp)
    802033c2:	0141                	addi	sp,sp,16
    802033c4:	8082                	ret

00000000802033c6 <sys_wait4>:

uint64
sys_wait4(void)
{
    802033c6:	1101                	addi	sp,sp,-32
    802033c8:	ec06                	sd	ra,24(sp)
    802033ca:	e822                	sd	s0,16(sp)
    802033cc:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802033ce:	fec40593          	addi	a1,s0,-20
    802033d2:	4501                	li	a0,0
    802033d4:	00000097          	auipc	ra,0x0
    802033d8:	ce8080e7          	jalr	-792(ra) # 802030bc <argint>
    return -1;
    802033dc:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802033de:	04054163          	bltz	a0,80203420 <sys_wait4+0x5a>
    802033e2:	fe040593          	addi	a1,s0,-32
    802033e6:	4505                	li	a0,1
    802033e8:	00000097          	auipc	ra,0x0
    802033ec:	d36080e7          	jalr	-714(ra) # 8020311e <argaddr>
    return -1;
    802033f0:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802033f2:	02054763          	bltz	a0,80203420 <sys_wait4+0x5a>
    802033f6:	fe840593          	addi	a1,s0,-24
    802033fa:	4509                	li	a0,2
    802033fc:	00000097          	auipc	ra,0x0
    80203400:	cc0080e7          	jalr	-832(ra) # 802030bc <argint>
    return -1;
    80203404:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203406:	00054d63          	bltz	a0,80203420 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    8020340a:	fe842603          	lw	a2,-24(s0)
    8020340e:	fe043583          	ld	a1,-32(s0)
    80203412:	fec42503          	lw	a0,-20(s0)
    80203416:	fffff097          	auipc	ra,0xfffff
    8020341a:	46a080e7          	jalr	1130(ra) # 80202880 <wait4>
    8020341e:	87aa                	mv	a5,a0
}
    80203420:	853e                	mv	a0,a5
    80203422:	60e2                	ld	ra,24(sp)
    80203424:	6442                	ld	s0,16(sp)
    80203426:	6105                	addi	sp,sp,32
    80203428:	8082                	ret

000000008020342a <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    8020342a:	1101                	addi	sp,sp,-32
    8020342c:	ec06                	sd	ra,24(sp)
    8020342e:	e822                	sd	s0,16(sp)
    80203430:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    80203432:	fe840593          	addi	a1,s0,-24
    80203436:	4501                	li	a0,0
    80203438:	00000097          	auipc	ra,0x0
    8020343c:	ce6080e7          	jalr	-794(ra) # 8020311e <argaddr>
    80203440:	87aa                	mv	a5,a0
    return -1;
    80203442:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    80203444:	0007c963          	bltz	a5,80203456 <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    80203448:	4601                	li	a2,0
    8020344a:	fe843583          	ld	a1,-24(s0)
    8020344e:	fffff097          	auipc	ra,0xfffff
    80203452:	432080e7          	jalr	1074(ra) # 80202880 <wait4>
}
    80203456:	60e2                	ld	ra,24(sp)
    80203458:	6442                	ld	s0,16(sp)
    8020345a:	6105                	addi	sp,sp,32
    8020345c:	8082                	ret

000000008020345e <sys_sbrk>:

uint64
sys_sbrk(void)
{
    8020345e:	7179                	addi	sp,sp,-48
    80203460:	f406                	sd	ra,40(sp)
    80203462:	f022                	sd	s0,32(sp)
    80203464:	ec26                	sd	s1,24(sp)
    80203466:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    80203468:	fdc40593          	addi	a1,s0,-36
    8020346c:	4501                	li	a0,0
    8020346e:	00000097          	auipc	ra,0x0
    80203472:	c4e080e7          	jalr	-946(ra) # 802030bc <argint>
    80203476:	87aa                	mv	a5,a0
    return -1;
    80203478:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020347a:	0207c063          	bltz	a5,8020349a <sys_sbrk+0x3c>
  addr = myproc()->sz;
    8020347e:	ffffe097          	auipc	ra,0xffffe
    80203482:	750080e7          	jalr	1872(ra) # 80201bce <myproc>
    80203486:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    80203488:	fdc42503          	lw	a0,-36(s0)
    8020348c:	fffff097          	auipc	ra,0xfffff
    80203490:	ae4080e7          	jalr	-1308(ra) # 80201f70 <growproc>
    80203494:	00054863          	bltz	a0,802034a4 <sys_sbrk+0x46>
    return -1;
  return addr;
    80203498:	8526                	mv	a0,s1
}
    8020349a:	70a2                	ld	ra,40(sp)
    8020349c:	7402                	ld	s0,32(sp)
    8020349e:	64e2                	ld	s1,24(sp)
    802034a0:	6145                	addi	sp,sp,48
    802034a2:	8082                	ret
    return -1;
    802034a4:	557d                	li	a0,-1
    802034a6:	bfd5                	j	8020349a <sys_sbrk+0x3c>

00000000802034a8 <sys_sleep>:

uint64
sys_sleep(void)
{
    802034a8:	7139                	addi	sp,sp,-64
    802034aa:	fc06                	sd	ra,56(sp)
    802034ac:	f822                	sd	s0,48(sp)
    802034ae:	f426                	sd	s1,40(sp)
    802034b0:	f04a                	sd	s2,32(sp)
    802034b2:	ec4e                	sd	s3,24(sp)
    802034b4:	0080                	addi	s0,sp,64
  uint ticks0;
#ifdef SCHEDULER_MLFQ
  int slept = 0;
#endif

  if(argint(0, &n) < 0)
    802034b6:	fcc40593          	addi	a1,s0,-52
    802034ba:	4501                	li	a0,0
    802034bc:	00000097          	auipc	ra,0x0
    802034c0:	c00080e7          	jalr	-1024(ra) # 802030bc <argint>
    return -1;
    802034c4:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802034c6:	06054763          	bltz	a0,80203534 <sys_sleep+0x8c>
  acquire(&tickslock);
    802034ca:	0000b517          	auipc	a0,0xb
    802034ce:	8d653503          	ld	a0,-1834(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    802034d2:	ffffd097          	auipc	ra,0xffffd
    802034d6:	1f4080e7          	jalr	500(ra) # 802006c6 <acquire>
  ticks0 = ticks;
    802034da:	0000b797          	auipc	a5,0xb
    802034de:	8d67b783          	ld	a5,-1834(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    802034e2:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    802034e6:	fcc42783          	lw	a5,-52(s0)
    802034ea:	cf85                	beqz	a5,80203522 <sys_sleep+0x7a>
      if(slept > 0)
        mlfq_account_sleep(myproc(), slept);
#endif
      return -1;
    }
    sleep(&ticks, &tickslock);
    802034ec:	0000b997          	auipc	s3,0xb
    802034f0:	8b49b983          	ld	s3,-1868(s3) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    802034f4:	0000b497          	auipc	s1,0xb
    802034f8:	8bc4b483          	ld	s1,-1860(s1) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    if(myproc()->killed){
    802034fc:	ffffe097          	auipc	ra,0xffffe
    80203500:	6d2080e7          	jalr	1746(ra) # 80201bce <myproc>
    80203504:	591c                	lw	a5,48(a0)
    80203506:	ef9d                	bnez	a5,80203544 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    80203508:	85ce                	mv	a1,s3
    8020350a:	8526                	mv	a0,s1
    8020350c:	fffff097          	auipc	ra,0xfffff
    80203510:	fd0080e7          	jalr	-48(ra) # 802024dc <sleep>
  while(ticks - ticks0 < n){
    80203514:	409c                	lw	a5,0(s1)
    80203516:	412787bb          	subw	a5,a5,s2
    8020351a:	fcc42703          	lw	a4,-52(s0)
    8020351e:	fce7efe3          	bltu	a5,a4,802034fc <sys_sleep+0x54>
  }
  release(&tickslock);
    80203522:	0000b517          	auipc	a0,0xb
    80203526:	87e53503          	ld	a0,-1922(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020352a:	ffffd097          	auipc	ra,0xffffd
    8020352e:	1f0080e7          	jalr	496(ra) # 8020071a <release>
#ifdef SCHEDULER_MLFQ
  slept = ticks - ticks0;
  if(slept > 0)
    mlfq_account_sleep(myproc(), slept);
#endif
  return 0;
    80203532:	4781                	li	a5,0
}
    80203534:	853e                	mv	a0,a5
    80203536:	70e2                	ld	ra,56(sp)
    80203538:	7442                	ld	s0,48(sp)
    8020353a:	74a2                	ld	s1,40(sp)
    8020353c:	7902                	ld	s2,32(sp)
    8020353e:	69e2                	ld	s3,24(sp)
    80203540:	6121                	addi	sp,sp,64
    80203542:	8082                	ret
      release(&tickslock);
    80203544:	0000b517          	auipc	a0,0xb
    80203548:	85c53503          	ld	a0,-1956(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020354c:	ffffd097          	auipc	ra,0xffffd
    80203550:	1ce080e7          	jalr	462(ra) # 8020071a <release>
      return -1;
    80203554:	57fd                	li	a5,-1
    80203556:	bff9                	j	80203534 <sys_sleep+0x8c>

0000000080203558 <sys_kill>:

uint64
sys_kill(void)
{
    80203558:	1101                	addi	sp,sp,-32
    8020355a:	ec06                	sd	ra,24(sp)
    8020355c:	e822                	sd	s0,16(sp)
    8020355e:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    80203560:	fec40593          	addi	a1,s0,-20
    80203564:	4501                	li	a0,0
    80203566:	00000097          	auipc	ra,0x0
    8020356a:	b56080e7          	jalr	-1194(ra) # 802030bc <argint>
    8020356e:	87aa                	mv	a5,a0
    return -1;
    80203570:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    80203572:	0007c863          	bltz	a5,80203582 <sys_kill+0x2a>
  return kill(pid);
    80203576:	fec42503          	lw	a0,-20(s0)
    8020357a:	fffff097          	auipc	ra,0xfffff
    8020357e:	148080e7          	jalr	328(ra) # 802026c2 <kill>
}
    80203582:	60e2                	ld	ra,24(sp)
    80203584:	6442                	ld	s0,16(sp)
    80203586:	6105                	addi	sp,sp,32
    80203588:	8082                	ret

000000008020358a <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    8020358a:	1101                	addi	sp,sp,-32
    8020358c:	ec06                	sd	ra,24(sp)
    8020358e:	e822                	sd	s0,16(sp)
    80203590:	e426                	sd	s1,8(sp)
    80203592:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80203594:	0000b517          	auipc	a0,0xb
    80203598:	80c53503          	ld	a0,-2036(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020359c:	ffffd097          	auipc	ra,0xffffd
    802035a0:	12a080e7          	jalr	298(ra) # 802006c6 <acquire>
  xticks = ticks;
    802035a4:	0000b797          	auipc	a5,0xb
    802035a8:	80c7b783          	ld	a5,-2036(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    802035ac:	4384                	lw	s1,0(a5)
  release(&tickslock);
    802035ae:	0000a517          	auipc	a0,0xa
    802035b2:	7f253503          	ld	a0,2034(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    802035b6:	ffffd097          	auipc	ra,0xffffd
    802035ba:	164080e7          	jalr	356(ra) # 8020071a <release>
  return xticks;
}
    802035be:	02049513          	slli	a0,s1,0x20
    802035c2:	9101                	srli	a0,a0,0x20
    802035c4:	60e2                	ld	ra,24(sp)
    802035c6:	6442                	ld	s0,16(sp)
    802035c8:	64a2                	ld	s1,8(sp)
    802035ca:	6105                	addi	sp,sp,32
    802035cc:	8082                	ret

00000000802035ce <sys_trace>:

uint64
sys_trace(void)
{
    802035ce:	1101                	addi	sp,sp,-32
    802035d0:	ec06                	sd	ra,24(sp)
    802035d2:	e822                	sd	s0,16(sp)
    802035d4:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    802035d6:	fec40593          	addi	a1,s0,-20
    802035da:	4501                	li	a0,0
    802035dc:	00000097          	auipc	ra,0x0
    802035e0:	ae0080e7          	jalr	-1312(ra) # 802030bc <argint>
    return -1;
    802035e4:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    802035e6:	00054b63          	bltz	a0,802035fc <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    802035ea:	ffffe097          	auipc	ra,0xffffe
    802035ee:	5e4080e7          	jalr	1508(ra) # 80201bce <myproc>
    802035f2:	fec42783          	lw	a5,-20(s0)
    802035f6:	46f52023          	sw	a5,1120(a0)
  return 0;
    802035fa:	4781                	li	a5,0
}
    802035fc:	853e                	mv	a0,a5
    802035fe:	60e2                	ld	ra,24(sp)
    80203600:	6442                	ld	s0,16(sp)
    80203602:	6105                	addi	sp,sp,32
    80203604:	8082                	ret

0000000080203606 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    80203606:	7139                	addi	sp,sp,-64
    80203608:	fc06                	sd	ra,56(sp)
    8020360a:	f822                	sd	s0,48(sp)
    8020360c:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    8020360e:	fe840593          	addi	a1,s0,-24
    80203612:	4501                	li	a0,0
    80203614:	00000097          	auipc	ra,0x0
    80203618:	b0a080e7          	jalr	-1270(ra) # 8020311e <argaddr>
    return -1;
    8020361c:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    8020361e:	04054263          	bltz	a0,80203662 <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    80203622:	0000a797          	auipc	a5,0xa
    80203626:	78e7b783          	ld	a5,1934(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    8020362a:	0007e783          	lwu	a5,0(a5)
    8020362e:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    80203632:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203636:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    8020363a:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    8020363e:	02000613          	li	a2,32
    80203642:	fc840593          	addi	a1,s0,-56
    80203646:	fe843503          	ld	a0,-24(s0)
    8020364a:	ffffe097          	auipc	ra,0xffffe
    8020364e:	d3e080e7          	jalr	-706(ra) # 80201388 <copyout2>
    80203652:	00054d63          	bltz	a0,8020366c <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203656:	0000a797          	auipc	a5,0xa
    8020365a:	75a7b783          	ld	a5,1882(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    8020365e:	0007e783          	lwu	a5,0(a5)
}
    80203662:	853e                	mv	a0,a5
    80203664:	70e2                	ld	ra,56(sp)
    80203666:	7442                	ld	s0,48(sp)
    80203668:	6121                	addi	sp,sp,64
    8020366a:	8082                	ret
    return -1;
    8020366c:	57fd                	li	a5,-1
    8020366e:	bfd5                	j	80203662 <sys_times+0x5c>

0000000080203670 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    80203670:	7125                	addi	sp,sp,-416
    80203672:	ef06                	sd	ra,408(sp)
    80203674:	eb22                	sd	s0,400(sp)
    80203676:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203678:	fe840593          	addi	a1,s0,-24
    8020367c:	4501                	li	a0,0
    8020367e:	00000097          	auipc	ra,0x0
    80203682:	aa0080e7          	jalr	-1376(ra) # 8020311e <argaddr>
    80203686:	87aa                	mv	a5,a0
    return -1;
    80203688:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    8020368a:	0407cb63          	bltz	a5,802036e0 <sys_uname+0x70>

  struct utsname un = {
    8020368e:	00007797          	auipc	a5,0x7
    80203692:	45278793          	addi	a5,a5,1106 # 8020aae0 <digits+0x760>
    80203696:	e6040713          	addi	a4,s0,-416
    8020369a:	00007817          	auipc	a6,0x7
    8020369e:	5c680813          	addi	a6,a6,1478 # 8020ac60 <digits+0x8e0>
    802036a2:	6388                	ld	a0,0(a5)
    802036a4:	678c                	ld	a1,8(a5)
    802036a6:	6b90                	ld	a2,16(a5)
    802036a8:	6f94                	ld	a3,24(a5)
    802036aa:	e308                	sd	a0,0(a4)
    802036ac:	e70c                	sd	a1,8(a4)
    802036ae:	eb10                	sd	a2,16(a4)
    802036b0:	ef14                	sd	a3,24(a4)
    802036b2:	02078793          	addi	a5,a5,32
    802036b6:	02070713          	addi	a4,a4,32
    802036ba:	ff0794e3          	bne	a5,a6,802036a2 <sys_uname+0x32>
    802036be:	4394                	lw	a3,0(a5)
    802036c0:	c314                	sw	a3,0(a4)
    802036c2:	0047d783          	lhu	a5,4(a5)
    802036c6:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    802036ca:	18600613          	li	a2,390
    802036ce:	e6040593          	addi	a1,s0,-416
    802036d2:	fe843503          	ld	a0,-24(s0)
    802036d6:	ffffe097          	auipc	ra,0xffffe
    802036da:	cb2080e7          	jalr	-846(ra) # 80201388 <copyout2>
    802036de:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    802036e0:	60fa                	ld	ra,408(sp)
    802036e2:	645a                	ld	s0,400(sp)
    802036e4:	611d                	addi	sp,sp,416
    802036e6:	8082                	ret

00000000802036e8 <sys_getppid>:

uint64
sys_getppid(void)
{
    802036e8:	1101                	addi	sp,sp,-32
    802036ea:	ec06                	sd	ra,24(sp)
    802036ec:	e822                	sd	s0,16(sp)
    802036ee:	e426                	sd	s1,8(sp)
    802036f0:	e04a                	sd	s2,0(sp)
    802036f2:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802036f4:	ffffe097          	auipc	ra,0xffffe
    802036f8:	4da080e7          	jalr	1242(ra) # 80201bce <myproc>
    802036fc:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    802036fe:	ffffd097          	auipc	ra,0xffffd
    80203702:	fc8080e7          	jalr	-56(ra) # 802006c6 <acquire>
  if(p->parent){
    80203706:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    80203708:	4901                	li	s2,0
  if(p->parent){
    8020370a:	c399                	beqz	a5,80203710 <sys_getppid+0x28>
    ppid = p->parent->pid;
    8020370c:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    80203710:	8526                	mv	a0,s1
    80203712:	ffffd097          	auipc	ra,0xffffd
    80203716:	008080e7          	jalr	8(ra) # 8020071a <release>

  return ppid;
}
    8020371a:	854a                	mv	a0,s2
    8020371c:	60e2                	ld	ra,24(sp)
    8020371e:	6442                	ld	s0,16(sp)
    80203720:	64a2                	ld	s1,8(sp)
    80203722:	6902                	ld	s2,0(sp)
    80203724:	6105                	addi	sp,sp,32
    80203726:	8082                	ret

0000000080203728 <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    80203728:	1141                	addi	sp,sp,-16
    8020372a:	e406                	sd	ra,8(sp)
    8020372c:	e022                	sd	s0,0(sp)
    8020372e:	0800                	addi	s0,sp,16
  yield();
    80203730:	fffff097          	auipc	ra,0xfffff
    80203734:	d70080e7          	jalr	-656(ra) # 802024a0 <yield>
  return 0; // 成功让出后返回 0
}
    80203738:	4501                	li	a0,0
    8020373a:	60a2                	ld	ra,8(sp)
    8020373c:	6402                	ld	s0,0(sp)
    8020373e:	0141                	addi	sp,sp,16
    80203740:	8082                	ret

0000000080203742 <sys_clone>:

uint64
sys_clone(void)
{
    80203742:	1101                	addi	sp,sp,-32
    80203744:	ec06                	sd	ra,24(sp)
    80203746:	e822                	sd	s0,16(sp)
    80203748:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    8020374a:	fe840593          	addi	a1,s0,-24
    8020374e:	4501                	li	a0,0
    80203750:	00000097          	auipc	ra,0x0
    80203754:	96c080e7          	jalr	-1684(ra) # 802030bc <argint>
    return -1;
    80203758:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    8020375a:	02054563          	bltz	a0,80203784 <sys_clone+0x42>
    8020375e:	fe040593          	addi	a1,s0,-32
    80203762:	4505                	li	a0,1
    80203764:	00000097          	auipc	ra,0x0
    80203768:	9ba080e7          	jalr	-1606(ra) # 8020311e <argaddr>
    return -1;
    8020376c:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    8020376e:	00054b63          	bltz	a0,80203784 <sys_clone+0x42>
  
  return clone(flags, stack);
    80203772:	fe043583          	ld	a1,-32(s0)
    80203776:	fe843503          	ld	a0,-24(s0)
    8020377a:	fffff097          	auipc	ra,0xfffff
    8020377e:	872080e7          	jalr	-1934(ra) # 80201fec <clone>
    80203782:	87aa                	mv	a5,a0
}
    80203784:	853e                	mv	a0,a5
    80203786:	60e2                	ld	ra,24(sp)
    80203788:	6442                	ld	s0,16(sp)
    8020378a:	6105                	addi	sp,sp,32
    8020378c:	8082                	ret

000000008020378e <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    8020378e:	7179                	addi	sp,sp,-48
    80203790:	f406                	sd	ra,40(sp)
    80203792:	f022                	sd	s0,32(sp)
    80203794:	ec26                	sd	s1,24(sp)
    80203796:	e84a                	sd	s2,16(sp)
    80203798:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    8020379a:	ffffe097          	auipc	ra,0xffffe
    8020379e:	434080e7          	jalr	1076(ra) # 80201bce <myproc>
    802037a2:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    802037a4:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    802037a8:	fd840593          	addi	a1,s0,-40
    802037ac:	4501                	li	a0,0
    802037ae:	00000097          	auipc	ra,0x0
    802037b2:	970080e7          	jalr	-1680(ra) # 8020311e <argaddr>
    802037b6:	00054563          	bltz	a0,802037c0 <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    802037ba:	fd843503          	ld	a0,-40(s0)
    802037be:	e901                	bnez	a0,802037ce <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    802037c0:	854a                	mv	a0,s2
    802037c2:	70a2                	ld	ra,40(sp)
    802037c4:	7402                	ld	s0,32(sp)
    802037c6:	64e2                	ld	s1,24(sp)
    802037c8:	6942                	ld	s2,16(sp)
    802037ca:	6145                	addi	sp,sp,48
    802037cc:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    802037ce:	4125053b          	subw	a0,a0,s2
    802037d2:	ffffe097          	auipc	ra,0xffffe
    802037d6:	79e080e7          	jalr	1950(ra) # 80201f70 <growproc>
    802037da:	fe0543e3          	bltz	a0,802037c0 <sys_brk+0x32>
  return p->sz;
    802037de:	0484b903          	ld	s2,72(s1)
    802037e2:	bff9                	j	802037c0 <sys_brk+0x32>

00000000802037e4 <sys_gettimeofday>:
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
    802037e4:	7139                	addi	sp,sp,-64
    802037e6:	fc06                	sd	ra,56(sp)
    802037e8:	f822                	sd	s0,48(sp)
    802037ea:	f426                	sd	s1,40(sp)
    802037ec:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802037ee:	fd840593          	addi	a1,s0,-40
    802037f2:	4501                	li	a0,0
    802037f4:	00000097          	auipc	ra,0x0
    802037f8:	92a080e7          	jalr	-1750(ra) # 8020311e <argaddr>
    802037fc:	87aa                	mv	a5,a0
    return -1;
    802037fe:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203800:	0607c563          	bltz	a5,8020386a <sys_gettimeofday+0x86>

  acquire(&tickslock);
    80203804:	0000a517          	auipc	a0,0xa
    80203808:	59c53503          	ld	a0,1436(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020380c:	ffffd097          	auipc	ra,0xffffd
    80203810:	eba080e7          	jalr	-326(ra) # 802006c6 <acquire>
  uint t = ticks;
    80203814:	0000a797          	auipc	a5,0xa
    80203818:	59c7b783          	ld	a5,1436(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    8020381c:	4384                	lw	s1,0(a5)
  release(&tickslock);
    8020381e:	0000a517          	auipc	a0,0xa
    80203822:	58253503          	ld	a0,1410(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80203826:	ffffd097          	auipc	ra,0xffffd
    8020382a:	ef4080e7          	jalr	-268(ra) # 8020071a <release>

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
    8020382e:	02049793          	slli	a5,s1,0x20
    80203832:	9381                	srli	a5,a5,0x20
    80203834:	6705                	lui	a4,0x1
    80203836:	38870713          	addi	a4,a4,904 # 1388 <_entry-0x801fec78>
    8020383a:	02e787b3          	mul	a5,a5,a4
  tv.sec = usec / 1000000;
    8020383e:	000f4737          	lui	a4,0xf4
    80203842:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x8010bdc0>
    80203846:	02e7d6b3          	divu	a3,a5,a4
    8020384a:	fcd43423          	sd	a3,-56(s0)
  tv.usec = usec % 1000000;
    8020384e:	02e7f7b3          	remu	a5,a5,a4
    80203852:	fcf43823          	sd	a5,-48(s0)

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    80203856:	4641                	li	a2,16
    80203858:	fc840593          	addi	a1,s0,-56
    8020385c:	fd843503          	ld	a0,-40(s0)
    80203860:	ffffe097          	auipc	ra,0xffffe
    80203864:	b28080e7          	jalr	-1240(ra) # 80201388 <copyout2>
    80203868:	957d                	srai	a0,a0,0x3f
    return -1;
  return 0;
}
    8020386a:	70e2                	ld	ra,56(sp)
    8020386c:	7442                	ld	s0,48(sp)
    8020386e:	74a2                	ld	s1,40(sp)
    80203870:	6121                	addi	sp,sp,64
    80203872:	8082                	ret

0000000080203874 <sys_nanosleep>:

uint64
sys_nanosleep(void)
{
    80203874:	715d                	addi	sp,sp,-80
    80203876:	e486                	sd	ra,72(sp)
    80203878:	e0a2                	sd	s0,64(sp)
    8020387a:	fc26                	sd	s1,56(sp)
    8020387c:	f84a                	sd	s2,48(sp)
    8020387e:	f44e                	sd	s3,40(sp)
    80203880:	f052                	sd	s4,32(sp)
    80203882:	0880                	addi	s0,sp,80
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    80203884:	fc840593          	addi	a1,s0,-56
    80203888:	4501                	li	a0,0
    8020388a:	00000097          	auipc	ra,0x0
    8020388e:	894080e7          	jalr	-1900(ra) # 8020311e <argaddr>
    return -1;
    80203892:	57fd                	li	a5,-1
  if(argaddr(0, &req_addr) < 0)
    80203894:	0a054063          	bltz	a0,80203934 <sys_nanosleep+0xc0>

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203898:	4641                	li	a2,16
    8020389a:	fc843583          	ld	a1,-56(s0)
    8020389e:	fb840513          	addi	a0,s0,-72
    802038a2:	ffffe097          	auipc	ra,0xffffe
    802038a6:	bb2080e7          	jalr	-1102(ra) # 80201454 <copyin2>
    return -1;
    802038aa:	57fd                	li	a5,-1
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    802038ac:	08054463          	bltz	a0,80203934 <sys_nanosleep+0xc0>

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
    802038b0:	6785                	lui	a5,0x1
    802038b2:	38778713          	addi	a4,a5,903 # 1387 <_entry-0x801fec79>
    802038b6:	fc043903          	ld	s2,-64(s0)
    802038ba:	993a                	add	s2,s2,a4
    802038bc:	38878793          	addi	a5,a5,904
    802038c0:	02f95933          	divu	s2,s2,a5
    802038c4:	0c800793          	li	a5,200
    802038c8:	fb843703          	ld	a4,-72(s0)
    802038cc:	02e787b3          	mul	a5,a5,a4
    802038d0:	993e                	add	s2,s2,a5
  acquire(&tickslock);
    802038d2:	0000a517          	auipc	a0,0xa
    802038d6:	4ce53503          	ld	a0,1230(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    802038da:	ffffd097          	auipc	ra,0xffffd
    802038de:	dec080e7          	jalr	-532(ra) # 802006c6 <acquire>
  uint ticks0 = ticks;
    802038e2:	0000a797          	auipc	a5,0xa
    802038e6:	4ce7b783          	ld	a5,1230(a5) # 8020ddb0 <_GLOBAL_OFFSET_TABLE_+0x48>
    802038ea:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    802038ee:	02090a63          	beqz	s2,80203922 <sys_nanosleep+0xae>
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    802038f2:	0000aa17          	auipc	s4,0xa
    802038f6:	4aea3a03          	ld	s4,1198(s4) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    802038fa:	84be                	mv	s1,a5
    if(myproc()->killed){
    802038fc:	ffffe097          	auipc	ra,0xffffe
    80203900:	2d2080e7          	jalr	722(ra) # 80201bce <myproc>
    80203904:	591c                	lw	a5,48(a0)
    80203906:	e3a1                	bnez	a5,80203946 <sys_nanosleep+0xd2>
    sleep(&ticks, &tickslock);
    80203908:	85d2                	mv	a1,s4
    8020390a:	8526                	mv	a0,s1
    8020390c:	fffff097          	auipc	ra,0xfffff
    80203910:	bd0080e7          	jalr	-1072(ra) # 802024dc <sleep>
  while(ticks - ticks0 < wait_ticks){
    80203914:	409c                	lw	a5,0(s1)
    80203916:	413787bb          	subw	a5,a5,s3
    8020391a:	1782                	slli	a5,a5,0x20
    8020391c:	9381                	srli	a5,a5,0x20
    8020391e:	fd27efe3          	bltu	a5,s2,802038fc <sys_nanosleep+0x88>
  }
  release(&tickslock);
    80203922:	0000a517          	auipc	a0,0xa
    80203926:	47e53503          	ld	a0,1150(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020392a:	ffffd097          	auipc	ra,0xffffd
    8020392e:	df0080e7          	jalr	-528(ra) # 8020071a <release>
  return 0;
    80203932:	4781                	li	a5,0
}
    80203934:	853e                	mv	a0,a5
    80203936:	60a6                	ld	ra,72(sp)
    80203938:	6406                	ld	s0,64(sp)
    8020393a:	74e2                	ld	s1,56(sp)
    8020393c:	7942                	ld	s2,48(sp)
    8020393e:	79a2                	ld	s3,40(sp)
    80203940:	7a02                	ld	s4,32(sp)
    80203942:	6161                	addi	sp,sp,80
    80203944:	8082                	ret
      release(&tickslock);
    80203946:	0000a517          	auipc	a0,0xa
    8020394a:	45a53503          	ld	a0,1114(a0) # 8020dda0 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020394e:	ffffd097          	auipc	ra,0xffffd
    80203952:	dcc080e7          	jalr	-564(ra) # 8020071a <release>
      return -1;
    80203956:	57fd                	li	a5,-1
    80203958:	bff1                	j	80203934 <sys_nanosleep+0xc0>

000000008020395a <sys_mmap>:

uint64
sys_mmap(void)
{
    8020395a:	715d                	addi	sp,sp,-80
    8020395c:	e486                	sd	ra,72(sp)
    8020395e:	e0a2                	sd	s0,64(sp)
    80203960:	fc26                	sd	s1,56(sp)
    80203962:	f84a                	sd	s2,48(sp)
    80203964:	f44e                	sd	s3,40(sp)
    80203966:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203968:	ffffe097          	auipc	ra,0xffffe
    8020396c:	266080e7          	jalr	614(ra) # 80201bce <myproc>
    80203970:	89aa                	mv	s3,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203972:	fc840593          	addi	a1,s0,-56
    80203976:	4501                	li	a0,0
    80203978:	fffff097          	auipc	ra,0xfffff
    8020397c:	7a6080e7          	jalr	1958(ra) # 8020311e <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203980:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203982:	12054063          	bltz	a0,80203aa2 <sys_mmap+0x148>
    80203986:	fc040593          	addi	a1,s0,-64
    8020398a:	4505                	li	a0,1
    8020398c:	fffff097          	auipc	ra,0xfffff
    80203990:	792080e7          	jalr	1938(ra) # 8020311e <argaddr>
    80203994:	10054763          	bltz	a0,80203aa2 <sys_mmap+0x148>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203998:	fbc40593          	addi	a1,s0,-68
    8020399c:	4509                	li	a0,2
    8020399e:	fffff097          	auipc	ra,0xfffff
    802039a2:	71e080e7          	jalr	1822(ra) # 802030bc <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    802039a6:	0e054e63          	bltz	a0,80203aa2 <sys_mmap+0x148>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    802039aa:	fb840593          	addi	a1,s0,-72
    802039ae:	450d                	li	a0,3
    802039b0:	fffff097          	auipc	ra,0xfffff
    802039b4:	70c080e7          	jalr	1804(ra) # 802030bc <argint>
    802039b8:	0e054563          	bltz	a0,80203aa2 <sys_mmap+0x148>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    802039bc:	fb440593          	addi	a1,s0,-76
    802039c0:	4511                	li	a0,4
    802039c2:	fffff097          	auipc	ra,0xfffff
    802039c6:	6fa080e7          	jalr	1786(ra) # 802030bc <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    802039ca:	0c054c63          	bltz	a0,80203aa2 <sys_mmap+0x148>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    802039ce:	fb040593          	addi	a1,s0,-80
    802039d2:	4515                	li	a0,5
    802039d4:	fffff097          	auipc	ra,0xfffff
    802039d8:	6e8080e7          	jalr	1768(ra) # 802030bc <argint>
    802039dc:	0c054b63          	bltz	a0,80203ab2 <sys_mmap+0x158>

  if (len == 0 || offset % PGSIZE != 0)
    802039e0:	fc043583          	ld	a1,-64(s0)
    802039e4:	cddd                	beqz	a1,80203aa2 <sys_mmap+0x148>
    return -1;
  if (flags & MAP_FIXED)
    802039e6:	fb842903          	lw	s2,-72(s0)
    802039ea:	01097913          	andi	s2,s2,16
  if (len == 0 || offset % PGSIZE != 0)
    802039ee:	fb042783          	lw	a5,-80(s0)
    802039f2:	17d2                	slli	a5,a5,0x34
    802039f4:	93d1                	srli	a5,a5,0x34
    802039f6:	00f96933          	or	s2,s2,a5
  if (flags & MAP_FIXED)
    802039fa:	0a091463          	bnez	s2,80203aa2 <sys_mmap+0x148>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    802039fe:	6785                	lui	a5,0x1
    80203a00:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80203a02:	95be                	add	a1,a1,a5
    80203a04:	77fd                	lui	a5,0xfffff
    80203a06:	8dfd                	and	a1,a1,a5
    80203a08:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203a0c:	46898793          	addi	a5,s3,1128
    80203a10:	46c1                	li	a3,16
    if (!p->vmas[i].valid) {
    80203a12:	4398                	lw	a4,0(a5)
    80203a14:	cb01                	beqz	a4,80203a24 <sys_mmap+0xca>
  for (int i = 0; i < NVMA; i++) {
    80203a16:	2905                	addiw	s2,s2,1
    80203a18:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc3030>
    80203a1c:	fed91be3          	bne	s2,a3,80203a12 <sys_mmap+0xb8>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203a20:	54fd                	li	s1,-1
    80203a22:	a041                	j	80203aa2 <sys_mmap+0x148>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203a24:	854e                	mv	a0,s3
    80203a26:	ffffe097          	auipc	ra,0xffffe
    80203a2a:	f60080e7          	jalr	-160(ra) # 80201986 <mmap_find_addr>
    80203a2e:	84aa                	mv	s1,a0
  if (va == 0)
    80203a30:	c159                	beqz	a0,80203ab6 <sys_mmap+0x15c>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203a32:	fb842703          	lw	a4,-72(s0)
    80203a36:	02077793          	andi	a5,a4,32
    80203a3a:	e7c1                	bnez	a5,80203ac2 <sys_mmap+0x168>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203a3c:	fb442783          	lw	a5,-76(s0)
    80203a40:	0007861b          	sext.w	a2,a5
    80203a44:	06d00693          	li	a3,109
    80203a48:	06c6e963          	bltu	a3,a2,80203aba <sys_mmap+0x160>
    80203a4c:	07e9                	addi	a5,a5,26
    80203a4e:	078e                	slli	a5,a5,0x3
    80203a50:	97ce                	add	a5,a5,s3
    80203a52:	6788                	ld	a0,8(a5)
    80203a54:	c52d                	beqz	a0,80203abe <sys_mmap+0x164>
      return -1;
  }

  v->start = va;
    80203a56:	00191793          	slli	a5,s2,0x1
    80203a5a:	97ca                	add	a5,a5,s2
    80203a5c:	0792                	slli	a5,a5,0x4
    80203a5e:	97ce                	add	a5,a5,s3
    80203a60:	4697b823          	sd	s1,1136(a5)
  v->end   = va + len;
    80203a64:	fc043683          	ld	a3,-64(s0)
    80203a68:	96a6                	add	a3,a3,s1
    80203a6a:	46d7bc23          	sd	a3,1144(a5)
  v->prot  = prot;
    80203a6e:	fbc42683          	lw	a3,-68(s0)
    80203a72:	48d7a023          	sw	a3,1152(a5)
  v->flags = flags;
    80203a76:	48e7a223          	sw	a4,1156(a5)
  v->offset = offset;
    80203a7a:	fb042703          	lw	a4,-80(s0)
    80203a7e:	48e7b823          	sd	a4,1168(a5)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203a82:	00000097          	auipc	ra,0x0
    80203a86:	654080e7          	jalr	1620(ra) # 802040d6 <filedup>
    80203a8a:	00191793          	slli	a5,s2,0x1
    80203a8e:	01278733          	add	a4,a5,s2
    80203a92:	0712                	slli	a4,a4,0x4
    80203a94:	974e                	add	a4,a4,s3
    80203a96:	48a73423          	sd	a0,1160(a4)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203a9a:	87ba                	mv	a5,a4
    80203a9c:	4705                	li	a4,1
    80203a9e:	46e7a423          	sw	a4,1128(a5)

  return va;                   // 返回映射的起始地址
}
    80203aa2:	8526                	mv	a0,s1
    80203aa4:	60a6                	ld	ra,72(sp)
    80203aa6:	6406                	ld	s0,64(sp)
    80203aa8:	74e2                	ld	s1,56(sp)
    80203aaa:	7942                	ld	s2,48(sp)
    80203aac:	79a2                	ld	s3,40(sp)
    80203aae:	6161                	addi	sp,sp,80
    80203ab0:	8082                	ret
    return -1;
    80203ab2:	54fd                	li	s1,-1
    80203ab4:	b7fd                	j	80203aa2 <sys_mmap+0x148>
    return -1;
    80203ab6:	54fd                	li	s1,-1
    80203ab8:	b7ed                	j	80203aa2 <sys_mmap+0x148>
      return -1;
    80203aba:	54fd                	li	s1,-1
    80203abc:	b7dd                	j	80203aa2 <sys_mmap+0x148>
    80203abe:	54fd                	li	s1,-1
    80203ac0:	b7cd                	j	80203aa2 <sys_mmap+0x148>
  v->start = va;
    80203ac2:	00191793          	slli	a5,s2,0x1
    80203ac6:	97ca                	add	a5,a5,s2
    80203ac8:	0792                	slli	a5,a5,0x4
    80203aca:	97ce                	add	a5,a5,s3
    80203acc:	46a7b823          	sd	a0,1136(a5)
  v->end   = va + len;
    80203ad0:	fc043683          	ld	a3,-64(s0)
    80203ad4:	96aa                	add	a3,a3,a0
    80203ad6:	46d7bc23          	sd	a3,1144(a5)
  v->prot  = prot;
    80203ada:	fbc42683          	lw	a3,-68(s0)
    80203ade:	48d7a023          	sw	a3,1152(a5)
  v->flags = flags;
    80203ae2:	48e7a223          	sw	a4,1156(a5)
  v->offset = offset;
    80203ae6:	fb042703          	lw	a4,-80(s0)
    80203aea:	48e7b823          	sd	a4,1168(a5)
    80203aee:	4501                	li	a0,0
    80203af0:	bf69                	j	80203a8a <sys_mmap+0x130>

0000000080203af2 <sys_munmap>:

uint64
sys_munmap(void)
{
    80203af2:	7139                	addi	sp,sp,-64
    80203af4:	fc06                	sd	ra,56(sp)
    80203af6:	f822                	sd	s0,48(sp)
    80203af8:	f426                	sd	s1,40(sp)
    80203afa:	f04a                	sd	s2,32(sp)
    80203afc:	ec4e                	sd	s3,24(sp)
    80203afe:	e852                	sd	s4,16(sp)
    80203b00:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203b02:	ffffe097          	auipc	ra,0xffffe
    80203b06:	0cc080e7          	jalr	204(ra) # 80201bce <myproc>
    80203b0a:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203b0c:	fc840593          	addi	a1,s0,-56
    80203b10:	4501                	li	a0,0
    80203b12:	fffff097          	auipc	ra,0xfffff
    80203b16:	60c080e7          	jalr	1548(ra) # 8020311e <argaddr>
    return -1;
    80203b1a:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203b1c:	0c054963          	bltz	a0,80203bee <sys_munmap+0xfc>
    80203b20:	fc440593          	addi	a1,s0,-60
    80203b24:	4505                	li	a0,1
    80203b26:	fffff097          	auipc	ra,0xfffff
    80203b2a:	596080e7          	jalr	1430(ra) # 802030bc <argint>
    80203b2e:	0c054963          	bltz	a0,80203c00 <sys_munmap+0x10e>

  if (addr % PGSIZE != 0)
    80203b32:	fc843503          	ld	a0,-56(s0)
    80203b36:	03451793          	slli	a5,a0,0x34
    80203b3a:	0347d993          	srli	s3,a5,0x34
    80203b3e:	e3f9                	bnez	a5,80203c04 <sys_munmap+0x112>
    return -1;
  len = PGROUNDUP(len);
    80203b40:	fc442783          	lw	a5,-60(s0)
    80203b44:	6685                	lui	a3,0x1
    80203b46:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203b48:	9ebd                	addw	a3,a3,a5
    80203b4a:	77fd                	lui	a5,0xfffff
    80203b4c:	8efd                	and	a3,a3,a5
    80203b4e:	2681                	sext.w	a3,a3
    80203b50:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203b54:	cec9                	beqz	a3,80203bee <sys_munmap+0xfc>
    80203b56:	46890793          	addi	a5,s2,1128
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203b5a:	4481                	li	s1,0
    80203b5c:	45c1                	li	a1,16
    80203b5e:	a031                	j	80203b6a <sys_munmap+0x78>
    80203b60:	2485                	addiw	s1,s1,1
    80203b62:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc3030>
    80203b66:	08b48363          	beq	s1,a1,80203bec <sys_munmap+0xfa>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203b6a:	4398                	lw	a4,0(a5)
    80203b6c:	db75                	beqz	a4,80203b60 <sys_munmap+0x6e>
    80203b6e:	6798                	ld	a4,8(a5)
    80203b70:	fee518e3          	bne	a0,a4,80203b60 <sys_munmap+0x6e>
    80203b74:	6b90                	ld	a2,16(a5)
    80203b76:	40e60733          	sub	a4,a2,a4
    80203b7a:	fed713e3          	bne	a4,a3,80203b60 <sys_munmap+0x6e>
    struct vma *v = &p->vmas[i];
    80203b7e:	00149a13          	slli	s4,s1,0x1
    80203b82:	009a05b3          	add	a1,s4,s1
    80203b86:	0592                	slli	a1,a1,0x4
    80203b88:	46858593          	addi	a1,a1,1128
      vma_writeback(p, v);    // 写回共享映射
    80203b8c:	95ca                	add	a1,a1,s2
    80203b8e:	854a                	mv	a0,s2
    80203b90:	ffffe097          	auipc	ra,0xffffe
    80203b94:	cc2080e7          	jalr	-830(ra) # 80201852 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203b98:	9a26                	add	s4,s4,s1
    80203b9a:	0a12                	slli	s4,s4,0x4
    80203b9c:	9a4a                	add	s4,s4,s2
    80203b9e:	484a2683          	lw	a3,1156(s4)
    80203ba2:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203ba6:	fc442783          	lw	a5,-60(s0)
    80203baa:	41f7d61b          	sraiw	a2,a5,0x1f
    80203bae:	0146561b          	srliw	a2,a2,0x14
    80203bb2:	9e3d                	addw	a2,a2,a5
    80203bb4:	8a85                	andi	a3,a3,1
    80203bb6:	40c6561b          	sraiw	a2,a2,0xc
    80203bba:	fc843583          	ld	a1,-56(s0)
    80203bbe:	05093503          	ld	a0,80(s2)
    80203bc2:	ffffd097          	auipc	ra,0xffffd
    80203bc6:	260080e7          	jalr	608(ra) # 80200e22 <vmunmap>

      if (v->vm_file) {
    80203bca:	488a3503          	ld	a0,1160(s4)
    80203bce:	c519                	beqz	a0,80203bdc <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203bd0:	00000097          	auipc	ra,0x0
    80203bd4:	558080e7          	jalr	1368(ra) # 80204128 <fileclose>
        v->vm_file = 0;
    80203bd8:	480a3423          	sd	zero,1160(s4)
      }
      v->valid = 0;
    80203bdc:	00149793          	slli	a5,s1,0x1
    80203be0:	97a6                	add	a5,a5,s1
    80203be2:	0792                	slli	a5,a5,0x4
    80203be4:	993e                	add	s2,s2,a5
    80203be6:	46092423          	sw	zero,1128(s2)
      return 0;
    80203bea:	a011                	j	80203bee <sys_munmap+0xfc>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203bec:	59fd                	li	s3,-1
}
    80203bee:	854e                	mv	a0,s3
    80203bf0:	70e2                	ld	ra,56(sp)
    80203bf2:	7442                	ld	s0,48(sp)
    80203bf4:	74a2                	ld	s1,40(sp)
    80203bf6:	7902                	ld	s2,32(sp)
    80203bf8:	69e2                	ld	s3,24(sp)
    80203bfa:	6a42                	ld	s4,16(sp)
    80203bfc:	6121                	addi	sp,sp,64
    80203bfe:	8082                	ret
    return -1;
    80203c00:	59fd                	li	s3,-1
    80203c02:	b7f5                	j	80203bee <sys_munmap+0xfc>
    return -1;
    80203c04:	59fd                	li	s3,-1
    80203c06:	b7e5                	j	80203bee <sys_munmap+0xfc>

0000000080203c08 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203c08:	7139                	addi	sp,sp,-64
    80203c0a:	fc06                	sd	ra,56(sp)
    80203c0c:	f822                	sd	s0,48(sp)
    80203c0e:	f426                	sd	s1,40(sp)
    80203c10:	f04a                	sd	s2,32(sp)
    80203c12:	ec4e                	sd	s3,24(sp)
    80203c14:	e852                	sd	s4,16(sp)
    80203c16:	e456                	sd	s5,8(sp)
    80203c18:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203c1a:	00007597          	auipc	a1,0x7
    80203c1e:	04e58593          	addi	a1,a1,78 # 8020ac68 <digits+0x8e8>
    80203c22:	00029517          	auipc	a0,0x29
    80203c26:	7ae50513          	addi	a0,a0,1966 # 8022d3d0 <bcache>
    80203c2a:	ffffd097          	auipc	ra,0xffffd
    80203c2e:	a58080e7          	jalr	-1448(ra) # 80200682 <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203c32:	0002d797          	auipc	a5,0x2d
    80203c36:	79e78793          	addi	a5,a5,1950 # 802313d0 <bcache+0x4000>
    80203c3a:	0002e717          	auipc	a4,0x2e
    80203c3e:	dfe70713          	addi	a4,a4,-514 # 80231a38 <bcache+0x4668>
    80203c42:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203c46:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203c4a:	00029497          	auipc	s1,0x29
    80203c4e:	79e48493          	addi	s1,s1,1950 # 8022d3e8 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203c52:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203c54:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203c56:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203c58:	00007a97          	auipc	s5,0x7
    80203c5c:	018a8a93          	addi	s5,s5,24 # 8020ac70 <digits+0x8f0>
    b->refcnt = 0;
    80203c60:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203c64:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203c68:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203c6c:	6b893783          	ld	a5,1720(s2)
    80203c70:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203c72:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203c76:	85d6                	mv	a1,s5
    80203c78:	01048513          	addi	a0,s1,16
    80203c7c:	00000097          	auipc	ra,0x0
    80203c80:	26e080e7          	jalr	622(ra) # 80203eea <initsleeplock>
    bcache.head.next->prev = b;
    80203c84:	6b893783          	ld	a5,1720(s2)
    80203c88:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203c8a:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203c8e:	25848493          	addi	s1,s1,600
    80203c92:	fd3497e3          	bne	s1,s3,80203c60 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203c96:	70e2                	ld	ra,56(sp)
    80203c98:	7442                	ld	s0,48(sp)
    80203c9a:	74a2                	ld	s1,40(sp)
    80203c9c:	7902                	ld	s2,32(sp)
    80203c9e:	69e2                	ld	s3,24(sp)
    80203ca0:	6a42                	ld	s4,16(sp)
    80203ca2:	6aa2                	ld	s5,8(sp)
    80203ca4:	6121                	addi	sp,sp,64
    80203ca6:	8082                	ret

0000000080203ca8 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203ca8:	7179                	addi	sp,sp,-48
    80203caa:	f406                	sd	ra,40(sp)
    80203cac:	f022                	sd	s0,32(sp)
    80203cae:	ec26                	sd	s1,24(sp)
    80203cb0:	e84a                	sd	s2,16(sp)
    80203cb2:	e44e                	sd	s3,8(sp)
    80203cb4:	1800                	addi	s0,sp,48
    80203cb6:	892a                	mv	s2,a0
    80203cb8:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203cba:	00029517          	auipc	a0,0x29
    80203cbe:	71650513          	addi	a0,a0,1814 # 8022d3d0 <bcache>
    80203cc2:	ffffd097          	auipc	ra,0xffffd
    80203cc6:	a04080e7          	jalr	-1532(ra) # 802006c6 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203cca:	0002e497          	auipc	s1,0x2e
    80203cce:	dbe4b483          	ld	s1,-578(s1) # 80231a88 <bcache+0x46b8>
    80203cd2:	0002e797          	auipc	a5,0x2e
    80203cd6:	d6678793          	addi	a5,a5,-666 # 80231a38 <bcache+0x4668>
    80203cda:	02f48f63          	beq	s1,a5,80203d18 <bread+0x70>
    80203cde:	873e                	mv	a4,a5
    80203ce0:	a021                	j	80203ce8 <bread+0x40>
    80203ce2:	68a4                	ld	s1,80(s1)
    80203ce4:	02e48a63          	beq	s1,a4,80203d18 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80203ce8:	449c                	lw	a5,8(s1)
    80203cea:	ff279ce3          	bne	a5,s2,80203ce2 <bread+0x3a>
    80203cee:	44dc                	lw	a5,12(s1)
    80203cf0:	ff3799e3          	bne	a5,s3,80203ce2 <bread+0x3a>
      b->refcnt++;
    80203cf4:	40bc                	lw	a5,64(s1)
    80203cf6:	2785                	addiw	a5,a5,1
    80203cf8:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203cfa:	00029517          	auipc	a0,0x29
    80203cfe:	6d650513          	addi	a0,a0,1750 # 8022d3d0 <bcache>
    80203d02:	ffffd097          	auipc	ra,0xffffd
    80203d06:	a18080e7          	jalr	-1512(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203d0a:	01048513          	addi	a0,s1,16
    80203d0e:	00000097          	auipc	ra,0x0
    80203d12:	216080e7          	jalr	534(ra) # 80203f24 <acquiresleep>
      return b;
    80203d16:	a8b9                	j	80203d74 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203d18:	0002e497          	auipc	s1,0x2e
    80203d1c:	d684b483          	ld	s1,-664(s1) # 80231a80 <bcache+0x46b0>
    80203d20:	0002e797          	auipc	a5,0x2e
    80203d24:	d1878793          	addi	a5,a5,-744 # 80231a38 <bcache+0x4668>
    80203d28:	00f48863          	beq	s1,a5,80203d38 <bread+0x90>
    80203d2c:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203d2e:	40bc                	lw	a5,64(s1)
    80203d30:	cf81                	beqz	a5,80203d48 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203d32:	64a4                	ld	s1,72(s1)
    80203d34:	fee49de3          	bne	s1,a4,80203d2e <bread+0x86>
  panic("bget: no buffers");
    80203d38:	00007517          	auipc	a0,0x7
    80203d3c:	f4050513          	addi	a0,a0,-192 # 8020ac78 <digits+0x8f8>
    80203d40:	ffffc097          	auipc	ra,0xffffc
    80203d44:	404080e7          	jalr	1028(ra) # 80200144 <panic>
      b->dev = dev;
    80203d48:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203d4c:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203d50:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203d54:	4785                	li	a5,1
    80203d56:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203d58:	00029517          	auipc	a0,0x29
    80203d5c:	67850513          	addi	a0,a0,1656 # 8022d3d0 <bcache>
    80203d60:	ffffd097          	auipc	ra,0xffffd
    80203d64:	9ba080e7          	jalr	-1606(ra) # 8020071a <release>
      acquiresleep(&b->lock);
    80203d68:	01048513          	addi	a0,s1,16
    80203d6c:	00000097          	auipc	ra,0x0
    80203d70:	1b8080e7          	jalr	440(ra) # 80203f24 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203d74:	409c                	lw	a5,0(s1)
    80203d76:	cb89                	beqz	a5,80203d88 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203d78:	8526                	mv	a0,s1
    80203d7a:	70a2                	ld	ra,40(sp)
    80203d7c:	7402                	ld	s0,32(sp)
    80203d7e:	64e2                	ld	s1,24(sp)
    80203d80:	6942                	ld	s2,16(sp)
    80203d82:	69a2                	ld	s3,8(sp)
    80203d84:	6145                	addi	sp,sp,48
    80203d86:	8082                	ret
    disk_read(b);
    80203d88:	8526                	mv	a0,s1
    80203d8a:	00003097          	auipc	ra,0x3
    80203d8e:	8a8080e7          	jalr	-1880(ra) # 80206632 <disk_read>
    b->valid = 1;
    80203d92:	4785                	li	a5,1
    80203d94:	c09c                	sw	a5,0(s1)
  return b;
    80203d96:	b7cd                	j	80203d78 <bread+0xd0>

0000000080203d98 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80203d98:	1101                	addi	sp,sp,-32
    80203d9a:	ec06                	sd	ra,24(sp)
    80203d9c:	e822                	sd	s0,16(sp)
    80203d9e:	e426                	sd	s1,8(sp)
    80203da0:	1000                	addi	s0,sp,32
    80203da2:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203da4:	0541                	addi	a0,a0,16
    80203da6:	00000097          	auipc	ra,0x0
    80203daa:	218080e7          	jalr	536(ra) # 80203fbe <holdingsleep>
    80203dae:	c919                	beqz	a0,80203dc4 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80203db0:	8526                	mv	a0,s1
    80203db2:	00003097          	auipc	ra,0x3
    80203db6:	89a080e7          	jalr	-1894(ra) # 8020664c <disk_write>
}
    80203dba:	60e2                	ld	ra,24(sp)
    80203dbc:	6442                	ld	s0,16(sp)
    80203dbe:	64a2                	ld	s1,8(sp)
    80203dc0:	6105                	addi	sp,sp,32
    80203dc2:	8082                	ret
    panic("bwrite");
    80203dc4:	00007517          	auipc	a0,0x7
    80203dc8:	ecc50513          	addi	a0,a0,-308 # 8020ac90 <digits+0x910>
    80203dcc:	ffffc097          	auipc	ra,0xffffc
    80203dd0:	378080e7          	jalr	888(ra) # 80200144 <panic>

0000000080203dd4 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80203dd4:	1101                	addi	sp,sp,-32
    80203dd6:	ec06                	sd	ra,24(sp)
    80203dd8:	e822                	sd	s0,16(sp)
    80203dda:	e426                	sd	s1,8(sp)
    80203ddc:	e04a                	sd	s2,0(sp)
    80203dde:	1000                	addi	s0,sp,32
    80203de0:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203de2:	01050913          	addi	s2,a0,16
    80203de6:	854a                	mv	a0,s2
    80203de8:	00000097          	auipc	ra,0x0
    80203dec:	1d6080e7          	jalr	470(ra) # 80203fbe <holdingsleep>
    80203df0:	c92d                	beqz	a0,80203e62 <brelse+0x8e>
    panic("brelse");

  releasesleep(&b->lock);
    80203df2:	854a                	mv	a0,s2
    80203df4:	00000097          	auipc	ra,0x0
    80203df8:	186080e7          	jalr	390(ra) # 80203f7a <releasesleep>

  acquire(&bcache.lock);
    80203dfc:	00029517          	auipc	a0,0x29
    80203e00:	5d450513          	addi	a0,a0,1492 # 8022d3d0 <bcache>
    80203e04:	ffffd097          	auipc	ra,0xffffd
    80203e08:	8c2080e7          	jalr	-1854(ra) # 802006c6 <acquire>
  b->refcnt--;
    80203e0c:	40bc                	lw	a5,64(s1)
    80203e0e:	37fd                	addiw	a5,a5,-1
    80203e10:	0007871b          	sext.w	a4,a5
    80203e14:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80203e16:	eb05                	bnez	a4,80203e46 <brelse+0x72>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80203e18:	68bc                	ld	a5,80(s1)
    80203e1a:	64b8                	ld	a4,72(s1)
    80203e1c:	e7b8                	sd	a4,72(a5)
    b->prev->next = b->next;
    80203e1e:	64bc                	ld	a5,72(s1)
    80203e20:	68b8                	ld	a4,80(s1)
    80203e22:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80203e24:	0002d797          	auipc	a5,0x2d
    80203e28:	5ac78793          	addi	a5,a5,1452 # 802313d0 <bcache+0x4000>
    80203e2c:	6b87b703          	ld	a4,1720(a5)
    80203e30:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80203e32:	0002e717          	auipc	a4,0x2e
    80203e36:	c0670713          	addi	a4,a4,-1018 # 80231a38 <bcache+0x4668>
    80203e3a:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80203e3c:	6b87b703          	ld	a4,1720(a5)
    80203e40:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203e42:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203e46:	00029517          	auipc	a0,0x29
    80203e4a:	58a50513          	addi	a0,a0,1418 # 8022d3d0 <bcache>
    80203e4e:	ffffd097          	auipc	ra,0xffffd
    80203e52:	8cc080e7          	jalr	-1844(ra) # 8020071a <release>
}
    80203e56:	60e2                	ld	ra,24(sp)
    80203e58:	6442                	ld	s0,16(sp)
    80203e5a:	64a2                	ld	s1,8(sp)
    80203e5c:	6902                	ld	s2,0(sp)
    80203e5e:	6105                	addi	sp,sp,32
    80203e60:	8082                	ret
    panic("brelse");
    80203e62:	00007517          	auipc	a0,0x7
    80203e66:	e3650513          	addi	a0,a0,-458 # 8020ac98 <digits+0x918>
    80203e6a:	ffffc097          	auipc	ra,0xffffc
    80203e6e:	2da080e7          	jalr	730(ra) # 80200144 <panic>

0000000080203e72 <bpin>:

void
bpin(struct buf *b) {
    80203e72:	1101                	addi	sp,sp,-32
    80203e74:	ec06                	sd	ra,24(sp)
    80203e76:	e822                	sd	s0,16(sp)
    80203e78:	e426                	sd	s1,8(sp)
    80203e7a:	1000                	addi	s0,sp,32
    80203e7c:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203e7e:	00029517          	auipc	a0,0x29
    80203e82:	55250513          	addi	a0,a0,1362 # 8022d3d0 <bcache>
    80203e86:	ffffd097          	auipc	ra,0xffffd
    80203e8a:	840080e7          	jalr	-1984(ra) # 802006c6 <acquire>
  b->refcnt++;
    80203e8e:	40bc                	lw	a5,64(s1)
    80203e90:	2785                	addiw	a5,a5,1
    80203e92:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203e94:	00029517          	auipc	a0,0x29
    80203e98:	53c50513          	addi	a0,a0,1340 # 8022d3d0 <bcache>
    80203e9c:	ffffd097          	auipc	ra,0xffffd
    80203ea0:	87e080e7          	jalr	-1922(ra) # 8020071a <release>
}
    80203ea4:	60e2                	ld	ra,24(sp)
    80203ea6:	6442                	ld	s0,16(sp)
    80203ea8:	64a2                	ld	s1,8(sp)
    80203eaa:	6105                	addi	sp,sp,32
    80203eac:	8082                	ret

0000000080203eae <bunpin>:

void
bunpin(struct buf *b) {
    80203eae:	1101                	addi	sp,sp,-32
    80203eb0:	ec06                	sd	ra,24(sp)
    80203eb2:	e822                	sd	s0,16(sp)
    80203eb4:	e426                	sd	s1,8(sp)
    80203eb6:	1000                	addi	s0,sp,32
    80203eb8:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203eba:	00029517          	auipc	a0,0x29
    80203ebe:	51650513          	addi	a0,a0,1302 # 8022d3d0 <bcache>
    80203ec2:	ffffd097          	auipc	ra,0xffffd
    80203ec6:	804080e7          	jalr	-2044(ra) # 802006c6 <acquire>
  b->refcnt--;
    80203eca:	40bc                	lw	a5,64(s1)
    80203ecc:	37fd                	addiw	a5,a5,-1
    80203ece:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203ed0:	00029517          	auipc	a0,0x29
    80203ed4:	50050513          	addi	a0,a0,1280 # 8022d3d0 <bcache>
    80203ed8:	ffffd097          	auipc	ra,0xffffd
    80203edc:	842080e7          	jalr	-1982(ra) # 8020071a <release>
}
    80203ee0:	60e2                	ld	ra,24(sp)
    80203ee2:	6442                	ld	s0,16(sp)
    80203ee4:	64a2                	ld	s1,8(sp)
    80203ee6:	6105                	addi	sp,sp,32
    80203ee8:	8082                	ret

0000000080203eea <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80203eea:	1101                	addi	sp,sp,-32
    80203eec:	ec06                	sd	ra,24(sp)
    80203eee:	e822                	sd	s0,16(sp)
    80203ef0:	e426                	sd	s1,8(sp)
    80203ef2:	e04a                	sd	s2,0(sp)
    80203ef4:	1000                	addi	s0,sp,32
    80203ef6:	84aa                	mv	s1,a0
    80203ef8:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80203efa:	00007597          	auipc	a1,0x7
    80203efe:	da658593          	addi	a1,a1,-602 # 8020aca0 <digits+0x920>
    80203f02:	0521                	addi	a0,a0,8
    80203f04:	ffffc097          	auipc	ra,0xffffc
    80203f08:	77e080e7          	jalr	1918(ra) # 80200682 <initlock>
  lk->name = name;
    80203f0c:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80203f10:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203f14:	0204a423          	sw	zero,40(s1)
}
    80203f18:	60e2                	ld	ra,24(sp)
    80203f1a:	6442                	ld	s0,16(sp)
    80203f1c:	64a2                	ld	s1,8(sp)
    80203f1e:	6902                	ld	s2,0(sp)
    80203f20:	6105                	addi	sp,sp,32
    80203f22:	8082                	ret

0000000080203f24 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80203f24:	1101                	addi	sp,sp,-32
    80203f26:	ec06                	sd	ra,24(sp)
    80203f28:	e822                	sd	s0,16(sp)
    80203f2a:	e426                	sd	s1,8(sp)
    80203f2c:	e04a                	sd	s2,0(sp)
    80203f2e:	1000                	addi	s0,sp,32
    80203f30:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203f32:	00850913          	addi	s2,a0,8
    80203f36:	854a                	mv	a0,s2
    80203f38:	ffffc097          	auipc	ra,0xffffc
    80203f3c:	78e080e7          	jalr	1934(ra) # 802006c6 <acquire>
  while (lk->locked) {
    80203f40:	409c                	lw	a5,0(s1)
    80203f42:	cb89                	beqz	a5,80203f54 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80203f44:	85ca                	mv	a1,s2
    80203f46:	8526                	mv	a0,s1
    80203f48:	ffffe097          	auipc	ra,0xffffe
    80203f4c:	594080e7          	jalr	1428(ra) # 802024dc <sleep>
  while (lk->locked) {
    80203f50:	409c                	lw	a5,0(s1)
    80203f52:	fbed                	bnez	a5,80203f44 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80203f54:	4785                	li	a5,1
    80203f56:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80203f58:	ffffe097          	auipc	ra,0xffffe
    80203f5c:	c76080e7          	jalr	-906(ra) # 80201bce <myproc>
    80203f60:	5d1c                	lw	a5,56(a0)
    80203f62:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80203f64:	854a                	mv	a0,s2
    80203f66:	ffffc097          	auipc	ra,0xffffc
    80203f6a:	7b4080e7          	jalr	1972(ra) # 8020071a <release>
}
    80203f6e:	60e2                	ld	ra,24(sp)
    80203f70:	6442                	ld	s0,16(sp)
    80203f72:	64a2                	ld	s1,8(sp)
    80203f74:	6902                	ld	s2,0(sp)
    80203f76:	6105                	addi	sp,sp,32
    80203f78:	8082                	ret

0000000080203f7a <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80203f7a:	1101                	addi	sp,sp,-32
    80203f7c:	ec06                	sd	ra,24(sp)
    80203f7e:	e822                	sd	s0,16(sp)
    80203f80:	e426                	sd	s1,8(sp)
    80203f82:	e04a                	sd	s2,0(sp)
    80203f84:	1000                	addi	s0,sp,32
    80203f86:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203f88:	00850913          	addi	s2,a0,8
    80203f8c:	854a                	mv	a0,s2
    80203f8e:	ffffc097          	auipc	ra,0xffffc
    80203f92:	738080e7          	jalr	1848(ra) # 802006c6 <acquire>
  lk->locked = 0;
    80203f96:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203f9a:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80203f9e:	8526                	mv	a0,s1
    80203fa0:	ffffe097          	auipc	ra,0xffffe
    80203fa4:	6b8080e7          	jalr	1720(ra) # 80202658 <wakeup>
  release(&lk->lk);
    80203fa8:	854a                	mv	a0,s2
    80203faa:	ffffc097          	auipc	ra,0xffffc
    80203fae:	770080e7          	jalr	1904(ra) # 8020071a <release>
}
    80203fb2:	60e2                	ld	ra,24(sp)
    80203fb4:	6442                	ld	s0,16(sp)
    80203fb6:	64a2                	ld	s1,8(sp)
    80203fb8:	6902                	ld	s2,0(sp)
    80203fba:	6105                	addi	sp,sp,32
    80203fbc:	8082                	ret

0000000080203fbe <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80203fbe:	7179                	addi	sp,sp,-48
    80203fc0:	f406                	sd	ra,40(sp)
    80203fc2:	f022                	sd	s0,32(sp)
    80203fc4:	ec26                	sd	s1,24(sp)
    80203fc6:	e84a                	sd	s2,16(sp)
    80203fc8:	e44e                	sd	s3,8(sp)
    80203fca:	1800                	addi	s0,sp,48
    80203fcc:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80203fce:	00850913          	addi	s2,a0,8
    80203fd2:	854a                	mv	a0,s2
    80203fd4:	ffffc097          	auipc	ra,0xffffc
    80203fd8:	6f2080e7          	jalr	1778(ra) # 802006c6 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80203fdc:	409c                	lw	a5,0(s1)
    80203fde:	ef99                	bnez	a5,80203ffc <holdingsleep+0x3e>
    80203fe0:	4481                	li	s1,0
  release(&lk->lk);
    80203fe2:	854a                	mv	a0,s2
    80203fe4:	ffffc097          	auipc	ra,0xffffc
    80203fe8:	736080e7          	jalr	1846(ra) # 8020071a <release>
  return r;
}
    80203fec:	8526                	mv	a0,s1
    80203fee:	70a2                	ld	ra,40(sp)
    80203ff0:	7402                	ld	s0,32(sp)
    80203ff2:	64e2                	ld	s1,24(sp)
    80203ff4:	6942                	ld	s2,16(sp)
    80203ff6:	69a2                	ld	s3,8(sp)
    80203ff8:	6145                	addi	sp,sp,48
    80203ffa:	8082                	ret
  r = lk->locked && (lk->pid == myproc()->pid);
    80203ffc:	0284a983          	lw	s3,40(s1)
    80204000:	ffffe097          	auipc	ra,0xffffe
    80204004:	bce080e7          	jalr	-1074(ra) # 80201bce <myproc>
    80204008:	5d04                	lw	s1,56(a0)
    8020400a:	413484b3          	sub	s1,s1,s3
    8020400e:	0014b493          	seqz	s1,s1
    80204012:	bfc1                	j	80203fe2 <holdingsleep+0x24>

0000000080204014 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80204014:	1101                	addi	sp,sp,-32
    80204016:	ec06                	sd	ra,24(sp)
    80204018:	e822                	sd	s0,16(sp)
    8020401a:	e426                	sd	s1,8(sp)
    8020401c:	e04a                	sd	s2,0(sp)
    8020401e:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80204020:	00007597          	auipc	a1,0x7
    80204024:	c9058593          	addi	a1,a1,-880 # 8020acb0 <digits+0x930>
    80204028:	0002e517          	auipc	a0,0x2e
    8020402c:	d0850513          	addi	a0,a0,-760 # 80231d30 <ftable>
    80204030:	ffffc097          	auipc	ra,0xffffc
    80204034:	652080e7          	jalr	1618(ra) # 80200682 <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204038:	0002e497          	auipc	s1,0x2e
    8020403c:	d1048493          	addi	s1,s1,-752 # 80231d48 <ftable+0x18>
    80204040:	0002f917          	auipc	s2,0x2f
    80204044:	ca890913          	addi	s2,s2,-856 # 80232ce8 <mounts>
    memset(f, 0, sizeof(struct file));
    80204048:	02800613          	li	a2,40
    8020404c:	4581                	li	a1,0
    8020404e:	8526                	mv	a0,s1
    80204050:	ffffc097          	auipc	ra,0xffffc
    80204054:	712080e7          	jalr	1810(ra) # 80200762 <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204058:	02848493          	addi	s1,s1,40
    8020405c:	ff2496e3          	bne	s1,s2,80204048 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80204060:	60e2                	ld	ra,24(sp)
    80204062:	6442                	ld	s0,16(sp)
    80204064:	64a2                	ld	s1,8(sp)
    80204066:	6902                	ld	s2,0(sp)
    80204068:	6105                	addi	sp,sp,32
    8020406a:	8082                	ret

000000008020406c <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    8020406c:	1101                	addi	sp,sp,-32
    8020406e:	ec06                	sd	ra,24(sp)
    80204070:	e822                	sd	s0,16(sp)
    80204072:	e426                	sd	s1,8(sp)
    80204074:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80204076:	0002e517          	auipc	a0,0x2e
    8020407a:	cba50513          	addi	a0,a0,-838 # 80231d30 <ftable>
    8020407e:	ffffc097          	auipc	ra,0xffffc
    80204082:	648080e7          	jalr	1608(ra) # 802006c6 <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204086:	0002e497          	auipc	s1,0x2e
    8020408a:	cc248493          	addi	s1,s1,-830 # 80231d48 <ftable+0x18>
    8020408e:	0002f717          	auipc	a4,0x2f
    80204092:	c5a70713          	addi	a4,a4,-934 # 80232ce8 <mounts>
    if(f->ref == 0){
    80204096:	40dc                	lw	a5,4(s1)
    80204098:	cf99                	beqz	a5,802040b6 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020409a:	02848493          	addi	s1,s1,40
    8020409e:	fee49ce3          	bne	s1,a4,80204096 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802040a2:	0002e517          	auipc	a0,0x2e
    802040a6:	c8e50513          	addi	a0,a0,-882 # 80231d30 <ftable>
    802040aa:	ffffc097          	auipc	ra,0xffffc
    802040ae:	670080e7          	jalr	1648(ra) # 8020071a <release>
  return NULL;
    802040b2:	4481                	li	s1,0
    802040b4:	a819                	j	802040ca <filealloc+0x5e>
      f->ref = 1;
    802040b6:	4785                	li	a5,1
    802040b8:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    802040ba:	0002e517          	auipc	a0,0x2e
    802040be:	c7650513          	addi	a0,a0,-906 # 80231d30 <ftable>
    802040c2:	ffffc097          	auipc	ra,0xffffc
    802040c6:	658080e7          	jalr	1624(ra) # 8020071a <release>
}
    802040ca:	8526                	mv	a0,s1
    802040cc:	60e2                	ld	ra,24(sp)
    802040ce:	6442                	ld	s0,16(sp)
    802040d0:	64a2                	ld	s1,8(sp)
    802040d2:	6105                	addi	sp,sp,32
    802040d4:	8082                	ret

00000000802040d6 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    802040d6:	1101                	addi	sp,sp,-32
    802040d8:	ec06                	sd	ra,24(sp)
    802040da:	e822                	sd	s0,16(sp)
    802040dc:	e426                	sd	s1,8(sp)
    802040de:	1000                	addi	s0,sp,32
    802040e0:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    802040e2:	0002e517          	auipc	a0,0x2e
    802040e6:	c4e50513          	addi	a0,a0,-946 # 80231d30 <ftable>
    802040ea:	ffffc097          	auipc	ra,0xffffc
    802040ee:	5dc080e7          	jalr	1500(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    802040f2:	40dc                	lw	a5,4(s1)
    802040f4:	02f05263          	blez	a5,80204118 <filedup+0x42>
    panic("filedup");
  f->ref++;
    802040f8:	2785                	addiw	a5,a5,1
    802040fa:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    802040fc:	0002e517          	auipc	a0,0x2e
    80204100:	c3450513          	addi	a0,a0,-972 # 80231d30 <ftable>
    80204104:	ffffc097          	auipc	ra,0xffffc
    80204108:	616080e7          	jalr	1558(ra) # 8020071a <release>
  return f;
}
    8020410c:	8526                	mv	a0,s1
    8020410e:	60e2                	ld	ra,24(sp)
    80204110:	6442                	ld	s0,16(sp)
    80204112:	64a2                	ld	s1,8(sp)
    80204114:	6105                	addi	sp,sp,32
    80204116:	8082                	ret
    panic("filedup");
    80204118:	00007517          	auipc	a0,0x7
    8020411c:	ba050513          	addi	a0,a0,-1120 # 8020acb8 <digits+0x938>
    80204120:	ffffc097          	auipc	ra,0xffffc
    80204124:	024080e7          	jalr	36(ra) # 80200144 <panic>

0000000080204128 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80204128:	7139                	addi	sp,sp,-64
    8020412a:	fc06                	sd	ra,56(sp)
    8020412c:	f822                	sd	s0,48(sp)
    8020412e:	f426                	sd	s1,40(sp)
    80204130:	f04a                	sd	s2,32(sp)
    80204132:	ec4e                	sd	s3,24(sp)
    80204134:	e852                	sd	s4,16(sp)
    80204136:	e456                	sd	s5,8(sp)
    80204138:	0080                	addi	s0,sp,64
    8020413a:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    8020413c:	0002e517          	auipc	a0,0x2e
    80204140:	bf450513          	addi	a0,a0,-1036 # 80231d30 <ftable>
    80204144:	ffffc097          	auipc	ra,0xffffc
    80204148:	582080e7          	jalr	1410(ra) # 802006c6 <acquire>
  if(f->ref < 1)
    8020414c:	40dc                	lw	a5,4(s1)
    8020414e:	04f05863          	blez	a5,8020419e <fileclose+0x76>
    panic("fileclose");
  if(--f->ref > 0){
    80204152:	37fd                	addiw	a5,a5,-1
    80204154:	0007871b          	sext.w	a4,a5
    80204158:	c0dc                	sw	a5,4(s1)
    8020415a:	04e04a63          	bgtz	a4,802041ae <fileclose+0x86>
    release(&ftable.lock);
    return;
  }
  ff = *f;
    8020415e:	0004a903          	lw	s2,0(s1)
    80204162:	0094ca03          	lbu	s4,9(s1)
    80204166:	0104b983          	ld	s3,16(s1)
    8020416a:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    8020416e:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80204172:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80204176:	0002e517          	auipc	a0,0x2e
    8020417a:	bba50513          	addi	a0,a0,-1094 # 80231d30 <ftable>
    8020417e:	ffffc097          	auipc	ra,0xffffc
    80204182:	59c080e7          	jalr	1436(ra) # 8020071a <release>

  if(ff.type == FD_PIPE){
    80204186:	4785                	li	a5,1
    80204188:	04f90463          	beq	s2,a5,802041d0 <fileclose+0xa8>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    8020418c:	4789                	li	a5,2
    8020418e:	02f91863          	bne	s2,a5,802041be <fileclose+0x96>
    eput(ff.ep);
    80204192:	8556                	mv	a0,s5
    80204194:	00003097          	auipc	ra,0x3
    80204198:	6be080e7          	jalr	1726(ra) # 80207852 <eput>
    8020419c:	a00d                	j	802041be <fileclose+0x96>
    panic("fileclose");
    8020419e:	00007517          	auipc	a0,0x7
    802041a2:	b2250513          	addi	a0,a0,-1246 # 8020acc0 <digits+0x940>
    802041a6:	ffffc097          	auipc	ra,0xffffc
    802041aa:	f9e080e7          	jalr	-98(ra) # 80200144 <panic>
    release(&ftable.lock);
    802041ae:	0002e517          	auipc	a0,0x2e
    802041b2:	b8250513          	addi	a0,a0,-1150 # 80231d30 <ftable>
    802041b6:	ffffc097          	auipc	ra,0xffffc
    802041ba:	564080e7          	jalr	1380(ra) # 8020071a <release>
  } else if (ff.type == FD_DEVICE) {

  }
}
    802041be:	70e2                	ld	ra,56(sp)
    802041c0:	7442                	ld	s0,48(sp)
    802041c2:	74a2                	ld	s1,40(sp)
    802041c4:	7902                	ld	s2,32(sp)
    802041c6:	69e2                	ld	s3,24(sp)
    802041c8:	6a42                	ld	s4,16(sp)
    802041ca:	6aa2                	ld	s5,8(sp)
    802041cc:	6121                	addi	sp,sp,64
    802041ce:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    802041d0:	85d2                	mv	a1,s4
    802041d2:	854e                	mv	a0,s3
    802041d4:	00000097          	auipc	ra,0x0
    802041d8:	3bc080e7          	jalr	956(ra) # 80204590 <pipeclose>
    802041dc:	b7cd                	j	802041be <fileclose+0x96>

00000000802041de <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    802041de:	4118                	lw	a4,0(a0)
    802041e0:	4789                	li	a5,2
    802041e2:	04f71e63          	bne	a4,a5,8020423e <filestat+0x60>
{
    802041e6:	7171                	addi	sp,sp,-176
    802041e8:	f506                	sd	ra,168(sp)
    802041ea:	f122                	sd	s0,160(sp)
    802041ec:	ed26                	sd	s1,152(sp)
    802041ee:	e94a                	sd	s2,144(sp)
    802041f0:	e54e                	sd	s3,136(sp)
    802041f2:	1900                	addi	s0,sp,176
    802041f4:	84aa                	mv	s1,a0
    802041f6:	892e                	mv	s2,a1
    elock(f->ep);
    802041f8:	6d08                	ld	a0,24(a0)
    802041fa:	00003097          	auipc	ra,0x3
    802041fe:	5d4080e7          	jalr	1492(ra) # 802077ce <elock>
    estat(f->ep, &st);
    80204202:	f5840993          	addi	s3,s0,-168
    80204206:	85ce                	mv	a1,s3
    80204208:	6c88                	ld	a0,24(s1)
    8020420a:	00003097          	auipc	ra,0x3
    8020420e:	780080e7          	jalr	1920(ra) # 8020798a <estat>
    eunlock(f->ep);
    80204212:	6c88                	ld	a0,24(s1)
    80204214:	00003097          	auipc	ra,0x3
    80204218:	5f0080e7          	jalr	1520(ra) # 80207804 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    8020421c:	07800613          	li	a2,120
    80204220:	85ce                	mv	a1,s3
    80204222:	854a                	mv	a0,s2
    80204224:	ffffd097          	auipc	ra,0xffffd
    80204228:	164080e7          	jalr	356(ra) # 80201388 <copyout2>
    8020422c:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204230:	70aa                	ld	ra,168(sp)
    80204232:	740a                	ld	s0,160(sp)
    80204234:	64ea                	ld	s1,152(sp)
    80204236:	694a                	ld	s2,144(sp)
    80204238:	69aa                	ld	s3,136(sp)
    8020423a:	614d                	addi	sp,sp,176
    8020423c:	8082                	ret
  return -1;
    8020423e:	557d                	li	a0,-1
}
    80204240:	8082                	ret

0000000080204242 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204242:	7179                	addi	sp,sp,-48
    80204244:	f406                	sd	ra,40(sp)
    80204246:	f022                	sd	s0,32(sp)
    80204248:	ec26                	sd	s1,24(sp)
    8020424a:	e84a                	sd	s2,16(sp)
    8020424c:	e44e                	sd	s3,8(sp)
    8020424e:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80204250:	00854783          	lbu	a5,8(a0)
    80204254:	c3d5                	beqz	a5,802042f8 <fileread+0xb6>
    80204256:	84aa                	mv	s1,a0
    80204258:	89ae                	mv	s3,a1
    8020425a:	8932                	mv	s2,a2
    return -1;

  switch (f->type) {
    8020425c:	411c                	lw	a5,0(a0)
    8020425e:	4709                	li	a4,2
    80204260:	06e78263          	beq	a5,a4,802042c4 <fileread+0x82>
    80204264:	470d                	li	a4,3
    80204266:	02e78b63          	beq	a5,a4,8020429c <fileread+0x5a>
    8020426a:	4705                	li	a4,1
    8020426c:	00e78a63          	beq	a5,a4,80204280 <fileread+0x3e>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
            f->off += r;
        eunlock(f->ep);
        break;
    default:
      panic("fileread");
    80204270:	00007517          	auipc	a0,0x7
    80204274:	a6050513          	addi	a0,a0,-1440 # 8020acd0 <digits+0x950>
    80204278:	ffffc097          	auipc	ra,0xffffc
    8020427c:	ecc080e7          	jalr	-308(ra) # 80200144 <panic>
        r = piperead(f->pipe, addr, n);
    80204280:	6908                	ld	a0,16(a0)
    80204282:	00000097          	auipc	ra,0x0
    80204286:	482080e7          	jalr	1154(ra) # 80204704 <piperead>
    8020428a:	892a                	mv	s2,a0
  }

  return r;
}
    8020428c:	854a                	mv	a0,s2
    8020428e:	70a2                	ld	ra,40(sp)
    80204290:	7402                	ld	s0,32(sp)
    80204292:	64e2                	ld	s1,24(sp)
    80204294:	6942                	ld	s2,16(sp)
    80204296:	69a2                	ld	s3,8(sp)
    80204298:	6145                	addi	sp,sp,48
    8020429a:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    8020429c:	02451783          	lh	a5,36(a0)
    802042a0:	03079693          	slli	a3,a5,0x30
    802042a4:	92c1                	srli	a3,a3,0x30
    802042a6:	4725                	li	a4,9
    802042a8:	04d76a63          	bltu	a4,a3,802042fc <fileread+0xba>
    802042ac:	0792                	slli	a5,a5,0x4
    802042ae:	0002e717          	auipc	a4,0x2e
    802042b2:	9e270713          	addi	a4,a4,-1566 # 80231c90 <devsw>
    802042b6:	97ba                	add	a5,a5,a4
    802042b8:	639c                	ld	a5,0(a5)
    802042ba:	c3b9                	beqz	a5,80204300 <fileread+0xbe>
        r = devsw[f->major].read(1, addr, n);
    802042bc:	4505                	li	a0,1
    802042be:	9782                	jalr	a5
    802042c0:	892a                	mv	s2,a0
        break;
    802042c2:	b7e9                	j	8020428c <fileread+0x4a>
        elock(f->ep);
    802042c4:	6d08                	ld	a0,24(a0)
    802042c6:	00003097          	auipc	ra,0x3
    802042ca:	508080e7          	jalr	1288(ra) # 802077ce <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    802042ce:	874a                	mv	a4,s2
    802042d0:	5094                	lw	a3,32(s1)
    802042d2:	864e                	mv	a2,s3
    802042d4:	4585                	li	a1,1
    802042d6:	6c88                	ld	a0,24(s1)
    802042d8:	00003097          	auipc	ra,0x3
    802042dc:	bf2080e7          	jalr	-1038(ra) # 80206eca <eread>
    802042e0:	892a                	mv	s2,a0
    802042e2:	00a05563          	blez	a0,802042ec <fileread+0xaa>
            f->off += r;
    802042e6:	509c                	lw	a5,32(s1)
    802042e8:	9fa9                	addw	a5,a5,a0
    802042ea:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    802042ec:	6c88                	ld	a0,24(s1)
    802042ee:	00003097          	auipc	ra,0x3
    802042f2:	516080e7          	jalr	1302(ra) # 80207804 <eunlock>
        break;
    802042f6:	bf59                	j	8020428c <fileread+0x4a>
    return -1;
    802042f8:	597d                	li	s2,-1
    802042fa:	bf49                	j	8020428c <fileread+0x4a>
          return -1;
    802042fc:	597d                	li	s2,-1
    802042fe:	b779                	j	8020428c <fileread+0x4a>
    80204300:	597d                	li	s2,-1
    80204302:	b769                	j	8020428c <fileread+0x4a>

0000000080204304 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80204304:	7179                	addi	sp,sp,-48
    80204306:	f406                	sd	ra,40(sp)
    80204308:	f022                	sd	s0,32(sp)
    8020430a:	ec26                	sd	s1,24(sp)
    8020430c:	e84a                	sd	s2,16(sp)
    8020430e:	e44e                	sd	s3,8(sp)
    80204310:	e052                	sd	s4,0(sp)
    80204312:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80204314:	00954783          	lbu	a5,9(a0)
    80204318:	cbc5                	beqz	a5,802043c8 <filewrite+0xc4>
    8020431a:	84aa                	mv	s1,a0
    8020431c:	892e                	mv	s2,a1
    8020431e:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80204320:	411c                	lw	a5,0(a0)
    80204322:	4705                	li	a4,1
    80204324:	04e78963          	beq	a5,a4,80204376 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80204328:	470d                	li	a4,3
    8020432a:	04e78d63          	beq	a5,a4,80204384 <filewrite+0x80>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    8020432e:	4709                	li	a4,2
    80204330:	08e79463          	bne	a5,a4,802043b8 <filewrite+0xb4>
    elock(f->ep);
    80204334:	6d08                	ld	a0,24(a0)
    80204336:	00003097          	auipc	ra,0x3
    8020433a:	498080e7          	jalr	1176(ra) # 802077ce <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020433e:	00098a1b          	sext.w	s4,s3
    80204342:	8752                	mv	a4,s4
    80204344:	5094                	lw	a3,32(s1)
    80204346:	864a                	mv	a2,s2
    80204348:	4585                	li	a1,1
    8020434a:	6c88                	ld	a0,24(s1)
    8020434c:	00003097          	auipc	ra,0x3
    80204350:	c76080e7          	jalr	-906(ra) # 80206fc2 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80204354:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80204356:	05350b63          	beq	a0,s3,802043ac <filewrite+0xa8>
    }
    eunlock(f->ep);
    8020435a:	6c88                	ld	a0,24(s1)
    8020435c:	00003097          	auipc	ra,0x3
    80204360:	4a8080e7          	jalr	1192(ra) # 80207804 <eunlock>
  } else {
    panic("filewrite");
  }

  return ret;
}
    80204364:	854a                	mv	a0,s2
    80204366:	70a2                	ld	ra,40(sp)
    80204368:	7402                	ld	s0,32(sp)
    8020436a:	64e2                	ld	s1,24(sp)
    8020436c:	6942                	ld	s2,16(sp)
    8020436e:	69a2                	ld	s3,8(sp)
    80204370:	6a02                	ld	s4,0(sp)
    80204372:	6145                	addi	sp,sp,48
    80204374:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80204376:	6908                	ld	a0,16(a0)
    80204378:	00000097          	auipc	ra,0x0
    8020437c:	288080e7          	jalr	648(ra) # 80204600 <pipewrite>
    80204380:	892a                	mv	s2,a0
    80204382:	b7cd                	j	80204364 <filewrite+0x60>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80204384:	02451783          	lh	a5,36(a0)
    80204388:	03079693          	slli	a3,a5,0x30
    8020438c:	92c1                	srli	a3,a3,0x30
    8020438e:	4725                	li	a4,9
    80204390:	02d76e63          	bltu	a4,a3,802043cc <filewrite+0xc8>
    80204394:	0792                	slli	a5,a5,0x4
    80204396:	0002e717          	auipc	a4,0x2e
    8020439a:	8fa70713          	addi	a4,a4,-1798 # 80231c90 <devsw>
    8020439e:	97ba                	add	a5,a5,a4
    802043a0:	679c                	ld	a5,8(a5)
    802043a2:	c79d                	beqz	a5,802043d0 <filewrite+0xcc>
    ret = devsw[f->major].write(1, addr, n);
    802043a4:	4505                	li	a0,1
    802043a6:	9782                	jalr	a5
    802043a8:	892a                	mv	s2,a0
    802043aa:	bf6d                	j	80204364 <filewrite+0x60>
      f->off += n;
    802043ac:	509c                	lw	a5,32(s1)
    802043ae:	014787bb          	addw	a5,a5,s4
    802043b2:	d09c                	sw	a5,32(s1)
      ret = n;
    802043b4:	894e                	mv	s2,s3
    802043b6:	b755                	j	8020435a <filewrite+0x56>
    panic("filewrite");
    802043b8:	00007517          	auipc	a0,0x7
    802043bc:	92850513          	addi	a0,a0,-1752 # 8020ace0 <digits+0x960>
    802043c0:	ffffc097          	auipc	ra,0xffffc
    802043c4:	d84080e7          	jalr	-636(ra) # 80200144 <panic>
    return -1;
    802043c8:	597d                	li	s2,-1
    802043ca:	bf69                	j	80204364 <filewrite+0x60>
      return -1;
    802043cc:	597d                	li	s2,-1
    802043ce:	bf59                	j	80204364 <filewrite+0x60>
    802043d0:	597d                	li	s2,-1
    802043d2:	bf49                	j	80204364 <filewrite+0x60>

00000000802043d4 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802043d4:	00854783          	lbu	a5,8(a0)
    802043d8:	cfe9                	beqz	a5,802044b2 <dirnext+0xde>
{
    802043da:	dd010113          	addi	sp,sp,-560
    802043de:	22113423          	sd	ra,552(sp)
    802043e2:	22813023          	sd	s0,544(sp)
    802043e6:	20913c23          	sd	s1,536(sp)
    802043ea:	21213823          	sd	s2,528(sp)
    802043ee:	21313423          	sd	s3,520(sp)
    802043f2:	21413023          	sd	s4,512(sp)
    802043f6:	ffd6                	sd	s5,504(sp)
    802043f8:	1c00                	addi	s0,sp,560
    802043fa:	84aa                	mv	s1,a0
    802043fc:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802043fe:	6d18                	ld	a4,24(a0)
    80204400:	10074783          	lbu	a5,256(a4)
    80204404:	8bc1                	andi	a5,a5,16
    return -1;
    80204406:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204408:	e38d                	bnez	a5,8020442a <dirnext+0x56>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    8020440a:	22813083          	ld	ra,552(sp)
    8020440e:	22013403          	ld	s0,544(sp)
    80204412:	21813483          	ld	s1,536(sp)
    80204416:	21013903          	ld	s2,528(sp)
    8020441a:	20813983          	ld	s3,520(sp)
    8020441e:	20013a03          	ld	s4,512(sp)
    80204422:	7afe                	ld	s5,504(sp)
    80204424:	23010113          	addi	sp,sp,560
    80204428:	8082                	ret
  int count = 0;
    8020442a:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    8020442e:	853a                	mv	a0,a4
    80204430:	00003097          	auipc	ra,0x3
    80204434:	39e080e7          	jalr	926(ra) # 802077ce <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204438:	ddc40a13          	addi	s4,s0,-548
    8020443c:	e5840993          	addi	s3,s0,-424
    80204440:	a801                	j	80204450 <dirnext+0x7c>
    f->off += count * 32;
    80204442:	ddc42783          	lw	a5,-548(s0)
    80204446:	0057979b          	slliw	a5,a5,0x5
    8020444a:	5098                	lw	a4,32(s1)
    8020444c:	9fb9                	addw	a5,a5,a4
    8020444e:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204450:	86d2                	mv	a3,s4
    80204452:	5090                	lw	a2,32(s1)
    80204454:	85ce                	mv	a1,s3
    80204456:	6c88                	ld	a0,24(s1)
    80204458:	00003097          	auipc	ra,0x3
    8020445c:	560080e7          	jalr	1376(ra) # 802079b8 <enext>
    80204460:	892a                	mv	s2,a0
    80204462:	d165                	beqz	a0,80204442 <dirnext+0x6e>
  eunlock(f->ep);
    80204464:	6c88                	ld	a0,24(s1)
    80204466:	00003097          	auipc	ra,0x3
    8020446a:	39e080e7          	jalr	926(ra) # 80207804 <eunlock>
  if (ret == -1)
    8020446e:	57fd                	li	a5,-1
    return 0;
    80204470:	4501                	li	a0,0
  if (ret == -1)
    80204472:	f8f90ce3          	beq	s2,a5,8020440a <dirnext+0x36>
  f->off += count * 32;
    80204476:	ddc42783          	lw	a5,-548(s0)
    8020447a:	0057979b          	slliw	a5,a5,0x5
    8020447e:	5098                	lw	a4,32(s1)
    80204480:	9fb9                	addw	a5,a5,a4
    80204482:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80204484:	de040493          	addi	s1,s0,-544
    80204488:	85a6                	mv	a1,s1
    8020448a:	e5840513          	addi	a0,s0,-424
    8020448e:	00003097          	auipc	ra,0x3
    80204492:	4fc080e7          	jalr	1276(ra) # 8020798a <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80204496:	07800613          	li	a2,120
    8020449a:	85a6                	mv	a1,s1
    8020449c:	8556                	mv	a0,s5
    8020449e:	ffffd097          	auipc	ra,0xffffd
    802044a2:	eea080e7          	jalr	-278(ra) # 80201388 <copyout2>
    return -1;
    802044a6:	fff54513          	not	a0,a0
    802044aa:	957d                	srai	a0,a0,0x3f
    802044ac:	8909                	andi	a0,a0,2
    802044ae:	157d                	addi	a0,a0,-1
    802044b0:	bfa9                	j	8020440a <dirnext+0x36>
    return -1;
    802044b2:	557d                	li	a0,-1
    802044b4:	8082                	ret

00000000802044b6 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    802044b6:	7179                	addi	sp,sp,-48
    802044b8:	f406                	sd	ra,40(sp)
    802044ba:	f022                	sd	s0,32(sp)
    802044bc:	ec26                	sd	s1,24(sp)
    802044be:	e84a                	sd	s2,16(sp)
    802044c0:	e44e                	sd	s3,8(sp)
    802044c2:	e052                	sd	s4,0(sp)
    802044c4:	1800                	addi	s0,sp,48
    802044c6:	84aa                	mv	s1,a0
    802044c8:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    802044ca:	0005b023          	sd	zero,0(a1)
    802044ce:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    802044d2:	00000097          	auipc	ra,0x0
    802044d6:	b9a080e7          	jalr	-1126(ra) # 8020406c <filealloc>
    802044da:	e088                	sd	a0,0(s1)
    802044dc:	c551                	beqz	a0,80204568 <pipealloc+0xb2>
    802044de:	00000097          	auipc	ra,0x0
    802044e2:	b8e080e7          	jalr	-1138(ra) # 8020406c <filealloc>
    802044e6:	00aa3023          	sd	a0,0(s4)
    802044ea:	c92d                	beqz	a0,8020455c <pipealloc+0xa6>
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    802044ec:	ffffc097          	auipc	ra,0xffffc
    802044f0:	06e080e7          	jalr	110(ra) # 8020055a <kalloc>
    802044f4:	892a                	mv	s2,a0
    802044f6:	c125                	beqz	a0,80204556 <pipealloc+0xa0>
    goto bad;
  pi->readopen = 1;
    802044f8:	4985                	li	s3,1
    802044fa:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    802044fe:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204502:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204506:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    8020450a:	00006597          	auipc	a1,0x6
    8020450e:	46e58593          	addi	a1,a1,1134 # 8020a978 <digits+0x5f8>
    80204512:	ffffc097          	auipc	ra,0xffffc
    80204516:	170080e7          	jalr	368(ra) # 80200682 <initlock>
  (*f0)->type = FD_PIPE;
    8020451a:	609c                	ld	a5,0(s1)
    8020451c:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204520:	609c                	ld	a5,0(s1)
    80204522:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204526:	609c                	ld	a5,0(s1)
    80204528:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    8020452c:	609c                	ld	a5,0(s1)
    8020452e:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204532:	000a3783          	ld	a5,0(s4)
    80204536:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    8020453a:	000a3783          	ld	a5,0(s4)
    8020453e:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204542:	000a3783          	ld	a5,0(s4)
    80204546:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    8020454a:	000a3783          	ld	a5,0(s4)
    8020454e:	0127b823          	sd	s2,16(a5)
  return 0;
    80204552:	4501                	li	a0,0
    80204554:	a025                	j	8020457c <pipealloc+0xc6>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80204556:	6088                	ld	a0,0(s1)
    80204558:	e501                	bnez	a0,80204560 <pipealloc+0xaa>
    8020455a:	a039                	j	80204568 <pipealloc+0xb2>
    8020455c:	6088                	ld	a0,0(s1)
    8020455e:	c51d                	beqz	a0,8020458c <pipealloc+0xd6>
    fileclose(*f0);
    80204560:	00000097          	auipc	ra,0x0
    80204564:	bc8080e7          	jalr	-1080(ra) # 80204128 <fileclose>
  if(*f1)
    80204568:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    8020456c:	557d                	li	a0,-1
  if(*f1)
    8020456e:	c799                	beqz	a5,8020457c <pipealloc+0xc6>
    fileclose(*f1);
    80204570:	853e                	mv	a0,a5
    80204572:	00000097          	auipc	ra,0x0
    80204576:	bb6080e7          	jalr	-1098(ra) # 80204128 <fileclose>
  return -1;
    8020457a:	557d                	li	a0,-1
}
    8020457c:	70a2                	ld	ra,40(sp)
    8020457e:	7402                	ld	s0,32(sp)
    80204580:	64e2                	ld	s1,24(sp)
    80204582:	6942                	ld	s2,16(sp)
    80204584:	69a2                	ld	s3,8(sp)
    80204586:	6a02                	ld	s4,0(sp)
    80204588:	6145                	addi	sp,sp,48
    8020458a:	8082                	ret
  return -1;
    8020458c:	557d                	li	a0,-1
    8020458e:	b7fd                	j	8020457c <pipealloc+0xc6>

0000000080204590 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80204590:	1101                	addi	sp,sp,-32
    80204592:	ec06                	sd	ra,24(sp)
    80204594:	e822                	sd	s0,16(sp)
    80204596:	e426                	sd	s1,8(sp)
    80204598:	e04a                	sd	s2,0(sp)
    8020459a:	1000                	addi	s0,sp,32
    8020459c:	84aa                	mv	s1,a0
    8020459e:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802045a0:	ffffc097          	auipc	ra,0xffffc
    802045a4:	126080e7          	jalr	294(ra) # 802006c6 <acquire>
  if(writable){
    802045a8:	02090d63          	beqz	s2,802045e2 <pipeclose+0x52>
    pi->writeopen = 0;
    802045ac:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    802045b0:	21848513          	addi	a0,s1,536
    802045b4:	ffffe097          	auipc	ra,0xffffe
    802045b8:	0a4080e7          	jalr	164(ra) # 80202658 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    802045bc:	2204b783          	ld	a5,544(s1)
    802045c0:	eb95                	bnez	a5,802045f4 <pipeclose+0x64>
    release(&pi->lock);
    802045c2:	8526                	mv	a0,s1
    802045c4:	ffffc097          	auipc	ra,0xffffc
    802045c8:	156080e7          	jalr	342(ra) # 8020071a <release>
    kfree((char*)pi);
    802045cc:	8526                	mv	a0,s1
    802045ce:	ffffc097          	auipc	ra,0xffffc
    802045d2:	e72080e7          	jalr	-398(ra) # 80200440 <kfree>
  } else
    release(&pi->lock);
}
    802045d6:	60e2                	ld	ra,24(sp)
    802045d8:	6442                	ld	s0,16(sp)
    802045da:	64a2                	ld	s1,8(sp)
    802045dc:	6902                	ld	s2,0(sp)
    802045de:	6105                	addi	sp,sp,32
    802045e0:	8082                	ret
    pi->readopen = 0;
    802045e2:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    802045e6:	21c48513          	addi	a0,s1,540
    802045ea:	ffffe097          	auipc	ra,0xffffe
    802045ee:	06e080e7          	jalr	110(ra) # 80202658 <wakeup>
    802045f2:	b7e9                	j	802045bc <pipeclose+0x2c>
    release(&pi->lock);
    802045f4:	8526                	mv	a0,s1
    802045f6:	ffffc097          	auipc	ra,0xffffc
    802045fa:	124080e7          	jalr	292(ra) # 8020071a <release>
}
    802045fe:	bfe1                	j	802045d6 <pipeclose+0x46>

0000000080204600 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204600:	7159                	addi	sp,sp,-112
    80204602:	f486                	sd	ra,104(sp)
    80204604:	f0a2                	sd	s0,96(sp)
    80204606:	eca6                	sd	s1,88(sp)
    80204608:	e8ca                	sd	s2,80(sp)
    8020460a:	e4ce                	sd	s3,72(sp)
    8020460c:	e0d2                	sd	s4,64(sp)
    8020460e:	fc56                	sd	s5,56(sp)
    80204610:	f85a                	sd	s6,48(sp)
    80204612:	f45e                	sd	s7,40(sp)
    80204614:	f062                	sd	s8,32(sp)
    80204616:	ec66                	sd	s9,24(sp)
    80204618:	1880                	addi	s0,sp,112
    8020461a:	84aa                	mv	s1,a0
    8020461c:	8b2e                	mv	s6,a1
    8020461e:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204620:	ffffd097          	auipc	ra,0xffffd
    80204624:	5ae080e7          	jalr	1454(ra) # 80201bce <myproc>
    80204628:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020462a:	8526                	mv	a0,s1
    8020462c:	ffffc097          	auipc	ra,0xffffc
    80204630:	09a080e7          	jalr	154(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    80204634:	09505763          	blez	s5,802046c2 <pipewrite+0xc2>
    80204638:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    8020463a:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    8020463e:	21c48993          	addi	s3,s1,540
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204642:	f9f40c93          	addi	s9,s0,-97
    80204646:	5c7d                	li	s8,-1
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204648:	2184a783          	lw	a5,536(s1)
    8020464c:	21c4a703          	lw	a4,540(s1)
    80204650:	2007879b          	addiw	a5,a5,512
    80204654:	02f71b63          	bne	a4,a5,8020468a <pipewrite+0x8a>
      if(pi->readopen == 0 || pr->killed){
    80204658:	2204a783          	lw	a5,544(s1)
    8020465c:	c3c1                	beqz	a5,802046dc <pipewrite+0xdc>
    8020465e:	03092783          	lw	a5,48(s2)
    80204662:	efad                	bnez	a5,802046dc <pipewrite+0xdc>
      wakeup(&pi->nread);
    80204664:	8552                	mv	a0,s4
    80204666:	ffffe097          	auipc	ra,0xffffe
    8020466a:	ff2080e7          	jalr	-14(ra) # 80202658 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    8020466e:	85a6                	mv	a1,s1
    80204670:	854e                	mv	a0,s3
    80204672:	ffffe097          	auipc	ra,0xffffe
    80204676:	e6a080e7          	jalr	-406(ra) # 802024dc <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    8020467a:	2184a783          	lw	a5,536(s1)
    8020467e:	21c4a703          	lw	a4,540(s1)
    80204682:	2007879b          	addiw	a5,a5,512
    80204686:	fcf709e3          	beq	a4,a5,80204658 <pipewrite+0x58>
    if(copyin2(&ch, addr + i, 1) == -1)
    8020468a:	4605                	li	a2,1
    8020468c:	85da                	mv	a1,s6
    8020468e:	8566                	mv	a0,s9
    80204690:	ffffd097          	auipc	ra,0xffffd
    80204694:	dc4080e7          	jalr	-572(ra) # 80201454 <copyin2>
    80204698:	03850663          	beq	a0,s8,802046c4 <pipewrite+0xc4>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    8020469c:	21c4a783          	lw	a5,540(s1)
    802046a0:	0017871b          	addiw	a4,a5,1
    802046a4:	20e4ae23          	sw	a4,540(s1)
    802046a8:	1ff7f793          	andi	a5,a5,511
    802046ac:	97a6                	add	a5,a5,s1
    802046ae:	f9f44703          	lbu	a4,-97(s0)
    802046b2:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    802046b6:	2b85                	addiw	s7,s7,1
    802046b8:	0b05                	addi	s6,s6,1
    802046ba:	f97a97e3          	bne	s5,s7,80204648 <pipewrite+0x48>
    802046be:	8bd6                	mv	s7,s5
    802046c0:	a011                	j	802046c4 <pipewrite+0xc4>
    802046c2:	4b81                	li	s7,0
  }
  wakeup(&pi->nread);
    802046c4:	21848513          	addi	a0,s1,536
    802046c8:	ffffe097          	auipc	ra,0xffffe
    802046cc:	f90080e7          	jalr	-112(ra) # 80202658 <wakeup>
  release(&pi->lock);
    802046d0:	8526                	mv	a0,s1
    802046d2:	ffffc097          	auipc	ra,0xffffc
    802046d6:	048080e7          	jalr	72(ra) # 8020071a <release>
  return i;
    802046da:	a039                	j	802046e8 <pipewrite+0xe8>
        release(&pi->lock);
    802046dc:	8526                	mv	a0,s1
    802046de:	ffffc097          	auipc	ra,0xffffc
    802046e2:	03c080e7          	jalr	60(ra) # 8020071a <release>
        return -1;
    802046e6:	5bfd                	li	s7,-1
}
    802046e8:	855e                	mv	a0,s7
    802046ea:	70a6                	ld	ra,104(sp)
    802046ec:	7406                	ld	s0,96(sp)
    802046ee:	64e6                	ld	s1,88(sp)
    802046f0:	6946                	ld	s2,80(sp)
    802046f2:	69a6                	ld	s3,72(sp)
    802046f4:	6a06                	ld	s4,64(sp)
    802046f6:	7ae2                	ld	s5,56(sp)
    802046f8:	7b42                	ld	s6,48(sp)
    802046fa:	7ba2                	ld	s7,40(sp)
    802046fc:	7c02                	ld	s8,32(sp)
    802046fe:	6ce2                	ld	s9,24(sp)
    80204700:	6165                	addi	sp,sp,112
    80204702:	8082                	ret

0000000080204704 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204704:	715d                	addi	sp,sp,-80
    80204706:	e486                	sd	ra,72(sp)
    80204708:	e0a2                	sd	s0,64(sp)
    8020470a:	fc26                	sd	s1,56(sp)
    8020470c:	f84a                	sd	s2,48(sp)
    8020470e:	f44e                	sd	s3,40(sp)
    80204710:	f052                	sd	s4,32(sp)
    80204712:	ec56                	sd	s5,24(sp)
    80204714:	e85a                	sd	s6,16(sp)
    80204716:	0880                	addi	s0,sp,80
    80204718:	84aa                	mv	s1,a0
    8020471a:	892e                	mv	s2,a1
    8020471c:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    8020471e:	ffffd097          	auipc	ra,0xffffd
    80204722:	4b0080e7          	jalr	1200(ra) # 80201bce <myproc>
    80204726:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204728:	8526                	mv	a0,s1
    8020472a:	ffffc097          	auipc	ra,0xffffc
    8020472e:	f9c080e7          	jalr	-100(ra) # 802006c6 <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204732:	2184a703          	lw	a4,536(s1)
    80204736:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020473a:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020473e:	02f71463          	bne	a4,a5,80204766 <piperead+0x62>
    80204742:	2244a783          	lw	a5,548(s1)
    80204746:	c385                	beqz	a5,80204766 <piperead+0x62>
    if(pr->killed){
    80204748:	0309a783          	lw	a5,48(s3)
    8020474c:	ebc1                	bnez	a5,802047dc <piperead+0xd8>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020474e:	85a6                	mv	a1,s1
    80204750:	8556                	mv	a0,s5
    80204752:	ffffe097          	auipc	ra,0xffffe
    80204756:	d8a080e7          	jalr	-630(ra) # 802024dc <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020475a:	2184a703          	lw	a4,536(s1)
    8020475e:	21c4a783          	lw	a5,540(s1)
    80204762:	fef700e3          	beq	a4,a5,80204742 <piperead+0x3e>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204766:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204768:	fbf40b13          	addi	s6,s0,-65
    8020476c:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8020476e:	05405163          	blez	s4,802047b0 <piperead+0xac>
    if(pi->nread == pi->nwrite)
    80204772:	2184a783          	lw	a5,536(s1)
    80204776:	21c4a703          	lw	a4,540(s1)
    8020477a:	02f70b63          	beq	a4,a5,802047b0 <piperead+0xac>
    ch = pi->data[pi->nread++ % PIPESIZE];
    8020477e:	0017871b          	addiw	a4,a5,1
    80204782:	20e4ac23          	sw	a4,536(s1)
    80204786:	1ff7f793          	andi	a5,a5,511
    8020478a:	97a6                	add	a5,a5,s1
    8020478c:	0187c783          	lbu	a5,24(a5)
    80204790:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204794:	4605                	li	a2,1
    80204796:	85da                	mv	a1,s6
    80204798:	854a                	mv	a0,s2
    8020479a:	ffffd097          	auipc	ra,0xffffd
    8020479e:	bee080e7          	jalr	-1042(ra) # 80201388 <copyout2>
    802047a2:	01550763          	beq	a0,s5,802047b0 <piperead+0xac>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802047a6:	2985                	addiw	s3,s3,1
    802047a8:	0905                	addi	s2,s2,1
    802047aa:	fd3a14e3          	bne	s4,s3,80204772 <piperead+0x6e>
    802047ae:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    802047b0:	21c48513          	addi	a0,s1,540
    802047b4:	ffffe097          	auipc	ra,0xffffe
    802047b8:	ea4080e7          	jalr	-348(ra) # 80202658 <wakeup>
  release(&pi->lock);
    802047bc:	8526                	mv	a0,s1
    802047be:	ffffc097          	auipc	ra,0xffffc
    802047c2:	f5c080e7          	jalr	-164(ra) # 8020071a <release>
  return i;
}
    802047c6:	854e                	mv	a0,s3
    802047c8:	60a6                	ld	ra,72(sp)
    802047ca:	6406                	ld	s0,64(sp)
    802047cc:	74e2                	ld	s1,56(sp)
    802047ce:	7942                	ld	s2,48(sp)
    802047d0:	79a2                	ld	s3,40(sp)
    802047d2:	7a02                	ld	s4,32(sp)
    802047d4:	6ae2                	ld	s5,24(sp)
    802047d6:	6b42                	ld	s6,16(sp)
    802047d8:	6161                	addi	sp,sp,80
    802047da:	8082                	ret
      release(&pi->lock);
    802047dc:	8526                	mv	a0,s1
    802047de:	ffffc097          	auipc	ra,0xffffc
    802047e2:	f3c080e7          	jalr	-196(ra) # 8020071a <release>
      return -1;
    802047e6:	59fd                	li	s3,-1
    802047e8:	bff9                	j	802047c6 <piperead+0xc2>

00000000802047ea <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    802047ea:	dc010113          	addi	sp,sp,-576
    802047ee:	22113c23          	sd	ra,568(sp)
    802047f2:	22813823          	sd	s0,560(sp)
    802047f6:	22913423          	sd	s1,552(sp)
    802047fa:	23213023          	sd	s2,544(sp)
    802047fe:	21313c23          	sd	s3,536(sp)
    80204802:	21413823          	sd	s4,528(sp)
    80204806:	21513423          	sd	s5,520(sp)
    8020480a:	21613023          	sd	s6,512(sp)
    8020480e:	ffde                	sd	s7,504(sp)
    80204810:	fbe2                	sd	s8,496(sp)
    80204812:	f7e6                	sd	s9,488(sp)
    80204814:	f3ea                	sd	s10,480(sp)
    80204816:	efee                	sd	s11,472(sp)
    80204818:	0480                	addi	s0,sp,576
    8020481a:	892a                	mv	s2,a0
    8020481c:	dca43423          	sd	a0,-568(s0)
    80204820:	dcb43c23          	sd	a1,-552(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204824:	ffffd097          	auipc	ra,0xffffd
    80204828:	3aa080e7          	jalr	938(ra) # 80201bce <myproc>
    8020482c:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    8020482e:	ffffc097          	auipc	ra,0xffffc
    80204832:	d2c080e7          	jalr	-724(ra) # 8020055a <kalloc>
    80204836:	2c050763          	beqz	a0,80204b04 <exec+0x31a>
    8020483a:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    8020483c:	6605                	lui	a2,0x1
    8020483e:	6cac                	ld	a1,88(s1)
    80204840:	ffffc097          	auipc	ra,0xffffc
    80204844:	f7e080e7          	jalr	-130(ra) # 802007be <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204848:	000b3023          	sd	zero,0(s6)
    8020484c:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204850:	854a                	mv	a0,s2
    80204852:	00004097          	auipc	ra,0x4
    80204856:	820080e7          	jalr	-2016(ra) # 80208072 <ename>
    8020485a:	8a2a                	mv	s4,a0
    8020485c:	3c050b63          	beqz	a0,80204c32 <exec+0x448>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204860:	00003097          	auipc	ra,0x3
    80204864:	f6e080e7          	jalr	-146(ra) # 802077ce <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204868:	04000713          	li	a4,64
    8020486c:	4681                	li	a3,0
    8020486e:	e4840613          	addi	a2,s0,-440
    80204872:	4581                	li	a1,0
    80204874:	8552                	mv	a0,s4
    80204876:	00002097          	auipc	ra,0x2
    8020487a:	654080e7          	jalr	1620(ra) # 80206eca <eread>
    8020487e:	04000793          	li	a5,64
    80204882:	00f51a63          	bne	a0,a5,80204896 <exec+0xac>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204886:	e4842703          	lw	a4,-440(s0)
    8020488a:	464c47b7          	lui	a5,0x464c4
    8020488e:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204892:	00f70963          	beq	a4,a5,802048a4 <exec+0xba>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204896:	4581                	li	a1,0
    80204898:	855a                	mv	a0,s6
    8020489a:	ffffd097          	auipc	ra,0xffffd
    8020489e:	dda080e7          	jalr	-550(ra) # 80201674 <kvmfree>
  if(ep){
    802048a2:	a471                	j	80204b2e <exec+0x344>
  if((pagetable = proc_pagetable(p)) == NULL)
    802048a4:	8526                	mv	a0,s1
    802048a6:	ffffd097          	auipc	ra,0xffffd
    802048aa:	40c080e7          	jalr	1036(ra) # 80201cb2 <proc_pagetable>
    802048ae:	dea43c23          	sd	a0,-520(s0)
    802048b2:	d175                	beqz	a0,80204896 <exec+0xac>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802048b4:	e6842783          	lw	a5,-408(s0)
    802048b8:	e8045703          	lhu	a4,-384(s0)
    802048bc:	cb3d                	beqz	a4,80204932 <exec+0x148>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802048be:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802048c0:	de043823          	sd	zero,-528(s0)
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802048c4:	e1040713          	addi	a4,s0,-496
    802048c8:	dce43823          	sd	a4,-560(s0)
    if(ph.vaddr % PGSIZE != 0)
    802048cc:	6a85                	lui	s5,0x1
    802048ce:	fffa8713          	addi	a4,s5,-1 # fff <_entry-0x801ff001>
    802048d2:	dce43023          	sd	a4,-576(s0)
  for(i = 0; i < sz; i += PGSIZE){
    802048d6:	6d85                	lui	s11,0x1
    802048d8:	7d7d                	lui	s10,0xfffff
    802048da:	acf1                	j	80204bb6 <exec+0x3cc>
      panic("loadseg: address should exist");
    802048dc:	00006517          	auipc	a0,0x6
    802048e0:	41450513          	addi	a0,a0,1044 # 8020acf0 <digits+0x970>
    802048e4:	ffffc097          	auipc	ra,0xffffc
    802048e8:	860080e7          	jalr	-1952(ra) # 80200144 <panic>
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    802048ec:	874a                	mv	a4,s2
    802048ee:	009c86bb          	addw	a3,s9,s1
    802048f2:	4581                	li	a1,0
    802048f4:	8552                	mv	a0,s4
    802048f6:	00002097          	auipc	ra,0x2
    802048fa:	5d4080e7          	jalr	1492(ra) # 80206eca <eread>
    802048fe:	2501                	sext.w	a0,a0
    80204900:	20a91663          	bne	s2,a0,80204b0c <exec+0x322>
  for(i = 0; i < sz; i += PGSIZE){
    80204904:	009d84bb          	addw	s1,s11,s1
    80204908:	013d09bb          	addw	s3,s10,s3
    8020490c:	2974f563          	bgeu	s1,s7,80204b96 <exec+0x3ac>
    pa = walkaddr(pagetable, va + i);
    80204910:	02049593          	slli	a1,s1,0x20
    80204914:	9181                	srli	a1,a1,0x20
    80204916:	95e2                	add	a1,a1,s8
    80204918:	df843503          	ld	a0,-520(s0)
    8020491c:	ffffc097          	auipc	ra,0xffffc
    80204920:	292080e7          	jalr	658(ra) # 80200bae <walkaddr>
    80204924:	862a                	mv	a2,a0
    if(pa == NULL)
    80204926:	d95d                	beqz	a0,802048dc <exec+0xf2>
      n = PGSIZE;
    80204928:	8956                	mv	s2,s5
    if(sz - i < PGSIZE)
    8020492a:	fd59f1e3          	bgeu	s3,s5,802048ec <exec+0x102>
      n = sz - i;
    8020492e:	894e                	mv	s2,s3
    80204930:	bf75                	j	802048ec <exec+0x102>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204932:	4481                	li	s1,0
  eunlock(ep);
    80204934:	8552                	mv	a0,s4
    80204936:	00003097          	auipc	ra,0x3
    8020493a:	ece080e7          	jalr	-306(ra) # 80207804 <eunlock>
  eput(ep);
    8020493e:	8552                	mv	a0,s4
    80204940:	00003097          	auipc	ra,0x3
    80204944:	f12080e7          	jalr	-238(ra) # 80207852 <eput>
  p = myproc();
    80204948:	ffffd097          	auipc	ra,0xffffd
    8020494c:	286080e7          	jalr	646(ra) # 80201bce <myproc>
    80204950:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204952:	04853c83          	ld	s9,72(a0)
  sz = PGROUNDUP(sz);
    80204956:	6785                	lui	a5,0x1
    80204958:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    8020495a:	94be                	add	s1,s1,a5
    8020495c:	77fd                	lui	a5,0xfffff
    8020495e:	8cfd                	and	s1,s1,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204960:	6689                	lui	a3,0x2
    80204962:	96a6                	add	a3,a3,s1
    80204964:	8626                	mv	a2,s1
    80204966:	85da                	mv	a1,s6
    80204968:	df843983          	ld	s3,-520(s0)
    8020496c:	854e                	mv	a0,s3
    8020496e:	ffffc097          	auipc	ra,0xffffc
    80204972:	6b2080e7          	jalr	1714(ra) # 80201020 <uvmalloc>
    80204976:	892a                	mv	s2,a0
    80204978:	dea43023          	sd	a0,-544(s0)
    8020497c:	e509                	bnez	a0,80204986 <exec+0x19c>
  sz = PGROUNDUP(sz);
    8020497e:	de943023          	sd	s1,-544(s0)
  ep = 0;
    80204982:	4a01                	li	s4,0
    80204984:	a261                	j	80204b0c <exec+0x322>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204986:	75f9                	lui	a1,0xffffe
    80204988:	95aa                	add	a1,a1,a0
    8020498a:	854e                	mv	a0,s3
    8020498c:	ffffd097          	auipc	ra,0xffffd
    80204990:	93e080e7          	jalr	-1730(ra) # 802012ca <uvmclear>
  stackbase = sp - PGSIZE;
    80204994:	7bfd                	lui	s7,0xfffff
    80204996:	9bca                	add	s7,s7,s2
  for(argc = 0; argv[argc]; argc++) {
    80204998:	dd843783          	ld	a5,-552(s0)
    8020499c:	6388                	ld	a0,0(a5)
    8020499e:	c535                	beqz	a0,80204a0a <exec+0x220>
    802049a0:	e8840993          	addi	s3,s0,-376
    802049a4:	f8840c13          	addi	s8,s0,-120
    802049a8:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    802049aa:	ffffc097          	auipc	ra,0xffffc
    802049ae:	f3c080e7          	jalr	-196(ra) # 802008e6 <strlen>
    802049b2:	0015079b          	addiw	a5,a0,1
    802049b6:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    802049ba:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    802049be:	1d796463          	bltu	s2,s7,80204b86 <exec+0x39c>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    802049c2:	dd843d03          	ld	s10,-552(s0)
    802049c6:	000d3a03          	ld	s4,0(s10) # fffffffffffff000 <ebss_clear+0xffffffff7fdc3000>
    802049ca:	8552                	mv	a0,s4
    802049cc:	ffffc097          	auipc	ra,0xffffc
    802049d0:	f1a080e7          	jalr	-230(ra) # 802008e6 <strlen>
    802049d4:	0015069b          	addiw	a3,a0,1
    802049d8:	8652                	mv	a2,s4
    802049da:	85ca                	mv	a1,s2
    802049dc:	df843503          	ld	a0,-520(s0)
    802049e0:	ffffd097          	auipc	ra,0xffffd
    802049e4:	91c080e7          	jalr	-1764(ra) # 802012fc <copyout>
    802049e8:	1a054163          	bltz	a0,80204b8a <exec+0x3a0>
    ustack[argc] = sp;
    802049ec:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    802049f0:	0485                	addi	s1,s1,1
    802049f2:	008d0793          	addi	a5,s10,8
    802049f6:	dcf43c23          	sd	a5,-552(s0)
    802049fa:	008d3503          	ld	a0,8(s10)
    802049fe:	c909                	beqz	a0,80204a10 <exec+0x226>
    if(argc >= MAXARG)
    80204a00:	09a1                	addi	s3,s3,8
    80204a02:	fb3c14e3          	bne	s8,s3,802049aa <exec+0x1c0>
  ep = 0;
    80204a06:	4a01                	li	s4,0
    80204a08:	a211                	j	80204b0c <exec+0x322>
  sp = sz;
    80204a0a:	de043903          	ld	s2,-544(s0)
  for(argc = 0; argv[argc]; argc++) {
    80204a0e:	4481                	li	s1,0
  ustack[argc] = 0;
    80204a10:	00349793          	slli	a5,s1,0x3
    80204a14:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdc2f90>
    80204a18:	97a2                	add	a5,a5,s0
    80204a1a:	ee07bc23          	sd	zero,-264(a5)
    uint64 pointers_size = (argc+1) * sizeof(uint64);
    80204a1e:	00148693          	addi	a3,s1,1
    80204a22:	068e                	slli	a3,a3,0x3
    sp -= pointers_size + sizeof(uint64);
    80204a24:	1961                	addi	s2,s2,-8
    80204a26:	40d90933          	sub	s2,s2,a3
    sp -= sp % 16;
    80204a2a:	ff097913          	andi	s2,s2,-16
  ep = 0;
    80204a2e:	4a01                	li	s4,0
    if(sp < stackbase)
    80204a30:	0d796e63          	bltu	s2,s7,80204b0c <exec+0x322>
    if(copyout(pagetable, sp + sizeof(uint64), (char *)ustack, pointers_size) < 0)
    80204a34:	e8840613          	addi	a2,s0,-376
    80204a38:	00890593          	addi	a1,s2,8
    80204a3c:	df843983          	ld	s3,-520(s0)
    80204a40:	854e                	mv	a0,s3
    80204a42:	ffffd097          	auipc	ra,0xffffd
    80204a46:	8ba080e7          	jalr	-1862(ra) # 802012fc <copyout>
    80204a4a:	14054263          	bltz	a0,80204b8e <exec+0x3a4>
    uint64 argc64 = argc;
    80204a4e:	e0943423          	sd	s1,-504(s0)
    if(copyout(pagetable, sp, (char *)&argc64, sizeof(argc64)) < 0)
    80204a52:	46a1                	li	a3,8
    80204a54:	e0840613          	addi	a2,s0,-504
    80204a58:	85ca                	mv	a1,s2
    80204a5a:	854e                	mv	a0,s3
    80204a5c:	ffffd097          	auipc	ra,0xffffd
    80204a60:	8a0080e7          	jalr	-1888(ra) # 802012fc <copyout>
    80204a64:	12054763          	bltz	a0,80204b92 <exec+0x3a8>
  p->trapframe->a1 = sp;
    80204a68:	060ab783          	ld	a5,96(s5)
    80204a6c:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204a70:	dc843783          	ld	a5,-568(s0)
    80204a74:	0007c703          	lbu	a4,0(a5)
    80204a78:	cf11                	beqz	a4,80204a94 <exec+0x2aa>
    80204a7a:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204a7c:	02f00693          	li	a3,47
    80204a80:	a029                	j	80204a8a <exec+0x2a0>
  for(last=s=path; *s; s++)
    80204a82:	0785                	addi	a5,a5,1
    80204a84:	fff7c703          	lbu	a4,-1(a5)
    80204a88:	c711                	beqz	a4,80204a94 <exec+0x2aa>
    if(*s == '/')
    80204a8a:	fed71ce3          	bne	a4,a3,80204a82 <exec+0x298>
      last = s+1;
    80204a8e:	dcf43423          	sd	a5,-568(s0)
    80204a92:	bfc5                	j	80204a82 <exec+0x298>
  safestrcpy(p->name, last, sizeof(p->name));
    80204a94:	4641                	li	a2,16
    80204a96:	dc843583          	ld	a1,-568(s0)
    80204a9a:	450a8513          	addi	a0,s5,1104
    80204a9e:	ffffc097          	auipc	ra,0xffffc
    80204aa2:	e16080e7          	jalr	-490(ra) # 802008b4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204aa6:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204aaa:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204aae:	df843783          	ld	a5,-520(s0)
    80204ab2:	04fab823          	sd	a5,80(s5)
  p->kpagetable = kpagetable;
    80204ab6:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204aba:	de043783          	ld	a5,-544(s0)
    80204abe:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204ac2:	060ab783          	ld	a5,96(s5)
    80204ac6:	e6043703          	ld	a4,-416(s0)
    80204aca:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204acc:	060ab783          	ld	a5,96(s5)
    80204ad0:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204ad4:	85e6                	mv	a1,s9
    80204ad6:	ffffd097          	auipc	ra,0xffffd
    80204ada:	278080e7          	jalr	632(ra) # 80201d4e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204ade:	058ab783          	ld	a5,88(s5)
    80204ae2:	83b1                	srli	a5,a5,0xc
    80204ae4:	577d                	li	a4,-1
    80204ae6:	177e                	slli	a4,a4,0x3f
    80204ae8:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204aea:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204aee:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204af2:	4581                	li	a1,0
    80204af4:	854e                	mv	a0,s3
    80204af6:	ffffd097          	auipc	ra,0xffffd
    80204afa:	b7e080e7          	jalr	-1154(ra) # 80201674 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204afe:	0004851b          	sext.w	a0,s1
    80204b02:	a089                	j	80204b44 <exec+0x35a>
    return -1;
    80204b04:	557d                	li	a0,-1
    80204b06:	a83d                	j	80204b44 <exec+0x35a>
    80204b08:	de943023          	sd	s1,-544(s0)
    proc_freepagetable(pagetable, sz);
    80204b0c:	de043583          	ld	a1,-544(s0)
    80204b10:	df843503          	ld	a0,-520(s0)
    80204b14:	ffffd097          	auipc	ra,0xffffd
    80204b18:	23a080e7          	jalr	570(ra) # 80201d4e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204b1c:	4581                	li	a1,0
    80204b1e:	855a                	mv	a0,s6
    80204b20:	ffffd097          	auipc	ra,0xffffd
    80204b24:	b54080e7          	jalr	-1196(ra) # 80201674 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204b28:	557d                	li	a0,-1
  if(ep){
    80204b2a:	000a0d63          	beqz	s4,80204b44 <exec+0x35a>
    eunlock(ep);
    80204b2e:	8552                	mv	a0,s4
    80204b30:	00003097          	auipc	ra,0x3
    80204b34:	cd4080e7          	jalr	-812(ra) # 80207804 <eunlock>
    eput(ep);
    80204b38:	8552                	mv	a0,s4
    80204b3a:	00003097          	auipc	ra,0x3
    80204b3e:	d18080e7          	jalr	-744(ra) # 80207852 <eput>
  return -1;
    80204b42:	557d                	li	a0,-1
}
    80204b44:	23813083          	ld	ra,568(sp)
    80204b48:	23013403          	ld	s0,560(sp)
    80204b4c:	22813483          	ld	s1,552(sp)
    80204b50:	22013903          	ld	s2,544(sp)
    80204b54:	21813983          	ld	s3,536(sp)
    80204b58:	21013a03          	ld	s4,528(sp)
    80204b5c:	20813a83          	ld	s5,520(sp)
    80204b60:	20013b03          	ld	s6,512(sp)
    80204b64:	7bfe                	ld	s7,504(sp)
    80204b66:	7c5e                	ld	s8,496(sp)
    80204b68:	7cbe                	ld	s9,488(sp)
    80204b6a:	7d1e                	ld	s10,480(sp)
    80204b6c:	6dfe                	ld	s11,472(sp)
    80204b6e:	24010113          	addi	sp,sp,576
    80204b72:	8082                	ret
    80204b74:	de943023          	sd	s1,-544(s0)
    80204b78:	bf51                	j	80204b0c <exec+0x322>
    80204b7a:	de943023          	sd	s1,-544(s0)
    80204b7e:	b779                	j	80204b0c <exec+0x322>
    80204b80:	de943023          	sd	s1,-544(s0)
    80204b84:	b761                	j	80204b0c <exec+0x322>
  ep = 0;
    80204b86:	4a01                	li	s4,0
    80204b88:	b751                	j	80204b0c <exec+0x322>
    80204b8a:	4a01                	li	s4,0
    80204b8c:	b741                	j	80204b0c <exec+0x322>
    80204b8e:	4a01                	li	s4,0
    80204b90:	bfb5                	j	80204b0c <exec+0x322>
    80204b92:	4a01                	li	s4,0
    80204b94:	bfa5                	j	80204b0c <exec+0x322>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204b96:	de043483          	ld	s1,-544(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204b9a:	df043783          	ld	a5,-528(s0)
    80204b9e:	0017869b          	addiw	a3,a5,1
    80204ba2:	ded43823          	sd	a3,-528(s0)
    80204ba6:	de843783          	ld	a5,-536(s0)
    80204baa:	0387879b          	addiw	a5,a5,56
    80204bae:	e8045703          	lhu	a4,-384(s0)
    80204bb2:	d8e6d1e3          	bge	a3,a4,80204934 <exec+0x14a>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204bb6:	2781                	sext.w	a5,a5
    80204bb8:	def43423          	sd	a5,-536(s0)
    80204bbc:	03800713          	li	a4,56
    80204bc0:	86be                	mv	a3,a5
    80204bc2:	dd043603          	ld	a2,-560(s0)
    80204bc6:	4581                	li	a1,0
    80204bc8:	8552                	mv	a0,s4
    80204bca:	00002097          	auipc	ra,0x2
    80204bce:	300080e7          	jalr	768(ra) # 80206eca <eread>
    80204bd2:	03800793          	li	a5,56
    80204bd6:	f2f519e3          	bne	a0,a5,80204b08 <exec+0x31e>
    if(ph.type != ELF_PROG_LOAD)
    80204bda:	e1042783          	lw	a5,-496(s0)
    80204bde:	4705                	li	a4,1
    80204be0:	fae79de3          	bne	a5,a4,80204b9a <exec+0x3b0>
    if(ph.memsz < ph.filesz)
    80204be4:	e3843683          	ld	a3,-456(s0)
    80204be8:	e3043783          	ld	a5,-464(s0)
    80204bec:	f8f6e4e3          	bltu	a3,a5,80204b74 <exec+0x38a>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204bf0:	e2043783          	ld	a5,-480(s0)
    80204bf4:	96be                	add	a3,a3,a5
    80204bf6:	f8f6e2e3          	bltu	a3,a5,80204b7a <exec+0x390>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204bfa:	8626                	mv	a2,s1
    80204bfc:	85da                	mv	a1,s6
    80204bfe:	df843503          	ld	a0,-520(s0)
    80204c02:	ffffc097          	auipc	ra,0xffffc
    80204c06:	41e080e7          	jalr	1054(ra) # 80201020 <uvmalloc>
    80204c0a:	dea43023          	sd	a0,-544(s0)
    80204c0e:	d92d                	beqz	a0,80204b80 <exec+0x396>
    if(ph.vaddr % PGSIZE != 0)
    80204c10:	e2043c03          	ld	s8,-480(s0)
    80204c14:	dc043783          	ld	a5,-576(s0)
    80204c18:	00fc77b3          	and	a5,s8,a5
    80204c1c:	ee0798e3          	bnez	a5,80204b0c <exec+0x322>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204c20:	e1842c83          	lw	s9,-488(s0)
    80204c24:	e3042b83          	lw	s7,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204c28:	f60b87e3          	beqz	s7,80204b96 <exec+0x3ac>
    80204c2c:	89de                	mv	s3,s7
    80204c2e:	4481                	li	s1,0
    80204c30:	b1c5                	j	80204910 <exec+0x126>
    kvmfree(kpagetable, 0);
    80204c32:	4581                	li	a1,0
    80204c34:	855a                	mv	a0,s6
    80204c36:	ffffd097          	auipc	ra,0xffffd
    80204c3a:	a3e080e7          	jalr	-1474(ra) # 80201674 <kvmfree>
  return -1;
    80204c3e:	557d                	li	a0,-1
    80204c40:	b711                	j	80204b44 <exec+0x35a>

0000000080204c42 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204c42:	7179                	addi	sp,sp,-48
    80204c44:	f406                	sd	ra,40(sp)
    80204c46:	f022                	sd	s0,32(sp)
    80204c48:	ec26                	sd	s1,24(sp)
    80204c4a:	e84a                	sd	s2,16(sp)
    80204c4c:	1800                	addi	s0,sp,48
    80204c4e:	892e                	mv	s2,a1
    80204c50:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204c52:	fdc40593          	addi	a1,s0,-36
    80204c56:	ffffe097          	auipc	ra,0xffffe
    80204c5a:	466080e7          	jalr	1126(ra) # 802030bc <argint>
    80204c5e:	04054163          	bltz	a0,80204ca0 <argfd+0x5e>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204c62:	fdc42703          	lw	a4,-36(s0)
    80204c66:	06d00793          	li	a5,109
    80204c6a:	02e7ed63          	bltu	a5,a4,80204ca4 <argfd+0x62>
    80204c6e:	ffffd097          	auipc	ra,0xffffd
    80204c72:	f60080e7          	jalr	-160(ra) # 80201bce <myproc>
    80204c76:	fdc42703          	lw	a4,-36(s0)
    80204c7a:	01a70793          	addi	a5,a4,26
    80204c7e:	078e                	slli	a5,a5,0x3
    80204c80:	953e                	add	a0,a0,a5
    80204c82:	651c                	ld	a5,8(a0)
    80204c84:	c395                	beqz	a5,80204ca8 <argfd+0x66>
    return -1;
  if(pfd)
    80204c86:	00090463          	beqz	s2,80204c8e <argfd+0x4c>
    *pfd = fd;
    80204c8a:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204c8e:	4501                	li	a0,0
  if(pf)
    80204c90:	c091                	beqz	s1,80204c94 <argfd+0x52>
    *pf = f;
    80204c92:	e09c                	sd	a5,0(s1)
}
    80204c94:	70a2                	ld	ra,40(sp)
    80204c96:	7402                	ld	s0,32(sp)
    80204c98:	64e2                	ld	s1,24(sp)
    80204c9a:	6942                	ld	s2,16(sp)
    80204c9c:	6145                	addi	sp,sp,48
    80204c9e:	8082                	ret
    return -1;
    80204ca0:	557d                	li	a0,-1
    80204ca2:	bfcd                	j	80204c94 <argfd+0x52>
    return -1;
    80204ca4:	557d                	li	a0,-1
    80204ca6:	b7fd                	j	80204c94 <argfd+0x52>
    80204ca8:	557d                	li	a0,-1
    80204caa:	b7ed                	j	80204c94 <argfd+0x52>

0000000080204cac <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204cac:	1101                	addi	sp,sp,-32
    80204cae:	ec06                	sd	ra,24(sp)
    80204cb0:	e822                	sd	s0,16(sp)
    80204cb2:	e426                	sd	s1,8(sp)
    80204cb4:	1000                	addi	s0,sp,32
    80204cb6:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204cb8:	ffffd097          	auipc	ra,0xffffd
    80204cbc:	f16080e7          	jalr	-234(ra) # 80201bce <myproc>
    80204cc0:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204cc2:	0d850793          	addi	a5,a0,216
    80204cc6:	4501                	li	a0,0
    80204cc8:	06e00693          	li	a3,110
    if(p->ofile[fd] == 0){
    80204ccc:	6398                	ld	a4,0(a5)
    80204cce:	c719                	beqz	a4,80204cdc <fdalloc+0x30>
  for(fd = 0; fd < NOFILE; fd++){
    80204cd0:	2505                	addiw	a0,a0,1
    80204cd2:	07a1                	addi	a5,a5,8
    80204cd4:	fed51ce3          	bne	a0,a3,80204ccc <fdalloc+0x20>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204cd8:	557d                	li	a0,-1
    80204cda:	a031                	j	80204ce6 <fdalloc+0x3a>
      p->ofile[fd] = f;
    80204cdc:	01a50793          	addi	a5,a0,26
    80204ce0:	078e                	slli	a5,a5,0x3
    80204ce2:	963e                	add	a2,a2,a5
    80204ce4:	e604                	sd	s1,8(a2)
}
    80204ce6:	60e2                	ld	ra,24(sp)
    80204ce8:	6442                	ld	s0,16(sp)
    80204cea:	64a2                	ld	s1,8(sp)
    80204cec:	6105                	addi	sp,sp,32
    80204cee:	8082                	ret

0000000080204cf0 <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    80204cf0:	7109                	addi	sp,sp,-384
    80204cf2:	fe86                	sd	ra,376(sp)
    80204cf4:	faa2                	sd	s0,368(sp)
    80204cf6:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    80204cf8:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204cfc:	e8440693          	addi	a3,s0,-380
    80204d00:	04000613          	li	a2,64
    80204d04:	e8840593          	addi	a1,s0,-376
    80204d08:	00003097          	auipc	ra,0x3
    80204d0c:	cb0080e7          	jalr	-848(ra) # 802079b8 <enext>
  return ret == -1;
    80204d10:	0505                	addi	a0,a0,1
}
    80204d12:	00153513          	seqz	a0,a0
    80204d16:	70f6                	ld	ra,376(sp)
    80204d18:	7456                	ld	s0,368(sp)
    80204d1a:	6119                	addi	sp,sp,384
    80204d1c:	8082                	ret

0000000080204d1e <get_abspath>:
    sbi_shutdown();
    return 0;
}

// Recursively build an absolute path for a dirent
static int get_abspath(struct dirent *de, char *buf, int size) {
    80204d1e:	7179                	addi	sp,sp,-48
    80204d20:	f406                	sd	ra,40(sp)
    80204d22:	f022                	sd	s0,32(sp)
    80204d24:	ec26                	sd	s1,24(sp)
    80204d26:	e84a                	sd	s2,16(sp)
    80204d28:	e44e                	sd	s3,8(sp)
    80204d2a:	1800                	addi	s0,sp,48
    80204d2c:	84ae                	mv	s1,a1
    80204d2e:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80204d30:	c931                	beqz	a0,80204d84 <get_abspath+0x66>
    80204d32:	89aa                	mv	s3,a0
    80204d34:	12053503          	ld	a0,288(a0)
    80204d38:	c531                	beqz	a0,80204d84 <get_abspath+0x66>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204d3a:	00000097          	auipc	ra,0x0
    80204d3e:	fe4080e7          	jalr	-28(ra) # 80204d1e <get_abspath>
    80204d42:	06054863          	bltz	a0,80204db2 <get_abspath+0x94>
    int len = strlen(buf);
    80204d46:	8526                	mv	a0,s1
    80204d48:	ffffc097          	auipc	ra,0xffffc
    80204d4c:	b9e080e7          	jalr	-1122(ra) # 802008e6 <strlen>
    80204d50:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    80204d52:	4705                	li	a4,1
    80204d54:	00a75e63          	bge	a4,a0,80204d70 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    80204d58:	2505                	addiw	a0,a0,1
    80204d5a:	05255e63          	bge	a0,s2,80204db6 <get_abspath+0x98>
        buf[len++] = '/';
    80204d5e:	97a6                	add	a5,a5,s1
    80204d60:	02f00713          	li	a4,47
    80204d64:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    80204d68:	00a487b3          	add	a5,s1,a0
    80204d6c:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80204d70:	40a9063b          	subw	a2,s2,a0
    80204d74:	85ce                	mv	a1,s3
    80204d76:	9526                	add	a0,a0,s1
    80204d78:	ffffc097          	auipc	ra,0xffffc
    80204d7c:	b3c080e7          	jalr	-1220(ra) # 802008b4 <safestrcpy>
    return 0;
    80204d80:	4501                	li	a0,0
    80204d82:	a839                	j	80204da0 <get_abspath+0x82>
        if (size < 2) return -1;
    80204d84:	4785                	li	a5,1
    80204d86:	0327d463          	bge	a5,s2,80204dae <get_abspath+0x90>
        strncpy(buf, "/", size);
    80204d8a:	864a                	mv	a2,s2
    80204d8c:	00006597          	auipc	a1,0x6
    80204d90:	8a458593          	addi	a1,a1,-1884 # 8020a630 <digits+0x2b0>
    80204d94:	8526                	mv	a0,s1
    80204d96:	ffffc097          	auipc	ra,0xffffc
    80204d9a:	ae0080e7          	jalr	-1312(ra) # 80200876 <strncpy>
        return 0;
    80204d9e:	4501                	li	a0,0
}
    80204da0:	70a2                	ld	ra,40(sp)
    80204da2:	7402                	ld	s0,32(sp)
    80204da4:	64e2                	ld	s1,24(sp)
    80204da6:	6942                	ld	s2,16(sp)
    80204da8:	69a2                	ld	s3,8(sp)
    80204daa:	6145                	addi	sp,sp,48
    80204dac:	8082                	ret
        if (size < 2) return -1;
    80204dae:	557d                	li	a0,-1
    80204db0:	bfc5                	j	80204da0 <get_abspath+0x82>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204db2:	557d                	li	a0,-1
    80204db4:	b7f5                	j	80204da0 <get_abspath+0x82>
        if (len + 1 >= size) return -1;
    80204db6:	557d                	li	a0,-1
    80204db8:	b7e5                	j	80204da0 <get_abspath+0x82>

0000000080204dba <sys_dup>:
{
    80204dba:	7179                	addi	sp,sp,-48
    80204dbc:	f406                	sd	ra,40(sp)
    80204dbe:	f022                	sd	s0,32(sp)
    80204dc0:	ec26                	sd	s1,24(sp)
    80204dc2:	e84a                	sd	s2,16(sp)
    80204dc4:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80204dc6:	fd840613          	addi	a2,s0,-40
    80204dca:	4581                	li	a1,0
    80204dcc:	4501                	li	a0,0
    80204dce:	00000097          	auipc	ra,0x0
    80204dd2:	e74080e7          	jalr	-396(ra) # 80204c42 <argfd>
    return -1;
    80204dd6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    80204dd8:	02054363          	bltz	a0,80204dfe <sys_dup+0x44>
  if((fd=fdalloc(f)) < 0)
    80204ddc:	fd843903          	ld	s2,-40(s0)
    80204de0:	854a                	mv	a0,s2
    80204de2:	00000097          	auipc	ra,0x0
    80204de6:	eca080e7          	jalr	-310(ra) # 80204cac <fdalloc>
    80204dea:	84aa                	mv	s1,a0
    return -1;
    80204dec:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80204dee:	00054863          	bltz	a0,80204dfe <sys_dup+0x44>
  filedup(f);
    80204df2:	854a                	mv	a0,s2
    80204df4:	fffff097          	auipc	ra,0xfffff
    80204df8:	2e2080e7          	jalr	738(ra) # 802040d6 <filedup>
  return fd;
    80204dfc:	87a6                	mv	a5,s1
}
    80204dfe:	853e                	mv	a0,a5
    80204e00:	70a2                	ld	ra,40(sp)
    80204e02:	7402                	ld	s0,32(sp)
    80204e04:	64e2                	ld	s1,24(sp)
    80204e06:	6942                	ld	s2,16(sp)
    80204e08:	6145                	addi	sp,sp,48
    80204e0a:	8082                	ret

0000000080204e0c <sys_dup2>:
{
    80204e0c:	7179                	addi	sp,sp,-48
    80204e0e:	f406                	sd	ra,40(sp)
    80204e10:	f022                	sd	s0,32(sp)
    80204e12:	ec26                	sd	s1,24(sp)
    80204e14:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80204e16:	ffffd097          	auipc	ra,0xffffd
    80204e1a:	db8080e7          	jalr	-584(ra) # 80201bce <myproc>
    80204e1e:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80204e20:	fd040613          	addi	a2,s0,-48
    80204e24:	fdc40593          	addi	a1,s0,-36
    80204e28:	4501                	li	a0,0
    80204e2a:	00000097          	auipc	ra,0x0
    80204e2e:	e18080e7          	jalr	-488(ra) # 80204c42 <argfd>
    return -1;
    80204e32:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80204e34:	06054163          	bltz	a0,80204e96 <sys_dup2+0x8a>
    80204e38:	fd840593          	addi	a1,s0,-40
    80204e3c:	4505                	li	a0,1
    80204e3e:	ffffe097          	auipc	ra,0xffffe
    80204e42:	27e080e7          	jalr	638(ra) # 802030bc <argint>
    80204e46:	06054063          	bltz	a0,80204ea6 <sys_dup2+0x9a>
  if(newfd < 0 || newfd >= NOFILE)
    80204e4a:	fd842783          	lw	a5,-40(s0)
    80204e4e:	0007861b          	sext.w	a2,a5
    80204e52:	06d00693          	li	a3,109
    return -1;
    80204e56:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    80204e58:	02c6ef63          	bltu	a3,a2,80204e96 <sys_dup2+0x8a>
  if(oldfd == newfd)
    80204e5c:	fdc42703          	lw	a4,-36(s0)
    80204e60:	04f70163          	beq	a4,a5,80204ea2 <sys_dup2+0x96>
  if(p->ofile[newfd]){
    80204e64:	078e                	slli	a5,a5,0x3
    80204e66:	97a6                	add	a5,a5,s1
    80204e68:	6fe8                	ld	a0,216(a5)
    80204e6a:	c519                	beqz	a0,80204e78 <sys_dup2+0x6c>
    p->ofile[newfd] = 0;
    80204e6c:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    80204e70:	fffff097          	auipc	ra,0xfffff
    80204e74:	2b8080e7          	jalr	696(ra) # 80204128 <fileclose>
  p->ofile[newfd] = f;
    80204e78:	fd043503          	ld	a0,-48(s0)
    80204e7c:	fd842703          	lw	a4,-40(s0)
    80204e80:	0769                	addi	a4,a4,26
    80204e82:	070e                	slli	a4,a4,0x3
    80204e84:	00e487b3          	add	a5,s1,a4
    80204e88:	e788                	sd	a0,8(a5)
  filedup(f);
    80204e8a:	fffff097          	auipc	ra,0xfffff
    80204e8e:	24c080e7          	jalr	588(ra) # 802040d6 <filedup>
  return newfd;
    80204e92:	fd842703          	lw	a4,-40(s0)
}
    80204e96:	853a                	mv	a0,a4
    80204e98:	70a2                	ld	ra,40(sp)
    80204e9a:	7402                	ld	s0,32(sp)
    80204e9c:	64e2                	ld	s1,24(sp)
    80204e9e:	6145                	addi	sp,sp,48
    80204ea0:	8082                	ret
    return newfd;
    80204ea2:	873e                	mv	a4,a5
    80204ea4:	bfcd                	j	80204e96 <sys_dup2+0x8a>
    return -1;
    80204ea6:	577d                	li	a4,-1
    80204ea8:	b7fd                	j	80204e96 <sys_dup2+0x8a>

0000000080204eaa <sys_dup3>:
{
    80204eaa:	7179                	addi	sp,sp,-48
    80204eac:	f406                	sd	ra,40(sp)
    80204eae:	f022                	sd	s0,32(sp)
    80204eb0:	ec26                	sd	s1,24(sp)
    80204eb2:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80204eb4:	ffffd097          	auipc	ra,0xffffd
    80204eb8:	d1a080e7          	jalr	-742(ra) # 80201bce <myproc>
    80204ebc:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80204ebe:	fd040613          	addi	a2,s0,-48
    80204ec2:	fdc40593          	addi	a1,s0,-36
    80204ec6:	4501                	li	a0,0
    80204ec8:	00000097          	auipc	ra,0x0
    80204ecc:	d7a080e7          	jalr	-646(ra) # 80204c42 <argfd>
    return -1;
    80204ed0:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80204ed2:	06054763          	bltz	a0,80204f40 <sys_dup3+0x96>
    80204ed6:	fd840593          	addi	a1,s0,-40
    80204eda:	4505                	li	a0,1
    80204edc:	ffffe097          	auipc	ra,0xffffe
    80204ee0:	1e0080e7          	jalr	480(ra) # 802030bc <argint>
    80204ee4:	06054663          	bltz	a0,80204f50 <sys_dup3+0xa6>
  if(newfd < 0 || newfd >= NOFILE)
    80204ee8:	fd842783          	lw	a5,-40(s0)
    80204eec:	0007861b          	sext.w	a2,a5
    80204ef0:	06d00693          	li	a3,109
    return -1;
    80204ef4:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    80204ef6:	04c6e563          	bltu	a3,a2,80204f40 <sys_dup3+0x96>
  if(oldfd == newfd)
    80204efa:	fdc42703          	lw	a4,-36(s0)
    80204efe:	04f70763          	beq	a4,a5,80204f4c <sys_dup3+0xa2>
  if(p->ofile[newfd]) {
    80204f02:	07e9                	addi	a5,a5,26
    80204f04:	078e                	slli	a5,a5,0x3
    80204f06:	97a6                	add	a5,a5,s1
    80204f08:	6788                	ld	a0,8(a5)
    80204f0a:	cd01                	beqz	a0,80204f22 <sys_dup3+0x78>
    fileclose(p->ofile[newfd]);
    80204f0c:	fffff097          	auipc	ra,0xfffff
    80204f10:	21c080e7          	jalr	540(ra) # 80204128 <fileclose>
    p->ofile[newfd] = 0;
    80204f14:	fd842783          	lw	a5,-40(s0)
    80204f18:	07e9                	addi	a5,a5,26
    80204f1a:	078e                	slli	a5,a5,0x3
    80204f1c:	97a6                	add	a5,a5,s1
    80204f1e:	0007b423          	sd	zero,8(a5)
  p->ofile[newfd] = f;
    80204f22:	fd043503          	ld	a0,-48(s0)
    80204f26:	fd842703          	lw	a4,-40(s0)
    80204f2a:	0769                	addi	a4,a4,26
    80204f2c:	070e                	slli	a4,a4,0x3
    80204f2e:	00e487b3          	add	a5,s1,a4
    80204f32:	e788                	sd	a0,8(a5)
  filedup(f);
    80204f34:	fffff097          	auipc	ra,0xfffff
    80204f38:	1a2080e7          	jalr	418(ra) # 802040d6 <filedup>
  return newfd;
    80204f3c:	fd842703          	lw	a4,-40(s0)
}
    80204f40:	853a                	mv	a0,a4
    80204f42:	70a2                	ld	ra,40(sp)
    80204f44:	7402                	ld	s0,32(sp)
    80204f46:	64e2                	ld	s1,24(sp)
    80204f48:	6145                	addi	sp,sp,48
    80204f4a:	8082                	ret
    return newfd;
    80204f4c:	873e                	mv	a4,a5
    80204f4e:	bfcd                	j	80204f40 <sys_dup3+0x96>
    return -1;
    80204f50:	577d                	li	a4,-1
    80204f52:	b7fd                	j	80204f40 <sys_dup3+0x96>

0000000080204f54 <sys_read>:
{
    80204f54:	7179                	addi	sp,sp,-48
    80204f56:	f406                	sd	ra,40(sp)
    80204f58:	f022                	sd	s0,32(sp)
    80204f5a:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f5c:	fe840613          	addi	a2,s0,-24
    80204f60:	4581                	li	a1,0
    80204f62:	4501                	li	a0,0
    80204f64:	00000097          	auipc	ra,0x0
    80204f68:	cde080e7          	jalr	-802(ra) # 80204c42 <argfd>
    return -1;
    80204f6c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f6e:	04054163          	bltz	a0,80204fb0 <sys_read+0x5c>
    80204f72:	fe440593          	addi	a1,s0,-28
    80204f76:	4509                	li	a0,2
    80204f78:	ffffe097          	auipc	ra,0xffffe
    80204f7c:	144080e7          	jalr	324(ra) # 802030bc <argint>
    return -1;
    80204f80:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f82:	02054763          	bltz	a0,80204fb0 <sys_read+0x5c>
    80204f86:	fd840593          	addi	a1,s0,-40
    80204f8a:	4505                	li	a0,1
    80204f8c:	ffffe097          	auipc	ra,0xffffe
    80204f90:	192080e7          	jalr	402(ra) # 8020311e <argaddr>
    return -1;
    80204f94:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f96:	00054d63          	bltz	a0,80204fb0 <sys_read+0x5c>
  return fileread(f, p, n);
    80204f9a:	fe442603          	lw	a2,-28(s0)
    80204f9e:	fd843583          	ld	a1,-40(s0)
    80204fa2:	fe843503          	ld	a0,-24(s0)
    80204fa6:	fffff097          	auipc	ra,0xfffff
    80204faa:	29c080e7          	jalr	668(ra) # 80204242 <fileread>
    80204fae:	87aa                	mv	a5,a0
}
    80204fb0:	853e                	mv	a0,a5
    80204fb2:	70a2                	ld	ra,40(sp)
    80204fb4:	7402                	ld	s0,32(sp)
    80204fb6:	6145                	addi	sp,sp,48
    80204fb8:	8082                	ret

0000000080204fba <sys_write>:
{
    80204fba:	7179                	addi	sp,sp,-48
    80204fbc:	f406                	sd	ra,40(sp)
    80204fbe:	f022                	sd	s0,32(sp)
    80204fc0:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fc2:	fe840613          	addi	a2,s0,-24
    80204fc6:	4581                	li	a1,0
    80204fc8:	4501                	li	a0,0
    80204fca:	00000097          	auipc	ra,0x0
    80204fce:	c78080e7          	jalr	-904(ra) # 80204c42 <argfd>
    return -1;
    80204fd2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fd4:	04054163          	bltz	a0,80205016 <sys_write+0x5c>
    80204fd8:	fe440593          	addi	a1,s0,-28
    80204fdc:	4509                	li	a0,2
    80204fde:	ffffe097          	auipc	ra,0xffffe
    80204fe2:	0de080e7          	jalr	222(ra) # 802030bc <argint>
    return -1;
    80204fe6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fe8:	02054763          	bltz	a0,80205016 <sys_write+0x5c>
    80204fec:	fd840593          	addi	a1,s0,-40
    80204ff0:	4505                	li	a0,1
    80204ff2:	ffffe097          	auipc	ra,0xffffe
    80204ff6:	12c080e7          	jalr	300(ra) # 8020311e <argaddr>
    return -1;
    80204ffa:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204ffc:	00054d63          	bltz	a0,80205016 <sys_write+0x5c>
  return filewrite(f, p, n);
    80205000:	fe442603          	lw	a2,-28(s0)
    80205004:	fd843583          	ld	a1,-40(s0)
    80205008:	fe843503          	ld	a0,-24(s0)
    8020500c:	fffff097          	auipc	ra,0xfffff
    80205010:	2f8080e7          	jalr	760(ra) # 80204304 <filewrite>
    80205014:	87aa                	mv	a5,a0
}
    80205016:	853e                	mv	a0,a5
    80205018:	70a2                	ld	ra,40(sp)
    8020501a:	7402                	ld	s0,32(sp)
    8020501c:	6145                	addi	sp,sp,48
    8020501e:	8082                	ret

0000000080205020 <sys_close>:
{
    80205020:	1101                	addi	sp,sp,-32
    80205022:	ec06                	sd	ra,24(sp)
    80205024:	e822                	sd	s0,16(sp)
    80205026:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80205028:	fe040613          	addi	a2,s0,-32
    8020502c:	fec40593          	addi	a1,s0,-20
    80205030:	4501                	li	a0,0
    80205032:	00000097          	auipc	ra,0x0
    80205036:	c10080e7          	jalr	-1008(ra) # 80204c42 <argfd>
    return -1;
    8020503a:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    8020503c:	02054463          	bltz	a0,80205064 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80205040:	ffffd097          	auipc	ra,0xffffd
    80205044:	b8e080e7          	jalr	-1138(ra) # 80201bce <myproc>
    80205048:	fec42783          	lw	a5,-20(s0)
    8020504c:	07e9                	addi	a5,a5,26
    8020504e:	078e                	slli	a5,a5,0x3
    80205050:	953e                	add	a0,a0,a5
    80205052:	00053423          	sd	zero,8(a0)
  fileclose(f);
    80205056:	fe043503          	ld	a0,-32(s0)
    8020505a:	fffff097          	auipc	ra,0xfffff
    8020505e:	0ce080e7          	jalr	206(ra) # 80204128 <fileclose>
  return 0;
    80205062:	4781                	li	a5,0
}
    80205064:	853e                	mv	a0,a5
    80205066:	60e2                	ld	ra,24(sp)
    80205068:	6442                	ld	s0,16(sp)
    8020506a:	6105                	addi	sp,sp,32
    8020506c:	8082                	ret

000000008020506e <sys_fstat>:
{
    8020506e:	1101                	addi	sp,sp,-32
    80205070:	ec06                	sd	ra,24(sp)
    80205072:	e822                	sd	s0,16(sp)
    80205074:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205076:	fe840613          	addi	a2,s0,-24
    8020507a:	4581                	li	a1,0
    8020507c:	4501                	li	a0,0
    8020507e:	00000097          	auipc	ra,0x0
    80205082:	bc4080e7          	jalr	-1084(ra) # 80204c42 <argfd>
    return -1;
    80205086:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205088:	02054563          	bltz	a0,802050b2 <sys_fstat+0x44>
    8020508c:	fe040593          	addi	a1,s0,-32
    80205090:	4505                	li	a0,1
    80205092:	ffffe097          	auipc	ra,0xffffe
    80205096:	08c080e7          	jalr	140(ra) # 8020311e <argaddr>
    return -1;
    8020509a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020509c:	00054b63          	bltz	a0,802050b2 <sys_fstat+0x44>
  return filestat(f, st);
    802050a0:	fe043583          	ld	a1,-32(s0)
    802050a4:	fe843503          	ld	a0,-24(s0)
    802050a8:	fffff097          	auipc	ra,0xfffff
    802050ac:	136080e7          	jalr	310(ra) # 802041de <filestat>
    802050b0:	87aa                	mv	a5,a0
}
    802050b2:	853e                	mv	a0,a5
    802050b4:	60e2                	ld	ra,24(sp)
    802050b6:	6442                	ld	s0,16(sp)
    802050b8:	6105                	addi	sp,sp,32
    802050ba:	8082                	ret

00000000802050bc <create>:
{
    802050bc:	7169                	addi	sp,sp,-304
    802050be:	f606                	sd	ra,296(sp)
    802050c0:	f222                	sd	s0,288(sp)
    802050c2:	ee26                	sd	s1,280(sp)
    802050c4:	ea4a                	sd	s2,272(sp)
    802050c6:	e64e                	sd	s3,264(sp)
    802050c8:	1a00                	addi	s0,sp,304
    802050ca:	892e                	mv	s2,a1
  if((dp = enameparent(path, name)) == NULL)
    802050cc:	ed040593          	addi	a1,s0,-304
    802050d0:	00003097          	auipc	ra,0x3
    802050d4:	fc0080e7          	jalr	-64(ra) # 80208090 <enameparent>
    802050d8:	84aa                	mv	s1,a0
    802050da:	c945                	beqz	a0,8020518a <create+0xce>
  elock(dp);
    802050dc:	00002097          	auipc	ra,0x2
    802050e0:	6f2080e7          	jalr	1778(ra) # 802077ce <elock>
  if (type == T_DIR) {
    802050e4:	fff90613          	addi	a2,s2,-1
    802050e8:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    802050ec:	0046161b          	slliw	a2,a2,0x4
    802050f0:	ed040593          	addi	a1,s0,-304
    802050f4:	8526                	mv	a0,s1
    802050f6:	00003097          	auipc	ra,0x3
    802050fa:	baa080e7          	jalr	-1110(ra) # 80207ca0 <ealloc>
    802050fe:	89aa                	mv	s3,a0
    80205100:	c529                	beqz	a0,8020514a <create+0x8e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205102:	0009079b          	sext.w	a5,s2
    80205106:	4705                	li	a4,1
    80205108:	04e78c63          	beq	a5,a4,80205160 <create+0xa4>
    8020510c:	2901                	sext.w	s2,s2
    8020510e:	4789                	li	a5,2
    80205110:	00f91663          	bne	s2,a5,8020511c <create+0x60>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80205114:	10054783          	lbu	a5,256(a0)
    80205118:	8bc1                	andi	a5,a5,16
    8020511a:	e7b9                	bnez	a5,80205168 <create+0xac>
  eunlock(dp);
    8020511c:	8526                	mv	a0,s1
    8020511e:	00002097          	auipc	ra,0x2
    80205122:	6e6080e7          	jalr	1766(ra) # 80207804 <eunlock>
  eput(dp);
    80205126:	8526                	mv	a0,s1
    80205128:	00002097          	auipc	ra,0x2
    8020512c:	72a080e7          	jalr	1834(ra) # 80207852 <eput>
  elock(ep);
    80205130:	854e                	mv	a0,s3
    80205132:	00002097          	auipc	ra,0x2
    80205136:	69c080e7          	jalr	1692(ra) # 802077ce <elock>
}
    8020513a:	854e                	mv	a0,s3
    8020513c:	70b2                	ld	ra,296(sp)
    8020513e:	7412                	ld	s0,288(sp)
    80205140:	64f2                	ld	s1,280(sp)
    80205142:	6952                	ld	s2,272(sp)
    80205144:	69b2                	ld	s3,264(sp)
    80205146:	6155                	addi	sp,sp,304
    80205148:	8082                	ret
    eunlock(dp);
    8020514a:	8526                	mv	a0,s1
    8020514c:	00002097          	auipc	ra,0x2
    80205150:	6b8080e7          	jalr	1720(ra) # 80207804 <eunlock>
    eput(dp);
    80205154:	8526                	mv	a0,s1
    80205156:	00002097          	auipc	ra,0x2
    8020515a:	6fc080e7          	jalr	1788(ra) # 80207852 <eput>
    return NULL;
    8020515e:	bff1                	j	8020513a <create+0x7e>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205160:	10054783          	lbu	a5,256(a0)
    80205164:	8bc1                	andi	a5,a5,16
    80205166:	fbdd                	bnez	a5,8020511c <create+0x60>
    eunlock(dp);
    80205168:	8526                	mv	a0,s1
    8020516a:	00002097          	auipc	ra,0x2
    8020516e:	69a080e7          	jalr	1690(ra) # 80207804 <eunlock>
    eput(ep);
    80205172:	854e                	mv	a0,s3
    80205174:	00002097          	auipc	ra,0x2
    80205178:	6de080e7          	jalr	1758(ra) # 80207852 <eput>
    eput(dp);
    8020517c:	8526                	mv	a0,s1
    8020517e:	00002097          	auipc	ra,0x2
    80205182:	6d4080e7          	jalr	1748(ra) # 80207852 <eput>
    return NULL;
    80205186:	4981                	li	s3,0
    80205188:	bf4d                	j	8020513a <create+0x7e>
    return NULL;
    8020518a:	89aa                	mv	s3,a0
    8020518c:	b77d                	j	8020513a <create+0x7e>

000000008020518e <sys_open>:
{
    8020518e:	7129                	addi	sp,sp,-320
    80205190:	fe06                	sd	ra,312(sp)
    80205192:	fa22                	sd	s0,304(sp)
    80205194:	f626                	sd	s1,296(sp)
    80205196:	f24a                	sd	s2,288(sp)
    80205198:	ee4e                	sd	s3,280(sp)
    8020519a:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    8020519c:	10400613          	li	a2,260
    802051a0:	ec840593          	addi	a1,s0,-312
    802051a4:	4501                	li	a0,0
    802051a6:	ffffe097          	auipc	ra,0xffffe
    802051aa:	f9a080e7          	jalr	-102(ra) # 80203140 <argstr>
    802051ae:	87aa                	mv	a5,a0
    return -1;
    802051b0:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802051b2:	0807ce63          	bltz	a5,8020524e <sys_open+0xc0>
    802051b6:	ec440593          	addi	a1,s0,-316
    802051ba:	4505                	li	a0,1
    802051bc:	ffffe097          	auipc	ra,0xffffe
    802051c0:	f00080e7          	jalr	-256(ra) # 802030bc <argint>
    802051c4:	0e054163          	bltz	a0,802052a6 <sys_open+0x118>
  if(omode & O_CREATE){
    802051c8:	ec442603          	lw	a2,-316(s0)
    802051cc:	20067793          	andi	a5,a2,512
    802051d0:	c7d1                	beqz	a5,8020525c <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802051d2:	4589                	li	a1,2
    802051d4:	ec840513          	addi	a0,s0,-312
    802051d8:	00000097          	auipc	ra,0x0
    802051dc:	ee4080e7          	jalr	-284(ra) # 802050bc <create>
    802051e0:	892a                	mv	s2,a0
    if(ep == NULL){
    802051e2:	c561                	beqz	a0,802052aa <sys_open+0x11c>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    802051e4:	fffff097          	auipc	ra,0xfffff
    802051e8:	e88080e7          	jalr	-376(ra) # 8020406c <filealloc>
    802051ec:	89aa                	mv	s3,a0
    802051ee:	c579                	beqz	a0,802052bc <sys_open+0x12e>
    802051f0:	00000097          	auipc	ra,0x0
    802051f4:	abc080e7          	jalr	-1348(ra) # 80204cac <fdalloc>
    802051f8:	84aa                	mv	s1,a0
    802051fa:	0a054c63          	bltz	a0,802052b2 <sys_open+0x124>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    802051fe:	10094783          	lbu	a5,256(s2)
    80205202:	8bc1                	andi	a5,a5,16
    80205204:	e791                	bnez	a5,80205210 <sys_open+0x82>
    80205206:	ec442783          	lw	a5,-316(s0)
    8020520a:	4007f793          	andi	a5,a5,1024
    8020520e:	e7d1                	bnez	a5,8020529a <sys_open+0x10c>
  f->type = FD_ENTRY;
    80205210:	4789                	li	a5,2
    80205212:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80205216:	ec442783          	lw	a5,-316(s0)
    8020521a:	0047f693          	andi	a3,a5,4
    8020521e:	4701                	li	a4,0
    80205220:	c299                	beqz	a3,80205226 <sys_open+0x98>
    80205222:	10892703          	lw	a4,264(s2)
    80205226:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    8020522a:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    8020522e:	0017c713          	xori	a4,a5,1
    80205232:	8b05                	andi	a4,a4,1
    80205234:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205238:	8b8d                	andi	a5,a5,3
    8020523a:	00f037b3          	snez	a5,a5
    8020523e:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205242:	854a                	mv	a0,s2
    80205244:	00002097          	auipc	ra,0x2
    80205248:	5c0080e7          	jalr	1472(ra) # 80207804 <eunlock>
  return fd;
    8020524c:	8526                	mv	a0,s1
}
    8020524e:	70f2                	ld	ra,312(sp)
    80205250:	7452                	ld	s0,304(sp)
    80205252:	74b2                	ld	s1,296(sp)
    80205254:	7912                	ld	s2,288(sp)
    80205256:	69f2                	ld	s3,280(sp)
    80205258:	6131                	addi	sp,sp,320
    8020525a:	8082                	ret
    if((ep = ename(path)) == NULL){
    8020525c:	ec840513          	addi	a0,s0,-312
    80205260:	00003097          	auipc	ra,0x3
    80205264:	e12080e7          	jalr	-494(ra) # 80208072 <ename>
    80205268:	892a                	mv	s2,a0
    8020526a:	c131                	beqz	a0,802052ae <sys_open+0x120>
    elock(ep);
    8020526c:	00002097          	auipc	ra,0x2
    80205270:	562080e7          	jalr	1378(ra) # 802077ce <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80205274:	10094783          	lbu	a5,256(s2)
    80205278:	8bc1                	andi	a5,a5,16
    8020527a:	d7ad                	beqz	a5,802051e4 <sys_open+0x56>
    8020527c:	ec442783          	lw	a5,-316(s0)
    80205280:	d3b5                	beqz	a5,802051e4 <sys_open+0x56>
      eunlock(ep);
    80205282:	854a                	mv	a0,s2
    80205284:	00002097          	auipc	ra,0x2
    80205288:	580080e7          	jalr	1408(ra) # 80207804 <eunlock>
      eput(ep);
    8020528c:	854a                	mv	a0,s2
    8020528e:	00002097          	auipc	ra,0x2
    80205292:	5c4080e7          	jalr	1476(ra) # 80207852 <eput>
      return -1;
    80205296:	557d                	li	a0,-1
    80205298:	bf5d                	j	8020524e <sys_open+0xc0>
    etrunc(ep);
    8020529a:	854a                	mv	a0,s2
    8020529c:	00002097          	auipc	ra,0x2
    802052a0:	4c8080e7          	jalr	1224(ra) # 80207764 <etrunc>
    802052a4:	b7b5                	j	80205210 <sys_open+0x82>
    return -1;
    802052a6:	557d                	li	a0,-1
    802052a8:	b75d                	j	8020524e <sys_open+0xc0>
      return -1;
    802052aa:	557d                	li	a0,-1
    802052ac:	b74d                	j	8020524e <sys_open+0xc0>
      return -1;
    802052ae:	557d                	li	a0,-1
    802052b0:	bf79                	j	8020524e <sys_open+0xc0>
      fileclose(f);
    802052b2:	854e                	mv	a0,s3
    802052b4:	fffff097          	auipc	ra,0xfffff
    802052b8:	e74080e7          	jalr	-396(ra) # 80204128 <fileclose>
    eunlock(ep);
    802052bc:	854a                	mv	a0,s2
    802052be:	00002097          	auipc	ra,0x2
    802052c2:	546080e7          	jalr	1350(ra) # 80207804 <eunlock>
    eput(ep);
    802052c6:	854a                	mv	a0,s2
    802052c8:	00002097          	auipc	ra,0x2
    802052cc:	58a080e7          	jalr	1418(ra) # 80207852 <eput>
    return -1;
    802052d0:	557d                	li	a0,-1
    802052d2:	bfb5                	j	8020524e <sys_open+0xc0>

00000000802052d4 <sys_mkdir>:
{
    802052d4:	7169                	addi	sp,sp,-304
    802052d6:	f606                	sd	ra,296(sp)
    802052d8:	f222                	sd	s0,288(sp)
    802052da:	ee26                	sd	s1,280(sp)
    802052dc:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802052de:	10400613          	li	a2,260
    802052e2:	ed840593          	addi	a1,s0,-296
    802052e6:	4501                	li	a0,0
    802052e8:	ffffe097          	auipc	ra,0xffffe
    802052ec:	e58080e7          	jalr	-424(ra) # 80203140 <argstr>
    return -1;
    802052f0:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802052f2:	02054663          	bltz	a0,8020531e <sys_mkdir+0x4a>
    802052f6:	4601                	li	a2,0
    802052f8:	4585                	li	a1,1
    802052fa:	ed840513          	addi	a0,s0,-296
    802052fe:	00000097          	auipc	ra,0x0
    80205302:	dbe080e7          	jalr	-578(ra) # 802050bc <create>
    80205306:	84aa                	mv	s1,a0
    80205308:	c10d                	beqz	a0,8020532a <sys_mkdir+0x56>
  eunlock(ep);
    8020530a:	00002097          	auipc	ra,0x2
    8020530e:	4fa080e7          	jalr	1274(ra) # 80207804 <eunlock>
  eput(ep);
    80205312:	8526                	mv	a0,s1
    80205314:	00002097          	auipc	ra,0x2
    80205318:	53e080e7          	jalr	1342(ra) # 80207852 <eput>
  return 0;
    8020531c:	4781                	li	a5,0
}
    8020531e:	853e                	mv	a0,a5
    80205320:	70b2                	ld	ra,296(sp)
    80205322:	7412                	ld	s0,288(sp)
    80205324:	64f2                	ld	s1,280(sp)
    80205326:	6155                	addi	sp,sp,304
    80205328:	8082                	ret
    return -1;
    8020532a:	57fd                	li	a5,-1
    8020532c:	bfcd                	j	8020531e <sys_mkdir+0x4a>

000000008020532e <sys_chdir>:
{
    8020532e:	7169                	addi	sp,sp,-304
    80205330:	f606                	sd	ra,296(sp)
    80205332:	f222                	sd	s0,288(sp)
    80205334:	ee26                	sd	s1,280(sp)
    80205336:	ea4a                	sd	s2,272(sp)
    80205338:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    8020533a:	ffffd097          	auipc	ra,0xffffd
    8020533e:	894080e7          	jalr	-1900(ra) # 80201bce <myproc>
    80205342:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205344:	10400613          	li	a2,260
    80205348:	ed840593          	addi	a1,s0,-296
    8020534c:	4501                	li	a0,0
    8020534e:	ffffe097          	auipc	ra,0xffffe
    80205352:	df2080e7          	jalr	-526(ra) # 80203140 <argstr>
    return -1;
    80205356:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205358:	04054063          	bltz	a0,80205398 <sys_chdir+0x6a>
    8020535c:	ed840513          	addi	a0,s0,-296
    80205360:	00003097          	auipc	ra,0x3
    80205364:	d12080e7          	jalr	-750(ra) # 80208072 <ename>
    80205368:	84aa                	mv	s1,a0
    8020536a:	c931                	beqz	a0,802053be <sys_chdir+0x90>
  elock(ep);
    8020536c:	00002097          	auipc	ra,0x2
    80205370:	462080e7          	jalr	1122(ra) # 802077ce <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80205374:	1004c783          	lbu	a5,256(s1)
    80205378:	8bc1                	andi	a5,a5,16
    8020537a:	c795                	beqz	a5,802053a6 <sys_chdir+0x78>
  eunlock(ep);
    8020537c:	8526                	mv	a0,s1
    8020537e:	00002097          	auipc	ra,0x2
    80205382:	486080e7          	jalr	1158(ra) # 80207804 <eunlock>
  eput(p->cwd);
    80205386:	44893503          	ld	a0,1096(s2)
    8020538a:	00002097          	auipc	ra,0x2
    8020538e:	4c8080e7          	jalr	1224(ra) # 80207852 <eput>
  p->cwd = ep;
    80205392:	44993423          	sd	s1,1096(s2)
  return 0;
    80205396:	4781                	li	a5,0
}
    80205398:	853e                	mv	a0,a5
    8020539a:	70b2                	ld	ra,296(sp)
    8020539c:	7412                	ld	s0,288(sp)
    8020539e:	64f2                	ld	s1,280(sp)
    802053a0:	6952                	ld	s2,272(sp)
    802053a2:	6155                	addi	sp,sp,304
    802053a4:	8082                	ret
    eunlock(ep);
    802053a6:	8526                	mv	a0,s1
    802053a8:	00002097          	auipc	ra,0x2
    802053ac:	45c080e7          	jalr	1116(ra) # 80207804 <eunlock>
    eput(ep);
    802053b0:	8526                	mv	a0,s1
    802053b2:	00002097          	auipc	ra,0x2
    802053b6:	4a0080e7          	jalr	1184(ra) # 80207852 <eput>
    return -1;
    802053ba:	57fd                	li	a5,-1
    802053bc:	bff1                	j	80205398 <sys_chdir+0x6a>
    return -1;
    802053be:	57fd                	li	a5,-1
    802053c0:	bfe1                	j	80205398 <sys_chdir+0x6a>

00000000802053c2 <sys_pipe>:
{
    802053c2:	7139                	addi	sp,sp,-64
    802053c4:	fc06                	sd	ra,56(sp)
    802053c6:	f822                	sd	s0,48(sp)
    802053c8:	f426                	sd	s1,40(sp)
    802053ca:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    802053cc:	ffffd097          	auipc	ra,0xffffd
    802053d0:	802080e7          	jalr	-2046(ra) # 80201bce <myproc>
    802053d4:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    802053d6:	fd840593          	addi	a1,s0,-40
    802053da:	4501                	li	a0,0
    802053dc:	ffffe097          	auipc	ra,0xffffe
    802053e0:	d42080e7          	jalr	-702(ra) # 8020311e <argaddr>
    return -1;
    802053e4:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    802053e6:	0c054e63          	bltz	a0,802054c2 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    802053ea:	fc840593          	addi	a1,s0,-56
    802053ee:	fd040513          	addi	a0,s0,-48
    802053f2:	fffff097          	auipc	ra,0xfffff
    802053f6:	0c4080e7          	jalr	196(ra) # 802044b6 <pipealloc>
    return -1;
    802053fa:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    802053fc:	0c054363          	bltz	a0,802054c2 <sys_pipe+0x100>
  fd0 = -1;
    80205400:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80205404:	fd043503          	ld	a0,-48(s0)
    80205408:	00000097          	auipc	ra,0x0
    8020540c:	8a4080e7          	jalr	-1884(ra) # 80204cac <fdalloc>
    80205410:	fca42223          	sw	a0,-60(s0)
    80205414:	08054a63          	bltz	a0,802054a8 <sys_pipe+0xe6>
    80205418:	fc843503          	ld	a0,-56(s0)
    8020541c:	00000097          	auipc	ra,0x0
    80205420:	890080e7          	jalr	-1904(ra) # 80204cac <fdalloc>
    80205424:	fca42023          	sw	a0,-64(s0)
    80205428:	06054763          	bltz	a0,80205496 <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8020542c:	4611                	li	a2,4
    8020542e:	fc440593          	addi	a1,s0,-60
    80205432:	fd843503          	ld	a0,-40(s0)
    80205436:	ffffc097          	auipc	ra,0xffffc
    8020543a:	f52080e7          	jalr	-174(ra) # 80201388 <copyout2>
    8020543e:	00054f63          	bltz	a0,8020545c <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205442:	4611                	li	a2,4
    80205444:	fc040593          	addi	a1,s0,-64
    80205448:	fd843503          	ld	a0,-40(s0)
    8020544c:	0511                	addi	a0,a0,4
    8020544e:	ffffc097          	auipc	ra,0xffffc
    80205452:	f3a080e7          	jalr	-198(ra) # 80201388 <copyout2>
  return 0;
    80205456:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205458:	06055563          	bgez	a0,802054c2 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    8020545c:	fc442783          	lw	a5,-60(s0)
    80205460:	07e9                	addi	a5,a5,26
    80205462:	078e                	slli	a5,a5,0x3
    80205464:	97a6                	add	a5,a5,s1
    80205466:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    8020546a:	fc042783          	lw	a5,-64(s0)
    8020546e:	07e9                	addi	a5,a5,26
    80205470:	078e                	slli	a5,a5,0x3
    80205472:	00f48533          	add	a0,s1,a5
    80205476:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    8020547a:	fd043503          	ld	a0,-48(s0)
    8020547e:	fffff097          	auipc	ra,0xfffff
    80205482:	caa080e7          	jalr	-854(ra) # 80204128 <fileclose>
    fileclose(wf);
    80205486:	fc843503          	ld	a0,-56(s0)
    8020548a:	fffff097          	auipc	ra,0xfffff
    8020548e:	c9e080e7          	jalr	-866(ra) # 80204128 <fileclose>
    return -1;
    80205492:	57fd                	li	a5,-1
    80205494:	a03d                	j	802054c2 <sys_pipe+0x100>
    if(fd0 >= 0)
    80205496:	fc442783          	lw	a5,-60(s0)
    8020549a:	0007c763          	bltz	a5,802054a8 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    8020549e:	07e9                	addi	a5,a5,26
    802054a0:	078e                	slli	a5,a5,0x3
    802054a2:	97a6                	add	a5,a5,s1
    802054a4:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    802054a8:	fd043503          	ld	a0,-48(s0)
    802054ac:	fffff097          	auipc	ra,0xfffff
    802054b0:	c7c080e7          	jalr	-900(ra) # 80204128 <fileclose>
    fileclose(wf);
    802054b4:	fc843503          	ld	a0,-56(s0)
    802054b8:	fffff097          	auipc	ra,0xfffff
    802054bc:	c70080e7          	jalr	-912(ra) # 80204128 <fileclose>
    return -1;
    802054c0:	57fd                	li	a5,-1
}
    802054c2:	853e                	mv	a0,a5
    802054c4:	70e2                	ld	ra,56(sp)
    802054c6:	7442                	ld	s0,48(sp)
    802054c8:	74a2                	ld	s1,40(sp)
    802054ca:	6121                	addi	sp,sp,64
    802054cc:	8082                	ret

00000000802054ce <sys_dev>:
{
    802054ce:	7179                	addi	sp,sp,-48
    802054d0:	f406                	sd	ra,40(sp)
    802054d2:	f022                	sd	s0,32(sp)
    802054d4:	ec26                	sd	s1,24(sp)
    802054d6:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    802054d8:	fdc40593          	addi	a1,s0,-36
    802054dc:	4501                	li	a0,0
    802054de:	ffffe097          	auipc	ra,0xffffe
    802054e2:	bde080e7          	jalr	-1058(ra) # 802030bc <argint>
    802054e6:	08054a63          	bltz	a0,8020557a <sys_dev+0xac>
    802054ea:	fd840593          	addi	a1,s0,-40
    802054ee:	4505                	li	a0,1
    802054f0:	ffffe097          	auipc	ra,0xffffe
    802054f4:	bcc080e7          	jalr	-1076(ra) # 802030bc <argint>
    802054f8:	08054763          	bltz	a0,80205586 <sys_dev+0xb8>
    802054fc:	fd440593          	addi	a1,s0,-44
    80205500:	4509                	li	a0,2
    80205502:	ffffe097          	auipc	ra,0xffffe
    80205506:	bba080e7          	jalr	-1094(ra) # 802030bc <argint>
    8020550a:	08054063          	bltz	a0,8020558a <sys_dev+0xbc>
  if(omode & O_CREATE){
    8020550e:	fdc42783          	lw	a5,-36(s0)
    80205512:	2007f793          	andi	a5,a5,512
    80205516:	ebb1                	bnez	a5,8020556a <sys_dev+0x9c>
  if(major < 0 || major >= NDEV)
    80205518:	fd842703          	lw	a4,-40(s0)
    8020551c:	47a5                	li	a5,9
    return -1;
    8020551e:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80205520:	04e7ee63          	bltu	a5,a4,8020557c <sys_dev+0xae>
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205524:	fffff097          	auipc	ra,0xfffff
    80205528:	b48080e7          	jalr	-1208(ra) # 8020406c <filealloc>
    8020552c:	84aa                	mv	s1,a0
    8020552e:	c125                	beqz	a0,8020558e <sys_dev+0xc0>
    80205530:	fffff097          	auipc	ra,0xfffff
    80205534:	77c080e7          	jalr	1916(ra) # 80204cac <fdalloc>
    80205538:	04054d63          	bltz	a0,80205592 <sys_dev+0xc4>
  f->type = FD_DEVICE;
    8020553c:	478d                	li	a5,3
    8020553e:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80205540:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205544:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80205548:	fd842783          	lw	a5,-40(s0)
    8020554c:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80205550:	fdc42783          	lw	a5,-36(s0)
    80205554:	0017c713          	xori	a4,a5,1
    80205558:	8b05                	andi	a4,a4,1
    8020555a:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020555e:	8b8d                	andi	a5,a5,3
    80205560:	00f037b3          	snez	a5,a5
    80205564:	00f484a3          	sb	a5,9(s1)
  return fd;
    80205568:	a811                	j	8020557c <sys_dev+0xae>
    panic("dev file on FAT");
    8020556a:	00005517          	auipc	a0,0x5
    8020556e:	7a650513          	addi	a0,a0,1958 # 8020ad10 <digits+0x990>
    80205572:	ffffb097          	auipc	ra,0xffffb
    80205576:	bd2080e7          	jalr	-1070(ra) # 80200144 <panic>
    return -1;
    8020557a:	557d                	li	a0,-1
}
    8020557c:	70a2                	ld	ra,40(sp)
    8020557e:	7402                	ld	s0,32(sp)
    80205580:	64e2                	ld	s1,24(sp)
    80205582:	6145                	addi	sp,sp,48
    80205584:	8082                	ret
    return -1;
    80205586:	557d                	li	a0,-1
    80205588:	bfd5                	j	8020557c <sys_dev+0xae>
    8020558a:	557d                	li	a0,-1
    8020558c:	bfc5                	j	8020557c <sys_dev+0xae>
    return -1;
    8020558e:	557d                	li	a0,-1
    80205590:	b7f5                	j	8020557c <sys_dev+0xae>
      fileclose(f);
    80205592:	8526                	mv	a0,s1
    80205594:	fffff097          	auipc	ra,0xfffff
    80205598:	b94080e7          	jalr	-1132(ra) # 80204128 <fileclose>
    return -1;
    8020559c:	557d                	li	a0,-1
    8020559e:	bff9                	j	8020557c <sys_dev+0xae>

00000000802055a0 <sys_readdir>:
{
    802055a0:	1101                	addi	sp,sp,-32
    802055a2:	ec06                	sd	ra,24(sp)
    802055a4:	e822                	sd	s0,16(sp)
    802055a6:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802055a8:	fe840613          	addi	a2,s0,-24
    802055ac:	4581                	li	a1,0
    802055ae:	4501                	li	a0,0
    802055b0:	fffff097          	auipc	ra,0xfffff
    802055b4:	692080e7          	jalr	1682(ra) # 80204c42 <argfd>
    return -1;
    802055b8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802055ba:	02054563          	bltz	a0,802055e4 <sys_readdir+0x44>
    802055be:	fe040593          	addi	a1,s0,-32
    802055c2:	4505                	li	a0,1
    802055c4:	ffffe097          	auipc	ra,0xffffe
    802055c8:	b5a080e7          	jalr	-1190(ra) # 8020311e <argaddr>
    return -1;
    802055cc:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802055ce:	00054b63          	bltz	a0,802055e4 <sys_readdir+0x44>
  return dirnext(f, p);
    802055d2:	fe043583          	ld	a1,-32(s0)
    802055d6:	fe843503          	ld	a0,-24(s0)
    802055da:	fffff097          	auipc	ra,0xfffff
    802055de:	dfa080e7          	jalr	-518(ra) # 802043d4 <dirnext>
    802055e2:	87aa                	mv	a5,a0
}
    802055e4:	853e                	mv	a0,a5
    802055e6:	60e2                	ld	ra,24(sp)
    802055e8:	6442                	ld	s0,16(sp)
    802055ea:	6105                	addi	sp,sp,32
    802055ec:	8082                	ret

00000000802055ee <sys_getdents>:
{
    802055ee:	cf010113          	addi	sp,sp,-784
    802055f2:	30113423          	sd	ra,776(sp)
    802055f6:	30813023          	sd	s0,768(sp)
    802055fa:	2e913c23          	sd	s1,760(sp)
    802055fe:	2f213823          	sd	s2,752(sp)
    80205602:	2f313423          	sd	s3,744(sp)
    80205606:	2f413023          	sd	s4,736(sp)
    8020560a:	2d513c23          	sd	s5,728(sp)
    8020560e:	2d613823          	sd	s6,720(sp)
    80205612:	2d713423          	sd	s7,712(sp)
    80205616:	2d813023          	sd	s8,704(sp)
    8020561a:	2b913c23          	sd	s9,696(sp)
    8020561e:	2ba13823          	sd	s10,688(sp)
    80205622:	2bb13423          	sd	s11,680(sp)
    80205626:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205628:	f8840613          	addi	a2,s0,-120
    8020562c:	4581                	li	a1,0
    8020562e:	4501                	li	a0,0
    80205630:	fffff097          	auipc	ra,0xfffff
    80205634:	612080e7          	jalr	1554(ra) # 80204c42 <argfd>
    return -1;
    80205638:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    8020563a:	14054763          	bltz	a0,80205788 <sys_getdents+0x19a>
    8020563e:	f8040593          	addi	a1,s0,-128
    80205642:	4505                	li	a0,1
    80205644:	ffffe097          	auipc	ra,0xffffe
    80205648:	ada080e7          	jalr	-1318(ra) # 8020311e <argaddr>
    8020564c:	12054e63          	bltz	a0,80205788 <sys_getdents+0x19a>
    80205650:	f7c40593          	addi	a1,s0,-132
    80205654:	4509                	li	a0,2
    80205656:	ffffe097          	auipc	ra,0xffffe
    8020565a:	a66080e7          	jalr	-1434(ra) # 802030bc <argint>
    8020565e:	16054363          	bltz	a0,802057c4 <sys_getdents+0x1d6>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205662:	f7c42783          	lw	a5,-132(s0)
    80205666:	16f05163          	blez	a5,802057c8 <sys_getdents+0x1da>
    8020566a:	f8843483          	ld	s1,-120(s0)
    8020566e:	0084c783          	lbu	a5,8(s1)
    80205672:	10078b63          	beqz	a5,80205788 <sys_getdents+0x19a>
    80205676:	6c88                	ld	a0,24(s1)
    80205678:	10054783          	lbu	a5,256(a0)
    8020567c:	8bc1                	andi	a5,a5,16
    8020567e:	10078563          	beqz	a5,80205788 <sys_getdents+0x19a>
  elock(f->ep);
    80205682:	00002097          	auipc	ra,0x2
    80205686:	14c080e7          	jalr	332(ra) # 802077ce <elock>
  int used = 0;
    8020568a:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    8020568c:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205690:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    80205694:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    80205696:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    8020569a:	4c11                	li	s8,4
    8020569c:	4ca1                	li	s9,8
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    8020569e:	d0b40b93          	addi	s7,s0,-757
    802056a2:	a865                	j	8020575a <sys_getdents+0x16c>
      f->off += count * 32;
    802056a4:	cf442783          	lw	a5,-780(s0)
    802056a8:	0057979b          	slliw	a5,a5,0x5
    802056ac:	5098                	lw	a4,32(s1)
    802056ae:	9fb9                	addw	a5,a5,a4
    802056b0:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802056b2:	86ce                	mv	a3,s3
    802056b4:	5090                	lw	a2,32(s1)
    802056b6:	85ca                	mv	a1,s2
    802056b8:	6c88                	ld	a0,24(s1)
    802056ba:	00002097          	auipc	ra,0x2
    802056be:	2fe080e7          	jalr	766(ra) # 802079b8 <enext>
    802056c2:	d16d                	beqz	a0,802056a4 <sys_getdents+0xb6>
    if(ret == -1)
    802056c4:	0b650d63          	beq	a0,s6,8020577e <sys_getdents+0x190>
    int namelen = strlen(de.filename);
    802056c8:	854a                	mv	a0,s2
    802056ca:	ffffb097          	auipc	ra,0xffffb
    802056ce:	21c080e7          	jalr	540(ra) # 802008e6 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    802056d2:	01b50d1b          	addiw	s10,a0,27
    802056d6:	ff8d7d13          	andi	s10,s10,-8
    802056da:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    802056de:	01aa0d3b          	addw	s10,s4,s10
    802056e2:	f7c42783          	lw	a5,-132(s0)
    802056e6:	09a7cc63          	blt	a5,s10,8020577e <sys_getdents+0x190>
    memset(&out, 0, sizeof(out));
    802056ea:	11800613          	li	a2,280
    802056ee:	4581                	li	a1,0
    802056f0:	8556                	mv	a0,s5
    802056f2:	ffffb097          	auipc	ra,0xffffb
    802056f6:	070080e7          	jalr	112(ra) # 80200762 <memset>
    out.d_ino = f->off / 32 + 1;
    802056fa:	5098                	lw	a4,32(s1)
    802056fc:	0057579b          	srliw	a5,a4,0x5
    80205700:	2785                	addiw	a5,a5,1
    80205702:	1782                	slli	a5,a5,0x20
    80205704:	9381                	srli	a5,a5,0x20
    80205706:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    8020570a:	cf442783          	lw	a5,-780(s0)
    8020570e:	0057979b          	slliw	a5,a5,0x5
    80205712:	9fb9                	addw	a5,a5,a4
    80205714:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    80205716:	1782                	slli	a5,a5,0x20
    80205718:	9381                	srli	a5,a5,0x20
    8020571a:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    8020571e:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205722:	f1044783          	lbu	a5,-240(s0)
    80205726:	8bc1                	andi	a5,a5,16
    80205728:	8762                	mv	a4,s8
    8020572a:	e391                	bnez	a5,8020572e <sys_getdents+0x140>
    8020572c:	8766                	mv	a4,s9
    8020572e:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205732:	10000613          	li	a2,256
    80205736:	85ca                	mv	a1,s2
    80205738:	855e                	mv	a0,s7
    8020573a:	ffffb097          	auipc	ra,0xffffb
    8020573e:	17a080e7          	jalr	378(ra) # 802008b4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    80205742:	866e                	mv	a2,s11
    80205744:	85d6                	mv	a1,s5
    80205746:	f8043503          	ld	a0,-128(s0)
    8020574a:	9552                	add	a0,a0,s4
    8020574c:	ffffc097          	auipc	ra,0xffffc
    80205750:	c3c080e7          	jalr	-964(ra) # 80201388 <copyout2>
    80205754:	00054e63          	bltz	a0,80205770 <sys_getdents+0x182>
    used += reclen;
    80205758:	8a6a                	mv	s4,s10
    int count = 0;
    8020575a:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    8020575e:	16800613          	li	a2,360
    80205762:	4581                	li	a1,0
    80205764:	854a                	mv	a0,s2
    80205766:	ffffb097          	auipc	ra,0xffffb
    8020576a:	ffc080e7          	jalr	-4(ra) # 80200762 <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    8020576e:	b791                	j	802056b2 <sys_getdents+0xc4>
      eunlock(f->ep);
    80205770:	6c88                	ld	a0,24(s1)
    80205772:	00002097          	auipc	ra,0x2
    80205776:	092080e7          	jalr	146(ra) # 80207804 <eunlock>
      return -1;
    8020577a:	5a7d                	li	s4,-1
    8020577c:	a031                	j	80205788 <sys_getdents+0x19a>
  eunlock(f->ep);
    8020577e:	6c88                	ld	a0,24(s1)
    80205780:	00002097          	auipc	ra,0x2
    80205784:	084080e7          	jalr	132(ra) # 80207804 <eunlock>
}
    80205788:	8552                	mv	a0,s4
    8020578a:	30813083          	ld	ra,776(sp)
    8020578e:	30013403          	ld	s0,768(sp)
    80205792:	2f813483          	ld	s1,760(sp)
    80205796:	2f013903          	ld	s2,752(sp)
    8020579a:	2e813983          	ld	s3,744(sp)
    8020579e:	2e013a03          	ld	s4,736(sp)
    802057a2:	2d813a83          	ld	s5,728(sp)
    802057a6:	2d013b03          	ld	s6,720(sp)
    802057aa:	2c813b83          	ld	s7,712(sp)
    802057ae:	2c013c03          	ld	s8,704(sp)
    802057b2:	2b813c83          	ld	s9,696(sp)
    802057b6:	2b013d03          	ld	s10,688(sp)
    802057ba:	2a813d83          	ld	s11,680(sp)
    802057be:	31010113          	addi	sp,sp,784
    802057c2:	8082                	ret
    return -1;
    802057c4:	5a7d                	li	s4,-1
    802057c6:	b7c9                	j	80205788 <sys_getdents+0x19a>
    return -1;
    802057c8:	5a7d                	li	s4,-1
    802057ca:	bf7d                	j	80205788 <sys_getdents+0x19a>

00000000802057cc <sys_getcwd>:
sys_getcwd(void) {
    802057cc:	714d                	addi	sp,sp,-336
    802057ce:	e686                	sd	ra,328(sp)
    802057d0:	e2a2                	sd	s0,320(sp)
    802057d2:	fe26                	sd	s1,312(sp)
    802057d4:	fa4a                	sd	s2,304(sp)
    802057d6:	f64e                	sd	s3,296(sp)
    802057d8:	f252                	sd	s4,288(sp)
    802057da:	ee56                	sd	s5,280(sp)
    802057dc:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    802057de:	fb840593          	addi	a1,s0,-72
    802057e2:	4501                	li	a0,0
    802057e4:	ffffe097          	auipc	ra,0xffffe
    802057e8:	93a080e7          	jalr	-1734(ra) # 8020311e <argaddr>
    return 0;
    802057ec:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    802057ee:	0a054663          	bltz	a0,8020589a <sys_getcwd+0xce>
    802057f2:	fb440593          	addi	a1,s0,-76
    802057f6:	4505                	li	a0,1
    802057f8:	ffffe097          	auipc	ra,0xffffe
    802057fc:	8c4080e7          	jalr	-1852(ra) # 802030bc <argint>
    return 0;
    80205800:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205802:	08054c63          	bltz	a0,8020589a <sys_getcwd+0xce>
  struct dirent* de = myproc()->cwd;
    80205806:	ffffc097          	auipc	ra,0xffffc
    8020580a:	3c8080e7          	jalr	968(ra) # 80201bce <myproc>
    8020580e:	44853483          	ld	s1,1096(a0)
  *s = '\0';
    80205812:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205816:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    8020581a:	fb340993          	addi	s3,s0,-77
      if (s < path)
    8020581e:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // add separator
    80205822:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205826:	cf95                	beqz	a5,80205862 <sys_getcwd+0x96>
      int len = strlen(de->filename);
    80205828:	8526                	mv	a0,s1
    8020582a:	ffffb097          	auipc	ra,0xffffb
    8020582e:	0bc080e7          	jalr	188(ra) # 802008e6 <strlen>
      s -= len;
    80205832:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205836:	09496b63          	bltu	s2,s4,802058cc <sys_getcwd+0x100>
      memmove(s, de->filename, len); // copy current directory name
    8020583a:	0005061b          	sext.w	a2,a0
    8020583e:	85a6                	mv	a1,s1
    80205840:	854a                	mv	a0,s2
    80205842:	ffffb097          	auipc	ra,0xffffb
    80205846:	f7c080e7          	jalr	-132(ra) # 802007be <memmove>
      s--;
    8020584a:	fff90993          	addi	s3,s2,-1
      if (s < path)
    8020584e:	0949e163          	bltu	s3,s4,802058d0 <sys_getcwd+0x104>
      *s = '/'; // add separator
    80205852:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205856:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    8020585a:	1204b783          	ld	a5,288(s1)
    8020585e:	f7e9                	bnez	a5,80205828 <sys_getcwd+0x5c>
    80205860:	a039                	j	8020586e <sys_getcwd+0xa2>
    *s = '/';
    80205862:	02f00793          	li	a5,47
    80205866:	faf40923          	sb	a5,-78(s0)
    s--;
    8020586a:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    8020586e:	854e                	mv	a0,s3
    80205870:	ffffb097          	auipc	ra,0xffffb
    80205874:	076080e7          	jalr	118(ra) # 802008e6 <strlen>
    80205878:	0015061b          	addiw	a2,a0,1
    8020587c:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len);
    80205880:	8626                	mv	a2,s1
    80205882:	85ce                	mv	a1,s3
    80205884:	eb040513          	addi	a0,s0,-336
    80205888:	ffffb097          	auipc	ra,0xffffb
    8020588c:	f36080e7          	jalr	-202(ra) # 802007be <memmove>
  if (actual_len > size) {
    80205890:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205894:	4781                	li	a5,0
  if (actual_len > size) {
    80205896:	00975c63          	bge	a4,s1,802058ae <sys_getcwd+0xe2>
}
    8020589a:	853e                	mv	a0,a5
    8020589c:	60b6                	ld	ra,328(sp)
    8020589e:	6416                	ld	s0,320(sp)
    802058a0:	74f2                	ld	s1,312(sp)
    802058a2:	7952                	ld	s2,304(sp)
    802058a4:	79b2                	ld	s3,296(sp)
    802058a6:	7a12                	ld	s4,288(sp)
    802058a8:	6af2                	ld	s5,280(sp)
    802058aa:	6171                	addi	sp,sp,336
    802058ac:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    802058ae:	8626                	mv	a2,s1
    802058b0:	eb040593          	addi	a1,s0,-336
    802058b4:	fb843503          	ld	a0,-72(s0)
    802058b8:	ffffc097          	auipc	ra,0xffffc
    802058bc:	ad0080e7          	jalr	-1328(ra) # 80201388 <copyout2>
    return 0;
    802058c0:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    802058c2:	fc054ce3          	bltz	a0,8020589a <sys_getcwd+0xce>
  return addr;
    802058c6:	fb843783          	ld	a5,-72(s0)
    802058ca:	bfc1                	j	8020589a <sys_getcwd+0xce>
        return 0;
    802058cc:	4781                	li	a5,0
    802058ce:	b7f1                	j	8020589a <sys_getcwd+0xce>
        return 0;
    802058d0:	4781                	li	a5,0
    802058d2:	b7e1                	j	8020589a <sys_getcwd+0xce>

00000000802058d4 <sys_remove>:
{
    802058d4:	7169                	addi	sp,sp,-304
    802058d6:	f606                	sd	ra,296(sp)
    802058d8:	f222                	sd	s0,288(sp)
    802058da:	ee26                	sd	s1,280(sp)
    802058dc:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    802058de:	10400613          	li	a2,260
    802058e2:	ed840593          	addi	a1,s0,-296
    802058e6:	4501                	li	a0,0
    802058e8:	ffffe097          	auipc	ra,0xffffe
    802058ec:	858080e7          	jalr	-1960(ra) # 80203140 <argstr>
    802058f0:	0ca05c63          	blez	a0,802059c8 <sys_remove+0xf4>
  char *s = path + len - 1;
    802058f4:	157d                	addi	a0,a0,-1
    802058f6:	ed840713          	addi	a4,s0,-296
    802058fa:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    802058fe:	02f00693          	li	a3,47
    80205902:	863a                	mv	a2,a4
    80205904:	00e7e963          	bltu	a5,a4,80205916 <sys_remove+0x42>
    80205908:	0007c703          	lbu	a4,0(a5)
    8020590c:	06d71c63          	bne	a4,a3,80205984 <sys_remove+0xb0>
    s--;
    80205910:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205912:	fec7fbe3          	bgeu	a5,a2,80205908 <sys_remove+0x34>
  if((ep = ename(path)) == NULL){
    80205916:	ed840513          	addi	a0,s0,-296
    8020591a:	00002097          	auipc	ra,0x2
    8020591e:	758080e7          	jalr	1880(ra) # 80208072 <ename>
    80205922:	84aa                	mv	s1,a0
    80205924:	c555                	beqz	a0,802059d0 <sys_remove+0xfc>
  elock(ep);
    80205926:	00002097          	auipc	ra,0x2
    8020592a:	ea8080e7          	jalr	-344(ra) # 802077ce <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020592e:	1004c783          	lbu	a5,256(s1)
    80205932:	8bc1                	andi	a5,a5,16
    80205934:	c799                	beqz	a5,80205942 <sys_remove+0x6e>
    80205936:	8526                	mv	a0,s1
    80205938:	fffff097          	auipc	ra,0xfffff
    8020593c:	3b8080e7          	jalr	952(ra) # 80204cf0 <isdirempty>
    80205940:	c925                	beqz	a0,802059b0 <sys_remove+0xdc>
  elock(ep->parent);      // Will this lead to deadlock?
    80205942:	1204b503          	ld	a0,288(s1)
    80205946:	00002097          	auipc	ra,0x2
    8020594a:	e88080e7          	jalr	-376(ra) # 802077ce <elock>
  eremove(ep);
    8020594e:	8526                	mv	a0,s1
    80205950:	00002097          	auipc	ra,0x2
    80205954:	d4a080e7          	jalr	-694(ra) # 8020769a <eremove>
  eunlock(ep->parent);
    80205958:	1204b503          	ld	a0,288(s1)
    8020595c:	00002097          	auipc	ra,0x2
    80205960:	ea8080e7          	jalr	-344(ra) # 80207804 <eunlock>
  eunlock(ep);
    80205964:	8526                	mv	a0,s1
    80205966:	00002097          	auipc	ra,0x2
    8020596a:	e9e080e7          	jalr	-354(ra) # 80207804 <eunlock>
  eput(ep);
    8020596e:	8526                	mv	a0,s1
    80205970:	00002097          	auipc	ra,0x2
    80205974:	ee2080e7          	jalr	-286(ra) # 80207852 <eput>
  return 0;
    80205978:	4501                	li	a0,0
}
    8020597a:	70b2                	ld	ra,296(sp)
    8020597c:	7412                	ld	s0,288(sp)
    8020597e:	64f2                	ld	s1,280(sp)
    80205980:	6155                	addi	sp,sp,304
    80205982:	8082                	ret
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205984:	ed840713          	addi	a4,s0,-296
    80205988:	f8e7e7e3          	bltu	a5,a4,80205916 <sys_remove+0x42>
    8020598c:	0007c683          	lbu	a3,0(a5)
    80205990:	02e00713          	li	a4,46
    80205994:	f8e691e3          	bne	a3,a4,80205916 <sys_remove+0x42>
    80205998:	ed840713          	addi	a4,s0,-296
    8020599c:	02e78863          	beq	a5,a4,802059cc <sys_remove+0xf8>
    802059a0:	fff7c703          	lbu	a4,-1(a5)
    802059a4:	02f00793          	li	a5,47
    802059a8:	f6f717e3          	bne	a4,a5,80205916 <sys_remove+0x42>
    return -1;
    802059ac:	557d                	li	a0,-1
    802059ae:	b7f1                	j	8020597a <sys_remove+0xa6>
      eunlock(ep);
    802059b0:	8526                	mv	a0,s1
    802059b2:	00002097          	auipc	ra,0x2
    802059b6:	e52080e7          	jalr	-430(ra) # 80207804 <eunlock>
      eput(ep);
    802059ba:	8526                	mv	a0,s1
    802059bc:	00002097          	auipc	ra,0x2
    802059c0:	e96080e7          	jalr	-362(ra) # 80207852 <eput>
      return -1;
    802059c4:	557d                	li	a0,-1
    802059c6:	bf55                	j	8020597a <sys_remove+0xa6>
    return -1;
    802059c8:	557d                	li	a0,-1
    802059ca:	bf45                	j	8020597a <sys_remove+0xa6>
    return -1;
    802059cc:	557d                	li	a0,-1
    802059ce:	b775                	j	8020597a <sys_remove+0xa6>
    return -1;
    802059d0:	557d                	li	a0,-1
    802059d2:	b765                	j	8020597a <sys_remove+0xa6>

00000000802059d4 <sys_rename>:
{
    802059d4:	db010113          	addi	sp,sp,-592
    802059d8:	24113423          	sd	ra,584(sp)
    802059dc:	24813023          	sd	s0,576(sp)
    802059e0:	22913c23          	sd	s1,568(sp)
    802059e4:	23213823          	sd	s2,560(sp)
    802059e8:	23313423          	sd	s3,552(sp)
    802059ec:	23413023          	sd	s4,544(sp)
    802059f0:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802059f2:	10400613          	li	a2,260
    802059f6:	ec840593          	addi	a1,s0,-312
    802059fa:	4501                	li	a0,0
    802059fc:	ffffd097          	auipc	ra,0xffffd
    80205a00:	744080e7          	jalr	1860(ra) # 80203140 <argstr>
      return -1;
    80205a04:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205a06:	0c054d63          	bltz	a0,80205ae0 <sys_rename+0x10c>
    80205a0a:	10400613          	li	a2,260
    80205a0e:	dc040593          	addi	a1,s0,-576
    80205a12:	4505                	li	a0,1
    80205a14:	ffffd097          	auipc	ra,0xffffd
    80205a18:	72c080e7          	jalr	1836(ra) # 80203140 <argstr>
      return -1;
    80205a1c:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205a1e:	0c054163          	bltz	a0,80205ae0 <sys_rename+0x10c>
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205a22:	ec840513          	addi	a0,s0,-312
    80205a26:	00002097          	auipc	ra,0x2
    80205a2a:	64c080e7          	jalr	1612(ra) # 80208072 <ename>
    80205a2e:	84aa                	mv	s1,a0
    80205a30:	1a050f63          	beqz	a0,80205bee <sys_rename+0x21a>
    80205a34:	ec840593          	addi	a1,s0,-312
    80205a38:	dc040513          	addi	a0,s0,-576
    80205a3c:	00002097          	auipc	ra,0x2
    80205a40:	654080e7          	jalr	1620(ra) # 80208090 <enameparent>
    80205a44:	892a                	mv	s2,a0
    80205a46:	cd35                	beqz	a0,80205ac2 <sys_rename+0xee>
      || (name = formatname(old)) == NULL) {
    80205a48:	ec840513          	addi	a0,s0,-312
    80205a4c:	00001097          	auipc	ra,0x1
    80205a50:	6a2080e7          	jalr	1698(ra) # 802070ee <formatname>
    80205a54:	89aa                	mv	s3,a0
    80205a56:	c535                	beqz	a0,80205ac2 <sys_rename+0xee>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205a58:	07248563          	beq	s1,s2,80205ac2 <sys_rename+0xee>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205a5c:	87ca                	mv	a5,s2
    80205a5e:	1207b783          	ld	a5,288(a5)
    80205a62:	c781                	beqz	a5,80205a6a <sys_rename+0x96>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205a64:	fef49de3          	bne	s1,a5,80205a5e <sys_rename+0x8a>
    80205a68:	a8a9                	j	80205ac2 <sys_rename+0xee>
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80205a6a:	8526                	mv	a0,s1
    80205a6c:	00002097          	auipc	ra,0x2
    80205a70:	d62080e7          	jalr	-670(ra) # 802077ce <elock>
  elock(pdst);
    80205a74:	854a                	mv	a0,s2
    80205a76:	00002097          	auipc	ra,0x2
    80205a7a:	d58080e7          	jalr	-680(ra) # 802077ce <elock>
  dst = dirlookup(pdst, name, &off);
    80205a7e:	dbc40613          	addi	a2,s0,-580
    80205a82:	85ce                	mv	a1,s3
    80205a84:	854a                	mv	a0,s2
    80205a86:	00002097          	auipc	ra,0x2
    80205a8a:	0bc080e7          	jalr	188(ra) # 80207b42 <dirlookup>
    80205a8e:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205a90:	c155                	beqz	a0,80205b34 <sys_rename+0x160>
    eunlock(pdst);
    80205a92:	854a                	mv	a0,s2
    80205a94:	00002097          	auipc	ra,0x2
    80205a98:	d70080e7          	jalr	-656(ra) # 80207804 <eunlock>
    if (src == dst) {
    80205a9c:	01448963          	beq	s1,s4,80205aae <sys_rename+0xda>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205aa0:	1004c783          	lbu	a5,256(s1)
    80205aa4:	100a4703          	lbu	a4,256(s4)
    80205aa8:	8ff9                	and	a5,a5,a4
    80205aaa:	8bc1                	andi	a5,a5,16
    80205aac:	ebb1                	bnez	a5,80205b00 <sys_rename+0x12c>
    eunlock(src);
    80205aae:	8526                	mv	a0,s1
    80205ab0:	00002097          	auipc	ra,0x2
    80205ab4:	d54080e7          	jalr	-684(ra) # 80207804 <eunlock>
    eput(dst);
    80205ab8:	8552                	mv	a0,s4
    80205aba:	00002097          	auipc	ra,0x2
    80205abe:	d98080e7          	jalr	-616(ra) # 80207852 <eput>
  if (pdst)
    80205ac2:	00090763          	beqz	s2,80205ad0 <sys_rename+0xfc>
    eput(pdst);
    80205ac6:	854a                	mv	a0,s2
    80205ac8:	00002097          	auipc	ra,0x2
    80205acc:	d8a080e7          	jalr	-630(ra) # 80207852 <eput>
  return -1;
    80205ad0:	57fd                	li	a5,-1
  if (src)
    80205ad2:	c499                	beqz	s1,80205ae0 <sys_rename+0x10c>
    eput(src);
    80205ad4:	8526                	mv	a0,s1
    80205ad6:	00002097          	auipc	ra,0x2
    80205ada:	d7c080e7          	jalr	-644(ra) # 80207852 <eput>
  return -1;
    80205ade:	57fd                	li	a5,-1
}
    80205ae0:	853e                	mv	a0,a5
    80205ae2:	24813083          	ld	ra,584(sp)
    80205ae6:	24013403          	ld	s0,576(sp)
    80205aea:	23813483          	ld	s1,568(sp)
    80205aee:	23013903          	ld	s2,560(sp)
    80205af2:	22813983          	ld	s3,552(sp)
    80205af6:	22013a03          	ld	s4,544(sp)
    80205afa:	25010113          	addi	sp,sp,592
    80205afe:	8082                	ret
      elock(dst);
    80205b00:	8552                	mv	a0,s4
    80205b02:	00002097          	auipc	ra,0x2
    80205b06:	ccc080e7          	jalr	-820(ra) # 802077ce <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205b0a:	8552                	mv	a0,s4
    80205b0c:	fffff097          	auipc	ra,0xfffff
    80205b10:	1e4080e7          	jalr	484(ra) # 80204cf0 <isdirempty>
    80205b14:	c579                	beqz	a0,80205be2 <sys_rename+0x20e>
      elock(pdst);
    80205b16:	854a                	mv	a0,s2
    80205b18:	00002097          	auipc	ra,0x2
    80205b1c:	cb6080e7          	jalr	-842(ra) # 802077ce <elock>
    eremove(dst);
    80205b20:	8552                	mv	a0,s4
    80205b22:	00002097          	auipc	ra,0x2
    80205b26:	b78080e7          	jalr	-1160(ra) # 8020769a <eremove>
    eunlock(dst);
    80205b2a:	8552                	mv	a0,s4
    80205b2c:	00002097          	auipc	ra,0x2
    80205b30:	cd8080e7          	jalr	-808(ra) # 80207804 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80205b34:	0ff00613          	li	a2,255
    80205b38:	85ce                	mv	a1,s3
    80205b3a:	8526                	mv	a0,s1
    80205b3c:	ffffb097          	auipc	ra,0xffffb
    80205b40:	c82080e7          	jalr	-894(ra) # 802007be <memmove>
  emake(pdst, src, off);
    80205b44:	dbc42603          	lw	a2,-580(s0)
    80205b48:	85a6                	mv	a1,s1
    80205b4a:	854a                	mv	a0,s2
    80205b4c:	00001097          	auipc	ra,0x1
    80205b50:	65a080e7          	jalr	1626(ra) # 802071a6 <emake>
  if (src->parent != pdst) {
    80205b54:	1204b783          	ld	a5,288(s1)
    80205b58:	01278d63          	beq	a5,s2,80205b72 <sys_rename+0x19e>
    eunlock(pdst);
    80205b5c:	854a                	mv	a0,s2
    80205b5e:	00002097          	auipc	ra,0x2
    80205b62:	ca6080e7          	jalr	-858(ra) # 80207804 <eunlock>
    elock(src->parent);
    80205b66:	1204b503          	ld	a0,288(s1)
    80205b6a:	00002097          	auipc	ra,0x2
    80205b6e:	c64080e7          	jalr	-924(ra) # 802077ce <elock>
  eremove(src);
    80205b72:	8526                	mv	a0,s1
    80205b74:	00002097          	auipc	ra,0x2
    80205b78:	b26080e7          	jalr	-1242(ra) # 8020769a <eremove>
  eunlock(src->parent);
    80205b7c:	1204b503          	ld	a0,288(s1)
    80205b80:	00002097          	auipc	ra,0x2
    80205b84:	c84080e7          	jalr	-892(ra) # 80207804 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205b88:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205b8c:	854a                	mv	a0,s2
    80205b8e:	00002097          	auipc	ra,0x2
    80205b92:	9e2080e7          	jalr	-1566(ra) # 80207570 <edup>
    80205b96:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205b9a:	dbc42783          	lw	a5,-580(s0)
    80205b9e:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205ba2:	4785                	li	a5,1
    80205ba4:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205ba8:	8526                	mv	a0,s1
    80205baa:	00002097          	auipc	ra,0x2
    80205bae:	c5a080e7          	jalr	-934(ra) # 80207804 <eunlock>
  eput(psrc);
    80205bb2:	854e                	mv	a0,s3
    80205bb4:	00002097          	auipc	ra,0x2
    80205bb8:	c9e080e7          	jalr	-866(ra) # 80207852 <eput>
  if (dst) {
    80205bbc:	000a0763          	beqz	s4,80205bca <sys_rename+0x1f6>
    eput(dst);
    80205bc0:	8552                	mv	a0,s4
    80205bc2:	00002097          	auipc	ra,0x2
    80205bc6:	c90080e7          	jalr	-880(ra) # 80207852 <eput>
  eput(pdst);
    80205bca:	854a                	mv	a0,s2
    80205bcc:	00002097          	auipc	ra,0x2
    80205bd0:	c86080e7          	jalr	-890(ra) # 80207852 <eput>
  eput(src);
    80205bd4:	8526                	mv	a0,s1
    80205bd6:	00002097          	auipc	ra,0x2
    80205bda:	c7c080e7          	jalr	-900(ra) # 80207852 <eput>
  return 0;
    80205bde:	4781                	li	a5,0
    80205be0:	b701                	j	80205ae0 <sys_rename+0x10c>
        eunlock(dst);
    80205be2:	8552                	mv	a0,s4
    80205be4:	00002097          	auipc	ra,0x2
    80205be8:	c20080e7          	jalr	-992(ra) # 80207804 <eunlock>
        goto fail;
    80205bec:	b5c9                	j	80205aae <sys_rename+0xda>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205bee:	892a                	mv	s2,a0
  if (dst)
    80205bf0:	bdc9                	j	80205ac2 <sys_rename+0xee>

0000000080205bf2 <sys_shutdown>:
uint64 sys_shutdown() {
    80205bf2:	1141                	addi	sp,sp,-16
    80205bf4:	e422                	sd	s0,8(sp)
    80205bf6:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205bf8:	4501                	li	a0,0
    80205bfa:	4581                	li	a1,0
    80205bfc:	4601                	li	a2,0
    80205bfe:	4681                	li	a3,0
    80205c00:	48a1                	li	a7,8
    80205c02:	00000073          	ecall
}
    80205c06:	4501                	li	a0,0
    80205c08:	6422                	ld	s0,8(sp)
    80205c0a:	0141                	addi	sp,sp,16
    80205c0c:	8082                	ret

0000000080205c0e <get_path>:

// Public API: convert a path to an absolute path based on dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80205c0e:	14050963          	beqz	a0,80205d60 <get_path+0x152>
int get_path(char *path, int fd) {
    80205c12:	dc010113          	addi	sp,sp,-576
    80205c16:	22113c23          	sd	ra,568(sp)
    80205c1a:	22813823          	sd	s0,560(sp)
    80205c1e:	22913423          	sd	s1,552(sp)
    80205c22:	23213023          	sd	s2,544(sp)
    80205c26:	21313c23          	sd	s3,536(sp)
    80205c2a:	0480                	addi	s0,sp,576
    80205c2c:	89aa                	mv	s3,a0
    80205c2e:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    80205c30:	00054783          	lbu	a5,0(a0)
    80205c34:	02f00713          	li	a4,47
    80205c38:	4501                	li	a0,0
    80205c3a:	0ee78d63          	beq	a5,a4,80205d34 <get_path+0x126>

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    80205c3e:	02e00613          	li	a2,46
    char *rel = path;
    80205c42:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    80205c44:	02e00693          	li	a3,46
    80205c48:	00c79b63          	bne	a5,a2,80205c5e <get_path+0x50>
    80205c4c:	0014c783          	lbu	a5,1(s1)
    80205c50:	00e79763          	bne	a5,a4,80205c5e <get_path+0x50>
        rel += 2;
    80205c54:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    80205c56:	0004c783          	lbu	a5,0(s1)
    80205c5a:	fed789e3          	beq	a5,a3,80205c4c <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80205c5e:	f9c00793          	li	a5,-100
    80205c62:	0ef90663          	beq	s2,a5,80205d4e <get_path+0x140>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80205c66:	0009079b          	sext.w	a5,s2
    80205c6a:	06d00713          	li	a4,109
    80205c6e:	0ef76b63          	bltu	a4,a5,80205d64 <get_path+0x156>
        struct file *f = myproc()->ofile[fd];
    80205c72:	ffffc097          	auipc	ra,0xffffc
    80205c76:	f5c080e7          	jalr	-164(ra) # 80201bce <myproc>
    80205c7a:	0969                	addi	s2,s2,26
    80205c7c:	090e                	slli	s2,s2,0x3
    80205c7e:	954a                	add	a0,a0,s2
    80205c80:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205c82:	c3fd                	beqz	a5,80205d68 <get_path+0x15a>
    80205c84:	6f88                	ld	a0,24(a5)
    80205c86:	10054783          	lbu	a5,256(a0)
    80205c8a:	8bc1                	andi	a5,a5,16
    80205c8c:	c3e5                	beqz	a5,80205d6c <get_path+0x15e>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205c8e:	10400613          	li	a2,260
    80205c92:	ec840593          	addi	a1,s0,-312
    80205c96:	fffff097          	auipc	ra,0xfffff
    80205c9a:	088080e7          	jalr	136(ra) # 80204d1e <get_abspath>
    80205c9e:	0c054963          	bltz	a0,80205d70 <get_path+0x162>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    80205ca2:	10400613          	li	a2,260
    80205ca6:	ec840593          	addi	a1,s0,-312
    80205caa:	dc040913          	addi	s2,s0,-576
    80205cae:	854a                	mv	a0,s2
    80205cb0:	ffffb097          	auipc	ra,0xffffb
    80205cb4:	c04080e7          	jalr	-1020(ra) # 802008b4 <safestrcpy>
    int len = strlen(final);
    80205cb8:	854a                	mv	a0,s2
    80205cba:	ffffb097          	auipc	ra,0xffffb
    80205cbe:	c2c080e7          	jalr	-980(ra) # 802008e6 <strlen>
    if (len > 1) {
    80205cc2:	4785                	li	a5,1
    80205cc4:	08a7dc63          	bge	a5,a0,80205d5c <get_path+0x14e>
        if (len + 1 >= sizeof(final)) return -1;
    80205cc8:	0015079b          	addiw	a5,a0,1
    80205ccc:	0007891b          	sext.w	s2,a5
    80205cd0:	10300713          	li	a4,259
    80205cd4:	0b276063          	bltu	a4,s2,80205d74 <get_path+0x166>
        final[len++] = '/';
    80205cd8:	fd050793          	addi	a5,a0,-48
    80205cdc:	00878533          	add	a0,a5,s0
    80205ce0:	02f00793          	li	a5,47
    80205ce4:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    80205ce8:	fd090793          	addi	a5,s2,-48
    80205cec:	97a2                	add	a5,a5,s0
    80205cee:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205cf2:	8526                	mv	a0,s1
    80205cf4:	ffffb097          	auipc	ra,0xffffb
    80205cf8:	bf2080e7          	jalr	-1038(ra) # 802008e6 <strlen>
    80205cfc:	0125053b          	addw	a0,a0,s2
    80205d00:	10300793          	li	a5,259
    80205d04:	06a7ca63          	blt	a5,a0,80205d78 <get_path+0x16a>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    80205d08:	10400613          	li	a2,260
    80205d0c:	4126063b          	subw	a2,a2,s2
    80205d10:	85a6                	mv	a1,s1
    80205d12:	dc040493          	addi	s1,s0,-576
    80205d16:	01248533          	add	a0,s1,s2
    80205d1a:	ffffb097          	auipc	ra,0xffffb
    80205d1e:	b9a080e7          	jalr	-1126(ra) # 802008b4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    80205d22:	10400613          	li	a2,260
    80205d26:	85a6                	mv	a1,s1
    80205d28:	854e                	mv	a0,s3
    80205d2a:	ffffb097          	auipc	ra,0xffffb
    80205d2e:	b8a080e7          	jalr	-1142(ra) # 802008b4 <safestrcpy>
    return 0;
    80205d32:	4501                	li	a0,0
}
    80205d34:	23813083          	ld	ra,568(sp)
    80205d38:	23013403          	ld	s0,560(sp)
    80205d3c:	22813483          	ld	s1,552(sp)
    80205d40:	22013903          	ld	s2,544(sp)
    80205d44:	21813983          	ld	s3,536(sp)
    80205d48:	24010113          	addi	sp,sp,576
    80205d4c:	8082                	ret
        base_de = myproc()->cwd;
    80205d4e:	ffffc097          	auipc	ra,0xffffc
    80205d52:	e80080e7          	jalr	-384(ra) # 80201bce <myproc>
    80205d56:	44853503          	ld	a0,1096(a0)
    80205d5a:	bf15                	j	80205c8e <get_path+0x80>
    int len = strlen(final);
    80205d5c:	892a                	mv	s2,a0
    80205d5e:	bf51                	j	80205cf2 <get_path+0xe4>
    if (path == 0) return -1;
    80205d60:	557d                	li	a0,-1
}
    80205d62:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    80205d64:	557d                	li	a0,-1
    80205d66:	b7f9                	j	80205d34 <get_path+0x126>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205d68:	557d                	li	a0,-1
    80205d6a:	b7e9                	j	80205d34 <get_path+0x126>
    80205d6c:	557d                	li	a0,-1
    80205d6e:	b7d9                	j	80205d34 <get_path+0x126>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205d70:	557d                	li	a0,-1
    80205d72:	b7c9                	j	80205d34 <get_path+0x126>
        if (len + 1 >= sizeof(final)) return -1;
    80205d74:	557d                	li	a0,-1
    80205d76:	bf7d                	j	80205d34 <get_path+0x126>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205d78:	557d                	li	a0,-1
    80205d7a:	bf6d                	j	80205d34 <get_path+0x126>

0000000080205d7c <sys_openat>:


  uint64
sys_openat(void)
{
    80205d7c:	714d                	addi	sp,sp,-336
    80205d7e:	e686                	sd	ra,328(sp)
    80205d80:	e2a2                	sd	s0,320(sp)
    80205d82:	fe26                	sd	s1,312(sp)
    80205d84:	fa4a                	sd	s2,304(sp)
    80205d86:	f64e                	sd	s3,296(sp)
    80205d88:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80205d8a:	ec440593          	addi	a1,s0,-316
    80205d8e:	4501                	li	a0,0
    80205d90:	ffffd097          	auipc	ra,0xffffd
    80205d94:	32c080e7          	jalr	812(ra) # 802030bc <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    80205d98:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    80205d9a:	0e054d63          	bltz	a0,80205e94 <sys_openat+0x118>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205d9e:	10400613          	li	a2,260
    80205da2:	ec840593          	addi	a1,s0,-312
    80205da6:	4505                	li	a0,1
    80205da8:	ffffd097          	auipc	ra,0xffffd
    80205dac:	398080e7          	jalr	920(ra) # 80203140 <argstr>
    if (argint(0, &dirfd) < 0 ||
    80205db0:	0e054263          	bltz	a0,80205e94 <sys_openat+0x118>
        argint(2, &flags) < 0 ||
    80205db4:	ec040593          	addi	a1,s0,-320
    80205db8:	4509                	li	a0,2
    80205dba:	ffffd097          	auipc	ra,0xffffd
    80205dbe:	302080e7          	jalr	770(ra) # 802030bc <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205dc2:	0c054963          	bltz	a0,80205e94 <sys_openat+0x118>
        argint(3, &mode) < 0)
    80205dc6:	ebc40593          	addi	a1,s0,-324
    80205dca:	450d                	li	a0,3
    80205dcc:	ffffd097          	auipc	ra,0xffffd
    80205dd0:	2f0080e7          	jalr	752(ra) # 802030bc <argint>
        argint(2, &flags) < 0 ||
    80205dd4:	0c054063          	bltz	a0,80205e94 <sys_openat+0x118>
    if (strlen(path) == 0)
    80205dd8:	ec840513          	addi	a0,s0,-312
    80205ddc:	ffffb097          	auipc	ra,0xffffb
    80205de0:	b0a080e7          	jalr	-1270(ra) # 802008e6 <strlen>
    80205de4:	c945                	beqz	a0,80205e94 <sys_openat+0x118>
        return -1;

    if (get_path(path, dirfd) < 0)
    80205de6:	ec442583          	lw	a1,-316(s0)
    80205dea:	ec840513          	addi	a0,s0,-312
    80205dee:	00000097          	auipc	ra,0x0
    80205df2:	e20080e7          	jalr	-480(ra) # 80205c0e <get_path>
    80205df6:	12054263          	bltz	a0,80205f1a <sys_openat+0x19e>
        return -1;

    if (flags & LINUX_O_CREAT) {
    80205dfa:	ec042783          	lw	a5,-320(s0)
    80205dfe:	0407f713          	andi	a4,a5,64
    80205e02:	c709                	beqz	a4,80205e0c <sys_openat+0x90>
        flags |= O_CREATE; 
    80205e04:	2007e793          	ori	a5,a5,512
    80205e08:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    80205e0c:	ec042783          	lw	a5,-320(s0)
    80205e10:	2007f793          	andi	a5,a5,512
    80205e14:	cbc1                	beqz	a5,80205ea4 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    80205e16:	ebc42603          	lw	a2,-324(s0)
    80205e1a:	4589                	li	a1,2
    80205e1c:	ec840513          	addi	a0,s0,-312
    80205e20:	fffff097          	auipc	ra,0xfffff
    80205e24:	29c080e7          	jalr	668(ra) # 802050bc <create>
    80205e28:	892a                	mv	s2,a0
        if (ep == 0)
    80205e2a:	c975                	beqz	a0,80205f1e <sys_openat+0x1a2>
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80205e2c:	ffffe097          	auipc	ra,0xffffe
    80205e30:	240080e7          	jalr	576(ra) # 8020406c <filealloc>
    80205e34:	89aa                	mv	s3,a0
    80205e36:	cd6d                	beqz	a0,80205f30 <sys_openat+0x1b4>
    80205e38:	fffff097          	auipc	ra,0xfffff
    80205e3c:	e74080e7          	jalr	-396(ra) # 80204cac <fdalloc>
    80205e40:	84aa                	mv	s1,a0
    80205e42:	0e054263          	bltz	a0,80205f26 <sys_openat+0x1aa>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    80205e46:	10094783          	lbu	a5,256(s2)
    80205e4a:	8bc1                	andi	a5,a5,16
    80205e4c:	e791                	bnez	a5,80205e58 <sys_openat+0xdc>
    80205e4e:	ec042783          	lw	a5,-320(s0)
    80205e52:	4007f793          	andi	a5,a5,1024
    80205e56:	efc5                	bnez	a5,80205f0e <sys_openat+0x192>
        etrunc(ep);

    f->type = FD_ENTRY;
    80205e58:	4789                	li	a5,2
    80205e5a:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    80205e5e:	ec042783          	lw	a5,-320(s0)
    80205e62:	0047f693          	andi	a3,a5,4
    80205e66:	4701                	li	a4,0
    80205e68:	c299                	beqz	a3,80205e6e <sys_openat+0xf2>
    80205e6a:	10892703          	lw	a4,264(s2)
    80205e6e:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    80205e72:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80205e76:	0017c713          	xori	a4,a5,1
    80205e7a:	8b05                	andi	a4,a4,1
    80205e7c:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    80205e80:	8b8d                	andi	a5,a5,3
    80205e82:	00f037b3          	snez	a5,a5
    80205e86:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    80205e8a:	854a                	mv	a0,s2
    80205e8c:	00002097          	auipc	ra,0x2
    80205e90:	978080e7          	jalr	-1672(ra) # 80207804 <eunlock>
    return fd;
}
    80205e94:	8526                	mv	a0,s1
    80205e96:	60b6                	ld	ra,328(sp)
    80205e98:	6416                	ld	s0,320(sp)
    80205e9a:	74f2                	ld	s1,312(sp)
    80205e9c:	7952                	ld	s2,304(sp)
    80205e9e:	79b2                	ld	s3,296(sp)
    80205ea0:	6171                	addi	sp,sp,336
    80205ea2:	8082                	ret
        if ((ep = ename(path)) == 0)
    80205ea4:	ec840513          	addi	a0,s0,-312
    80205ea8:	00002097          	auipc	ra,0x2
    80205eac:	1ca080e7          	jalr	458(ra) # 80208072 <ename>
    80205eb0:	892a                	mv	s2,a0
    80205eb2:	c925                	beqz	a0,80205f22 <sys_openat+0x1a6>
        elock(ep);
    80205eb4:	00002097          	auipc	ra,0x2
    80205eb8:	91a080e7          	jalr	-1766(ra) # 802077ce <elock>
        if ((flags & O_DIRECTORY) && !(ep->attribute & ATTR_DIRECTORY)) {
    80205ebc:	ec042703          	lw	a4,-320(s0)
    80205ec0:	01175793          	srli	a5,a4,0x11
    80205ec4:	8b85                	andi	a5,a5,1
    80205ec6:	cf9d                	beqz	a5,80205f04 <sys_openat+0x188>
    80205ec8:	10094783          	lbu	a5,256(s2)
    80205ecc:	8bc1                	andi	a5,a5,16
    80205ece:	cf99                	beqz	a5,80205eec <sys_openat+0x170>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    80205ed0:	8b0d                	andi	a4,a4,3
    80205ed2:	df29                	beqz	a4,80205e2c <sys_openat+0xb0>
            eunlock(ep);
    80205ed4:	854a                	mv	a0,s2
    80205ed6:	00002097          	auipc	ra,0x2
    80205eda:	92e080e7          	jalr	-1746(ra) # 80207804 <eunlock>
            eput(ep);
    80205ede:	854a                	mv	a0,s2
    80205ee0:	00002097          	auipc	ra,0x2
    80205ee4:	972080e7          	jalr	-1678(ra) # 80207852 <eput>
            return -1;
    80205ee8:	54fd                	li	s1,-1
    80205eea:	b76d                	j	80205e94 <sys_openat+0x118>
          eunlock(ep);
    80205eec:	854a                	mv	a0,s2
    80205eee:	00002097          	auipc	ra,0x2
    80205ef2:	916080e7          	jalr	-1770(ra) # 80207804 <eunlock>
          eput(ep);
    80205ef6:	854a                	mv	a0,s2
    80205ef8:	00002097          	auipc	ra,0x2
    80205efc:	95a080e7          	jalr	-1702(ra) # 80207852 <eput>
          return -1;
    80205f00:	54fd                	li	s1,-1
    80205f02:	bf49                	j	80205e94 <sys_openat+0x118>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    80205f04:	10094783          	lbu	a5,256(s2)
    80205f08:	8bc1                	andi	a5,a5,16
    80205f0a:	d38d                	beqz	a5,80205e2c <sys_openat+0xb0>
    80205f0c:	b7d1                	j	80205ed0 <sys_openat+0x154>
        etrunc(ep);
    80205f0e:	854a                	mv	a0,s2
    80205f10:	00002097          	auipc	ra,0x2
    80205f14:	854080e7          	jalr	-1964(ra) # 80207764 <etrunc>
    80205f18:	b781                	j	80205e58 <sys_openat+0xdc>
        return -1;
    80205f1a:	54fd                	li	s1,-1
    80205f1c:	bfa5                	j	80205e94 <sys_openat+0x118>
            return -1;
    80205f1e:	54fd                	li	s1,-1
    80205f20:	bf95                	j	80205e94 <sys_openat+0x118>
            return -1;
    80205f22:	54fd                	li	s1,-1
    80205f24:	bf85                	j	80205e94 <sys_openat+0x118>
        if (f) fileclose(f);
    80205f26:	854e                	mv	a0,s3
    80205f28:	ffffe097          	auipc	ra,0xffffe
    80205f2c:	200080e7          	jalr	512(ra) # 80204128 <fileclose>
        eunlock(ep);
    80205f30:	854a                	mv	a0,s2
    80205f32:	00002097          	auipc	ra,0x2
    80205f36:	8d2080e7          	jalr	-1838(ra) # 80207804 <eunlock>
        eput(ep);
    80205f3a:	854a                	mv	a0,s2
    80205f3c:	00002097          	auipc	ra,0x2
    80205f40:	916080e7          	jalr	-1770(ra) # 80207852 <eput>
        return -1;
    80205f44:	54fd                	li	s1,-1
    80205f46:	b7b9                	j	80205e94 <sys_openat+0x118>

0000000080205f48 <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    80205f48:	7169                	addi	sp,sp,-304
    80205f4a:	f606                	sd	ra,296(sp)
    80205f4c:	f222                	sd	s0,288(sp)
    80205f4e:	ee26                	sd	s1,280(sp)
    80205f50:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80205f52:	fdc40593          	addi	a1,s0,-36
    80205f56:	4501                	li	a0,0
    80205f58:	ffffd097          	auipc	ra,0xffffd
    80205f5c:	164080e7          	jalr	356(ra) # 802030bc <argint>
    return -1;
    80205f60:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80205f62:	06054863          	bltz	a0,80205fd2 <sys_mkdirat+0x8a>
    80205f66:	10400613          	li	a2,260
    80205f6a:	ed040593          	addi	a1,s0,-304
    80205f6e:	4505                	li	a0,1
    80205f70:	ffffd097          	auipc	ra,0xffffd
    80205f74:	1d0080e7          	jalr	464(ra) # 80203140 <argstr>
    return -1;
    80205f78:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80205f7a:	04054c63          	bltz	a0,80205fd2 <sys_mkdirat+0x8a>
    80205f7e:	fd840593          	addi	a1,s0,-40
    80205f82:	4509                	li	a0,2
    80205f84:	ffffd097          	auipc	ra,0xffffd
    80205f88:	138080e7          	jalr	312(ra) # 802030bc <argint>
    return -1;
    80205f8c:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80205f8e:	04054263          	bltz	a0,80205fd2 <sys_mkdirat+0x8a>
  if(get_path(path, dirfd) < 0)
    80205f92:	fdc42583          	lw	a1,-36(s0)
    80205f96:	ed040513          	addi	a0,s0,-304
    80205f9a:	00000097          	auipc	ra,0x0
    80205f9e:	c74080e7          	jalr	-908(ra) # 80205c0e <get_path>
    return -1;
    80205fa2:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80205fa4:	02054763          	bltz	a0,80205fd2 <sys_mkdirat+0x8a>
  if((ep = create(path, T_DIR, mode)) == 0)
    80205fa8:	fd842603          	lw	a2,-40(s0)
    80205fac:	4585                	li	a1,1
    80205fae:	ed040513          	addi	a0,s0,-304
    80205fb2:	fffff097          	auipc	ra,0xfffff
    80205fb6:	10a080e7          	jalr	266(ra) # 802050bc <create>
    80205fba:	84aa                	mv	s1,a0
    80205fbc:	c10d                	beqz	a0,80205fde <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    80205fbe:	00002097          	auipc	ra,0x2
    80205fc2:	846080e7          	jalr	-1978(ra) # 80207804 <eunlock>
  eput(ep);
    80205fc6:	8526                	mv	a0,s1
    80205fc8:	00002097          	auipc	ra,0x2
    80205fcc:	88a080e7          	jalr	-1910(ra) # 80207852 <eput>
  return 0;
    80205fd0:	4781                	li	a5,0
}
    80205fd2:	853e                	mv	a0,a5
    80205fd4:	70b2                	ld	ra,296(sp)
    80205fd6:	7412                	ld	s0,288(sp)
    80205fd8:	64f2                	ld	s1,280(sp)
    80205fda:	6155                	addi	sp,sp,304
    80205fdc:	8082                	ret
    return -1;
    80205fde:	57fd                	li	a5,-1
    80205fe0:	bfcd                	j	80205fd2 <sys_mkdirat+0x8a>

0000000080205fe2 <sys_unlink>:

uint64
sys_unlink(void)
{
    80205fe2:	7169                	addi	sp,sp,-304
    80205fe4:	f606                	sd	ra,296(sp)
    80205fe6:	f222                	sd	s0,288(sp)
    80205fe8:	ee26                	sd	s1,280(sp)
    80205fea:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80205fec:	fdc40593          	addi	a1,s0,-36
    80205ff0:	4501                	li	a0,0
    80205ff2:	ffffd097          	auipc	ra,0xffffd
    80205ff6:	0ca080e7          	jalr	202(ra) # 802030bc <argint>
    return -1;
    80205ffa:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80205ffc:	02054d63          	bltz	a0,80206036 <sys_unlink+0x54>
    80206000:	10400613          	li	a2,260
    80206004:	ed040593          	addi	a1,s0,-304
    80206008:	4505                	li	a0,1
    8020600a:	ffffd097          	auipc	ra,0xffffd
    8020600e:	136080e7          	jalr	310(ra) # 80203140 <argstr>
    return -1;
    80206012:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206014:	02054163          	bltz	a0,80206036 <sys_unlink+0x54>
    80206018:	fd840593          	addi	a1,s0,-40
    8020601c:	4509                	li	a0,2
    8020601e:	ffffd097          	auipc	ra,0xffffd
    80206022:	09e080e7          	jalr	158(ra) # 802030bc <argint>
    80206026:	10054363          	bltz	a0,8020612c <sys_unlink+0x14a>
  if(flags != 0 && flags != 0x200)
    8020602a:	fd842703          	lw	a4,-40(s0)
    8020602e:	dff77713          	andi	a4,a4,-513
    return -1;
    80206032:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    80206034:	c719                	beqz	a4,80206042 <sys_unlink+0x60>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    80206036:	853e                	mv	a0,a5
    80206038:	70b2                	ld	ra,296(sp)
    8020603a:	7412                	ld	s0,288(sp)
    8020603c:	64f2                	ld	s1,280(sp)
    8020603e:	6155                	addi	sp,sp,304
    80206040:	8082                	ret
  if(get_path(path, dirfd) < 0)
    80206042:	fdc42583          	lw	a1,-36(s0)
    80206046:	ed040513          	addi	a0,s0,-304
    8020604a:	00000097          	auipc	ra,0x0
    8020604e:	bc4080e7          	jalr	-1084(ra) # 80205c0e <get_path>
    return -1;
    80206052:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206054:	fe0541e3          	bltz	a0,80206036 <sys_unlink+0x54>
  int len = strlen(path);
    80206058:	ed040493          	addi	s1,s0,-304
    8020605c:	8526                	mv	a0,s1
    8020605e:	ffffb097          	auipc	ra,0xffffb
    80206062:	888080e7          	jalr	-1912(ra) # 802008e6 <strlen>
  char *s = path + len - 1;
    80206066:	157d                	addi	a0,a0,-1
    80206068:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    8020606a:	02f00713          	li	a4,47
    8020606e:	86a6                	mv	a3,s1
    80206070:	00956963          	bltu	a0,s1,80206082 <sys_unlink+0xa0>
    80206074:	00054783          	lbu	a5,0(a0)
    80206078:	06e79863          	bne	a5,a4,802060e8 <sys_unlink+0x106>
    s--;
    8020607c:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    8020607e:	fed57be3          	bgeu	a0,a3,80206074 <sys_unlink+0x92>
  if((ep = ename(path)) == NULL)
    80206082:	ed040513          	addi	a0,s0,-304
    80206086:	00002097          	auipc	ra,0x2
    8020608a:	fec080e7          	jalr	-20(ra) # 80208072 <ename>
    8020608e:	84aa                	mv	s1,a0
    80206090:	c155                	beqz	a0,80206134 <sys_unlink+0x152>
  elock(ep);
    80206092:	00001097          	auipc	ra,0x1
    80206096:	73c080e7          	jalr	1852(ra) # 802077ce <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020609a:	1004c783          	lbu	a5,256(s1)
    8020609e:	8bc1                	andi	a5,a5,16
    802060a0:	c799                	beqz	a5,802060ae <sys_unlink+0xcc>
    802060a2:	8526                	mv	a0,s1
    802060a4:	fffff097          	auipc	ra,0xfffff
    802060a8:	c4c080e7          	jalr	-948(ra) # 80204cf0 <isdirempty>
    802060ac:	c525                	beqz	a0,80206114 <sys_unlink+0x132>
  elock(ep->parent);
    802060ae:	1204b503          	ld	a0,288(s1)
    802060b2:	00001097          	auipc	ra,0x1
    802060b6:	71c080e7          	jalr	1820(ra) # 802077ce <elock>
  eremove(ep);
    802060ba:	8526                	mv	a0,s1
    802060bc:	00001097          	auipc	ra,0x1
    802060c0:	5de080e7          	jalr	1502(ra) # 8020769a <eremove>
  eunlock(ep->parent);
    802060c4:	1204b503          	ld	a0,288(s1)
    802060c8:	00001097          	auipc	ra,0x1
    802060cc:	73c080e7          	jalr	1852(ra) # 80207804 <eunlock>
  eunlock(ep);
    802060d0:	8526                	mv	a0,s1
    802060d2:	00001097          	auipc	ra,0x1
    802060d6:	732080e7          	jalr	1842(ra) # 80207804 <eunlock>
  eput(ep);
    802060da:	8526                	mv	a0,s1
    802060dc:	00001097          	auipc	ra,0x1
    802060e0:	776080e7          	jalr	1910(ra) # 80207852 <eput>
  return 0;
    802060e4:	4781                	li	a5,0
    802060e6:	bf81                	j	80206036 <sys_unlink+0x54>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    802060e8:	ed040793          	addi	a5,s0,-304
    802060ec:	f8f56be3          	bltu	a0,a5,80206082 <sys_unlink+0xa0>
    802060f0:	00054703          	lbu	a4,0(a0)
    802060f4:	02e00793          	li	a5,46
    802060f8:	f8f715e3          	bne	a4,a5,80206082 <sys_unlink+0xa0>
    802060fc:	ed040793          	addi	a5,s0,-304
    80206100:	02f50863          	beq	a0,a5,80206130 <sys_unlink+0x14e>
    80206104:	fff54703          	lbu	a4,-1(a0)
    80206108:	02f00793          	li	a5,47
    8020610c:	f6f71be3          	bne	a4,a5,80206082 <sys_unlink+0xa0>
    return -1;
    80206110:	57fd                	li	a5,-1
    80206112:	b715                	j	80206036 <sys_unlink+0x54>
    eunlock(ep);
    80206114:	8526                	mv	a0,s1
    80206116:	00001097          	auipc	ra,0x1
    8020611a:	6ee080e7          	jalr	1774(ra) # 80207804 <eunlock>
    eput(ep);
    8020611e:	8526                	mv	a0,s1
    80206120:	00001097          	auipc	ra,0x1
    80206124:	732080e7          	jalr	1842(ra) # 80207852 <eput>
    return -1;
    80206128:	57fd                	li	a5,-1
    8020612a:	b731                	j	80206036 <sys_unlink+0x54>
    return -1;
    8020612c:	57fd                	li	a5,-1
    8020612e:	b721                	j	80206036 <sys_unlink+0x54>
    return -1;
    80206130:	57fd                	li	a5,-1
    80206132:	b711                	j	80206036 <sys_unlink+0x54>
    return -1;
    80206134:	57fd                	li	a5,-1
    80206136:	b701                	j	80206036 <sys_unlink+0x54>

0000000080206138 <sys_mount>:

uint64 sys_mount(void) {
    80206138:	d9010113          	addi	sp,sp,-624
    8020613c:	26113423          	sd	ra,616(sp)
    80206140:	26813023          	sd	s0,608(sp)
    80206144:	24913c23          	sd	s1,600(sp)
    80206148:	25213823          	sd	s2,592(sp)
    8020614c:	25313423          	sd	s3,584(sp)
    80206150:	1c80                	addi	s0,sp,624
    char dst[FAT32_MAX_PATH];
    char fstype[32];
    int flags;
    uint64 data;
  struct dirent *src_ep = NULL;
    if (argstr(1, dst, FAT32_MAX_PATH) < 0) {
    80206152:	10400613          	li	a2,260
    80206156:	dc040593          	addi	a1,s0,-576
    8020615a:	4505                	li	a0,1
    8020615c:	ffffd097          	auipc	ra,0xffffd
    80206160:	fe4080e7          	jalr	-28(ra) # 80203140 <argstr>
  #ifdef DEBUG
      printf("[sys_mount] argstr dst failed\n");
  #endif
      return -1;
    80206164:	57fd                	li	a5,-1
    if (argstr(1, dst, FAT32_MAX_PATH) < 0) {
    80206166:	22054863          	bltz	a0,80206396 <sys_mount+0x25e>
    }

    if (argstr(0, src, FAT32_MAX_PATH) < 0) {
    8020616a:	10400613          	li	a2,260
    8020616e:	ec840593          	addi	a1,s0,-312
    80206172:	4501                	li	a0,0
    80206174:	ffffd097          	auipc	ra,0xffffd
    80206178:	fcc080e7          	jalr	-52(ra) # 80203140 <argstr>
    8020617c:	0e054163          	bltz	a0,8020625e <sys_mount+0x126>
        src[0] = '\0';
    }
    if (argstr(2, fstype, sizeof(fstype)) < 0) {
    80206180:	02000613          	li	a2,32
    80206184:	da040593          	addi	a1,s0,-608
    80206188:	4509                	li	a0,2
    8020618a:	ffffd097          	auipc	ra,0xffffd
    8020618e:	fb6080e7          	jalr	-74(ra) # 80203140 <argstr>
    80206192:	0c054963          	bltz	a0,80206264 <sys_mount+0x12c>
        fstype[0] = '\0'; 
    }

    // Allow optional arguments (use defaults if missing)
    flags = 0;
    80206196:	d8042e23          	sw	zero,-612(s0)
    data = 0;
    8020619a:	d8043823          	sd	zero,-624(s0)
    if (argint(3, &flags) < 0) {
    8020619e:	d9c40593          	addi	a1,s0,-612
    802061a2:	450d                	li	a0,3
    802061a4:	ffffd097          	auipc	ra,0xffffd
    802061a8:	f18080e7          	jalr	-232(ra) # 802030bc <argint>
    802061ac:	0a054f63          	bltz	a0,8020626a <sys_mount+0x132>
      flags = 0;
    }
    if (argaddr(4, &data) < 0) {
    802061b0:	d9040593          	addi	a1,s0,-624
    802061b4:	4511                	li	a0,4
    802061b6:	ffffd097          	auipc	ra,0xffffd
    802061ba:	f68080e7          	jalr	-152(ra) # 8020311e <argaddr>
    802061be:	0a054963          	bltz	a0,80206270 <sys_mount+0x138>
      data = 0;
    }

    if (get_path(dst, AT_FDCWD) < 0) {
    802061c2:	f9c00593          	li	a1,-100
    802061c6:	dc040513          	addi	a0,s0,-576
    802061ca:	00000097          	auipc	ra,0x0
    802061ce:	a44080e7          	jalr	-1468(ra) # 80205c0e <get_path>
      return -1;
    802061d2:	57fd                	li	a5,-1
    if (get_path(dst, AT_FDCWD) < 0) {
    802061d4:	1c054163          	bltz	a0,80206396 <sys_mount+0x25e>
    }

    struct dirent* dst_ep = ename(dst);
    802061d8:	dc040513          	addi	a0,s0,-576
    802061dc:	00002097          	auipc	ra,0x2
    802061e0:	e96080e7          	jalr	-362(ra) # 80208072 <ename>
    802061e4:	892a                	mv	s2,a0
    if (dst_ep == NULL) {
    802061e6:	1c050663          	beqz	a0,802063b2 <sys_mount+0x27a>
      return -1;
    }

    elock(dst_ep);
    802061ea:	00001097          	auipc	ra,0x1
    802061ee:	5e4080e7          	jalr	1508(ra) # 802077ce <elock>
    if (!(dst_ep->attribute & ATTR_DIRECTORY)) {
    802061f2:	10094783          	lbu	a5,256(s2)
    802061f6:	8bc1                	andi	a5,a5,16
    802061f8:	cfbd                	beqz	a5,80206276 <sys_mount+0x13e>
      eput(dst_ep);
      return -1;
    }

    // Check whether the destination is already a mount point
    int mounted = is_mounted(dst_ep);
    802061fa:	854a                	mv	a0,s2
    802061fc:	00002097          	auipc	ra,0x2
    80206200:	bea080e7          	jalr	-1046(ra) # 80207de6 <is_mounted>
    80206204:	84aa                	mv	s1,a0
    int fmid = find_mount(dst);
    80206206:	dc040513          	addi	a0,s0,-576
    8020620a:	00002097          	auipc	ra,0x2
    8020620e:	c14080e7          	jalr	-1004(ra) # 80207e1e <find_mount>
    if (mounted || fmid >= 0) {
    80206212:	ecb5                	bnez	s1,8020628e <sys_mount+0x156>
    80206214:	06055d63          	bgez	a0,8020628e <sys_mount+0x156>
      eput(dst_ep);
      return -1;
    }

    // If src is specified, resolve and obtain src's dirent
    if (src[0] != '\0') {
    80206218:	ec844783          	lbu	a5,-312(s0)
  struct dirent *src_ep = NULL;
    8020621c:	4981                	li	s3,0
    if (src[0] != '\0') {
    8020621e:	e7c1                	bnez	a5,802062a6 <sys_mount+0x16e>
        }
      }
    }

    int idx = -1;
    for (int i = 0; i < NMOUNT; i++) {
    80206220:	0002d797          	auipc	a5,0x2d
    80206224:	bdc78793          	addi	a5,a5,-1060 # 80232dfc <mounts+0x114>
    80206228:	46c1                	li	a3,16
      if (!mounts[i].used) {
    8020622a:	4398                	lw	a4,0(a5)
    8020622c:	c37d                	beqz	a4,80206312 <sys_mount+0x1da>
    for (int i = 0; i < NMOUNT; i++) {
    8020622e:	2485                	addiw	s1,s1,1
    80206230:	11878793          	addi	a5,a5,280
    80206234:	fed49be3          	bne	s1,a3,8020622a <sys_mount+0xf2>
        idx = i;
        break;
      }
    }
    if (idx == -1) {
      if (src_ep) eput(src_ep);
    80206238:	00098763          	beqz	s3,80206246 <sys_mount+0x10e>
    8020623c:	854e                	mv	a0,s3
    8020623e:	00001097          	auipc	ra,0x1
    80206242:	614080e7          	jalr	1556(ra) # 80207852 <eput>
      eunlock(dst_ep);
    80206246:	854a                	mv	a0,s2
    80206248:	00001097          	auipc	ra,0x1
    8020624c:	5bc080e7          	jalr	1468(ra) # 80207804 <eunlock>
      eput(dst_ep);
    80206250:	854a                	mv	a0,s2
    80206252:	00001097          	auipc	ra,0x1
    80206256:	600080e7          	jalr	1536(ra) # 80207852 <eput>
      return -1;
    8020625a:	57fd                	li	a5,-1
    8020625c:	aa2d                	j	80206396 <sys_mount+0x25e>
        src[0] = '\0';
    8020625e:	ec040423          	sb	zero,-312(s0)
    80206262:	bf39                	j	80206180 <sys_mount+0x48>
        fstype[0] = '\0'; 
    80206264:	da040023          	sb	zero,-608(s0)
    80206268:	b73d                	j	80206196 <sys_mount+0x5e>
      flags = 0;
    8020626a:	d8042e23          	sw	zero,-612(s0)
    8020626e:	b789                	j	802061b0 <sys_mount+0x78>
      data = 0;
    80206270:	d8043823          	sd	zero,-624(s0)
    80206274:	b7b9                	j	802061c2 <sys_mount+0x8a>
      eunlock(dst_ep);
    80206276:	854a                	mv	a0,s2
    80206278:	00001097          	auipc	ra,0x1
    8020627c:	58c080e7          	jalr	1420(ra) # 80207804 <eunlock>
      eput(dst_ep);
    80206280:	854a                	mv	a0,s2
    80206282:	00001097          	auipc	ra,0x1
    80206286:	5d0080e7          	jalr	1488(ra) # 80207852 <eput>
      return -1;
    8020628a:	57fd                	li	a5,-1
    8020628c:	a229                	j	80206396 <sys_mount+0x25e>
      eunlock(dst_ep);
    8020628e:	854a                	mv	a0,s2
    80206290:	00001097          	auipc	ra,0x1
    80206294:	574080e7          	jalr	1396(ra) # 80207804 <eunlock>
      eput(dst_ep);
    80206298:	854a                	mv	a0,s2
    8020629a:	00001097          	auipc	ra,0x1
    8020629e:	5b8080e7          	jalr	1464(ra) # 80207852 <eput>
      return -1;
    802062a2:	57fd                	li	a5,-1
    802062a4:	a8cd                	j	80206396 <sys_mount+0x25e>
      if (get_path(src, AT_FDCWD) < 0) {
    802062a6:	f9c00593          	li	a1,-100
    802062aa:	ec840513          	addi	a0,s0,-312
    802062ae:	00000097          	auipc	ra,0x0
    802062b2:	960080e7          	jalr	-1696(ra) # 80205c0e <get_path>
    802062b6:	04054263          	bltz	a0,802062fa <sys_mount+0x1c2>
      src_ep = ename(src);
    802062ba:	ec840513          	addi	a0,s0,-312
    802062be:	00002097          	auipc	ra,0x2
    802062c2:	db4080e7          	jalr	-588(ra) # 80208072 <ename>
    802062c6:	89aa                	mv	s3,a0
      if (src_ep == NULL) {
    802062c8:	fd21                	bnez	a0,80206220 <sys_mount+0xe8>
        if (strncmp(src, "/dev/", 5) == 0) {
    802062ca:	4615                	li	a2,5
    802062cc:	00005597          	auipc	a1,0x5
    802062d0:	a5458593          	addi	a1,a1,-1452 # 8020ad20 <digits+0x9a0>
    802062d4:	ec840513          	addi	a0,s0,-312
    802062d8:	ffffa097          	auipc	ra,0xffffa
    802062dc:	562080e7          	jalr	1378(ra) # 8020083a <strncmp>
    802062e0:	d121                	beqz	a0,80206220 <sys_mount+0xe8>
          eunlock(dst_ep);
    802062e2:	854a                	mv	a0,s2
    802062e4:	00001097          	auipc	ra,0x1
    802062e8:	520080e7          	jalr	1312(ra) # 80207804 <eunlock>
          eput(dst_ep);
    802062ec:	854a                	mv	a0,s2
    802062ee:	00001097          	auipc	ra,0x1
    802062f2:	564080e7          	jalr	1380(ra) # 80207852 <eput>
          return -1;
    802062f6:	57fd                	li	a5,-1
    802062f8:	a879                	j	80206396 <sys_mount+0x25e>
        eunlock(dst_ep);
    802062fa:	854a                	mv	a0,s2
    802062fc:	00001097          	auipc	ra,0x1
    80206300:	508080e7          	jalr	1288(ra) # 80207804 <eunlock>
        eput(dst_ep);
    80206304:	854a                	mv	a0,s2
    80206306:	00001097          	auipc	ra,0x1
    8020630a:	54c080e7          	jalr	1356(ra) # 80207852 <eput>
        return -1;
    8020630e:	57fd                	li	a5,-1
    80206310:	a059                	j	80206396 <sys_mount+0x25e>
    if (idx == -1) {
    80206312:	57fd                	li	a5,-1
    80206314:	f2f482e3          	beq	s1,a5,80206238 <sys_mount+0x100>
    }

    mounts[idx].dst_de = edup(dst_ep);
    80206318:	854a                	mv	a0,s2
    8020631a:	00001097          	auipc	ra,0x1
    8020631e:	256080e7          	jalr	598(ra) # 80207570 <edup>
    80206322:	11800713          	li	a4,280
    80206326:	02e48733          	mul	a4,s1,a4
    8020632a:	0002d797          	auipc	a5,0x2d
    8020632e:	9be78793          	addi	a5,a5,-1602 # 80232ce8 <mounts>
    80206332:	97ba                	add	a5,a5,a4
    80206334:	e388                	sd	a0,0(a5)
    mounts[idx].src_de = src_ep ? edup(src_ep) : NULL;
    80206336:	08098063          	beqz	s3,802063b6 <sys_mount+0x27e>
    8020633a:	854e                	mv	a0,s3
    8020633c:	00001097          	auipc	ra,0x1
    80206340:	234080e7          	jalr	564(ra) # 80207570 <edup>
    80206344:	0002d717          	auipc	a4,0x2d
    80206348:	9a470713          	addi	a4,a4,-1628 # 80232ce8 <mounts>
    8020634c:	11800793          	li	a5,280
    80206350:	02f487b3          	mul	a5,s1,a5
    80206354:	00f706b3          	add	a3,a4,a5
    80206358:	e688                	sd	a0,8(a3)
    mounts[idx].used = 1;
    8020635a:	4605                	li	a2,1
    8020635c:	10c6aa23          	sw	a2,276(a3) # 2114 <_entry-0x801fdeec>
    safestrcpy(mounts[idx].path, dst, FAT32_MAX_PATH);
    80206360:	07c1                	addi	a5,a5,16
    80206362:	10400613          	li	a2,260
    80206366:	dc040593          	addi	a1,s0,-576
    8020636a:	00f70533          	add	a0,a4,a5
    8020636e:	ffffa097          	auipc	ra,0xffffa
    80206372:	546080e7          	jalr	1350(ra) # 802008b4 <safestrcpy>

    if (src_ep)
      eput(src_ep);
    80206376:	854e                	mv	a0,s3
    80206378:	00001097          	auipc	ra,0x1
    8020637c:	4da080e7          	jalr	1242(ra) # 80207852 <eput>

    eunlock(dst_ep);
    80206380:	854a                	mv	a0,s2
    80206382:	00001097          	auipc	ra,0x1
    80206386:	482080e7          	jalr	1154(ra) # 80207804 <eunlock>
    eput(dst_ep);
    8020638a:	854a                	mv	a0,s2
    8020638c:	00001097          	auipc	ra,0x1
    80206390:	4c6080e7          	jalr	1222(ra) # 80207852 <eput>
    return 0;
    80206394:	4781                	li	a5,0
}
    80206396:	853e                	mv	a0,a5
    80206398:	26813083          	ld	ra,616(sp)
    8020639c:	26013403          	ld	s0,608(sp)
    802063a0:	25813483          	ld	s1,600(sp)
    802063a4:	25013903          	ld	s2,592(sp)
    802063a8:	24813983          	ld	s3,584(sp)
    802063ac:	27010113          	addi	sp,sp,624
    802063b0:	8082                	ret
      return -1;
    802063b2:	57fd                	li	a5,-1
    802063b4:	b7cd                	j	80206396 <sys_mount+0x25e>
    mounts[idx].src_de = src_ep ? edup(src_ep) : NULL;
    802063b6:	0002d517          	auipc	a0,0x2d
    802063ba:	93250513          	addi	a0,a0,-1742 # 80232ce8 <mounts>
    802063be:	11800793          	li	a5,280
    802063c2:	02f484b3          	mul	s1,s1,a5
    802063c6:	009507b3          	add	a5,a0,s1
    802063ca:	0007b423          	sd	zero,8(a5)
    mounts[idx].used = 1;
    802063ce:	4705                	li	a4,1
    802063d0:	10e7aa23          	sw	a4,276(a5)
    safestrcpy(mounts[idx].path, dst, FAT32_MAX_PATH);
    802063d4:	04c1                	addi	s1,s1,16
    802063d6:	10400613          	li	a2,260
    802063da:	dc040593          	addi	a1,s0,-576
    802063de:	9526                	add	a0,a0,s1
    802063e0:	ffffa097          	auipc	ra,0xffffa
    802063e4:	4d4080e7          	jalr	1236(ra) # 802008b4 <safestrcpy>
    if (src_ep)
    802063e8:	bf61                	j	80206380 <sys_mount+0x248>

00000000802063ea <sys_umount>:

uint64 sys_umount(void) {
    802063ea:	7169                	addi	sp,sp,-304
    802063ec:	f606                	sd	ra,296(sp)
    802063ee:	f222                	sd	s0,288(sp)
    802063f0:	ee26                	sd	s1,280(sp)
    802063f2:	ea4a                	sd	s2,272(sp)
    802063f4:	1a00                	addi	s0,sp,304
    char path[FAT32_MAX_PATH];
    int flags;

    // path argument is required
    if (argstr(0, path, FAT32_MAX_PATH) < 0) {
    802063f6:	10400613          	li	a2,260
    802063fa:	ed840593          	addi	a1,s0,-296
    802063fe:	4501                	li	a0,0
    80206400:	ffffd097          	auipc	ra,0xffffd
    80206404:	d40080e7          	jalr	-704(ra) # 80203140 <argstr>
      return -1;
    80206408:	57fd                	li	a5,-1
    if (argstr(0, path, FAT32_MAX_PATH) < 0) {
    8020640a:	0c054a63          	bltz	a0,802064de <sys_umount+0xf4>
    }
    
    argint(1, &flags); 
    8020640e:	ed440593          	addi	a1,s0,-300
    80206412:	4505                	li	a0,1
    80206414:	ffffd097          	auipc	ra,0xffffd
    80206418:	ca8080e7          	jalr	-856(ra) # 802030bc <argint>

    if (get_path(path, AT_FDCWD) < 0)
    8020641c:	f9c00593          	li	a1,-100
    80206420:	ed840513          	addi	a0,s0,-296
    80206424:	fffff097          	auipc	ra,0xfffff
    80206428:	7ea080e7          	jalr	2026(ra) # 80205c0e <get_path>
      return -1;
    8020642c:	57fd                	li	a5,-1
    if (get_path(path, AT_FDCWD) < 0)
    8020642e:	0a054863          	bltz	a0,802064de <sys_umount+0xf4>

    int idx = find_mount(path);
    80206432:	ed840513          	addi	a0,s0,-296
    80206436:	00002097          	auipc	ra,0x2
    8020643a:	9e8080e7          	jalr	-1560(ra) # 80207e1e <find_mount>
    8020643e:	84aa                	mv	s1,a0
    if (idx < 0)
    80206440:	0a054663          	bltz	a0,802064ec <sys_umount+0x102>
      return -1;
    if (mounts[idx].dst_de) {
    80206444:	11800713          	li	a4,280
    80206448:	02e50733          	mul	a4,a0,a4
    8020644c:	0002d797          	auipc	a5,0x2d
    80206450:	89c78793          	addi	a5,a5,-1892 # 80232ce8 <mounts>
    80206454:	97ba                	add	a5,a5,a4
    80206456:	6388                	ld	a0,0(a5)
    80206458:	c105                	beqz	a0,80206478 <sys_umount+0x8e>
      eput(mounts[idx].dst_de);
    8020645a:	00001097          	auipc	ra,0x1
    8020645e:	3f8080e7          	jalr	1016(ra) # 80207852 <eput>
      mounts[idx].dst_de = NULL;
    80206462:	11800713          	li	a4,280
    80206466:	02e48733          	mul	a4,s1,a4
    8020646a:	0002d797          	auipc	a5,0x2d
    8020646e:	87e78793          	addi	a5,a5,-1922 # 80232ce8 <mounts>
    80206472:	97ba                	add	a5,a5,a4
    80206474:	0007b023          	sd	zero,0(a5)
    }
    if (mounts[idx].src_de) {
    80206478:	11800713          	li	a4,280
    8020647c:	02e48733          	mul	a4,s1,a4
    80206480:	0002d797          	auipc	a5,0x2d
    80206484:	86878793          	addi	a5,a5,-1944 # 80232ce8 <mounts>
    80206488:	97ba                	add	a5,a5,a4
    8020648a:	6788                	ld	a0,8(a5)
    8020648c:	c105                	beqz	a0,802064ac <sys_umount+0xc2>
      eput(mounts[idx].src_de);
    8020648e:	00001097          	auipc	ra,0x1
    80206492:	3c4080e7          	jalr	964(ra) # 80207852 <eput>
      mounts[idx].src_de = NULL;
    80206496:	11800713          	li	a4,280
    8020649a:	02e48733          	mul	a4,s1,a4
    8020649e:	0002d797          	auipc	a5,0x2d
    802064a2:	84a78793          	addi	a5,a5,-1974 # 80232ce8 <mounts>
    802064a6:	97ba                	add	a5,a5,a4
    802064a8:	0007b423          	sd	zero,8(a5)
    }

    safestrcpy(mounts[idx].path, "", FAT32_MAX_PATH);
    802064ac:	11800793          	li	a5,280
    802064b0:	02f484b3          	mul	s1,s1,a5
    802064b4:	01048513          	addi	a0,s1,16
    802064b8:	0002d917          	auipc	s2,0x2d
    802064bc:	83090913          	addi	s2,s2,-2000 # 80232ce8 <mounts>
    802064c0:	10400613          	li	a2,260
    802064c4:	00004597          	auipc	a1,0x4
    802064c8:	0e458593          	addi	a1,a1,228 # 8020a5a8 <digits+0x228>
    802064cc:	954a                	add	a0,a0,s2
    802064ce:	ffffa097          	auipc	ra,0xffffa
    802064d2:	3e6080e7          	jalr	998(ra) # 802008b4 <safestrcpy>
    mounts[idx].used = 0;
    802064d6:	9926                	add	s2,s2,s1
    802064d8:	10092a23          	sw	zero,276(s2)

    return 0;
    802064dc:	4781                	li	a5,0
}
    802064de:	853e                	mv	a0,a5
    802064e0:	70b2                	ld	ra,296(sp)
    802064e2:	7412                	ld	s0,288(sp)
    802064e4:	64f2                	ld	s1,280(sp)
    802064e6:	6952                	ld	s2,272(sp)
    802064e8:	6155                	addi	sp,sp,304
    802064ea:	8082                	ret
      return -1;
    802064ec:	57fd                	li	a5,-1
    802064ee:	bfc5                	j	802064de <sys_umount+0xf4>

00000000802064f0 <kernelvec>:
    802064f0:	7111                	addi	sp,sp,-256
    802064f2:	e006                	sd	ra,0(sp)
    802064f4:	e40a                	sd	sp,8(sp)
    802064f6:	e80e                	sd	gp,16(sp)
    802064f8:	ec12                	sd	tp,24(sp)
    802064fa:	f016                	sd	t0,32(sp)
    802064fc:	f41a                	sd	t1,40(sp)
    802064fe:	f81e                	sd	t2,48(sp)
    80206500:	fc22                	sd	s0,56(sp)
    80206502:	e0a6                	sd	s1,64(sp)
    80206504:	e4aa                	sd	a0,72(sp)
    80206506:	e8ae                	sd	a1,80(sp)
    80206508:	ecb2                	sd	a2,88(sp)
    8020650a:	f0b6                	sd	a3,96(sp)
    8020650c:	f4ba                	sd	a4,104(sp)
    8020650e:	f8be                	sd	a5,112(sp)
    80206510:	fcc2                	sd	a6,120(sp)
    80206512:	e146                	sd	a7,128(sp)
    80206514:	e54a                	sd	s2,136(sp)
    80206516:	e94e                	sd	s3,144(sp)
    80206518:	ed52                	sd	s4,152(sp)
    8020651a:	f156                	sd	s5,160(sp)
    8020651c:	f55a                	sd	s6,168(sp)
    8020651e:	f95e                	sd	s7,176(sp)
    80206520:	fd62                	sd	s8,184(sp)
    80206522:	e1e6                	sd	s9,192(sp)
    80206524:	e5ea                	sd	s10,200(sp)
    80206526:	e9ee                	sd	s11,208(sp)
    80206528:	edf2                	sd	t3,216(sp)
    8020652a:	f1f6                	sd	t4,224(sp)
    8020652c:	f5fa                	sd	t5,232(sp)
    8020652e:	f9fe                	sd	t6,240(sp)
    80206530:	961fc0ef          	jal	ra,80202e90 <kerneltrap>
    80206534:	6082                	ld	ra,0(sp)
    80206536:	6122                	ld	sp,8(sp)
    80206538:	61c2                	ld	gp,16(sp)
    8020653a:	7282                	ld	t0,32(sp)
    8020653c:	7322                	ld	t1,40(sp)
    8020653e:	73c2                	ld	t2,48(sp)
    80206540:	7462                	ld	s0,56(sp)
    80206542:	6486                	ld	s1,64(sp)
    80206544:	6526                	ld	a0,72(sp)
    80206546:	65c6                	ld	a1,80(sp)
    80206548:	6666                	ld	a2,88(sp)
    8020654a:	7686                	ld	a3,96(sp)
    8020654c:	7726                	ld	a4,104(sp)
    8020654e:	77c6                	ld	a5,112(sp)
    80206550:	7866                	ld	a6,120(sp)
    80206552:	688a                	ld	a7,128(sp)
    80206554:	692a                	ld	s2,136(sp)
    80206556:	69ca                	ld	s3,144(sp)
    80206558:	6a6a                	ld	s4,152(sp)
    8020655a:	7a8a                	ld	s5,160(sp)
    8020655c:	7b2a                	ld	s6,168(sp)
    8020655e:	7bca                	ld	s7,176(sp)
    80206560:	7c6a                	ld	s8,184(sp)
    80206562:	6c8e                	ld	s9,192(sp)
    80206564:	6d2e                	ld	s10,200(sp)
    80206566:	6dce                	ld	s11,208(sp)
    80206568:	6e6e                	ld	t3,216(sp)
    8020656a:	7e8e                	ld	t4,224(sp)
    8020656c:	7f2e                	ld	t5,232(sp)
    8020656e:	7fce                	ld	t6,240(sp)
    80206570:	6111                	addi	sp,sp,256
    80206572:	10200073          	sret
	...

000000008020657e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020657e:	1141                	addi	sp,sp,-16
    80206580:	e406                	sd	ra,8(sp)
    80206582:	e022                	sd	s0,0(sp)
    80206584:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80206586:	00004597          	auipc	a1,0x4
    8020658a:	7a258593          	addi	a1,a1,1954 # 8020ad28 <digits+0x9a8>
    8020658e:	0002e517          	auipc	a0,0x2e
    80206592:	8da50513          	addi	a0,a0,-1830 # 80233e68 <tickslock>
    80206596:	ffffa097          	auipc	ra,0xffffa
    8020659a:	0ec080e7          	jalr	236(ra) # 80200682 <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020659e:	60a2                	ld	ra,8(sp)
    802065a0:	6402                	ld	s0,0(sp)
    802065a2:	0141                	addi	sp,sp,16
    802065a4:	8082                	ret

00000000802065a6 <set_next_timeout>:

void
set_next_timeout() {
    802065a6:	1141                	addi	sp,sp,-16
    802065a8:	e422                	sd	s0,8(sp)
    802065aa:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    802065ac:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    802065b0:	001dc7b7          	lui	a5,0x1dc
    802065b4:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    802065b8:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    802065ba:	4581                	li	a1,0
    802065bc:	4601                	li	a2,0
    802065be:	4681                	li	a3,0
    802065c0:	4881                	li	a7,0
    802065c2:	00000073          	ecall
}
    802065c6:	6422                	ld	s0,8(sp)
    802065c8:	0141                	addi	sp,sp,16
    802065ca:	8082                	ret

00000000802065cc <timer_tick>:

void timer_tick() {
    802065cc:	1101                	addi	sp,sp,-32
    802065ce:	ec06                	sd	ra,24(sp)
    802065d0:	e822                	sd	s0,16(sp)
    802065d2:	e426                	sd	s1,8(sp)
    802065d4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    802065d6:	0002e497          	auipc	s1,0x2e
    802065da:	89248493          	addi	s1,s1,-1902 # 80233e68 <tickslock>
    802065de:	8526                	mv	a0,s1
    802065e0:	ffffa097          	auipc	ra,0xffffa
    802065e4:	0e6080e7          	jalr	230(ra) # 802006c6 <acquire>
    ticks++;
    802065e8:	4c9c                	lw	a5,24(s1)
    802065ea:	2785                	addiw	a5,a5,1
    802065ec:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802065ee:	0002e517          	auipc	a0,0x2e
    802065f2:	89250513          	addi	a0,a0,-1902 # 80233e80 <ticks>
    802065f6:	ffffc097          	auipc	ra,0xffffc
    802065fa:	062080e7          	jalr	98(ra) # 80202658 <wakeup>
    release(&tickslock);
    802065fe:	8526                	mv	a0,s1
    80206600:	ffffa097          	auipc	ra,0xffffa
    80206604:	11a080e7          	jalr	282(ra) # 8020071a <release>
    set_next_timeout();
    80206608:	00000097          	auipc	ra,0x0
    8020660c:	f9e080e7          	jalr	-98(ra) # 802065a6 <set_next_timeout>
}
    80206610:	60e2                	ld	ra,24(sp)
    80206612:	6442                	ld	s0,16(sp)
    80206614:	64a2                	ld	s1,8(sp)
    80206616:	6105                	addi	sp,sp,32
    80206618:	8082                	ret

000000008020661a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020661a:	1141                	addi	sp,sp,-16
    8020661c:	e406                	sd	ra,8(sp)
    8020661e:	e022                	sd	s0,0(sp)
    80206620:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80206622:	00002097          	auipc	ra,0x2
    80206626:	f8a080e7          	jalr	-118(ra) # 802085ac <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020662a:	60a2                	ld	ra,8(sp)
    8020662c:	6402                	ld	s0,0(sp)
    8020662e:	0141                	addi	sp,sp,16
    80206630:	8082                	ret

0000000080206632 <disk_read>:

void disk_read(struct buf *b)
{
    80206632:	1141                	addi	sp,sp,-16
    80206634:	e406                	sd	ra,8(sp)
    80206636:	e022                	sd	s0,0(sp)
    80206638:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020663a:	4581                	li	a1,0
    8020663c:	00002097          	auipc	ra,0x2
    80206640:	0f6080e7          	jalr	246(ra) # 80208732 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80206644:	60a2                	ld	ra,8(sp)
    80206646:	6402                	ld	s0,0(sp)
    80206648:	0141                	addi	sp,sp,16
    8020664a:	8082                	ret

000000008020664c <disk_write>:

void disk_write(struct buf *b)
{
    8020664c:	1141                	addi	sp,sp,-16
    8020664e:	e406                	sd	ra,8(sp)
    80206650:	e022                	sd	s0,0(sp)
    80206652:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80206654:	4585                	li	a1,1
    80206656:	00002097          	auipc	ra,0x2
    8020665a:	0dc080e7          	jalr	220(ra) # 80208732 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020665e:	60a2                	ld	ra,8(sp)
    80206660:	6402                	ld	s0,0(sp)
    80206662:	0141                	addi	sp,sp,16
    80206664:	8082                	ret

0000000080206666 <disk_intr>:

void disk_intr(void)
{
    80206666:	1141                	addi	sp,sp,-16
    80206668:	e406                	sd	ra,8(sp)
    8020666a:	e022                	sd	s0,0(sp)
    8020666c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020666e:	00002097          	auipc	ra,0x2
    80206672:	350080e7          	jalr	848(ra) # 802089be <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80206676:	60a2                	ld	ra,8(sp)
    80206678:	6402                	ld	s0,0(sp)
    8020667a:	0141                	addi	sp,sp,16
    8020667c:	8082                	ret

000000008020667e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020667e:	1101                	addi	sp,sp,-32
    80206680:	ec06                	sd	ra,24(sp)
    80206682:	e822                	sd	s0,16(sp)
    80206684:	e426                	sd	s1,8(sp)
    80206686:	e04a                	sd	s2,0(sp)
    80206688:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    8020668a:	100007b7          	lui	a5,0x10000
    8020668e:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    80206690:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80206692:	00a7ea63          	bltu	a5,a0,802066a6 <read_fat+0x28>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206696:	0002d797          	auipc	a5,0x2d
    8020669a:	7fa7a783          	lw	a5,2042(a5) # 80233e90 <fat+0x8>
    8020669e:	2785                	addiw	a5,a5,1
        return 0;
    802066a0:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802066a2:	00a7f963          	bgeu	a5,a0,802066b4 <read_fat+0x36>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    802066a6:	8526                	mv	a0,s1
    802066a8:	60e2                	ld	ra,24(sp)
    802066aa:	6442                	ld	s0,16(sp)
    802066ac:	64a2                	ld	s1,8(sp)
    802066ae:	6902                	ld	s2,0(sp)
    802066b0:	6105                	addi	sp,sp,32
    802066b2:	8082                	ret
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802066b4:	0025149b          	slliw	s1,a0,0x2
    802066b8:	0002d917          	auipc	s2,0x2d
    802066bc:	7d090913          	addi	s2,s2,2000 # 80233e88 <fat>
    802066c0:	01095783          	lhu	a5,16(s2)
    802066c4:	02f4d7bb          	divuw	a5,s1,a5
    802066c8:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    802066cc:	9dbd                	addw	a1,a1,a5
    802066ce:	4501                	li	a0,0
    802066d0:	ffffd097          	auipc	ra,0xffffd
    802066d4:	5d8080e7          	jalr	1496(ra) # 80203ca8 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802066d8:	01095783          	lhu	a5,16(s2)
    802066dc:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    802066e0:	1482                	slli	s1,s1,0x20
    802066e2:	9081                	srli	s1,s1,0x20
    802066e4:	009507b3          	add	a5,a0,s1
    802066e8:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802066ea:	ffffd097          	auipc	ra,0xffffd
    802066ee:	6ea080e7          	jalr	1770(ra) # 80203dd4 <brelse>
    return next_clus;
    802066f2:	bf55                	j	802066a6 <read_fat+0x28>

00000000802066f4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    802066f4:	711d                	addi	sp,sp,-96
    802066f6:	ec86                	sd	ra,88(sp)
    802066f8:	e8a2                	sd	s0,80(sp)
    802066fa:	e4a6                	sd	s1,72(sp)
    802066fc:	e0ca                	sd	s2,64(sp)
    802066fe:	fc4e                	sd	s3,56(sp)
    80206700:	f852                	sd	s4,48(sp)
    80206702:	f456                	sd	s5,40(sp)
    80206704:	f05a                	sd	s6,32(sp)
    80206706:	ec5e                	sd	s7,24(sp)
    80206708:	e862                	sd	s8,16(sp)
    8020670a:	e466                	sd	s9,8(sp)
    8020670c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020670e:	0002d797          	auipc	a5,0x2d
    80206712:	77a78793          	addi	a5,a5,1914 # 80233e88 <fat>
    80206716:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020671a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020671e:	539c                	lw	a5,32(a5)
    80206720:	10078363          	beqz	a5,80206826 <alloc_clus+0x132>
    80206724:	0029591b          	srliw	s2,s2,0x2
    80206728:	0009099b          	sext.w	s3,s2
    8020672c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020672e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206732:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206734:	0002dc97          	auipc	s9,0x2d
    80206738:	754c8c93          	addi	s9,s9,1876 # 80233e88 <fat>
    8020673c:	a0c9                	j	802067fe <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020673e:	100007b7          	lui	a5,0x10000
    80206742:	17fd                	addi	a5,a5,-1 # fffffff <_entry-0x70200001>
    80206744:	c29c                	sw	a5,0(a3)
                bwrite(b);
    80206746:	8552                	mv	a0,s4
    80206748:	ffffd097          	auipc	ra,0xffffd
    8020674c:	650080e7          	jalr	1616(ra) # 80203d98 <bwrite>
                brelse(b);
    80206750:	8552                	mv	a0,s4
    80206752:	ffffd097          	auipc	ra,0xffffd
    80206756:	682080e7          	jalr	1666(ra) # 80203dd4 <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020675a:	0369093b          	mulw	s2,s2,s6
    8020675e:	0099093b          	addw	s2,s2,s1
    80206762:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206766:	0002d717          	auipc	a4,0x2d
    8020676a:	72270713          	addi	a4,a4,1826 # 80233e88 <fat>
    8020676e:	01274783          	lbu	a5,18(a4)
    80206772:	ffe9099b          	addiw	s3,s2,-2
    80206776:	02f989bb          	mulw	s3,s3,a5
    8020677a:	4318                	lw	a4,0(a4)
    8020677c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206780:	c7b1                	beqz	a5,802067cc <alloc_clus+0xd8>
    80206782:	4901                	li	s2,0
    80206784:	0002da17          	auipc	s4,0x2d
    80206788:	704a0a13          	addi	s4,s4,1796 # 80233e88 <fat>
        b = bread(0, sec++);
    8020678c:	013905bb          	addw	a1,s2,s3
    80206790:	4501                	li	a0,0
    80206792:	ffffd097          	auipc	ra,0xffffd
    80206796:	516080e7          	jalr	1302(ra) # 80203ca8 <bread>
    8020679a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020679c:	20000613          	li	a2,512
    802067a0:	4581                	li	a1,0
    802067a2:	05850513          	addi	a0,a0,88
    802067a6:	ffffa097          	auipc	ra,0xffffa
    802067aa:	fbc080e7          	jalr	-68(ra) # 80200762 <memset>
        bwrite(b);
    802067ae:	8526                	mv	a0,s1
    802067b0:	ffffd097          	auipc	ra,0xffffd
    802067b4:	5e8080e7          	jalr	1512(ra) # 80203d98 <bwrite>
        brelse(b);
    802067b8:	8526                	mv	a0,s1
    802067ba:	ffffd097          	auipc	ra,0xffffd
    802067be:	61a080e7          	jalr	1562(ra) # 80203dd4 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802067c2:	2905                	addiw	s2,s2,1
    802067c4:	012a4783          	lbu	a5,18(s4)
    802067c8:	fcf942e3          	blt	s2,a5,8020678c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    802067cc:	8556                	mv	a0,s5
    802067ce:	60e6                	ld	ra,88(sp)
    802067d0:	6446                	ld	s0,80(sp)
    802067d2:	64a6                	ld	s1,72(sp)
    802067d4:	6906                	ld	s2,64(sp)
    802067d6:	79e2                	ld	s3,56(sp)
    802067d8:	7a42                	ld	s4,48(sp)
    802067da:	7aa2                	ld	s5,40(sp)
    802067dc:	7b02                	ld	s6,32(sp)
    802067de:	6be2                	ld	s7,24(sp)
    802067e0:	6c42                	ld	s8,16(sp)
    802067e2:	6ca2                	ld	s9,8(sp)
    802067e4:	6125                	addi	sp,sp,96
    802067e6:	8082                	ret
        brelse(b);
    802067e8:	8552                	mv	a0,s4
    802067ea:	ffffd097          	auipc	ra,0xffffd
    802067ee:	5ea080e7          	jalr	1514(ra) # 80203dd4 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802067f2:	2b05                	addiw	s6,s6,1
    802067f4:	2b85                	addiw	s7,s7,1 # fffffffffffff001 <ebss_clear+0xffffffff7fdc3001>
    802067f6:	020ca783          	lw	a5,32(s9)
    802067fa:	02fb7663          	bgeu	s6,a5,80206826 <alloc_clus+0x132>
        b = bread(dev, sec);
    802067fe:	85de                	mv	a1,s7
    80206800:	8556                	mv	a0,s5
    80206802:	ffffd097          	auipc	ra,0xffffd
    80206806:	4a6080e7          	jalr	1190(ra) # 80203ca8 <bread>
    8020680a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020680c:	fc098ee3          	beqz	s3,802067e8 <alloc_clus+0xf4>
    80206810:	05850793          	addi	a5,a0,88
    80206814:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80206816:	86be                	mv	a3,a5
    80206818:	4398                	lw	a4,0(a5)
    8020681a:	d315                	beqz	a4,8020673e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020681c:	2485                	addiw	s1,s1,1
    8020681e:	0791                	addi	a5,a5,4
    80206820:	fe999be3          	bne	s3,s1,80206816 <alloc_clus+0x122>
    80206824:	b7d1                	j	802067e8 <alloc_clus+0xf4>
    panic("no clusters");
    80206826:	00004517          	auipc	a0,0x4
    8020682a:	50a50513          	addi	a0,a0,1290 # 8020ad30 <digits+0x9b0>
    8020682e:	ffffa097          	auipc	ra,0xffffa
    80206832:	916080e7          	jalr	-1770(ra) # 80200144 <panic>

0000000080206836 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206836:	0002d797          	auipc	a5,0x2d
    8020683a:	65a7a783          	lw	a5,1626(a5) # 80233e90 <fat+0x8>
    8020683e:	2785                	addiw	a5,a5,1
    80206840:	06a7e963          	bltu	a5,a0,802068b2 <write_fat+0x7c>
{
    80206844:	7179                	addi	sp,sp,-48
    80206846:	f406                	sd	ra,40(sp)
    80206848:	f022                	sd	s0,32(sp)
    8020684a:	ec26                	sd	s1,24(sp)
    8020684c:	e84a                	sd	s2,16(sp)
    8020684e:	e44e                	sd	s3,8(sp)
    80206850:	e052                	sd	s4,0(sp)
    80206852:	1800                	addi	s0,sp,48
    80206854:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206856:	0025149b          	slliw	s1,a0,0x2
    8020685a:	0002da17          	auipc	s4,0x2d
    8020685e:	62ea0a13          	addi	s4,s4,1582 # 80233e88 <fat>
    80206862:	010a5783          	lhu	a5,16(s4)
    80206866:	02f4d7bb          	divuw	a5,s1,a5
    8020686a:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020686e:	9dbd                	addw	a1,a1,a5
    80206870:	4501                	li	a0,0
    80206872:	ffffd097          	auipc	ra,0xffffd
    80206876:	436080e7          	jalr	1078(ra) # 80203ca8 <bread>
    8020687a:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020687c:	010a5783          	lhu	a5,16(s4)
    80206880:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80206884:	1482                	slli	s1,s1,0x20
    80206886:	9081                	srli	s1,s1,0x20
    80206888:	94aa                	add	s1,s1,a0
    8020688a:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020688e:	ffffd097          	auipc	ra,0xffffd
    80206892:	50a080e7          	jalr	1290(ra) # 80203d98 <bwrite>
    brelse(b);
    80206896:	854a                	mv	a0,s2
    80206898:	ffffd097          	auipc	ra,0xffffd
    8020689c:	53c080e7          	jalr	1340(ra) # 80203dd4 <brelse>
    return 0;
    802068a0:	4501                	li	a0,0
}
    802068a2:	70a2                	ld	ra,40(sp)
    802068a4:	7402                	ld	s0,32(sp)
    802068a6:	64e2                	ld	s1,24(sp)
    802068a8:	6942                	ld	s2,16(sp)
    802068aa:	69a2                	ld	s3,8(sp)
    802068ac:	6a02                	ld	s4,0(sp)
    802068ae:	6145                	addi	sp,sp,48
    802068b0:	8082                	ret
        return -1;
    802068b2:	557d                	li	a0,-1
}
    802068b4:	8082                	ret

00000000802068b6 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    802068b6:	715d                	addi	sp,sp,-80
    802068b8:	e486                	sd	ra,72(sp)
    802068ba:	e0a2                	sd	s0,64(sp)
    802068bc:	fc26                	sd	s1,56(sp)
    802068be:	f84a                	sd	s2,48(sp)
    802068c0:	f44e                	sd	s3,40(sp)
    802068c2:	f052                	sd	s4,32(sp)
    802068c4:	ec56                	sd	s5,24(sp)
    802068c6:	e85a                	sd	s6,16(sp)
    802068c8:	e45e                	sd	s7,8(sp)
    802068ca:	0880                	addi	s0,sp,80
    802068cc:	84aa                	mv	s1,a0
    802068ce:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    802068d0:	0002db97          	auipc	s7,0x2d
    802068d4:	5c4bab83          	lw	s7,1476(s7) # 80233e94 <fat+0xc>
    802068d8:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802068dc:	11052703          	lw	a4,272(a0)
    802068e0:	07377563          	bgeu	a4,s3,8020694a <reloc_clus+0x94>
    802068e4:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802068e6:	10000ab7          	lui	s5,0x10000
    802068ea:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802068ec:	a81d                	j	80206922 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802068ee:	1144c503          	lbu	a0,276(s1)
    802068f2:	00000097          	auipc	ra,0x0
    802068f6:	e02080e7          	jalr	-510(ra) # 802066f4 <alloc_clus>
    802068fa:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802068fe:	85ca                	mv	a1,s2
    80206900:	10c4a503          	lw	a0,268(s1)
    80206904:	00000097          	auipc	ra,0x0
    80206908:	f32080e7          	jalr	-206(ra) # 80206836 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    8020690c:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    80206910:	1104a783          	lw	a5,272(s1)
    80206914:	2785                	addiw	a5,a5,1
    80206916:	0007871b          	sext.w	a4,a5
    8020691a:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    8020691e:	03377663          	bgeu	a4,s3,8020694a <reloc_clus+0x94>
        int clus = read_fat(entry->cur_clus);
    80206922:	10c4a503          	lw	a0,268(s1)
    80206926:	00000097          	auipc	ra,0x0
    8020692a:	d58080e7          	jalr	-680(ra) # 8020667e <read_fat>
    8020692e:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206932:	fd2adde3          	bge	s5,s2,8020690c <reloc_clus+0x56>
            if (alloc) {
    80206936:	fa0b1ce3          	bnez	s6,802068ee <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    8020693a:	1044a783          	lw	a5,260(s1)
    8020693e:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80206942:	1004a823          	sw	zero,272(s1)
                return -1;
    80206946:	557d                	li	a0,-1
    80206948:	a881                	j	80206998 <reloc_clus+0xe2>
    }
    if (clus_num < entry->clus_cnt) {
    8020694a:	04e9f163          	bgeu	s3,a4,8020698c <reloc_clus+0xd6>
        entry->cur_clus = entry->first_clus;
    8020694e:	1044a783          	lw	a5,260(s1)
    80206952:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    80206956:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020695a:	037a6963          	bltu	s4,s7,8020698c <reloc_clus+0xd6>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    8020695e:	10000937          	lui	s2,0x10000
    80206962:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    80206964:	10c4a503          	lw	a0,268(s1)
    80206968:	00000097          	auipc	ra,0x0
    8020696c:	d16080e7          	jalr	-746(ra) # 8020667e <read_fat>
    80206970:	2501                	sext.w	a0,a0
    80206972:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    80206976:	02a96c63          	bltu	s2,a0,802069ae <reloc_clus+0xf8>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    8020697a:	1104a783          	lw	a5,272(s1)
    8020697e:	2785                	addiw	a5,a5,1
    80206980:	0007871b          	sext.w	a4,a5
    80206984:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206988:	fd376ee3          	bltu	a4,s3,80206964 <reloc_clus+0xae>
        }
    }
    return off % fat.byts_per_clus;
    8020698c:	0002d797          	auipc	a5,0x2d
    80206990:	5087a783          	lw	a5,1288(a5) # 80233e94 <fat+0xc>
    80206994:	02fa753b          	remuw	a0,s4,a5
}
    80206998:	60a6                	ld	ra,72(sp)
    8020699a:	6406                	ld	s0,64(sp)
    8020699c:	74e2                	ld	s1,56(sp)
    8020699e:	7942                	ld	s2,48(sp)
    802069a0:	79a2                	ld	s3,40(sp)
    802069a2:	7a02                	ld	s4,32(sp)
    802069a4:	6ae2                	ld	s5,24(sp)
    802069a6:	6b42                	ld	s6,16(sp)
    802069a8:	6ba2                	ld	s7,8(sp)
    802069aa:	6161                	addi	sp,sp,80
    802069ac:	8082                	ret
                panic("reloc_clus");
    802069ae:	00004517          	auipc	a0,0x4
    802069b2:	39250513          	addi	a0,a0,914 # 8020ad40 <digits+0x9c0>
    802069b6:	ffff9097          	auipc	ra,0xffff9
    802069ba:	78e080e7          	jalr	1934(ra) # 80200144 <panic>

00000000802069be <rw_clus>:
{
    802069be:	7119                	addi	sp,sp,-128
    802069c0:	fc86                	sd	ra,120(sp)
    802069c2:	f8a2                	sd	s0,112(sp)
    802069c4:	f4a6                	sd	s1,104(sp)
    802069c6:	f0ca                	sd	s2,96(sp)
    802069c8:	ecce                	sd	s3,88(sp)
    802069ca:	e8d2                	sd	s4,80(sp)
    802069cc:	e4d6                	sd	s5,72(sp)
    802069ce:	e0da                	sd	s6,64(sp)
    802069d0:	fc5e                	sd	s7,56(sp)
    802069d2:	f862                	sd	s8,48(sp)
    802069d4:	f466                	sd	s9,40(sp)
    802069d6:	f06a                	sd	s10,32(sp)
    802069d8:	ec6e                	sd	s11,24(sp)
    802069da:	0100                	addi	s0,sp,128
    802069dc:	f8c43423          	sd	a2,-120(s0)
    802069e0:	8b36                	mv	s6,a3
    802069e2:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    802069e4:	00f706bb          	addw	a3,a4,a5
    802069e8:	0002d797          	auipc	a5,0x2d
    802069ec:	4ac7a783          	lw	a5,1196(a5) # 80233e94 <fat+0xc>
    802069f0:	02d7ef63          	bltu	a5,a3,80206a2e <rw_clus+0x70>
    802069f4:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802069f6:	0002d797          	auipc	a5,0x2d
    802069fa:	49278793          	addi	a5,a5,1170 # 80233e88 <fat>
    802069fe:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206a02:	ffe5099b          	addiw	s3,a0,-2
    80206a06:	0127c603          	lbu	a2,18(a5)
    80206a0a:	02c989bb          	mulw	s3,s3,a2
    80206a0e:	439c                	lw	a5,0(a5)
    80206a10:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206a14:	02d757bb          	divuw	a5,a4,a3
    80206a18:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80206a1c:	02d77abb          	remuw	s5,a4,a3
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206a20:	0e0c0363          	beqz	s8,80206b06 <rw_clus+0x148>
    80206a24:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206a26:	20000d93          	li	s11,512
        if (bad == -1) {
    80206a2a:	5d7d                	li	s10,-1
    80206a2c:	a095                	j	80206a90 <rw_clus+0xd2>
        panic("offset out of range");
    80206a2e:	00004517          	auipc	a0,0x4
    80206a32:	32250513          	addi	a0,a0,802 # 8020ad50 <digits+0x9d0>
    80206a36:	ffff9097          	auipc	ra,0xffff9
    80206a3a:	70e080e7          	jalr	1806(ra) # 80200144 <panic>
                bwrite(bp);
    80206a3e:	854a                	mv	a0,s2
    80206a40:	ffffd097          	auipc	ra,0xffffd
    80206a44:	358080e7          	jalr	856(ra) # 80203d98 <bwrite>
        brelse(bp);
    80206a48:	854a                	mv	a0,s2
    80206a4a:	ffffd097          	auipc	ra,0xffffd
    80206a4e:	38a080e7          	jalr	906(ra) # 80203dd4 <brelse>
        if (bad == -1) {
    80206a52:	a02d                	j	80206a7c <rw_clus+0xbe>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80206a54:	05890613          	addi	a2,s2,88
    80206a58:	1682                	slli	a3,a3,0x20
    80206a5a:	9281                	srli	a3,a3,0x20
    80206a5c:	963a                	add	a2,a2,a4
    80206a5e:	85da                	mv	a1,s6
    80206a60:	f8843503          	ld	a0,-120(s0)
    80206a64:	ffffc097          	auipc	ra,0xffffc
    80206a68:	cce080e7          	jalr	-818(ra) # 80202732 <either_copyout>
    80206a6c:	8baa                	mv	s7,a0
        brelse(bp);
    80206a6e:	854a                	mv	a0,s2
    80206a70:	ffffd097          	auipc	ra,0xffffd
    80206a74:	364080e7          	jalr	868(ra) # 80203dd4 <brelse>
        if (bad == -1) {
    80206a78:	07ab8763          	beq	s7,s10,80206ae6 <rw_clus+0x128>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206a7c:	01448a3b          	addw	s4,s1,s4
    80206a80:	01548abb          	addw	s5,s1,s5
    80206a84:	1482                	slli	s1,s1,0x20
    80206a86:	9081                	srli	s1,s1,0x20
    80206a88:	9b26                	add	s6,s6,s1
    80206a8a:	2985                	addiw	s3,s3,1
    80206a8c:	058a7d63          	bgeu	s4,s8,80206ae6 <rw_clus+0x128>
        bp = bread(0, sec);
    80206a90:	85ce                	mv	a1,s3
    80206a92:	4501                	li	a0,0
    80206a94:	ffffd097          	auipc	ra,0xffffd
    80206a98:	214080e7          	jalr	532(ra) # 80203ca8 <bread>
    80206a9c:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    80206a9e:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206aa2:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206aa6:	40ed863b          	subw	a2,s11,a4
    80206aaa:	86be                	mv	a3,a5
    80206aac:	2781                	sext.w	a5,a5
    80206aae:	0006059b          	sext.w	a1,a2
    80206ab2:	00f5f363          	bgeu	a1,a5,80206ab8 <rw_clus+0xfa>
    80206ab6:	86b2                	mv	a3,a2
    80206ab8:	0006849b          	sext.w	s1,a3
        if (write) {
    80206abc:	f80c8ce3          	beqz	s9,80206a54 <rw_clus+0x96>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206ac0:	05890513          	addi	a0,s2,88
    80206ac4:	1682                	slli	a3,a3,0x20
    80206ac6:	9281                	srli	a3,a3,0x20
    80206ac8:	865a                	mv	a2,s6
    80206aca:	f8843583          	ld	a1,-120(s0)
    80206ace:	953a                	add	a0,a0,a4
    80206ad0:	ffffc097          	auipc	ra,0xffffc
    80206ad4:	c98080e7          	jalr	-872(ra) # 80202768 <either_copyin>
    80206ad8:	f7a513e3          	bne	a0,s10,80206a3e <rw_clus+0x80>
        brelse(bp);
    80206adc:	854a                	mv	a0,s2
    80206ade:	ffffd097          	auipc	ra,0xffffd
    80206ae2:	2f6080e7          	jalr	758(ra) # 80203dd4 <brelse>
}
    80206ae6:	8552                	mv	a0,s4
    80206ae8:	70e6                	ld	ra,120(sp)
    80206aea:	7446                	ld	s0,112(sp)
    80206aec:	74a6                	ld	s1,104(sp)
    80206aee:	7906                	ld	s2,96(sp)
    80206af0:	69e6                	ld	s3,88(sp)
    80206af2:	6a46                	ld	s4,80(sp)
    80206af4:	6aa6                	ld	s5,72(sp)
    80206af6:	6b06                	ld	s6,64(sp)
    80206af8:	7be2                	ld	s7,56(sp)
    80206afa:	7c42                	ld	s8,48(sp)
    80206afc:	7ca2                	ld	s9,40(sp)
    80206afe:	7d02                	ld	s10,32(sp)
    80206b00:	6de2                	ld	s11,24(sp)
    80206b02:	6109                	addi	sp,sp,128
    80206b04:	8082                	ret
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206b06:	8a62                	mv	s4,s8
    80206b08:	bff9                	j	80206ae6 <rw_clus+0x128>

0000000080206b0a <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    80206b0a:	7139                	addi	sp,sp,-64
    80206b0c:	fc06                	sd	ra,56(sp)
    80206b0e:	f822                	sd	s0,48(sp)
    80206b10:	f426                	sd	s1,40(sp)
    80206b12:	f04a                	sd	s2,32(sp)
    80206b14:	ec4e                	sd	s3,24(sp)
    80206b16:	e852                	sd	s4,16(sp)
    80206b18:	e456                	sd	s5,8(sp)
    80206b1a:	0080                	addi	s0,sp,64
    80206b1c:	8a2a                	mv	s4,a0
    80206b1e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206b20:	0002d517          	auipc	a0,0x2d
    80206b24:	4f850513          	addi	a0,a0,1272 # 80234018 <ecache>
    80206b28:	ffffa097          	auipc	ra,0xffffa
    80206b2c:	b9e080e7          	jalr	-1122(ra) # 802006c6 <acquire>
    if (name) {
    80206b30:	060a8b63          	beqz	s5,80206ba6 <eget+0x9c>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206b34:	0002d497          	auipc	s1,0x2d
    80206b38:	4a44b483          	ld	s1,1188(s1) # 80233fd8 <root+0x128>
    80206b3c:	0002d797          	auipc	a5,0x2d
    80206b40:	37478793          	addi	a5,a5,884 # 80233eb0 <root>
    80206b44:	06f48163          	beq	s1,a5,80206ba6 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    80206b48:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206b4a:	89be                	mv	s3,a5
    80206b4c:	a029                	j	80206b56 <eget+0x4c>
    80206b4e:	1284b483          	ld	s1,296(s1)
    80206b52:	05348a63          	beq	s1,s3,80206ba6 <eget+0x9c>
            if (ep->valid == 1 && ep->parent == parent
    80206b56:	11649783          	lh	a5,278(s1)
    80206b5a:	ff279ae3          	bne	a5,s2,80206b4e <eget+0x44>
    80206b5e:	1204b783          	ld	a5,288(s1)
    80206b62:	ff4796e3          	bne	a5,s4,80206b4e <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80206b66:	0ff00613          	li	a2,255
    80206b6a:	85d6                	mv	a1,s5
    80206b6c:	8526                	mv	a0,s1
    80206b6e:	ffffa097          	auipc	ra,0xffffa
    80206b72:	ccc080e7          	jalr	-820(ra) # 8020083a <strncmp>
    80206b76:	fd61                	bnez	a0,80206b4e <eget+0x44>
                if (ep->ref++ == 0) {
    80206b78:	1184a783          	lw	a5,280(s1)
    80206b7c:	0017871b          	addiw	a4,a5,1
    80206b80:	10e4ac23          	sw	a4,280(s1)
    80206b84:	eb81                	bnez	a5,80206b94 <eget+0x8a>
                    ep->parent->ref++;
    80206b86:	1204b703          	ld	a4,288(s1)
    80206b8a:	11872783          	lw	a5,280(a4)
    80206b8e:	2785                	addiw	a5,a5,1
    80206b90:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206b94:	0002d517          	auipc	a0,0x2d
    80206b98:	48450513          	addi	a0,a0,1156 # 80234018 <ecache>
    80206b9c:	ffffa097          	auipc	ra,0xffffa
    80206ba0:	b7e080e7          	jalr	-1154(ra) # 8020071a <release>
                // edup(ep->parent);
                return ep;
    80206ba4:	a085                	j	80206c04 <eget+0xfa>
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206ba6:	0002d497          	auipc	s1,0x2d
    80206baa:	43a4b483          	ld	s1,1082(s1) # 80233fe0 <root+0x130>
    80206bae:	0002d797          	auipc	a5,0x2d
    80206bb2:	30278793          	addi	a5,a5,770 # 80233eb0 <root>
    80206bb6:	00f48a63          	beq	s1,a5,80206bca <eget+0xc0>
    80206bba:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206bbc:	1184a783          	lw	a5,280(s1)
    80206bc0:	cf89                	beqz	a5,80206bda <eget+0xd0>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206bc2:	1304b483          	ld	s1,304(s1)
    80206bc6:	fee49be3          	bne	s1,a4,80206bbc <eget+0xb2>
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206bca:	00004517          	auipc	a0,0x4
    80206bce:	19e50513          	addi	a0,a0,414 # 8020ad68 <digits+0x9e8>
    80206bd2:	ffff9097          	auipc	ra,0xffff9
    80206bd6:	572080e7          	jalr	1394(ra) # 80200144 <panic>
            ep->ref = 1;
    80206bda:	4785                	li	a5,1
    80206bdc:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206be0:	114a4783          	lbu	a5,276(s4)
    80206be4:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206be8:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206bec:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206bf0:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206bf4:	0002d517          	auipc	a0,0x2d
    80206bf8:	42450513          	addi	a0,a0,1060 # 80234018 <ecache>
    80206bfc:	ffffa097          	auipc	ra,0xffffa
    80206c00:	b1e080e7          	jalr	-1250(ra) # 8020071a <release>
    return 0;
}
    80206c04:	8526                	mv	a0,s1
    80206c06:	70e2                	ld	ra,56(sp)
    80206c08:	7442                	ld	s0,48(sp)
    80206c0a:	74a2                	ld	s1,40(sp)
    80206c0c:	7902                	ld	s2,32(sp)
    80206c0e:	69e2                	ld	s3,24(sp)
    80206c10:	6a42                	ld	s4,16(sp)
    80206c12:	6aa2                	ld	s5,8(sp)
    80206c14:	6121                	addi	sp,sp,64
    80206c16:	8082                	ret

0000000080206c18 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206c18:	7139                	addi	sp,sp,-64
    80206c1a:	fc06                	sd	ra,56(sp)
    80206c1c:	f822                	sd	s0,48(sp)
    80206c1e:	f426                	sd	s1,40(sp)
    80206c20:	f04a                	sd	s2,32(sp)
    80206c22:	ec4e                	sd	s3,24(sp)
    80206c24:	0080                	addi	s0,sp,64
    80206c26:	84aa                	mv	s1,a0
    80206c28:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206c2a:	00b5c703          	lbu	a4,11(a1)
    80206c2e:	47bd                	li	a5,15
    80206c30:	08f70563          	beq	a4,a5,80206cba <read_entry_name+0xa2>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206c34:	4635                	li	a2,13
    80206c36:	4581                	li	a1,0
    80206c38:	ffffa097          	auipc	ra,0xffffa
    80206c3c:	b2a080e7          	jalr	-1238(ra) # 80200762 <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206c40:	00094703          	lbu	a4,0(s2)
    80206c44:	02000793          	li	a5,32
    80206c48:	0af70c63          	beq	a4,a5,80206d00 <read_entry_name+0xe8>
    80206c4c:	4785                	li	a5,1
    80206c4e:	02000613          	li	a2,32
    80206c52:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206c54:	00f486b3          	add	a3,s1,a5
    80206c58:	fee68fa3          	sb	a4,-1(a3)
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206c5c:	0007869b          	sext.w	a3,a5
    80206c60:	00f90733          	add	a4,s2,a5
    80206c64:	00074703          	lbu	a4,0(a4)
    80206c68:	00c70563          	beq	a4,a2,80206c72 <read_entry_name+0x5a>
    80206c6c:	0785                	addi	a5,a5,1
    80206c6e:	feb793e3          	bne	a5,a1,80206c54 <read_entry_name+0x3c>
        }
        if (d->sne.name[8] != ' ') {
    80206c72:	00894703          	lbu	a4,8(s2)
    80206c76:	02000793          	li	a5,32
    80206c7a:	00f70963          	beq	a4,a5,80206c8c <read_entry_name+0x74>
            buffer[i++] = '.';
    80206c7e:	00d487b3          	add	a5,s1,a3
    80206c82:	02e00713          	li	a4,46
    80206c86:	00e78023          	sb	a4,0(a5)
    80206c8a:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206c8c:	00890793          	addi	a5,s2,8
    80206c90:	94b6                	add	s1,s1,a3
    80206c92:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80206c94:	02000693          	li	a3,32
    80206c98:	0007c703          	lbu	a4,0(a5)
    80206c9c:	00d70863          	beq	a4,a3,80206cac <read_entry_name+0x94>
            buffer[i] = d->sne.name[j];
    80206ca0:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206ca4:	0785                	addi	a5,a5,1
    80206ca6:	0485                	addi	s1,s1,1
    80206ca8:	ff2798e3          	bne	a5,s2,80206c98 <read_entry_name+0x80>
        }
    }
}
    80206cac:	70e2                	ld	ra,56(sp)
    80206cae:	7442                	ld	s0,48(sp)
    80206cb0:	74a2                	ld	s1,40(sp)
    80206cb2:	7902                	ld	s2,32(sp)
    80206cb4:	69e2                	ld	s3,24(sp)
    80206cb6:	6121                	addi	sp,sp,64
    80206cb8:	8082                	ret
        memmove(temp, d->lne.name1, sizeof(temp));
    80206cba:	4629                	li	a2,10
    80206cbc:	0585                	addi	a1,a1,1
    80206cbe:	fc040993          	addi	s3,s0,-64
    80206cc2:	854e                	mv	a0,s3
    80206cc4:	ffffa097          	auipc	ra,0xffffa
    80206cc8:	afa080e7          	jalr	-1286(ra) # 802007be <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80206ccc:	4615                	li	a2,5
    80206cce:	85ce                	mv	a1,s3
    80206cd0:	8526                	mv	a0,s1
    80206cd2:	ffffa097          	auipc	ra,0xffffa
    80206cd6:	c70080e7          	jalr	-912(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80206cda:	4619                	li	a2,6
    80206cdc:	00e90593          	addi	a1,s2,14
    80206ce0:	00548513          	addi	a0,s1,5
    80206ce4:	ffffa097          	auipc	ra,0xffffa
    80206ce8:	c5e080e7          	jalr	-930(ra) # 80200942 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80206cec:	4609                	li	a2,2
    80206cee:	01c90593          	addi	a1,s2,28
    80206cf2:	00b48513          	addi	a0,s1,11
    80206cf6:	ffffa097          	auipc	ra,0xffffa
    80206cfa:	c4c080e7          	jalr	-948(ra) # 80200942 <snstr>
    80206cfe:	b77d                	j	80206cac <read_entry_name+0x94>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206d00:	4681                	li	a3,0
    80206d02:	bf85                	j	80206c72 <read_entry_name+0x5a>

0000000080206d04 <fat32_init>:
{
    80206d04:	7139                	addi	sp,sp,-64
    80206d06:	fc06                	sd	ra,56(sp)
    80206d08:	f822                	sd	s0,48(sp)
    80206d0a:	f426                	sd	s1,40(sp)
    80206d0c:	f04a                	sd	s2,32(sp)
    80206d0e:	ec4e                	sd	s3,24(sp)
    80206d10:	e852                	sd	s4,16(sp)
    80206d12:	e456                	sd	s5,8(sp)
    80206d14:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206d16:	4581                	li	a1,0
    80206d18:	4501                	li	a0,0
    80206d1a:	ffffd097          	auipc	ra,0xffffd
    80206d1e:	f8e080e7          	jalr	-114(ra) # 80203ca8 <bread>
    80206d22:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206d24:	4615                	li	a2,5
    80206d26:	00004597          	auipc	a1,0x4
    80206d2a:	06258593          	addi	a1,a1,98 # 8020ad88 <digits+0xa08>
    80206d2e:	0aa50513          	addi	a0,a0,170
    80206d32:	ffffa097          	auipc	ra,0xffffa
    80206d36:	b08080e7          	jalr	-1272(ra) # 8020083a <strncmp>
    80206d3a:	16051863          	bnez	a0,80206eaa <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80206d3e:	0002d497          	auipc	s1,0x2d
    80206d42:	14a48493          	addi	s1,s1,330 # 80233e88 <fat>
    80206d46:	4609                	li	a2,2
    80206d48:	06390593          	addi	a1,s2,99
    80206d4c:	0002d517          	auipc	a0,0x2d
    80206d50:	14c50513          	addi	a0,a0,332 # 80233e98 <fat+0x10>
    80206d54:	ffffa097          	auipc	ra,0xffffa
    80206d58:	a6a080e7          	jalr	-1430(ra) # 802007be <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206d5c:	06594683          	lbu	a3,101(s2)
    80206d60:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206d64:	06695603          	lhu	a2,102(s2)
    80206d68:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206d6c:	06894703          	lbu	a4,104(s2)
    80206d70:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206d74:	07492783          	lw	a5,116(s2)
    80206d78:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206d7a:	07892783          	lw	a5,120(s2)
    80206d7e:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80206d80:	07c92583          	lw	a1,124(s2)
    80206d84:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206d86:	08492503          	lw	a0,132(s2)
    80206d8a:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206d8c:	02b7073b          	mulw	a4,a4,a1
    80206d90:	9f31                	addw	a4,a4,a2
    80206d92:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80206d94:	9f99                	subw	a5,a5,a4
    80206d96:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80206d98:	02d7d7bb          	divuw	a5,a5,a3
    80206d9c:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80206d9e:	0104d783          	lhu	a5,16(s1)
    80206da2:	02d787bb          	mulw	a5,a5,a3
    80206da6:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80206da8:	854a                	mv	a0,s2
    80206daa:	ffffd097          	auipc	ra,0xffffd
    80206dae:	02a080e7          	jalr	42(ra) # 80203dd4 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80206db2:	0104d703          	lhu	a4,16(s1)
    80206db6:	20000793          	li	a5,512
    80206dba:	10f71063          	bne	a4,a5,80206eba <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80206dbe:	00004597          	auipc	a1,0x4
    80206dc2:	00258593          	addi	a1,a1,2 # 8020adc0 <digits+0xa40>
    80206dc6:	0002d517          	auipc	a0,0x2d
    80206dca:	25250513          	addi	a0,a0,594 # 80234018 <ecache>
    80206dce:	ffffa097          	auipc	ra,0xffffa
    80206dd2:	8b4080e7          	jalr	-1868(ra) # 80200682 <initlock>
    memset(&root, 0, sizeof(root));
    80206dd6:	0002d497          	auipc	s1,0x2d
    80206dda:	0b248493          	addi	s1,s1,178 # 80233e88 <fat>
    80206dde:	0002d917          	auipc	s2,0x2d
    80206de2:	0d290913          	addi	s2,s2,210 # 80233eb0 <root>
    80206de6:	16800613          	li	a2,360
    80206dea:	4581                	li	a1,0
    80206dec:	854a                	mv	a0,s2
    80206dee:	ffffa097          	auipc	ra,0xffffa
    80206df2:	974080e7          	jalr	-1676(ra) # 80200762 <memset>
    initsleeplock(&root.lock, "entry");
    80206df6:	00004597          	auipc	a1,0x4
    80206dfa:	fd258593          	addi	a1,a1,-46 # 8020adc8 <digits+0xa48>
    80206dfe:	0002d517          	auipc	a0,0x2d
    80206e02:	1ea50513          	addi	a0,a0,490 # 80233fe8 <root+0x138>
    80206e06:	ffffd097          	auipc	ra,0xffffd
    80206e0a:	0e4080e7          	jalr	228(ra) # 80203eea <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80206e0e:	47d1                	li	a5,20
    80206e10:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206e14:	50dc                	lw	a5,36(s1)
    80206e16:	12f4aa23          	sw	a5,308(s1)
    80206e1a:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80206e1e:	4785                	li	a5,1
    80206e20:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206e24:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206e28:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206e2c:	0002d497          	auipc	s1,0x2d
    80206e30:	20448493          	addi	s1,s1,516 # 80234030 <ecache+0x18>
        de->next = root.next;
    80206e34:	0002d917          	auipc	s2,0x2d
    80206e38:	05490913          	addi	s2,s2,84 # 80233e88 <fat>
        de->prev = &root;
    80206e3c:	0002da97          	auipc	s5,0x2d
    80206e40:	074a8a93          	addi	s5,s5,116 # 80233eb0 <root>
        initsleeplock(&de->lock, "entry");
    80206e44:	00004a17          	auipc	s4,0x4
    80206e48:	f84a0a13          	addi	s4,s4,-124 # 8020adc8 <digits+0xa48>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206e4c:	00032997          	auipc	s3,0x32
    80206e50:	83498993          	addi	s3,s3,-1996 # 80238680 <cons>
        de->dev = 0;
    80206e54:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206e58:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206e5c:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80206e60:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206e64:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206e68:	15093783          	ld	a5,336(s2)
    80206e6c:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80206e70:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206e74:	85d2                	mv	a1,s4
    80206e76:	13848513          	addi	a0,s1,312
    80206e7a:	ffffd097          	auipc	ra,0xffffd
    80206e7e:	070080e7          	jalr	112(ra) # 80203eea <initsleeplock>
        root.next->prev = de;
    80206e82:	15093783          	ld	a5,336(s2)
    80206e86:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206e8a:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206e8e:	16848493          	addi	s1,s1,360
    80206e92:	fd3491e3          	bne	s1,s3,80206e54 <fat32_init+0x150>
}
    80206e96:	4501                	li	a0,0
    80206e98:	70e2                	ld	ra,56(sp)
    80206e9a:	7442                	ld	s0,48(sp)
    80206e9c:	74a2                	ld	s1,40(sp)
    80206e9e:	7902                	ld	s2,32(sp)
    80206ea0:	69e2                	ld	s3,24(sp)
    80206ea2:	6a42                	ld	s4,16(sp)
    80206ea4:	6aa2                	ld	s5,8(sp)
    80206ea6:	6121                	addi	sp,sp,64
    80206ea8:	8082                	ret
        panic("not FAT32 volume");
    80206eaa:	00004517          	auipc	a0,0x4
    80206eae:	ee650513          	addi	a0,a0,-282 # 8020ad90 <digits+0xa10>
    80206eb2:	ffff9097          	auipc	ra,0xffff9
    80206eb6:	292080e7          	jalr	658(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80206eba:	00004517          	auipc	a0,0x4
    80206ebe:	eee50513          	addi	a0,a0,-274 # 8020ada8 <digits+0xa28>
    80206ec2:	ffff9097          	auipc	ra,0xffff9
    80206ec6:	282080e7          	jalr	642(ra) # 80200144 <panic>

0000000080206eca <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206eca:	10852783          	lw	a5,264(a0)
    80206ece:	0ed7e863          	bltu	a5,a3,80206fbe <eread+0xf4>
{
    80206ed2:	711d                	addi	sp,sp,-96
    80206ed4:	ec86                	sd	ra,88(sp)
    80206ed6:	e8a2                	sd	s0,80(sp)
    80206ed8:	e4a6                	sd	s1,72(sp)
    80206eda:	e0ca                	sd	s2,64(sp)
    80206edc:	fc4e                	sd	s3,56(sp)
    80206ede:	f852                	sd	s4,48(sp)
    80206ee0:	f456                	sd	s5,40(sp)
    80206ee2:	f05a                	sd	s6,32(sp)
    80206ee4:	ec5e                	sd	s7,24(sp)
    80206ee6:	e862                	sd	s8,16(sp)
    80206ee8:	e466                	sd	s9,8(sp)
    80206eea:	e06a                	sd	s10,0(sp)
    80206eec:	1080                	addi	s0,sp,96
    80206eee:	8a2a                	mv	s4,a0
    80206ef0:	8bae                	mv	s7,a1
    80206ef2:	8ab2                	mv	s5,a2
    80206ef4:	8936                	mv	s2,a3
    80206ef6:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206ef8:	9eb9                	addw	a3,a3,a4
        return 0;
    80206efa:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206efc:	0b26e163          	bltu	a3,s2,80206f9e <eread+0xd4>
    80206f00:	100a4703          	lbu	a4,256(s4)
    80206f04:	8b41                	andi	a4,a4,16
    80206f06:	ef41                	bnez	a4,80206f9e <eread+0xd4>
    if (off + n > entry->file_size) {
    80206f08:	00d7f463          	bgeu	a5,a3,80206f10 <eread+0x46>
        n = entry->file_size - off;
    80206f0c:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206f10:	10ca2703          	lw	a4,268(s4)
    80206f14:	100007b7          	lui	a5,0x10000
    80206f18:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80206f1a:	06e7ef63          	bltu	a5,a4,80206f98 <eread+0xce>
    80206f1e:	080b0e63          	beqz	s6,80206fba <eread+0xf0>
    80206f22:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f24:	0002dc97          	auipc	s9,0x2d
    80206f28:	f64c8c93          	addi	s9,s9,-156 # 80233e88 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206f2c:	8c3e                	mv	s8,a5
    80206f2e:	a82d                	j	80206f68 <eread+0x9e>
    80206f30:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80206f34:	87ea                	mv	a5,s10
    80206f36:	86d6                	mv	a3,s5
    80206f38:	865e                	mv	a2,s7
    80206f3a:	4581                	li	a1,0
    80206f3c:	10ca2503          	lw	a0,268(s4)
    80206f40:	00000097          	auipc	ra,0x0
    80206f44:	a7e080e7          	jalr	-1410(ra) # 802069be <rw_clus>
    80206f48:	2501                	sext.w	a0,a0
    80206f4a:	04ad1863          	bne	s10,a0,80206f9a <eread+0xd0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206f4e:	013489bb          	addw	s3,s1,s3
    80206f52:	0124893b          	addw	s2,s1,s2
    80206f56:	1482                	slli	s1,s1,0x20
    80206f58:	9081                	srli	s1,s1,0x20
    80206f5a:	9aa6                	add	s5,s5,s1
    80206f5c:	10ca2783          	lw	a5,268(s4)
    80206f60:	02fc6d63          	bltu	s8,a5,80206f9a <eread+0xd0>
    80206f64:	0369fb63          	bgeu	s3,s6,80206f9a <eread+0xd0>
        reloc_clus(entry, off, 0);
    80206f68:	4601                	li	a2,0
    80206f6a:	85ca                	mv	a1,s2
    80206f6c:	8552                	mv	a0,s4
    80206f6e:	00000097          	auipc	ra,0x0
    80206f72:	948080e7          	jalr	-1720(ra) # 802068b6 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f76:	00cca683          	lw	a3,12(s9)
    80206f7a:	02d9763b          	remuw	a2,s2,a3
    80206f7e:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206f82:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f86:	9e91                	subw	a3,a3,a2
    80206f88:	84be                	mv	s1,a5
    80206f8a:	2781                	sext.w	a5,a5
    80206f8c:	0006861b          	sext.w	a2,a3
    80206f90:	faf670e3          	bgeu	a2,a5,80206f30 <eread+0x66>
    80206f94:	84b6                	mv	s1,a3
    80206f96:	bf69                	j	80206f30 <eread+0x66>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206f98:	4981                	li	s3,0
    return tot;
    80206f9a:	0009851b          	sext.w	a0,s3
}
    80206f9e:	60e6                	ld	ra,88(sp)
    80206fa0:	6446                	ld	s0,80(sp)
    80206fa2:	64a6                	ld	s1,72(sp)
    80206fa4:	6906                	ld	s2,64(sp)
    80206fa6:	79e2                	ld	s3,56(sp)
    80206fa8:	7a42                	ld	s4,48(sp)
    80206faa:	7aa2                	ld	s5,40(sp)
    80206fac:	7b02                	ld	s6,32(sp)
    80206fae:	6be2                	ld	s7,24(sp)
    80206fb0:	6c42                	ld	s8,16(sp)
    80206fb2:	6ca2                	ld	s9,8(sp)
    80206fb4:	6d02                	ld	s10,0(sp)
    80206fb6:	6125                	addi	sp,sp,96
    80206fb8:	8082                	ret
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206fba:	89da                	mv	s3,s6
    80206fbc:	bff9                	j	80206f9a <eread+0xd0>
        return 0;
    80206fbe:	4501                	li	a0,0
}
    80206fc0:	8082                	ret

0000000080206fc2 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206fc2:	10852783          	lw	a5,264(a0)
    80206fc6:	0ed7e463          	bltu	a5,a3,802070ae <ewrite+0xec>
{
    80206fca:	711d                	addi	sp,sp,-96
    80206fcc:	ec86                	sd	ra,88(sp)
    80206fce:	e8a2                	sd	s0,80(sp)
    80206fd0:	e4a6                	sd	s1,72(sp)
    80206fd2:	e0ca                	sd	s2,64(sp)
    80206fd4:	fc4e                	sd	s3,56(sp)
    80206fd6:	f852                	sd	s4,48(sp)
    80206fd8:	f456                	sd	s5,40(sp)
    80206fda:	f05a                	sd	s6,32(sp)
    80206fdc:	ec5e                	sd	s7,24(sp)
    80206fde:	e862                	sd	s8,16(sp)
    80206fe0:	e466                	sd	s9,8(sp)
    80206fe2:	1080                	addi	s0,sp,96
    80206fe4:	8aaa                	mv	s5,a0
    80206fe6:	8bae                	mv	s7,a1
    80206fe8:	8a32                	mv	s4,a2
    80206fea:	8936                	mv	s2,a3
    80206fec:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206fee:	00e687bb          	addw	a5,a3,a4
    80206ff2:	0cd7e063          	bltu	a5,a3,802070b2 <ewrite+0xf0>
    80206ff6:	02069793          	slli	a5,a3,0x20
    80206ffa:	9381                	srli	a5,a5,0x20
    80206ffc:	1702                	slli	a4,a4,0x20
    80206ffe:	9301                	srli	a4,a4,0x20
    80207000:	97ba                	add	a5,a5,a4
    80207002:	577d                	li	a4,-1
    80207004:	9301                	srli	a4,a4,0x20
    80207006:	0af76863          	bltu	a4,a5,802070b6 <ewrite+0xf4>
        || (entry->attribute & ATTR_READ_ONLY)) {
    8020700a:	10054783          	lbu	a5,256(a0)
    8020700e:	8b85                	andi	a5,a5,1
    80207010:	e7cd                	bnez	a5,802070ba <ewrite+0xf8>
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80207012:	10452783          	lw	a5,260(a0)
    80207016:	cb89                	beqz	a5,80207028 <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207018:	080b0963          	beqz	s6,802070aa <ewrite+0xe8>
    8020701c:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    8020701e:	0002dc17          	auipc	s8,0x2d
    80207022:	e6ac0c13          	addi	s8,s8,-406 # 80233e88 <fat>
    80207026:	a891                	j	8020707a <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80207028:	11454503          	lbu	a0,276(a0)
    8020702c:	fffff097          	auipc	ra,0xfffff
    80207030:	6c8080e7          	jalr	1736(ra) # 802066f4 <alloc_clus>
    80207034:	2501                	sext.w	a0,a0
    80207036:	10aaa223          	sw	a0,260(s5)
    8020703a:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    8020703e:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80207042:	4785                	li	a5,1
    80207044:	10fa8aa3          	sb	a5,277(s5)
    80207048:	bfc1                	j	80207018 <ewrite+0x56>
    8020704a:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    8020704e:	87e6                	mv	a5,s9
    80207050:	86d2                	mv	a3,s4
    80207052:	865e                	mv	a2,s7
    80207054:	4585                	li	a1,1
    80207056:	10caa503          	lw	a0,268(s5)
    8020705a:	00000097          	auipc	ra,0x0
    8020705e:	964080e7          	jalr	-1692(ra) # 802069be <rw_clus>
    80207062:	2501                	sext.w	a0,a0
    80207064:	04ac9d63          	bne	s9,a0,802070be <ewrite+0xfc>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207068:	013489bb          	addw	s3,s1,s3
    8020706c:	0124893b          	addw	s2,s1,s2
    80207070:	1482                	slli	s1,s1,0x20
    80207072:	9081                	srli	s1,s1,0x20
    80207074:	9a26                	add	s4,s4,s1
    80207076:	0569f463          	bgeu	s3,s6,802070be <ewrite+0xfc>
        reloc_clus(entry, off, 1);
    8020707a:	4605                	li	a2,1
    8020707c:	85ca                	mv	a1,s2
    8020707e:	8556                	mv	a0,s5
    80207080:	00000097          	auipc	ra,0x0
    80207084:	836080e7          	jalr	-1994(ra) # 802068b6 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207088:	00cc2683          	lw	a3,12(s8)
    8020708c:	02d9763b          	remuw	a2,s2,a3
    80207090:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80207094:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207098:	9e91                	subw	a3,a3,a2
    8020709a:	84be                	mv	s1,a5
    8020709c:	2781                	sext.w	a5,a5
    8020709e:	0006861b          	sext.w	a2,a3
    802070a2:	faf674e3          	bgeu	a2,a5,8020704a <ewrite+0x88>
    802070a6:	84b6                	mv	s1,a3
    802070a8:	b74d                	j	8020704a <ewrite+0x88>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    802070aa:	89da                	mv	s3,s6
    802070ac:	a015                	j	802070d0 <ewrite+0x10e>
        return -1;
    802070ae:	557d                	li	a0,-1
}
    802070b0:	8082                	ret
        return -1;
    802070b2:	557d                	li	a0,-1
    802070b4:	a005                	j	802070d4 <ewrite+0x112>
    802070b6:	557d                	li	a0,-1
    802070b8:	a831                	j	802070d4 <ewrite+0x112>
    802070ba:	557d                	li	a0,-1
    802070bc:	a821                	j	802070d4 <ewrite+0x112>
        if(off > entry->file_size) {
    802070be:	108aa783          	lw	a5,264(s5)
    802070c2:	0127f763          	bgeu	a5,s2,802070d0 <ewrite+0x10e>
            entry->file_size = off;
    802070c6:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    802070ca:	4785                	li	a5,1
    802070cc:	10fa8aa3          	sb	a5,277(s5)
    return tot;
    802070d0:	0009851b          	sext.w	a0,s3
}
    802070d4:	60e6                	ld	ra,88(sp)
    802070d6:	6446                	ld	s0,80(sp)
    802070d8:	64a6                	ld	s1,72(sp)
    802070da:	6906                	ld	s2,64(sp)
    802070dc:	79e2                	ld	s3,56(sp)
    802070de:	7a42                	ld	s4,48(sp)
    802070e0:	7aa2                	ld	s5,40(sp)
    802070e2:	7b02                	ld	s6,32(sp)
    802070e4:	6be2                	ld	s7,24(sp)
    802070e6:	6c42                	ld	s8,16(sp)
    802070e8:	6ca2                	ld	s9,8(sp)
    802070ea:	6125                	addi	sp,sp,96
    802070ec:	8082                	ret

00000000802070ee <formatname>:
{
    802070ee:	7179                	addi	sp,sp,-48
    802070f0:	f406                	sd	ra,40(sp)
    802070f2:	f022                	sd	s0,32(sp)
    802070f4:	ec26                	sd	s1,24(sp)
    802070f6:	e84a                	sd	s2,16(sp)
    802070f8:	e44e                	sd	s3,8(sp)
    802070fa:	e052                	sd	s4,0(sp)
    802070fc:	1800                	addi	s0,sp,48
    802070fe:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80207100:	02000793          	li	a5,32
    80207104:	02e00713          	li	a4,46
    80207108:	a011                	j	8020710c <formatname+0x1e>
    8020710a:	0485                	addi	s1,s1,1
    8020710c:	0004c583          	lbu	a1,0(s1)
    80207110:	fef58de3          	beq	a1,a5,8020710a <formatname+0x1c>
    80207114:	fee58be3          	beq	a1,a4,8020710a <formatname+0x1c>
    for (p = name; *p; p++) {
    80207118:	c1b9                	beqz	a1,8020715e <formatname+0x70>
    8020711a:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    8020711c:	49fd                	li	s3,31
    8020711e:	00007a17          	auipc	s4,0x7
    80207122:	c32a0a13          	addi	s4,s4,-974 # 8020dd50 <illegal.1>
    80207126:	02b9fe63          	bgeu	s3,a1,80207162 <formatname+0x74>
    8020712a:	8552                	mv	a0,s4
    8020712c:	ffffa097          	auipc	ra,0xffffa
    80207130:	894080e7          	jalr	-1900(ra) # 802009c0 <strchr>
    80207134:	e121                	bnez	a0,80207174 <formatname+0x86>
    for (p = name; *p; p++) {
    80207136:	0905                	addi	s2,s2,1
    80207138:	00094583          	lbu	a1,0(s2)
    8020713c:	f5ed                	bnez	a1,80207126 <formatname+0x38>
        if (*p != ' ') {
    8020713e:	02000693          	li	a3,32
    80207142:	874a                	mv	a4,s2
    while (p-- > name) {
    80207144:	0124fb63          	bgeu	s1,s2,8020715a <formatname+0x6c>
        if (*p != ' ') {
    80207148:	197d                	addi	s2,s2,-1
    8020714a:	00094783          	lbu	a5,0(s2)
    8020714e:	fed78ae3          	beq	a5,a3,80207142 <formatname+0x54>
            p[1] = '\0';
    80207152:	00070023          	sb	zero,0(a4)
            break;
    80207156:	8526                	mv	a0,s1
    80207158:	a031                	j	80207164 <formatname+0x76>
    8020715a:	8526                	mv	a0,s1
    8020715c:	a021                	j	80207164 <formatname+0x76>
    for (p = name; *p; p++) {
    8020715e:	8526                	mv	a0,s1
    80207160:	a011                	j	80207164 <formatname+0x76>
            return 0;
    80207162:	4501                	li	a0,0
}
    80207164:	70a2                	ld	ra,40(sp)
    80207166:	7402                	ld	s0,32(sp)
    80207168:	64e2                	ld	s1,24(sp)
    8020716a:	6942                	ld	s2,16(sp)
    8020716c:	69a2                	ld	s3,8(sp)
    8020716e:	6a02                	ld	s4,0(sp)
    80207170:	6145                	addi	sp,sp,48
    80207172:	8082                	ret
            return 0;
    80207174:	4501                	li	a0,0
    80207176:	b7fd                	j	80207164 <formatname+0x76>

0000000080207178 <cal_checksum>:
{
    80207178:	1141                	addi	sp,sp,-16
    8020717a:	e422                	sd	s0,8(sp)
    8020717c:	0800                	addi	s0,sp,16
    8020717e:	87aa                	mv	a5,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80207180:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80207184:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80207186:	0075171b          	slliw	a4,a0,0x7
    8020718a:	0785                	addi	a5,a5,1
    8020718c:	0015551b          	srliw	a0,a0,0x1
    80207190:	fff7c683          	lbu	a3,-1(a5)
    80207194:	9d35                	addw	a0,a0,a3
    80207196:	953a                	add	a0,a0,a4
    80207198:	0ff57513          	zext.b	a0,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    8020719c:	fef615e3          	bne	a2,a5,80207186 <cal_checksum+0xe>
}
    802071a0:	6422                	ld	s0,8(sp)
    802071a2:	0141                	addi	sp,sp,16
    802071a4:	8082                	ret

00000000802071a6 <emake>:
{
    802071a6:	7131                	addi	sp,sp,-192
    802071a8:	fd06                	sd	ra,184(sp)
    802071aa:	f922                	sd	s0,176(sp)
    802071ac:	f526                	sd	s1,168(sp)
    802071ae:	f14a                	sd	s2,160(sp)
    802071b0:	ed4e                	sd	s3,152(sp)
    802071b2:	e952                	sd	s4,144(sp)
    802071b4:	e556                	sd	s5,136(sp)
    802071b6:	e15a                	sd	s6,128(sp)
    802071b8:	fcde                	sd	s7,120(sp)
    802071ba:	f8e2                	sd	s8,112(sp)
    802071bc:	f4e6                	sd	s9,104(sp)
    802071be:	f0ea                	sd	s10,96(sp)
    802071c0:	ecee                	sd	s11,88(sp)
    802071c2:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    802071c4:	10054783          	lbu	a5,256(a0)
    802071c8:	8bc1                	andi	a5,a5,16
    802071ca:	c3d5                	beqz	a5,8020726e <emake+0xc8>
    802071cc:	8b2a                	mv	s6,a0
    802071ce:	8d2e                	mv	s10,a1
    802071d0:	8cb2                	mv	s9,a2
    if (off % sizeof(union dentry))
    802071d2:	01f67793          	andi	a5,a2,31
    802071d6:	e7c5                	bnez	a5,8020727e <emake+0xd8>
    memset(&de, 0, sizeof(de));
    802071d8:	02000613          	li	a2,32
    802071dc:	4581                	li	a1,0
    802071de:	f7040513          	addi	a0,s0,-144
    802071e2:	ffff9097          	auipc	ra,0xffff9
    802071e6:	580080e7          	jalr	1408(ra) # 80200762 <memset>
    if (off <= 32) {
    802071ea:	02000793          	li	a5,32
    802071ee:	0b97ec63          	bltu	a5,s9,802072a6 <emake+0x100>
        if (off == 0) {
    802071f2:	080c9e63          	bnez	s9,8020728e <emake+0xe8>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    802071f6:	462d                	li	a2,11
    802071f8:	00004597          	auipc	a1,0x4
    802071fc:	c0058593          	addi	a1,a1,-1024 # 8020adf8 <digits+0xa78>
    80207200:	f7040513          	addi	a0,s0,-144
    80207204:	ffff9097          	auipc	ra,0xffff9
    80207208:	672080e7          	jalr	1650(ra) # 80200876 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    8020720c:	47c1                	li	a5,16
    8020720e:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80207212:	104d2783          	lw	a5,260(s10)
    80207216:	0107d71b          	srliw	a4,a5,0x10
    8020721a:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    8020721e:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80207222:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207226:	4605                	li	a2,1
    80207228:	85e6                	mv	a1,s9
    8020722a:	855a                	mv	a0,s6
    8020722c:	fffff097          	auipc	ra,0xfffff
    80207230:	68a080e7          	jalr	1674(ra) # 802068b6 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207234:	02000793          	li	a5,32
    80207238:	0005071b          	sext.w	a4,a0
    8020723c:	f7040693          	addi	a3,s0,-144
    80207240:	4601                	li	a2,0
    80207242:	4585                	li	a1,1
    80207244:	10cb2503          	lw	a0,268(s6)
    80207248:	fffff097          	auipc	ra,0xfffff
    8020724c:	776080e7          	jalr	1910(ra) # 802069be <rw_clus>
}
    80207250:	70ea                	ld	ra,184(sp)
    80207252:	744a                	ld	s0,176(sp)
    80207254:	74aa                	ld	s1,168(sp)
    80207256:	790a                	ld	s2,160(sp)
    80207258:	69ea                	ld	s3,152(sp)
    8020725a:	6a4a                	ld	s4,144(sp)
    8020725c:	6aaa                	ld	s5,136(sp)
    8020725e:	6b0a                	ld	s6,128(sp)
    80207260:	7be6                	ld	s7,120(sp)
    80207262:	7c46                	ld	s8,112(sp)
    80207264:	7ca6                	ld	s9,104(sp)
    80207266:	7d06                	ld	s10,96(sp)
    80207268:	6de6                	ld	s11,88(sp)
    8020726a:	6129                	addi	sp,sp,192
    8020726c:	8082                	ret
        panic("emake: not dir");
    8020726e:	00004517          	auipc	a0,0x4
    80207272:	b6250513          	addi	a0,a0,-1182 # 8020add0 <digits+0xa50>
    80207276:	ffff9097          	auipc	ra,0xffff9
    8020727a:	ece080e7          	jalr	-306(ra) # 80200144 <panic>
        panic("emake: not aligned");
    8020727e:	00004517          	auipc	a0,0x4
    80207282:	b6250513          	addi	a0,a0,-1182 # 8020ade0 <digits+0xa60>
    80207286:	ffff9097          	auipc	ra,0xffff9
    8020728a:	ebe080e7          	jalr	-322(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    8020728e:	462d                	li	a2,11
    80207290:	00004597          	auipc	a1,0x4
    80207294:	b7858593          	addi	a1,a1,-1160 # 8020ae08 <digits+0xa88>
    80207298:	f7040513          	addi	a0,s0,-144
    8020729c:	ffff9097          	auipc	ra,0xffff9
    802072a0:	5da080e7          	jalr	1498(ra) # 80200876 <strncpy>
    802072a4:	b7a5                	j	8020720c <emake+0x66>
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    802072a6:	896a                	mv	s2,s10
    802072a8:	856a                	mv	a0,s10
    802072aa:	ffff9097          	auipc	ra,0xffff9
    802072ae:	63c080e7          	jalr	1596(ra) # 802008e6 <strlen>
    802072b2:	f4a43423          	sd	a0,-184(s0)
    802072b6:	00c5071b          	addiw	a4,a0,12
    802072ba:	47b5                	li	a5,13
    802072bc:	02f747bb          	divw	a5,a4,a5
    802072c0:	f4f42c23          	sw	a5,-168(s0)
    802072c4:	00078d9b          	sext.w	s11,a5
        memset(shortname, 0, sizeof(shortname));
    802072c8:	4631                	li	a2,12
    802072ca:	4581                	li	a1,0
    802072cc:	f6040513          	addi	a0,s0,-160
    802072d0:	ffff9097          	auipc	ra,0xffff9
    802072d4:	492080e7          	jalr	1170(ra) # 80200762 <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802072d8:	856a                	mv	a0,s10
    802072da:	ffff9097          	auipc	ra,0xffff9
    802072de:	60c080e7          	jalr	1548(ra) # 802008e6 <strlen>
    802072e2:	fff5079b          	addiw	a5,a0,-1
    802072e6:	0207cf63          	bltz	a5,80207324 <emake+0x17e>
    802072ea:	97ea                	add	a5,a5,s10
    802072ec:	ffed0693          	addi	a3,s10,-2
    802072f0:	96aa                	add	a3,a3,a0
    802072f2:	fff5071b          	addiw	a4,a0,-1
    802072f6:	1702                	slli	a4,a4,0x20
    802072f8:	9301                	srli	a4,a4,0x20
    802072fa:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    802072fc:	02e00613          	li	a2,46
    80207300:	89be                	mv	s3,a5
    80207302:	0007c703          	lbu	a4,0(a5)
    80207306:	00c70663          	beq	a4,a2,80207312 <emake+0x16c>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    8020730a:	17fd                	addi	a5,a5,-1
    8020730c:	fed79ae3          	bne	a5,a3,80207300 <emake+0x15a>
    char c, *p = name;
    80207310:	89ea                	mv	s3,s10
        shortname[i++] = c;
    80207312:	4481                	li	s1,0
        if (i == 8 && p) {
    80207314:	4aa1                	li	s5,8
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207316:	4ba9                	li	s7,10
        if (c >= 'a' && c <= 'z') {
    80207318:	4c65                	li	s8,25
                memset(shortname + i, ' ', 8 - i);
    8020731a:	f6040793          	addi	a5,s0,-160
    8020731e:	f4f43823          	sd	a5,-176(s0)
    80207322:	a8d9                	j	802073f8 <emake+0x252>
    char c, *p = name;
    80207324:	89ea                	mv	s3,s10
    80207326:	b7f5                	j	80207312 <emake+0x16c>
        if (i == 8 && p) {
    80207328:	22098b63          	beqz	s3,8020755e <emake+0x3b8>
            if (p + 1 < name) { break; }            // no '.'
    8020732c:	0985                	addi	s3,s3,1
    8020732e:	0949fc63          	bgeu	s3,s4,802073c6 <emake+0x220>
    80207332:	f6040793          	addi	a5,s0,-160
    80207336:	97a6                	add	a5,a5,s1
        shortname[i++] = ' ';
    80207338:	02000693          	li	a3,32
    while (i < CHAR_SHORT_NAME) {
    8020733c:	4729                	li	a4,10
        shortname[i++] = ' ';
    8020733e:	2485                	addiw	s1,s1,1
    80207340:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80207344:	0785                	addi	a5,a5,1
    80207346:	fe975ce3          	bge	a4,s1,8020733e <emake+0x198>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    8020734a:	f6040513          	addi	a0,s0,-160
    8020734e:	00000097          	auipc	ra,0x0
    80207352:	e2a080e7          	jalr	-470(ra) # 80207178 <cal_checksum>
    80207356:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    8020735a:	47bd                	li	a5,15
    8020735c:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80207360:	f4843783          	ld	a5,-184(s0)
    80207364:	14f05c63          	blez	a5,802074bc <emake+0x316>
    80207368:	f5842783          	lw	a5,-168(s0)
    8020736c:	37fd                	addiw	a5,a5,-1
    8020736e:	f4f42223          	sw	a5,-188(s0)
    80207372:	00179b9b          	slliw	s7,a5,0x1
    80207376:	00fb8bbb          	addw	s7,s7,a5
    8020737a:	002b9b9b          	slliw	s7,s7,0x2
    8020737e:	00fb8bbb          	addw	s7,s7,a5
    80207382:	9bea                	add	s7,s7,s10
    80207384:	8aee                	mv	s5,s11
    80207386:	8c66                	mv	s8,s9
            int end = 0;
    80207388:	4981                	li	s3,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020738a:	f7140793          	addi	a5,s0,-143
    8020738e:	f4f43823          	sd	a5,-176(s0)
    80207392:	0ff00913          	li	s2,255
                    case 5:     w = (uint8 *)de.lne.name2; break;
    80207396:	f7e40793          	addi	a5,s0,-130
    8020739a:	f4f43c23          	sd	a5,-168(s0)
                switch (j) {
    8020739e:	44ad                	li	s1,11
    802073a0:	f8c40a13          	addi	s4,s0,-116
    802073a4:	a0c5                	j	80207484 <emake+0x2de>
            if (name > p) {                    // last '.'
    802073a6:	0549f663          	bgeu	s3,s4,802073f2 <emake+0x24c>
                memset(shortname + i, ' ', 8 - i);
    802073aa:	47a1                	li	a5,8
    802073ac:	4097863b          	subw	a2,a5,s1
    802073b0:	02000593          	li	a1,32
    802073b4:	f5043783          	ld	a5,-176(s0)
    802073b8:	00978533          	add	a0,a5,s1
    802073bc:	ffff9097          	auipc	ra,0xffff9
    802073c0:	3a6080e7          	jalr	934(ra) # 80200762 <memset>
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802073c4:	89d2                	mv	s3,s4
        shortname[i++] = c;
    802073c6:	8a4e                	mv	s4,s3
    802073c8:	84d6                	mv	s1,s5
    802073ca:	4981                	li	s3,0
    802073cc:	a02d                	j	802073f6 <emake+0x250>
            if (strchr(illegal, c) != NULL) {
    802073ce:	85ca                	mv	a1,s2
    802073d0:	00007517          	auipc	a0,0x7
    802073d4:	99050513          	addi	a0,a0,-1648 # 8020dd60 <illegal.0>
    802073d8:	ffff9097          	auipc	ra,0xffff9
    802073dc:	5e8080e7          	jalr	1512(ra) # 802009c0 <strchr>
    802073e0:	c119                	beqz	a0,802073e6 <emake+0x240>
                c = '_';
    802073e2:	05f00913          	li	s2,95
        shortname[i++] = c;
    802073e6:	f9048793          	addi	a5,s1,-112
    802073ea:	97a2                	add	a5,a5,s0
    802073ec:	fd278823          	sb	s2,-48(a5)
    802073f0:	2485                	addiw	s1,s1,1
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802073f2:	f49bcce3          	blt	s7,s1,8020734a <emake+0x1a4>
        shortname[i++] = c;
    802073f6:	8952                	mv	s2,s4
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802073f8:	00190a13          	addi	s4,s2,1
    802073fc:	00094903          	lbu	s2,0(s2)
    80207400:	02090663          	beqz	s2,8020742c <emake+0x286>
        if (i == 8 && p) {
    80207404:	f35482e3          	beq	s1,s5,80207328 <emake+0x182>
        if (c == ' ') { continue; }
    80207408:	02000793          	li	a5,32
    8020740c:	fef903e3          	beq	s2,a5,802073f2 <emake+0x24c>
        if (c == '.') {
    80207410:	02e00793          	li	a5,46
    80207414:	f8f909e3          	beq	s2,a5,802073a6 <emake+0x200>
        if (c >= 'a' && c <= 'z') {
    80207418:	f9f9079b          	addiw	a5,s2,-97
    8020741c:	0ff7f793          	zext.b	a5,a5
    80207420:	fafc67e3          	bltu	s8,a5,802073ce <emake+0x228>
            c += 'A' - 'a';
    80207424:	3901                	addiw	s2,s2,-32
    80207426:	0ff97913          	zext.b	s2,s2
    8020742a:	bf75                	j	802073e6 <emake+0x240>
    while (i < CHAR_SHORT_NAME) {
    8020742c:	47a9                	li	a5,10
    8020742e:	f097d2e3          	bge	a5,s1,80207332 <emake+0x18c>
    80207432:	bf21                	j	8020734a <emake+0x1a4>
                de.lne.order |= LAST_LONG_ENTRY;
    80207434:	0407e793          	ori	a5,a5,64
    80207438:	f6f40823          	sb	a5,-144(s0)
    8020743c:	a891                	j	80207490 <emake+0x2ea>
                    if ((*w++ = *p++) == 0) {
    8020743e:	00084603          	lbu	a2,0(a6)
                        end = 1;
    80207442:	00163513          	seqz	a0,a2
                    *w++ = 0;
    80207446:	00278893          	addi	a7,a5,2
                    if ((*w++ = *p++) == 0) {
    8020744a:	0805                	addi	a6,a6,1
                    *w++ = 0;
    8020744c:	85ce                	mv	a1,s3
    8020744e:	a8d5                	j	80207542 <emake+0x39c>
            uint off2 = reloc_clus(dp, off, 1);
    80207450:	4605                	li	a2,1
    80207452:	85e2                	mv	a1,s8
    80207454:	855a                	mv	a0,s6
    80207456:	fffff097          	auipc	ra,0xfffff
    8020745a:	460080e7          	jalr	1120(ra) # 802068b6 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020745e:	02000793          	li	a5,32
    80207462:	0005071b          	sext.w	a4,a0
    80207466:	f7040693          	addi	a3,s0,-144
    8020746a:	864e                	mv	a2,s3
    8020746c:	4585                	li	a1,1
    8020746e:	10cb2503          	lw	a0,268(s6)
    80207472:	fffff097          	auipc	ra,0xfffff
    80207476:	54c080e7          	jalr	1356(ra) # 802069be <rw_clus>
            off += sizeof(de);
    8020747a:	020c0c1b          	addiw	s8,s8,32
        for (int i = entcnt; i > 0; i--) {
    8020747e:	1bcd                	addi	s7,s7,-13
    80207480:	03505163          	blez	s5,802074a2 <emake+0x2fc>
            if ((de.lne.order = i) == entcnt) {
    80207484:	0ffaf793          	zext.b	a5,s5
    80207488:	fafd86e3          	beq	s11,a5,80207434 <emake+0x28e>
    8020748c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80207490:	3afd                	addiw	s5,s5,-1
    80207492:	885e                	mv	a6,s7
    80207494:	4709                	li	a4,2
            int end = 0;
    80207496:	854e                	mv	a0,s3
            uint8 *w = (uint8 *)de.lne.name1;
    80207498:	f5043783          	ld	a5,-176(s0)
                switch (j) {
    8020749c:	4315                	li	t1,5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020749e:	4e35                	li	t3,13
    802074a0:	a851                	j	80207534 <emake+0x38e>
    802074a2:	020c8c9b          	addiw	s9,s9,32
            off += sizeof(de);
    802074a6:	4781                	li	a5,0
    802074a8:	f4843703          	ld	a4,-184(s0)
    802074ac:	00e05663          	blez	a4,802074b8 <emake+0x312>
    802074b0:	f4442783          	lw	a5,-188(s0)
    802074b4:	0057979b          	slliw	a5,a5,0x5
    802074b8:	01978cbb          	addw	s9,a5,s9
        memset(&de, 0, sizeof(de));
    802074bc:	02000613          	li	a2,32
    802074c0:	4581                	li	a1,0
    802074c2:	f7040493          	addi	s1,s0,-144
    802074c6:	8526                	mv	a0,s1
    802074c8:	ffff9097          	auipc	ra,0xffff9
    802074cc:	29a080e7          	jalr	666(ra) # 80200762 <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    802074d0:	462d                	li	a2,11
    802074d2:	f6040593          	addi	a1,s0,-160
    802074d6:	8526                	mv	a0,s1
    802074d8:	ffff9097          	auipc	ra,0xffff9
    802074dc:	39e080e7          	jalr	926(ra) # 80200876 <strncpy>
        de.sne.attr = ep->attribute;
    802074e0:	100d4783          	lbu	a5,256(s10)
    802074e4:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    802074e8:	104d2783          	lw	a5,260(s10)
    802074ec:	0107d71b          	srliw	a4,a5,0x10
    802074f0:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    802074f4:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    802074f8:	108d2783          	lw	a5,264(s10)
    802074fc:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207500:	4605                	li	a2,1
    80207502:	85e6                	mv	a1,s9
    80207504:	855a                	mv	a0,s6
    80207506:	fffff097          	auipc	ra,0xfffff
    8020750a:	3b0080e7          	jalr	944(ra) # 802068b6 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    8020750e:	02000793          	li	a5,32
    80207512:	0005071b          	sext.w	a4,a0
    80207516:	86a6                	mv	a3,s1
    80207518:	4601                	li	a2,0
    8020751a:	4585                	li	a1,1
    8020751c:	10cb2503          	lw	a0,268(s6)
    80207520:	fffff097          	auipc	ra,0xfffff
    80207524:	49e080e7          	jalr	1182(ra) # 802069be <rw_clus>
}
    80207528:	b325                	j	80207250 <emake+0xaa>
                    case 5:     w = (uint8 *)de.lne.name2; break;
    8020752a:	f5843783          	ld	a5,-168(s0)
    8020752e:	a011                	j	80207532 <emake+0x38c>
                switch (j) {
    80207530:	87d2                	mv	a5,s4
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207532:	2705                	addiw	a4,a4,1
    80207534:	fff7069b          	addiw	a3,a4,-1
                if (end) {
    80207538:	d119                	beqz	a0,8020743e <emake+0x298>
                    *w++ = 0xff;
    8020753a:	00278893          	addi	a7,a5,2
    8020753e:	864a                	mv	a2,s2
    80207540:	85ca                	mv	a1,s2
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80207542:	00c78023          	sb	a2,0(a5)
                    *w++ = 0xff;
    80207546:	00b780a3          	sb	a1,1(a5)
                switch (j) {
    8020754a:	fe6680e3          	beq	a3,t1,8020752a <emake+0x384>
    8020754e:	fe9681e3          	beq	a3,s1,80207530 <emake+0x38a>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207552:	0007079b          	sext.w	a5,a4
    80207556:	eefe4de3          	blt	t3,a5,80207450 <emake+0x2aa>
    8020755a:	87c6                	mv	a5,a7
    8020755c:	bfd9                	j	80207532 <emake+0x38c>
        if (c == ' ') { continue; }
    8020755e:	02000793          	li	a5,32
    80207562:	e8f90ae3          	beq	s2,a5,802073f6 <emake+0x250>
        if (c == '.') {
    80207566:	02e00793          	li	a5,46
    8020756a:	eaf917e3          	bne	s2,a5,80207418 <emake+0x272>
    8020756e:	bd35                	j	802073aa <emake+0x204>

0000000080207570 <edup>:
{
    80207570:	1101                	addi	sp,sp,-32
    80207572:	ec06                	sd	ra,24(sp)
    80207574:	e822                	sd	s0,16(sp)
    80207576:	e426                	sd	s1,8(sp)
    80207578:	1000                	addi	s0,sp,32
    8020757a:	84aa                	mv	s1,a0
    if (entry != 0) {
    8020757c:	c515                	beqz	a0,802075a8 <edup+0x38>
        acquire(&ecache.lock);
    8020757e:	0002d517          	auipc	a0,0x2d
    80207582:	a9a50513          	addi	a0,a0,-1382 # 80234018 <ecache>
    80207586:	ffff9097          	auipc	ra,0xffff9
    8020758a:	140080e7          	jalr	320(ra) # 802006c6 <acquire>
        entry->ref++;
    8020758e:	1184a783          	lw	a5,280(s1)
    80207592:	2785                	addiw	a5,a5,1
    80207594:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    80207598:	0002d517          	auipc	a0,0x2d
    8020759c:	a8050513          	addi	a0,a0,-1408 # 80234018 <ecache>
    802075a0:	ffff9097          	auipc	ra,0xffff9
    802075a4:	17a080e7          	jalr	378(ra) # 8020071a <release>
}
    802075a8:	8526                	mv	a0,s1
    802075aa:	60e2                	ld	ra,24(sp)
    802075ac:	6442                	ld	s0,16(sp)
    802075ae:	64a2                	ld	s1,8(sp)
    802075b0:	6105                	addi	sp,sp,32
    802075b2:	8082                	ret

00000000802075b4 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    802075b4:	11554783          	lbu	a5,277(a0)
    802075b8:	c3e5                	beqz	a5,80207698 <eupdate+0xe4>
{
    802075ba:	711d                	addi	sp,sp,-96
    802075bc:	ec86                	sd	ra,88(sp)
    802075be:	e8a2                	sd	s0,80(sp)
    802075c0:	e4a6                	sd	s1,72(sp)
    802075c2:	e0ca                	sd	s2,64(sp)
    802075c4:	fc4e                	sd	s3,56(sp)
    802075c6:	1080                	addi	s0,sp,96
    802075c8:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    802075ca:	11651703          	lh	a4,278(a0)
    802075ce:	4785                	li	a5,1
    802075d0:	00f70963          	beq	a4,a5,802075e2 <eupdate+0x2e>
}
    802075d4:	60e6                	ld	ra,88(sp)
    802075d6:	6446                	ld	s0,80(sp)
    802075d8:	64a6                	ld	s1,72(sp)
    802075da:	6906                	ld	s2,64(sp)
    802075dc:	79e2                	ld	s3,56(sp)
    802075de:	6125                	addi	sp,sp,96
    802075e0:	8082                	ret
    uint entcnt = 0;
    802075e2:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    802075e6:	4601                	li	a2,0
    802075e8:	11c52583          	lw	a1,284(a0)
    802075ec:	12053503          	ld	a0,288(a0)
    802075f0:	fffff097          	auipc	ra,0xfffff
    802075f4:	2c6080e7          	jalr	710(ra) # 802068b6 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    802075f8:	1204b803          	ld	a6,288(s1)
    802075fc:	4785                	li	a5,1
    802075fe:	0005071b          	sext.w	a4,a0
    80207602:	fcc40693          	addi	a3,s0,-52
    80207606:	4601                	li	a2,0
    80207608:	4581                	li	a1,0
    8020760a:	10c82503          	lw	a0,268(a6)
    8020760e:	fffff097          	auipc	ra,0xfffff
    80207612:	3b0080e7          	jalr	944(ra) # 802069be <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207616:	fcc42583          	lw	a1,-52(s0)
    8020761a:	fbf5f593          	andi	a1,a1,-65
    8020761e:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80207622:	0055959b          	slliw	a1,a1,0x5
    80207626:	11c4a783          	lw	a5,284(s1)
    8020762a:	4601                	li	a2,0
    8020762c:	9dbd                	addw	a1,a1,a5
    8020762e:	1204b503          	ld	a0,288(s1)
    80207632:	fffff097          	auipc	ra,0xfffff
    80207636:	284080e7          	jalr	644(ra) # 802068b6 <reloc_clus>
    8020763a:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020763e:	1204b503          	ld	a0,288(s1)
    80207642:	02000793          	li	a5,32
    80207646:	874e                	mv	a4,s3
    80207648:	fa840913          	addi	s2,s0,-88
    8020764c:	86ca                	mv	a3,s2
    8020764e:	4601                	li	a2,0
    80207650:	4581                	li	a1,0
    80207652:	10c52503          	lw	a0,268(a0)
    80207656:	fffff097          	auipc	ra,0xfffff
    8020765a:	368080e7          	jalr	872(ra) # 802069be <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    8020765e:	1044a783          	lw	a5,260(s1)
    80207662:	0107d71b          	srliw	a4,a5,0x10
    80207666:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    8020766a:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    8020766e:	1084a783          	lw	a5,264(s1)
    80207672:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207676:	1204b503          	ld	a0,288(s1)
    8020767a:	02000793          	li	a5,32
    8020767e:	874e                	mv	a4,s3
    80207680:	86ca                	mv	a3,s2
    80207682:	4601                	li	a2,0
    80207684:	4585                	li	a1,1
    80207686:	10c52503          	lw	a0,268(a0)
    8020768a:	fffff097          	auipc	ra,0xfffff
    8020768e:	334080e7          	jalr	820(ra) # 802069be <rw_clus>
    entry->dirty = 0;
    80207692:	10048aa3          	sb	zero,277(s1)
    80207696:	bf3d                	j	802075d4 <eupdate+0x20>
    80207698:	8082                	ret

000000008020769a <eremove>:
    if (entry->valid != 1) { return; }
    8020769a:	11651703          	lh	a4,278(a0)
    8020769e:	4785                	li	a5,1
    802076a0:	00f70363          	beq	a4,a5,802076a6 <eremove+0xc>
    802076a4:	8082                	ret
{
    802076a6:	715d                	addi	sp,sp,-80
    802076a8:	e486                	sd	ra,72(sp)
    802076aa:	e0a2                	sd	s0,64(sp)
    802076ac:	fc26                	sd	s1,56(sp)
    802076ae:	f84a                	sd	s2,48(sp)
    802076b0:	f44e                	sd	s3,40(sp)
    802076b2:	f052                	sd	s4,32(sp)
    802076b4:	ec56                	sd	s5,24(sp)
    802076b6:	0880                	addi	s0,sp,80
    802076b8:	89aa                	mv	s3,a0
    uint entcnt = 0;
    802076ba:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    802076be:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    802076c2:	4601                	li	a2,0
    802076c4:	85d2                	mv	a1,s4
    802076c6:	12053503          	ld	a0,288(a0)
    802076ca:	fffff097          	auipc	ra,0xfffff
    802076ce:	1ec080e7          	jalr	492(ra) # 802068b6 <reloc_clus>
    802076d2:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    802076d6:	1209b503          	ld	a0,288(s3)
    802076da:	4785                	li	a5,1
    802076dc:	8726                	mv	a4,s1
    802076de:	fbc40693          	addi	a3,s0,-68
    802076e2:	4601                	li	a2,0
    802076e4:	4581                	li	a1,0
    802076e6:	10c52503          	lw	a0,268(a0)
    802076ea:	fffff097          	auipc	ra,0xfffff
    802076ee:	2d4080e7          	jalr	724(ra) # 802069be <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802076f2:	fbc42783          	lw	a5,-68(s0)
    802076f6:	fbf7f793          	andi	a5,a5,-65
    802076fa:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    802076fe:	5795                	li	a5,-27
    80207700:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80207704:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80207706:	fbb40a93          	addi	s5,s0,-69
    8020770a:	1209b503          	ld	a0,288(s3)
    8020770e:	4785                	li	a5,1
    80207710:	8726                	mv	a4,s1
    80207712:	86d6                	mv	a3,s5
    80207714:	4601                	li	a2,0
    80207716:	4585                	li	a1,1
    80207718:	10c52503          	lw	a0,268(a0)
    8020771c:	fffff097          	auipc	ra,0xfffff
    80207720:	2a2080e7          	jalr	674(ra) # 802069be <rw_clus>
        off += 32;
    80207724:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    80207728:	4601                	li	a2,0
    8020772a:	85d2                	mv	a1,s4
    8020772c:	1209b503          	ld	a0,288(s3)
    80207730:	fffff097          	auipc	ra,0xfffff
    80207734:	186080e7          	jalr	390(ra) # 802068b6 <reloc_clus>
    80207738:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020773c:	0019079b          	addiw	a5,s2,1
    80207740:	0007891b          	sext.w	s2,a5
    80207744:	fbc42703          	lw	a4,-68(s0)
    80207748:	fd2771e3          	bgeu	a4,s2,8020770a <eremove+0x70>
    entry->valid = -1;
    8020774c:	57fd                	li	a5,-1
    8020774e:	10f99b23          	sh	a5,278(s3)
}
    80207752:	60a6                	ld	ra,72(sp)
    80207754:	6406                	ld	s0,64(sp)
    80207756:	74e2                	ld	s1,56(sp)
    80207758:	7942                	ld	s2,48(sp)
    8020775a:	79a2                	ld	s3,40(sp)
    8020775c:	7a02                	ld	s4,32(sp)
    8020775e:	6ae2                	ld	s5,24(sp)
    80207760:	6161                	addi	sp,sp,80
    80207762:	8082                	ret

0000000080207764 <etrunc>:
{
    80207764:	7179                	addi	sp,sp,-48
    80207766:	f406                	sd	ra,40(sp)
    80207768:	f022                	sd	s0,32(sp)
    8020776a:	ec26                	sd	s1,24(sp)
    8020776c:	e84a                	sd	s2,16(sp)
    8020776e:	e44e                	sd	s3,8(sp)
    80207770:	e052                	sd	s4,0(sp)
    80207772:	1800                	addi	s0,sp,48
    80207774:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207776:	10452483          	lw	s1,260(a0)
    8020777a:	ffe4871b          	addiw	a4,s1,-2
    8020777e:	100007b7          	lui	a5,0x10000
    80207782:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80207784:	02e7e663          	bltu	a5,a4,802077b0 <etrunc+0x4c>
    80207788:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    8020778a:	0004891b          	sext.w	s2,s1
    8020778e:	8526                	mv	a0,s1
    80207790:	fffff097          	auipc	ra,0xfffff
    80207794:	eee080e7          	jalr	-274(ra) # 8020667e <read_fat>
    80207798:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020779c:	4581                	li	a1,0
    8020779e:	854a                	mv	a0,s2
    802077a0:	fffff097          	auipc	ra,0xfffff
    802077a4:	096080e7          	jalr	150(ra) # 80206836 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802077a8:	ffe4879b          	addiw	a5,s1,-2
    802077ac:	fcf9ffe3          	bgeu	s3,a5,8020778a <etrunc+0x26>
    entry->file_size = 0;
    802077b0:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    802077b4:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    802077b8:	4785                	li	a5,1
    802077ba:	10fa0aa3          	sb	a5,277(s4)
}
    802077be:	70a2                	ld	ra,40(sp)
    802077c0:	7402                	ld	s0,32(sp)
    802077c2:	64e2                	ld	s1,24(sp)
    802077c4:	6942                	ld	s2,16(sp)
    802077c6:	69a2                	ld	s3,8(sp)
    802077c8:	6a02                	ld	s4,0(sp)
    802077ca:	6145                	addi	sp,sp,48
    802077cc:	8082                	ret

00000000802077ce <elock>:
{
    802077ce:	1141                	addi	sp,sp,-16
    802077d0:	e406                	sd	ra,8(sp)
    802077d2:	e022                	sd	s0,0(sp)
    802077d4:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    802077d6:	cd19                	beqz	a0,802077f4 <elock+0x26>
    802077d8:	11852783          	lw	a5,280(a0)
    802077dc:	00f05c63          	blez	a5,802077f4 <elock+0x26>
    acquiresleep(&entry->lock);
    802077e0:	13850513          	addi	a0,a0,312
    802077e4:	ffffc097          	auipc	ra,0xffffc
    802077e8:	740080e7          	jalr	1856(ra) # 80203f24 <acquiresleep>
}
    802077ec:	60a2                	ld	ra,8(sp)
    802077ee:	6402                	ld	s0,0(sp)
    802077f0:	0141                	addi	sp,sp,16
    802077f2:	8082                	ret
        panic("elock");
    802077f4:	00003517          	auipc	a0,0x3
    802077f8:	62450513          	addi	a0,a0,1572 # 8020ae18 <digits+0xa98>
    802077fc:	ffff9097          	auipc	ra,0xffff9
    80207800:	948080e7          	jalr	-1720(ra) # 80200144 <panic>

0000000080207804 <eunlock>:
{
    80207804:	1101                	addi	sp,sp,-32
    80207806:	ec06                	sd	ra,24(sp)
    80207808:	e822                	sd	s0,16(sp)
    8020780a:	e426                	sd	s1,8(sp)
    8020780c:	e04a                	sd	s2,0(sp)
    8020780e:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80207810:	c90d                	beqz	a0,80207842 <eunlock+0x3e>
    80207812:	84aa                	mv	s1,a0
    80207814:	13850913          	addi	s2,a0,312
    80207818:	854a                	mv	a0,s2
    8020781a:	ffffc097          	auipc	ra,0xffffc
    8020781e:	7a4080e7          	jalr	1956(ra) # 80203fbe <holdingsleep>
    80207822:	c105                	beqz	a0,80207842 <eunlock+0x3e>
    80207824:	1184a783          	lw	a5,280(s1)
    80207828:	00f05d63          	blez	a5,80207842 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020782c:	854a                	mv	a0,s2
    8020782e:	ffffc097          	auipc	ra,0xffffc
    80207832:	74c080e7          	jalr	1868(ra) # 80203f7a <releasesleep>
}
    80207836:	60e2                	ld	ra,24(sp)
    80207838:	6442                	ld	s0,16(sp)
    8020783a:	64a2                	ld	s1,8(sp)
    8020783c:	6902                	ld	s2,0(sp)
    8020783e:	6105                	addi	sp,sp,32
    80207840:	8082                	ret
        panic("eunlock");
    80207842:	00003517          	auipc	a0,0x3
    80207846:	5de50513          	addi	a0,a0,1502 # 8020ae20 <digits+0xaa0>
    8020784a:	ffff9097          	auipc	ra,0xffff9
    8020784e:	8fa080e7          	jalr	-1798(ra) # 80200144 <panic>

0000000080207852 <eput>:
{
    80207852:	1101                	addi	sp,sp,-32
    80207854:	ec06                	sd	ra,24(sp)
    80207856:	e822                	sd	s0,16(sp)
    80207858:	e426                	sd	s1,8(sp)
    8020785a:	e04a                	sd	s2,0(sp)
    8020785c:	1000                	addi	s0,sp,32
    8020785e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80207860:	0002c517          	auipc	a0,0x2c
    80207864:	7b850513          	addi	a0,a0,1976 # 80234018 <ecache>
    80207868:	ffff9097          	auipc	ra,0xffff9
    8020786c:	e5e080e7          	jalr	-418(ra) # 802006c6 <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    80207870:	0002c797          	auipc	a5,0x2c
    80207874:	64078793          	addi	a5,a5,1600 # 80233eb0 <root>
    80207878:	00f48a63          	beq	s1,a5,8020788c <eput+0x3a>
    8020787c:	11649783          	lh	a5,278(s1)
    80207880:	c791                	beqz	a5,8020788c <eput+0x3a>
    80207882:	1184a703          	lw	a4,280(s1)
    80207886:	4785                	li	a5,1
    80207888:	02f70563          	beq	a4,a5,802078b2 <eput+0x60>
    entry->ref--;
    8020788c:	1184a783          	lw	a5,280(s1)
    80207890:	37fd                	addiw	a5,a5,-1
    80207892:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80207896:	0002c517          	auipc	a0,0x2c
    8020789a:	78250513          	addi	a0,a0,1922 # 80234018 <ecache>
    8020789e:	ffff9097          	auipc	ra,0xffff9
    802078a2:	e7c080e7          	jalr	-388(ra) # 8020071a <release>
}
    802078a6:	60e2                	ld	ra,24(sp)
    802078a8:	6442                	ld	s0,16(sp)
    802078aa:	64a2                	ld	s1,8(sp)
    802078ac:	6902                	ld	s2,0(sp)
    802078ae:	6105                	addi	sp,sp,32
    802078b0:	8082                	ret
        acquiresleep(&entry->lock);
    802078b2:	13848913          	addi	s2,s1,312
    802078b6:	854a                	mv	a0,s2
    802078b8:	ffffc097          	auipc	ra,0xffffc
    802078bc:	66c080e7          	jalr	1644(ra) # 80203f24 <acquiresleep>
        entry->next->prev = entry->prev;
    802078c0:	1284b703          	ld	a4,296(s1)
    802078c4:	1304b783          	ld	a5,304(s1)
    802078c8:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    802078cc:	1284b703          	ld	a4,296(s1)
    802078d0:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    802078d4:	0002c797          	auipc	a5,0x2c
    802078d8:	5b478793          	addi	a5,a5,1460 # 80233e88 <fat>
    802078dc:	1507b703          	ld	a4,336(a5)
    802078e0:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    802078e4:	0002c697          	auipc	a3,0x2c
    802078e8:	5cc68693          	addi	a3,a3,1484 # 80233eb0 <root>
    802078ec:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    802078f0:	12973823          	sd	s1,304(a4)
        root.next = entry;
    802078f4:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    802078f8:	0002c517          	auipc	a0,0x2c
    802078fc:	72050513          	addi	a0,a0,1824 # 80234018 <ecache>
    80207900:	ffff9097          	auipc	ra,0xffff9
    80207904:	e1a080e7          	jalr	-486(ra) # 8020071a <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80207908:	11649703          	lh	a4,278(s1)
    8020790c:	57fd                	li	a5,-1
    8020790e:	06f70863          	beq	a4,a5,8020797e <eput+0x12c>
            elock(entry->parent);
    80207912:	1204b503          	ld	a0,288(s1)
    80207916:	00000097          	auipc	ra,0x0
    8020791a:	eb8080e7          	jalr	-328(ra) # 802077ce <elock>
            eupdate(entry);
    8020791e:	8526                	mv	a0,s1
    80207920:	00000097          	auipc	ra,0x0
    80207924:	c94080e7          	jalr	-876(ra) # 802075b4 <eupdate>
            eunlock(entry->parent);
    80207928:	1204b503          	ld	a0,288(s1)
    8020792c:	00000097          	auipc	ra,0x0
    80207930:	ed8080e7          	jalr	-296(ra) # 80207804 <eunlock>
        releasesleep(&entry->lock);
    80207934:	854a                	mv	a0,s2
    80207936:	ffffc097          	auipc	ra,0xffffc
    8020793a:	644080e7          	jalr	1604(ra) # 80203f7a <releasesleep>
        struct dirent *eparent = entry->parent;
    8020793e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80207942:	0002c517          	auipc	a0,0x2c
    80207946:	6d650513          	addi	a0,a0,1750 # 80234018 <ecache>
    8020794a:	ffff9097          	auipc	ra,0xffff9
    8020794e:	d7c080e7          	jalr	-644(ra) # 802006c6 <acquire>
        entry->ref--;
    80207952:	1184a783          	lw	a5,280(s1)
    80207956:	37fd                	addiw	a5,a5,-1
    80207958:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020795c:	0002c517          	auipc	a0,0x2c
    80207960:	6bc50513          	addi	a0,a0,1724 # 80234018 <ecache>
    80207964:	ffff9097          	auipc	ra,0xffff9
    80207968:	db6080e7          	jalr	-586(ra) # 8020071a <release>
        if (entry->ref == 0) {
    8020796c:	1184a783          	lw	a5,280(s1)
    80207970:	fb9d                	bnez	a5,802078a6 <eput+0x54>
            eput(eparent);
    80207972:	854a                	mv	a0,s2
    80207974:	00000097          	auipc	ra,0x0
    80207978:	ede080e7          	jalr	-290(ra) # 80207852 <eput>
    8020797c:	b72d                	j	802078a6 <eput+0x54>
            etrunc(entry);
    8020797e:	8526                	mv	a0,s1
    80207980:	00000097          	auipc	ra,0x0
    80207984:	de4080e7          	jalr	-540(ra) # 80207764 <etrunc>
    80207988:	b775                	j	80207934 <eput+0xe2>

000000008020798a <estat>:
{
    8020798a:	1141                	addi	sp,sp,-16
    8020798c:	e422                	sd	s0,8(sp)
    8020798e:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    80207990:	11454783          	lbu	a5,276(a0)
    80207994:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    80207996:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    8020799a:	10054783          	lbu	a5,256(a0)
    8020799e:	8bc1                	andi	a5,a5,16
    802079a0:	0017b793          	seqz	a5,a5
    802079a4:	0785                	addi	a5,a5,1
    802079a6:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    802079a8:	4785                	li	a5,1
    802079aa:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    802079ac:	10856783          	lwu	a5,264(a0)
    802079b0:	f99c                	sd	a5,48(a1)
}
    802079b2:	6422                	ld	s0,8(sp)
    802079b4:	0141                	addi	sp,sp,16
    802079b6:	8082                	ret

00000000802079b8 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    802079b8:	7119                	addi	sp,sp,-128
    802079ba:	fc86                	sd	ra,120(sp)
    802079bc:	f8a2                	sd	s0,112(sp)
    802079be:	f4a6                	sd	s1,104(sp)
    802079c0:	f0ca                	sd	s2,96(sp)
    802079c2:	ecce                	sd	s3,88(sp)
    802079c4:	e8d2                	sd	s4,80(sp)
    802079c6:	e4d6                	sd	s5,72(sp)
    802079c8:	e0da                	sd	s6,64(sp)
    802079ca:	fc5e                	sd	s7,56(sp)
    802079cc:	f862                	sd	s8,48(sp)
    802079ce:	f466                	sd	s9,40(sp)
    802079d0:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    802079d2:	10054783          	lbu	a5,256(a0)
    802079d6:	8bc1                	andi	a5,a5,16
    802079d8:	cf95                	beqz	a5,80207a14 <enext+0x5c>
    802079da:	892a                	mv	s2,a0
    802079dc:	89ae                	mv	s3,a1
    802079de:	84b2                	mv	s1,a2
    802079e0:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    802079e2:	11659783          	lh	a5,278(a1)
    802079e6:	ef9d                	bnez	a5,80207a24 <enext+0x6c>
        panic("enext ep valid");
    if (off % 32)
    802079e8:	01f67793          	andi	a5,a2,31
    802079ec:	e7a1                	bnez	a5,80207a34 <enext+0x7c>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    802079ee:	11651703          	lh	a4,278(a0)
    802079f2:	4785                	li	a5,1
    802079f4:	557d                	li	a0,-1
    802079f6:	04f70763          	beq	a4,a5,80207a44 <enext+0x8c>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    802079fa:	70e6                	ld	ra,120(sp)
    802079fc:	7446                	ld	s0,112(sp)
    802079fe:	74a6                	ld	s1,104(sp)
    80207a00:	7906                	ld	s2,96(sp)
    80207a02:	69e6                	ld	s3,88(sp)
    80207a04:	6a46                	ld	s4,80(sp)
    80207a06:	6aa6                	ld	s5,72(sp)
    80207a08:	6b06                	ld	s6,64(sp)
    80207a0a:	7be2                	ld	s7,56(sp)
    80207a0c:	7c42                	ld	s8,48(sp)
    80207a0e:	7ca2                	ld	s9,40(sp)
    80207a10:	6109                	addi	sp,sp,128
    80207a12:	8082                	ret
        panic("enext not dir");
    80207a14:	00003517          	auipc	a0,0x3
    80207a18:	41450513          	addi	a0,a0,1044 # 8020ae28 <digits+0xaa8>
    80207a1c:	ffff8097          	auipc	ra,0xffff8
    80207a20:	728080e7          	jalr	1832(ra) # 80200144 <panic>
        panic("enext ep valid");
    80207a24:	00003517          	auipc	a0,0x3
    80207a28:	41450513          	addi	a0,a0,1044 # 8020ae38 <digits+0xab8>
    80207a2c:	ffff8097          	auipc	ra,0xffff8
    80207a30:	718080e7          	jalr	1816(ra) # 80200144 <panic>
        panic("enext not align");
    80207a34:	00003517          	auipc	a0,0x3
    80207a38:	41450513          	addi	a0,a0,1044 # 8020ae48 <digits+0xac8>
    80207a3c:	ffff8097          	auipc	ra,0xffff8
    80207a40:	708080e7          	jalr	1800(ra) # 80200144 <panic>
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80207a44:	10000613          	li	a2,256
    80207a48:	4581                	li	a1,0
    80207a4a:	854e                	mv	a0,s3
    80207a4c:	ffff9097          	auipc	ra,0xffff9
    80207a50:	d16080e7          	jalr	-746(ra) # 80200762 <memset>
    int cnt = 0;
    80207a54:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a56:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207a58:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80207a5c:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207a60:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a62:	a03d                	j	80207a90 <enext+0xd8>
            cnt++;
    80207a64:	2b05                	addiw	s6,s6,1
            continue;
    80207a66:	a01d                	j	80207a8c <enext+0xd4>
            *count = cnt;
    80207a68:	016aa023          	sw	s6,0(s5)
            return 0;
    80207a6c:	4501                	li	a0,0
    80207a6e:	b771                	j	802079fa <enext+0x42>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80207a70:	fff7079b          	addiw	a5,a4,-1
    80207a74:	0017951b          	slliw	a0,a5,0x1
    80207a78:	9d3d                	addw	a0,a0,a5
    80207a7a:	0025151b          	slliw	a0,a0,0x2
    80207a7e:	9d3d                	addw	a0,a0,a5
    80207a80:	85d2                	mv	a1,s4
    80207a82:	954e                	add	a0,a0,s3
    80207a84:	fffff097          	auipc	ra,0xfffff
    80207a88:	194080e7          	jalr	404(ra) # 80206c18 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a8c:	0204849b          	addiw	s1,s1,32
    80207a90:	4601                	li	a2,0
    80207a92:	85a6                	mv	a1,s1
    80207a94:	854a                	mv	a0,s2
    80207a96:	fffff097          	auipc	ra,0xfffff
    80207a9a:	e20080e7          	jalr	-480(ra) # 802068b6 <reloc_clus>
    80207a9e:	f5750ee3          	beq	a0,s7,802079fa <enext+0x42>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207aa2:	02000793          	li	a5,32
    80207aa6:	0005071b          	sext.w	a4,a0
    80207aaa:	86d2                	mv	a3,s4
    80207aac:	4601                	li	a2,0
    80207aae:	4581                	li	a1,0
    80207ab0:	10c92503          	lw	a0,268(s2)
    80207ab4:	fffff097          	auipc	ra,0xfffff
    80207ab8:	f0a080e7          	jalr	-246(ra) # 802069be <rw_clus>
    80207abc:	2501                	sext.w	a0,a0
    80207abe:	02000793          	li	a5,32
    80207ac2:	06f51c63          	bne	a0,a5,80207b3a <enext+0x182>
    80207ac6:	f8044783          	lbu	a5,-128(s0)
    80207aca:	cbb5                	beqz	a5,80207b3e <enext+0x186>
        if (de.lne.order == EMPTY_ENTRY) {
    80207acc:	f9878ce3          	beq	a5,s8,80207a64 <enext+0xac>
        } else if (cnt) {
    80207ad0:	f80b1ce3          	bnez	s6,80207a68 <enext+0xb0>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207ad4:	f8b44703          	lbu	a4,-117(s0)
    80207ad8:	01971d63          	bne	a4,s9,80207af2 <enext+0x13a>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80207adc:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207ae0:	0407f793          	andi	a5,a5,64
    80207ae4:	d7d1                	beqz	a5,80207a70 <enext+0xb8>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207ae6:	0017079b          	addiw	a5,a4,1
    80207aea:	00faa023          	sw	a5,0(s5)
                count = 0;
    80207aee:	4a81                	li	s5,0
    80207af0:	b741                	j	80207a70 <enext+0xb8>
            if (count) {
    80207af2:	000a8c63          	beqz	s5,80207b0a <enext+0x152>
                *count = 1;
    80207af6:	4785                	li	a5,1
    80207af8:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80207afc:	f8040593          	addi	a1,s0,-128
    80207b00:	854e                	mv	a0,s3
    80207b02:	fffff097          	auipc	ra,0xfffff
    80207b06:	116080e7          	jalr	278(ra) # 80206c18 <read_entry_name>
    entry->attribute = d->sne.attr;
    80207b0a:	f8b44783          	lbu	a5,-117(s0)
    80207b0e:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80207b12:	f9445783          	lhu	a5,-108(s0)
    80207b16:	0107979b          	slliw	a5,a5,0x10
    80207b1a:	f9a45703          	lhu	a4,-102(s0)
    80207b1e:	8fd9                	or	a5,a5,a4
    80207b20:	2781                	sext.w	a5,a5
    80207b22:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207b26:	f9c42703          	lw	a4,-100(s0)
    80207b2a:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80207b2e:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80207b32:	1009a823          	sw	zero,272(s3)
            return 1;
    80207b36:	4505                	li	a0,1
}
    80207b38:	b5c9                	j	802079fa <enext+0x42>
            return -1;
    80207b3a:	557d                	li	a0,-1
    80207b3c:	bd7d                	j	802079fa <enext+0x42>
    80207b3e:	557d                	li	a0,-1
    80207b40:	bd6d                	j	802079fa <enext+0x42>

0000000080207b42 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80207b42:	711d                	addi	sp,sp,-96
    80207b44:	ec86                	sd	ra,88(sp)
    80207b46:	e8a2                	sd	s0,80(sp)
    80207b48:	e4a6                	sd	s1,72(sp)
    80207b4a:	e0ca                	sd	s2,64(sp)
    80207b4c:	fc4e                	sd	s3,56(sp)
    80207b4e:	f852                	sd	s4,48(sp)
    80207b50:	f456                	sd	s5,40(sp)
    80207b52:	f05a                	sd	s6,32(sp)
    80207b54:	ec5e                	sd	s7,24(sp)
    80207b56:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207b58:	10054783          	lbu	a5,256(a0)
    80207b5c:	8bc1                	andi	a5,a5,16
    80207b5e:	cbb1                	beqz	a5,80207bb2 <dirlookup+0x70>
    80207b60:	84aa                	mv	s1,a0
    80207b62:	89ae                	mv	s3,a1
    80207b64:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80207b66:	0ff00613          	li	a2,255
    80207b6a:	00003597          	auipc	a1,0x3
    80207b6e:	30658593          	addi	a1,a1,774 # 8020ae70 <digits+0xaf0>
    80207b72:	854e                	mv	a0,s3
    80207b74:	ffff9097          	auipc	ra,0xffff9
    80207b78:	cc6080e7          	jalr	-826(ra) # 8020083a <strncmp>
    80207b7c:	c139                	beqz	a0,80207bc2 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80207b7e:	0ff00613          	li	a2,255
    80207b82:	00003597          	auipc	a1,0x3
    80207b86:	2f658593          	addi	a1,a1,758 # 8020ae78 <digits+0xaf8>
    80207b8a:	854e                	mv	a0,s3
    80207b8c:	ffff9097          	auipc	ra,0xffff9
    80207b90:	cae080e7          	jalr	-850(ra) # 8020083a <strncmp>
    80207b94:	e125                	bnez	a0,80207bf4 <dirlookup+0xb2>
        if (dp == &root) {
    80207b96:	0002c797          	auipc	a5,0x2c
    80207b9a:	31a78793          	addi	a5,a5,794 # 80233eb0 <root>
    80207b9e:	04f48463          	beq	s1,a5,80207be6 <dirlookup+0xa4>
            return edup(&root);
        }
        return edup(dp->parent);
    80207ba2:	1204b503          	ld	a0,288(s1)
    80207ba6:	00000097          	auipc	ra,0x0
    80207baa:	9ca080e7          	jalr	-1590(ra) # 80207570 <edup>
    80207bae:	892a                	mv	s2,a0
    80207bb0:	a839                	j	80207bce <dirlookup+0x8c>
        panic("dirlookup not DIR");
    80207bb2:	00003517          	auipc	a0,0x3
    80207bb6:	2a650513          	addi	a0,a0,678 # 8020ae58 <digits+0xad8>
    80207bba:	ffff8097          	auipc	ra,0xffff8
    80207bbe:	58a080e7          	jalr	1418(ra) # 80200144 <panic>
        return edup(dp);
    80207bc2:	8526                	mv	a0,s1
    80207bc4:	00000097          	auipc	ra,0x0
    80207bc8:	9ac080e7          	jalr	-1620(ra) # 80207570 <edup>
    80207bcc:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207bce:	854a                	mv	a0,s2
    80207bd0:	60e6                	ld	ra,88(sp)
    80207bd2:	6446                	ld	s0,80(sp)
    80207bd4:	64a6                	ld	s1,72(sp)
    80207bd6:	6906                	ld	s2,64(sp)
    80207bd8:	79e2                	ld	s3,56(sp)
    80207bda:	7a42                	ld	s4,48(sp)
    80207bdc:	7aa2                	ld	s5,40(sp)
    80207bde:	7b02                	ld	s6,32(sp)
    80207be0:	6be2                	ld	s7,24(sp)
    80207be2:	6125                	addi	sp,sp,96
    80207be4:	8082                	ret
            return edup(&root);
    80207be6:	853e                	mv	a0,a5
    80207be8:	00000097          	auipc	ra,0x0
    80207bec:	988080e7          	jalr	-1656(ra) # 80207570 <edup>
    80207bf0:	892a                	mv	s2,a0
    80207bf2:	bff1                	j	80207bce <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207bf4:	11649703          	lh	a4,278(s1)
    80207bf8:	4785                	li	a5,1
        return NULL;
    80207bfa:	4901                	li	s2,0
    if (dp->valid != 1) {
    80207bfc:	fcf719e3          	bne	a4,a5,80207bce <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207c00:	85ce                	mv	a1,s3
    80207c02:	8526                	mv	a0,s1
    80207c04:	fffff097          	auipc	ra,0xfffff
    80207c08:	f06080e7          	jalr	-250(ra) # 80206b0a <eget>
    80207c0c:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80207c0e:	11651703          	lh	a4,278(a0)
    80207c12:	4785                	li	a5,1
    80207c14:	faf70de3          	beq	a4,a5,80207bce <dirlookup+0x8c>
    int len = strlen(filename);
    80207c18:	854e                	mv	a0,s3
    80207c1a:	ffff9097          	auipc	ra,0xffff9
    80207c1e:	ccc080e7          	jalr	-820(ra) # 802008e6 <strlen>
    int count = 0;
    80207c22:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80207c26:	4601                	li	a2,0
    80207c28:	4581                	li	a1,0
    80207c2a:	8526                	mv	a0,s1
    80207c2c:	fffff097          	auipc	ra,0xfffff
    80207c30:	c8a080e7          	jalr	-886(ra) # 802068b6 <reloc_clus>
    uint off = 0;
    80207c34:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80207c36:	fac40b93          	addi	s7,s0,-84
    80207c3a:	5b7d                	li	s6,-1
    80207c3c:	86de                	mv	a3,s7
    80207c3e:	8652                	mv	a2,s4
    80207c40:	85ca                	mv	a1,s2
    80207c42:	8526                	mv	a0,s1
    80207c44:	00000097          	auipc	ra,0x0
    80207c48:	d74080e7          	jalr	-652(ra) # 802079b8 <enext>
    80207c4c:	03650f63          	beq	a0,s6,80207c8a <dirlookup+0x148>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80207c50:	0ff00613          	li	a2,255
    80207c54:	85ca                	mv	a1,s2
    80207c56:	854e                	mv	a0,s3
    80207c58:	ffff9097          	auipc	ra,0xffff9
    80207c5c:	be2080e7          	jalr	-1054(ra) # 8020083a <strncmp>
    80207c60:	c901                	beqz	a0,80207c70 <dirlookup+0x12e>
        off += count << 5;
    80207c62:	fac42783          	lw	a5,-84(s0)
    80207c66:	0057979b          	slliw	a5,a5,0x5
    80207c6a:	01478a3b          	addw	s4,a5,s4
    80207c6e:	b7f9                	j	80207c3c <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207c70:	8526                	mv	a0,s1
    80207c72:	00000097          	auipc	ra,0x0
    80207c76:	8fe080e7          	jalr	-1794(ra) # 80207570 <edup>
    80207c7a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207c7e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207c82:	4785                	li	a5,1
    80207c84:	10f91b23          	sh	a5,278(s2)
            return ep;
    80207c88:	b799                	j	80207bce <dirlookup+0x8c>
    if (poff) {
    80207c8a:	000a8463          	beqz	s5,80207c92 <dirlookup+0x150>
        *poff = off;
    80207c8e:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80207c92:	854a                	mv	a0,s2
    80207c94:	00000097          	auipc	ra,0x0
    80207c98:	bbe080e7          	jalr	-1090(ra) # 80207852 <eput>
    return NULL;
    80207c9c:	4901                	li	s2,0
    80207c9e:	bf05                	j	80207bce <dirlookup+0x8c>

0000000080207ca0 <ealloc>:
{
    80207ca0:	715d                	addi	sp,sp,-80
    80207ca2:	e486                	sd	ra,72(sp)
    80207ca4:	e0a2                	sd	s0,64(sp)
    80207ca6:	fc26                	sd	s1,56(sp)
    80207ca8:	f84a                	sd	s2,48(sp)
    80207caa:	f44e                	sd	s3,40(sp)
    80207cac:	f052                	sd	s4,32(sp)
    80207cae:	ec56                	sd	s5,24(sp)
    80207cb0:	0880                	addi	s0,sp,80
    80207cb2:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80207cb4:	10054783          	lbu	a5,256(a0)
    80207cb8:	8bc1                	andi	a5,a5,16
    80207cba:	c7b1                	beqz	a5,80207d06 <ealloc+0x66>
    80207cbc:	852e                	mv	a0,a1
    80207cbe:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207cc0:	11691703          	lh	a4,278(s2)
    80207cc4:	4785                	li	a5,1
        return NULL;
    80207cc6:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207cc8:	02f71563          	bne	a4,a5,80207cf2 <ealloc+0x52>
    80207ccc:	fffff097          	auipc	ra,0xfffff
    80207cd0:	422080e7          	jalr	1058(ra) # 802070ee <formatname>
    80207cd4:	89aa                	mv	s3,a0
    80207cd6:	10050663          	beqz	a0,80207de2 <ealloc+0x142>
    uint off = 0;
    80207cda:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80207cde:	fbc40613          	addi	a2,s0,-68
    80207ce2:	85aa                	mv	a1,a0
    80207ce4:	854a                	mv	a0,s2
    80207ce6:	00000097          	auipc	ra,0x0
    80207cea:	e5c080e7          	jalr	-420(ra) # 80207b42 <dirlookup>
    80207cee:	84aa                	mv	s1,a0
    80207cf0:	c11d                	beqz	a0,80207d16 <ealloc+0x76>
}
    80207cf2:	8526                	mv	a0,s1
    80207cf4:	60a6                	ld	ra,72(sp)
    80207cf6:	6406                	ld	s0,64(sp)
    80207cf8:	74e2                	ld	s1,56(sp)
    80207cfa:	7942                	ld	s2,48(sp)
    80207cfc:	79a2                	ld	s3,40(sp)
    80207cfe:	7a02                	ld	s4,32(sp)
    80207d00:	6ae2                	ld	s5,24(sp)
    80207d02:	6161                	addi	sp,sp,80
    80207d04:	8082                	ret
        panic("ealloc not dir");
    80207d06:	00003517          	auipc	a0,0x3
    80207d0a:	17a50513          	addi	a0,a0,378 # 8020ae80 <digits+0xb00>
    80207d0e:	ffff8097          	auipc	ra,0xffff8
    80207d12:	436080e7          	jalr	1078(ra) # 80200144 <panic>
    ep = eget(dp, name);
    80207d16:	85ce                	mv	a1,s3
    80207d18:	854a                	mv	a0,s2
    80207d1a:	fffff097          	auipc	ra,0xfffff
    80207d1e:	df0080e7          	jalr	-528(ra) # 80206b0a <eget>
    80207d22:	84aa                	mv	s1,a0
    elock(ep);
    80207d24:	00000097          	auipc	ra,0x0
    80207d28:	aaa080e7          	jalr	-1366(ra) # 802077ce <elock>
    ep->attribute = attr;
    80207d2c:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80207d30:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80207d34:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80207d38:	854a                	mv	a0,s2
    80207d3a:	00000097          	auipc	ra,0x0
    80207d3e:	836080e7          	jalr	-1994(ra) # 80207570 <edup>
    80207d42:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80207d46:	fbc42a83          	lw	s5,-68(s0)
    80207d4a:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80207d4e:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80207d52:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80207d56:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207d5a:	0ff00613          	li	a2,255
    80207d5e:	85ce                	mv	a1,s3
    80207d60:	8526                	mv	a0,s1
    80207d62:	ffff9097          	auipc	ra,0xffff9
    80207d66:	b14080e7          	jalr	-1260(ra) # 80200876 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207d6a:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207d6e:	47c1                	li	a5,16
    80207d70:	02fa0863          	beq	s4,a5,80207da0 <ealloc+0x100>
        ep->attribute |= ATTR_ARCHIVE;
    80207d74:	1004c783          	lbu	a5,256(s1)
    80207d78:	0207e793          	ori	a5,a5,32
    80207d7c:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207d80:	8656                	mv	a2,s5
    80207d82:	85a6                	mv	a1,s1
    80207d84:	854a                	mv	a0,s2
    80207d86:	fffff097          	auipc	ra,0xfffff
    80207d8a:	420080e7          	jalr	1056(ra) # 802071a6 <emake>
    ep->valid = 1;
    80207d8e:	4785                	li	a5,1
    80207d90:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80207d94:	8526                	mv	a0,s1
    80207d96:	00000097          	auipc	ra,0x0
    80207d9a:	a6e080e7          	jalr	-1426(ra) # 80207804 <eunlock>
    return ep;
    80207d9e:	bf91                	j	80207cf2 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80207da0:	1004c783          	lbu	a5,256(s1)
    80207da4:	0107e793          	ori	a5,a5,16
    80207da8:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207dac:	11494503          	lbu	a0,276(s2)
    80207db0:	fffff097          	auipc	ra,0xfffff
    80207db4:	944080e7          	jalr	-1724(ra) # 802066f4 <alloc_clus>
    80207db8:	2501                	sext.w	a0,a0
    80207dba:	10a4a223          	sw	a0,260(s1)
    80207dbe:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80207dc2:	4601                	li	a2,0
    80207dc4:	85a6                	mv	a1,s1
    80207dc6:	8526                	mv	a0,s1
    80207dc8:	fffff097          	auipc	ra,0xfffff
    80207dcc:	3de080e7          	jalr	990(ra) # 802071a6 <emake>
        emake(ep, dp, 32);
    80207dd0:	02000613          	li	a2,32
    80207dd4:	85ca                	mv	a1,s2
    80207dd6:	8526                	mv	a0,s1
    80207dd8:	fffff097          	auipc	ra,0xfffff
    80207ddc:	3ce080e7          	jalr	974(ra) # 802071a6 <emake>
    80207de0:	b745                	j	80207d80 <ealloc+0xe0>
        return NULL;
    80207de2:	84aa                	mv	s1,a0
    80207de4:	b739                	j	80207cf2 <ealloc+0x52>

0000000080207de6 <is_mounted>:
{
    return lookup_path(path, 1, name);
}


int is_mounted(const struct dirent* de) {
    80207de6:	1141                	addi	sp,sp,-16
    80207de8:	e422                	sd	s0,8(sp)
    80207dea:	0800                	addi	s0,sp,16
    for (int i = 0; i < NMOUNT; i++) {
    80207dec:	00006797          	auipc	a5,0x6
    80207df0:	f8c7b783          	ld	a5,-116(a5) # 8020dd78 <_GLOBAL_OFFSET_TABLE_+0x10>
    80207df4:	6685                	lui	a3,0x1
    80207df6:	18068693          	addi	a3,a3,384 # 1180 <_entry-0x801fee80>
    80207dfa:	96be                	add	a3,a3,a5
    80207dfc:	a029                	j	80207e06 <is_mounted+0x20>
    80207dfe:	11878793          	addi	a5,a5,280
    80207e02:	00d78a63          	beq	a5,a3,80207e16 <is_mounted+0x30>
        if (mounts[i].used && mounts[i].dst_de == de)
    80207e06:	1147a703          	lw	a4,276(a5)
    80207e0a:	db75                	beqz	a4,80207dfe <is_mounted+0x18>
    80207e0c:	6398                	ld	a4,0(a5)
    80207e0e:	fea718e3          	bne	a4,a0,80207dfe <is_mounted+0x18>
            return 1;
    80207e12:	4505                	li	a0,1
    80207e14:	a011                	j	80207e18 <is_mounted+0x32>
    }
    return 0;
    80207e16:	4501                	li	a0,0
}
    80207e18:	6422                	ld	s0,8(sp)
    80207e1a:	0141                	addi	sp,sp,16
    80207e1c:	8082                	ret

0000000080207e1e <find_mount>:

int find_mount(const char* path) {
    80207e1e:	7179                	addi	sp,sp,-48
    80207e20:	f406                	sd	ra,40(sp)
    80207e22:	f022                	sd	s0,32(sp)
    80207e24:	ec26                	sd	s1,24(sp)
    80207e26:	e84a                	sd	s2,16(sp)
    80207e28:	e44e                	sd	s3,8(sp)
    80207e2a:	e052                	sd	s4,0(sp)
    80207e2c:	1800                	addi	s0,sp,48
    80207e2e:	8a2a                	mv	s4,a0
    for (int i = 0; i < NMOUNT; i++) {
    80207e30:	00006497          	auipc	s1,0x6
    80207e34:	f484b483          	ld	s1,-184(s1) # 8020dd78 <_GLOBAL_OFFSET_TABLE_+0x10>
    80207e38:	04c1                	addi	s1,s1,16
    80207e3a:	4901                	li	s2,0
    80207e3c:	49c1                	li	s3,16
    80207e3e:	a031                	j	80207e4a <find_mount+0x2c>
    80207e40:	2905                	addiw	s2,s2,1
    80207e42:	11848493          	addi	s1,s1,280
    80207e46:	01390f63          	beq	s2,s3,80207e64 <find_mount+0x46>
        if (mounts[i].used && strncmp(mounts[i].path, path, FAT32_MAX_PATH) == 0)
    80207e4a:	1044a783          	lw	a5,260(s1)
    80207e4e:	dbed                	beqz	a5,80207e40 <find_mount+0x22>
    80207e50:	10400613          	li	a2,260
    80207e54:	85d2                	mv	a1,s4
    80207e56:	8526                	mv	a0,s1
    80207e58:	ffff9097          	auipc	ra,0xffff9
    80207e5c:	9e2080e7          	jalr	-1566(ra) # 8020083a <strncmp>
    80207e60:	f165                	bnez	a0,80207e40 <find_mount+0x22>
    80207e62:	a011                	j	80207e66 <find_mount+0x48>
            return i;
    }
    return -1;
    80207e64:	597d                	li	s2,-1
}
    80207e66:	854a                	mv	a0,s2
    80207e68:	70a2                	ld	ra,40(sp)
    80207e6a:	7402                	ld	s0,32(sp)
    80207e6c:	64e2                	ld	s1,24(sp)
    80207e6e:	6942                	ld	s2,16(sp)
    80207e70:	69a2                	ld	s3,8(sp)
    80207e72:	6a02                	ld	s4,0(sp)
    80207e74:	6145                	addi	sp,sp,48
    80207e76:	8082                	ret

0000000080207e78 <find_mount_by_de>:

int find_mount_by_de(const struct dirent* de) {
    80207e78:	1141                	addi	sp,sp,-16
    80207e7a:	e422                	sd	s0,8(sp)
    80207e7c:	0800                	addi	s0,sp,16
    80207e7e:	862a                	mv	a2,a0
    for (int i = 0; i < NMOUNT; i++) {
    80207e80:	00006797          	auipc	a5,0x6
    80207e84:	ef87b783          	ld	a5,-264(a5) # 8020dd78 <_GLOBAL_OFFSET_TABLE_+0x10>
    80207e88:	4501                	li	a0,0
    80207e8a:	46c1                	li	a3,16
    80207e8c:	a031                	j	80207e98 <find_mount_by_de+0x20>
    80207e8e:	2505                	addiw	a0,a0,1
    80207e90:	11878793          	addi	a5,a5,280
    80207e94:	00d50963          	beq	a0,a3,80207ea6 <find_mount_by_de+0x2e>
        if (mounts[i].used && mounts[i].dst_de == de)
    80207e98:	1147a703          	lw	a4,276(a5)
    80207e9c:	db6d                	beqz	a4,80207e8e <find_mount_by_de+0x16>
    80207e9e:	6398                	ld	a4,0(a5)
    80207ea0:	fec717e3          	bne	a4,a2,80207e8e <find_mount_by_de+0x16>
    80207ea4:	a011                	j	80207ea8 <find_mount_by_de+0x30>
            return i;
    }
    return -1;
    80207ea6:	557d                	li	a0,-1
    80207ea8:	6422                	ld	s0,8(sp)
    80207eaa:	0141                	addi	sp,sp,16
    80207eac:	8082                	ret

0000000080207eae <lookup_path>:
{
    80207eae:	7159                	addi	sp,sp,-112
    80207eb0:	f486                	sd	ra,104(sp)
    80207eb2:	f0a2                	sd	s0,96(sp)
    80207eb4:	eca6                	sd	s1,88(sp)
    80207eb6:	e8ca                	sd	s2,80(sp)
    80207eb8:	e4ce                	sd	s3,72(sp)
    80207eba:	e0d2                	sd	s4,64(sp)
    80207ebc:	fc56                	sd	s5,56(sp)
    80207ebe:	f85a                	sd	s6,48(sp)
    80207ec0:	f45e                	sd	s7,40(sp)
    80207ec2:	f062                	sd	s8,32(sp)
    80207ec4:	ec66                	sd	s9,24(sp)
    80207ec6:	e86a                	sd	s10,16(sp)
    80207ec8:	e46e                	sd	s11,8(sp)
    80207eca:	1880                	addi	s0,sp,112
    80207ecc:	892a                	mv	s2,a0
    80207ece:	8b2e                	mv	s6,a1
    80207ed0:	8ab2                	mv	s5,a2
    if (*path == '/') {
    80207ed2:	00054783          	lbu	a5,0(a0)
    80207ed6:	02f00713          	li	a4,47
    80207eda:	02e78c63          	beq	a5,a4,80207f12 <lookup_path+0x64>
        return NULL;
    80207ede:	4a01                	li	s4,0
    } else if (*path != '\0') {
    80207ee0:	cfb1                	beqz	a5,80207f3c <lookup_path+0x8e>
        entry = edup(myproc()->cwd);
    80207ee2:	ffffa097          	auipc	ra,0xffffa
    80207ee6:	cec080e7          	jalr	-788(ra) # 80201bce <myproc>
    80207eea:	44853503          	ld	a0,1096(a0)
    80207eee:	fffff097          	auipc	ra,0xfffff
    80207ef2:	682080e7          	jalr	1666(ra) # 80207570 <edup>
    80207ef6:	8a2a                	mv	s4,a0
    while (*path == '/') {
    80207ef8:	02f00993          	li	s3,47
    80207efc:	0ff00b93          	li	s7,255
    80207f00:	0ff00d13          	li	s10,255
        if (midx >= 0 && mounts[midx].src_de != NULL) {
    80207f04:	00006c97          	auipc	s9,0x6
    80207f08:	e74cbc83          	ld	s9,-396(s9) # 8020dd78 <_GLOBAL_OFFSET_TABLE_+0x10>
    80207f0c:	11800c13          	li	s8,280
    80207f10:	a05d                	j	80207fb6 <lookup_path+0x108>
        entry = edup(&root);
    80207f12:	0002c517          	auipc	a0,0x2c
    80207f16:	f9e50513          	addi	a0,a0,-98 # 80233eb0 <root>
    80207f1a:	fffff097          	auipc	ra,0xfffff
    80207f1e:	656080e7          	jalr	1622(ra) # 80207570 <edup>
    80207f22:	8a2a                	mv	s4,a0
    80207f24:	bfd1                	j	80207ef8 <lookup_path+0x4a>
            eunlock(entry);
    80207f26:	8552                	mv	a0,s4
    80207f28:	00000097          	auipc	ra,0x0
    80207f2c:	8dc080e7          	jalr	-1828(ra) # 80207804 <eunlock>
            eput(entry);
    80207f30:	8552                	mv	a0,s4
    80207f32:	00000097          	auipc	ra,0x0
    80207f36:	920080e7          	jalr	-1760(ra) # 80207852 <eput>
            return NULL;
    80207f3a:	4a01                	li	s4,0
}
    80207f3c:	8552                	mv	a0,s4
    80207f3e:	70a6                	ld	ra,104(sp)
    80207f40:	7406                	ld	s0,96(sp)
    80207f42:	64e6                	ld	s1,88(sp)
    80207f44:	6946                	ld	s2,80(sp)
    80207f46:	69a6                	ld	s3,72(sp)
    80207f48:	6a06                	ld	s4,64(sp)
    80207f4a:	7ae2                	ld	s5,56(sp)
    80207f4c:	7b42                	ld	s6,48(sp)
    80207f4e:	7ba2                	ld	s7,40(sp)
    80207f50:	7c02                	ld	s8,32(sp)
    80207f52:	6ce2                	ld	s9,24(sp)
    80207f54:	6d42                	ld	s10,16(sp)
    80207f56:	6da2                	ld	s11,8(sp)
    80207f58:	6165                	addi	sp,sp,112
    80207f5a:	8082                	ret
            eunlock(entry);
    80207f5c:	8552                	mv	a0,s4
    80207f5e:	00000097          	auipc	ra,0x0
    80207f62:	8a6080e7          	jalr	-1882(ra) # 80207804 <eunlock>
            return entry;
    80207f66:	bfd9                	j	80207f3c <lookup_path+0x8e>
            eunlock(entry);
    80207f68:	8552                	mv	a0,s4
    80207f6a:	00000097          	auipc	ra,0x0
    80207f6e:	89a080e7          	jalr	-1894(ra) # 80207804 <eunlock>
            eput(entry);
    80207f72:	8552                	mv	a0,s4
    80207f74:	00000097          	auipc	ra,0x0
    80207f78:	8de080e7          	jalr	-1826(ra) # 80207852 <eput>
            return NULL;
    80207f7c:	8a4a                	mv	s4,s2
    80207f7e:	bf7d                	j	80207f3c <lookup_path+0x8e>
            eput(next);
    80207f80:	854a                	mv	a0,s2
    80207f82:	00000097          	auipc	ra,0x0
    80207f86:	8d0080e7          	jalr	-1840(ra) # 80207852 <eput>
            next = edup(mounts[midx].src_de);
    80207f8a:	038d8db3          	mul	s11,s11,s8
    80207f8e:	9de6                	add	s11,s11,s9
    80207f90:	008db503          	ld	a0,8(s11) # 1008 <_entry-0x801feff8>
    80207f94:	fffff097          	auipc	ra,0xfffff
    80207f98:	5dc080e7          	jalr	1500(ra) # 80207570 <edup>
    80207f9c:	892a                	mv	s2,a0
        eunlock(entry);
    80207f9e:	8552                	mv	a0,s4
    80207fa0:	00000097          	auipc	ra,0x0
    80207fa4:	864080e7          	jalr	-1948(ra) # 80207804 <eunlock>
        eput(entry);
    80207fa8:	8552                	mv	a0,s4
    80207faa:	00000097          	auipc	ra,0x0
    80207fae:	8a8080e7          	jalr	-1880(ra) # 80207852 <eput>
        entry = next;
    80207fb2:	8a4a                	mv	s4,s2
        eput(entry);
    80207fb4:	8926                	mv	s2,s1
    while (*path == '/') {
    80207fb6:	00094783          	lbu	a5,0(s2)
    80207fba:	0b379263          	bne	a5,s3,8020805e <lookup_path+0x1b0>
        path++;
    80207fbe:	0905                	addi	s2,s2,1
    while (*path == '/') {
    80207fc0:	00094783          	lbu	a5,0(s2)
    80207fc4:	ff378de3          	beq	a5,s3,80207fbe <lookup_path+0x110>
    if (*path == 0) { return NULL; }
    80207fc8:	cfc1                	beqz	a5,80208060 <lookup_path+0x1b2>
        path++;
    80207fca:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207fcc:	01378963          	beq	a5,s3,80207fde <lookup_path+0x130>
        eput(entry);
    80207fd0:	84ca                	mv	s1,s2
    while (*path != '/' && *path != 0) {
    80207fd2:	c791                	beqz	a5,80207fde <lookup_path+0x130>
        path++;
    80207fd4:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80207fd6:	0004c783          	lbu	a5,0(s1)
    80207fda:	ff379ce3          	bne	a5,s3,80207fd2 <lookup_path+0x124>
    int len = path - s;
    80207fde:	412487b3          	sub	a5,s1,s2
    80207fe2:	863e                	mv	a2,a5
    80207fe4:	2781                	sext.w	a5,a5
    80207fe6:	00fbd363          	bge	s7,a5,80207fec <lookup_path+0x13e>
    80207fea:	866a                	mv	a2,s10
    80207fec:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80207ff0:	97d6                	add	a5,a5,s5
    80207ff2:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80207ff6:	2601                	sext.w	a2,a2
    80207ff8:	85ca                	mv	a1,s2
    80207ffa:	8556                	mv	a0,s5
    80207ffc:	ffff8097          	auipc	ra,0xffff8
    80208000:	7c2080e7          	jalr	1986(ra) # 802007be <memmove>
    while (*path == '/') {
    80208004:	0004c783          	lbu	a5,0(s1)
    80208008:	01379763          	bne	a5,s3,80208016 <lookup_path+0x168>
        path++;
    8020800c:	0485                	addi	s1,s1,1
    while (*path == '/') {
    8020800e:	0004c783          	lbu	a5,0(s1)
    80208012:	ff378de3          	beq	a5,s3,8020800c <lookup_path+0x15e>
        elock(entry);
    80208016:	8552                	mv	a0,s4
    80208018:	fffff097          	auipc	ra,0xfffff
    8020801c:	7b6080e7          	jalr	1974(ra) # 802077ce <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80208020:	100a4783          	lbu	a5,256(s4)
    80208024:	8bc1                	andi	a5,a5,16
    80208026:	d381                	beqz	a5,80207f26 <lookup_path+0x78>
        if (parent && *path == '\0') {
    80208028:	000b0563          	beqz	s6,80208032 <lookup_path+0x184>
    8020802c:	0004c783          	lbu	a5,0(s1)
    80208030:	d795                	beqz	a5,80207f5c <lookup_path+0xae>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80208032:	4601                	li	a2,0
    80208034:	85d6                	mv	a1,s5
    80208036:	8552                	mv	a0,s4
    80208038:	00000097          	auipc	ra,0x0
    8020803c:	b0a080e7          	jalr	-1270(ra) # 80207b42 <dirlookup>
    80208040:	892a                	mv	s2,a0
    80208042:	d11d                	beqz	a0,80207f68 <lookup_path+0xba>
        int midx = find_mount_by_de(next);
    80208044:	00000097          	auipc	ra,0x0
    80208048:	e34080e7          	jalr	-460(ra) # 80207e78 <find_mount_by_de>
    8020804c:	8daa                	mv	s11,a0
        if (midx >= 0 && mounts[midx].src_de != NULL) {
    8020804e:	f40548e3          	bltz	a0,80207f9e <lookup_path+0xf0>
    80208052:	038507b3          	mul	a5,a0,s8
    80208056:	97e6                	add	a5,a5,s9
    80208058:	679c                	ld	a5,8(a5)
    8020805a:	f39d                	bnez	a5,80207f80 <lookup_path+0xd2>
    8020805c:	b789                	j	80207f9e <lookup_path+0xf0>
    if (*path == 0) { return NULL; }
    8020805e:	fbad                	bnez	a5,80207fd0 <lookup_path+0x122>
    if (parent) {
    80208060:	ec0b0ee3          	beqz	s6,80207f3c <lookup_path+0x8e>
        eput(entry);
    80208064:	8552                	mv	a0,s4
    80208066:	fffff097          	auipc	ra,0xfffff
    8020806a:	7ec080e7          	jalr	2028(ra) # 80207852 <eput>
        return NULL;
    8020806e:	4a01                	li	s4,0
    80208070:	b5f1                	j	80207f3c <lookup_path+0x8e>

0000000080208072 <ename>:
{
    80208072:	716d                	addi	sp,sp,-272
    80208074:	e606                	sd	ra,264(sp)
    80208076:	e222                	sd	s0,256(sp)
    80208078:	0a00                	addi	s0,sp,272
    return lookup_path(path, 0, name);
    8020807a:	ef040613          	addi	a2,s0,-272
    8020807e:	4581                	li	a1,0
    80208080:	00000097          	auipc	ra,0x0
    80208084:	e2e080e7          	jalr	-466(ra) # 80207eae <lookup_path>
}
    80208088:	60b2                	ld	ra,264(sp)
    8020808a:	6412                	ld	s0,256(sp)
    8020808c:	6151                	addi	sp,sp,272
    8020808e:	8082                	ret

0000000080208090 <enameparent>:
{
    80208090:	1141                	addi	sp,sp,-16
    80208092:	e406                	sd	ra,8(sp)
    80208094:	e022                	sd	s0,0(sp)
    80208096:	0800                	addi	s0,sp,16
    80208098:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    8020809a:	4585                	li	a1,1
    8020809c:	00000097          	auipc	ra,0x0
    802080a0:	e12080e7          	jalr	-494(ra) # 80207eae <lookup_path>
}
    802080a4:	60a2                	ld	ra,8(sp)
    802080a6:	6402                	ld	s0,0(sp)
    802080a8:	0141                	addi	sp,sp,16
    802080aa:	8082                	ret

00000000802080ac <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    802080ac:	1141                	addi	sp,sp,-16
    802080ae:	e422                	sd	s0,8(sp)
    802080b0:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    802080b2:	00fc37b7          	lui	a5,0xfc3
    802080b6:	07ba                	slli	a5,a5,0xe
    802080b8:	4705                	li	a4,1
    802080ba:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    802080bc:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    802080be:	6422                	ld	s0,8(sp)
    802080c0:	0141                	addi	sp,sp,16
    802080c2:	8082                	ret

00000000802080c4 <plicinithart>:

void
plicinithart(void)
{
    802080c4:	1141                	addi	sp,sp,-16
    802080c6:	e406                	sd	ra,8(sp)
    802080c8:	e022                	sd	s0,0(sp)
    802080ca:	0800                	addi	s0,sp,16
  int hart = cpuid();
    802080cc:	ffffa097          	auipc	ra,0xffffa
    802080d0:	ad6080e7          	jalr	-1322(ra) # 80201ba2 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    802080d4:	0085171b          	slliw	a4,a0,0x8
    802080d8:	01f867b7          	lui	a5,0x1f86
    802080dc:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    802080de:	07b6                	slli	a5,a5,0xd
    802080e0:	97ba                	add	a5,a5,a4
    802080e2:	40200713          	li	a4,1026
    802080e6:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    802080ea:	00d5151b          	slliw	a0,a0,0xd
    802080ee:	03f0c7b7          	lui	a5,0x3f0c
    802080f2:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802080f6:	07b2                	slli	a5,a5,0xc
    802080f8:	97aa                	add	a5,a5,a0
    802080fa:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    802080fe:	60a2                	ld	ra,8(sp)
    80208100:	6402                	ld	s0,0(sp)
    80208102:	0141                	addi	sp,sp,16
    80208104:	8082                	ret

0000000080208106 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80208106:	1141                	addi	sp,sp,-16
    80208108:	e406                	sd	ra,8(sp)
    8020810a:	e022                	sd	s0,0(sp)
    8020810c:	0800                	addi	s0,sp,16
  int hart = cpuid();
    8020810e:	ffffa097          	auipc	ra,0xffffa
    80208112:	a94080e7          	jalr	-1388(ra) # 80201ba2 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80208116:	00d5151b          	slliw	a0,a0,0xd
    8020811a:	03f0c7b7          	lui	a5,0x3f0c
    8020811e:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80208122:	07b2                	slli	a5,a5,0xc
    80208124:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80208126:	43c8                	lw	a0,4(a5)
    80208128:	60a2                	ld	ra,8(sp)
    8020812a:	6402                	ld	s0,0(sp)
    8020812c:	0141                	addi	sp,sp,16
    8020812e:	8082                	ret

0000000080208130 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80208130:	1101                	addi	sp,sp,-32
    80208132:	ec06                	sd	ra,24(sp)
    80208134:	e822                	sd	s0,16(sp)
    80208136:	e426                	sd	s1,8(sp)
    80208138:	1000                	addi	s0,sp,32
    8020813a:	84aa                	mv	s1,a0
  int hart = cpuid();
    8020813c:	ffffa097          	auipc	ra,0xffffa
    80208140:	a66080e7          	jalr	-1434(ra) # 80201ba2 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80208144:	00d5151b          	slliw	a0,a0,0xd
    80208148:	03f0c7b7          	lui	a5,0x3f0c
    8020814c:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80208150:	07b2                	slli	a5,a5,0xc
    80208152:	97aa                	add	a5,a5,a0
    80208154:	c3c4                	sw	s1,4(a5)
  #endif
}
    80208156:	60e2                	ld	ra,24(sp)
    80208158:	6442                	ld	s0,16(sp)
    8020815a:	64a2                	ld	s1,8(sp)
    8020815c:	6105                	addi	sp,sp,32
    8020815e:	8082                	ret

0000000080208160 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80208160:	715d                	addi	sp,sp,-80
    80208162:	e486                	sd	ra,72(sp)
    80208164:	e0a2                	sd	s0,64(sp)
    80208166:	fc26                	sd	s1,56(sp)
    80208168:	f84a                	sd	s2,48(sp)
    8020816a:	f44e                	sd	s3,40(sp)
    8020816c:	f052                	sd	s4,32(sp)
    8020816e:	ec56                	sd	s5,24(sp)
    80208170:	e85a                	sd	s6,16(sp)
    80208172:	0880                	addi	s0,sp,80
    80208174:	8a2a                	mv	s4,a0
    80208176:	84ae                	mv	s1,a1
    80208178:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    8020817a:	00030517          	auipc	a0,0x30
    8020817e:	50650513          	addi	a0,a0,1286 # 80238680 <cons>
    80208182:	ffff8097          	auipc	ra,0xffff8
    80208186:	544080e7          	jalr	1348(ra) # 802006c6 <acquire>
  for(i = 0; i < n; i++){
    8020818a:	07305063          	blez	s3,802081ea <consolewrite+0x8a>
    8020818e:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80208190:	fbf40b13          	addi	s6,s0,-65
    80208194:	5afd                	li	s5,-1
    80208196:	4685                	li	a3,1
    80208198:	8626                	mv	a2,s1
    8020819a:	85d2                	mv	a1,s4
    8020819c:	855a                	mv	a0,s6
    8020819e:	ffffa097          	auipc	ra,0xffffa
    802081a2:	5ca080e7          	jalr	1482(ra) # 80202768 <either_copyin>
    802081a6:	01550f63          	beq	a0,s5,802081c4 <consolewrite+0x64>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    802081aa:	fbf44503          	lbu	a0,-65(s0)
    802081ae:	4581                	li	a1,0
    802081b0:	4601                	li	a2,0
    802081b2:	4681                	li	a3,0
    802081b4:	4885                	li	a7,1
    802081b6:	00000073          	ecall
  for(i = 0; i < n; i++){
    802081ba:	2905                	addiw	s2,s2,1
    802081bc:	0485                	addi	s1,s1,1
    802081be:	fd299ce3          	bne	s3,s2,80208196 <consolewrite+0x36>
    802081c2:	894e                	mv	s2,s3
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    802081c4:	00030517          	auipc	a0,0x30
    802081c8:	4bc50513          	addi	a0,a0,1212 # 80238680 <cons>
    802081cc:	ffff8097          	auipc	ra,0xffff8
    802081d0:	54e080e7          	jalr	1358(ra) # 8020071a <release>

  return i;
}
    802081d4:	854a                	mv	a0,s2
    802081d6:	60a6                	ld	ra,72(sp)
    802081d8:	6406                	ld	s0,64(sp)
    802081da:	74e2                	ld	s1,56(sp)
    802081dc:	7942                	ld	s2,48(sp)
    802081de:	79a2                	ld	s3,40(sp)
    802081e0:	7a02                	ld	s4,32(sp)
    802081e2:	6ae2                	ld	s5,24(sp)
    802081e4:	6b42                	ld	s6,16(sp)
    802081e6:	6161                	addi	sp,sp,80
    802081e8:	8082                	ret
  for(i = 0; i < n; i++){
    802081ea:	4901                	li	s2,0
    802081ec:	bfe1                	j	802081c4 <consolewrite+0x64>

00000000802081ee <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    802081ee:	7119                	addi	sp,sp,-128
    802081f0:	fc86                	sd	ra,120(sp)
    802081f2:	f8a2                	sd	s0,112(sp)
    802081f4:	f4a6                	sd	s1,104(sp)
    802081f6:	f0ca                	sd	s2,96(sp)
    802081f8:	ecce                	sd	s3,88(sp)
    802081fa:	e8d2                	sd	s4,80(sp)
    802081fc:	e4d6                	sd	s5,72(sp)
    802081fe:	e0da                	sd	s6,64(sp)
    80208200:	fc5e                	sd	s7,56(sp)
    80208202:	f862                	sd	s8,48(sp)
    80208204:	f466                	sd	s9,40(sp)
    80208206:	f06a                	sd	s10,32(sp)
    80208208:	ec6e                	sd	s11,24(sp)
    8020820a:	0100                	addi	s0,sp,128
    8020820c:	8aaa                	mv	s5,a0
    8020820e:	8a2e                	mv	s4,a1
    80208210:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80208212:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80208216:	00030517          	auipc	a0,0x30
    8020821a:	46a50513          	addi	a0,a0,1130 # 80238680 <cons>
    8020821e:	ffff8097          	auipc	ra,0xffff8
    80208222:	4a8080e7          	jalr	1192(ra) # 802006c6 <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80208226:	00030497          	auipc	s1,0x30
    8020822a:	45a48493          	addi	s1,s1,1114 # 80238680 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    8020822e:	00030917          	auipc	s2,0x30
    80208232:	4ea90913          	addi	s2,s2,1258 # 80238718 <cons+0x98>
    }

    c = cons.buf[cons.r++ % INPUT_BUF];

    if(c == C('D')){  // end-of-file
    80208236:	4c11                	li	s8,4
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80208238:	f8f40d13          	addi	s10,s0,-113
    8020823c:	5cfd                	li	s9,-1
      break;

    dst++;
    --n;

    if(c == '\n'){
    8020823e:	4da9                	li	s11,10
  while(n > 0){
    80208240:	07305763          	blez	s3,802082ae <consoleread+0xc0>
    while(cons.r == cons.w){
    80208244:	0984a783          	lw	a5,152(s1)
    80208248:	09c4a703          	lw	a4,156(s1)
    8020824c:	02f71463          	bne	a4,a5,80208274 <consoleread+0x86>
      if(myproc()->killed){
    80208250:	ffffa097          	auipc	ra,0xffffa
    80208254:	97e080e7          	jalr	-1666(ra) # 80201bce <myproc>
    80208258:	591c                	lw	a5,48(a0)
    8020825a:	e7ad                	bnez	a5,802082c4 <consoleread+0xd6>
      sleep(&cons.r, &cons.lock);
    8020825c:	85a6                	mv	a1,s1
    8020825e:	854a                	mv	a0,s2
    80208260:	ffffa097          	auipc	ra,0xffffa
    80208264:	27c080e7          	jalr	636(ra) # 802024dc <sleep>
    while(cons.r == cons.w){
    80208268:	0984a783          	lw	a5,152(s1)
    8020826c:	09c4a703          	lw	a4,156(s1)
    80208270:	fef700e3          	beq	a4,a5,80208250 <consoleread+0x62>
    c = cons.buf[cons.r++ % INPUT_BUF];
    80208274:	0017871b          	addiw	a4,a5,1
    80208278:	08e4ac23          	sw	a4,152(s1)
    8020827c:	07f7f713          	andi	a4,a5,127
    80208280:	9726                	add	a4,a4,s1
    80208282:	01874703          	lbu	a4,24(a4)
    80208286:	00070b9b          	sext.w	s7,a4
    if(c == C('D')){  // end-of-file
    8020828a:	078b8563          	beq	s7,s8,802082f4 <consoleread+0x106>
    cbuf = c;
    8020828e:	f8e407a3          	sb	a4,-113(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80208292:	4685                	li	a3,1
    80208294:	866a                	mv	a2,s10
    80208296:	85d2                	mv	a1,s4
    80208298:	8556                	mv	a0,s5
    8020829a:	ffffa097          	auipc	ra,0xffffa
    8020829e:	498080e7          	jalr	1176(ra) # 80202732 <either_copyout>
    802082a2:	01950663          	beq	a0,s9,802082ae <consoleread+0xc0>
    dst++;
    802082a6:	0a05                	addi	s4,s4,1
    --n;
    802082a8:	39fd                	addiw	s3,s3,-1
    if(c == '\n'){
    802082aa:	f9bb9be3          	bne	s7,s11,80208240 <consoleread+0x52>
      // a whole line has arrived, return to
      // the user-level read().
      break;
    }
  }
  release(&cons.lock);
    802082ae:	00030517          	auipc	a0,0x30
    802082b2:	3d250513          	addi	a0,a0,978 # 80238680 <cons>
    802082b6:	ffff8097          	auipc	ra,0xffff8
    802082ba:	464080e7          	jalr	1124(ra) # 8020071a <release>

  return target - n;
    802082be:	413b053b          	subw	a0,s6,s3
    802082c2:	a811                	j	802082d6 <consoleread+0xe8>
        release(&cons.lock);
    802082c4:	00030517          	auipc	a0,0x30
    802082c8:	3bc50513          	addi	a0,a0,956 # 80238680 <cons>
    802082cc:	ffff8097          	auipc	ra,0xffff8
    802082d0:	44e080e7          	jalr	1102(ra) # 8020071a <release>
        return -1;
    802082d4:	557d                	li	a0,-1
}
    802082d6:	70e6                	ld	ra,120(sp)
    802082d8:	7446                	ld	s0,112(sp)
    802082da:	74a6                	ld	s1,104(sp)
    802082dc:	7906                	ld	s2,96(sp)
    802082de:	69e6                	ld	s3,88(sp)
    802082e0:	6a46                	ld	s4,80(sp)
    802082e2:	6aa6                	ld	s5,72(sp)
    802082e4:	6b06                	ld	s6,64(sp)
    802082e6:	7be2                	ld	s7,56(sp)
    802082e8:	7c42                	ld	s8,48(sp)
    802082ea:	7ca2                	ld	s9,40(sp)
    802082ec:	7d02                	ld	s10,32(sp)
    802082ee:	6de2                	ld	s11,24(sp)
    802082f0:	6109                	addi	sp,sp,128
    802082f2:	8082                	ret
      if(n < target){
    802082f4:	0009871b          	sext.w	a4,s3
    802082f8:	fb677be3          	bgeu	a4,s6,802082ae <consoleread+0xc0>
        cons.r--;
    802082fc:	00030717          	auipc	a4,0x30
    80208300:	40f72e23          	sw	a5,1052(a4) # 80238718 <cons+0x98>
    80208304:	b76d                	j	802082ae <consoleread+0xc0>

0000000080208306 <consputc>:
void consputc(int c) {
    80208306:	1141                	addi	sp,sp,-16
    80208308:	e422                	sd	s0,8(sp)
    8020830a:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    8020830c:	10000793          	li	a5,256
    80208310:	00f50b63          	beq	a0,a5,80208326 <consputc+0x20>
    80208314:	4581                	li	a1,0
    80208316:	4601                	li	a2,0
    80208318:	4681                	li	a3,0
    8020831a:	4885                	li	a7,1
    8020831c:	00000073          	ecall
}
    80208320:	6422                	ld	s0,8(sp)
    80208322:	0141                	addi	sp,sp,16
    80208324:	8082                	ret
    80208326:	4521                	li	a0,8
    80208328:	4581                	li	a1,0
    8020832a:	4601                	li	a2,0
    8020832c:	4681                	li	a3,0
    8020832e:	4885                	li	a7,1
    80208330:	00000073          	ecall
    80208334:	02000513          	li	a0,32
    80208338:	00000073          	ecall
    8020833c:	4521                	li	a0,8
    8020833e:	00000073          	ecall
}
    80208342:	bff9                	j	80208320 <consputc+0x1a>

0000000080208344 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80208344:	1101                	addi	sp,sp,-32
    80208346:	ec06                	sd	ra,24(sp)
    80208348:	e822                	sd	s0,16(sp)
    8020834a:	e426                	sd	s1,8(sp)
    8020834c:	e04a                	sd	s2,0(sp)
    8020834e:	1000                	addi	s0,sp,32
    80208350:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80208352:	00030517          	auipc	a0,0x30
    80208356:	32e50513          	addi	a0,a0,814 # 80238680 <cons>
    8020835a:	ffff8097          	auipc	ra,0xffff8
    8020835e:	36c080e7          	jalr	876(ra) # 802006c6 <acquire>

  switch(c){
    80208362:	47d5                	li	a5,21
    80208364:	0af48663          	beq	s1,a5,80208410 <consoleintr+0xcc>
    80208368:	0297ca63          	blt	a5,s1,8020839c <consoleintr+0x58>
    8020836c:	47a1                	li	a5,8
    8020836e:	0ef48763          	beq	s1,a5,8020845c <consoleintr+0x118>
    80208372:	47c1                	li	a5,16
    80208374:	10f49a63          	bne	s1,a5,80208488 <consoleintr+0x144>
  case C('P'):  // Print process list.
    procdump();
    80208378:	ffffa097          	auipc	ra,0xffffa
    8020837c:	424080e7          	jalr	1060(ra) # 8020279c <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80208380:	00030517          	auipc	a0,0x30
    80208384:	30050513          	addi	a0,a0,768 # 80238680 <cons>
    80208388:	ffff8097          	auipc	ra,0xffff8
    8020838c:	392080e7          	jalr	914(ra) # 8020071a <release>
}
    80208390:	60e2                	ld	ra,24(sp)
    80208392:	6442                	ld	s0,16(sp)
    80208394:	64a2                	ld	s1,8(sp)
    80208396:	6902                	ld	s2,0(sp)
    80208398:	6105                	addi	sp,sp,32
    8020839a:	8082                	ret
  switch(c){
    8020839c:	07f00793          	li	a5,127
    802083a0:	0af48e63          	beq	s1,a5,8020845c <consoleintr+0x118>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802083a4:	00030717          	auipc	a4,0x30
    802083a8:	2dc70713          	addi	a4,a4,732 # 80238680 <cons>
    802083ac:	0a072783          	lw	a5,160(a4)
    802083b0:	09872703          	lw	a4,152(a4)
    802083b4:	9f99                	subw	a5,a5,a4
    802083b6:	07f00713          	li	a4,127
    802083ba:	fcf763e3          	bltu	a4,a5,80208380 <consoleintr+0x3c>
      c = (c == '\r') ? '\n' : c;
    802083be:	47b5                	li	a5,13
    802083c0:	0cf48763          	beq	s1,a5,8020848e <consoleintr+0x14a>
      consputc(c);
    802083c4:	8526                	mv	a0,s1
    802083c6:	00000097          	auipc	ra,0x0
    802083ca:	f40080e7          	jalr	-192(ra) # 80208306 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802083ce:	00030797          	auipc	a5,0x30
    802083d2:	2b278793          	addi	a5,a5,690 # 80238680 <cons>
    802083d6:	0a07a703          	lw	a4,160(a5)
    802083da:	0017069b          	addiw	a3,a4,1
    802083de:	0006861b          	sext.w	a2,a3
    802083e2:	0ad7a023          	sw	a3,160(a5)
    802083e6:	07f77713          	andi	a4,a4,127
    802083ea:	97ba                	add	a5,a5,a4
    802083ec:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    802083f0:	47a9                	li	a5,10
    802083f2:	0cf48563          	beq	s1,a5,802084bc <consoleintr+0x178>
    802083f6:	4791                	li	a5,4
    802083f8:	0cf48263          	beq	s1,a5,802084bc <consoleintr+0x178>
    802083fc:	00030797          	auipc	a5,0x30
    80208400:	31c7a783          	lw	a5,796(a5) # 80238718 <cons+0x98>
    80208404:	0807879b          	addiw	a5,a5,128
    80208408:	f6f61ce3          	bne	a2,a5,80208380 <consoleintr+0x3c>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    8020840c:	863e                	mv	a2,a5
    8020840e:	a07d                	j	802084bc <consoleintr+0x178>
    while(cons.e != cons.w &&
    80208410:	00030717          	auipc	a4,0x30
    80208414:	27070713          	addi	a4,a4,624 # 80238680 <cons>
    80208418:	0a072783          	lw	a5,160(a4)
    8020841c:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208420:	00030497          	auipc	s1,0x30
    80208424:	26048493          	addi	s1,s1,608 # 80238680 <cons>
    while(cons.e != cons.w &&
    80208428:	4929                	li	s2,10
    8020842a:	f4f70be3          	beq	a4,a5,80208380 <consoleintr+0x3c>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020842e:	37fd                	addiw	a5,a5,-1
    80208430:	07f7f713          	andi	a4,a5,127
    80208434:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80208436:	01874703          	lbu	a4,24(a4)
    8020843a:	f52703e3          	beq	a4,s2,80208380 <consoleintr+0x3c>
      cons.e--;
    8020843e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80208442:	10000513          	li	a0,256
    80208446:	00000097          	auipc	ra,0x0
    8020844a:	ec0080e7          	jalr	-320(ra) # 80208306 <consputc>
    while(cons.e != cons.w &&
    8020844e:	0a04a783          	lw	a5,160(s1)
    80208452:	09c4a703          	lw	a4,156(s1)
    80208456:	fcf71ce3          	bne	a4,a5,8020842e <consoleintr+0xea>
    8020845a:	b71d                	j	80208380 <consoleintr+0x3c>
    if(cons.e != cons.w){
    8020845c:	00030717          	auipc	a4,0x30
    80208460:	22470713          	addi	a4,a4,548 # 80238680 <cons>
    80208464:	0a072783          	lw	a5,160(a4)
    80208468:	09c72703          	lw	a4,156(a4)
    8020846c:	f0f70ae3          	beq	a4,a5,80208380 <consoleintr+0x3c>
      cons.e--;
    80208470:	37fd                	addiw	a5,a5,-1
    80208472:	00030717          	auipc	a4,0x30
    80208476:	2af72723          	sw	a5,686(a4) # 80238720 <cons+0xa0>
      consputc(BACKSPACE);
    8020847a:	10000513          	li	a0,256
    8020847e:	00000097          	auipc	ra,0x0
    80208482:	e88080e7          	jalr	-376(ra) # 80208306 <consputc>
    80208486:	bded                	j	80208380 <consoleintr+0x3c>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208488:	ee048ce3          	beqz	s1,80208380 <consoleintr+0x3c>
    8020848c:	bf21                	j	802083a4 <consoleintr+0x60>
      consputc(c);
    8020848e:	4529                	li	a0,10
    80208490:	00000097          	auipc	ra,0x0
    80208494:	e76080e7          	jalr	-394(ra) # 80208306 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208498:	00030797          	auipc	a5,0x30
    8020849c:	1e878793          	addi	a5,a5,488 # 80238680 <cons>
    802084a0:	0a07a703          	lw	a4,160(a5)
    802084a4:	0017069b          	addiw	a3,a4,1
    802084a8:	0006861b          	sext.w	a2,a3
    802084ac:	0ad7a023          	sw	a3,160(a5)
    802084b0:	07f77713          	andi	a4,a4,127
    802084b4:	97ba                	add	a5,a5,a4
    802084b6:	4729                	li	a4,10
    802084b8:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802084bc:	00030797          	auipc	a5,0x30
    802084c0:	26c7a023          	sw	a2,608(a5) # 8023871c <cons+0x9c>
        wakeup(&cons.r);
    802084c4:	00030517          	auipc	a0,0x30
    802084c8:	25450513          	addi	a0,a0,596 # 80238718 <cons+0x98>
    802084cc:	ffffa097          	auipc	ra,0xffffa
    802084d0:	18c080e7          	jalr	396(ra) # 80202658 <wakeup>
    802084d4:	b575                	j	80208380 <consoleintr+0x3c>

00000000802084d6 <consoleinit>:

void
consoleinit(void)
{
    802084d6:	1101                	addi	sp,sp,-32
    802084d8:	ec06                	sd	ra,24(sp)
    802084da:	e822                	sd	s0,16(sp)
    802084dc:	e426                	sd	s1,8(sp)
    802084de:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    802084e0:	00030497          	auipc	s1,0x30
    802084e4:	1a048493          	addi	s1,s1,416 # 80238680 <cons>
    802084e8:	00003597          	auipc	a1,0x3
    802084ec:	9a858593          	addi	a1,a1,-1624 # 8020ae90 <digits+0xb10>
    802084f0:	8526                	mv	a0,s1
    802084f2:	ffff8097          	auipc	ra,0xffff8
    802084f6:	190080e7          	jalr	400(ra) # 80200682 <initlock>

  cons.e = cons.w = cons.r = 0;
    802084fa:	0804ac23          	sw	zero,152(s1)
    802084fe:	0804ae23          	sw	zero,156(s1)
    80208502:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208506:	00006797          	auipc	a5,0x6
    8020850a:	8c27b783          	ld	a5,-1854(a5) # 8020ddc8 <_GLOBAL_OFFSET_TABLE_+0x60>
    8020850e:	00000717          	auipc	a4,0x0
    80208512:	ce070713          	addi	a4,a4,-800 # 802081ee <consoleread>
    80208516:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80208518:	00000717          	auipc	a4,0x0
    8020851c:	c4870713          	addi	a4,a4,-952 # 80208160 <consolewrite>
    80208520:	ef98                	sd	a4,24(a5)
}
    80208522:	60e2                	ld	ra,24(sp)
    80208524:	6442                	ld	s0,16(sp)
    80208526:	64a2                	ld	s1,8(sp)
    80208528:	6105                	addi	sp,sp,32
    8020852a:	8082                	ret

000000008020852c <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    8020852c:	1141                	addi	sp,sp,-16
    8020852e:	e406                	sd	ra,8(sp)
    80208530:	e022                	sd	s0,0(sp)
    80208532:	0800                	addi	s0,sp,16
  if(i >= NUM)
    80208534:	479d                	li	a5,7
    80208536:	04a7cb63          	blt	a5,a0,8020858c <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    8020853a:	00031717          	auipc	a4,0x31
    8020853e:	ac670713          	addi	a4,a4,-1338 # 80239000 <disk>
    80208542:	972a                	add	a4,a4,a0
    80208544:	6789                	lui	a5,0x2
    80208546:	97ba                	add	a5,a5,a4
    80208548:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    8020854c:	eba1                	bnez	a5,8020859c <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    8020854e:	00451713          	slli	a4,a0,0x4
    80208552:	00033797          	auipc	a5,0x33
    80208556:	aae7b783          	ld	a5,-1362(a5) # 8023b000 <disk+0x2000>
    8020855a:	97ba                	add	a5,a5,a4
    8020855c:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    80208560:	00031717          	auipc	a4,0x31
    80208564:	aa070713          	addi	a4,a4,-1376 # 80239000 <disk>
    80208568:	972a                	add	a4,a4,a0
    8020856a:	6789                	lui	a5,0x2
    8020856c:	97ba                	add	a5,a5,a4
    8020856e:	4705                	li	a4,1
    80208570:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    80208574:	00033517          	auipc	a0,0x33
    80208578:	aa450513          	addi	a0,a0,-1372 # 8023b018 <disk+0x2018>
    8020857c:	ffffa097          	auipc	ra,0xffffa
    80208580:	0dc080e7          	jalr	220(ra) # 80202658 <wakeup>
}
    80208584:	60a2                	ld	ra,8(sp)
    80208586:	6402                	ld	s0,0(sp)
    80208588:	0141                	addi	sp,sp,16
    8020858a:	8082                	ret
    panic("virtio_disk_intr 1");
    8020858c:	00003517          	auipc	a0,0x3
    80208590:	90c50513          	addi	a0,a0,-1780 # 8020ae98 <digits+0xb18>
    80208594:	ffff8097          	auipc	ra,0xffff8
    80208598:	bb0080e7          	jalr	-1104(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    8020859c:	00003517          	auipc	a0,0x3
    802085a0:	91450513          	addi	a0,a0,-1772 # 8020aeb0 <digits+0xb30>
    802085a4:	ffff8097          	auipc	ra,0xffff8
    802085a8:	ba0080e7          	jalr	-1120(ra) # 80200144 <panic>

00000000802085ac <virtio_disk_init>:
{
    802085ac:	1141                	addi	sp,sp,-16
    802085ae:	e406                	sd	ra,8(sp)
    802085b0:	e022                	sd	s0,0(sp)
    802085b2:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802085b4:	00003597          	auipc	a1,0x3
    802085b8:	91458593          	addi	a1,a1,-1772 # 8020aec8 <digits+0xb48>
    802085bc:	00033517          	auipc	a0,0x33
    802085c0:	aec50513          	addi	a0,a0,-1300 # 8023b0a8 <disk+0x20a8>
    802085c4:	ffff8097          	auipc	ra,0xffff8
    802085c8:	0be080e7          	jalr	190(ra) # 80200682 <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802085cc:	03f107b7          	lui	a5,0x3f10
    802085d0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802085d2:	07b2                	slli	a5,a5,0xc
    802085d4:	4398                	lw	a4,0(a5)
    802085d6:	2701                	sext.w	a4,a4
    802085d8:	747277b7          	lui	a5,0x74727
    802085dc:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    802085e0:	12f71163          	bne	a4,a5,80208702 <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802085e4:	00003797          	auipc	a5,0x3
    802085e8:	96c7b783          	ld	a5,-1684(a5) # 8020af50 <digits+0xbd0>
    802085ec:	439c                	lw	a5,0(a5)
    802085ee:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802085f0:	4705                	li	a4,1
    802085f2:	10e79863          	bne	a5,a4,80208702 <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    802085f6:	00003797          	auipc	a5,0x3
    802085fa:	9627b783          	ld	a5,-1694(a5) # 8020af58 <digits+0xbd8>
    802085fe:	439c                	lw	a5,0(a5)
    80208600:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208602:	4709                	li	a4,2
    80208604:	0ee79f63          	bne	a5,a4,80208702 <virtio_disk_init+0x156>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80208608:	00003797          	auipc	a5,0x3
    8020860c:	9587b783          	ld	a5,-1704(a5) # 8020af60 <digits+0xbe0>
    80208610:	4398                	lw	a4,0(a5)
    80208612:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208614:	554d47b7          	lui	a5,0x554d4
    80208618:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020861c:	0ef71363          	bne	a4,a5,80208702 <virtio_disk_init+0x156>
  *R(VIRTIO_MMIO_STATUS) = status;
    80208620:	00003797          	auipc	a5,0x3
    80208624:	9487b783          	ld	a5,-1720(a5) # 8020af68 <digits+0xbe8>
    80208628:	4705                	li	a4,1
    8020862a:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020862c:	470d                	li	a4,3
    8020862e:	c398                	sw	a4,0(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80208630:	00003717          	auipc	a4,0x3
    80208634:	94073703          	ld	a4,-1728(a4) # 8020af70 <digits+0xbf0>
    80208638:	4318                	lw	a4,0(a4)
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    8020863a:	c7ffe6b7          	lui	a3,0xc7ffe
    8020863e:	75f68693          	addi	a3,a3,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc275f>
    80208642:	8f75                	and	a4,a4,a3
    80208644:	00003697          	auipc	a3,0x3
    80208648:	9346b683          	ld	a3,-1740(a3) # 8020af78 <digits+0xbf8>
    8020864c:	c298                	sw	a4,0(a3)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020864e:	472d                	li	a4,11
    80208650:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208652:	473d                	li	a4,15
    80208654:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80208656:	00003797          	auipc	a5,0x3
    8020865a:	92a7b783          	ld	a5,-1750(a5) # 8020af80 <digits+0xc00>
    8020865e:	6705                	lui	a4,0x1
    80208660:	c398                	sw	a4,0(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80208662:	00003797          	auipc	a5,0x3
    80208666:	9267b783          	ld	a5,-1754(a5) # 8020af88 <digits+0xc08>
    8020866a:	0007a023          	sw	zero,0(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    8020866e:	00003797          	auipc	a5,0x3
    80208672:	9227b783          	ld	a5,-1758(a5) # 8020af90 <digits+0xc10>
    80208676:	439c                	lw	a5,0(a5)
    80208678:	2781                	sext.w	a5,a5
  if(max == 0)
    8020867a:	cfc1                	beqz	a5,80208712 <virtio_disk_init+0x166>
  if(max < NUM)
    8020867c:	471d                	li	a4,7
    8020867e:	0af77263          	bgeu	a4,a5,80208722 <virtio_disk_init+0x176>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80208682:	00003797          	auipc	a5,0x3
    80208686:	9167b783          	ld	a5,-1770(a5) # 8020af98 <digits+0xc18>
    8020868a:	4721                	li	a4,8
    8020868c:	c398                	sw	a4,0(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    8020868e:	6609                	lui	a2,0x2
    80208690:	4581                	li	a1,0
    80208692:	00031517          	auipc	a0,0x31
    80208696:	96e50513          	addi	a0,a0,-1682 # 80239000 <disk>
    8020869a:	ffff8097          	auipc	ra,0xffff8
    8020869e:	0c8080e7          	jalr	200(ra) # 80200762 <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802086a2:	00031717          	auipc	a4,0x31
    802086a6:	95e70713          	addi	a4,a4,-1698 # 80239000 <disk>
    802086aa:	00c75793          	srli	a5,a4,0xc
    802086ae:	2781                	sext.w	a5,a5
    802086b0:	00003697          	auipc	a3,0x3
    802086b4:	8f06b683          	ld	a3,-1808(a3) # 8020afa0 <digits+0xc20>
    802086b8:	c29c                	sw	a5,0(a3)
  disk.desc = (struct VRingDesc *) disk.pages;
    802086ba:	00033797          	auipc	a5,0x33
    802086be:	94678793          	addi	a5,a5,-1722 # 8023b000 <disk+0x2000>
    802086c2:	e398                	sd	a4,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    802086c4:	00031717          	auipc	a4,0x31
    802086c8:	9bc70713          	addi	a4,a4,-1604 # 80239080 <disk+0x80>
    802086cc:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    802086ce:	00032717          	auipc	a4,0x32
    802086d2:	93270713          	addi	a4,a4,-1742 # 8023a000 <disk+0x1000>
    802086d6:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    802086d8:	4705                	li	a4,1
    802086da:	00e78c23          	sb	a4,24(a5)
    802086de:	00e78ca3          	sb	a4,25(a5)
    802086e2:	00e78d23          	sb	a4,26(a5)
    802086e6:	00e78da3          	sb	a4,27(a5)
    802086ea:	00e78e23          	sb	a4,28(a5)
    802086ee:	00e78ea3          	sb	a4,29(a5)
    802086f2:	00e78f23          	sb	a4,30(a5)
    802086f6:	00e78fa3          	sb	a4,31(a5)
}
    802086fa:	60a2                	ld	ra,8(sp)
    802086fc:	6402                	ld	s0,0(sp)
    802086fe:	0141                	addi	sp,sp,16
    80208700:	8082                	ret
    panic("could not find virtio disk");
    80208702:	00002517          	auipc	a0,0x2
    80208706:	7d650513          	addi	a0,a0,2006 # 8020aed8 <digits+0xb58>
    8020870a:	ffff8097          	auipc	ra,0xffff8
    8020870e:	a3a080e7          	jalr	-1478(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80208712:	00002517          	auipc	a0,0x2
    80208716:	7e650513          	addi	a0,a0,2022 # 8020aef8 <digits+0xb78>
    8020871a:	ffff8097          	auipc	ra,0xffff8
    8020871e:	a2a080e7          	jalr	-1494(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80208722:	00002517          	auipc	a0,0x2
    80208726:	7f650513          	addi	a0,a0,2038 # 8020af18 <digits+0xb98>
    8020872a:	ffff8097          	auipc	ra,0xffff8
    8020872e:	a1a080e7          	jalr	-1510(ra) # 80200144 <panic>

0000000080208732 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80208732:	7175                	addi	sp,sp,-144
    80208734:	e506                	sd	ra,136(sp)
    80208736:	e122                	sd	s0,128(sp)
    80208738:	fca6                	sd	s1,120(sp)
    8020873a:	f8ca                	sd	s2,112(sp)
    8020873c:	f4ce                	sd	s3,104(sp)
    8020873e:	f0d2                	sd	s4,96(sp)
    80208740:	ecd6                	sd	s5,88(sp)
    80208742:	e8da                	sd	s6,80(sp)
    80208744:	e4de                	sd	s7,72(sp)
    80208746:	e0e2                	sd	s8,64(sp)
    80208748:	fc66                	sd	s9,56(sp)
    8020874a:	f86a                	sd	s10,48(sp)
    8020874c:	f46e                	sd	s11,40(sp)
    8020874e:	0900                	addi	s0,sp,144
    80208750:	8aaa                	mv	s5,a0
    80208752:	8cae                	mv	s9,a1
  uint64 sector = b->sectorno;
    80208754:	00c56d03          	lwu	s10,12(a0)

  acquire(&disk.vdisk_lock);
    80208758:	00033517          	auipc	a0,0x33
    8020875c:	95050513          	addi	a0,a0,-1712 # 8023b0a8 <disk+0x20a8>
    80208760:	ffff8097          	auipc	ra,0xffff8
    80208764:	f66080e7          	jalr	-154(ra) # 802006c6 <acquire>
  for(int i = 0; i < 3; i++){
    80208768:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    8020876a:	44a1                	li	s1,8
      disk.free[i] = 0;
    8020876c:	00031c17          	auipc	s8,0x31
    80208770:	894c0c13          	addi	s8,s8,-1900 # 80239000 <disk>
    80208774:	6b89                	lui	s7,0x2
  for(int i = 0; i < 3; i++){
    80208776:	4b0d                	li	s6,3
    80208778:	a0ad                	j	802087e2 <virtio_disk_rw+0xb0>
      disk.free[i] = 0;
    8020877a:	00fc0733          	add	a4,s8,a5
    8020877e:	975e                	add	a4,a4,s7
    80208780:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80208784:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80208786:	0207c563          	bltz	a5,802087b0 <virtio_disk_rw+0x7e>
  for(int i = 0; i < 3; i++){
    8020878a:	2905                	addiw	s2,s2,1
    8020878c:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    8020878e:	19690e63          	beq	s2,s6,8020892a <virtio_disk_rw+0x1f8>
    idx[i] = alloc_desc();
    80208792:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80208794:	00033717          	auipc	a4,0x33
    80208798:	88470713          	addi	a4,a4,-1916 # 8023b018 <disk+0x2018>
    8020879c:	87ce                	mv	a5,s3
    if(disk.free[i]){
    8020879e:	00074683          	lbu	a3,0(a4)
    802087a2:	fee1                	bnez	a3,8020877a <virtio_disk_rw+0x48>
  for(int i = 0; i < NUM; i++){
    802087a4:	2785                	addiw	a5,a5,1
    802087a6:	0705                	addi	a4,a4,1
    802087a8:	fe979be3          	bne	a5,s1,8020879e <virtio_disk_rw+0x6c>
    idx[i] = alloc_desc();
    802087ac:	57fd                	li	a5,-1
    802087ae:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802087b0:	01205d63          	blez	s2,802087ca <virtio_disk_rw+0x98>
    802087b4:	8dce                	mv	s11,s3
        free_desc(idx[j]);
    802087b6:	000a2503          	lw	a0,0(s4)
    802087ba:	00000097          	auipc	ra,0x0
    802087be:	d72080e7          	jalr	-654(ra) # 8020852c <free_desc>
      for(int j = 0; j < i; j++)
    802087c2:	2d85                	addiw	s11,s11,1
    802087c4:	0a11                	addi	s4,s4,4
    802087c6:	ff2d98e3          	bne	s11,s2,802087b6 <virtio_disk_rw+0x84>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802087ca:	00033597          	auipc	a1,0x33
    802087ce:	8de58593          	addi	a1,a1,-1826 # 8023b0a8 <disk+0x20a8>
    802087d2:	00033517          	auipc	a0,0x33
    802087d6:	84650513          	addi	a0,a0,-1978 # 8023b018 <disk+0x2018>
    802087da:	ffffa097          	auipc	ra,0xffffa
    802087de:	d02080e7          	jalr	-766(ra) # 802024dc <sleep>
  for(int i = 0; i < 3; i++){
    802087e2:	f8040a13          	addi	s4,s0,-128
{
    802087e6:	8652                	mv	a2,s4
  for(int i = 0; i < 3; i++){
    802087e8:	894e                	mv	s2,s3
    802087ea:	b765                	j	80208792 <virtio_disk_rw+0x60>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    802087ec:	00033717          	auipc	a4,0x33
    802087f0:	81473703          	ld	a4,-2028(a4) # 8023b000 <disk+0x2000>
    802087f4:	973e                	add	a4,a4,a5
    802087f6:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    802087fa:	00031517          	auipc	a0,0x31
    802087fe:	80650513          	addi	a0,a0,-2042 # 80239000 <disk>
    80208802:	00032717          	auipc	a4,0x32
    80208806:	7fe70713          	addi	a4,a4,2046 # 8023b000 <disk+0x2000>
    8020880a:	6314                	ld	a3,0(a4)
    8020880c:	96be                	add	a3,a3,a5
    8020880e:	00c6d603          	lhu	a2,12(a3)
    80208812:	00166613          	ori	a2,a2,1
    80208816:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020881a:	f8842683          	lw	a3,-120(s0)
    8020881e:	6310                	ld	a2,0(a4)
    80208820:	97b2                	add	a5,a5,a2
    80208822:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    80208826:	20048613          	addi	a2,s1,512
    8020882a:	0612                	slli	a2,a2,0x4
    8020882c:	962a                	add	a2,a2,a0
    8020882e:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80208832:	00469793          	slli	a5,a3,0x4
    80208836:	630c                	ld	a1,0(a4)
    80208838:	95be                	add	a1,a1,a5
    8020883a:	6689                	lui	a3,0x2
    8020883c:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80208840:	96ca                	add	a3,a3,s2
    80208842:	96aa                	add	a3,a3,a0
    80208844:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    80208846:	6314                	ld	a3,0(a4)
    80208848:	96be                	add	a3,a3,a5
    8020884a:	4585                	li	a1,1
    8020884c:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    8020884e:	6314                	ld	a3,0(a4)
    80208850:	96be                	add	a3,a3,a5
    80208852:	4509                	li	a0,2
    80208854:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    80208858:	6314                	ld	a3,0(a4)
    8020885a:	97b6                	add	a5,a5,a3
    8020885c:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80208860:	00baa223          	sw	a1,4(s5)
  disk.info[idx[0]].b = b;
    80208864:	03563423          	sd	s5,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    80208868:	6714                	ld	a3,8(a4)
    8020886a:	0026d783          	lhu	a5,2(a3)
    8020886e:	8b9d                	andi	a5,a5,7
    80208870:	0789                	addi	a5,a5,2
    80208872:	0786                	slli	a5,a5,0x1
    80208874:	96be                	add	a3,a3,a5
    80208876:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    8020887a:	0ff0000f          	fence
  disk.avail[1] = disk.avail[1] + 1;
    8020887e:	6718                	ld	a4,8(a4)
    80208880:	00275783          	lhu	a5,2(a4)
    80208884:	2785                	addiw	a5,a5,1
    80208886:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    8020888a:	00002797          	auipc	a5,0x2
    8020888e:	71e7b783          	ld	a5,1822(a5) # 8020afa8 <digits+0xc28>
    80208892:	0007a023          	sw	zero,0(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80208896:	004aa783          	lw	a5,4(s5)
    8020889a:	02b79163          	bne	a5,a1,802088bc <virtio_disk_rw+0x18a>
    sleep(b, &disk.vdisk_lock);
    8020889e:	00033917          	auipc	s2,0x33
    802088a2:	80a90913          	addi	s2,s2,-2038 # 8023b0a8 <disk+0x20a8>
  while(b->disk == 1) {
    802088a6:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802088a8:	85ca                	mv	a1,s2
    802088aa:	8556                	mv	a0,s5
    802088ac:	ffffa097          	auipc	ra,0xffffa
    802088b0:	c30080e7          	jalr	-976(ra) # 802024dc <sleep>
  while(b->disk == 1) {
    802088b4:	004aa783          	lw	a5,4(s5)
    802088b8:	fe9788e3          	beq	a5,s1,802088a8 <virtio_disk_rw+0x176>
  }

  disk.info[idx[0]].b = 0;
    802088bc:	f8042483          	lw	s1,-128(s0)
    802088c0:	20048713          	addi	a4,s1,512
    802088c4:	0712                	slli	a4,a4,0x4
    802088c6:	00030797          	auipc	a5,0x30
    802088ca:	73a78793          	addi	a5,a5,1850 # 80239000 <disk>
    802088ce:	97ba                	add	a5,a5,a4
    802088d0:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802088d4:	00032917          	auipc	s2,0x32
    802088d8:	72c90913          	addi	s2,s2,1836 # 8023b000 <disk+0x2000>
    802088dc:	a019                	j	802088e2 <virtio_disk_rw+0x1b0>
      i = disk.desc[i].next;
    802088de:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802088e2:	8526                	mv	a0,s1
    802088e4:	00000097          	auipc	ra,0x0
    802088e8:	c48080e7          	jalr	-952(ra) # 8020852c <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802088ec:	0492                	slli	s1,s1,0x4
    802088ee:	00093783          	ld	a5,0(s2)
    802088f2:	97a6                	add	a5,a5,s1
    802088f4:	00c7d703          	lhu	a4,12(a5)
    802088f8:	8b05                	andi	a4,a4,1
    802088fa:	f375                	bnez	a4,802088de <virtio_disk_rw+0x1ac>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    802088fc:	00032517          	auipc	a0,0x32
    80208900:	7ac50513          	addi	a0,a0,1964 # 8023b0a8 <disk+0x20a8>
    80208904:	ffff8097          	auipc	ra,0xffff8
    80208908:	e16080e7          	jalr	-490(ra) # 8020071a <release>
}
    8020890c:	60aa                	ld	ra,136(sp)
    8020890e:	640a                	ld	s0,128(sp)
    80208910:	74e6                	ld	s1,120(sp)
    80208912:	7946                	ld	s2,112(sp)
    80208914:	79a6                	ld	s3,104(sp)
    80208916:	7a06                	ld	s4,96(sp)
    80208918:	6ae6                	ld	s5,88(sp)
    8020891a:	6b46                	ld	s6,80(sp)
    8020891c:	6ba6                	ld	s7,72(sp)
    8020891e:	6c06                	ld	s8,64(sp)
    80208920:	7ce2                	ld	s9,56(sp)
    80208922:	7d42                	ld	s10,48(sp)
    80208924:	7da2                	ld	s11,40(sp)
    80208926:	6149                	addi	sp,sp,144
    80208928:	8082                	ret
  if(write)
    8020892a:	019037b3          	snez	a5,s9
    8020892e:	f6f42823          	sw	a5,-144(s0)
  buf0.reserved = 0;
    80208932:	f6042a23          	sw	zero,-140(s0)
  buf0.sector = sector;
    80208936:	f7a43c23          	sd	s10,-136(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    8020893a:	ffff9097          	auipc	ra,0xffff9
    8020893e:	294080e7          	jalr	660(ra) # 80201bce <myproc>
    80208942:	f8042483          	lw	s1,-128(s0)
    80208946:	00449913          	slli	s2,s1,0x4
    8020894a:	00032997          	auipc	s3,0x32
    8020894e:	6b698993          	addi	s3,s3,1718 # 8023b000 <disk+0x2000>
    80208952:	0009ba03          	ld	s4,0(s3)
    80208956:	9a4a                	add	s4,s4,s2
    80208958:	f7040593          	addi	a1,s0,-144
    8020895c:	6d28                	ld	a0,88(a0)
    8020895e:	ffff8097          	auipc	ra,0xffff8
    80208962:	292080e7          	jalr	658(ra) # 80200bf0 <kwalkaddr>
    80208966:	00aa3023          	sd	a0,0(s4)
  disk.desc[idx[0]].len = sizeof(buf0);
    8020896a:	0009b783          	ld	a5,0(s3)
    8020896e:	97ca                	add	a5,a5,s2
    80208970:	4741                	li	a4,16
    80208972:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80208974:	0009b783          	ld	a5,0(s3)
    80208978:	97ca                	add	a5,a5,s2
    8020897a:	4705                	li	a4,1
    8020897c:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80208980:	f8442783          	lw	a5,-124(s0)
    80208984:	0009b703          	ld	a4,0(s3)
    80208988:	974a                	add	a4,a4,s2
    8020898a:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    8020898e:	0792                	slli	a5,a5,0x4
    80208990:	0009b703          	ld	a4,0(s3)
    80208994:	973e                	add	a4,a4,a5
    80208996:	058a8693          	addi	a3,s5,88
    8020899a:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    8020899c:	0009b703          	ld	a4,0(s3)
    802089a0:	973e                	add	a4,a4,a5
    802089a2:	20000693          	li	a3,512
    802089a6:	c714                	sw	a3,8(a4)
  if(write)
    802089a8:	e40c92e3          	bnez	s9,802087ec <virtio_disk_rw+0xba>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    802089ac:	00032717          	auipc	a4,0x32
    802089b0:	65473703          	ld	a4,1620(a4) # 8023b000 <disk+0x2000>
    802089b4:	973e                	add	a4,a4,a5
    802089b6:	4689                	li	a3,2
    802089b8:	00d71623          	sh	a3,12(a4)
    802089bc:	bd3d                	j	802087fa <virtio_disk_rw+0xc8>

00000000802089be <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802089be:	1101                	addi	sp,sp,-32
    802089c0:	ec06                	sd	ra,24(sp)
    802089c2:	e822                	sd	s0,16(sp)
    802089c4:	e426                	sd	s1,8(sp)
    802089c6:	e04a                	sd	s2,0(sp)
    802089c8:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    802089ca:	00032517          	auipc	a0,0x32
    802089ce:	6de50513          	addi	a0,a0,1758 # 8023b0a8 <disk+0x20a8>
    802089d2:	ffff8097          	auipc	ra,0xffff8
    802089d6:	cf4080e7          	jalr	-780(ra) # 802006c6 <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802089da:	00032717          	auipc	a4,0x32
    802089de:	62670713          	addi	a4,a4,1574 # 8023b000 <disk+0x2000>
    802089e2:	02075783          	lhu	a5,32(a4)
    802089e6:	6b18                	ld	a4,16(a4)
    802089e8:	00275683          	lhu	a3,2(a4)
    802089ec:	8ebd                	xor	a3,a3,a5
    802089ee:	8a9d                	andi	a3,a3,7
    802089f0:	cab9                	beqz	a3,80208a46 <virtio_disk_intr+0x88>
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    802089f2:	00030917          	auipc	s2,0x30
    802089f6:	60e90913          	addi	s2,s2,1550 # 80239000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    802089fa:	00032497          	auipc	s1,0x32
    802089fe:	60648493          	addi	s1,s1,1542 # 8023b000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80208a02:	078e                	slli	a5,a5,0x3
    80208a04:	973e                	add	a4,a4,a5
    80208a06:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80208a08:	20078713          	addi	a4,a5,512
    80208a0c:	0712                	slli	a4,a4,0x4
    80208a0e:	974a                	add	a4,a4,s2
    80208a10:	03074703          	lbu	a4,48(a4)
    80208a14:	e335                	bnez	a4,80208a78 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80208a16:	20078793          	addi	a5,a5,512
    80208a1a:	0792                	slli	a5,a5,0x4
    80208a1c:	97ca                	add	a5,a5,s2
    80208a1e:	7798                	ld	a4,40(a5)
    80208a20:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80208a24:	7788                	ld	a0,40(a5)
    80208a26:	ffffa097          	auipc	ra,0xffffa
    80208a2a:	c32080e7          	jalr	-974(ra) # 80202658 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208a2e:	0204d783          	lhu	a5,32(s1)
    80208a32:	2785                	addiw	a5,a5,1
    80208a34:	8b9d                	andi	a5,a5,7
    80208a36:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208a3a:	6898                	ld	a4,16(s1)
    80208a3c:	00275683          	lhu	a3,2(a4)
    80208a40:	8a9d                	andi	a3,a3,7
    80208a42:	fcf690e3          	bne	a3,a5,80208a02 <virtio_disk_intr+0x44>
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80208a46:	00002797          	auipc	a5,0x2
    80208a4a:	56a7b783          	ld	a5,1386(a5) # 8020afb0 <digits+0xc30>
    80208a4e:	439c                	lw	a5,0(a5)
    80208a50:	8b8d                	andi	a5,a5,3
    80208a52:	00002717          	auipc	a4,0x2
    80208a56:	56673703          	ld	a4,1382(a4) # 8020afb8 <digits+0xc38>
    80208a5a:	c31c                	sw	a5,0(a4)

  release(&disk.vdisk_lock);
    80208a5c:	00032517          	auipc	a0,0x32
    80208a60:	64c50513          	addi	a0,a0,1612 # 8023b0a8 <disk+0x20a8>
    80208a64:	ffff8097          	auipc	ra,0xffff8
    80208a68:	cb6080e7          	jalr	-842(ra) # 8020071a <release>
}
    80208a6c:	60e2                	ld	ra,24(sp)
    80208a6e:	6442                	ld	s0,16(sp)
    80208a70:	64a2                	ld	s1,8(sp)
    80208a72:	6902                	ld	s2,0(sp)
    80208a74:	6105                	addi	sp,sp,32
    80208a76:	8082                	ret
      panic("virtio_disk_intr status");
    80208a78:	00002517          	auipc	a0,0x2
    80208a7c:	4c050513          	addi	a0,a0,1216 # 8020af38 <digits+0xbb8>
    80208a80:	ffff7097          	auipc	ra,0xffff7
    80208a84:	6c4080e7          	jalr	1732(ra) # 80200144 <panic>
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
