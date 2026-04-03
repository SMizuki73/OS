
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	e2a13103          	ld	sp,-470(sp) # 8020ee30 <_GLOBAL_OFFSET_TABLE_+0x50>
    8020000e:	9116                	add	sp,sp,t0
    80200010:	1f5000ef          	jal	80200a04 <main>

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
    8020001c:	e84a                	sd	s2,16(sp)
    8020001e:	1800                	addi	s0,sp,48
  char buf[16];
  int i;
  uint x;

  if(sign && (sign = xx < 0))
    80200020:	c219                	beqz	a2,80200026 <printint+0x10>
    80200022:	08054763          	bltz	a0,802000b0 <printint+0x9a>
    x = -xx;
  else
    x = xx;
    80200026:	2501                	sext.w	a0,a0
    80200028:	4881                	li	a7,0

  i = 0;
    8020002a:	fd040913          	addi	s2,s0,-48
    x = xx;
    8020002e:	86ca                	mv	a3,s2
  i = 0;
    80200030:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80200032:	2581                	sext.w	a1,a1
    80200034:	0000a617          	auipc	a2,0xa
    80200038:	d5460613          	addi	a2,a2,-684 # 80209d88 <digits>
    8020003c:	883a                	mv	a6,a4
    8020003e:	2705                	addiw	a4,a4,1
    80200040:	02b577bb          	remuw	a5,a0,a1
    80200044:	1782                	slli	a5,a5,0x20
    80200046:	9381                	srli	a5,a5,0x20
    80200048:	97b2                	add	a5,a5,a2
    8020004a:	0007c783          	lbu	a5,0(a5)
    8020004e:	00f68023          	sb	a5,0(a3)
  } while((x /= base) != 0);
    80200052:	0005079b          	sext.w	a5,a0
    80200056:	02b5553b          	divuw	a0,a0,a1
    8020005a:	0685                	addi	a3,a3,1
    8020005c:	feb7f0e3          	bgeu	a5,a1,8020003c <printint+0x26>

  if(sign)
    80200060:	00088c63          	beqz	a7,80200078 <printint+0x62>
    buf[i++] = '-';
    80200064:	fe070793          	addi	a5,a4,-32
    80200068:	00878733          	add	a4,a5,s0
    8020006c:	02d00793          	li	a5,45
    80200070:	fef70823          	sb	a5,-16(a4)
    80200074:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
    80200078:	02e05763          	blez	a4,802000a6 <printint+0x90>
    8020007c:	ec26                	sd	s1,24(sp)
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
    80200096:	00007097          	auipc	ra,0x7
    8020009a:	0e2080e7          	jalr	226(ra) # 80207178 <consputc>
  while(--i >= 0)
    8020009e:	14fd                	addi	s1,s1,-1
    802000a0:	ff2499e3          	bne	s1,s2,80200092 <printint+0x7c>
    802000a4:	64e2                	ld	s1,24(sp)
}
    802000a6:	70a2                	ld	ra,40(sp)
    802000a8:	7402                	ld	s0,32(sp)
    802000aa:	6942                	ld	s2,16(sp)
    802000ac:	6145                	addi	sp,sp,48
    802000ae:	8082                	ret
    x = -xx;
    802000b0:	40a0053b          	negw	a0,a0
  if(sign && (sign = xx < 0))
    802000b4:	4885                	li	a7,1
    x = -xx;
    802000b6:	bf95                	j	8020002a <printint+0x14>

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
    802000cc:	00007097          	auipc	ra,0x7
    802000d0:	0ac080e7          	jalr	172(ra) # 80207178 <consputc>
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
    802000ee:	1800                	addi	s0,sp,48

static inline uint64
r_fp()
{
  uint64 x;
  asm volatile("mv %0, s0" : "=r" (x) );
    802000f0:	8922                	mv	s2,s0
  uint64 *fp = (uint64 *)r_fp();
    802000f2:	84ca                	mv	s1,s2
  uint64 *bottom = (uint64 *)PGROUNDUP((uint64)fp);
    802000f4:	6785                	lui	a5,0x1
    802000f6:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    802000f8:	993e                	add	s2,s2,a5
    802000fa:	77fd                	lui	a5,0xfffff
    802000fc:	00f97933          	and	s2,s2,a5
  printf("backtrace:\n");
    80200100:	00009517          	auipc	a0,0x9
    80200104:	f0050513          	addi	a0,a0,-256 # 80209000 <etext>
    80200108:	00000097          	auipc	ra,0x0
    8020010c:	086080e7          	jalr	134(ra) # 8020018e <printf>
  while (fp < bottom) {
    80200110:	0324f463          	bgeu	s1,s2,80200138 <backtrace+0x54>
    80200114:	e44e                	sd	s3,8(sp)
    uint64 ra = *(fp - 1);
    printf("%p\n", ra - 4);
    80200116:	00009997          	auipc	s3,0x9
    8020011a:	efa98993          	addi	s3,s3,-262 # 80209010 <etext+0x10>
    8020011e:	ff84b583          	ld	a1,-8(s1)
    80200122:	15f1                	addi	a1,a1,-4
    80200124:	854e                	mv	a0,s3
    80200126:	00000097          	auipc	ra,0x0
    8020012a:	068080e7          	jalr	104(ra) # 8020018e <printf>
    fp = (uint64 *)*(fp - 2);
    8020012e:	ff04b483          	ld	s1,-16(s1)
  while (fp < bottom) {
    80200132:	ff24e6e3          	bltu	s1,s2,8020011e <backtrace+0x3a>
    80200136:	69a2                	ld	s3,8(sp)
  }
}
    80200138:	70a2                	ld	ra,40(sp)
    8020013a:	7402                	ld	s0,32(sp)
    8020013c:	64e2                	ld	s1,24(sp)
    8020013e:	6942                	ld	s2,16(sp)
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
    80200150:	00009517          	auipc	a0,0x9
    80200154:	ec850513          	addi	a0,a0,-312 # 80209018 <etext+0x18>
    80200158:	00000097          	auipc	ra,0x0
    8020015c:	036080e7          	jalr	54(ra) # 8020018e <printf>
  printf(s);
    80200160:	8526                	mv	a0,s1
    80200162:	00000097          	auipc	ra,0x0
    80200166:	02c080e7          	jalr	44(ra) # 8020018e <printf>
  printf("\n");
    8020016a:	00009517          	auipc	a0,0x9
    8020016e:	eb650513          	addi	a0,a0,-330 # 80209020 <etext+0x20>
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
    80200194:	e8d2                	sd	s4,80(sp)
    80200196:	f06a                	sd	s10,32(sp)
    80200198:	0100                	addi	s0,sp,128
    8020019a:	8a2a                	mv	s4,a0
    8020019c:	e40c                	sd	a1,8(s0)
    8020019e:	e810                	sd	a2,16(s0)
    802001a0:	ec14                	sd	a3,24(s0)
    802001a2:	f018                	sd	a4,32(s0)
    802001a4:	f41c                	sd	a5,40(s0)
    802001a6:	03043823          	sd	a6,48(s0)
    802001aa:	03143c23          	sd	a7,56(s0)
  locking = pr.locking;
    802001ae:	00017d17          	auipc	s10,0x17
    802001b2:	e72d2d03          	lw	s10,-398(s10) # 80217020 <pr+0x18>
  if(locking)
    802001b6:	040d1463          	bnez	s10,802001fe <printf+0x70>
  if (fmt == 0)
    802001ba:	040a0b63          	beqz	s4,80200210 <printf+0x82>
  va_start(ap, fmt);
    802001be:	00840793          	addi	a5,s0,8
    802001c2:	f8f43423          	sd	a5,-120(s0)
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    802001c6:	000a4503          	lbu	a0,0(s4)
    802001ca:	18050b63          	beqz	a0,80200360 <printf+0x1d2>
    802001ce:	f4a6                	sd	s1,104(sp)
    802001d0:	f0ca                	sd	s2,96(sp)
    802001d2:	ecce                	sd	s3,88(sp)
    802001d4:	e4d6                	sd	s5,72(sp)
    802001d6:	e0da                	sd	s6,64(sp)
    802001d8:	fc5e                	sd	s7,56(sp)
    802001da:	f862                	sd	s8,48(sp)
    802001dc:	f466                	sd	s9,40(sp)
    802001de:	ec6e                	sd	s11,24(sp)
    802001e0:	4981                	li	s3,0
    if(c != '%'){
    802001e2:	02500b13          	li	s6,37
    switch(c){
    802001e6:	07000b93          	li	s7,112
  consputc('x');
    802001ea:	4cc1                	li	s9,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802001ec:	0000aa97          	auipc	s5,0xa
    802001f0:	b9ca8a93          	addi	s5,s5,-1124 # 80209d88 <digits>
    switch(c){
    802001f4:	07300c13          	li	s8,115
    802001f8:	06400d93          	li	s11,100
    802001fc:	a0b1                	j	80200248 <printf+0xba>
    acquire(&pr.lock);
    802001fe:	00017517          	auipc	a0,0x17
    80200202:	e0a50513          	addi	a0,a0,-502 # 80217008 <pr>
    80200206:	00000097          	auipc	ra,0x0
    8020020a:	4e8080e7          	jalr	1256(ra) # 802006ee <acquire>
    8020020e:	b775                	j	802001ba <printf+0x2c>
    80200210:	f4a6                	sd	s1,104(sp)
    80200212:	f0ca                	sd	s2,96(sp)
    80200214:	ecce                	sd	s3,88(sp)
    80200216:	e4d6                	sd	s5,72(sp)
    80200218:	e0da                	sd	s6,64(sp)
    8020021a:	fc5e                	sd	s7,56(sp)
    8020021c:	f862                	sd	s8,48(sp)
    8020021e:	f466                	sd	s9,40(sp)
    80200220:	ec6e                	sd	s11,24(sp)
    panic("null fmt");
    80200222:	00009517          	auipc	a0,0x9
    80200226:	e0e50513          	addi	a0,a0,-498 # 80209030 <etext+0x30>
    8020022a:	00000097          	auipc	ra,0x0
    8020022e:	f1a080e7          	jalr	-230(ra) # 80200144 <panic>
      consputc(c);
    80200232:	00007097          	auipc	ra,0x7
    80200236:	f46080e7          	jalr	-186(ra) # 80207178 <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    8020023a:	2985                	addiw	s3,s3,1
    8020023c:	013a07b3          	add	a5,s4,s3
    80200240:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdd6000>
    80200244:	10050563          	beqz	a0,8020034e <printf+0x1c0>
    if(c != '%'){
    80200248:	ff6515e3          	bne	a0,s6,80200232 <printf+0xa4>
    c = fmt[++i] & 0xff;
    8020024c:	2985                	addiw	s3,s3,1
    8020024e:	013a07b3          	add	a5,s4,s3
    80200252:	0007c783          	lbu	a5,0(a5)
    80200256:	0007849b          	sext.w	s1,a5
    if(c == 0)
    8020025a:	10078b63          	beqz	a5,80200370 <printf+0x1e2>
    switch(c){
    8020025e:	05778a63          	beq	a5,s7,802002b2 <printf+0x124>
    80200262:	02fbf663          	bgeu	s7,a5,8020028e <printf+0x100>
    80200266:	09878863          	beq	a5,s8,802002f6 <printf+0x168>
    8020026a:	07800713          	li	a4,120
    8020026e:	0ce79563          	bne	a5,a4,80200338 <printf+0x1aa>
      printint(va_arg(ap, int), 16, 1);
    80200272:	f8843783          	ld	a5,-120(s0)
    80200276:	00878713          	addi	a4,a5,8
    8020027a:	f8e43423          	sd	a4,-120(s0)
    8020027e:	4605                	li	a2,1
    80200280:	85e6                	mv	a1,s9
    80200282:	4388                	lw	a0,0(a5)
    80200284:	00000097          	auipc	ra,0x0
    80200288:	d92080e7          	jalr	-622(ra) # 80200016 <printint>
      break;
    8020028c:	b77d                	j	8020023a <printf+0xac>
    switch(c){
    8020028e:	09678f63          	beq	a5,s6,8020032c <printf+0x19e>
    80200292:	0bb79363          	bne	a5,s11,80200338 <printf+0x1aa>
      printint(va_arg(ap, int), 10, 1);
    80200296:	f8843783          	ld	a5,-120(s0)
    8020029a:	00878713          	addi	a4,a5,8
    8020029e:	f8e43423          	sd	a4,-120(s0)
    802002a2:	4605                	li	a2,1
    802002a4:	45a9                	li	a1,10
    802002a6:	4388                	lw	a0,0(a5)
    802002a8:	00000097          	auipc	ra,0x0
    802002ac:	d6e080e7          	jalr	-658(ra) # 80200016 <printint>
      break;
    802002b0:	b769                	j	8020023a <printf+0xac>
      printptr(va_arg(ap, uint64));
    802002b2:	f8843783          	ld	a5,-120(s0)
    802002b6:	00878713          	addi	a4,a5,8
    802002ba:	f8e43423          	sd	a4,-120(s0)
    802002be:	0007b903          	ld	s2,0(a5)
  consputc('0');
    802002c2:	03000513          	li	a0,48
    802002c6:	00007097          	auipc	ra,0x7
    802002ca:	eb2080e7          	jalr	-334(ra) # 80207178 <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00007097          	auipc	ra,0x7
    802002d6:	ea6080e7          	jalr	-346(ra) # 80207178 <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00007097          	auipc	ra,0x7
    802002ea:	e92080e7          	jalr	-366(ra) # 80207178 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    802002ee:	0912                	slli	s2,s2,0x4
    802002f0:	34fd                	addiw	s1,s1,-1
    802002f2:	f4ed                	bnez	s1,802002dc <printf+0x14e>
    802002f4:	b799                	j	8020023a <printf+0xac>
      if((s = va_arg(ap, char*)) == 0)
    802002f6:	f8843783          	ld	a5,-120(s0)
    802002fa:	00878713          	addi	a4,a5,8
    802002fe:	f8e43423          	sd	a4,-120(s0)
    80200302:	6384                	ld	s1,0(a5)
    80200304:	cc89                	beqz	s1,8020031e <printf+0x190>
      for(; *s; s++)
    80200306:	0004c503          	lbu	a0,0(s1)
    8020030a:	d905                	beqz	a0,8020023a <printf+0xac>
        consputc(*s);
    8020030c:	00007097          	auipc	ra,0x7
    80200310:	e6c080e7          	jalr	-404(ra) # 80207178 <consputc>
      for(; *s; s++)
    80200314:	0485                	addi	s1,s1,1
    80200316:	0004c503          	lbu	a0,0(s1)
    8020031a:	f96d                	bnez	a0,8020030c <printf+0x17e>
    8020031c:	bf39                	j	8020023a <printf+0xac>
        s = "(null)";
    8020031e:	00009497          	auipc	s1,0x9
    80200322:	d0a48493          	addi	s1,s1,-758 # 80209028 <etext+0x28>
      for(; *s; s++)
    80200326:	02800513          	li	a0,40
    8020032a:	b7cd                	j	8020030c <printf+0x17e>
      consputc('%');
    8020032c:	855a                	mv	a0,s6
    8020032e:	00007097          	auipc	ra,0x7
    80200332:	e4a080e7          	jalr	-438(ra) # 80207178 <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00007097          	auipc	ra,0x7
    8020033e:	e3e080e7          	jalr	-450(ra) # 80207178 <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00007097          	auipc	ra,0x7
    80200348:	e34080e7          	jalr	-460(ra) # 80207178 <consputc>
      break;
    8020034c:	b5fd                	j	8020023a <printf+0xac>
    8020034e:	74a6                	ld	s1,104(sp)
    80200350:	7906                	ld	s2,96(sp)
    80200352:	69e6                	ld	s3,88(sp)
    80200354:	6aa6                	ld	s5,72(sp)
    80200356:	6b06                	ld	s6,64(sp)
    80200358:	7be2                	ld	s7,56(sp)
    8020035a:	7c42                	ld	s8,48(sp)
    8020035c:	7ca2                	ld	s9,40(sp)
    8020035e:	6de2                	ld	s11,24(sp)
  if(locking)
    80200360:	020d1263          	bnez	s10,80200384 <printf+0x1f6>
}
    80200364:	70e6                	ld	ra,120(sp)
    80200366:	7446                	ld	s0,112(sp)
    80200368:	6a46                	ld	s4,80(sp)
    8020036a:	7d02                	ld	s10,32(sp)
    8020036c:	6129                	addi	sp,sp,192
    8020036e:	8082                	ret
    80200370:	74a6                	ld	s1,104(sp)
    80200372:	7906                	ld	s2,96(sp)
    80200374:	69e6                	ld	s3,88(sp)
    80200376:	6aa6                	ld	s5,72(sp)
    80200378:	6b06                	ld	s6,64(sp)
    8020037a:	7be2                	ld	s7,56(sp)
    8020037c:	7c42                	ld	s8,48(sp)
    8020037e:	7ca2                	ld	s9,40(sp)
    80200380:	6de2                	ld	s11,24(sp)
    80200382:	bff9                	j	80200360 <printf+0x1d2>
    release(&pr.lock);
    80200384:	00017517          	auipc	a0,0x17
    80200388:	c8450513          	addi	a0,a0,-892 # 80217008 <pr>
    8020038c:	00000097          	auipc	ra,0x0
    80200390:	3b6080e7          	jalr	950(ra) # 80200742 <release>
}
    80200394:	bfc1                	j	80200364 <printf+0x1d6>

0000000080200396 <printfinit>:

void
printfinit(void)
{
    80200396:	1141                	addi	sp,sp,-16
    80200398:	e406                	sd	ra,8(sp)
    8020039a:	e022                	sd	s0,0(sp)
    8020039c:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    8020039e:	00009597          	auipc	a1,0x9
    802003a2:	ca258593          	addi	a1,a1,-862 # 80209040 <etext+0x40>
    802003a6:	00017517          	auipc	a0,0x17
    802003aa:	c6250513          	addi	a0,a0,-926 # 80217008 <pr>
    802003ae:	00000097          	auipc	ra,0x0
    802003b2:	2fc080e7          	jalr	764(ra) # 802006aa <initlock>
  pr.locking = 1;   // changed, used to be 1
    802003b6:	4785                	li	a5,1
    802003b8:	00017717          	auipc	a4,0x17
    802003bc:	c6f72423          	sw	a5,-920(a4) # 80217020 <pr+0x18>
}
    802003c0:	60a2                	ld	ra,8(sp)
    802003c2:	6402                	ld	s0,0(sp)
    802003c4:	0141                	addi	sp,sp,16
    802003c6:	8082                	ret

00000000802003c8 <print_logo>:

#ifdef QEMU
void print_logo() {
    802003c8:	1141                	addi	sp,sp,-16
    802003ca:	e406                	sd	ra,8(sp)
    802003cc:	e022                	sd	s0,0(sp)
    802003ce:	0800                	addi	s0,sp,16
    printf("  (`-.            (`-.                            .-')       ('-.    _   .-')\n");
    802003d0:	00009517          	auipc	a0,0x9
    802003d4:	c7850513          	addi	a0,a0,-904 # 80209048 <etext+0x48>
    802003d8:	00000097          	auipc	ra,0x0
    802003dc:	db6080e7          	jalr	-586(ra) # 8020018e <printf>
    printf(" ( OO ).        _(OO  )_                        .(  OO)    _(  OO)  ( '.( OO )_ \n");
    802003e0:	00009517          	auipc	a0,0x9
    802003e4:	cb850513          	addi	a0,a0,-840 # 80209098 <etext+0x98>
    802003e8:	00000097          	auipc	ra,0x0
    802003ec:	da6080e7          	jalr	-602(ra) # 8020018e <printf>
    printf("(_/.  \\_)-. ,--(_/   ,. \\  ,--.                (_)---\\_)  (,------.  ,--.   ,--.) ,--. ,--.  \n");
    802003f0:	00009517          	auipc	a0,0x9
    802003f4:	d0050513          	addi	a0,a0,-768 # 802090f0 <etext+0xf0>
    802003f8:	00000097          	auipc	ra,0x0
    802003fc:	d96080e7          	jalr	-618(ra) # 8020018e <printf>
    printf(" \\  `.'  /  \\   \\   /(__/ /  .'       .-')     '  .-.  '   |  .---'  |   `.'   |  |  | |  |   \n");
    80200400:	00009517          	auipc	a0,0x9
    80200404:	d5050513          	addi	a0,a0,-688 # 80209150 <etext+0x150>
    80200408:	00000097          	auipc	ra,0x0
    8020040c:	d86080e7          	jalr	-634(ra) # 8020018e <printf>
    printf("  \\     /\\   \\   \\ /   / .  / -.    _(  OO)   ,|  | |  |   |  |      |         |  |  | | .-')\n");
    80200410:	00009517          	auipc	a0,0x9
    80200414:	da050513          	addi	a0,a0,-608 # 802091b0 <etext+0x1b0>
    80200418:	00000097          	auipc	ra,0x0
    8020041c:	d76080e7          	jalr	-650(ra) # 8020018e <printf>
    printf("   \\   \\ |    \\   '   /, | .-.  '  (,------. (_|  | |  |  (|  '--.   |  |'.'|  |  |  |_|( OO )\n");
    80200420:	00009517          	auipc	a0,0x9
    80200424:	df050513          	addi	a0,a0,-528 # 80209210 <etext+0x210>
    80200428:	00000097          	auipc	ra,0x0
    8020042c:	d66080e7          	jalr	-666(ra) # 8020018e <printf>
    printf("  .'    \\_)    \\     /__)' \\  |  |  '------'   |  | |  |   |  .--'   |  |   |  |  |  | | `-' /\n");
    80200430:	00009517          	auipc	a0,0x9
    80200434:	e4050513          	addi	a0,a0,-448 # 80209270 <etext+0x270>
    80200438:	00000097          	auipc	ra,0x0
    8020043c:	d56080e7          	jalr	-682(ra) # 8020018e <printf>
    printf(" /  .'.  \\      \\   /    \\  `'  /              '  '-'  '-. |  `---.  |  |   |  | ('  '-'(_.-'\n");
    80200440:	00009517          	auipc	a0,0x9
    80200444:	e9050513          	addi	a0,a0,-368 # 802092d0 <etext+0x2d0>
    80200448:	00000097          	auipc	ra,0x0
    8020044c:	d46080e7          	jalr	-698(ra) # 8020018e <printf>
    printf("'--'   '--'      `-'      `----'                `-----'--' `------'  `--'   `--'   `-----'\n");
    80200450:	00009517          	auipc	a0,0x9
    80200454:	ee050513          	addi	a0,a0,-288 # 80209330 <etext+0x330>
    80200458:	00000097          	auipc	ra,0x0
    8020045c:	d36080e7          	jalr	-714(ra) # 8020018e <printf>
}
    80200460:	60a2                	ld	ra,8(sp)
    80200462:	6402                	ld	s0,0(sp)
    80200464:	0141                	addi	sp,sp,16
    80200466:	8082                	ret

0000000080200468 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
    80200468:	1101                	addi	sp,sp,-32
    8020046a:	ec06                	sd	ra,24(sp)
    8020046c:	e822                	sd	s0,16(sp)
    8020046e:	e426                	sd	s1,8(sp)
    80200470:	e04a                	sd	s2,0(sp)
    80200472:	1000                	addi	s0,sp,32
  struct run *r;
  
  if(((uint64)pa % PGSIZE) != 0 || (char*)pa < kernel_end || (uint64)pa >= PHYSTOP)
    80200474:	03451793          	slli	a5,a0,0x34
    80200478:	e3ad                	bnez	a5,802004da <kfree+0x72>
    8020047a:	84aa                	mv	s1,a0
    8020047c:	0000f797          	auipc	a5,0xf
    80200480:	98c7b783          	ld	a5,-1652(a5) # 8020ee08 <_GLOBAL_OFFSET_TABLE_+0x28>
    80200484:	04f56b63          	bltu	a0,a5,802004da <kfree+0x72>
    80200488:	40300793          	li	a5,1027
    8020048c:	07d6                	slli	a5,a5,0x15
    8020048e:	04f57663          	bgeu	a0,a5,802004da <kfree+0x72>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    80200492:	6605                	lui	a2,0x1
    80200494:	4585                	li	a1,1
    80200496:	00000097          	auipc	ra,0x0
    8020049a:	2f4080e7          	jalr	756(ra) # 8020078a <memset>

  r = (struct run*)pa;

  acquire(&kmem.lock);
    8020049e:	00017917          	auipc	s2,0x17
    802004a2:	b8a90913          	addi	s2,s2,-1142 # 80217028 <kmem>
    802004a6:	854a                	mv	a0,s2
    802004a8:	00000097          	auipc	ra,0x0
    802004ac:	246080e7          	jalr	582(ra) # 802006ee <acquire>
  r->next = kmem.freelist;
    802004b0:	01893783          	ld	a5,24(s2)
    802004b4:	e09c                	sd	a5,0(s1)
  kmem.freelist = r;
    802004b6:	00993c23          	sd	s1,24(s2)
  kmem.npage++;
    802004ba:	02093783          	ld	a5,32(s2)
    802004be:	0785                	addi	a5,a5,1
    802004c0:	02f93023          	sd	a5,32(s2)
  release(&kmem.lock);
    802004c4:	854a                	mv	a0,s2
    802004c6:	00000097          	auipc	ra,0x0
    802004ca:	27c080e7          	jalr	636(ra) # 80200742 <release>
}
    802004ce:	60e2                	ld	ra,24(sp)
    802004d0:	6442                	ld	s0,16(sp)
    802004d2:	64a2                	ld	s1,8(sp)
    802004d4:	6902                	ld	s2,0(sp)
    802004d6:	6105                	addi	sp,sp,32
    802004d8:	8082                	ret
    panic("kfree");
    802004da:	00009517          	auipc	a0,0x9
    802004de:	eb650513          	addi	a0,a0,-330 # 80209390 <etext+0x390>
    802004e2:	00000097          	auipc	ra,0x0
    802004e6:	c62080e7          	jalr	-926(ra) # 80200144 <panic>

00000000802004ea <freerange>:
{
    802004ea:	7179                	addi	sp,sp,-48
    802004ec:	f406                	sd	ra,40(sp)
    802004ee:	f022                	sd	s0,32(sp)
    802004f0:	ec26                	sd	s1,24(sp)
    802004f2:	1800                	addi	s0,sp,48
  p = (char*)PGROUNDUP((uint64)pa_start);
    802004f4:	6785                	lui	a5,0x1
    802004f6:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x801ff001>
    802004fa:	00e504b3          	add	s1,a0,a4
    802004fe:	777d                	lui	a4,0xfffff
    80200500:	8cf9                	and	s1,s1,a4
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    80200502:	94be                	add	s1,s1,a5
    80200504:	0295e463          	bltu	a1,s1,8020052c <freerange+0x42>
    80200508:	e84a                	sd	s2,16(sp)
    8020050a:	e44e                	sd	s3,8(sp)
    8020050c:	e052                	sd	s4,0(sp)
    8020050e:	892e                	mv	s2,a1
    kfree(p);
    80200510:	7a7d                	lui	s4,0xfffff
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    80200512:	6985                	lui	s3,0x1
    kfree(p);
    80200514:	01448533          	add	a0,s1,s4
    80200518:	00000097          	auipc	ra,0x0
    8020051c:	f50080e7          	jalr	-176(ra) # 80200468 <kfree>
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    80200520:	94ce                	add	s1,s1,s3
    80200522:	fe9979e3          	bgeu	s2,s1,80200514 <freerange+0x2a>
    80200526:	6942                	ld	s2,16(sp)
    80200528:	69a2                	ld	s3,8(sp)
    8020052a:	6a02                	ld	s4,0(sp)
}
    8020052c:	70a2                	ld	ra,40(sp)
    8020052e:	7402                	ld	s0,32(sp)
    80200530:	64e2                	ld	s1,24(sp)
    80200532:	6145                	addi	sp,sp,48
    80200534:	8082                	ret

0000000080200536 <kinit>:
{
    80200536:	1101                	addi	sp,sp,-32
    80200538:	ec06                	sd	ra,24(sp)
    8020053a:	e822                	sd	s0,16(sp)
    8020053c:	e426                	sd	s1,8(sp)
    8020053e:	1000                	addi	s0,sp,32
  initlock(&kmem.lock, "kmem");
    80200540:	00017497          	auipc	s1,0x17
    80200544:	ae848493          	addi	s1,s1,-1304 # 80217028 <kmem>
    80200548:	00009597          	auipc	a1,0x9
    8020054c:	e5058593          	addi	a1,a1,-432 # 80209398 <etext+0x398>
    80200550:	8526                	mv	a0,s1
    80200552:	00000097          	auipc	ra,0x0
    80200556:	158080e7          	jalr	344(ra) # 802006aa <initlock>
  kmem.freelist = 0;
    8020055a:	0004bc23          	sd	zero,24(s1)
  kmem.npage = 0;
    8020055e:	0204b023          	sd	zero,32(s1)
  freerange(kernel_end, (void*)PHYSTOP);
    80200562:	40300593          	li	a1,1027
    80200566:	05d6                	slli	a1,a1,0x15
    80200568:	0000f517          	auipc	a0,0xf
    8020056c:	8a053503          	ld	a0,-1888(a0) # 8020ee08 <_GLOBAL_OFFSET_TABLE_+0x28>
    80200570:	00000097          	auipc	ra,0x0
    80200574:	f7a080e7          	jalr	-134(ra) # 802004ea <freerange>
}
    80200578:	60e2                	ld	ra,24(sp)
    8020057a:	6442                	ld	s0,16(sp)
    8020057c:	64a2                	ld	s1,8(sp)
    8020057e:	6105                	addi	sp,sp,32
    80200580:	8082                	ret

0000000080200582 <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
    80200582:	1101                	addi	sp,sp,-32
    80200584:	ec06                	sd	ra,24(sp)
    80200586:	e822                	sd	s0,16(sp)
    80200588:	e426                	sd	s1,8(sp)
    8020058a:	1000                	addi	s0,sp,32
  struct run *r;

  acquire(&kmem.lock);
    8020058c:	00017497          	auipc	s1,0x17
    80200590:	a9c48493          	addi	s1,s1,-1380 # 80217028 <kmem>
    80200594:	8526                	mv	a0,s1
    80200596:	00000097          	auipc	ra,0x0
    8020059a:	158080e7          	jalr	344(ra) # 802006ee <acquire>
  r = kmem.freelist;
    8020059e:	6c84                	ld	s1,24(s1)
  if(r) {
    802005a0:	c89d                	beqz	s1,802005d6 <kalloc+0x54>
    kmem.freelist = r->next;
    802005a2:	609c                	ld	a5,0(s1)
    802005a4:	00017517          	auipc	a0,0x17
    802005a8:	a8450513          	addi	a0,a0,-1404 # 80217028 <kmem>
    802005ac:	ed1c                	sd	a5,24(a0)
    kmem.npage--;
    802005ae:	711c                	ld	a5,32(a0)
    802005b0:	17fd                	addi	a5,a5,-1
    802005b2:	f11c                	sd	a5,32(a0)
  }
  release(&kmem.lock);
    802005b4:	00000097          	auipc	ra,0x0
    802005b8:	18e080e7          	jalr	398(ra) # 80200742 <release>

  if(r)
    memset((char*)r, 5, PGSIZE); // fill with junk
    802005bc:	6605                	lui	a2,0x1
    802005be:	4595                	li	a1,5
    802005c0:	8526                	mv	a0,s1
    802005c2:	00000097          	auipc	ra,0x0
    802005c6:	1c8080e7          	jalr	456(ra) # 8020078a <memset>
  return (void*)r;
}
    802005ca:	8526                	mv	a0,s1
    802005cc:	60e2                	ld	ra,24(sp)
    802005ce:	6442                	ld	s0,16(sp)
    802005d0:	64a2                	ld	s1,8(sp)
    802005d2:	6105                	addi	sp,sp,32
    802005d4:	8082                	ret
  release(&kmem.lock);
    802005d6:	00017517          	auipc	a0,0x17
    802005da:	a5250513          	addi	a0,a0,-1454 # 80217028 <kmem>
    802005de:	00000097          	auipc	ra,0x0
    802005e2:	164080e7          	jalr	356(ra) # 80200742 <release>
  if(r)
    802005e6:	b7d5                	j	802005ca <kalloc+0x48>

00000000802005e8 <freemem_amount>:

uint64
freemem_amount(void)
{
    802005e8:	1141                	addi	sp,sp,-16
    802005ea:	e422                	sd	s0,8(sp)
    802005ec:	0800                	addi	s0,sp,16
  return kmem.npage << PGSHIFT;
}
    802005ee:	00017517          	auipc	a0,0x17
    802005f2:	a5a53503          	ld	a0,-1446(a0) # 80217048 <kmem+0x20>
    802005f6:	0532                	slli	a0,a0,0xc
    802005f8:	6422                	ld	s0,8(sp)
    802005fa:	0141                	addi	sp,sp,16
    802005fc:	8082                	ret

00000000802005fe <push_off>:
// it takes two pop_off()s to undo two push_off()s.  Also, if interrupts
// are initially off, then push_off, pop_off leaves them off.

void
push_off(void)
{
    802005fe:	1101                	addi	sp,sp,-32
    80200600:	ec06                	sd	ra,24(sp)
    80200602:	e822                	sd	s0,16(sp)
    80200604:	e426                	sd	s1,8(sp)
    80200606:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80200608:	100024f3          	csrr	s1,sstatus
    8020060c:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80200610:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80200612:	10079073          	csrw	sstatus,a5
  int old = intr_get();

  intr_off();
  //printf("\e[32mpush_off()\e[0m: cpuid(): %d\n", cpuid());
  if(mycpu()->noff == 0)
    80200616:	00001097          	auipc	ra,0x1
    8020061a:	45c080e7          	jalr	1116(ra) # 80201a72 <mycpu>
    8020061e:	5d3c                	lw	a5,120(a0)
    80200620:	cf89                	beqz	a5,8020063a <push_off+0x3c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80200622:	00001097          	auipc	ra,0x1
    80200626:	450080e7          	jalr	1104(ra) # 80201a72 <mycpu>
    8020062a:	5d3c                	lw	a5,120(a0)
    8020062c:	2785                	addiw	a5,a5,1
    8020062e:	dd3c                	sw	a5,120(a0)
}
    80200630:	60e2                	ld	ra,24(sp)
    80200632:	6442                	ld	s0,16(sp)
    80200634:	64a2                	ld	s1,8(sp)
    80200636:	6105                	addi	sp,sp,32
    80200638:	8082                	ret
    mycpu()->intena = old;
    8020063a:	00001097          	auipc	ra,0x1
    8020063e:	438080e7          	jalr	1080(ra) # 80201a72 <mycpu>
  return (x & SSTATUS_SIE) != 0;
    80200642:	8085                	srli	s1,s1,0x1
    80200644:	8885                	andi	s1,s1,1
    80200646:	dd64                	sw	s1,124(a0)
    80200648:	bfe9                	j	80200622 <push_off+0x24>

000000008020064a <pop_off>:

void
pop_off(void)
{
    8020064a:	1141                	addi	sp,sp,-16
    8020064c:	e406                	sd	ra,8(sp)
    8020064e:	e022                	sd	s0,0(sp)
    80200650:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    80200652:	00001097          	auipc	ra,0x1
    80200656:	420080e7          	jalr	1056(ra) # 80201a72 <mycpu>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020065a:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    8020065e:	8b89                	andi	a5,a5,2

  //printf("\e[31mpop_off()\e[0m: cpuid(): %d\n", cpuid());
  if(intr_get())
    80200660:	e78d                	bnez	a5,8020068a <pop_off+0x40>
    panic("pop_off - interruptible");
  if(c->noff < 1) {
    80200662:	5d3c                	lw	a5,120(a0)
    80200664:	02f05b63          	blez	a5,8020069a <pop_off+0x50>
    //printf("c->noff = %d\n", c->noff);
    panic("pop_off");
  }
  //printf("c->noff: %d\n", c->noff);
  //printf("c: %x\n", c);
  c->noff -= 1;
    80200668:	37fd                	addiw	a5,a5,-1
    8020066a:	0007871b          	sext.w	a4,a5
    8020066e:	dd3c                	sw	a5,120(a0)
  if(c->noff == 0 && c->intena)
    80200670:	eb09                	bnez	a4,80200682 <pop_off+0x38>
    80200672:	5d7c                	lw	a5,124(a0)
    80200674:	c799                	beqz	a5,80200682 <pop_off+0x38>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80200676:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020067a:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020067e:	10079073          	csrw	sstatus,a5
    intr_on();
}
    80200682:	60a2                	ld	ra,8(sp)
    80200684:	6402                	ld	s0,0(sp)
    80200686:	0141                	addi	sp,sp,16
    80200688:	8082                	ret
    panic("pop_off - interruptible");
    8020068a:	00009517          	auipc	a0,0x9
    8020068e:	d1650513          	addi	a0,a0,-746 # 802093a0 <etext+0x3a0>
    80200692:	00000097          	auipc	ra,0x0
    80200696:	ab2080e7          	jalr	-1358(ra) # 80200144 <panic>
    panic("pop_off");
    8020069a:	00009517          	auipc	a0,0x9
    8020069e:	d1e50513          	addi	a0,a0,-738 # 802093b8 <etext+0x3b8>
    802006a2:	00000097          	auipc	ra,0x0
    802006a6:	aa2080e7          	jalr	-1374(ra) # 80200144 <panic>

00000000802006aa <initlock>:
#include "include/intr.h"
#include "include/printf.h"

void
initlock(struct spinlock *lk, char *name)
{
    802006aa:	1141                	addi	sp,sp,-16
    802006ac:	e422                	sd	s0,8(sp)
    802006ae:	0800                	addi	s0,sp,16
  lk->name = name;
    802006b0:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    802006b2:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    802006b6:	00053823          	sd	zero,16(a0)
}
    802006ba:	6422                	ld	s0,8(sp)
    802006bc:	0141                	addi	sp,sp,16
    802006be:	8082                	ret

00000000802006c0 <holding>:
// Interrupts must be off.
int
holding(struct spinlock *lk)
{
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    802006c0:	411c                	lw	a5,0(a0)
    802006c2:	e399                	bnez	a5,802006c8 <holding+0x8>
    802006c4:	4501                	li	a0,0
  return r;
}
    802006c6:	8082                	ret
{
    802006c8:	1101                	addi	sp,sp,-32
    802006ca:	ec06                	sd	ra,24(sp)
    802006cc:	e822                	sd	s0,16(sp)
    802006ce:	e426                	sd	s1,8(sp)
    802006d0:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    802006d2:	6904                	ld	s1,16(a0)
    802006d4:	00001097          	auipc	ra,0x1
    802006d8:	39e080e7          	jalr	926(ra) # 80201a72 <mycpu>
    802006dc:	40a48533          	sub	a0,s1,a0
    802006e0:	00153513          	seqz	a0,a0
}
    802006e4:	60e2                	ld	ra,24(sp)
    802006e6:	6442                	ld	s0,16(sp)
    802006e8:	64a2                	ld	s1,8(sp)
    802006ea:	6105                	addi	sp,sp,32
    802006ec:	8082                	ret

00000000802006ee <acquire>:
{
    802006ee:	1101                	addi	sp,sp,-32
    802006f0:	ec06                	sd	ra,24(sp)
    802006f2:	e822                	sd	s0,16(sp)
    802006f4:	e426                	sd	s1,8(sp)
    802006f6:	1000                	addi	s0,sp,32
    802006f8:	84aa                	mv	s1,a0
  push_off(); // disable interrupts to avoid deadlock.
    802006fa:	00000097          	auipc	ra,0x0
    802006fe:	f04080e7          	jalr	-252(ra) # 802005fe <push_off>
  if(holding(lk))
    80200702:	8526                	mv	a0,s1
    80200704:	00000097          	auipc	ra,0x0
    80200708:	fbc080e7          	jalr	-68(ra) # 802006c0 <holding>
  while(__sync_lock_test_and_set(&lk->locked, 1) != 0)
    8020070c:	4705                	li	a4,1
  if(holding(lk))
    8020070e:	e115                	bnez	a0,80200732 <acquire+0x44>
  while(__sync_lock_test_and_set(&lk->locked, 1) != 0)
    80200710:	87ba                	mv	a5,a4
    80200712:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80200716:	2781                	sext.w	a5,a5
    80200718:	ffe5                	bnez	a5,80200710 <acquire+0x22>
  __sync_synchronize();
    8020071a:	0330000f          	fence	rw,rw
  lk->cpu = mycpu();
    8020071e:	00001097          	auipc	ra,0x1
    80200722:	354080e7          	jalr	852(ra) # 80201a72 <mycpu>
    80200726:	e888                	sd	a0,16(s1)
}
    80200728:	60e2                	ld	ra,24(sp)
    8020072a:	6442                	ld	s0,16(sp)
    8020072c:	64a2                	ld	s1,8(sp)
    8020072e:	6105                	addi	sp,sp,32
    80200730:	8082                	ret
    panic("acquire");
    80200732:	00009517          	auipc	a0,0x9
    80200736:	c8e50513          	addi	a0,a0,-882 # 802093c0 <etext+0x3c0>
    8020073a:	00000097          	auipc	ra,0x0
    8020073e:	a0a080e7          	jalr	-1526(ra) # 80200144 <panic>

0000000080200742 <release>:
{
    80200742:	1101                	addi	sp,sp,-32
    80200744:	ec06                	sd	ra,24(sp)
    80200746:	e822                	sd	s0,16(sp)
    80200748:	e426                	sd	s1,8(sp)
    8020074a:	1000                	addi	s0,sp,32
    8020074c:	84aa                	mv	s1,a0
  if(!holding(lk))
    8020074e:	00000097          	auipc	ra,0x0
    80200752:	f72080e7          	jalr	-142(ra) # 802006c0 <holding>
    80200756:	c115                	beqz	a0,8020077a <release+0x38>
  lk->cpu = 0;
    80200758:	0004b823          	sd	zero,16(s1)
  __sync_synchronize();
    8020075c:	0330000f          	fence	rw,rw
  __sync_lock_release(&lk->locked);
    80200760:	0310000f          	fence	rw,w
    80200764:	0004a023          	sw	zero,0(s1)
  pop_off();
    80200768:	00000097          	auipc	ra,0x0
    8020076c:	ee2080e7          	jalr	-286(ra) # 8020064a <pop_off>
}
    80200770:	60e2                	ld	ra,24(sp)
    80200772:	6442                	ld	s0,16(sp)
    80200774:	64a2                	ld	s1,8(sp)
    80200776:	6105                	addi	sp,sp,32
    80200778:	8082                	ret
    panic("release");
    8020077a:	00009517          	auipc	a0,0x9
    8020077e:	c4e50513          	addi	a0,a0,-946 # 802093c8 <etext+0x3c8>
    80200782:	00000097          	auipc	ra,0x0
    80200786:	9c2080e7          	jalr	-1598(ra) # 80200144 <panic>

000000008020078a <memset>:
#include "include/types.h"

void*
memset(void *dst, int c, uint n)
{
    8020078a:	1141                	addi	sp,sp,-16
    8020078c:	e422                	sd	s0,8(sp)
    8020078e:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    80200790:	ca19                	beqz	a2,802007a6 <memset+0x1c>
    80200792:	87aa                	mv	a5,a0
    80200794:	1602                	slli	a2,a2,0x20
    80200796:	9201                	srli	a2,a2,0x20
    80200798:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    8020079c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    802007a0:	0785                	addi	a5,a5,1
    802007a2:	fee79de3          	bne	a5,a4,8020079c <memset+0x12>
  }
  return dst;
}
    802007a6:	6422                	ld	s0,8(sp)
    802007a8:	0141                	addi	sp,sp,16
    802007aa:	8082                	ret

00000000802007ac <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    802007ac:	1141                	addi	sp,sp,-16
    802007ae:	e422                	sd	s0,8(sp)
    802007b0:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
    802007b2:	ca05                	beqz	a2,802007e2 <memcmp+0x36>
    802007b4:	fff6069b          	addiw	a3,a2,-1 # fff <_entry-0x801ff001>
    802007b8:	1682                	slli	a3,a3,0x20
    802007ba:	9281                	srli	a3,a3,0x20
    802007bc:	0685                	addi	a3,a3,1
    802007be:	96aa                	add	a3,a3,a0
    if(*s1 != *s2)
    802007c0:	00054783          	lbu	a5,0(a0)
    802007c4:	0005c703          	lbu	a4,0(a1)
    802007c8:	00e79863          	bne	a5,a4,802007d8 <memcmp+0x2c>
      return *s1 - *s2;
    s1++, s2++;
    802007cc:	0505                	addi	a0,a0,1
    802007ce:	0585                	addi	a1,a1,1
  while(n-- > 0){
    802007d0:	fed518e3          	bne	a0,a3,802007c0 <memcmp+0x14>
  }

  return 0;
    802007d4:	4501                	li	a0,0
    802007d6:	a019                	j	802007dc <memcmp+0x30>
      return *s1 - *s2;
    802007d8:	40e7853b          	subw	a0,a5,a4
}
    802007dc:	6422                	ld	s0,8(sp)
    802007de:	0141                	addi	sp,sp,16
    802007e0:	8082                	ret
  return 0;
    802007e2:	4501                	li	a0,0
    802007e4:	bfe5                	j	802007dc <memcmp+0x30>

00000000802007e6 <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
    802007e6:	1141                	addi	sp,sp,-16
    802007e8:	e422                	sd	s0,8(sp)
    802007ea:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  s = src;
  d = dst;
  if(s < d && s + n > d){
    802007ec:	02a5e563          	bltu	a1,a0,80200816 <memmove+0x30>
    s += n;
    d += n;
    while(n-- > 0)
      *--d = *--s;
  } else
    while(n-- > 0)
    802007f0:	fff6069b          	addiw	a3,a2,-1
    802007f4:	ce11                	beqz	a2,80200810 <memmove+0x2a>
    802007f6:	1682                	slli	a3,a3,0x20
    802007f8:	9281                	srli	a3,a3,0x20
    802007fa:	0685                	addi	a3,a3,1
    802007fc:	96ae                	add	a3,a3,a1
    802007fe:	87aa                	mv	a5,a0
      *d++ = *s++;
    80200800:	0585                	addi	a1,a1,1
    80200802:	0785                	addi	a5,a5,1
    80200804:	fff5c703          	lbu	a4,-1(a1)
    80200808:	fee78fa3          	sb	a4,-1(a5)
    while(n-- > 0)
    8020080c:	feb69ae3          	bne	a3,a1,80200800 <memmove+0x1a>

  return dst;
}
    80200810:	6422                	ld	s0,8(sp)
    80200812:	0141                	addi	sp,sp,16
    80200814:	8082                	ret
  if(s < d && s + n > d){
    80200816:	02061713          	slli	a4,a2,0x20
    8020081a:	9301                	srli	a4,a4,0x20
    8020081c:	00e587b3          	add	a5,a1,a4
    80200820:	fcf578e3          	bgeu	a0,a5,802007f0 <memmove+0xa>
    d += n;
    80200824:	972a                	add	a4,a4,a0
    while(n-- > 0)
    80200826:	fff6069b          	addiw	a3,a2,-1
    8020082a:	d27d                	beqz	a2,80200810 <memmove+0x2a>
    8020082c:	02069613          	slli	a2,a3,0x20
    80200830:	9201                	srli	a2,a2,0x20
    80200832:	fff64613          	not	a2,a2
    80200836:	963e                	add	a2,a2,a5
      *--d = *--s;
    80200838:	17fd                	addi	a5,a5,-1
    8020083a:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdd5fff>
    8020083c:	0007c683          	lbu	a3,0(a5)
    80200840:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
    80200844:	fec79ae3          	bne	a5,a2,80200838 <memmove+0x52>
    80200848:	b7e1                	j	80200810 <memmove+0x2a>

000000008020084a <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
    8020084a:	1141                	addi	sp,sp,-16
    8020084c:	e406                	sd	ra,8(sp)
    8020084e:	e022                	sd	s0,0(sp)
    80200850:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    80200852:	00000097          	auipc	ra,0x0
    80200856:	f94080e7          	jalr	-108(ra) # 802007e6 <memmove>
}
    8020085a:	60a2                	ld	ra,8(sp)
    8020085c:	6402                	ld	s0,0(sp)
    8020085e:	0141                	addi	sp,sp,16
    80200860:	8082                	ret

0000000080200862 <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    80200862:	1141                	addi	sp,sp,-16
    80200864:	e422                	sd	s0,8(sp)
    80200866:	0800                	addi	s0,sp,16
  while(n > 0 && *p && *p == *q)
    80200868:	ce11                	beqz	a2,80200884 <strncmp+0x22>
    8020086a:	00054783          	lbu	a5,0(a0)
    8020086e:	cf89                	beqz	a5,80200888 <strncmp+0x26>
    80200870:	0005c703          	lbu	a4,0(a1)
    80200874:	00f71a63          	bne	a4,a5,80200888 <strncmp+0x26>
    n--, p++, q++;
    80200878:	367d                	addiw	a2,a2,-1
    8020087a:	0505                	addi	a0,a0,1
    8020087c:	0585                	addi	a1,a1,1
  while(n > 0 && *p && *p == *q)
    8020087e:	f675                	bnez	a2,8020086a <strncmp+0x8>
  if(n == 0)
    return 0;
    80200880:	4501                	li	a0,0
    80200882:	a801                	j	80200892 <strncmp+0x30>
    80200884:	4501                	li	a0,0
    80200886:	a031                	j	80200892 <strncmp+0x30>
  return (uchar)*p - (uchar)*q;
    80200888:	00054503          	lbu	a0,0(a0)
    8020088c:	0005c783          	lbu	a5,0(a1)
    80200890:	9d1d                	subw	a0,a0,a5
}
    80200892:	6422                	ld	s0,8(sp)
    80200894:	0141                	addi	sp,sp,16
    80200896:	8082                	ret

0000000080200898 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
    80200898:	1141                	addi	sp,sp,-16
    8020089a:	e422                	sd	s0,8(sp)
    8020089c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
    8020089e:	87aa                	mv	a5,a0
    802008a0:	86b2                	mv	a3,a2
    802008a2:	367d                	addiw	a2,a2,-1
    802008a4:	02d05563          	blez	a3,802008ce <strncpy+0x36>
    802008a8:	0785                	addi	a5,a5,1
    802008aa:	0005c703          	lbu	a4,0(a1)
    802008ae:	fee78fa3          	sb	a4,-1(a5)
    802008b2:	0585                	addi	a1,a1,1
    802008b4:	f775                	bnez	a4,802008a0 <strncpy+0x8>
    ;
  while(n-- > 0)
    802008b6:	873e                	mv	a4,a5
    802008b8:	9fb5                	addw	a5,a5,a3
    802008ba:	37fd                	addiw	a5,a5,-1
    802008bc:	00c05963          	blez	a2,802008ce <strncpy+0x36>
    *s++ = 0;
    802008c0:	0705                	addi	a4,a4,1
    802008c2:	fe070fa3          	sb	zero,-1(a4)
  while(n-- > 0)
    802008c6:	40e786bb          	subw	a3,a5,a4
    802008ca:	fed04be3          	bgtz	a3,802008c0 <strncpy+0x28>
  return os;
}
    802008ce:	6422                	ld	s0,8(sp)
    802008d0:	0141                	addi	sp,sp,16
    802008d2:	8082                	ret

00000000802008d4 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
    802008d4:	1141                	addi	sp,sp,-16
    802008d6:	e422                	sd	s0,8(sp)
    802008d8:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if(n <= 0)
    802008da:	02c05363          	blez	a2,80200900 <safestrcpy+0x2c>
    802008de:	fff6069b          	addiw	a3,a2,-1
    802008e2:	1682                	slli	a3,a3,0x20
    802008e4:	9281                	srli	a3,a3,0x20
    802008e6:	96ae                	add	a3,a3,a1
    802008e8:	87aa                	mv	a5,a0
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
    802008ea:	00d58963          	beq	a1,a3,802008fc <safestrcpy+0x28>
    802008ee:	0585                	addi	a1,a1,1
    802008f0:	0785                	addi	a5,a5,1
    802008f2:	fff5c703          	lbu	a4,-1(a1)
    802008f6:	fee78fa3          	sb	a4,-1(a5)
    802008fa:	fb65                	bnez	a4,802008ea <safestrcpy+0x16>
    ;
  *s = 0;
    802008fc:	00078023          	sb	zero,0(a5)
  return os;
}
    80200900:	6422                	ld	s0,8(sp)
    80200902:	0141                	addi	sp,sp,16
    80200904:	8082                	ret

0000000080200906 <strlen>:

int
strlen(const char *s)
{
    80200906:	1141                	addi	sp,sp,-16
    80200908:	e422                	sd	s0,8(sp)
    8020090a:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    8020090c:	00054783          	lbu	a5,0(a0)
    80200910:	cf91                	beqz	a5,8020092c <strlen+0x26>
    80200912:	0505                	addi	a0,a0,1
    80200914:	87aa                	mv	a5,a0
    80200916:	86be                	mv	a3,a5
    80200918:	0785                	addi	a5,a5,1
    8020091a:	fff7c703          	lbu	a4,-1(a5)
    8020091e:	ff65                	bnez	a4,80200916 <strlen+0x10>
    80200920:	40a6853b          	subw	a0,a3,a0
    80200924:	2505                	addiw	a0,a0,1
    ;
  return n;
}
    80200926:	6422                	ld	s0,8(sp)
    80200928:	0141                	addi	sp,sp,16
    8020092a:	8082                	ret
  for(n = 0; s[n]; n++)
    8020092c:	4501                	li	a0,0
    8020092e:	bfe5                	j	80200926 <strlen+0x20>

0000000080200930 <wnstr>:

// convert uchar string into wide char string 
void wnstr(wchar *dst, char const *src, int len) {
    80200930:	1141                	addi	sp,sp,-16
    80200932:	e422                	sd	s0,8(sp)
    80200934:	0800                	addi	s0,sp,16
  while (len -- && *src) {
    80200936:	c20d                	beqz	a2,80200958 <wnstr+0x28>
    80200938:	02061793          	slli	a5,a2,0x20
    8020093c:	01f7d613          	srli	a2,a5,0x1f
    80200940:	00c50733          	add	a4,a0,a2
    80200944:	0005c783          	lbu	a5,0(a1)
    80200948:	cb81                	beqz	a5,80200958 <wnstr+0x28>
    *(uchar*)dst = *src++;
    8020094a:	0585                	addi	a1,a1,1
    8020094c:	00f50023          	sb	a5,0(a0)
    dst ++;
    80200950:	0509                	addi	a0,a0,2
  while (len -- && *src) {
    80200952:	fee519e3          	bne	a0,a4,80200944 <wnstr+0x14>
    80200956:	853a                	mv	a0,a4
  }

  *dst = 0;
    80200958:	00051023          	sh	zero,0(a0)
}
    8020095c:	6422                	ld	s0,8(sp)
    8020095e:	0141                	addi	sp,sp,16
    80200960:	8082                	ret

0000000080200962 <snstr>:

// convert wide char string into uchar string 
void snstr(char *dst, wchar const *src, int len) {
    80200962:	1141                	addi	sp,sp,-16
    80200964:	e422                	sd	s0,8(sp)
    80200966:	0800                	addi	s0,sp,16
  while (len -- && *src) {
    80200968:	fff6071b          	addiw	a4,a2,-1
    8020096c:	02061693          	slli	a3,a2,0x20
    80200970:	9281                	srli	a3,a3,0x20
    80200972:	96aa                	add	a3,a3,a0
    80200974:	c61d                	beqz	a2,802009a2 <snstr+0x40>
    80200976:	0005d783          	lhu	a5,0(a1)
    8020097a:	cb89                	beqz	a5,8020098c <snstr+0x2a>
    *dst++ = (uchar)(*src & 0xff);
    8020097c:	0505                	addi	a0,a0,1
    8020097e:	fef50fa3          	sb	a5,-1(a0)
    src ++;
    80200982:	0589                	addi	a1,a1,2
  while (len -- && *src) {
    80200984:	377d                	addiw	a4,a4,-1
    80200986:	fed518e3          	bne	a0,a3,80200976 <snstr+0x14>
    8020098a:	8536                	mv	a0,a3
  }
  while(len-- > 0)
    8020098c:	02071793          	slli	a5,a4,0x20
    80200990:	9381                	srli	a5,a5,0x20
    80200992:	97aa                	add	a5,a5,a0
    80200994:	00e05763          	blez	a4,802009a2 <snstr+0x40>
    *dst++ = 0;
    80200998:	0505                	addi	a0,a0,1
    8020099a:	fe050fa3          	sb	zero,-1(a0)
  while(len-- > 0)
    8020099e:	fef51de3          	bne	a0,a5,80200998 <snstr+0x36>
}
    802009a2:	6422                	ld	s0,8(sp)
    802009a4:	0141                	addi	sp,sp,16
    802009a6:	8082                	ret

00000000802009a8 <wcsncmp>:

int wcsncmp(wchar const *s1, wchar const *s2, int len) {
    802009a8:	1141                	addi	sp,sp,-16
    802009aa:	e422                	sd	s0,8(sp)
    802009ac:	0800                	addi	s0,sp,16
    802009ae:	872a                	mv	a4,a0
  int ret = 0;

  while (len-- && *s1) {
    802009b0:	02061793          	slli	a5,a2,0x20
    802009b4:	01f7d613          	srli	a2,a5,0x1f
    802009b8:	962e                	add	a2,a2,a1
    802009ba:	00c58f63          	beq	a1,a2,802009d8 <wcsncmp+0x30>
    802009be:	00075783          	lhu	a5,0(a4)
    802009c2:	cb89                	beqz	a5,802009d4 <wcsncmp+0x2c>
    ret = (int)(*s1++ - *s2++);
    802009c4:	0709                	addi	a4,a4,2
    802009c6:	0589                	addi	a1,a1,2
    802009c8:	ffe5d683          	lhu	a3,-2(a1)
    802009cc:	40d7853b          	subw	a0,a5,a3
    if (ret) break;
    802009d0:	d56d                	beqz	a0,802009ba <wcsncmp+0x12>
    802009d2:	a021                	j	802009da <wcsncmp+0x32>
    802009d4:	4501                	li	a0,0
    802009d6:	a011                	j	802009da <wcsncmp+0x32>
    802009d8:	4501                	li	a0,0
  }

  return ret;
}
    802009da:	6422                	ld	s0,8(sp)
    802009dc:	0141                	addi	sp,sp,16
    802009de:	8082                	ret

00000000802009e0 <strchr>:

char*
strchr(const char *s, char c)
{
    802009e0:	1141                	addi	sp,sp,-16
    802009e2:	e422                	sd	s0,8(sp)
    802009e4:	0800                	addi	s0,sp,16
  for(; *s; s++)
    802009e6:	00054783          	lbu	a5,0(a0)
    802009ea:	cb99                	beqz	a5,80200a00 <strchr+0x20>
    if(*s == c)
    802009ec:	00f58763          	beq	a1,a5,802009fa <strchr+0x1a>
  for(; *s; s++)
    802009f0:	0505                	addi	a0,a0,1
    802009f2:	00054783          	lbu	a5,0(a0)
    802009f6:	fbfd                	bnez	a5,802009ec <strchr+0xc>
      return (char*)s;
  return 0;
    802009f8:	4501                	li	a0,0
    802009fa:	6422                	ld	s0,8(sp)
    802009fc:	0141                	addi	sp,sp,16
    802009fe:	8082                	ret
  return 0;
    80200a00:	4501                	li	a0,0
    80200a02:	bfe5                	j	802009fa <strchr+0x1a>

0000000080200a04 <main>:

volatile static int started = 0;

void
main(unsigned long hartid, unsigned long dtb_pa)
{
    80200a04:	1101                	addi	sp,sp,-32
    80200a06:	ec06                	sd	ra,24(sp)
    80200a08:	e822                	sd	s0,16(sp)
    80200a0a:	1000                	addi	s0,sp,32
  asm volatile("mv tp, %0" : : "r" (hartid & 0x1));
    80200a0c:	00157793          	andi	a5,a0,1
    80200a10:	823e                	mv	tp,a5
    started = 1;
  }
  else
  {
    // hart 1
    while (started == 0)
    80200a12:	00016717          	auipc	a4,0x16
    80200a16:	63e70713          	addi	a4,a4,1598 # 80217050 <started>
  if (hartid == 0) {
    80200a1a:	cd15                	beqz	a0,80200a56 <main+0x52>
    while (started == 0)
    80200a1c:	431c                	lw	a5,0(a4)
    80200a1e:	2781                	sext.w	a5,a5
    80200a20:	dff5                	beqz	a5,80200a1c <main+0x18>
      ;
    __sync_synchronize();
    80200a22:	0330000f          	fence	rw,rw
    #ifdef DEBUG
    printf("hart %d enter main()...\n", hartid);
    #endif
    kvminithart();
    80200a26:	00000097          	auipc	ra,0x0
    80200a2a:	0de080e7          	jalr	222(ra) # 80200b04 <kvminithart>
    trapinithart();
    80200a2e:	00002097          	auipc	ra,0x2
    80200a32:	e28080e7          	jalr	-472(ra) # 80202856 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00006097          	auipc	ra,0x6
    80200a3a:	4f2080e7          	jalr	1266(ra) # 80206f28 <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	00009517          	auipc	a0,0x9
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 802093e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	5e4080e7          	jalr	1508(ra) # 80202032 <scheduler>
    consoleinit();
    80200a56:	00007097          	auipc	ra,0x7
    80200a5a:	8fa080e7          	jalr	-1798(ra) # 80207350 <consoleinit>
    printfinit();   // init a lock for printf 
    80200a5e:	00000097          	auipc	ra,0x0
    80200a62:	938080e7          	jalr	-1736(ra) # 80200396 <printfinit>
    print_logo();
    80200a66:	00000097          	auipc	ra,0x0
    80200a6a:	962080e7          	jalr	-1694(ra) # 802003c8 <print_logo>
    kinit();         // physical page allocator
    80200a6e:	00000097          	auipc	ra,0x0
    80200a72:	ac8080e7          	jalr	-1336(ra) # 80200536 <kinit>
    kvminit();       // create kernel page table
    80200a76:	00000097          	auipc	ra,0x0
    80200a7a:	2d8080e7          	jalr	728(ra) # 80200d4e <kvminit>
    kvminithart();   // turn on paging
    80200a7e:	00000097          	auipc	ra,0x0
    80200a82:	086080e7          	jalr	134(ra) # 80200b04 <kvminithart>
    timerinit();     // init a lock for timer
    80200a86:	00005097          	auipc	ra,0x5
    80200a8a:	948080e7          	jalr	-1720(ra) # 802053ce <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	dc8080e7          	jalr	-568(ra) # 80202856 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	f56080e7          	jalr	-170(ra) # 802019ec <procinit>
    plicinit();
    80200a9e:	00006097          	auipc	ra,0x6
    80200aa2:	46c080e7          	jalr	1132(ra) # 80206f0a <plicinit>
    plicinithart();
    80200aa6:	00006097          	auipc	ra,0x6
    80200aaa:	482080e7          	jalr	1154(ra) # 80206f28 <plicinithart>
    disk_init();
    80200aae:	00005097          	auipc	ra,0x5
    80200ab2:	9bc080e7          	jalr	-1604(ra) # 8020546a <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	ba4080e7          	jalr	-1116(ra) # 8020365a <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	fa6080e7          	jalr	-90(ra) # 80203a64 <fileinit>
    userinit();      // first user process
    80200ac6:	00001097          	auipc	ra,0x1
    80200aca:	2d6080e7          	jalr	726(ra) # 80201d9c <userinit>
    printf("hart 0 init done\n");
    80200ace:	00009517          	auipc	a0,0x9
    80200ad2:	90250513          	addi	a0,a0,-1790 # 802093d0 <etext+0x3d0>
    80200ad6:	fffff097          	auipc	ra,0xfffff
    80200ada:	6b8080e7          	jalr	1720(ra) # 8020018e <printf>
      unsigned long mask = 1 << i;
    80200ade:	4789                	li	a5,2
    80200ae0:	fef43423          	sd	a5,-24(s0)
	SBI_CALL_0(SBI_CLEAR_IPI);
}

static inline void sbi_send_ipi(const unsigned long *hart_mask)
{
	SBI_CALL_1(SBI_SEND_IPI, hart_mask);
    80200ae4:	fe840513          	addi	a0,s0,-24
    80200ae8:	4581                	li	a1,0
    80200aea:	4601                	li	a2,0
    80200aec:	4681                	li	a3,0
    80200aee:	4891                	li	a7,4
    80200af0:	00000073          	ecall
    __sync_synchronize();
    80200af4:	0330000f          	fence	rw,rw
    started = 1;
    80200af8:	4785                	li	a5,1
    80200afa:	00016717          	auipc	a4,0x16
    80200afe:	54f72b23          	sw	a5,1366(a4) # 80217050 <started>
    80200b02:	b7b1                	j	80200a4e <main+0x4a>

0000000080200b04 <kvminithart>:

// Switch h/w page table register to the kernel's page table,
// and enable paging.
void
kvminithart()
{
    80200b04:	1141                	addi	sp,sp,-16
    80200b06:	e422                	sd	s0,8(sp)
    80200b08:	0800                	addi	s0,sp,16
  w_satp(MAKE_SATP(kernel_pagetable));
    80200b0a:	00016797          	auipc	a5,0x16
    80200b0e:	54e7b783          	ld	a5,1358(a5) # 80217058 <kernel_pagetable>
    80200b12:	83b1                	srli	a5,a5,0xc
    80200b14:	577d                	li	a4,-1
    80200b16:	177e                	slli	a4,a4,0x3f
    80200b18:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80200b1a:	18079073          	csrw	satp,a5
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  // asm volatile("sfence.vma zero, zero");
  asm volatile("sfence.vma");
    80200b1e:	12000073          	sfence.vma
  // reg_info();
  sfence_vma();
  #ifdef DEBUG
  printf("kvminithart\n");
  #endif
}
    80200b22:	6422                	ld	s0,8(sp)
    80200b24:	0141                	addi	sp,sp,16
    80200b26:	8082                	ret

0000000080200b28 <walk>:
//   21..29 -- 9 bits of level-1 index.
//   12..20 -- 9 bits of level-0 index.
//    0..11 -- 12 bits of byte offset within the page.
pte_t *
walk(pagetable_t pagetable, uint64 va, int alloc)
{
    80200b28:	7139                	addi	sp,sp,-64
    80200b2a:	fc06                	sd	ra,56(sp)
    80200b2c:	f822                	sd	s0,48(sp)
    80200b2e:	f426                	sd	s1,40(sp)
    80200b30:	f04a                	sd	s2,32(sp)
    80200b32:	ec4e                	sd	s3,24(sp)
    80200b34:	e852                	sd	s4,16(sp)
    80200b36:	e456                	sd	s5,8(sp)
    80200b38:	e05a                	sd	s6,0(sp)
    80200b3a:	0080                	addi	s0,sp,64
    80200b3c:	84aa                	mv	s1,a0
    80200b3e:	89ae                	mv	s3,a1
    80200b40:	8ab2                	mv	s5,a2
  
  if(va >= MAXVA)
    80200b42:	57fd                	li	a5,-1
    80200b44:	83e9                	srli	a5,a5,0x1a
    80200b46:	4a79                	li	s4,30
    panic("walk");

  for(int level = 2; level > 0; level--) {
    80200b48:	4b31                	li	s6,12
  if(va >= MAXVA)
    80200b4a:	04b7f263          	bgeu	a5,a1,80200b8e <walk+0x66>
    panic("walk");
    80200b4e:	00009517          	auipc	a0,0x9
    80200b52:	8b250513          	addi	a0,a0,-1870 # 80209400 <etext+0x400>
    80200b56:	fffff097          	auipc	ra,0xfffff
    80200b5a:	5ee080e7          	jalr	1518(ra) # 80200144 <panic>
    pte_t *pte = &pagetable[PX(level, va)];
    if(*pte & PTE_V) {
      pagetable = (pagetable_t)PTE2PA(*pte);
    } else {
      if(!alloc || (pagetable = (pde_t*)kalloc()) == NULL)
    80200b5e:	060a8663          	beqz	s5,80200bca <walk+0xa2>
    80200b62:	00000097          	auipc	ra,0x0
    80200b66:	a20080e7          	jalr	-1504(ra) # 80200582 <kalloc>
    80200b6a:	84aa                	mv	s1,a0
    80200b6c:	c529                	beqz	a0,80200bb6 <walk+0x8e>
        return NULL;
      memset(pagetable, 0, PGSIZE);
    80200b6e:	6605                	lui	a2,0x1
    80200b70:	4581                	li	a1,0
    80200b72:	00000097          	auipc	ra,0x0
    80200b76:	c18080e7          	jalr	-1000(ra) # 8020078a <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    80200b7a:	00c4d793          	srli	a5,s1,0xc
    80200b7e:	07aa                	slli	a5,a5,0xa
    80200b80:	0017e793          	ori	a5,a5,1
    80200b84:	00f93023          	sd	a5,0(s2)
  for(int level = 2; level > 0; level--) {
    80200b88:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdd5ff7>
    80200b8a:	036a0063          	beq	s4,s6,80200baa <walk+0x82>
    pte_t *pte = &pagetable[PX(level, va)];
    80200b8e:	0149d933          	srl	s2,s3,s4
    80200b92:	1ff97913          	andi	s2,s2,511
    80200b96:	090e                	slli	s2,s2,0x3
    80200b98:	9926                	add	s2,s2,s1
    if(*pte & PTE_V) {
    80200b9a:	00093483          	ld	s1,0(s2)
    80200b9e:	0014f793          	andi	a5,s1,1
    80200ba2:	dfd5                	beqz	a5,80200b5e <walk+0x36>
      pagetable = (pagetable_t)PTE2PA(*pte);
    80200ba4:	80a9                	srli	s1,s1,0xa
    80200ba6:	04b2                	slli	s1,s1,0xc
    80200ba8:	b7c5                	j	80200b88 <walk+0x60>
    }
  }
  return &pagetable[PX(0, va)];
    80200baa:	00c9d513          	srli	a0,s3,0xc
    80200bae:	1ff57513          	andi	a0,a0,511
    80200bb2:	050e                	slli	a0,a0,0x3
    80200bb4:	9526                	add	a0,a0,s1
}
    80200bb6:	70e2                	ld	ra,56(sp)
    80200bb8:	7442                	ld	s0,48(sp)
    80200bba:	74a2                	ld	s1,40(sp)
    80200bbc:	7902                	ld	s2,32(sp)
    80200bbe:	69e2                	ld	s3,24(sp)
    80200bc0:	6a42                	ld	s4,16(sp)
    80200bc2:	6aa2                	ld	s5,8(sp)
    80200bc4:	6b02                	ld	s6,0(sp)
    80200bc6:	6121                	addi	sp,sp,64
    80200bc8:	8082                	ret
        return NULL;
    80200bca:	4501                	li	a0,0
    80200bcc:	b7ed                	j	80200bb6 <walk+0x8e>

0000000080200bce <walkaddr>:
walkaddr(pagetable_t pagetable, uint64 va)
{
  pte_t *pte;
  uint64 pa;

  if(va >= MAXVA)
    80200bce:	57fd                	li	a5,-1
    80200bd0:	83e9                	srli	a5,a5,0x1a
    80200bd2:	00b7f463          	bgeu	a5,a1,80200bda <walkaddr+0xc>
    return NULL;
    80200bd6:	4501                	li	a0,0
    return NULL;
  if((*pte & PTE_U) == 0)
    return NULL;
  pa = PTE2PA(*pte);
  return pa;
}
    80200bd8:	8082                	ret
{
    80200bda:	1141                	addi	sp,sp,-16
    80200bdc:	e406                	sd	ra,8(sp)
    80200bde:	e022                	sd	s0,0(sp)
    80200be0:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80200be2:	4601                	li	a2,0
    80200be4:	00000097          	auipc	ra,0x0
    80200be8:	f44080e7          	jalr	-188(ra) # 80200b28 <walk>
  if(pte == 0)
    80200bec:	c105                	beqz	a0,80200c0c <walkaddr+0x3e>
  if((*pte & PTE_V) == 0)
    80200bee:	611c                	ld	a5,0(a0)
  if((*pte & PTE_U) == 0)
    80200bf0:	0117f693          	andi	a3,a5,17
    80200bf4:	4745                	li	a4,17
    return NULL;
    80200bf6:	4501                	li	a0,0
  if((*pte & PTE_U) == 0)
    80200bf8:	00e68663          	beq	a3,a4,80200c04 <walkaddr+0x36>
}
    80200bfc:	60a2                	ld	ra,8(sp)
    80200bfe:	6402                	ld	s0,0(sp)
    80200c00:	0141                	addi	sp,sp,16
    80200c02:	8082                	ret
  pa = PTE2PA(*pte);
    80200c04:	83a9                	srli	a5,a5,0xa
    80200c06:	00c79513          	slli	a0,a5,0xc
  return pa;
    80200c0a:	bfcd                	j	80200bfc <walkaddr+0x2e>
    return NULL;
    80200c0c:	4501                	li	a0,0
    80200c0e:	b7fd                	j	80200bfc <walkaddr+0x2e>

0000000080200c10 <kwalkaddr>:
  return kwalkaddr(kernel_pagetable, va);
}

uint64
kwalkaddr(pagetable_t kpt, uint64 va)
{
    80200c10:	1101                	addi	sp,sp,-32
    80200c12:	ec06                	sd	ra,24(sp)
    80200c14:	e822                	sd	s0,16(sp)
    80200c16:	e426                	sd	s1,8(sp)
    80200c18:	1000                	addi	s0,sp,32
  uint64 off = va % PGSIZE;
    80200c1a:	03459793          	slli	a5,a1,0x34
    80200c1e:	0347d493          	srli	s1,a5,0x34
  pte_t *pte;
  uint64 pa;
  
  pte = walk(kpt, va, 0);
    80200c22:	4601                	li	a2,0
    80200c24:	00000097          	auipc	ra,0x0
    80200c28:	f04080e7          	jalr	-252(ra) # 80200b28 <walk>
  if(pte == 0)
    80200c2c:	cd09                	beqz	a0,80200c46 <kwalkaddr+0x36>
    panic("kvmpa");
  if((*pte & PTE_V) == 0)
    80200c2e:	6108                	ld	a0,0(a0)
    80200c30:	00157793          	andi	a5,a0,1
    80200c34:	c38d                	beqz	a5,80200c56 <kwalkaddr+0x46>
    panic("kvmpa");
  pa = PTE2PA(*pte);
    80200c36:	8129                	srli	a0,a0,0xa
    80200c38:	0532                	slli	a0,a0,0xc
  return pa+off;
}
    80200c3a:	9526                	add	a0,a0,s1
    80200c3c:	60e2                	ld	ra,24(sp)
    80200c3e:	6442                	ld	s0,16(sp)
    80200c40:	64a2                	ld	s1,8(sp)
    80200c42:	6105                	addi	sp,sp,32
    80200c44:	8082                	ret
    panic("kvmpa");
    80200c46:	00008517          	auipc	a0,0x8
    80200c4a:	7c250513          	addi	a0,a0,1986 # 80209408 <etext+0x408>
    80200c4e:	fffff097          	auipc	ra,0xfffff
    80200c52:	4f6080e7          	jalr	1270(ra) # 80200144 <panic>
    panic("kvmpa");
    80200c56:	00008517          	auipc	a0,0x8
    80200c5a:	7b250513          	addi	a0,a0,1970 # 80209408 <etext+0x408>
    80200c5e:	fffff097          	auipc	ra,0xfffff
    80200c62:	4e6080e7          	jalr	1254(ra) # 80200144 <panic>

0000000080200c66 <kvmpa>:
{
    80200c66:	1141                	addi	sp,sp,-16
    80200c68:	e406                	sd	ra,8(sp)
    80200c6a:	e022                	sd	s0,0(sp)
    80200c6c:	0800                	addi	s0,sp,16
    80200c6e:	85aa                	mv	a1,a0
  return kwalkaddr(kernel_pagetable, va);
    80200c70:	00016517          	auipc	a0,0x16
    80200c74:	3e853503          	ld	a0,1000(a0) # 80217058 <kernel_pagetable>
    80200c78:	00000097          	auipc	ra,0x0
    80200c7c:	f98080e7          	jalr	-104(ra) # 80200c10 <kwalkaddr>
}
    80200c80:	60a2                	ld	ra,8(sp)
    80200c82:	6402                	ld	s0,0(sp)
    80200c84:	0141                	addi	sp,sp,16
    80200c86:	8082                	ret

0000000080200c88 <mappages>:
// physical addresses starting at pa. va and size might not
// be page-aligned. Returns 0 on success, -1 if walk() couldn't
// allocate a needed page-table page.
int
mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa, int perm)
{
    80200c88:	715d                	addi	sp,sp,-80
    80200c8a:	e486                	sd	ra,72(sp)
    80200c8c:	e0a2                	sd	s0,64(sp)
    80200c8e:	fc26                	sd	s1,56(sp)
    80200c90:	f84a                	sd	s2,48(sp)
    80200c92:	f44e                	sd	s3,40(sp)
    80200c94:	f052                	sd	s4,32(sp)
    80200c96:	ec56                	sd	s5,24(sp)
    80200c98:	e85a                	sd	s6,16(sp)
    80200c9a:	e45e                	sd	s7,8(sp)
    80200c9c:	0880                	addi	s0,sp,80
    80200c9e:	8aaa                	mv	s5,a0
    80200ca0:	8b3a                	mv	s6,a4
  uint64 a, last;
  pte_t *pte;

  a = PGROUNDDOWN(va);
    80200ca2:	777d                	lui	a4,0xfffff
    80200ca4:	00e5f7b3          	and	a5,a1,a4
  last = PGROUNDDOWN(va + size - 1);
    80200ca8:	fff60993          	addi	s3,a2,-1 # fff <_entry-0x801ff001>
    80200cac:	99ae                	add	s3,s3,a1
    80200cae:	00e9f9b3          	and	s3,s3,a4
  a = PGROUNDDOWN(va);
    80200cb2:	893e                	mv	s2,a5
    80200cb4:	40f68a33          	sub	s4,a3,a5
    if(*pte & PTE_V)
      panic("remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if(a == last)
      break;
    a += PGSIZE;
    80200cb8:	6b85                	lui	s7,0x1
    80200cba:	014904b3          	add	s1,s2,s4
    if((pte = walk(pagetable, a, 1)) == NULL)
    80200cbe:	4605                	li	a2,1
    80200cc0:	85ca                	mv	a1,s2
    80200cc2:	8556                	mv	a0,s5
    80200cc4:	00000097          	auipc	ra,0x0
    80200cc8:	e64080e7          	jalr	-412(ra) # 80200b28 <walk>
    80200ccc:	c51d                	beqz	a0,80200cfa <mappages+0x72>
    if(*pte & PTE_V)
    80200cce:	611c                	ld	a5,0(a0)
    80200cd0:	8b85                	andi	a5,a5,1
    80200cd2:	ef81                	bnez	a5,80200cea <mappages+0x62>
    *pte = PA2PTE(pa) | perm | PTE_V;
    80200cd4:	80b1                	srli	s1,s1,0xc
    80200cd6:	04aa                	slli	s1,s1,0xa
    80200cd8:	0164e4b3          	or	s1,s1,s6
    80200cdc:	0014e493          	ori	s1,s1,1
    80200ce0:	e104                	sd	s1,0(a0)
    if(a == last)
    80200ce2:	03390863          	beq	s2,s3,80200d12 <mappages+0x8a>
    a += PGSIZE;
    80200ce6:	995e                	add	s2,s2,s7
    if((pte = walk(pagetable, a, 1)) == NULL)
    80200ce8:	bfc9                	j	80200cba <mappages+0x32>
      panic("remap");
    80200cea:	00008517          	auipc	a0,0x8
    80200cee:	72650513          	addi	a0,a0,1830 # 80209410 <etext+0x410>
    80200cf2:	fffff097          	auipc	ra,0xfffff
    80200cf6:	452080e7          	jalr	1106(ra) # 80200144 <panic>
      return -1;
    80200cfa:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    80200cfc:	60a6                	ld	ra,72(sp)
    80200cfe:	6406                	ld	s0,64(sp)
    80200d00:	74e2                	ld	s1,56(sp)
    80200d02:	7942                	ld	s2,48(sp)
    80200d04:	79a2                	ld	s3,40(sp)
    80200d06:	7a02                	ld	s4,32(sp)
    80200d08:	6ae2                	ld	s5,24(sp)
    80200d0a:	6b42                	ld	s6,16(sp)
    80200d0c:	6ba2                	ld	s7,8(sp)
    80200d0e:	6161                	addi	sp,sp,80
    80200d10:	8082                	ret
  return 0;
    80200d12:	4501                	li	a0,0
    80200d14:	b7e5                	j	80200cfc <mappages+0x74>

0000000080200d16 <kvmmap>:
{
    80200d16:	1141                	addi	sp,sp,-16
    80200d18:	e406                	sd	ra,8(sp)
    80200d1a:	e022                	sd	s0,0(sp)
    80200d1c:	0800                	addi	s0,sp,16
    80200d1e:	8736                	mv	a4,a3
  if(mappages(kernel_pagetable, va, sz, pa, perm) != 0)
    80200d20:	86ae                	mv	a3,a1
    80200d22:	85aa                	mv	a1,a0
    80200d24:	00016517          	auipc	a0,0x16
    80200d28:	33453503          	ld	a0,820(a0) # 80217058 <kernel_pagetable>
    80200d2c:	00000097          	auipc	ra,0x0
    80200d30:	f5c080e7          	jalr	-164(ra) # 80200c88 <mappages>
    80200d34:	e509                	bnez	a0,80200d3e <kvmmap+0x28>
}
    80200d36:	60a2                	ld	ra,8(sp)
    80200d38:	6402                	ld	s0,0(sp)
    80200d3a:	0141                	addi	sp,sp,16
    80200d3c:	8082                	ret
    panic("kvmmap");
    80200d3e:	00008517          	auipc	a0,0x8
    80200d42:	6da50513          	addi	a0,a0,1754 # 80209418 <etext+0x418>
    80200d46:	fffff097          	auipc	ra,0xfffff
    80200d4a:	3fe080e7          	jalr	1022(ra) # 80200144 <panic>

0000000080200d4e <kvminit>:
{
    80200d4e:	1101                	addi	sp,sp,-32
    80200d50:	ec06                	sd	ra,24(sp)
    80200d52:	e822                	sd	s0,16(sp)
    80200d54:	e426                	sd	s1,8(sp)
    80200d56:	1000                	addi	s0,sp,32
  kernel_pagetable = (pagetable_t) kalloc();
    80200d58:	00000097          	auipc	ra,0x0
    80200d5c:	82a080e7          	jalr	-2006(ra) # 80200582 <kalloc>
    80200d60:	00016717          	auipc	a4,0x16
    80200d64:	2ea73c23          	sd	a0,760(a4) # 80217058 <kernel_pagetable>
  memset(kernel_pagetable, 0, PGSIZE);
    80200d68:	6605                	lui	a2,0x1
    80200d6a:	4581                	li	a1,0
    80200d6c:	00000097          	auipc	ra,0x0
    80200d70:	a1e080e7          	jalr	-1506(ra) # 8020078a <memset>
  kvmmap(UART_V, UART, PGSIZE, PTE_R | PTE_W);
    80200d74:	4699                	li	a3,6
    80200d76:	6605                	lui	a2,0x1
    80200d78:	100005b7          	lui	a1,0x10000
    80200d7c:	3f100513          	li	a0,1009
    80200d80:	0572                	slli	a0,a0,0x1c
    80200d82:	00000097          	auipc	ra,0x0
    80200d86:	f94080e7          	jalr	-108(ra) # 80200d16 <kvmmap>
  kvmmap(VIRTIO0_V, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80200d8a:	4699                	li	a3,6
    80200d8c:	6605                	lui	a2,0x1
    80200d8e:	100015b7          	lui	a1,0x10001
    80200d92:	03f10537          	lui	a0,0x3f10
    80200d96:	0505                	addi	a0,a0,1 # 3f10001 <_entry-0x7c2effff>
    80200d98:	0532                	slli	a0,a0,0xc
    80200d9a:	00000097          	auipc	ra,0x0
    80200d9e:	f7c080e7          	jalr	-132(ra) # 80200d16 <kvmmap>
  kvmmap(CLINT_V, CLINT, 0x10000, PTE_R | PTE_W);
    80200da2:	4699                	li	a3,6
    80200da4:	6641                	lui	a2,0x10
    80200da6:	020005b7          	lui	a1,0x2000
    80200daa:	01f81537          	lui	a0,0x1f81
    80200dae:	0536                	slli	a0,a0,0xd
    80200db0:	00000097          	auipc	ra,0x0
    80200db4:	f66080e7          	jalr	-154(ra) # 80200d16 <kvmmap>
  kvmmap(PLIC_V, PLIC, 0x4000, PTE_R | PTE_W);
    80200db8:	4699                	li	a3,6
    80200dba:	6611                	lui	a2,0x4
    80200dbc:	0c0005b7          	lui	a1,0xc000
    80200dc0:	00fc3537          	lui	a0,0xfc3
    80200dc4:	053a                	slli	a0,a0,0xe
    80200dc6:	00000097          	auipc	ra,0x0
    80200dca:	f50080e7          	jalr	-176(ra) # 80200d16 <kvmmap>
  kvmmap(PLIC_V + 0x200000, PLIC + 0x200000, 0x4000, PTE_R | PTE_W);
    80200dce:	4699                	li	a3,6
    80200dd0:	6611                	lui	a2,0x4
    80200dd2:	0c2005b7          	lui	a1,0xc200
    80200dd6:	1f861537          	lui	a0,0x1f861
    80200dda:	0526                	slli	a0,a0,0x9
    80200ddc:	00000097          	auipc	ra,0x0
    80200de0:	f3a080e7          	jalr	-198(ra) # 80200d16 <kvmmap>
  kvmmap(KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    80200de4:	0000e497          	auipc	s1,0xe
    80200de8:	01c4b483          	ld	s1,28(s1) # 8020ee00 <_GLOBAL_OFFSET_TABLE_+0x20>
    80200dec:	bff00613          	li	a2,-1025
    80200df0:	0656                	slli	a2,a2,0x15
    80200df2:	46a9                	li	a3,10
    80200df4:	9626                	add	a2,a2,s1
    80200df6:	40100593          	li	a1,1025
    80200dfa:	05d6                	slli	a1,a1,0x15
    80200dfc:	852e                	mv	a0,a1
    80200dfe:	00000097          	auipc	ra,0x0
    80200e02:	f18080e7          	jalr	-232(ra) # 80200d16 <kvmmap>
  kvmmap((uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext, PTE_R | PTE_W);
    80200e06:	40300613          	li	a2,1027
    80200e0a:	0656                	slli	a2,a2,0x15
    80200e0c:	4699                	li	a3,6
    80200e0e:	8e05                	sub	a2,a2,s1
    80200e10:	85a6                	mv	a1,s1
    80200e12:	8526                	mv	a0,s1
    80200e14:	00000097          	auipc	ra,0x0
    80200e18:	f02080e7          	jalr	-254(ra) # 80200d16 <kvmmap>
  kvmmap(TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    80200e1c:	46a9                	li	a3,10
    80200e1e:	6605                	lui	a2,0x1
    80200e20:	0000e597          	auipc	a1,0xe
    80200e24:	fc85b583          	ld	a1,-56(a1) # 8020ede8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80200e28:	04000537          	lui	a0,0x4000
    80200e2c:	157d                	addi	a0,a0,-1 # 3ffffff <_entry-0x7c200001>
    80200e2e:	0532                	slli	a0,a0,0xc
    80200e30:	00000097          	auipc	ra,0x0
    80200e34:	ee6080e7          	jalr	-282(ra) # 80200d16 <kvmmap>
}
    80200e38:	60e2                	ld	ra,24(sp)
    80200e3a:	6442                	ld	s0,16(sp)
    80200e3c:	64a2                	ld	s1,8(sp)
    80200e3e:	6105                	addi	sp,sp,32
    80200e40:	8082                	ret

0000000080200e42 <vmunmap>:
// Remove npages of mappings starting from va. va must be
// page-aligned. The mappings must exist.
// Optionally free the physical memory.
void
vmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free)
{
    80200e42:	715d                	addi	sp,sp,-80
    80200e44:	e486                	sd	ra,72(sp)
    80200e46:	e0a2                	sd	s0,64(sp)
    80200e48:	0880                	addi	s0,sp,80
  uint64 a;
  pte_t *pte;

  if((va % PGSIZE) != 0)
    80200e4a:	03459793          	slli	a5,a1,0x34
    80200e4e:	e39d                	bnez	a5,80200e74 <vmunmap+0x32>
    80200e50:	f84a                	sd	s2,48(sp)
    80200e52:	f44e                	sd	s3,40(sp)
    80200e54:	f052                	sd	s4,32(sp)
    80200e56:	ec56                	sd	s5,24(sp)
    80200e58:	e85a                	sd	s6,16(sp)
    80200e5a:	e45e                	sd	s7,8(sp)
    80200e5c:	8a2a                	mv	s4,a0
    80200e5e:	892e                	mv	s2,a1
    80200e60:	8ab6                	mv	s5,a3
    panic("vmunmap: not aligned");

  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e62:	0632                	slli	a2,a2,0xc
    80200e64:	00b609b3          	add	s3,a2,a1
    if((pte = walk(pagetable, a, 0)) == 0)
      panic("vmunmap: walk");
    if((*pte & PTE_V) == 0)
      panic("vmunmap: not mapped");
    if(PTE_FLAGS(*pte) == PTE_V)
    80200e68:	4b85                	li	s7,1
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e6a:	6b05                	lui	s6,0x1
    80200e6c:	0935fb63          	bgeu	a1,s3,80200f02 <vmunmap+0xc0>
    80200e70:	fc26                	sd	s1,56(sp)
    80200e72:	a8a9                	j	80200ecc <vmunmap+0x8a>
    80200e74:	fc26                	sd	s1,56(sp)
    80200e76:	f84a                	sd	s2,48(sp)
    80200e78:	f44e                	sd	s3,40(sp)
    80200e7a:	f052                	sd	s4,32(sp)
    80200e7c:	ec56                	sd	s5,24(sp)
    80200e7e:	e85a                	sd	s6,16(sp)
    80200e80:	e45e                	sd	s7,8(sp)
    panic("vmunmap: not aligned");
    80200e82:	00008517          	auipc	a0,0x8
    80200e86:	59e50513          	addi	a0,a0,1438 # 80209420 <etext+0x420>
    80200e8a:	fffff097          	auipc	ra,0xfffff
    80200e8e:	2ba080e7          	jalr	698(ra) # 80200144 <panic>
      panic("vmunmap: walk");
    80200e92:	00008517          	auipc	a0,0x8
    80200e96:	5a650513          	addi	a0,a0,1446 # 80209438 <etext+0x438>
    80200e9a:	fffff097          	auipc	ra,0xfffff
    80200e9e:	2aa080e7          	jalr	682(ra) # 80200144 <panic>
      panic("vmunmap: not mapped");
    80200ea2:	00008517          	auipc	a0,0x8
    80200ea6:	5a650513          	addi	a0,a0,1446 # 80209448 <etext+0x448>
    80200eaa:	fffff097          	auipc	ra,0xfffff
    80200eae:	29a080e7          	jalr	666(ra) # 80200144 <panic>
      panic("vmunmap: not a leaf");
    80200eb2:	00008517          	auipc	a0,0x8
    80200eb6:	5ae50513          	addi	a0,a0,1454 # 80209460 <etext+0x460>
    80200eba:	fffff097          	auipc	ra,0xfffff
    80200ebe:	28a080e7          	jalr	650(ra) # 80200144 <panic>
    if(do_free){
      uint64 pa = PTE2PA(*pte);
      kfree((void*)pa);
    }
    *pte = 0;
    80200ec2:	0004b023          	sd	zero,0(s1)
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200ec6:	995a                	add	s2,s2,s6
    80200ec8:	03397c63          	bgeu	s2,s3,80200f00 <vmunmap+0xbe>
    if((pte = walk(pagetable, a, 0)) == 0)
    80200ecc:	4601                	li	a2,0
    80200ece:	85ca                	mv	a1,s2
    80200ed0:	8552                	mv	a0,s4
    80200ed2:	00000097          	auipc	ra,0x0
    80200ed6:	c56080e7          	jalr	-938(ra) # 80200b28 <walk>
    80200eda:	84aa                	mv	s1,a0
    80200edc:	d95d                	beqz	a0,80200e92 <vmunmap+0x50>
    if((*pte & PTE_V) == 0)
    80200ede:	6108                	ld	a0,0(a0)
    80200ee0:	00157793          	andi	a5,a0,1
    80200ee4:	dfdd                	beqz	a5,80200ea2 <vmunmap+0x60>
    if(PTE_FLAGS(*pte) == PTE_V)
    80200ee6:	3ff57793          	andi	a5,a0,1023
    80200eea:	fd7784e3          	beq	a5,s7,80200eb2 <vmunmap+0x70>
    if(do_free){
    80200eee:	fc0a8ae3          	beqz	s5,80200ec2 <vmunmap+0x80>
      uint64 pa = PTE2PA(*pte);
    80200ef2:	8129                	srli	a0,a0,0xa
      kfree((void*)pa);
    80200ef4:	0532                	slli	a0,a0,0xc
    80200ef6:	fffff097          	auipc	ra,0xfffff
    80200efa:	572080e7          	jalr	1394(ra) # 80200468 <kfree>
    80200efe:	b7d1                	j	80200ec2 <vmunmap+0x80>
    80200f00:	74e2                	ld	s1,56(sp)
    80200f02:	7942                	ld	s2,48(sp)
    80200f04:	79a2                	ld	s3,40(sp)
    80200f06:	7a02                	ld	s4,32(sp)
    80200f08:	6ae2                	ld	s5,24(sp)
    80200f0a:	6b42                	ld	s6,16(sp)
    80200f0c:	6ba2                	ld	s7,8(sp)
  }
}
    80200f0e:	60a6                	ld	ra,72(sp)
    80200f10:	6406                	ld	s0,64(sp)
    80200f12:	6161                	addi	sp,sp,80
    80200f14:	8082                	ret

0000000080200f16 <uvmcreate>:

// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    80200f16:	1101                	addi	sp,sp,-32
    80200f18:	ec06                	sd	ra,24(sp)
    80200f1a:	e822                	sd	s0,16(sp)
    80200f1c:	e426                	sd	s1,8(sp)
    80200f1e:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t) kalloc();
    80200f20:	fffff097          	auipc	ra,0xfffff
    80200f24:	662080e7          	jalr	1634(ra) # 80200582 <kalloc>
    80200f28:	84aa                	mv	s1,a0
  if(pagetable == NULL)
    80200f2a:	c519                	beqz	a0,80200f38 <uvmcreate+0x22>
    return NULL;
  memset(pagetable, 0, PGSIZE);
    80200f2c:	6605                	lui	a2,0x1
    80200f2e:	4581                	li	a1,0
    80200f30:	00000097          	auipc	ra,0x0
    80200f34:	85a080e7          	jalr	-1958(ra) # 8020078a <memset>
  return pagetable;
}
    80200f38:	8526                	mv	a0,s1
    80200f3a:	60e2                	ld	ra,24(sp)
    80200f3c:	6442                	ld	s0,16(sp)
    80200f3e:	64a2                	ld	s1,8(sp)
    80200f40:	6105                	addi	sp,sp,32
    80200f42:	8082                	ret

0000000080200f44 <uvminit>:
// Load the user initcode into address 0 of pagetable,
// for the very first process.
// sz must be less than a page.
void
uvminit(pagetable_t pagetable, pagetable_t kpagetable, uchar *src, uint sz)
{
    80200f44:	7139                	addi	sp,sp,-64
    80200f46:	fc06                	sd	ra,56(sp)
    80200f48:	f822                	sd	s0,48(sp)
    80200f4a:	f426                	sd	s1,40(sp)
    80200f4c:	f04a                	sd	s2,32(sp)
    80200f4e:	ec4e                	sd	s3,24(sp)
    80200f50:	e852                	sd	s4,16(sp)
    80200f52:	e456                	sd	s5,8(sp)
    80200f54:	0080                	addi	s0,sp,64
  char *mem;

  if(sz >= PGSIZE)
    80200f56:	6785                	lui	a5,0x1
    80200f58:	06f6f363          	bgeu	a3,a5,80200fbe <uvminit+0x7a>
    80200f5c:	8aaa                	mv	s5,a0
    80200f5e:	8a2e                	mv	s4,a1
    80200f60:	89b2                	mv	s3,a2
    80200f62:	8936                	mv	s2,a3
    panic("inituvm: more than a page");
  mem = kalloc();
    80200f64:	fffff097          	auipc	ra,0xfffff
    80200f68:	61e080e7          	jalr	1566(ra) # 80200582 <kalloc>
    80200f6c:	84aa                	mv	s1,a0
  // printf("[uvminit]kalloc: %p\n", mem);
  memset(mem, 0, PGSIZE);
    80200f6e:	6605                	lui	a2,0x1
    80200f70:	4581                	li	a1,0
    80200f72:	00000097          	auipc	ra,0x0
    80200f76:	818080e7          	jalr	-2024(ra) # 8020078a <memset>
  mappages(pagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X|PTE_U);
    80200f7a:	4779                	li	a4,30
    80200f7c:	86a6                	mv	a3,s1
    80200f7e:	6605                	lui	a2,0x1
    80200f80:	4581                	li	a1,0
    80200f82:	8556                	mv	a0,s5
    80200f84:	00000097          	auipc	ra,0x0
    80200f88:	d04080e7          	jalr	-764(ra) # 80200c88 <mappages>
  mappages(kpagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X);
    80200f8c:	4739                	li	a4,14
    80200f8e:	86a6                	mv	a3,s1
    80200f90:	6605                	lui	a2,0x1
    80200f92:	4581                	li	a1,0
    80200f94:	8552                	mv	a0,s4
    80200f96:	00000097          	auipc	ra,0x0
    80200f9a:	cf2080e7          	jalr	-782(ra) # 80200c88 <mappages>
  memmove(mem, src, sz);
    80200f9e:	864a                	mv	a2,s2
    80200fa0:	85ce                	mv	a1,s3
    80200fa2:	8526                	mv	a0,s1
    80200fa4:	00000097          	auipc	ra,0x0
    80200fa8:	842080e7          	jalr	-1982(ra) # 802007e6 <memmove>
  // for (int i = 0; i < sz; i ++) {
  //   printf("[uvminit]mem: %p, %x\n", mem + i, mem[i]);
  // }
}
    80200fac:	70e2                	ld	ra,56(sp)
    80200fae:	7442                	ld	s0,48(sp)
    80200fb0:	74a2                	ld	s1,40(sp)
    80200fb2:	7902                	ld	s2,32(sp)
    80200fb4:	69e2                	ld	s3,24(sp)
    80200fb6:	6a42                	ld	s4,16(sp)
    80200fb8:	6aa2                	ld	s5,8(sp)
    80200fba:	6121                	addi	sp,sp,64
    80200fbc:	8082                	ret
    panic("inituvm: more than a page");
    80200fbe:	00008517          	auipc	a0,0x8
    80200fc2:	4ba50513          	addi	a0,a0,1210 # 80209478 <etext+0x478>
    80200fc6:	fffff097          	auipc	ra,0xfffff
    80200fca:	17e080e7          	jalr	382(ra) # 80200144 <panic>

0000000080200fce <uvmdealloc>:
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, pagetable_t kpagetable, uint64 oldsz, uint64 newsz)
{
    80200fce:	7179                	addi	sp,sp,-48
    80200fd0:	f406                	sd	ra,40(sp)
    80200fd2:	f022                	sd	s0,32(sp)
    80200fd4:	e84a                	sd	s2,16(sp)
    80200fd6:	1800                	addi	s0,sp,48
  if(newsz >= oldsz)
    return oldsz;
    80200fd8:	8932                	mv	s2,a2
  if(newsz >= oldsz)
    80200fda:	02c6f463          	bgeu	a3,a2,80201002 <uvmdealloc+0x34>
    80200fde:	e44e                	sd	s3,8(sp)
    80200fe0:	e052                	sd	s4,0(sp)
    80200fe2:	89aa                	mv	s3,a0
    80200fe4:	852e                	mv	a0,a1
    80200fe6:	8936                	mv	s2,a3

  if(PGROUNDUP(newsz) < PGROUNDUP(oldsz)){
    80200fe8:	6785                	lui	a5,0x1
    80200fea:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80200fec:	00f68a33          	add	s4,a3,a5
    80200ff0:	777d                	lui	a4,0xfffff
    80200ff2:	00ea7a33          	and	s4,s4,a4
    80200ff6:	963e                	add	a2,a2,a5
    80200ff8:	8e79                	and	a2,a2,a4
    80200ffa:	00ca6a63          	bltu	s4,a2,8020100e <uvmdealloc+0x40>
    80200ffe:	69a2                	ld	s3,8(sp)
    80201000:	6a02                	ld	s4,0(sp)
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
}
    80201002:	854a                	mv	a0,s2
    80201004:	70a2                	ld	ra,40(sp)
    80201006:	7402                	ld	s0,32(sp)
    80201008:	6942                	ld	s2,16(sp)
    8020100a:	6145                	addi	sp,sp,48
    8020100c:	8082                	ret
    8020100e:	ec26                	sd	s1,24(sp)
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    80201010:	414604b3          	sub	s1,a2,s4
    80201014:	80b1                	srli	s1,s1,0xc
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    80201016:	2481                	sext.w	s1,s1
    80201018:	4681                	li	a3,0
    8020101a:	8626                	mv	a2,s1
    8020101c:	85d2                	mv	a1,s4
    8020101e:	00000097          	auipc	ra,0x0
    80201022:	e24080e7          	jalr	-476(ra) # 80200e42 <vmunmap>
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    80201026:	4685                	li	a3,1
    80201028:	8626                	mv	a2,s1
    8020102a:	85d2                	mv	a1,s4
    8020102c:	854e                	mv	a0,s3
    8020102e:	00000097          	auipc	ra,0x0
    80201032:	e14080e7          	jalr	-492(ra) # 80200e42 <vmunmap>
    80201036:	64e2                	ld	s1,24(sp)
    80201038:	69a2                	ld	s3,8(sp)
    8020103a:	6a02                	ld	s4,0(sp)
    8020103c:	b7d9                	j	80201002 <uvmdealloc+0x34>

000000008020103e <uvmalloc>:
  if(newsz < oldsz)
    8020103e:	0ec6ed63          	bltu	a3,a2,80201138 <uvmalloc+0xfa>
{
    80201042:	7139                	addi	sp,sp,-64
    80201044:	fc06                	sd	ra,56(sp)
    80201046:	f822                	sd	s0,48(sp)
    80201048:	ec4e                	sd	s3,24(sp)
    8020104a:	e852                	sd	s4,16(sp)
    8020104c:	e456                	sd	s5,8(sp)
    8020104e:	e05a                	sd	s6,0(sp)
    80201050:	0080                	addi	s0,sp,64
    80201052:	8a2a                	mv	s4,a0
    80201054:	8aae                	mv	s5,a1
    80201056:	8b36                	mv	s6,a3
  oldsz = PGROUNDUP(oldsz);
    80201058:	6785                	lui	a5,0x1
    8020105a:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    8020105c:	963e                	add	a2,a2,a5
    8020105e:	77fd                	lui	a5,0xfffff
    80201060:	00f679b3          	and	s3,a2,a5
  for(a = oldsz; a < newsz; a += PGSIZE){
    80201064:	0cd9fc63          	bgeu	s3,a3,8020113c <uvmalloc+0xfe>
    80201068:	f426                	sd	s1,40(sp)
    8020106a:	f04a                	sd	s2,32(sp)
    8020106c:	894e                	mv	s2,s3
    mem = kalloc();
    8020106e:	fffff097          	auipc	ra,0xfffff
    80201072:	514080e7          	jalr	1300(ra) # 80200582 <kalloc>
    80201076:	84aa                	mv	s1,a0
    if(mem == NULL){
    80201078:	c139                	beqz	a0,802010be <uvmalloc+0x80>
    memset(mem, 0, PGSIZE);
    8020107a:	6605                	lui	a2,0x1
    8020107c:	4581                	li	a1,0
    8020107e:	fffff097          	auipc	ra,0xfffff
    80201082:	70c080e7          	jalr	1804(ra) # 8020078a <memset>
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R|PTE_U) != 0) {
    80201086:	4779                	li	a4,30
    80201088:	86a6                	mv	a3,s1
    8020108a:	6605                	lui	a2,0x1
    8020108c:	85ca                	mv	a1,s2
    8020108e:	8552                	mv	a0,s4
    80201090:	00000097          	auipc	ra,0x0
    80201094:	bf8080e7          	jalr	-1032(ra) # 80200c88 <mappages>
    80201098:	e531                	bnez	a0,802010e4 <uvmalloc+0xa6>
    if (mappages(kpagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R) != 0){
    8020109a:	4739                	li	a4,14
    8020109c:	86a6                	mv	a3,s1
    8020109e:	6605                	lui	a2,0x1
    802010a0:	85ca                	mv	a1,s2
    802010a2:	8556                	mv	a0,s5
    802010a4:	00000097          	auipc	ra,0x0
    802010a8:	be4080e7          	jalr	-1052(ra) # 80200c88 <mappages>
    802010ac:	ed29                	bnez	a0,80201106 <uvmalloc+0xc8>
  for(a = oldsz; a < newsz; a += PGSIZE){
    802010ae:	6785                	lui	a5,0x1
    802010b0:	993e                	add	s2,s2,a5
    802010b2:	fb696ee3          	bltu	s2,s6,8020106e <uvmalloc+0x30>
  return newsz;
    802010b6:	855a                	mv	a0,s6
    802010b8:	74a2                	ld	s1,40(sp)
    802010ba:	7902                	ld	s2,32(sp)
    802010bc:	a821                	j	802010d4 <uvmalloc+0x96>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    802010be:	86ce                	mv	a3,s3
    802010c0:	864a                	mv	a2,s2
    802010c2:	85d6                	mv	a1,s5
    802010c4:	8552                	mv	a0,s4
    802010c6:	00000097          	auipc	ra,0x0
    802010ca:	f08080e7          	jalr	-248(ra) # 80200fce <uvmdealloc>
      return 0;
    802010ce:	4501                	li	a0,0
    802010d0:	74a2                	ld	s1,40(sp)
    802010d2:	7902                	ld	s2,32(sp)
}
    802010d4:	70e2                	ld	ra,56(sp)
    802010d6:	7442                	ld	s0,48(sp)
    802010d8:	69e2                	ld	s3,24(sp)
    802010da:	6a42                	ld	s4,16(sp)
    802010dc:	6aa2                	ld	s5,8(sp)
    802010de:	6b02                	ld	s6,0(sp)
    802010e0:	6121                	addi	sp,sp,64
    802010e2:	8082                	ret
      kfree(mem);
    802010e4:	8526                	mv	a0,s1
    802010e6:	fffff097          	auipc	ra,0xfffff
    802010ea:	382080e7          	jalr	898(ra) # 80200468 <kfree>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    802010ee:	86ce                	mv	a3,s3
    802010f0:	864a                	mv	a2,s2
    802010f2:	85d6                	mv	a1,s5
    802010f4:	8552                	mv	a0,s4
    802010f6:	00000097          	auipc	ra,0x0
    802010fa:	ed8080e7          	jalr	-296(ra) # 80200fce <uvmdealloc>
      return 0;
    802010fe:	4501                	li	a0,0
    80201100:	74a2                	ld	s1,40(sp)
    80201102:	7902                	ld	s2,32(sp)
    80201104:	bfc1                	j	802010d4 <uvmalloc+0x96>
      int npages = (a - oldsz) / PGSIZE;
    80201106:	41390633          	sub	a2,s2,s3
    8020110a:	8231                	srli	a2,a2,0xc
    8020110c:	0006049b          	sext.w	s1,a2
      vmunmap(pagetable, oldsz, npages + 1, 1);   // plus the page allocated above.
    80201110:	4685                	li	a3,1
    80201112:	2605                	addiw	a2,a2,1 # 1001 <_entry-0x801fefff>
    80201114:	85ce                	mv	a1,s3
    80201116:	8552                	mv	a0,s4
    80201118:	00000097          	auipc	ra,0x0
    8020111c:	d2a080e7          	jalr	-726(ra) # 80200e42 <vmunmap>
      vmunmap(kpagetable, oldsz, npages, 0);
    80201120:	4681                	li	a3,0
    80201122:	8626                	mv	a2,s1
    80201124:	85ce                	mv	a1,s3
    80201126:	8556                	mv	a0,s5
    80201128:	00000097          	auipc	ra,0x0
    8020112c:	d1a080e7          	jalr	-742(ra) # 80200e42 <vmunmap>
      return 0;
    80201130:	4501                	li	a0,0
    80201132:	74a2                	ld	s1,40(sp)
    80201134:	7902                	ld	s2,32(sp)
    80201136:	bf79                	j	802010d4 <uvmalloc+0x96>
    return oldsz;
    80201138:	8532                	mv	a0,a2
}
    8020113a:	8082                	ret
  return newsz;
    8020113c:	8536                	mv	a0,a3
    8020113e:	bf59                	j	802010d4 <uvmalloc+0x96>

0000000080201140 <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    80201140:	7179                	addi	sp,sp,-48
    80201142:	f406                	sd	ra,40(sp)
    80201144:	f022                	sd	s0,32(sp)
    80201146:	ec26                	sd	s1,24(sp)
    80201148:	e84a                	sd	s2,16(sp)
    8020114a:	e44e                	sd	s3,8(sp)
    8020114c:	e052                	sd	s4,0(sp)
    8020114e:	1800                	addi	s0,sp,48
    80201150:	8a2a                	mv	s4,a0
  // there are 2^9 = 512 PTEs in a page table.
  for(int i = 0; i < 512; i++){
    80201152:	84aa                	mv	s1,a0
    80201154:	6905                	lui	s2,0x1
    80201156:	992a                	add	s2,s2,a0
    pte_t pte = pagetable[i];
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    80201158:	4985                	li	s3,1
    8020115a:	a829                	j	80201174 <freewalk+0x34>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
    8020115c:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    8020115e:	00c79513          	slli	a0,a5,0xc
    80201162:	00000097          	auipc	ra,0x0
    80201166:	fde080e7          	jalr	-34(ra) # 80201140 <freewalk>
      pagetable[i] = 0;
    8020116a:	0004b023          	sd	zero,0(s1)
  for(int i = 0; i < 512; i++){
    8020116e:	04a1                	addi	s1,s1,8
    80201170:	03248163          	beq	s1,s2,80201192 <freewalk+0x52>
    pte_t pte = pagetable[i];
    80201174:	609c                	ld	a5,0(s1)
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    80201176:	00f7f713          	andi	a4,a5,15
    8020117a:	ff3701e3          	beq	a4,s3,8020115c <freewalk+0x1c>
    } else if(pte & PTE_V){
    8020117e:	8b85                	andi	a5,a5,1
    80201180:	d7fd                	beqz	a5,8020116e <freewalk+0x2e>
      panic("freewalk: leaf");
    80201182:	00008517          	auipc	a0,0x8
    80201186:	31650513          	addi	a0,a0,790 # 80209498 <etext+0x498>
    8020118a:	fffff097          	auipc	ra,0xfffff
    8020118e:	fba080e7          	jalr	-70(ra) # 80200144 <panic>
    }
  }
  kfree((void*)pagetable);
    80201192:	8552                	mv	a0,s4
    80201194:	fffff097          	auipc	ra,0xfffff
    80201198:	2d4080e7          	jalr	724(ra) # 80200468 <kfree>
}
    8020119c:	70a2                	ld	ra,40(sp)
    8020119e:	7402                	ld	s0,32(sp)
    802011a0:	64e2                	ld	s1,24(sp)
    802011a2:	6942                	ld	s2,16(sp)
    802011a4:	69a2                	ld	s3,8(sp)
    802011a6:	6a02                	ld	s4,0(sp)
    802011a8:	6145                	addi	sp,sp,48
    802011aa:	8082                	ret

00000000802011ac <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    802011ac:	1101                	addi	sp,sp,-32
    802011ae:	ec06                	sd	ra,24(sp)
    802011b0:	e822                	sd	s0,16(sp)
    802011b2:	e426                	sd	s1,8(sp)
    802011b4:	1000                	addi	s0,sp,32
    802011b6:	84aa                	mv	s1,a0
  if(sz > 0)
    802011b8:	e999                	bnez	a1,802011ce <uvmfree+0x22>
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
  freewalk(pagetable);
    802011ba:	8526                	mv	a0,s1
    802011bc:	00000097          	auipc	ra,0x0
    802011c0:	f84080e7          	jalr	-124(ra) # 80201140 <freewalk>
}
    802011c4:	60e2                	ld	ra,24(sp)
    802011c6:	6442                	ld	s0,16(sp)
    802011c8:	64a2                	ld	s1,8(sp)
    802011ca:	6105                	addi	sp,sp,32
    802011cc:	8082                	ret
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
    802011ce:	6785                	lui	a5,0x1
    802011d0:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    802011d2:	95be                	add	a1,a1,a5
    802011d4:	4685                	li	a3,1
    802011d6:	00c5d613          	srli	a2,a1,0xc
    802011da:	4581                	li	a1,0
    802011dc:	00000097          	auipc	ra,0x0
    802011e0:	c66080e7          	jalr	-922(ra) # 80200e42 <vmunmap>
    802011e4:	bfd9                	j	802011ba <uvmfree+0xe>

00000000802011e6 <uvmcopy>:
  pte_t *pte;
  uint64 pa, i = 0, ki = 0;
  uint flags;
  char *mem;

  while (i < sz){
    802011e6:	10068863          	beqz	a3,802012f6 <uvmcopy+0x110>
{
    802011ea:	711d                	addi	sp,sp,-96
    802011ec:	ec86                	sd	ra,88(sp)
    802011ee:	e8a2                	sd	s0,80(sp)
    802011f0:	e4a6                	sd	s1,72(sp)
    802011f2:	e0ca                	sd	s2,64(sp)
    802011f4:	fc4e                	sd	s3,56(sp)
    802011f6:	f852                	sd	s4,48(sp)
    802011f8:	f456                	sd	s5,40(sp)
    802011fa:	f05a                	sd	s6,32(sp)
    802011fc:	ec5e                	sd	s7,24(sp)
    802011fe:	e862                	sd	s8,16(sp)
    80201200:	e466                	sd	s9,8(sp)
    80201202:	1080                	addi	s0,sp,96
    80201204:	8baa                	mv	s7,a0
    80201206:	8a2e                	mv	s4,a1
    80201208:	8b32                	mv	s6,a2
    8020120a:	8ab6                	mv	s5,a3
  uint64 pa, i = 0, ki = 0;
    8020120c:	4981                	li	s3,0
    8020120e:	a011                	j	80201212 <uvmcopy+0x2c>
    80201210:	89a6                	mv	s3,s1
    if((pte = walk(old, i, 0)) == NULL)
    80201212:	4601                	li	a2,0
    80201214:	85ce                	mv	a1,s3
    80201216:	855e                	mv	a0,s7
    80201218:	00000097          	auipc	ra,0x0
    8020121c:	910080e7          	jalr	-1776(ra) # 80200b28 <walk>
    80201220:	c13d                	beqz	a0,80201286 <uvmcopy+0xa0>
      panic("uvmcopy: pte should exist");
    if((*pte & PTE_V) == 0)
    80201222:	6118                	ld	a4,0(a0)
    80201224:	00177793          	andi	a5,a4,1
    80201228:	c7bd                	beqz	a5,80201296 <uvmcopy+0xb0>
      panic("uvmcopy: page not present");
    pa = PTE2PA(*pte);
    8020122a:	00a75593          	srli	a1,a4,0xa
    8020122e:	00c59c93          	slli	s9,a1,0xc
    flags = PTE_FLAGS(*pte);
    80201232:	00070c1b          	sext.w	s8,a4
    80201236:	3ff77493          	andi	s1,a4,1023
    if((mem = kalloc()) == NULL)
    8020123a:	fffff097          	auipc	ra,0xfffff
    8020123e:	348080e7          	jalr	840(ra) # 80200582 <kalloc>
    80201242:	892a                	mv	s2,a0
    80201244:	c925                	beqz	a0,802012b4 <uvmcopy+0xce>
      goto err;
    memmove(mem, (char*)pa, PGSIZE);
    80201246:	6605                	lui	a2,0x1
    80201248:	85e6                	mv	a1,s9
    8020124a:	fffff097          	auipc	ra,0xfffff
    8020124e:	59c080e7          	jalr	1436(ra) # 802007e6 <memmove>
    if(mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    80201252:	8726                	mv	a4,s1
    80201254:	86ca                	mv	a3,s2
    80201256:	6605                	lui	a2,0x1
    80201258:	85ce                	mv	a1,s3
    8020125a:	8552                	mv	a0,s4
    8020125c:	00000097          	auipc	ra,0x0
    80201260:	a2c080e7          	jalr	-1492(ra) # 80200c88 <mappages>
    80201264:	e129                	bnez	a0,802012a6 <uvmcopy+0xc0>
      kfree(mem);
      goto err;
    }
    i += PGSIZE;
    80201266:	6485                	lui	s1,0x1
    80201268:	94ce                	add	s1,s1,s3
    if(mappages(knew, ki, PGSIZE, (uint64)mem, flags & ~PTE_U) != 0){
    8020126a:	3efc7713          	andi	a4,s8,1007
    8020126e:	86ca                	mv	a3,s2
    80201270:	6605                	lui	a2,0x1
    80201272:	85ce                	mv	a1,s3
    80201274:	855a                	mv	a0,s6
    80201276:	00000097          	auipc	ra,0x0
    8020127a:	a12080e7          	jalr	-1518(ra) # 80200c88 <mappages>
    8020127e:	ed05                	bnez	a0,802012b6 <uvmcopy+0xd0>
  while (i < sz){
    80201280:	f954e8e3          	bltu	s1,s5,80201210 <uvmcopy+0x2a>
    80201284:	a8a1                	j	802012dc <uvmcopy+0xf6>
      panic("uvmcopy: pte should exist");
    80201286:	00008517          	auipc	a0,0x8
    8020128a:	22250513          	addi	a0,a0,546 # 802094a8 <etext+0x4a8>
    8020128e:	fffff097          	auipc	ra,0xfffff
    80201292:	eb6080e7          	jalr	-330(ra) # 80200144 <panic>
      panic("uvmcopy: page not present");
    80201296:	00008517          	auipc	a0,0x8
    8020129a:	23250513          	addi	a0,a0,562 # 802094c8 <etext+0x4c8>
    8020129e:	fffff097          	auipc	ra,0xfffff
    802012a2:	ea6080e7          	jalr	-346(ra) # 80200144 <panic>
      kfree(mem);
    802012a6:	854a                	mv	a0,s2
    802012a8:	fffff097          	auipc	ra,0xfffff
    802012ac:	1c0080e7          	jalr	448(ra) # 80200468 <kfree>
      goto err;
    802012b0:	84ce                	mv	s1,s3
    802012b2:	a011                	j	802012b6 <uvmcopy+0xd0>
    802012b4:	84ce                	mv	s1,s3
    ki += PGSIZE;
  }
  return 0;

 err:
  vmunmap(knew, 0, ki / PGSIZE, 0);
    802012b6:	4681                	li	a3,0
    802012b8:	00c9d613          	srli	a2,s3,0xc
    802012bc:	4581                	li	a1,0
    802012be:	855a                	mv	a0,s6
    802012c0:	00000097          	auipc	ra,0x0
    802012c4:	b82080e7          	jalr	-1150(ra) # 80200e42 <vmunmap>
  vmunmap(new, 0, i / PGSIZE, 1);
    802012c8:	4685                	li	a3,1
    802012ca:	00c4d613          	srli	a2,s1,0xc
    802012ce:	4581                	li	a1,0
    802012d0:	8552                	mv	a0,s4
    802012d2:	00000097          	auipc	ra,0x0
    802012d6:	b70080e7          	jalr	-1168(ra) # 80200e42 <vmunmap>
  return -1;
    802012da:	557d                	li	a0,-1
}
    802012dc:	60e6                	ld	ra,88(sp)
    802012de:	6446                	ld	s0,80(sp)
    802012e0:	64a6                	ld	s1,72(sp)
    802012e2:	6906                	ld	s2,64(sp)
    802012e4:	79e2                	ld	s3,56(sp)
    802012e6:	7a42                	ld	s4,48(sp)
    802012e8:	7aa2                	ld	s5,40(sp)
    802012ea:	7b02                	ld	s6,32(sp)
    802012ec:	6be2                	ld	s7,24(sp)
    802012ee:	6c42                	ld	s8,16(sp)
    802012f0:	6ca2                	ld	s9,8(sp)
    802012f2:	6125                	addi	sp,sp,96
    802012f4:	8082                	ret
  return 0;
    802012f6:	4501                	li	a0,0
}
    802012f8:	8082                	ret

00000000802012fa <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    802012fa:	1141                	addi	sp,sp,-16
    802012fc:	e406                	sd	ra,8(sp)
    802012fe:	e022                	sd	s0,0(sp)
    80201300:	0800                	addi	s0,sp,16
  pte_t *pte;
  
  pte = walk(pagetable, va, 0);
    80201302:	4601                	li	a2,0
    80201304:	00000097          	auipc	ra,0x0
    80201308:	824080e7          	jalr	-2012(ra) # 80200b28 <walk>
  if(pte == NULL)
    8020130c:	c901                	beqz	a0,8020131c <uvmclear+0x22>
    panic("uvmclear");
  *pte &= ~PTE_U;
    8020130e:	611c                	ld	a5,0(a0)
    80201310:	9bbd                	andi	a5,a5,-17
    80201312:	e11c                	sd	a5,0(a0)
}
    80201314:	60a2                	ld	ra,8(sp)
    80201316:	6402                	ld	s0,0(sp)
    80201318:	0141                	addi	sp,sp,16
    8020131a:	8082                	ret
    panic("uvmclear");
    8020131c:	00008517          	auipc	a0,0x8
    80201320:	1cc50513          	addi	a0,a0,460 # 802094e8 <etext+0x4e8>
    80201324:	fffff097          	auipc	ra,0xfffff
    80201328:	e20080e7          	jalr	-480(ra) # 80200144 <panic>

000000008020132c <copyout>:
int
copyout(pagetable_t pagetable, uint64 dstva, char *src, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    8020132c:	c6bd                	beqz	a3,8020139a <copyout+0x6e>
{
    8020132e:	715d                	addi	sp,sp,-80
    80201330:	e486                	sd	ra,72(sp)
    80201332:	e0a2                	sd	s0,64(sp)
    80201334:	fc26                	sd	s1,56(sp)
    80201336:	f84a                	sd	s2,48(sp)
    80201338:	f44e                	sd	s3,40(sp)
    8020133a:	f052                	sd	s4,32(sp)
    8020133c:	ec56                	sd	s5,24(sp)
    8020133e:	e85a                	sd	s6,16(sp)
    80201340:	e45e                	sd	s7,8(sp)
    80201342:	e062                	sd	s8,0(sp)
    80201344:	0880                	addi	s0,sp,80
    80201346:	8b2a                	mv	s6,a0
    80201348:	8c2e                	mv	s8,a1
    8020134a:	8a32                	mv	s4,a2
    8020134c:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(dstva);
    8020134e:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (dstva - va0);
    80201350:	6a85                	lui	s5,0x1
    80201352:	a015                	j	80201376 <copyout+0x4a>
    if(n > len)
      n = len;
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    80201354:	9562                	add	a0,a0,s8
    80201356:	0004861b          	sext.w	a2,s1
    8020135a:	85d2                	mv	a1,s4
    8020135c:	41250533          	sub	a0,a0,s2
    80201360:	fffff097          	auipc	ra,0xfffff
    80201364:	486080e7          	jalr	1158(ra) # 802007e6 <memmove>

    len -= n;
    80201368:	409989b3          	sub	s3,s3,s1
    src += n;
    8020136c:	9a26                	add	s4,s4,s1
    dstva = va0 + PGSIZE;
    8020136e:	01590c33          	add	s8,s2,s5
  while(len > 0){
    80201372:	02098263          	beqz	s3,80201396 <copyout+0x6a>
    va0 = PGROUNDDOWN(dstva);
    80201376:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    8020137a:	85ca                	mv	a1,s2
    8020137c:	855a                	mv	a0,s6
    8020137e:	00000097          	auipc	ra,0x0
    80201382:	850080e7          	jalr	-1968(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    80201386:	cd01                	beqz	a0,8020139e <copyout+0x72>
    n = PGSIZE - (dstva - va0);
    80201388:	418904b3          	sub	s1,s2,s8
    8020138c:	94d6                	add	s1,s1,s5
    if(n > len)
    8020138e:	fc99f3e3          	bgeu	s3,s1,80201354 <copyout+0x28>
    80201392:	84ce                	mv	s1,s3
    80201394:	b7c1                	j	80201354 <copyout+0x28>
  }
  return 0;
    80201396:	4501                	li	a0,0
    80201398:	a021                	j	802013a0 <copyout+0x74>
    8020139a:	4501                	li	a0,0
}
    8020139c:	8082                	ret
      return -1;
    8020139e:	557d                	li	a0,-1
}
    802013a0:	60a6                	ld	ra,72(sp)
    802013a2:	6406                	ld	s0,64(sp)
    802013a4:	74e2                	ld	s1,56(sp)
    802013a6:	7942                	ld	s2,48(sp)
    802013a8:	79a2                	ld	s3,40(sp)
    802013aa:	7a02                	ld	s4,32(sp)
    802013ac:	6ae2                	ld	s5,24(sp)
    802013ae:	6b42                	ld	s6,16(sp)
    802013b0:	6ba2                	ld	s7,8(sp)
    802013b2:	6c02                	ld	s8,0(sp)
    802013b4:	6161                	addi	sp,sp,80
    802013b6:	8082                	ret

00000000802013b8 <copyout2>:

int
copyout2(uint64 dstva, char *src, uint64 len)
{
    802013b8:	7179                	addi	sp,sp,-48
    802013ba:	f406                	sd	ra,40(sp)
    802013bc:	f022                	sd	s0,32(sp)
    802013be:	ec26                	sd	s1,24(sp)
    802013c0:	e84a                	sd	s2,16(sp)
    802013c2:	e44e                	sd	s3,8(sp)
    802013c4:	1800                	addi	s0,sp,48
    802013c6:	84aa                	mv	s1,a0
    802013c8:	89ae                	mv	s3,a1
    802013ca:	8932                	mv	s2,a2
  uint64 sz = myproc()->sz;
    802013cc:	00000097          	auipc	ra,0x0
    802013d0:	6c2080e7          	jalr	1730(ra) # 80201a8e <myproc>
    802013d4:	653c                	ld	a5,72(a0)
  if (dstva + len > sz || dstva >= sz) {
    802013d6:	01248733          	add	a4,s1,s2
    802013da:	02e7e463          	bltu	a5,a4,80201402 <copyout2+0x4a>
    802013de:	02f4f463          	bgeu	s1,a5,80201406 <copyout2+0x4e>
    return -1;
  }
  memmove((void *)dstva, src, len);
    802013e2:	0009061b          	sext.w	a2,s2
    802013e6:	85ce                	mv	a1,s3
    802013e8:	8526                	mv	a0,s1
    802013ea:	fffff097          	auipc	ra,0xfffff
    802013ee:	3fc080e7          	jalr	1020(ra) # 802007e6 <memmove>
  return 0;
    802013f2:	4501                	li	a0,0
}
    802013f4:	70a2                	ld	ra,40(sp)
    802013f6:	7402                	ld	s0,32(sp)
    802013f8:	64e2                	ld	s1,24(sp)
    802013fa:	6942                	ld	s2,16(sp)
    802013fc:	69a2                	ld	s3,8(sp)
    802013fe:	6145                	addi	sp,sp,48
    80201400:	8082                	ret
    return -1;
    80201402:	557d                	li	a0,-1
    80201404:	bfc5                	j	802013f4 <copyout2+0x3c>
    80201406:	557d                	li	a0,-1
    80201408:	b7f5                	j	802013f4 <copyout2+0x3c>

000000008020140a <copyin>:
int
copyin(pagetable_t pagetable, char *dst, uint64 srcva, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    8020140a:	caa5                	beqz	a3,8020147a <copyin+0x70>
{
    8020140c:	715d                	addi	sp,sp,-80
    8020140e:	e486                	sd	ra,72(sp)
    80201410:	e0a2                	sd	s0,64(sp)
    80201412:	fc26                	sd	s1,56(sp)
    80201414:	f84a                	sd	s2,48(sp)
    80201416:	f44e                	sd	s3,40(sp)
    80201418:	f052                	sd	s4,32(sp)
    8020141a:	ec56                	sd	s5,24(sp)
    8020141c:	e85a                	sd	s6,16(sp)
    8020141e:	e45e                	sd	s7,8(sp)
    80201420:	e062                	sd	s8,0(sp)
    80201422:	0880                	addi	s0,sp,80
    80201424:	8b2a                	mv	s6,a0
    80201426:	8a2e                	mv	s4,a1
    80201428:	8c32                	mv	s8,a2
    8020142a:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(srcva);
    8020142c:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    8020142e:	6a85                	lui	s5,0x1
    80201430:	a01d                	j	80201456 <copyin+0x4c>
    if(n > len)
      n = len;
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    80201432:	018505b3          	add	a1,a0,s8
    80201436:	0004861b          	sext.w	a2,s1
    8020143a:	412585b3          	sub	a1,a1,s2
    8020143e:	8552                	mv	a0,s4
    80201440:	fffff097          	auipc	ra,0xfffff
    80201444:	3a6080e7          	jalr	934(ra) # 802007e6 <memmove>

    len -= n;
    80201448:	409989b3          	sub	s3,s3,s1
    dst += n;
    8020144c:	9a26                	add	s4,s4,s1
    srcva = va0 + PGSIZE;
    8020144e:	01590c33          	add	s8,s2,s5
  while(len > 0){
    80201452:	02098263          	beqz	s3,80201476 <copyin+0x6c>
    va0 = PGROUNDDOWN(srcva);
    80201456:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    8020145a:	85ca                	mv	a1,s2
    8020145c:	855a                	mv	a0,s6
    8020145e:	fffff097          	auipc	ra,0xfffff
    80201462:	770080e7          	jalr	1904(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    80201466:	cd01                	beqz	a0,8020147e <copyin+0x74>
    n = PGSIZE - (srcva - va0);
    80201468:	418904b3          	sub	s1,s2,s8
    8020146c:	94d6                	add	s1,s1,s5
    if(n > len)
    8020146e:	fc99f2e3          	bgeu	s3,s1,80201432 <copyin+0x28>
    80201472:	84ce                	mv	s1,s3
    80201474:	bf7d                	j	80201432 <copyin+0x28>
  }
  return 0;
    80201476:	4501                	li	a0,0
    80201478:	a021                	j	80201480 <copyin+0x76>
    8020147a:	4501                	li	a0,0
}
    8020147c:	8082                	ret
      return -1;
    8020147e:	557d                	li	a0,-1
}
    80201480:	60a6                	ld	ra,72(sp)
    80201482:	6406                	ld	s0,64(sp)
    80201484:	74e2                	ld	s1,56(sp)
    80201486:	7942                	ld	s2,48(sp)
    80201488:	79a2                	ld	s3,40(sp)
    8020148a:	7a02                	ld	s4,32(sp)
    8020148c:	6ae2                	ld	s5,24(sp)
    8020148e:	6b42                	ld	s6,16(sp)
    80201490:	6ba2                	ld	s7,8(sp)
    80201492:	6c02                	ld	s8,0(sp)
    80201494:	6161                	addi	sp,sp,80
    80201496:	8082                	ret

0000000080201498 <copyin2>:

int
copyin2(char *dst, uint64 srcva, uint64 len)
{
    80201498:	7179                	addi	sp,sp,-48
    8020149a:	f406                	sd	ra,40(sp)
    8020149c:	f022                	sd	s0,32(sp)
    8020149e:	ec26                	sd	s1,24(sp)
    802014a0:	e84a                	sd	s2,16(sp)
    802014a2:	e44e                	sd	s3,8(sp)
    802014a4:	1800                	addi	s0,sp,48
    802014a6:	89aa                	mv	s3,a0
    802014a8:	84ae                	mv	s1,a1
    802014aa:	8932                	mv	s2,a2
  uint64 sz = myproc()->sz;
    802014ac:	00000097          	auipc	ra,0x0
    802014b0:	5e2080e7          	jalr	1506(ra) # 80201a8e <myproc>
    802014b4:	653c                	ld	a5,72(a0)
  if (srcva + len > sz || srcva >= sz) {
    802014b6:	01248733          	add	a4,s1,s2
    802014ba:	02e7e463          	bltu	a5,a4,802014e2 <copyin2+0x4a>
    802014be:	02f4f463          	bgeu	s1,a5,802014e6 <copyin2+0x4e>
    return -1;
  }
  memmove(dst, (void *)srcva, len);
    802014c2:	0009061b          	sext.w	a2,s2
    802014c6:	85a6                	mv	a1,s1
    802014c8:	854e                	mv	a0,s3
    802014ca:	fffff097          	auipc	ra,0xfffff
    802014ce:	31c080e7          	jalr	796(ra) # 802007e6 <memmove>
  return 0;
    802014d2:	4501                	li	a0,0
}
    802014d4:	70a2                	ld	ra,40(sp)
    802014d6:	7402                	ld	s0,32(sp)
    802014d8:	64e2                	ld	s1,24(sp)
    802014da:	6942                	ld	s2,16(sp)
    802014dc:	69a2                	ld	s3,8(sp)
    802014de:	6145                	addi	sp,sp,48
    802014e0:	8082                	ret
    return -1;
    802014e2:	557d                	li	a0,-1
    802014e4:	bfc5                	j	802014d4 <copyin2+0x3c>
    802014e6:	557d                	li	a0,-1
    802014e8:	b7f5                	j	802014d4 <copyin2+0x3c>

00000000802014ea <copyinstr>:
copyinstr(pagetable_t pagetable, char *dst, uint64 srcva, uint64 max)
{
  uint64 n, va0, pa0;
  int got_null = 0;

  while(got_null == 0 && max > 0){
    802014ea:	cacd                	beqz	a3,8020159c <copyinstr+0xb2>
{
    802014ec:	715d                	addi	sp,sp,-80
    802014ee:	e486                	sd	ra,72(sp)
    802014f0:	e0a2                	sd	s0,64(sp)
    802014f2:	fc26                	sd	s1,56(sp)
    802014f4:	f84a                	sd	s2,48(sp)
    802014f6:	f44e                	sd	s3,40(sp)
    802014f8:	f052                	sd	s4,32(sp)
    802014fa:	ec56                	sd	s5,24(sp)
    802014fc:	e85a                	sd	s6,16(sp)
    802014fe:	e45e                	sd	s7,8(sp)
    80201500:	0880                	addi	s0,sp,80
    80201502:	8a2a                	mv	s4,a0
    80201504:	8b2e                	mv	s6,a1
    80201506:	8bb2                	mv	s7,a2
    80201508:	8936                	mv	s2,a3
    va0 = PGROUNDDOWN(srcva);
    8020150a:	7afd                	lui	s5,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    8020150c:	6985                	lui	s3,0x1
    8020150e:	a825                	j	80201546 <copyinstr+0x5c>
      n = max;

    char *p = (char *) (pa0 + (srcva - va0));
    while(n > 0){
      if(*p == '\0'){
        *dst = '\0';
    80201510:	00078023          	sb	zero,0(a5)
    80201514:	4785                	li	a5,1
      dst++;
    }

    srcva = va0 + PGSIZE;
  }
  if(got_null){
    80201516:	37fd                	addiw	a5,a5,-1
    80201518:	0007851b          	sext.w	a0,a5
    return 0;
  } else {
    return -1;
  }
}
    8020151c:	60a6                	ld	ra,72(sp)
    8020151e:	6406                	ld	s0,64(sp)
    80201520:	74e2                	ld	s1,56(sp)
    80201522:	7942                	ld	s2,48(sp)
    80201524:	79a2                	ld	s3,40(sp)
    80201526:	7a02                	ld	s4,32(sp)
    80201528:	6ae2                	ld	s5,24(sp)
    8020152a:	6b42                	ld	s6,16(sp)
    8020152c:	6ba2                	ld	s7,8(sp)
    8020152e:	6161                	addi	sp,sp,80
    80201530:	8082                	ret
    80201532:	fff90713          	addi	a4,s2,-1 # fff <_entry-0x801ff001>
    80201536:	9742                	add	a4,a4,a6
      --max;
    80201538:	40b70933          	sub	s2,a4,a1
    srcva = va0 + PGSIZE;
    8020153c:	01348bb3          	add	s7,s1,s3
  while(got_null == 0 && max > 0){
    80201540:	04e58663          	beq	a1,a4,8020158c <copyinstr+0xa2>
{
    80201544:	8b3e                	mv	s6,a5
    va0 = PGROUNDDOWN(srcva);
    80201546:	015bf4b3          	and	s1,s7,s5
    pa0 = walkaddr(pagetable, va0);
    8020154a:	85a6                	mv	a1,s1
    8020154c:	8552                	mv	a0,s4
    8020154e:	fffff097          	auipc	ra,0xfffff
    80201552:	680080e7          	jalr	1664(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    80201556:	cd0d                	beqz	a0,80201590 <copyinstr+0xa6>
    n = PGSIZE - (srcva - va0);
    80201558:	417486b3          	sub	a3,s1,s7
    8020155c:	96ce                	add	a3,a3,s3
    if(n > max)
    8020155e:	00d97363          	bgeu	s2,a3,80201564 <copyinstr+0x7a>
    80201562:	86ca                	mv	a3,s2
    char *p = (char *) (pa0 + (srcva - va0));
    80201564:	955e                	add	a0,a0,s7
    80201566:	8d05                	sub	a0,a0,s1
    while(n > 0){
    80201568:	c695                	beqz	a3,80201594 <copyinstr+0xaa>
    8020156a:	87da                	mv	a5,s6
    8020156c:	885a                	mv	a6,s6
      if(*p == '\0'){
    8020156e:	41650633          	sub	a2,a0,s6
    while(n > 0){
    80201572:	96da                	add	a3,a3,s6
    80201574:	85be                	mv	a1,a5
      if(*p == '\0'){
    80201576:	00f60733          	add	a4,a2,a5
    8020157a:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdd6000>
    8020157e:	db49                	beqz	a4,80201510 <copyinstr+0x26>
        *dst = *p;
    80201580:	00e78023          	sb	a4,0(a5)
      dst++;
    80201584:	0785                	addi	a5,a5,1
    while(n > 0){
    80201586:	fed797e3          	bne	a5,a3,80201574 <copyinstr+0x8a>
    8020158a:	b765                	j	80201532 <copyinstr+0x48>
    8020158c:	4781                	li	a5,0
    8020158e:	b761                	j	80201516 <copyinstr+0x2c>
      return -1;
    80201590:	557d                	li	a0,-1
    80201592:	b769                	j	8020151c <copyinstr+0x32>
    srcva = va0 + PGSIZE;
    80201594:	6b85                	lui	s7,0x1
    80201596:	9ba6                	add	s7,s7,s1
    80201598:	87da                	mv	a5,s6
    8020159a:	b76d                	j	80201544 <copyinstr+0x5a>
  int got_null = 0;
    8020159c:	4781                	li	a5,0
  if(got_null){
    8020159e:	37fd                	addiw	a5,a5,-1
    802015a0:	0007851b          	sext.w	a0,a5
}
    802015a4:	8082                	ret

00000000802015a6 <copyinstr2>:

int
copyinstr2(char *dst, uint64 srcva, uint64 max)
{
    802015a6:	7179                	addi	sp,sp,-48
    802015a8:	f406                	sd	ra,40(sp)
    802015aa:	f022                	sd	s0,32(sp)
    802015ac:	ec26                	sd	s1,24(sp)
    802015ae:	e84a                	sd	s2,16(sp)
    802015b0:	e44e                	sd	s3,8(sp)
    802015b2:	1800                	addi	s0,sp,48
    802015b4:	89aa                	mv	s3,a0
    802015b6:	84ae                	mv	s1,a1
    802015b8:	8932                	mv	s2,a2
  int got_null = 0;
  uint64 sz = myproc()->sz;
    802015ba:	00000097          	auipc	ra,0x0
    802015be:	4d4080e7          	jalr	1236(ra) # 80201a8e <myproc>
    802015c2:	6534                	ld	a3,72(a0)
  while(srcva < sz && max > 0){
    802015c4:	04d4f363          	bgeu	s1,a3,8020160a <copyinstr2+0x64>
    802015c8:	04090363          	beqz	s2,8020160e <copyinstr2+0x68>
    802015cc:	01298633          	add	a2,s3,s2
    802015d0:	8e85                	sub	a3,a3,s1
    802015d2:	96ce                	add	a3,a3,s3
    802015d4:	87ce                	mv	a5,s3
    char *p = (char *)srcva;
    802015d6:	413485b3          	sub	a1,s1,s3
    if(*p == '\0'){
    802015da:	00b78733          	add	a4,a5,a1
    802015de:	00074703          	lbu	a4,0(a4)
    802015e2:	cb11                	beqz	a4,802015f6 <copyinstr2+0x50>
      *dst = '\0';
      got_null = 1;
      break;
    } else {
      *dst = *p;
    802015e4:	00e78023          	sb	a4,0(a5)
    }
    --max;
    srcva++;
    dst++;
    802015e8:	0785                	addi	a5,a5,1
  while(srcva < sz && max > 0){
    802015ea:	02d78463          	beq	a5,a3,80201612 <copyinstr2+0x6c>
    802015ee:	fec796e3          	bne	a5,a2,802015da <copyinstr2+0x34>
  }
  if(got_null){
    return 0;
  } else {
    return -1;
    802015f2:	557d                	li	a0,-1
    802015f4:	a021                	j	802015fc <copyinstr2+0x56>
      *dst = '\0';
    802015f6:	00078023          	sb	zero,0(a5)
    return 0;
    802015fa:	4501                	li	a0,0
  }
}
    802015fc:	70a2                	ld	ra,40(sp)
    802015fe:	7402                	ld	s0,32(sp)
    80201600:	64e2                	ld	s1,24(sp)
    80201602:	6942                	ld	s2,16(sp)
    80201604:	69a2                	ld	s3,8(sp)
    80201606:	6145                	addi	sp,sp,48
    80201608:	8082                	ret
    return -1;
    8020160a:	557d                	li	a0,-1
    8020160c:	bfc5                	j	802015fc <copyinstr2+0x56>
    8020160e:	557d                	li	a0,-1
    80201610:	b7f5                	j	802015fc <copyinstr2+0x56>
    80201612:	557d                	li	a0,-1
    80201614:	b7e5                	j	802015fc <copyinstr2+0x56>

0000000080201616 <kfreewalk>:
}

// only free page table, not physical pages
void
kfreewalk(pagetable_t kpt)
{
    80201616:	7179                	addi	sp,sp,-48
    80201618:	f406                	sd	ra,40(sp)
    8020161a:	f022                	sd	s0,32(sp)
    8020161c:	ec26                	sd	s1,24(sp)
    8020161e:	e84a                	sd	s2,16(sp)
    80201620:	e44e                	sd	s3,8(sp)
    80201622:	e052                	sd	s4,0(sp)
    80201624:	1800                	addi	s0,sp,48
    80201626:	8a2a                	mv	s4,a0
  for (int i = 0; i < 512; i++) {
    80201628:	84aa                	mv	s1,a0
    8020162a:	6905                	lui	s2,0x1
    8020162c:	992a                	add	s2,s2,a0
    pte_t pte = kpt[i];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020162e:	4985                	li	s3,1
    80201630:	a829                	j	8020164a <kfreewalk+0x34>
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201632:	83a9                	srli	a5,a5,0xa
    80201634:	00c79513          	slli	a0,a5,0xc
    80201638:	00000097          	auipc	ra,0x0
    8020163c:	fde080e7          	jalr	-34(ra) # 80201616 <kfreewalk>
      kpt[i] = 0;
    80201640:	0004b023          	sd	zero,0(s1) # 1000 <_entry-0x801ff000>
  for (int i = 0; i < 512; i++) {
    80201644:	04a1                	addi	s1,s1,8
    80201646:	01248963          	beq	s1,s2,80201658 <kfreewalk+0x42>
    pte_t pte = kpt[i];
    8020164a:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020164c:	00f7f713          	andi	a4,a5,15
    80201650:	ff3701e3          	beq	a4,s3,80201632 <kfreewalk+0x1c>
    } else if (pte & PTE_V) {
    80201654:	8b85                	andi	a5,a5,1
    80201656:	d7fd                	beqz	a5,80201644 <kfreewalk+0x2e>
      break;
    }
  }
  kfree((void *) kpt);
    80201658:	8552                	mv	a0,s4
    8020165a:	fffff097          	auipc	ra,0xfffff
    8020165e:	e0e080e7          	jalr	-498(ra) # 80200468 <kfree>
}
    80201662:	70a2                	ld	ra,40(sp)
    80201664:	7402                	ld	s0,32(sp)
    80201666:	64e2                	ld	s1,24(sp)
    80201668:	6942                	ld	s2,16(sp)
    8020166a:	69a2                	ld	s3,8(sp)
    8020166c:	6a02                	ld	s4,0(sp)
    8020166e:	6145                	addi	sp,sp,48
    80201670:	8082                	ret

0000000080201672 <kvmfreeusr>:

void
kvmfreeusr(pagetable_t kpt)
{
    80201672:	1101                	addi	sp,sp,-32
    80201674:	ec06                	sd	ra,24(sp)
    80201676:	e822                	sd	s0,16(sp)
    80201678:	e426                	sd	s1,8(sp)
    8020167a:	1000                	addi	s0,sp,32
    8020167c:	84aa                	mv	s1,a0
  pte_t pte;
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    pte = kpt[i];
    8020167e:	6108                	ld	a0,0(a0)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201680:	00f57713          	andi	a4,a0,15
    80201684:	4785                	li	a5,1
    80201686:	00f70d63          	beq	a4,a5,802016a0 <kvmfreeusr+0x2e>
    pte = kpt[i];
    8020168a:	6488                	ld	a0,8(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020168c:	00f57713          	andi	a4,a0,15
    80201690:	4785                	li	a5,1
    80201692:	02f70063          	beq	a4,a5,802016b2 <kvmfreeusr+0x40>
      kfreewalk((pagetable_t) PTE2PA(pte));
      kpt[i] = 0;
    }
  }
}
    80201696:	60e2                	ld	ra,24(sp)
    80201698:	6442                	ld	s0,16(sp)
    8020169a:	64a2                	ld	s1,8(sp)
    8020169c:	6105                	addi	sp,sp,32
    8020169e:	8082                	ret
      kfreewalk((pagetable_t) PTE2PA(pte));
    802016a0:	8129                	srli	a0,a0,0xa
    802016a2:	0532                	slli	a0,a0,0xc
    802016a4:	00000097          	auipc	ra,0x0
    802016a8:	f72080e7          	jalr	-142(ra) # 80201616 <kfreewalk>
      kpt[i] = 0;
    802016ac:	0004b023          	sd	zero,0(s1)
    802016b0:	bfe9                	j	8020168a <kvmfreeusr+0x18>
      kfreewalk((pagetable_t) PTE2PA(pte));
    802016b2:	8129                	srli	a0,a0,0xa
    802016b4:	0532                	slli	a0,a0,0xc
    802016b6:	00000097          	auipc	ra,0x0
    802016ba:	f60080e7          	jalr	-160(ra) # 80201616 <kfreewalk>
      kpt[i] = 0;
    802016be:	0004b423          	sd	zero,8(s1)
}
    802016c2:	bfd1                	j	80201696 <kvmfreeusr+0x24>

00000000802016c4 <kvmfree>:

void
kvmfree(pagetable_t kpt, int stack_free)
{
    802016c4:	1101                	addi	sp,sp,-32
    802016c6:	ec06                	sd	ra,24(sp)
    802016c8:	e822                	sd	s0,16(sp)
    802016ca:	e426                	sd	s1,8(sp)
    802016cc:	1000                	addi	s0,sp,32
    802016ce:	84aa                	mv	s1,a0
  if (stack_free) {
    802016d0:	e185                	bnez	a1,802016f0 <kvmfree+0x2c>
    pte_t pte = kpt[PX(2, VKSTACK)];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
      kfreewalk((pagetable_t) PTE2PA(pte));
    }
  }
  kvmfreeusr(kpt);
    802016d2:	8526                	mv	a0,s1
    802016d4:	00000097          	auipc	ra,0x0
    802016d8:	f9e080e7          	jalr	-98(ra) # 80201672 <kvmfreeusr>
  kfree(kpt);
    802016dc:	8526                	mv	a0,s1
    802016de:	fffff097          	auipc	ra,0xfffff
    802016e2:	d8a080e7          	jalr	-630(ra) # 80200468 <kfree>
}
    802016e6:	60e2                	ld	ra,24(sp)
    802016e8:	6442                	ld	s0,16(sp)
    802016ea:	64a2                	ld	s1,8(sp)
    802016ec:	6105                	addi	sp,sp,32
    802016ee:	8082                	ret
    vmunmap(kpt, VKSTACK, 1, 1);
    802016f0:	4685                	li	a3,1
    802016f2:	4605                	li	a2,1
    802016f4:	0fb00593          	li	a1,251
    802016f8:	05fa                	slli	a1,a1,0x1e
    802016fa:	fffff097          	auipc	ra,0xfffff
    802016fe:	748080e7          	jalr	1864(ra) # 80200e42 <vmunmap>
    pte_t pte = kpt[PX(2, VKSTACK)];
    80201702:	7d84b503          	ld	a0,2008(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201706:	00f57713          	andi	a4,a0,15
    8020170a:	4785                	li	a5,1
    8020170c:	fcf713e3          	bne	a4,a5,802016d2 <kvmfree+0xe>
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201710:	8129                	srli	a0,a0,0xa
    80201712:	0532                	slli	a0,a0,0xc
    80201714:	00000097          	auipc	ra,0x0
    80201718:	f02080e7          	jalr	-254(ra) # 80201616 <kfreewalk>
    8020171c:	bf5d                	j	802016d2 <kvmfree+0xe>

000000008020171e <proc_kpagetable>:
{
    8020171e:	1101                	addi	sp,sp,-32
    80201720:	ec06                	sd	ra,24(sp)
    80201722:	e822                	sd	s0,16(sp)
    80201724:	e426                	sd	s1,8(sp)
    80201726:	1000                	addi	s0,sp,32
  pagetable_t kpt = (pagetable_t) kalloc();
    80201728:	fffff097          	auipc	ra,0xfffff
    8020172c:	e5a080e7          	jalr	-422(ra) # 80200582 <kalloc>
    80201730:	84aa                	mv	s1,a0
  if (kpt == NULL)
    80201732:	c91d                	beqz	a0,80201768 <proc_kpagetable+0x4a>
  memmove(kpt, kernel_pagetable, PGSIZE);
    80201734:	6605                	lui	a2,0x1
    80201736:	00016597          	auipc	a1,0x16
    8020173a:	9225b583          	ld	a1,-1758(a1) # 80217058 <kernel_pagetable>
    8020173e:	fffff097          	auipc	ra,0xfffff
    80201742:	0a8080e7          	jalr	168(ra) # 802007e6 <memmove>
  char *pstack = kalloc();
    80201746:	fffff097          	auipc	ra,0xfffff
    8020174a:	e3c080e7          	jalr	-452(ra) # 80200582 <kalloc>
    8020174e:	86aa                	mv	a3,a0
  if(pstack == NULL)
    80201750:	c115                	beqz	a0,80201774 <proc_kpagetable+0x56>
  if (mappages(kpt, VKSTACK, PGSIZE, (uint64)pstack, PTE_R | PTE_W) != 0)
    80201752:	4719                	li	a4,6
    80201754:	6605                	lui	a2,0x1
    80201756:	0fb00593          	li	a1,251
    8020175a:	05fa                	slli	a1,a1,0x1e
    8020175c:	8526                	mv	a0,s1
    8020175e:	fffff097          	auipc	ra,0xfffff
    80201762:	52a080e7          	jalr	1322(ra) # 80200c88 <mappages>
    80201766:	e519                	bnez	a0,80201774 <proc_kpagetable+0x56>
}
    80201768:	8526                	mv	a0,s1
    8020176a:	60e2                	ld	ra,24(sp)
    8020176c:	6442                	ld	s0,16(sp)
    8020176e:	64a2                	ld	s1,8(sp)
    80201770:	6105                	addi	sp,sp,32
    80201772:	8082                	ret
  kvmfree(kpt, 1);
    80201774:	4585                	li	a1,1
    80201776:	8526                	mv	a0,s1
    80201778:	00000097          	auipc	ra,0x0
    8020177c:	f4c080e7          	jalr	-180(ra) # 802016c4 <kvmfree>
  return NULL;
    80201780:	4481                	li	s1,0
    80201782:	b7dd                	j	80201768 <proc_kpagetable+0x4a>

0000000080201784 <vmprint>:

void vmprint(pagetable_t pagetable)
{
    80201784:	7119                	addi	sp,sp,-128
    80201786:	fc86                	sd	ra,120(sp)
    80201788:	f8a2                	sd	s0,112(sp)
    8020178a:	f4a6                	sd	s1,104(sp)
    8020178c:	f0ca                	sd	s2,96(sp)
    8020178e:	ecce                	sd	s3,88(sp)
    80201790:	e8d2                	sd	s4,80(sp)
    80201792:	e4d6                	sd	s5,72(sp)
    80201794:	e0da                	sd	s6,64(sp)
    80201796:	fc5e                	sd	s7,56(sp)
    80201798:	f862                	sd	s8,48(sp)
    8020179a:	f466                	sd	s9,40(sp)
    8020179c:	f06a                	sd	s10,32(sp)
    8020179e:	ec6e                	sd	s11,24(sp)
    802017a0:	0100                	addi	s0,sp,128
    802017a2:	8baa                	mv	s7,a0
    802017a4:	f8a43423          	sd	a0,-120(s0)
  const int capacity = 512;
  printf("page table %p\n", pagetable);
    802017a8:	85aa                	mv	a1,a0
    802017aa:	00008517          	auipc	a0,0x8
    802017ae:	d4e50513          	addi	a0,a0,-690 # 802094f8 <etext+0x4f8>
    802017b2:	fffff097          	auipc	ra,0xfffff
    802017b6:	9dc080e7          	jalr	-1572(ra) # 8020018e <printf>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    802017ba:	6d85                	lui	s11,0x1
    802017bc:	9dde                	add	s11,s11,s7
    802017be:	6c85                	lui	s9,0x1

      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
        if (*pte2 & PTE_V)
        {
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    802017c0:	00008d17          	auipc	s10,0x8
    802017c4:	d60d0d13          	addi	s10,s10,-672 # 80209520 <etext+0x520>

          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
            if (*pte3 & PTE_V)
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    802017c8:	00008a17          	auipc	s4,0x8
    802017cc:	d70a0a13          	addi	s4,s4,-656 # 80209538 <etext+0x538>
    802017d0:	a885                	j	80201840 <vmprint+0xbc>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    802017d2:	04a1                	addi	s1,s1,8
    802017d4:	197d                	addi	s2,s2,-1 # fff <_entry-0x801ff001>
    802017d6:	02090263          	beqz	s2,802017fa <vmprint+0x76>
            if (*pte3 & PTE_V)
    802017da:	6090                	ld	a2,0(s1)
    802017dc:	00167793          	andi	a5,a2,1
    802017e0:	dbed                	beqz	a5,802017d2 <vmprint+0x4e>
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    802017e2:	00a65693          	srli	a3,a2,0xa
    802017e6:	413485b3          	sub	a1,s1,s3
    802017ea:	06b2                	slli	a3,a3,0xc
    802017ec:	858d                	srai	a1,a1,0x3
    802017ee:	8552                	mv	a0,s4
    802017f0:	fffff097          	auipc	ra,0xfffff
    802017f4:	99e080e7          	jalr	-1634(ra) # 8020018e <printf>
    802017f8:	bfe9                	j	802017d2 <vmprint+0x4e>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    802017fa:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdd6008>
    802017fc:	1b7d                	addi	s6,s6,-1 # fff <_entry-0x801ff001>
    802017fe:	020b0e63          	beqz	s6,8020183a <vmprint+0xb6>
        if (*pte2 & PTE_V)
    80201802:	000ab603          	ld	a2,0(s5)
    80201806:	00167793          	andi	a5,a2,1
    8020180a:	dbe5                	beqz	a5,802017fa <vmprint+0x76>
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
    8020180c:	00a65993          	srli	s3,a2,0xa
    80201810:	09b2                	slli	s3,s3,0xc
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    80201812:	418a85b3          	sub	a1,s5,s8
    80201816:	86ce                	mv	a3,s3
    80201818:	858d                	srai	a1,a1,0x3
    8020181a:	856a                	mv	a0,s10
    8020181c:	fffff097          	auipc	ra,0xfffff
    80201820:	972080e7          	jalr	-1678(ra) # 8020018e <printf>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    80201824:	01998733          	add	a4,s3,s9
    80201828:	00898793          	addi	a5,s3,8 # 1008 <_entry-0x801feff8>
    8020182c:	20000913          	li	s2,512
    80201830:	00f77363          	bgeu	a4,a5,80201836 <vmprint+0xb2>
    80201834:	4905                	li	s2,1
    80201836:	84ce                	mv	s1,s3
    80201838:	b74d                	j	802017da <vmprint+0x56>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    8020183a:	0ba1                	addi	s7,s7,8 # 1008 <_entry-0x801feff8>
    8020183c:	05bb8463          	beq	s7,s11,80201884 <vmprint+0x100>
    if (*pte & PTE_V)
    80201840:	000bb603          	ld	a2,0(s7)
    80201844:	00167793          	andi	a5,a2,1
    80201848:	dbed                	beqz	a5,8020183a <vmprint+0xb6>
      pagetable_t pt2 = (pagetable_t) PTE2PA(*pte); 
    8020184a:	00a65c13          	srli	s8,a2,0xa
    8020184e:	0c32                	slli	s8,s8,0xc
      printf("..%d: pte %p pa %p\n", pte - pagetable, *pte, pt2);
    80201850:	f8843783          	ld	a5,-120(s0)
    80201854:	40fb87b3          	sub	a5,s7,a5
    80201858:	86e2                	mv	a3,s8
    8020185a:	4037d593          	srai	a1,a5,0x3
    8020185e:	00008517          	auipc	a0,0x8
    80201862:	caa50513          	addi	a0,a0,-854 # 80209508 <etext+0x508>
    80201866:	fffff097          	auipc	ra,0xfffff
    8020186a:	928080e7          	jalr	-1752(ra) # 8020018e <printf>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    8020186e:	008c0713          	addi	a4,s8,8
    80201872:	019c07b3          	add	a5,s8,s9
    80201876:	20000b13          	li	s6,512
    8020187a:	00e7f363          	bgeu	a5,a4,80201880 <vmprint+0xfc>
    8020187e:	4b05                	li	s6,1
    80201880:	8ae2                	mv	s5,s8
    80201882:	b741                	j	80201802 <vmprint+0x7e>
        }
      }
    }
  }
  return;
    80201884:	70e6                	ld	ra,120(sp)
    80201886:	7446                	ld	s0,112(sp)
    80201888:	74a6                	ld	s1,104(sp)
    8020188a:	7906                	ld	s2,96(sp)
    8020188c:	69e6                	ld	s3,88(sp)
    8020188e:	6a46                	ld	s4,80(sp)
    80201890:	6aa6                	ld	s5,72(sp)
    80201892:	6b06                	ld	s6,64(sp)
    80201894:	7be2                	ld	s7,56(sp)
    80201896:	7c42                	ld	s8,48(sp)
    80201898:	7ca2                	ld	s9,40(sp)
    8020189a:	7d02                	ld	s10,32(sp)
    8020189c:	6de2                	ld	s11,24(sp)
    8020189e:	6109                	addi	sp,sp,128
    802018a0:	8082                	ret

00000000802018a2 <wakeup1>:

// Wake up p if it is sleeping in wait(); used by exit().
// Caller must hold p->lock.
static void
wakeup1(struct proc *p)
{
    802018a2:	1101                	addi	sp,sp,-32
    802018a4:	ec06                	sd	ra,24(sp)
    802018a6:	e822                	sd	s0,16(sp)
    802018a8:	e426                	sd	s1,8(sp)
    802018aa:	1000                	addi	s0,sp,32
    802018ac:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    802018ae:	fffff097          	auipc	ra,0xfffff
    802018b2:	e12080e7          	jalr	-494(ra) # 802006c0 <holding>
    802018b6:	c909                	beqz	a0,802018c8 <wakeup1+0x26>
    panic("wakeup1");
  if(p->chan == p && p->state == SLEEPING) {
    802018b8:	749c                	ld	a5,40(s1)
    802018ba:	00978f63          	beq	a5,s1,802018d8 <wakeup1+0x36>
    p->state = RUNNABLE;
  }
}
    802018be:	60e2                	ld	ra,24(sp)
    802018c0:	6442                	ld	s0,16(sp)
    802018c2:	64a2                	ld	s1,8(sp)
    802018c4:	6105                	addi	sp,sp,32
    802018c6:	8082                	ret
    panic("wakeup1");
    802018c8:	00008517          	auipc	a0,0x8
    802018cc:	c9050513          	addi	a0,a0,-880 # 80209558 <etext+0x558>
    802018d0:	fffff097          	auipc	ra,0xfffff
    802018d4:	874080e7          	jalr	-1932(ra) # 80200144 <panic>
  if(p->chan == p && p->state == SLEEPING) {
    802018d8:	4c98                	lw	a4,24(s1)
    802018da:	4785                	li	a5,1
    802018dc:	fef711e3          	bne	a4,a5,802018be <wakeup1+0x1c>
    p->state = RUNNABLE;
    802018e0:	4789                	li	a5,2
    802018e2:	cc9c                	sw	a5,24(s1)
}
    802018e4:	bfe9                	j	802018be <wakeup1+0x1c>

00000000802018e6 <reg_info>:
void reg_info(void) {
    802018e6:	1141                	addi	sp,sp,-16
    802018e8:	e406                	sd	ra,8(sp)
    802018ea:	e022                	sd	s0,0(sp)
    802018ec:	0800                	addi	s0,sp,16
  printf("register info: {\n");
    802018ee:	00008517          	auipc	a0,0x8
    802018f2:	c7250513          	addi	a0,a0,-910 # 80209560 <etext+0x560>
    802018f6:	fffff097          	auipc	ra,0xfffff
    802018fa:	898080e7          	jalr	-1896(ra) # 8020018e <printf>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802018fe:	100025f3          	csrr	a1,sstatus
  printf("sstatus: %p\n", r_sstatus());
    80201902:	00008517          	auipc	a0,0x8
    80201906:	c7650513          	addi	a0,a0,-906 # 80209578 <etext+0x578>
    8020190a:	fffff097          	auipc	ra,0xfffff
    8020190e:	884080e7          	jalr	-1916(ra) # 8020018e <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    80201912:	144025f3          	csrr	a1,sip
  printf("sip: %p\n", r_sip());
    80201916:	00008517          	auipc	a0,0x8
    8020191a:	c7250513          	addi	a0,a0,-910 # 80209588 <etext+0x588>
    8020191e:	fffff097          	auipc	ra,0xfffff
    80201922:	870080e7          	jalr	-1936(ra) # 8020018e <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    80201926:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    8020192a:	00008517          	auipc	a0,0x8
    8020192e:	c6e50513          	addi	a0,a0,-914 # 80209598 <etext+0x598>
    80201932:	fffff097          	auipc	ra,0xfffff
    80201936:	85c080e7          	jalr	-1956(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    8020193a:	141025f3          	csrr	a1,sepc
  printf("sepc: %p\n", r_sepc());
    8020193e:	00008517          	auipc	a0,0x8
    80201942:	c6a50513          	addi	a0,a0,-918 # 802095a8 <etext+0x5a8>
    80201946:	fffff097          	auipc	ra,0xfffff
    8020194a:	848080e7          	jalr	-1976(ra) # 8020018e <printf>
  asm volatile("csrr %0, stvec" : "=r" (x) );
    8020194e:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80201952:	00008517          	auipc	a0,0x8
    80201956:	c6650513          	addi	a0,a0,-922 # 802095b8 <etext+0x5b8>
    8020195a:	fffff097          	auipc	ra,0xfffff
    8020195e:	834080e7          	jalr	-1996(ra) # 8020018e <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80201962:	180025f3          	csrr	a1,satp
  printf("satp: %p\n", r_satp());
    80201966:	00008517          	auipc	a0,0x8
    8020196a:	c6250513          	addi	a0,a0,-926 # 802095c8 <etext+0x5c8>
    8020196e:	fffff097          	auipc	ra,0xfffff
    80201972:	820080e7          	jalr	-2016(ra) # 8020018e <printf>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80201976:	142025f3          	csrr	a1,scause
  printf("scause: %p\n", r_scause());
    8020197a:	00008517          	auipc	a0,0x8
    8020197e:	c5e50513          	addi	a0,a0,-930 # 802095d8 <etext+0x5d8>
    80201982:	fffff097          	auipc	ra,0xfffff
    80201986:	80c080e7          	jalr	-2036(ra) # 8020018e <printf>
  asm volatile("csrr %0, stval" : "=r" (x) );
    8020198a:	143025f3          	csrr	a1,stval
  printf("stval: %p\n", r_stval());
    8020198e:	00008517          	auipc	a0,0x8
    80201992:	c5a50513          	addi	a0,a0,-934 # 802095e8 <etext+0x5e8>
    80201996:	ffffe097          	auipc	ra,0xffffe
    8020199a:	7f8080e7          	jalr	2040(ra) # 8020018e <printf>
  asm volatile("mv %0, sp" : "=r" (x) );
    8020199e:	858a                	mv	a1,sp
  printf("sp: %p\n", r_sp());
    802019a0:	00008517          	auipc	a0,0x8
    802019a4:	c5850513          	addi	a0,a0,-936 # 802095f8 <etext+0x5f8>
    802019a8:	ffffe097          	auipc	ra,0xffffe
    802019ac:	7e6080e7          	jalr	2022(ra) # 8020018e <printf>
  asm volatile("mv %0, tp" : "=r" (x) );
    802019b0:	8592                	mv	a1,tp
  printf("tp: %p\n", r_tp());
    802019b2:	00008517          	auipc	a0,0x8
    802019b6:	c4e50513          	addi	a0,a0,-946 # 80209600 <etext+0x600>
    802019ba:	ffffe097          	auipc	ra,0xffffe
    802019be:	7d4080e7          	jalr	2004(ra) # 8020018e <printf>
  asm volatile("mv %0, ra" : "=r" (x) );
    802019c2:	8586                	mv	a1,ra
  printf("ra: %p\n", r_ra());
    802019c4:	00008517          	auipc	a0,0x8
    802019c8:	c4450513          	addi	a0,a0,-956 # 80209608 <etext+0x608>
    802019cc:	ffffe097          	auipc	ra,0xffffe
    802019d0:	7c2080e7          	jalr	1986(ra) # 8020018e <printf>
  printf("}\n");
    802019d4:	00008517          	auipc	a0,0x8
    802019d8:	c3c50513          	addi	a0,a0,-964 # 80209610 <etext+0x610>
    802019dc:	ffffe097          	auipc	ra,0xffffe
    802019e0:	7b2080e7          	jalr	1970(ra) # 8020018e <printf>
}
    802019e4:	60a2                	ld	ra,8(sp)
    802019e6:	6402                	ld	s0,0(sp)
    802019e8:	0141                	addi	sp,sp,16
    802019ea:	8082                	ret

00000000802019ec <procinit>:
{
    802019ec:	7179                	addi	sp,sp,-48
    802019ee:	f406                	sd	ra,40(sp)
    802019f0:	f022                	sd	s0,32(sp)
    802019f2:	ec26                	sd	s1,24(sp)
    802019f4:	e84a                	sd	s2,16(sp)
    802019f6:	e44e                	sd	s3,8(sp)
    802019f8:	1800                	addi	s0,sp,48
  initlock(&pid_lock, "nextpid");
    802019fa:	00008597          	auipc	a1,0x8
    802019fe:	c1e58593          	addi	a1,a1,-994 # 80209618 <etext+0x618>
    80201a02:	00015517          	auipc	a0,0x15
    80201a06:	65e50513          	addi	a0,a0,1630 # 80217060 <pid_lock>
    80201a0a:	fffff097          	auipc	ra,0xfffff
    80201a0e:	ca0080e7          	jalr	-864(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201a12:	00015497          	auipc	s1,0x15
    80201a16:	76e48493          	addi	s1,s1,1902 # 80217180 <proc>
      initlock(&p->lock, "proc");
    80201a1a:	00008997          	auipc	s3,0x8
    80201a1e:	c0698993          	addi	s3,s3,-1018 # 80209620 <etext+0x620>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201a22:	0001a917          	auipc	s2,0x1a
    80201a26:	0ce90913          	addi	s2,s2,206 # 8021baf0 <bcache>
      initlock(&p->lock, "proc");
    80201a2a:	85ce                	mv	a1,s3
    80201a2c:	8526                	mv	a0,s1
    80201a2e:	fffff097          	auipc	ra,0xfffff
    80201a32:	c7c080e7          	jalr	-900(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201a36:	17848493          	addi	s1,s1,376
    80201a3a:	ff2498e3          	bne	s1,s2,80201a2a <procinit+0x3e>
  memset(cpus, 0, sizeof(cpus));
    80201a3e:	10000613          	li	a2,256
    80201a42:	4581                	li	a1,0
    80201a44:	00015517          	auipc	a0,0x15
    80201a48:	63450513          	addi	a0,a0,1588 # 80217078 <cpus>
    80201a4c:	fffff097          	auipc	ra,0xfffff
    80201a50:	d3e080e7          	jalr	-706(ra) # 8020078a <memset>
}
    80201a54:	70a2                	ld	ra,40(sp)
    80201a56:	7402                	ld	s0,32(sp)
    80201a58:	64e2                	ld	s1,24(sp)
    80201a5a:	6942                	ld	s2,16(sp)
    80201a5c:	69a2                	ld	s3,8(sp)
    80201a5e:	6145                	addi	sp,sp,48
    80201a60:	8082                	ret

0000000080201a62 <cpuid>:
{
    80201a62:	1141                	addi	sp,sp,-16
    80201a64:	e422                	sd	s0,8(sp)
    80201a66:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    80201a68:	8512                	mv	a0,tp
}
    80201a6a:	2501                	sext.w	a0,a0
    80201a6c:	6422                	ld	s0,8(sp)
    80201a6e:	0141                	addi	sp,sp,16
    80201a70:	8082                	ret

0000000080201a72 <mycpu>:
mycpu(void) {
    80201a72:	1141                	addi	sp,sp,-16
    80201a74:	e422                	sd	s0,8(sp)
    80201a76:	0800                	addi	s0,sp,16
    80201a78:	8792                	mv	a5,tp
  struct cpu *c = &cpus[id];
    80201a7a:	2781                	sext.w	a5,a5
    80201a7c:	079e                	slli	a5,a5,0x7
}
    80201a7e:	00015517          	auipc	a0,0x15
    80201a82:	5fa50513          	addi	a0,a0,1530 # 80217078 <cpus>
    80201a86:	953e                	add	a0,a0,a5
    80201a88:	6422                	ld	s0,8(sp)
    80201a8a:	0141                	addi	sp,sp,16
    80201a8c:	8082                	ret

0000000080201a8e <myproc>:
myproc(void) {
    80201a8e:	1101                	addi	sp,sp,-32
    80201a90:	ec06                	sd	ra,24(sp)
    80201a92:	e822                	sd	s0,16(sp)
    80201a94:	e426                	sd	s1,8(sp)
    80201a96:	1000                	addi	s0,sp,32
  push_off();
    80201a98:	fffff097          	auipc	ra,0xfffff
    80201a9c:	b66080e7          	jalr	-1178(ra) # 802005fe <push_off>
    80201aa0:	8792                	mv	a5,tp
  struct proc *p = c->proc;
    80201aa2:	2781                	sext.w	a5,a5
    80201aa4:	079e                	slli	a5,a5,0x7
    80201aa6:	00015717          	auipc	a4,0x15
    80201aaa:	5ba70713          	addi	a4,a4,1466 # 80217060 <pid_lock>
    80201aae:	97ba                	add	a5,a5,a4
    80201ab0:	6f84                	ld	s1,24(a5)
  pop_off();
    80201ab2:	fffff097          	auipc	ra,0xfffff
    80201ab6:	b98080e7          	jalr	-1128(ra) # 8020064a <pop_off>
}
    80201aba:	8526                	mv	a0,s1
    80201abc:	60e2                	ld	ra,24(sp)
    80201abe:	6442                	ld	s0,16(sp)
    80201ac0:	64a2                	ld	s1,8(sp)
    80201ac2:	6105                	addi	sp,sp,32
    80201ac4:	8082                	ret

0000000080201ac6 <forkret>:
{
    80201ac6:	1101                	addi	sp,sp,-32
    80201ac8:	ec06                	sd	ra,24(sp)
    80201aca:	e822                	sd	s0,16(sp)
    80201acc:	1000                	addi	s0,sp,32
  release(&myproc()->lock);
    80201ace:	00000097          	auipc	ra,0x0
    80201ad2:	fc0080e7          	jalr	-64(ra) # 80201a8e <myproc>
    80201ad6:	fffff097          	auipc	ra,0xfffff
    80201ada:	c6c080e7          	jalr	-916(ra) # 80200742 <release>
  if (first) {
    80201ade:	0000b797          	auipc	a5,0xb
    80201ae2:	5227a783          	lw	a5,1314(a5) # 8020d000 <first.1>
    80201ae6:	eb89                	bnez	a5,80201af8 <forkret+0x32>
  usertrapret();
    80201ae8:	00001097          	auipc	ra,0x1
    80201aec:	daa080e7          	jalr	-598(ra) # 80202892 <usertrapret>
}
    80201af0:	60e2                	ld	ra,24(sp)
    80201af2:	6442                	ld	s0,16(sp)
    80201af4:	6105                	addi	sp,sp,32
    80201af6:	8082                	ret
    80201af8:	e426                	sd	s1,8(sp)
    first = 0;
    80201afa:	0000b797          	auipc	a5,0xb
    80201afe:	5007a323          	sw	zero,1286(a5) # 8020d000 <first.1>
    fat32_init();
    80201b02:	00004097          	auipc	ra,0x4
    80201b06:	08e080e7          	jalr	142(ra) # 80205b90 <fat32_init>
    myproc()->cwd = ename("/");
    80201b0a:	00000097          	auipc	ra,0x0
    80201b0e:	f84080e7          	jalr	-124(ra) # 80201a8e <myproc>
    80201b12:	84aa                	mv	s1,a0
    80201b14:	00008517          	auipc	a0,0x8
    80201b18:	b1450513          	addi	a0,a0,-1260 # 80209628 <etext+0x628>
    80201b1c:	00005097          	auipc	ra,0x5
    80201b20:	3b4080e7          	jalr	948(ra) # 80206ed0 <ename>
    80201b24:	14a4bc23          	sd	a0,344(s1)
    80201b28:	64a2                	ld	s1,8(sp)
    80201b2a:	bf7d                	j	80201ae8 <forkret+0x22>

0000000080201b2c <allocpid>:
allocpid() {
    80201b2c:	1101                	addi	sp,sp,-32
    80201b2e:	ec06                	sd	ra,24(sp)
    80201b30:	e822                	sd	s0,16(sp)
    80201b32:	e426                	sd	s1,8(sp)
    80201b34:	e04a                	sd	s2,0(sp)
    80201b36:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80201b38:	00015917          	auipc	s2,0x15
    80201b3c:	52890913          	addi	s2,s2,1320 # 80217060 <pid_lock>
    80201b40:	854a                	mv	a0,s2
    80201b42:	fffff097          	auipc	ra,0xfffff
    80201b46:	bac080e7          	jalr	-1108(ra) # 802006ee <acquire>
  pid = nextpid;
    80201b4a:	0000b797          	auipc	a5,0xb
    80201b4e:	4b678793          	addi	a5,a5,1206 # 8020d000 <first.1>
    80201b52:	43c4                	lw	s1,4(a5)
  nextpid = nextpid + 1;
    80201b54:	0014871b          	addiw	a4,s1,1
    80201b58:	c3d8                	sw	a4,4(a5)
  release(&pid_lock);
    80201b5a:	854a                	mv	a0,s2
    80201b5c:	fffff097          	auipc	ra,0xfffff
    80201b60:	be6080e7          	jalr	-1050(ra) # 80200742 <release>
}
    80201b64:	8526                	mv	a0,s1
    80201b66:	60e2                	ld	ra,24(sp)
    80201b68:	6442                	ld	s0,16(sp)
    80201b6a:	64a2                	ld	s1,8(sp)
    80201b6c:	6902                	ld	s2,0(sp)
    80201b6e:	6105                	addi	sp,sp,32
    80201b70:	8082                	ret

0000000080201b72 <proc_pagetable>:
{
    80201b72:	1101                	addi	sp,sp,-32
    80201b74:	ec06                	sd	ra,24(sp)
    80201b76:	e822                	sd	s0,16(sp)
    80201b78:	e426                	sd	s1,8(sp)
    80201b7a:	e04a                	sd	s2,0(sp)
    80201b7c:	1000                	addi	s0,sp,32
    80201b7e:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80201b80:	fffff097          	auipc	ra,0xfffff
    80201b84:	396080e7          	jalr	918(ra) # 80200f16 <uvmcreate>
    80201b88:	84aa                	mv	s1,a0
  if(pagetable == 0)
    80201b8a:	c121                	beqz	a0,80201bca <proc_pagetable+0x58>
  if(mappages(pagetable, TRAMPOLINE, PGSIZE,
    80201b8c:	4729                	li	a4,10
    80201b8e:	0000d697          	auipc	a3,0xd
    80201b92:	25a6b683          	ld	a3,602(a3) # 8020ede8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80201b96:	6605                	lui	a2,0x1
    80201b98:	040005b7          	lui	a1,0x4000
    80201b9c:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201b9e:	05b2                	slli	a1,a1,0xc
    80201ba0:	fffff097          	auipc	ra,0xfffff
    80201ba4:	0e8080e7          	jalr	232(ra) # 80200c88 <mappages>
    80201ba8:	02054863          	bltz	a0,80201bd8 <proc_pagetable+0x66>
  if(mappages(pagetable, TRAPFRAME, PGSIZE,
    80201bac:	4719                	li	a4,6
    80201bae:	06093683          	ld	a3,96(s2)
    80201bb2:	6605                	lui	a2,0x1
    80201bb4:	020005b7          	lui	a1,0x2000
    80201bb8:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201bba:	05b6                	slli	a1,a1,0xd
    80201bbc:	8526                	mv	a0,s1
    80201bbe:	fffff097          	auipc	ra,0xfffff
    80201bc2:	0ca080e7          	jalr	202(ra) # 80200c88 <mappages>
    80201bc6:	02054163          	bltz	a0,80201be8 <proc_pagetable+0x76>
}
    80201bca:	8526                	mv	a0,s1
    80201bcc:	60e2                	ld	ra,24(sp)
    80201bce:	6442                	ld	s0,16(sp)
    80201bd0:	64a2                	ld	s1,8(sp)
    80201bd2:	6902                	ld	s2,0(sp)
    80201bd4:	6105                	addi	sp,sp,32
    80201bd6:	8082                	ret
    uvmfree(pagetable, 0);
    80201bd8:	4581                	li	a1,0
    80201bda:	8526                	mv	a0,s1
    80201bdc:	fffff097          	auipc	ra,0xfffff
    80201be0:	5d0080e7          	jalr	1488(ra) # 802011ac <uvmfree>
    return NULL;
    80201be4:	4481                	li	s1,0
    80201be6:	b7d5                	j	80201bca <proc_pagetable+0x58>
    vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201be8:	4681                	li	a3,0
    80201bea:	4605                	li	a2,1
    80201bec:	040005b7          	lui	a1,0x4000
    80201bf0:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201bf2:	05b2                	slli	a1,a1,0xc
    80201bf4:	8526                	mv	a0,s1
    80201bf6:	fffff097          	auipc	ra,0xfffff
    80201bfa:	24c080e7          	jalr	588(ra) # 80200e42 <vmunmap>
    uvmfree(pagetable, 0);
    80201bfe:	4581                	li	a1,0
    80201c00:	8526                	mv	a0,s1
    80201c02:	fffff097          	auipc	ra,0xfffff
    80201c06:	5aa080e7          	jalr	1450(ra) # 802011ac <uvmfree>
    return NULL;
    80201c0a:	4481                	li	s1,0
    80201c0c:	bf7d                	j	80201bca <proc_pagetable+0x58>

0000000080201c0e <proc_freepagetable>:
{
    80201c0e:	1101                	addi	sp,sp,-32
    80201c10:	ec06                	sd	ra,24(sp)
    80201c12:	e822                	sd	s0,16(sp)
    80201c14:	e426                	sd	s1,8(sp)
    80201c16:	e04a                	sd	s2,0(sp)
    80201c18:	1000                	addi	s0,sp,32
    80201c1a:	84aa                	mv	s1,a0
    80201c1c:	892e                	mv	s2,a1
  vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201c1e:	4681                	li	a3,0
    80201c20:	4605                	li	a2,1
    80201c22:	040005b7          	lui	a1,0x4000
    80201c26:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201c28:	05b2                	slli	a1,a1,0xc
    80201c2a:	fffff097          	auipc	ra,0xfffff
    80201c2e:	218080e7          	jalr	536(ra) # 80200e42 <vmunmap>
  vmunmap(pagetable, TRAPFRAME, 1, 0);
    80201c32:	4681                	li	a3,0
    80201c34:	4605                	li	a2,1
    80201c36:	020005b7          	lui	a1,0x2000
    80201c3a:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201c3c:	05b6                	slli	a1,a1,0xd
    80201c3e:	8526                	mv	a0,s1
    80201c40:	fffff097          	auipc	ra,0xfffff
    80201c44:	202080e7          	jalr	514(ra) # 80200e42 <vmunmap>
  uvmfree(pagetable, sz);
    80201c48:	85ca                	mv	a1,s2
    80201c4a:	8526                	mv	a0,s1
    80201c4c:	fffff097          	auipc	ra,0xfffff
    80201c50:	560080e7          	jalr	1376(ra) # 802011ac <uvmfree>
}
    80201c54:	60e2                	ld	ra,24(sp)
    80201c56:	6442                	ld	s0,16(sp)
    80201c58:	64a2                	ld	s1,8(sp)
    80201c5a:	6902                	ld	s2,0(sp)
    80201c5c:	6105                	addi	sp,sp,32
    80201c5e:	8082                	ret

0000000080201c60 <freeproc>:
{
    80201c60:	1101                	addi	sp,sp,-32
    80201c62:	ec06                	sd	ra,24(sp)
    80201c64:	e822                	sd	s0,16(sp)
    80201c66:	e426                	sd	s1,8(sp)
    80201c68:	1000                	addi	s0,sp,32
    80201c6a:	84aa                	mv	s1,a0
  if(p->trapframe)
    80201c6c:	7128                	ld	a0,96(a0)
    80201c6e:	c509                	beqz	a0,80201c78 <freeproc+0x18>
    kfree((void*)p->trapframe);
    80201c70:	ffffe097          	auipc	ra,0xffffe
    80201c74:	7f8080e7          	jalr	2040(ra) # 80200468 <kfree>
  p->trapframe = 0;
    80201c78:	0604b023          	sd	zero,96(s1)
  if (p->kpagetable) {
    80201c7c:	6ca8                	ld	a0,88(s1)
    80201c7e:	c511                	beqz	a0,80201c8a <freeproc+0x2a>
    kvmfree(p->kpagetable, 1);
    80201c80:	4585                	li	a1,1
    80201c82:	00000097          	auipc	ra,0x0
    80201c86:	a42080e7          	jalr	-1470(ra) # 802016c4 <kvmfree>
  p->kpagetable = 0;
    80201c8a:	0404bc23          	sd	zero,88(s1)
  if(p->pagetable)
    80201c8e:	68a8                	ld	a0,80(s1)
    80201c90:	c511                	beqz	a0,80201c9c <freeproc+0x3c>
    proc_freepagetable(p->pagetable, p->sz);
    80201c92:	64ac                	ld	a1,72(s1)
    80201c94:	00000097          	auipc	ra,0x0
    80201c98:	f7a080e7          	jalr	-134(ra) # 80201c0e <proc_freepagetable>
  p->pagetable = 0;
    80201c9c:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80201ca0:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80201ca4:	0204ac23          	sw	zero,56(s1)
  p->parent = 0;
    80201ca8:	0204b023          	sd	zero,32(s1)
  p->name[0] = 0;
    80201cac:	16048023          	sb	zero,352(s1)
  p->chan = 0;
    80201cb0:	0204b423          	sd	zero,40(s1)
  p->killed = 0;
    80201cb4:	0204a823          	sw	zero,48(s1)
  p->xstate = 0;
    80201cb8:	0204aa23          	sw	zero,52(s1)
  p->state = UNUSED;
    80201cbc:	0004ac23          	sw	zero,24(s1)
}
    80201cc0:	60e2                	ld	ra,24(sp)
    80201cc2:	6442                	ld	s0,16(sp)
    80201cc4:	64a2                	ld	s1,8(sp)
    80201cc6:	6105                	addi	sp,sp,32
    80201cc8:	8082                	ret

0000000080201cca <allocproc>:
{
    80201cca:	1101                	addi	sp,sp,-32
    80201ccc:	ec06                	sd	ra,24(sp)
    80201cce:	e822                	sd	s0,16(sp)
    80201cd0:	e426                	sd	s1,8(sp)
    80201cd2:	e04a                	sd	s2,0(sp)
    80201cd4:	1000                	addi	s0,sp,32
  for(p = proc; p < &proc[NPROC]; p++) {
    80201cd6:	00015497          	auipc	s1,0x15
    80201cda:	4aa48493          	addi	s1,s1,1194 # 80217180 <proc>
    80201cde:	0001a917          	auipc	s2,0x1a
    80201ce2:	e1290913          	addi	s2,s2,-494 # 8021baf0 <bcache>
    acquire(&p->lock);
    80201ce6:	8526                	mv	a0,s1
    80201ce8:	fffff097          	auipc	ra,0xfffff
    80201cec:	a06080e7          	jalr	-1530(ra) # 802006ee <acquire>
    if(p->state == UNUSED) {
    80201cf0:	4c9c                	lw	a5,24(s1)
    80201cf2:	cf81                	beqz	a5,80201d0a <allocproc+0x40>
      release(&p->lock);
    80201cf4:	8526                	mv	a0,s1
    80201cf6:	fffff097          	auipc	ra,0xfffff
    80201cfa:	a4c080e7          	jalr	-1460(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201cfe:	17848493          	addi	s1,s1,376
    80201d02:	ff2492e3          	bne	s1,s2,80201ce6 <allocproc+0x1c>
  return NULL;
    80201d06:	4481                	li	s1,0
    80201d08:	a085                	j	80201d68 <allocproc+0x9e>
  p->pid = allocpid();
    80201d0a:	00000097          	auipc	ra,0x0
    80201d0e:	e22080e7          	jalr	-478(ra) # 80201b2c <allocpid>
    80201d12:	dc88                	sw	a0,56(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201d14:	fffff097          	auipc	ra,0xfffff
    80201d18:	86e080e7          	jalr	-1938(ra) # 80200582 <kalloc>
    80201d1c:	892a                	mv	s2,a0
    80201d1e:	f0a8                	sd	a0,96(s1)
    80201d20:	c939                	beqz	a0,80201d76 <allocproc+0xac>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201d22:	8526                	mv	a0,s1
    80201d24:	00000097          	auipc	ra,0x0
    80201d28:	e4e080e7          	jalr	-434(ra) # 80201b72 <proc_pagetable>
    80201d2c:	e8a8                	sd	a0,80(s1)
    80201d2e:	c939                	beqz	a0,80201d84 <allocproc+0xba>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80201d30:	00000097          	auipc	ra,0x0
    80201d34:	9ee080e7          	jalr	-1554(ra) # 8020171e <proc_kpagetable>
    80201d38:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201d3a:	c529                	beqz	a0,80201d84 <allocproc+0xba>
  p->kstack = VKSTACK;
    80201d3c:	0fb00793          	li	a5,251
    80201d40:	07fa                	slli	a5,a5,0x1e
    80201d42:	e0bc                	sd	a5,64(s1)
  memset(&p->context, 0, sizeof(p->context));
    80201d44:	07000613          	li	a2,112
    80201d48:	4581                	li	a1,0
    80201d4a:	06848513          	addi	a0,s1,104
    80201d4e:	fffff097          	auipc	ra,0xfffff
    80201d52:	a3c080e7          	jalr	-1476(ra) # 8020078a <memset>
  p->context.ra = (uint64)forkret;
    80201d56:	00000797          	auipc	a5,0x0
    80201d5a:	d7078793          	addi	a5,a5,-656 # 80201ac6 <forkret>
    80201d5e:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    80201d60:	60bc                	ld	a5,64(s1)
    80201d62:	6705                	lui	a4,0x1
    80201d64:	97ba                	add	a5,a5,a4
    80201d66:	f8bc                	sd	a5,112(s1)
}
    80201d68:	8526                	mv	a0,s1
    80201d6a:	60e2                	ld	ra,24(sp)
    80201d6c:	6442                	ld	s0,16(sp)
    80201d6e:	64a2                	ld	s1,8(sp)
    80201d70:	6902                	ld	s2,0(sp)
    80201d72:	6105                	addi	sp,sp,32
    80201d74:	8082                	ret
    release(&p->lock);
    80201d76:	8526                	mv	a0,s1
    80201d78:	fffff097          	auipc	ra,0xfffff
    80201d7c:	9ca080e7          	jalr	-1590(ra) # 80200742 <release>
    return NULL;
    80201d80:	84ca                	mv	s1,s2
    80201d82:	b7dd                	j	80201d68 <allocproc+0x9e>
    freeproc(p);
    80201d84:	8526                	mv	a0,s1
    80201d86:	00000097          	auipc	ra,0x0
    80201d8a:	eda080e7          	jalr	-294(ra) # 80201c60 <freeproc>
    release(&p->lock);
    80201d8e:	8526                	mv	a0,s1
    80201d90:	fffff097          	auipc	ra,0xfffff
    80201d94:	9b2080e7          	jalr	-1614(ra) # 80200742 <release>
    return NULL;
    80201d98:	4481                	li	s1,0
    80201d9a:	b7f9                	j	80201d68 <allocproc+0x9e>

0000000080201d9c <userinit>:
{
    80201d9c:	1101                	addi	sp,sp,-32
    80201d9e:	ec06                	sd	ra,24(sp)
    80201da0:	e822                	sd	s0,16(sp)
    80201da2:	e426                	sd	s1,8(sp)
    80201da4:	e04a                	sd	s2,0(sp)
    80201da6:	1000                	addi	s0,sp,32
  p = allocproc();
    80201da8:	00000097          	auipc	ra,0x0
    80201dac:	f22080e7          	jalr	-222(ra) # 80201cca <allocproc>
    80201db0:	84aa                	mv	s1,a0
  initproc = p;
    80201db2:	00015797          	auipc	a5,0x15
    80201db6:	3ca7b323          	sd	a0,966(a5) # 80217178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201dba:	6905                	lui	s2,0x1
    80201dbc:	6685                	lui	a3,0x1
    80201dbe:	ed868693          	addi	a3,a3,-296 # ed8 <_entry-0x801ff128>
    80201dc2:	0000b617          	auipc	a2,0xb
    80201dc6:	24660613          	addi	a2,a2,582 # 8020d008 <initcode>
    80201dca:	6d2c                	ld	a1,88(a0)
    80201dcc:	6928                	ld	a0,80(a0)
    80201dce:	fffff097          	auipc	ra,0xfffff
    80201dd2:	176080e7          	jalr	374(ra) # 80200f44 <uvminit>
  p->sz = PGSIZE;
    80201dd6:	0524b423          	sd	s2,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201dda:	70bc                	ld	a5,96(s1)
    80201ddc:	0007bc23          	sd	zero,24(a5)
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201de0:	70bc                	ld	a5,96(s1)
    80201de2:	0327b823          	sd	s2,48(a5)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201de6:	4641                	li	a2,16
    80201de8:	00008597          	auipc	a1,0x8
    80201dec:	84858593          	addi	a1,a1,-1976 # 80209630 <etext+0x630>
    80201df0:	16048513          	addi	a0,s1,352
    80201df4:	fffff097          	auipc	ra,0xfffff
    80201df8:	ae0080e7          	jalr	-1312(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    80201dfc:	4789                	li	a5,2
    80201dfe:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201e00:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    80201e04:	8526                	mv	a0,s1
    80201e06:	fffff097          	auipc	ra,0xfffff
    80201e0a:	93c080e7          	jalr	-1732(ra) # 80200742 <release>
}
    80201e0e:	60e2                	ld	ra,24(sp)
    80201e10:	6442                	ld	s0,16(sp)
    80201e12:	64a2                	ld	s1,8(sp)
    80201e14:	6902                	ld	s2,0(sp)
    80201e16:	6105                	addi	sp,sp,32
    80201e18:	8082                	ret

0000000080201e1a <growproc>:
{
    80201e1a:	1101                	addi	sp,sp,-32
    80201e1c:	ec06                	sd	ra,24(sp)
    80201e1e:	e822                	sd	s0,16(sp)
    80201e20:	e426                	sd	s1,8(sp)
    80201e22:	e04a                	sd	s2,0(sp)
    80201e24:	1000                	addi	s0,sp,32
    80201e26:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201e28:	00000097          	auipc	ra,0x0
    80201e2c:	c66080e7          	jalr	-922(ra) # 80201a8e <myproc>
    80201e30:	892a                	mv	s2,a0
  sz = p->sz;
    80201e32:	6530                	ld	a2,72(a0)
    80201e34:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201e38:	00904f63          	bgtz	s1,80201e56 <growproc+0x3c>
  } else if(n < 0){
    80201e3c:	0204ce63          	bltz	s1,80201e78 <growproc+0x5e>
  p->sz = sz;
    80201e40:	1782                	slli	a5,a5,0x20
    80201e42:	9381                	srli	a5,a5,0x20
    80201e44:	04f93423          	sd	a5,72(s2) # 1048 <_entry-0x801fefb8>
  return 0;
    80201e48:	4501                	li	a0,0
}
    80201e4a:	60e2                	ld	ra,24(sp)
    80201e4c:	6442                	ld	s0,16(sp)
    80201e4e:	64a2                	ld	s1,8(sp)
    80201e50:	6902                	ld	s2,0(sp)
    80201e52:	6105                	addi	sp,sp,32
    80201e54:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201e56:	00f486bb          	addw	a3,s1,a5
    80201e5a:	1682                	slli	a3,a3,0x20
    80201e5c:	9281                	srli	a3,a3,0x20
    80201e5e:	1602                	slli	a2,a2,0x20
    80201e60:	9201                	srli	a2,a2,0x20
    80201e62:	6d2c                	ld	a1,88(a0)
    80201e64:	6928                	ld	a0,80(a0)
    80201e66:	fffff097          	auipc	ra,0xfffff
    80201e6a:	1d8080e7          	jalr	472(ra) # 8020103e <uvmalloc>
    80201e6e:	0005079b          	sext.w	a5,a0
    80201e72:	f7f9                	bnez	a5,80201e40 <growproc+0x26>
      return -1;
    80201e74:	557d                	li	a0,-1
    80201e76:	bfd1                	j	80201e4a <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    80201e78:	00f486bb          	addw	a3,s1,a5
    80201e7c:	1682                	slli	a3,a3,0x20
    80201e7e:	9281                	srli	a3,a3,0x20
    80201e80:	1602                	slli	a2,a2,0x20
    80201e82:	9201                	srli	a2,a2,0x20
    80201e84:	6d2c                	ld	a1,88(a0)
    80201e86:	6928                	ld	a0,80(a0)
    80201e88:	fffff097          	auipc	ra,0xfffff
    80201e8c:	146080e7          	jalr	326(ra) # 80200fce <uvmdealloc>
    80201e90:	0005079b          	sext.w	a5,a0
    80201e94:	b775                	j	80201e40 <growproc+0x26>

0000000080201e96 <clone>:
{
    80201e96:	7139                	addi	sp,sp,-64
    80201e98:	fc06                	sd	ra,56(sp)
    80201e9a:	f822                	sd	s0,48(sp)
    80201e9c:	f426                	sd	s1,40(sp)
    80201e9e:	e456                	sd	s5,8(sp)
    80201ea0:	0080                	addi	s0,sp,64
    80201ea2:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80201ea4:	00000097          	auipc	ra,0x0
    80201ea8:	bea080e7          	jalr	-1046(ra) # 80201a8e <myproc>
    80201eac:	8aaa                	mv	s5,a0
  if((np = allocproc()) == 0){
    80201eae:	00000097          	auipc	ra,0x0
    80201eb2:	e1c080e7          	jalr	-484(ra) # 80201cca <allocproc>
    80201eb6:	10050963          	beqz	a0,80201fc8 <clone+0x132>
    80201eba:	ec4e                	sd	s3,24(sp)
    80201ebc:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80201ebe:	048ab683          	ld	a3,72(s5)
    80201ec2:	6d30                	ld	a2,88(a0)
    80201ec4:	692c                	ld	a1,80(a0)
    80201ec6:	050ab503          	ld	a0,80(s5)
    80201eca:	fffff097          	auipc	ra,0xfffff
    80201ece:	31c080e7          	jalr	796(ra) # 802011e6 <uvmcopy>
    80201ed2:	06054063          	bltz	a0,80201f32 <clone+0x9c>
    80201ed6:	f04a                	sd	s2,32(sp)
    80201ed8:	e852                	sd	s4,16(sp)
  np->sz = p->sz;
    80201eda:	048ab783          	ld	a5,72(s5)
    80201ede:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    80201ee2:	060ab683          	ld	a3,96(s5)
    80201ee6:	87b6                	mv	a5,a3
    80201ee8:	0609b703          	ld	a4,96(s3)
    80201eec:	12068693          	addi	a3,a3,288
    80201ef0:	0007b883          	ld	a7,0(a5)
    80201ef4:	0087b803          	ld	a6,8(a5)
    80201ef8:	6b88                	ld	a0,16(a5)
    80201efa:	6f90                	ld	a2,24(a5)
    80201efc:	01173023          	sd	a7,0(a4) # 1000 <_entry-0x801ff000>
    80201f00:	01073423          	sd	a6,8(a4)
    80201f04:	eb08                	sd	a0,16(a4)
    80201f06:	ef10                	sd	a2,24(a4)
    80201f08:	02078793          	addi	a5,a5,32
    80201f0c:	02070713          	addi	a4,a4,32
    80201f10:	fed790e3          	bne	a5,a3,80201ef0 <clone+0x5a>
  np->trapframe->a0 = 0;
    80201f14:	0609b783          	ld	a5,96(s3)
    80201f18:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    80201f1c:	c481                	beqz	s1,80201f24 <clone+0x8e>
    np->trapframe->sp = stack;
    80201f1e:	0609b783          	ld	a5,96(s3)
    80201f22:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    80201f24:	0d8a8493          	addi	s1,s5,216
    80201f28:	0d898913          	addi	s2,s3,216
    80201f2c:	158a8a13          	addi	s4,s5,344
    80201f30:	a015                	j	80201f54 <clone+0xbe>
    freeproc(np);
    80201f32:	854e                	mv	a0,s3
    80201f34:	00000097          	auipc	ra,0x0
    80201f38:	d2c080e7          	jalr	-724(ra) # 80201c60 <freeproc>
    release(&np->lock);
    80201f3c:	854e                	mv	a0,s3
    80201f3e:	fffff097          	auipc	ra,0xfffff
    80201f42:	804080e7          	jalr	-2044(ra) # 80200742 <release>
    return -1;
    80201f46:	54fd                	li	s1,-1
    80201f48:	69e2                	ld	s3,24(sp)
    80201f4a:	a885                	j	80201fba <clone+0x124>
  for(int i = 0; i < NOFILE; i++)
    80201f4c:	04a1                	addi	s1,s1,8
    80201f4e:	0921                	addi	s2,s2,8
    80201f50:	01448b63          	beq	s1,s4,80201f66 <clone+0xd0>
    if(p->ofile[i])
    80201f54:	6088                	ld	a0,0(s1)
    80201f56:	d97d                	beqz	a0,80201f4c <clone+0xb6>
      np->ofile[i] = filedup(p->ofile[i]);
    80201f58:	00002097          	auipc	ra,0x2
    80201f5c:	bce080e7          	jalr	-1074(ra) # 80203b26 <filedup>
    80201f60:	00a93023          	sd	a0,0(s2)
    80201f64:	b7e5                	j	80201f4c <clone+0xb6>
  np->cwd = edup(p->cwd);
    80201f66:	158ab503          	ld	a0,344(s5)
    80201f6a:	00004097          	auipc	ra,0x4
    80201f6e:	4c8080e7          	jalr	1224(ra) # 80206432 <edup>
    80201f72:	14a9bc23          	sd	a0,344(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80201f76:	4641                	li	a2,16
    80201f78:	160a8593          	addi	a1,s5,352
    80201f7c:	16098513          	addi	a0,s3,352
    80201f80:	fffff097          	auipc	ra,0xfffff
    80201f84:	954080e7          	jalr	-1708(ra) # 802008d4 <safestrcpy>
  pid = np->pid;
    80201f88:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    80201f8c:	854e                	mv	a0,s3
    80201f8e:	ffffe097          	auipc	ra,0xffffe
    80201f92:	7b4080e7          	jalr	1972(ra) # 80200742 <release>
  np->parent = p;
    80201f96:	0359b023          	sd	s5,32(s3)
  acquire(&np->lock);
    80201f9a:	854e                	mv	a0,s3
    80201f9c:	ffffe097          	auipc	ra,0xffffe
    80201fa0:	752080e7          	jalr	1874(ra) # 802006ee <acquire>
  np->state = RUNNABLE;
    80201fa4:	4789                	li	a5,2
    80201fa6:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    80201faa:	854e                	mv	a0,s3
    80201fac:	ffffe097          	auipc	ra,0xffffe
    80201fb0:	796080e7          	jalr	1942(ra) # 80200742 <release>
  return pid;
    80201fb4:	7902                	ld	s2,32(sp)
    80201fb6:	69e2                	ld	s3,24(sp)
    80201fb8:	6a42                	ld	s4,16(sp)
}
    80201fba:	8526                	mv	a0,s1
    80201fbc:	70e2                	ld	ra,56(sp)
    80201fbe:	7442                	ld	s0,48(sp)
    80201fc0:	74a2                	ld	s1,40(sp)
    80201fc2:	6aa2                	ld	s5,8(sp)
    80201fc4:	6121                	addi	sp,sp,64
    80201fc6:	8082                	ret
    return -1;
    80201fc8:	54fd                	li	s1,-1
    80201fca:	bfc5                	j	80201fba <clone+0x124>

0000000080201fcc <reparent>:
{
    80201fcc:	7179                	addi	sp,sp,-48
    80201fce:	f406                	sd	ra,40(sp)
    80201fd0:	f022                	sd	s0,32(sp)
    80201fd2:	ec26                	sd	s1,24(sp)
    80201fd4:	e84a                	sd	s2,16(sp)
    80201fd6:	e44e                	sd	s3,8(sp)
    80201fd8:	e052                	sd	s4,0(sp)
    80201fda:	1800                	addi	s0,sp,48
    80201fdc:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fde:	00015497          	auipc	s1,0x15
    80201fe2:	1a248493          	addi	s1,s1,418 # 80217180 <proc>
      pp->parent = initproc;
    80201fe6:	00015a17          	auipc	s4,0x15
    80201fea:	07aa0a13          	addi	s4,s4,122 # 80217060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fee:	0001a997          	auipc	s3,0x1a
    80201ff2:	b0298993          	addi	s3,s3,-1278 # 8021baf0 <bcache>
    80201ff6:	a029                	j	80202000 <reparent+0x34>
    80201ff8:	17848493          	addi	s1,s1,376
    80201ffc:	03348363          	beq	s1,s3,80202022 <reparent+0x56>
    if(pp->parent == p){
    80202000:	709c                	ld	a5,32(s1)
    80202002:	ff279be3          	bne	a5,s2,80201ff8 <reparent+0x2c>
      acquire(&pp->lock);
    80202006:	8526                	mv	a0,s1
    80202008:	ffffe097          	auipc	ra,0xffffe
    8020200c:	6e6080e7          	jalr	1766(ra) # 802006ee <acquire>
      pp->parent = initproc;
    80202010:	118a3783          	ld	a5,280(s4)
    80202014:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80202016:	8526                	mv	a0,s1
    80202018:	ffffe097          	auipc	ra,0xffffe
    8020201c:	72a080e7          	jalr	1834(ra) # 80200742 <release>
    80202020:	bfe1                	j	80201ff8 <reparent+0x2c>
}
    80202022:	70a2                	ld	ra,40(sp)
    80202024:	7402                	ld	s0,32(sp)
    80202026:	64e2                	ld	s1,24(sp)
    80202028:	6942                	ld	s2,16(sp)
    8020202a:	69a2                	ld	s3,8(sp)
    8020202c:	6a02                	ld	s4,0(sp)
    8020202e:	6145                	addi	sp,sp,48
    80202030:	8082                	ret

0000000080202032 <scheduler>:
{
    80202032:	715d                	addi	sp,sp,-80
    80202034:	e486                	sd	ra,72(sp)
    80202036:	e0a2                	sd	s0,64(sp)
    80202038:	fc26                	sd	s1,56(sp)
    8020203a:	f84a                	sd	s2,48(sp)
    8020203c:	f44e                	sd	s3,40(sp)
    8020203e:	f052                	sd	s4,32(sp)
    80202040:	ec56                	sd	s5,24(sp)
    80202042:	e85a                	sd	s6,16(sp)
    80202044:	e45e                	sd	s7,8(sp)
    80202046:	e062                	sd	s8,0(sp)
    80202048:	0880                	addi	s0,sp,80
    8020204a:	8792                	mv	a5,tp
  int id = r_tp();
    8020204c:	2781                	sext.w	a5,a5
  c->proc = 0;
    8020204e:	00779b13          	slli	s6,a5,0x7
    80202052:	00015717          	auipc	a4,0x15
    80202056:	00e70713          	addi	a4,a4,14 # 80217060 <pid_lock>
    8020205a:	975a                	add	a4,a4,s6
    8020205c:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    80202060:	00015717          	auipc	a4,0x15
    80202064:	02070713          	addi	a4,a4,32 # 80217080 <cpus+0x8>
    80202068:	9b3a                	add	s6,s6,a4
        c->proc = p;
    8020206a:	079e                	slli	a5,a5,0x7
    8020206c:	00015a97          	auipc	s5,0x15
    80202070:	ff4a8a93          	addi	s5,s5,-12 # 80217060 <pid_lock>
    80202074:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    80202076:	5a7d                	li	s4,-1
    80202078:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    8020207a:	0000db97          	auipc	s7,0xd
    8020207e:	daebbb83          	ld	s7,-594(s7) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202082:	a8a5                	j	802020fa <scheduler+0xc8>
      release(&p->lock);
    80202084:	8526                	mv	a0,s1
    80202086:	ffffe097          	auipc	ra,0xffffe
    8020208a:	6bc080e7          	jalr	1724(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++) {
    8020208e:	17848493          	addi	s1,s1,376
    80202092:	05248a63          	beq	s1,s2,802020e6 <scheduler+0xb4>
      acquire(&p->lock);
    80202096:	8526                	mv	a0,s1
    80202098:	ffffe097          	auipc	ra,0xffffe
    8020209c:	656080e7          	jalr	1622(ra) # 802006ee <acquire>
      if(p->state == RUNNABLE) {
    802020a0:	4c9c                	lw	a5,24(s1)
    802020a2:	ff3791e3          	bne	a5,s3,80202084 <scheduler+0x52>
        p->state = RUNNING;
    802020a6:	478d                	li	a5,3
    802020a8:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    802020aa:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    802020ae:	6cbc                	ld	a5,88(s1)
    802020b0:	83b1                	srli	a5,a5,0xc
    802020b2:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802020b6:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802020ba:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    802020be:	06848593          	addi	a1,s1,104
    802020c2:	855a                	mv	a0,s6
    802020c4:	00000097          	auipc	ra,0x0
    802020c8:	728080e7          	jalr	1832(ra) # 802027ec <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802020cc:	000bb783          	ld	a5,0(s7)
    802020d0:	83b1                	srli	a5,a5,0xc
    802020d2:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802020d6:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802020da:	12000073          	sfence.vma
        c->proc = 0;
    802020de:	000abc23          	sd	zero,24(s5)
        found = 1;
    802020e2:	4c05                	li	s8,1
    802020e4:	b745                	j	80202084 <scheduler+0x52>
    if(found == 0) {
    802020e6:	000c1a63          	bnez	s8,802020fa <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020ea:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020ee:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802020f2:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    802020f6:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020fa:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020fe:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202102:	10079073          	csrw	sstatus,a5
    int found = 0;
    80202106:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++) {
    80202108:	00015497          	auipc	s1,0x15
    8020210c:	07848493          	addi	s1,s1,120 # 80217180 <proc>
      if(p->state == RUNNABLE) {
    80202110:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++) {
    80202112:	0001a917          	auipc	s2,0x1a
    80202116:	9de90913          	addi	s2,s2,-1570 # 8021baf0 <bcache>
    8020211a:	bfb5                	j	80202096 <scheduler+0x64>

000000008020211c <sched>:
{
    8020211c:	7179                	addi	sp,sp,-48
    8020211e:	f406                	sd	ra,40(sp)
    80202120:	f022                	sd	s0,32(sp)
    80202122:	ec26                	sd	s1,24(sp)
    80202124:	e84a                	sd	s2,16(sp)
    80202126:	e44e                	sd	s3,8(sp)
    80202128:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020212a:	00000097          	auipc	ra,0x0
    8020212e:	964080e7          	jalr	-1692(ra) # 80201a8e <myproc>
    80202132:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80202134:	ffffe097          	auipc	ra,0xffffe
    80202138:	58c080e7          	jalr	1420(ra) # 802006c0 <holding>
    8020213c:	c93d                	beqz	a0,802021b2 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020213e:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    80202140:	2781                	sext.w	a5,a5
    80202142:	079e                	slli	a5,a5,0x7
    80202144:	00015717          	auipc	a4,0x15
    80202148:	f1c70713          	addi	a4,a4,-228 # 80217060 <pid_lock>
    8020214c:	97ba                	add	a5,a5,a4
    8020214e:	0907a703          	lw	a4,144(a5)
    80202152:	4785                	li	a5,1
    80202154:	06f71763          	bne	a4,a5,802021c2 <sched+0xa6>
  if(p->state == RUNNING)
    80202158:	4c98                	lw	a4,24(s1)
    8020215a:	478d                	li	a5,3
    8020215c:	06f70b63          	beq	a4,a5,802021d2 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202160:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202164:	8b89                	andi	a5,a5,2
  if(intr_get())
    80202166:	efb5                	bnez	a5,802021e2 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202168:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8020216a:	00015917          	auipc	s2,0x15
    8020216e:	ef690913          	addi	s2,s2,-266 # 80217060 <pid_lock>
    80202172:	2781                	sext.w	a5,a5
    80202174:	079e                	slli	a5,a5,0x7
    80202176:	97ca                	add	a5,a5,s2
    80202178:	0947a983          	lw	s3,148(a5)
    8020217c:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    8020217e:	2781                	sext.w	a5,a5
    80202180:	079e                	slli	a5,a5,0x7
    80202182:	00015597          	auipc	a1,0x15
    80202186:	efe58593          	addi	a1,a1,-258 # 80217080 <cpus+0x8>
    8020218a:	95be                	add	a1,a1,a5
    8020218c:	06848513          	addi	a0,s1,104
    80202190:	00000097          	auipc	ra,0x0
    80202194:	65c080e7          	jalr	1628(ra) # 802027ec <swtch>
    80202198:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8020219a:	2781                	sext.w	a5,a5
    8020219c:	079e                	slli	a5,a5,0x7
    8020219e:	993e                	add	s2,s2,a5
    802021a0:	09392a23          	sw	s3,148(s2)
}
    802021a4:	70a2                	ld	ra,40(sp)
    802021a6:	7402                	ld	s0,32(sp)
    802021a8:	64e2                	ld	s1,24(sp)
    802021aa:	6942                	ld	s2,16(sp)
    802021ac:	69a2                	ld	s3,8(sp)
    802021ae:	6145                	addi	sp,sp,48
    802021b0:	8082                	ret
    panic("sched p->lock");
    802021b2:	00007517          	auipc	a0,0x7
    802021b6:	48e50513          	addi	a0,a0,1166 # 80209640 <etext+0x640>
    802021ba:	ffffe097          	auipc	ra,0xffffe
    802021be:	f8a080e7          	jalr	-118(ra) # 80200144 <panic>
    panic("sched locks");
    802021c2:	00007517          	auipc	a0,0x7
    802021c6:	48e50513          	addi	a0,a0,1166 # 80209650 <etext+0x650>
    802021ca:	ffffe097          	auipc	ra,0xffffe
    802021ce:	f7a080e7          	jalr	-134(ra) # 80200144 <panic>
    panic("sched running");
    802021d2:	00007517          	auipc	a0,0x7
    802021d6:	48e50513          	addi	a0,a0,1166 # 80209660 <etext+0x660>
    802021da:	ffffe097          	auipc	ra,0xffffe
    802021de:	f6a080e7          	jalr	-150(ra) # 80200144 <panic>
    panic("sched interruptible");
    802021e2:	00007517          	auipc	a0,0x7
    802021e6:	48e50513          	addi	a0,a0,1166 # 80209670 <etext+0x670>
    802021ea:	ffffe097          	auipc	ra,0xffffe
    802021ee:	f5a080e7          	jalr	-166(ra) # 80200144 <panic>

00000000802021f2 <exit>:
{
    802021f2:	7179                	addi	sp,sp,-48
    802021f4:	f406                	sd	ra,40(sp)
    802021f6:	f022                	sd	s0,32(sp)
    802021f8:	ec26                	sd	s1,24(sp)
    802021fa:	e84a                	sd	s2,16(sp)
    802021fc:	e44e                	sd	s3,8(sp)
    802021fe:	e052                	sd	s4,0(sp)
    80202200:	1800                	addi	s0,sp,48
    80202202:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    80202204:	00000097          	auipc	ra,0x0
    80202208:	88a080e7          	jalr	-1910(ra) # 80201a8e <myproc>
    8020220c:	89aa                	mv	s3,a0
  if(p == initproc)
    8020220e:	00015797          	auipc	a5,0x15
    80202212:	f6a7b783          	ld	a5,-150(a5) # 80217178 <initproc>
    80202216:	0d850493          	addi	s1,a0,216
    8020221a:	15850913          	addi	s2,a0,344
    8020221e:	02a79363          	bne	a5,a0,80202244 <exit+0x52>
    panic("init exiting");
    80202222:	00007517          	auipc	a0,0x7
    80202226:	46650513          	addi	a0,a0,1126 # 80209688 <etext+0x688>
    8020222a:	ffffe097          	auipc	ra,0xffffe
    8020222e:	f1a080e7          	jalr	-230(ra) # 80200144 <panic>
      fileclose(f);
    80202232:	00002097          	auipc	ra,0x2
    80202236:	946080e7          	jalr	-1722(ra) # 80203b78 <fileclose>
      p->ofile[fd] = 0;
    8020223a:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    8020223e:	04a1                	addi	s1,s1,8
    80202240:	01248563          	beq	s1,s2,8020224a <exit+0x58>
    if(p->ofile[fd]){
    80202244:	6088                	ld	a0,0(s1)
    80202246:	f575                	bnez	a0,80202232 <exit+0x40>
    80202248:	bfdd                	j	8020223e <exit+0x4c>
  eput(p->cwd);
    8020224a:	1589b503          	ld	a0,344(s3)
    8020224e:	00004097          	auipc	ra,0x4
    80202252:	4c6080e7          	jalr	1222(ra) # 80206714 <eput>
  p->cwd = 0;
    80202256:	1409bc23          	sd	zero,344(s3)
  acquire(&initproc->lock);
    8020225a:	00015497          	auipc	s1,0x15
    8020225e:	e0648493          	addi	s1,s1,-506 # 80217060 <pid_lock>
    80202262:	1184b503          	ld	a0,280(s1)
    80202266:	ffffe097          	auipc	ra,0xffffe
    8020226a:	488080e7          	jalr	1160(ra) # 802006ee <acquire>
  wakeup1(initproc);
    8020226e:	1184b503          	ld	a0,280(s1)
    80202272:	fffff097          	auipc	ra,0xfffff
    80202276:	630080e7          	jalr	1584(ra) # 802018a2 <wakeup1>
  release(&initproc->lock);
    8020227a:	1184b503          	ld	a0,280(s1)
    8020227e:	ffffe097          	auipc	ra,0xffffe
    80202282:	4c4080e7          	jalr	1220(ra) # 80200742 <release>
  acquire(&p->lock);
    80202286:	854e                	mv	a0,s3
    80202288:	ffffe097          	auipc	ra,0xffffe
    8020228c:	466080e7          	jalr	1126(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    80202290:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    80202294:	854e                	mv	a0,s3
    80202296:	ffffe097          	auipc	ra,0xffffe
    8020229a:	4ac080e7          	jalr	1196(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    8020229e:	8526                	mv	a0,s1
    802022a0:	ffffe097          	auipc	ra,0xffffe
    802022a4:	44e080e7          	jalr	1102(ra) # 802006ee <acquire>
  acquire(&p->lock);
    802022a8:	854e                	mv	a0,s3
    802022aa:	ffffe097          	auipc	ra,0xffffe
    802022ae:	444080e7          	jalr	1092(ra) # 802006ee <acquire>
  reparent(p);
    802022b2:	854e                	mv	a0,s3
    802022b4:	00000097          	auipc	ra,0x0
    802022b8:	d18080e7          	jalr	-744(ra) # 80201fcc <reparent>
  wakeup1(original_parent);
    802022bc:	8526                	mv	a0,s1
    802022be:	fffff097          	auipc	ra,0xfffff
    802022c2:	5e4080e7          	jalr	1508(ra) # 802018a2 <wakeup1>
  p->xstate = status;
    802022c6:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    802022ca:	4791                	li	a5,4
    802022cc:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    802022d0:	8526                	mv	a0,s1
    802022d2:	ffffe097          	auipc	ra,0xffffe
    802022d6:	470080e7          	jalr	1136(ra) # 80200742 <release>
  sched();
    802022da:	00000097          	auipc	ra,0x0
    802022de:	e42080e7          	jalr	-446(ra) # 8020211c <sched>
  panic("zombie exit");
    802022e2:	00007517          	auipc	a0,0x7
    802022e6:	3b650513          	addi	a0,a0,950 # 80209698 <etext+0x698>
    802022ea:	ffffe097          	auipc	ra,0xffffe
    802022ee:	e5a080e7          	jalr	-422(ra) # 80200144 <panic>

00000000802022f2 <yield>:
{
    802022f2:	1101                	addi	sp,sp,-32
    802022f4:	ec06                	sd	ra,24(sp)
    802022f6:	e822                	sd	s0,16(sp)
    802022f8:	e426                	sd	s1,8(sp)
    802022fa:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802022fc:	fffff097          	auipc	ra,0xfffff
    80202300:	792080e7          	jalr	1938(ra) # 80201a8e <myproc>
    80202304:	84aa                	mv	s1,a0
  acquire(&p->lock);
    80202306:	ffffe097          	auipc	ra,0xffffe
    8020230a:	3e8080e7          	jalr	1000(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    8020230e:	4789                	li	a5,2
    80202310:	cc9c                	sw	a5,24(s1)
  sched();
    80202312:	00000097          	auipc	ra,0x0
    80202316:	e0a080e7          	jalr	-502(ra) # 8020211c <sched>
  release(&p->lock);
    8020231a:	8526                	mv	a0,s1
    8020231c:	ffffe097          	auipc	ra,0xffffe
    80202320:	426080e7          	jalr	1062(ra) # 80200742 <release>
}
    80202324:	60e2                	ld	ra,24(sp)
    80202326:	6442                	ld	s0,16(sp)
    80202328:	64a2                	ld	s1,8(sp)
    8020232a:	6105                	addi	sp,sp,32
    8020232c:	8082                	ret

000000008020232e <sleep>:
{
    8020232e:	7179                	addi	sp,sp,-48
    80202330:	f406                	sd	ra,40(sp)
    80202332:	f022                	sd	s0,32(sp)
    80202334:	ec26                	sd	s1,24(sp)
    80202336:	e84a                	sd	s2,16(sp)
    80202338:	e44e                	sd	s3,8(sp)
    8020233a:	1800                	addi	s0,sp,48
    8020233c:	89aa                	mv	s3,a0
    8020233e:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202340:	fffff097          	auipc	ra,0xfffff
    80202344:	74e080e7          	jalr	1870(ra) # 80201a8e <myproc>
    80202348:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    8020234a:	05250663          	beq	a0,s2,80202396 <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    8020234e:	ffffe097          	auipc	ra,0xffffe
    80202352:	3a0080e7          	jalr	928(ra) # 802006ee <acquire>
    release(lk);
    80202356:	854a                	mv	a0,s2
    80202358:	ffffe097          	auipc	ra,0xffffe
    8020235c:	3ea080e7          	jalr	1002(ra) # 80200742 <release>
  p->chan = chan;
    80202360:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    80202364:	4785                	li	a5,1
    80202366:	cc9c                	sw	a5,24(s1)
  sched();
    80202368:	00000097          	auipc	ra,0x0
    8020236c:	db4080e7          	jalr	-588(ra) # 8020211c <sched>
  p->chan = 0;
    80202370:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    80202374:	8526                	mv	a0,s1
    80202376:	ffffe097          	auipc	ra,0xffffe
    8020237a:	3cc080e7          	jalr	972(ra) # 80200742 <release>
    acquire(lk);
    8020237e:	854a                	mv	a0,s2
    80202380:	ffffe097          	auipc	ra,0xffffe
    80202384:	36e080e7          	jalr	878(ra) # 802006ee <acquire>
}
    80202388:	70a2                	ld	ra,40(sp)
    8020238a:	7402                	ld	s0,32(sp)
    8020238c:	64e2                	ld	s1,24(sp)
    8020238e:	6942                	ld	s2,16(sp)
    80202390:	69a2                	ld	s3,8(sp)
    80202392:	6145                	addi	sp,sp,48
    80202394:	8082                	ret
  p->chan = chan;
    80202396:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    8020239a:	4785                	li	a5,1
    8020239c:	cd1c                	sw	a5,24(a0)
  sched();
    8020239e:	00000097          	auipc	ra,0x0
    802023a2:	d7e080e7          	jalr	-642(ra) # 8020211c <sched>
  p->chan = 0;
    802023a6:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    802023aa:	bff9                	j	80202388 <sleep+0x5a>

00000000802023ac <wait>:
{
    802023ac:	715d                	addi	sp,sp,-80
    802023ae:	e486                	sd	ra,72(sp)
    802023b0:	e0a2                	sd	s0,64(sp)
    802023b2:	fc26                	sd	s1,56(sp)
    802023b4:	f84a                	sd	s2,48(sp)
    802023b6:	f44e                	sd	s3,40(sp)
    802023b8:	f052                	sd	s4,32(sp)
    802023ba:	ec56                	sd	s5,24(sp)
    802023bc:	e85a                	sd	s6,16(sp)
    802023be:	e45e                	sd	s7,8(sp)
    802023c0:	0880                	addi	s0,sp,80
    802023c2:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    802023c4:	fffff097          	auipc	ra,0xfffff
    802023c8:	6ca080e7          	jalr	1738(ra) # 80201a8e <myproc>
    802023cc:	892a                	mv	s2,a0
  acquire(&p->lock);
    802023ce:	ffffe097          	auipc	ra,0xffffe
    802023d2:	320080e7          	jalr	800(ra) # 802006ee <acquire>
    havekids = 0;
    802023d6:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    802023d8:	4a11                	li	s4,4
        havekids = 1;
    802023da:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    802023dc:	00019997          	auipc	s3,0x19
    802023e0:	71498993          	addi	s3,s3,1812 # 8021baf0 <bcache>
    802023e4:	a075                	j	80202490 <wait+0xe4>
          pid = np->pid;
    802023e6:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802023ea:	000b0c63          	beqz	s6,80202402 <wait+0x56>
    802023ee:	4611                	li	a2,4
    802023f0:	03448593          	addi	a1,s1,52
    802023f4:	855a                	mv	a0,s6
    802023f6:	fffff097          	auipc	ra,0xfffff
    802023fa:	fc2080e7          	jalr	-62(ra) # 802013b8 <copyout2>
    802023fe:	02054d63          	bltz	a0,80202438 <wait+0x8c>
          freeproc(np);
    80202402:	8526                	mv	a0,s1
    80202404:	00000097          	auipc	ra,0x0
    80202408:	85c080e7          	jalr	-1956(ra) # 80201c60 <freeproc>
          release(&np->lock);
    8020240c:	8526                	mv	a0,s1
    8020240e:	ffffe097          	auipc	ra,0xffffe
    80202412:	334080e7          	jalr	820(ra) # 80200742 <release>
          release(&p->lock);
    80202416:	854a                	mv	a0,s2
    80202418:	ffffe097          	auipc	ra,0xffffe
    8020241c:	32a080e7          	jalr	810(ra) # 80200742 <release>
}
    80202420:	854e                	mv	a0,s3
    80202422:	60a6                	ld	ra,72(sp)
    80202424:	6406                	ld	s0,64(sp)
    80202426:	74e2                	ld	s1,56(sp)
    80202428:	7942                	ld	s2,48(sp)
    8020242a:	79a2                	ld	s3,40(sp)
    8020242c:	7a02                	ld	s4,32(sp)
    8020242e:	6ae2                	ld	s5,24(sp)
    80202430:	6b42                	ld	s6,16(sp)
    80202432:	6ba2                	ld	s7,8(sp)
    80202434:	6161                	addi	sp,sp,80
    80202436:	8082                	ret
            release(&np->lock);
    80202438:	8526                	mv	a0,s1
    8020243a:	ffffe097          	auipc	ra,0xffffe
    8020243e:	308080e7          	jalr	776(ra) # 80200742 <release>
            release(&p->lock);
    80202442:	854a                	mv	a0,s2
    80202444:	ffffe097          	auipc	ra,0xffffe
    80202448:	2fe080e7          	jalr	766(ra) # 80200742 <release>
            return -1;
    8020244c:	59fd                	li	s3,-1
    8020244e:	bfc9                	j	80202420 <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    80202450:	17848493          	addi	s1,s1,376
    80202454:	03348463          	beq	s1,s3,8020247c <wait+0xd0>
      if(np->parent == p){
    80202458:	709c                	ld	a5,32(s1)
    8020245a:	ff279be3          	bne	a5,s2,80202450 <wait+0xa4>
        acquire(&np->lock);
    8020245e:	8526                	mv	a0,s1
    80202460:	ffffe097          	auipc	ra,0xffffe
    80202464:	28e080e7          	jalr	654(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202468:	4c9c                	lw	a5,24(s1)
    8020246a:	f7478ee3          	beq	a5,s4,802023e6 <wait+0x3a>
        release(&np->lock);
    8020246e:	8526                	mv	a0,s1
    80202470:	ffffe097          	auipc	ra,0xffffe
    80202474:	2d2080e7          	jalr	722(ra) # 80200742 <release>
        havekids = 1;
    80202478:	8756                	mv	a4,s5
    8020247a:	bfd9                	j	80202450 <wait+0xa4>
    if(!havekids || p->killed){
    8020247c:	c305                	beqz	a4,8020249c <wait+0xf0>
    8020247e:	03092783          	lw	a5,48(s2)
    80202482:	ef89                	bnez	a5,8020249c <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    80202484:	85ca                	mv	a1,s2
    80202486:	854a                	mv	a0,s2
    80202488:	00000097          	auipc	ra,0x0
    8020248c:	ea6080e7          	jalr	-346(ra) # 8020232e <sleep>
    havekids = 0;
    80202490:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    80202492:	00015497          	auipc	s1,0x15
    80202496:	cee48493          	addi	s1,s1,-786 # 80217180 <proc>
    8020249a:	bf7d                	j	80202458 <wait+0xac>
      release(&p->lock);
    8020249c:	854a                	mv	a0,s2
    8020249e:	ffffe097          	auipc	ra,0xffffe
    802024a2:	2a4080e7          	jalr	676(ra) # 80200742 <release>
      return -1;
    802024a6:	59fd                	li	s3,-1
    802024a8:	bfa5                	j	80202420 <wait+0x74>

00000000802024aa <wakeup>:
{
    802024aa:	7139                	addi	sp,sp,-64
    802024ac:	fc06                	sd	ra,56(sp)
    802024ae:	f822                	sd	s0,48(sp)
    802024b0:	f426                	sd	s1,40(sp)
    802024b2:	f04a                	sd	s2,32(sp)
    802024b4:	ec4e                	sd	s3,24(sp)
    802024b6:	e852                	sd	s4,16(sp)
    802024b8:	e456                	sd	s5,8(sp)
    802024ba:	0080                	addi	s0,sp,64
    802024bc:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    802024be:	00015497          	auipc	s1,0x15
    802024c2:	cc248493          	addi	s1,s1,-830 # 80217180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    802024c6:	4985                	li	s3,1
      p->state = RUNNABLE;
    802024c8:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    802024ca:	00019917          	auipc	s2,0x19
    802024ce:	62690913          	addi	s2,s2,1574 # 8021baf0 <bcache>
    802024d2:	a811                	j	802024e6 <wakeup+0x3c>
    release(&p->lock);
    802024d4:	8526                	mv	a0,s1
    802024d6:	ffffe097          	auipc	ra,0xffffe
    802024da:	26c080e7          	jalr	620(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    802024de:	17848493          	addi	s1,s1,376
    802024e2:	03248063          	beq	s1,s2,80202502 <wakeup+0x58>
    acquire(&p->lock);
    802024e6:	8526                	mv	a0,s1
    802024e8:	ffffe097          	auipc	ra,0xffffe
    802024ec:	206080e7          	jalr	518(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    802024f0:	4c9c                	lw	a5,24(s1)
    802024f2:	ff3791e3          	bne	a5,s3,802024d4 <wakeup+0x2a>
    802024f6:	749c                	ld	a5,40(s1)
    802024f8:	fd479ee3          	bne	a5,s4,802024d4 <wakeup+0x2a>
      p->state = RUNNABLE;
    802024fc:	0154ac23          	sw	s5,24(s1)
    80202500:	bfd1                	j	802024d4 <wakeup+0x2a>
}
    80202502:	70e2                	ld	ra,56(sp)
    80202504:	7442                	ld	s0,48(sp)
    80202506:	74a2                	ld	s1,40(sp)
    80202508:	7902                	ld	s2,32(sp)
    8020250a:	69e2                	ld	s3,24(sp)
    8020250c:	6a42                	ld	s4,16(sp)
    8020250e:	6aa2                	ld	s5,8(sp)
    80202510:	6121                	addi	sp,sp,64
    80202512:	8082                	ret

0000000080202514 <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    80202514:	7179                	addi	sp,sp,-48
    80202516:	f406                	sd	ra,40(sp)
    80202518:	f022                	sd	s0,32(sp)
    8020251a:	ec26                	sd	s1,24(sp)
    8020251c:	e84a                	sd	s2,16(sp)
    8020251e:	e44e                	sd	s3,8(sp)
    80202520:	1800                	addi	s0,sp,48
    80202522:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    80202524:	00015497          	auipc	s1,0x15
    80202528:	c5c48493          	addi	s1,s1,-932 # 80217180 <proc>
    8020252c:	00019997          	auipc	s3,0x19
    80202530:	5c498993          	addi	s3,s3,1476 # 8021baf0 <bcache>
    acquire(&p->lock);
    80202534:	8526                	mv	a0,s1
    80202536:	ffffe097          	auipc	ra,0xffffe
    8020253a:	1b8080e7          	jalr	440(ra) # 802006ee <acquire>
    if(p->pid == pid){
    8020253e:	5c9c                	lw	a5,56(s1)
    80202540:	01278d63          	beq	a5,s2,8020255a <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    80202544:	8526                	mv	a0,s1
    80202546:	ffffe097          	auipc	ra,0xffffe
    8020254a:	1fc080e7          	jalr	508(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    8020254e:	17848493          	addi	s1,s1,376
    80202552:	ff3491e3          	bne	s1,s3,80202534 <kill+0x20>
  }
  return -1;
    80202556:	557d                	li	a0,-1
    80202558:	a821                	j	80202570 <kill+0x5c>
      p->killed = 1;
    8020255a:	4785                	li	a5,1
    8020255c:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    8020255e:	4c98                	lw	a4,24(s1)
    80202560:	00f70f63          	beq	a4,a5,8020257e <kill+0x6a>
      release(&p->lock);
    80202564:	8526                	mv	a0,s1
    80202566:	ffffe097          	auipc	ra,0xffffe
    8020256a:	1dc080e7          	jalr	476(ra) # 80200742 <release>
      return 0;
    8020256e:	4501                	li	a0,0
}
    80202570:	70a2                	ld	ra,40(sp)
    80202572:	7402                	ld	s0,32(sp)
    80202574:	64e2                	ld	s1,24(sp)
    80202576:	6942                	ld	s2,16(sp)
    80202578:	69a2                	ld	s3,8(sp)
    8020257a:	6145                	addi	sp,sp,48
    8020257c:	8082                	ret
        p->state = RUNNABLE;
    8020257e:	4789                	li	a5,2
    80202580:	cc9c                	sw	a5,24(s1)
    80202582:	b7cd                	j	80202564 <kill+0x50>

0000000080202584 <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80202584:	1101                	addi	sp,sp,-32
    80202586:	ec06                	sd	ra,24(sp)
    80202588:	e822                	sd	s0,16(sp)
    8020258a:	e426                	sd	s1,8(sp)
    8020258c:	1000                	addi	s0,sp,32
    8020258e:	84aa                	mv	s1,a0
    80202590:	852e                	mv	a0,a1
    80202592:	85b2                	mv	a1,a2
    80202594:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    80202596:	c891                	beqz	s1,802025aa <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202598:	fffff097          	auipc	ra,0xfffff
    8020259c:	e20080e7          	jalr	-480(ra) # 802013b8 <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    802025a0:	60e2                	ld	ra,24(sp)
    802025a2:	6442                	ld	s0,16(sp)
    802025a4:	64a2                	ld	s1,8(sp)
    802025a6:	6105                	addi	sp,sp,32
    802025a8:	8082                	ret
    memmove((char *)dst, src, len);
    802025aa:	0006861b          	sext.w	a2,a3
    802025ae:	ffffe097          	auipc	ra,0xffffe
    802025b2:	238080e7          	jalr	568(ra) # 802007e6 <memmove>
    return 0;
    802025b6:	8526                	mv	a0,s1
    802025b8:	b7e5                	j	802025a0 <either_copyout+0x1c>

00000000802025ba <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    802025ba:	1101                	addi	sp,sp,-32
    802025bc:	ec06                	sd	ra,24(sp)
    802025be:	e822                	sd	s0,16(sp)
    802025c0:	e426                	sd	s1,8(sp)
    802025c2:	1000                	addi	s0,sp,32
    802025c4:	84ae                	mv	s1,a1
    802025c6:	85b2                	mv	a1,a2
    802025c8:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    802025ca:	c891                	beqz	s1,802025de <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    802025cc:	fffff097          	auipc	ra,0xfffff
    802025d0:	ecc080e7          	jalr	-308(ra) # 80201498 <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    802025d4:	60e2                	ld	ra,24(sp)
    802025d6:	6442                	ld	s0,16(sp)
    802025d8:	64a2                	ld	s1,8(sp)
    802025da:	6105                	addi	sp,sp,32
    802025dc:	8082                	ret
    memmove(dst, (char*)src, len);
    802025de:	0006861b          	sext.w	a2,a3
    802025e2:	ffffe097          	auipc	ra,0xffffe
    802025e6:	204080e7          	jalr	516(ra) # 802007e6 <memmove>
    return 0;
    802025ea:	8526                	mv	a0,s1
    802025ec:	b7e5                	j	802025d4 <either_copyin+0x1a>

00000000802025ee <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    802025ee:	715d                	addi	sp,sp,-80
    802025f0:	e486                	sd	ra,72(sp)
    802025f2:	e0a2                	sd	s0,64(sp)
    802025f4:	fc26                	sd	s1,56(sp)
    802025f6:	f84a                	sd	s2,48(sp)
    802025f8:	f44e                	sd	s3,40(sp)
    802025fa:	f052                	sd	s4,32(sp)
    802025fc:	ec56                	sd	s5,24(sp)
    802025fe:	e85a                	sd	s6,16(sp)
    80202600:	e45e                	sd	s7,8(sp)
    80202602:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    80202604:	00007517          	auipc	a0,0x7
    80202608:	0ac50513          	addi	a0,a0,172 # 802096b0 <etext+0x6b0>
    8020260c:	ffffe097          	auipc	ra,0xffffe
    80202610:	b82080e7          	jalr	-1150(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202614:	00015497          	auipc	s1,0x15
    80202618:	ccc48493          	addi	s1,s1,-820 # 802172e0 <proc+0x160>
    8020261c:	00019917          	auipc	s2,0x19
    80202620:	63490913          	addi	s2,s2,1588 # 8021bc50 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202624:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    80202626:	00007997          	auipc	s3,0x7
    8020262a:	08298993          	addi	s3,s3,130 # 802096a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    8020262e:	00007a97          	auipc	s5,0x7
    80202632:	09aa8a93          	addi	s5,s5,154 # 802096c8 <etext+0x6c8>
    printf("\n");
    80202636:	00007a17          	auipc	s4,0x7
    8020263a:	9eaa0a13          	addi	s4,s4,-1558 # 80209020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020263e:	0000cb97          	auipc	s7,0xc
    80202642:	8a2b8b93          	addi	s7,s7,-1886 # 8020dee0 <states.0>
    80202646:	a01d                	j	8020266c <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202648:	ee86b703          	ld	a4,-280(a3)
    8020264c:	ed86a583          	lw	a1,-296(a3)
    80202650:	8556                	mv	a0,s5
    80202652:	ffffe097          	auipc	ra,0xffffe
    80202656:	b3c080e7          	jalr	-1220(ra) # 8020018e <printf>
    printf("\n");
    8020265a:	8552                	mv	a0,s4
    8020265c:	ffffe097          	auipc	ra,0xffffe
    80202660:	b32080e7          	jalr	-1230(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202664:	17848493          	addi	s1,s1,376
    80202668:	03248263          	beq	s1,s2,8020268c <procdump+0x9e>
    if(p->state == UNUSED)
    8020266c:	86a6                	mv	a3,s1
    8020266e:	eb84a783          	lw	a5,-328(s1)
    80202672:	dbed                	beqz	a5,80202664 <procdump+0x76>
      state = "???";
    80202674:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202676:	fcfb69e3          	bltu	s6,a5,80202648 <procdump+0x5a>
    8020267a:	02079713          	slli	a4,a5,0x20
    8020267e:	01d75793          	srli	a5,a4,0x1d
    80202682:	97de                	add	a5,a5,s7
    80202684:	6390                	ld	a2,0(a5)
    80202686:	f269                	bnez	a2,80202648 <procdump+0x5a>
      state = "???";
    80202688:	864e                	mv	a2,s3
    8020268a:	bf7d                	j	80202648 <procdump+0x5a>
  }
}
    8020268c:	60a6                	ld	ra,72(sp)
    8020268e:	6406                	ld	s0,64(sp)
    80202690:	74e2                	ld	s1,56(sp)
    80202692:	7942                	ld	s2,48(sp)
    80202694:	79a2                	ld	s3,40(sp)
    80202696:	7a02                	ld	s4,32(sp)
    80202698:	6ae2                	ld	s5,24(sp)
    8020269a:	6b42                	ld	s6,16(sp)
    8020269c:	6ba2                	ld	s7,8(sp)
    8020269e:	6161                	addi	sp,sp,80
    802026a0:	8082                	ret

00000000802026a2 <procnum>:

uint64
procnum(void)
{
    802026a2:	1141                	addi	sp,sp,-16
    802026a4:	e422                	sd	s0,8(sp)
    802026a6:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    802026a8:	00015797          	auipc	a5,0x15
    802026ac:	ad878793          	addi	a5,a5,-1320 # 80217180 <proc>
  int num = 0;
    802026b0:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    802026b2:	00019697          	auipc	a3,0x19
    802026b6:	43e68693          	addi	a3,a3,1086 # 8021baf0 <bcache>
    802026ba:	a029                	j	802026c4 <procnum+0x22>
    802026bc:	17878793          	addi	a5,a5,376
    802026c0:	00d78663          	beq	a5,a3,802026cc <procnum+0x2a>
    if (p->state != UNUSED) {
    802026c4:	4f98                	lw	a4,24(a5)
    802026c6:	db7d                	beqz	a4,802026bc <procnum+0x1a>
      num++;
    802026c8:	2505                	addiw	a0,a0,1
    802026ca:	bfcd                	j	802026bc <procnum+0x1a>
    }
  }

  return num;
}
    802026cc:	6422                	ld	s0,8(sp)
    802026ce:	0141                	addi	sp,sp,16
    802026d0:	8082                	ret

00000000802026d2 <wait4>:
// pid: -1 表示等待任意子进程，>0 表示等待指定 pid 的子进程
// status_addr: 用户态的地址，用来把 xstate 拷回去
// options: 暂不处理，直接写 0 即可
int
wait4(int pid, uint64 status_addr, int options)
{
    802026d2:	7159                	addi	sp,sp,-112
    802026d4:	f486                	sd	ra,104(sp)
    802026d6:	f0a2                	sd	s0,96(sp)
    802026d8:	eca6                	sd	s1,88(sp)
    802026da:	e8ca                	sd	s2,80(sp)
    802026dc:	e4ce                	sd	s3,72(sp)
    802026de:	e0d2                	sd	s4,64(sp)
    802026e0:	fc56                	sd	s5,56(sp)
    802026e2:	f85a                	sd	s6,48(sp)
    802026e4:	f45e                	sd	s7,40(sp)
    802026e6:	f062                	sd	s8,32(sp)
    802026e8:	ec66                	sd	s9,24(sp)
    802026ea:	1880                	addi	s0,sp,112
    802026ec:	8a2a                	mv	s4,a0
    802026ee:	8c2e                	mv	s8,a1
  struct proc *np;
  int havekids, child_pid;
  struct proc *p = myproc();
    802026f0:	fffff097          	auipc	ra,0xfffff
    802026f4:	39e080e7          	jalr	926(ra) # 80201a8e <myproc>
    802026f8:	892a                	mv	s2,a0

  // 1. 使用当前进程的锁，而不是不存在的 wait_lock
  acquire(&p->lock);
    802026fa:	ffffe097          	auipc	ra,0xffffe
    802026fe:	ff4080e7          	jalr	-12(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    80202702:	4c81                	li	s9,0
    for(np = proc; np < &proc[NPROC]; np++){
      if(np->parent == p){
        if(pid != -1 && np->pid != pid)
    80202704:	5afd                	li	s5,-1
          continue;

        havekids = 1;
        acquire(&np->lock);
        if(np->state == ZOMBIE){
    80202706:	4b11                	li	s6,4
        havekids = 1;
    80202708:	4b85                	li	s7,1
    for(np = proc; np < &proc[NPROC]; np++){
    8020270a:	00019997          	auipc	s3,0x19
    8020270e:	3e698993          	addi	s3,s3,998 # 8021baf0 <bcache>
    80202712:	a0c1                	j	802027d2 <wait4+0x100>
        acquire(&np->lock);
    80202714:	8526                	mv	a0,s1
    80202716:	ffffe097          	auipc	ra,0xffffe
    8020271a:	fd8080e7          	jalr	-40(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    8020271e:	4c9c                	lw	a5,24(s1)
    80202720:	03678563          	beq	a5,s6,8020274a <wait4+0x78>
          freeproc(np);
          release(&np->lock);
          release(&p->lock); // 释放当前进程锁
          return child_pid;
        }
        release(&np->lock);
    80202724:	8526                	mv	a0,s1
    80202726:	ffffe097          	auipc	ra,0xffffe
    8020272a:	01c080e7          	jalr	28(ra) # 80200742 <release>
        havekids = 1;
    8020272e:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    80202730:	17848493          	addi	s1,s1,376
    80202734:	09348563          	beq	s1,s3,802027be <wait4+0xec>
      if(np->parent == p){
    80202738:	709c                	ld	a5,32(s1)
    8020273a:	ff279be3          	bne	a5,s2,80202730 <wait4+0x5e>
        if(pid != -1 && np->pid != pid)
    8020273e:	fd5a0be3          	beq	s4,s5,80202714 <wait4+0x42>
    80202742:	5c9c                	lw	a5,56(s1)
    80202744:	fd4788e3          	beq	a5,s4,80202714 <wait4+0x42>
    80202748:	b7e5                	j	80202730 <wait4+0x5e>
          child_pid = np->pid;
    8020274a:	0384a983          	lw	s3,56(s1)
          if(status_addr != 0){
    8020274e:	000c0f63          	beqz	s8,8020276c <wait4+0x9a>
            int status = np->xstate;
    80202752:	58dc                	lw	a5,52(s1)
    80202754:	f8f42e23          	sw	a5,-100(s0)
            if(copyout2(status_addr, (char *)&status, sizeof(status)) < 0) {
    80202758:	4611                	li	a2,4
    8020275a:	f9c40593          	addi	a1,s0,-100
    8020275e:	8562                	mv	a0,s8
    80202760:	fffff097          	auipc	ra,0xfffff
    80202764:	c58080e7          	jalr	-936(ra) # 802013b8 <copyout2>
    80202768:	02054f63          	bltz	a0,802027a6 <wait4+0xd4>
          freeproc(np);
    8020276c:	8526                	mv	a0,s1
    8020276e:	fffff097          	auipc	ra,0xfffff
    80202772:	4f2080e7          	jalr	1266(ra) # 80201c60 <freeproc>
          release(&np->lock);
    80202776:	8526                	mv	a0,s1
    80202778:	ffffe097          	auipc	ra,0xffffe
    8020277c:	fca080e7          	jalr	-54(ra) # 80200742 <release>
          release(&p->lock); // 释放当前进程锁
    80202780:	854a                	mv	a0,s2
    80202782:	ffffe097          	auipc	ra,0xffffe
    80202786:	fc0080e7          	jalr	-64(ra) # 80200742 <release>
    }
    
    // 2. 在当前进程的锁上睡眠，等待子进程 exit 时的唤醒
    sleep(p, &p->lock);  
  }
    8020278a:	854e                	mv	a0,s3
    8020278c:	70a6                	ld	ra,104(sp)
    8020278e:	7406                	ld	s0,96(sp)
    80202790:	64e6                	ld	s1,88(sp)
    80202792:	6946                	ld	s2,80(sp)
    80202794:	69a6                	ld	s3,72(sp)
    80202796:	6a06                	ld	s4,64(sp)
    80202798:	7ae2                	ld	s5,56(sp)
    8020279a:	7b42                	ld	s6,48(sp)
    8020279c:	7ba2                	ld	s7,40(sp)
    8020279e:	7c02                	ld	s8,32(sp)
    802027a0:	6ce2                	ld	s9,24(sp)
    802027a2:	6165                	addi	sp,sp,112
    802027a4:	8082                	ret
              release(&np->lock);
    802027a6:	8526                	mv	a0,s1
    802027a8:	ffffe097          	auipc	ra,0xffffe
    802027ac:	f9a080e7          	jalr	-102(ra) # 80200742 <release>
              release(&p->lock);
    802027b0:	854a                	mv	a0,s2
    802027b2:	ffffe097          	auipc	ra,0xffffe
    802027b6:	f90080e7          	jalr	-112(ra) # 80200742 <release>
              return -1;
    802027ba:	59fd                	li	s3,-1
    802027bc:	b7f9                	j	8020278a <wait4+0xb8>
    if(!havekids || p->killed){
    802027be:	c305                	beqz	a4,802027de <wait4+0x10c>
    802027c0:	03092783          	lw	a5,48(s2)
    802027c4:	ef89                	bnez	a5,802027de <wait4+0x10c>
    sleep(p, &p->lock);  
    802027c6:	85ca                	mv	a1,s2
    802027c8:	854a                	mv	a0,s2
    802027ca:	00000097          	auipc	ra,0x0
    802027ce:	b64080e7          	jalr	-1180(ra) # 8020232e <sleep>
    havekids = 0;
    802027d2:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802027d4:	00015497          	auipc	s1,0x15
    802027d8:	9ac48493          	addi	s1,s1,-1620 # 80217180 <proc>
    802027dc:	bfb1                	j	80202738 <wait4+0x66>
      release(&p->lock);
    802027de:	854a                	mv	a0,s2
    802027e0:	ffffe097          	auipc	ra,0xffffe
    802027e4:	f62080e7          	jalr	-158(ra) # 80200742 <release>
      return -1;
    802027e8:	59fd                	li	s3,-1
    802027ea:	b745                	j	8020278a <wait4+0xb8>

00000000802027ec <swtch>:
    802027ec:	00153023          	sd	ra,0(a0)
    802027f0:	00253423          	sd	sp,8(a0)
    802027f4:	e900                	sd	s0,16(a0)
    802027f6:	ed04                	sd	s1,24(a0)
    802027f8:	03253023          	sd	s2,32(a0)
    802027fc:	03353423          	sd	s3,40(a0)
    80202800:	03453823          	sd	s4,48(a0)
    80202804:	03553c23          	sd	s5,56(a0)
    80202808:	05653023          	sd	s6,64(a0)
    8020280c:	05753423          	sd	s7,72(a0)
    80202810:	05853823          	sd	s8,80(a0)
    80202814:	05953c23          	sd	s9,88(a0)
    80202818:	07a53023          	sd	s10,96(a0)
    8020281c:	07b53423          	sd	s11,104(a0)
    80202820:	0005b083          	ld	ra,0(a1)
    80202824:	0085b103          	ld	sp,8(a1)
    80202828:	6980                	ld	s0,16(a1)
    8020282a:	6d84                	ld	s1,24(a1)
    8020282c:	0205b903          	ld	s2,32(a1)
    80202830:	0285b983          	ld	s3,40(a1)
    80202834:	0305ba03          	ld	s4,48(a1)
    80202838:	0385ba83          	ld	s5,56(a1)
    8020283c:	0405bb03          	ld	s6,64(a1)
    80202840:	0485bb83          	ld	s7,72(a1)
    80202844:	0505bc03          	ld	s8,80(a1)
    80202848:	0585bc83          	ld	s9,88(a1)
    8020284c:	0605bd03          	ld	s10,96(a1)
    80202850:	0685bd83          	ld	s11,104(a1)
    80202854:	8082                	ret

0000000080202856 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202856:	1141                	addi	sp,sp,-16
    80202858:	e406                	sd	ra,8(sp)
    8020285a:	e022                	sd	s0,0(sp)
    8020285c:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    8020285e:	0000c797          	auipc	a5,0xc
    80202862:	59a7b783          	ld	a5,1434(a5) # 8020edf8 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202866:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020286a:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020286e:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202872:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202876:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    8020287a:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    8020287e:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202882:	00003097          	auipc	ra,0x3
    80202886:	b74080e7          	jalr	-1164(ra) # 802053f6 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    8020288a:	60a2                	ld	ra,8(sp)
    8020288c:	6402                	ld	s0,0(sp)
    8020288e:	0141                	addi	sp,sp,16
    80202890:	8082                	ret

0000000080202892 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202892:	1141                	addi	sp,sp,-16
    80202894:	e406                	sd	ra,8(sp)
    80202896:	e022                	sd	s0,0(sp)
    80202898:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    8020289a:	fffff097          	auipc	ra,0xfffff
    8020289e:	1f4080e7          	jalr	500(ra) # 80201a8e <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028a2:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    802028a6:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802028a8:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    802028ac:	0000c697          	auipc	a3,0xc
    802028b0:	53c6b683          	ld	a3,1340(a3) # 8020ede8 <_GLOBAL_OFFSET_TABLE_+0x8>
    802028b4:	0000c717          	auipc	a4,0xc
    802028b8:	56473703          	ld	a4,1380(a4) # 8020ee18 <_GLOBAL_OFFSET_TABLE_+0x38>
    802028bc:	8f15                	sub	a4,a4,a3
    802028be:	040007b7          	lui	a5,0x4000
    802028c2:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    802028c4:	07b2                	slli	a5,a5,0xc
    802028c6:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    802028c8:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    802028cc:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    802028ce:	18002673          	csrr	a2,satp
    802028d2:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    802028d4:	7130                	ld	a2,96(a0)
    802028d6:	6138                	ld	a4,64(a0)
    802028d8:	6585                	lui	a1,0x1
    802028da:	972e                	add	a4,a4,a1
    802028dc:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    802028de:	7138                	ld	a4,96(a0)
    802028e0:	00000617          	auipc	a2,0x0
    802028e4:	0fc60613          	addi	a2,a2,252 # 802029dc <usertrap>
    802028e8:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    802028ea:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    802028ec:	8612                	mv	a2,tp
    802028ee:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028f0:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    802028f4:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    802028f8:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802028fc:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202900:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202902:	6f18                	ld	a4,24(a4)
    80202904:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202908:	692c                	ld	a1,80(a0)
    8020290a:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    8020290c:	0000c717          	auipc	a4,0xc
    80202910:	4e473703          	ld	a4,1252(a4) # 8020edf0 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202914:	8f15                	sub	a4,a4,a3
    80202916:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202918:	577d                	li	a4,-1
    8020291a:	177e                	slli	a4,a4,0x3f
    8020291c:	8dd9                	or	a1,a1,a4
    8020291e:	02000537          	lui	a0,0x2000
    80202922:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202924:	0536                	slli	a0,a0,0xd
    80202926:	9782                	jalr	a5
}
    80202928:	60a2                	ld	ra,8(sp)
    8020292a:	6402                	ld	s0,0(sp)
    8020292c:	0141                	addi	sp,sp,16
    8020292e:	8082                	ret

0000000080202930 <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202930:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202934:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202936:	0a07d263          	bgez	a5,802029da <devintr+0xaa>
int devintr(void) {
    8020293a:	1101                	addi	sp,sp,-32
    8020293c:	ec06                	sd	ra,24(sp)
    8020293e:	e822                	sd	s0,16(sp)
    80202940:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202942:	0ff7f713          	zext.b	a4,a5
    80202946:	46a5                	li	a3,9
    80202948:	00d70c63          	beq	a4,a3,80202960 <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    8020294c:	577d                	li	a4,-1
    8020294e:	177e                	slli	a4,a4,0x3f
    80202950:	0715                	addi	a4,a4,5
	else { return 0;}
    80202952:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202954:	06e78d63          	beq	a5,a4,802029ce <devintr+0x9e>
}
    80202958:	60e2                	ld	ra,24(sp)
    8020295a:	6442                	ld	s0,16(sp)
    8020295c:	6105                	addi	sp,sp,32
    8020295e:	8082                	ret
    80202960:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202962:	00004097          	auipc	ra,0x4
    80202966:	608080e7          	jalr	1544(ra) # 80206f6a <plic_claim>
    8020296a:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    8020296c:	47a9                	li	a5,10
    8020296e:	00f50963          	beq	a0,a5,80202980 <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202972:	4785                	li	a5,1
    80202974:	02f50e63          	beq	a0,a5,802029b0 <devintr+0x80>
		return 1;
    80202978:	4505                	li	a0,1
		else if (irq) {
    8020297a:	e0a1                	bnez	s1,802029ba <devintr+0x8a>
    8020297c:	64a2                	ld	s1,8(sp)
    8020297e:	bfe9                	j	80202958 <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202980:	4501                	li	a0,0
    80202982:	4581                	li	a1,0
    80202984:	4601                	li	a2,0
    80202986:	4681                	li	a3,0
    80202988:	4889                	li	a7,2
    8020298a:	00000073          	ecall
    8020298e:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202990:	57fd                	li	a5,-1
    80202992:	00f51a63          	bne	a0,a5,802029a6 <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202996:	8526                	mv	a0,s1
    80202998:	00004097          	auipc	ra,0x4
    8020299c:	5fc080e7          	jalr	1532(ra) # 80206f94 <plic_complete>
		return 1;
    802029a0:	4505                	li	a0,1
    802029a2:	64a2                	ld	s1,8(sp)
    802029a4:	bf55                	j	80202958 <devintr+0x28>
				consoleintr(c);
    802029a6:	00005097          	auipc	ra,0x5
    802029aa:	810080e7          	jalr	-2032(ra) # 802071b6 <consoleintr>
    802029ae:	b7e5                	j	80202996 <devintr+0x66>
			disk_intr();
    802029b0:	00003097          	auipc	ra,0x3
    802029b4:	b06080e7          	jalr	-1274(ra) # 802054b6 <disk_intr>
		if (irq) { plic_complete(irq);}
    802029b8:	bff9                	j	80202996 <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    802029ba:	85a6                	mv	a1,s1
    802029bc:	00007517          	auipc	a0,0x7
    802029c0:	d4450513          	addi	a0,a0,-700 # 80209700 <etext+0x700>
    802029c4:	ffffd097          	auipc	ra,0xffffd
    802029c8:	7ca080e7          	jalr	1994(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    802029cc:	b7e9                	j	80202996 <devintr+0x66>
		timer_tick();
    802029ce:	00003097          	auipc	ra,0x3
    802029d2:	a4e080e7          	jalr	-1458(ra) # 8020541c <timer_tick>
		return 2;
    802029d6:	4509                	li	a0,2
    802029d8:	b741                	j	80202958 <devintr+0x28>
}
    802029da:	8082                	ret

00000000802029dc <usertrap>:
{
    802029dc:	1101                	addi	sp,sp,-32
    802029de:	ec06                	sd	ra,24(sp)
    802029e0:	e822                	sd	s0,16(sp)
    802029e2:	e426                	sd	s1,8(sp)
    802029e4:	e04a                	sd	s2,0(sp)
    802029e6:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802029e8:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    802029ec:	1007f793          	andi	a5,a5,256
    802029f0:	e3ad                	bnez	a5,80202a52 <usertrap+0x76>
  asm volatile("csrw stvec, %0" : : "r" (x));
    802029f2:	0000c797          	auipc	a5,0xc
    802029f6:	4067b783          	ld	a5,1030(a5) # 8020edf8 <_GLOBAL_OFFSET_TABLE_+0x18>
    802029fa:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    802029fe:	fffff097          	auipc	ra,0xfffff
    80202a02:	090080e7          	jalr	144(ra) # 80201a8e <myproc>
    80202a06:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202a08:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202a0a:	14102773          	csrr	a4,sepc
    80202a0e:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202a10:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202a14:	47a1                	li	a5,8
    80202a16:	04f71c63          	bne	a4,a5,80202a6e <usertrap+0x92>
    if(p->killed)
    80202a1a:	591c                	lw	a5,48(a0)
    80202a1c:	e3b9                	bnez	a5,80202a62 <usertrap+0x86>
    p->trapframe->epc += 4;
    80202a1e:	70b8                	ld	a4,96(s1)
    80202a20:	6f1c                	ld	a5,24(a4)
    80202a22:	0791                	addi	a5,a5,4
    80202a24:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a26:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202a2a:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a2e:	10079073          	csrw	sstatus,a5
    syscall();
    80202a32:	00000097          	auipc	ra,0x0
    80202a36:	5d4080e7          	jalr	1492(ra) # 80203006 <syscall>
  if(p->killed)
    80202a3a:	589c                	lw	a5,48(s1)
    80202a3c:	ebd1                	bnez	a5,80202ad0 <usertrap+0xf4>
  usertrapret();
    80202a3e:	00000097          	auipc	ra,0x0
    80202a42:	e54080e7          	jalr	-428(ra) # 80202892 <usertrapret>
}
    80202a46:	60e2                	ld	ra,24(sp)
    80202a48:	6442                	ld	s0,16(sp)
    80202a4a:	64a2                	ld	s1,8(sp)
    80202a4c:	6902                	ld	s2,0(sp)
    80202a4e:	6105                	addi	sp,sp,32
    80202a50:	8082                	ret
    panic("usertrap: not from user mode");
    80202a52:	00007517          	auipc	a0,0x7
    80202a56:	cce50513          	addi	a0,a0,-818 # 80209720 <etext+0x720>
    80202a5a:	ffffd097          	auipc	ra,0xffffd
    80202a5e:	6ea080e7          	jalr	1770(ra) # 80200144 <panic>
      exit(-1);
    80202a62:	557d                	li	a0,-1
    80202a64:	fffff097          	auipc	ra,0xfffff
    80202a68:	78e080e7          	jalr	1934(ra) # 802021f2 <exit>
    80202a6c:	bf4d                	j	80202a1e <usertrap+0x42>
  else if((which_dev = devintr()) != 0){
    80202a6e:	00000097          	auipc	ra,0x0
    80202a72:	ec2080e7          	jalr	-318(ra) # 80202930 <devintr>
    80202a76:	892a                	mv	s2,a0
    80202a78:	c501                	beqz	a0,80202a80 <usertrap+0xa4>
  if(p->killed)
    80202a7a:	589c                	lw	a5,48(s1)
    80202a7c:	c3b1                	beqz	a5,80202ac0 <usertrap+0xe4>
    80202a7e:	a825                	j	80202ab6 <usertrap+0xda>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202a80:	142025f3          	csrr	a1,scause
    printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202a84:	16048693          	addi	a3,s1,352
    80202a88:	5c90                	lw	a2,56(s1)
    80202a8a:	00007517          	auipc	a0,0x7
    80202a8e:	cb650513          	addi	a0,a0,-842 # 80209740 <etext+0x740>
    80202a92:	ffffd097          	auipc	ra,0xffffd
    80202a96:	6fc080e7          	jalr	1788(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202a9a:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202a9e:	14302673          	csrr	a2,stval
    printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202aa2:	00007517          	auipc	a0,0x7
    80202aa6:	cce50513          	addi	a0,a0,-818 # 80209770 <etext+0x770>
    80202aaa:	ffffd097          	auipc	ra,0xffffd
    80202aae:	6e4080e7          	jalr	1764(ra) # 8020018e <printf>
    p->killed = 1;
    80202ab2:	4785                	li	a5,1
    80202ab4:	d89c                	sw	a5,48(s1)
    exit(-1);
    80202ab6:	557d                	li	a0,-1
    80202ab8:	fffff097          	auipc	ra,0xfffff
    80202abc:	73a080e7          	jalr	1850(ra) # 802021f2 <exit>
  if(which_dev == 2)
    80202ac0:	4789                	li	a5,2
    80202ac2:	f6f91ee3          	bne	s2,a5,80202a3e <usertrap+0x62>
    yield();
    80202ac6:	00000097          	auipc	ra,0x0
    80202aca:	82c080e7          	jalr	-2004(ra) # 802022f2 <yield>
    80202ace:	bf85                	j	80202a3e <usertrap+0x62>
  int which_dev = 0;
    80202ad0:	4901                	li	s2,0
    80202ad2:	b7d5                	j	80202ab6 <usertrap+0xda>

0000000080202ad4 <kerneltrap>:
kerneltrap() {
    80202ad4:	7179                	addi	sp,sp,-48
    80202ad6:	f406                	sd	ra,40(sp)
    80202ad8:	f022                	sd	s0,32(sp)
    80202ada:	ec26                	sd	s1,24(sp)
    80202adc:	e84a                	sd	s2,16(sp)
    80202ade:	e44e                	sd	s3,8(sp)
    80202ae0:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202ae2:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ae6:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202aea:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202aee:	1004f793          	andi	a5,s1,256
    80202af2:	cb85                	beqz	a5,80202b22 <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202af4:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202af8:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202afa:	ef85                	bnez	a5,80202b32 <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202afc:	00000097          	auipc	ra,0x0
    80202b00:	e34080e7          	jalr	-460(ra) # 80202930 <devintr>
    80202b04:	cd1d                	beqz	a0,80202b42 <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202b06:	4789                	li	a5,2
    80202b08:	08f50b63          	beq	a0,a5,80202b9e <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202b0c:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b10:	10049073          	csrw	sstatus,s1
}
    80202b14:	70a2                	ld	ra,40(sp)
    80202b16:	7402                	ld	s0,32(sp)
    80202b18:	64e2                	ld	s1,24(sp)
    80202b1a:	6942                	ld	s2,16(sp)
    80202b1c:	69a2                	ld	s3,8(sp)
    80202b1e:	6145                	addi	sp,sp,48
    80202b20:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202b22:	00007517          	auipc	a0,0x7
    80202b26:	c6e50513          	addi	a0,a0,-914 # 80209790 <etext+0x790>
    80202b2a:	ffffd097          	auipc	ra,0xffffd
    80202b2e:	61a080e7          	jalr	1562(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202b32:	00007517          	auipc	a0,0x7
    80202b36:	c8650513          	addi	a0,a0,-890 # 802097b8 <etext+0x7b8>
    80202b3a:	ffffd097          	auipc	ra,0xffffd
    80202b3e:	60a080e7          	jalr	1546(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202b42:	85ce                	mv	a1,s3
    80202b44:	00007517          	auipc	a0,0x7
    80202b48:	c9450513          	addi	a0,a0,-876 # 802097d8 <etext+0x7d8>
    80202b4c:	ffffd097          	auipc	ra,0xffffd
    80202b50:	642080e7          	jalr	1602(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202b54:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202b58:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202b5c:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202b5e:	00007517          	auipc	a0,0x7
    80202b62:	c8a50513          	addi	a0,a0,-886 # 802097e8 <etext+0x7e8>
    80202b66:	ffffd097          	auipc	ra,0xffffd
    80202b6a:	628080e7          	jalr	1576(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202b6e:	fffff097          	auipc	ra,0xfffff
    80202b72:	f20080e7          	jalr	-224(ra) # 80201a8e <myproc>
    if (p != 0) {
    80202b76:	cd01                	beqz	a0,80202b8e <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202b78:	16050613          	addi	a2,a0,352
    80202b7c:	5d0c                	lw	a1,56(a0)
    80202b7e:	00007517          	auipc	a0,0x7
    80202b82:	c8a50513          	addi	a0,a0,-886 # 80209808 <etext+0x808>
    80202b86:	ffffd097          	auipc	ra,0xffffd
    80202b8a:	608080e7          	jalr	1544(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202b8e:	00007517          	auipc	a0,0x7
    80202b92:	c9250513          	addi	a0,a0,-878 # 80209820 <etext+0x820>
    80202b96:	ffffd097          	auipc	ra,0xffffd
    80202b9a:	5ae080e7          	jalr	1454(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202b9e:	fffff097          	auipc	ra,0xfffff
    80202ba2:	ef0080e7          	jalr	-272(ra) # 80201a8e <myproc>
    80202ba6:	d13d                	beqz	a0,80202b0c <kerneltrap+0x38>
    80202ba8:	fffff097          	auipc	ra,0xfffff
    80202bac:	ee6080e7          	jalr	-282(ra) # 80201a8e <myproc>
    80202bb0:	4d18                	lw	a4,24(a0)
    80202bb2:	478d                	li	a5,3
    80202bb4:	f4f71ce3          	bne	a4,a5,80202b0c <kerneltrap+0x38>
    yield();
    80202bb8:	fffff097          	auipc	ra,0xfffff
    80202bbc:	73a080e7          	jalr	1850(ra) # 802022f2 <yield>
    80202bc0:	b7b1                	j	80202b0c <kerneltrap+0x38>

0000000080202bc2 <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202bc2:	1101                	addi	sp,sp,-32
    80202bc4:	ec06                	sd	ra,24(sp)
    80202bc6:	e822                	sd	s0,16(sp)
    80202bc8:	e426                	sd	s1,8(sp)
    80202bca:	1000                	addi	s0,sp,32
    80202bcc:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202bce:	792c                	ld	a1,112(a0)
    80202bd0:	00007517          	auipc	a0,0x7
    80202bd4:	c6050513          	addi	a0,a0,-928 # 80209830 <etext+0x830>
    80202bd8:	ffffd097          	auipc	ra,0xffffd
    80202bdc:	5b6080e7          	jalr	1462(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202be0:	7cac                	ld	a1,120(s1)
    80202be2:	00007517          	auipc	a0,0x7
    80202be6:	c5650513          	addi	a0,a0,-938 # 80209838 <etext+0x838>
    80202bea:	ffffd097          	auipc	ra,0xffffd
    80202bee:	5a4080e7          	jalr	1444(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202bf2:	60cc                	ld	a1,128(s1)
    80202bf4:	00007517          	auipc	a0,0x7
    80202bf8:	c4c50513          	addi	a0,a0,-948 # 80209840 <etext+0x840>
    80202bfc:	ffffd097          	auipc	ra,0xffffd
    80202c00:	592080e7          	jalr	1426(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202c04:	64cc                	ld	a1,136(s1)
    80202c06:	00007517          	auipc	a0,0x7
    80202c0a:	c4250513          	addi	a0,a0,-958 # 80209848 <etext+0x848>
    80202c0e:	ffffd097          	auipc	ra,0xffffd
    80202c12:	580080e7          	jalr	1408(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202c16:	68cc                	ld	a1,144(s1)
    80202c18:	00007517          	auipc	a0,0x7
    80202c1c:	c3850513          	addi	a0,a0,-968 # 80209850 <etext+0x850>
    80202c20:	ffffd097          	auipc	ra,0xffffd
    80202c24:	56e080e7          	jalr	1390(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202c28:	6ccc                	ld	a1,152(s1)
    80202c2a:	00007517          	auipc	a0,0x7
    80202c2e:	c2e50513          	addi	a0,a0,-978 # 80209858 <etext+0x858>
    80202c32:	ffffd097          	auipc	ra,0xffffd
    80202c36:	55c080e7          	jalr	1372(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202c3a:	70cc                	ld	a1,160(s1)
    80202c3c:	00007517          	auipc	a0,0x7
    80202c40:	c2450513          	addi	a0,a0,-988 # 80209860 <etext+0x860>
    80202c44:	ffffd097          	auipc	ra,0xffffd
    80202c48:	54a080e7          	jalr	1354(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80202c4c:	74cc                	ld	a1,168(s1)
    80202c4e:	00007517          	auipc	a0,0x7
    80202c52:	c1a50513          	addi	a0,a0,-998 # 80209868 <etext+0x868>
    80202c56:	ffffd097          	auipc	ra,0xffffd
    80202c5a:	538080e7          	jalr	1336(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80202c5e:	64ac                	ld	a1,72(s1)
    80202c60:	00007517          	auipc	a0,0x7
    80202c64:	c1050513          	addi	a0,a0,-1008 # 80209870 <etext+0x870>
    80202c68:	ffffd097          	auipc	ra,0xffffd
    80202c6c:	526080e7          	jalr	1318(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    80202c70:	68ac                	ld	a1,80(s1)
    80202c72:	00007517          	auipc	a0,0x7
    80202c76:	c0650513          	addi	a0,a0,-1018 # 80209878 <etext+0x878>
    80202c7a:	ffffd097          	auipc	ra,0xffffd
    80202c7e:	514080e7          	jalr	1300(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    80202c82:	6cac                	ld	a1,88(s1)
    80202c84:	00007517          	auipc	a0,0x7
    80202c88:	bfc50513          	addi	a0,a0,-1028 # 80209880 <etext+0x880>
    80202c8c:	ffffd097          	auipc	ra,0xffffd
    80202c90:	502080e7          	jalr	1282(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    80202c94:	1004b583          	ld	a1,256(s1)
    80202c98:	00007517          	auipc	a0,0x7
    80202c9c:	bf050513          	addi	a0,a0,-1040 # 80209888 <etext+0x888>
    80202ca0:	ffffd097          	auipc	ra,0xffffd
    80202ca4:	4ee080e7          	jalr	1262(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80202ca8:	1084b583          	ld	a1,264(s1)
    80202cac:	00007517          	auipc	a0,0x7
    80202cb0:	be450513          	addi	a0,a0,-1052 # 80209890 <etext+0x890>
    80202cb4:	ffffd097          	auipc	ra,0xffffd
    80202cb8:	4da080e7          	jalr	1242(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80202cbc:	1104b583          	ld	a1,272(s1)
    80202cc0:	00007517          	auipc	a0,0x7
    80202cc4:	bd850513          	addi	a0,a0,-1064 # 80209898 <etext+0x898>
    80202cc8:	ffffd097          	auipc	ra,0xffffd
    80202ccc:	4c6080e7          	jalr	1222(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    80202cd0:	1184b583          	ld	a1,280(s1)
    80202cd4:	00007517          	auipc	a0,0x7
    80202cd8:	bcc50513          	addi	a0,a0,-1076 # 802098a0 <etext+0x8a0>
    80202cdc:	ffffd097          	auipc	ra,0xffffd
    80202ce0:	4b2080e7          	jalr	1202(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80202ce4:	70ac                	ld	a1,96(s1)
    80202ce6:	00007517          	auipc	a0,0x7
    80202cea:	bc250513          	addi	a0,a0,-1086 # 802098a8 <etext+0x8a8>
    80202cee:	ffffd097          	auipc	ra,0xffffd
    80202cf2:	4a0080e7          	jalr	1184(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    80202cf6:	74ac                	ld	a1,104(s1)
    80202cf8:	00007517          	auipc	a0,0x7
    80202cfc:	bb850513          	addi	a0,a0,-1096 # 802098b0 <etext+0x8b0>
    80202d00:	ffffd097          	auipc	ra,0xffffd
    80202d04:	48e080e7          	jalr	1166(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    80202d08:	78cc                	ld	a1,176(s1)
    80202d0a:	00007517          	auipc	a0,0x7
    80202d0e:	bae50513          	addi	a0,a0,-1106 # 802098b8 <etext+0x8b8>
    80202d12:	ffffd097          	auipc	ra,0xffffd
    80202d16:	47c080e7          	jalr	1148(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80202d1a:	7ccc                	ld	a1,184(s1)
    80202d1c:	00007517          	auipc	a0,0x7
    80202d20:	ba450513          	addi	a0,a0,-1116 # 802098c0 <etext+0x8c0>
    80202d24:	ffffd097          	auipc	ra,0xffffd
    80202d28:	46a080e7          	jalr	1130(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80202d2c:	60ec                	ld	a1,192(s1)
    80202d2e:	00007517          	auipc	a0,0x7
    80202d32:	b9a50513          	addi	a0,a0,-1126 # 802098c8 <etext+0x8c8>
    80202d36:	ffffd097          	auipc	ra,0xffffd
    80202d3a:	458080e7          	jalr	1112(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80202d3e:	64ec                	ld	a1,200(s1)
    80202d40:	00007517          	auipc	a0,0x7
    80202d44:	b9050513          	addi	a0,a0,-1136 # 802098d0 <etext+0x8d0>
    80202d48:	ffffd097          	auipc	ra,0xffffd
    80202d4c:	446080e7          	jalr	1094(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    80202d50:	68ec                	ld	a1,208(s1)
    80202d52:	00007517          	auipc	a0,0x7
    80202d56:	b8650513          	addi	a0,a0,-1146 # 802098d8 <etext+0x8d8>
    80202d5a:	ffffd097          	auipc	ra,0xffffd
    80202d5e:	434080e7          	jalr	1076(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    80202d62:	6cec                	ld	a1,216(s1)
    80202d64:	00007517          	auipc	a0,0x7
    80202d68:	b7c50513          	addi	a0,a0,-1156 # 802098e0 <etext+0x8e0>
    80202d6c:	ffffd097          	auipc	ra,0xffffd
    80202d70:	422080e7          	jalr	1058(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    80202d74:	70ec                	ld	a1,224(s1)
    80202d76:	00007517          	auipc	a0,0x7
    80202d7a:	b7250513          	addi	a0,a0,-1166 # 802098e8 <etext+0x8e8>
    80202d7e:	ffffd097          	auipc	ra,0xffffd
    80202d82:	410080e7          	jalr	1040(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80202d86:	74ec                	ld	a1,232(s1)
    80202d88:	00007517          	auipc	a0,0x7
    80202d8c:	b6850513          	addi	a0,a0,-1176 # 802098f0 <etext+0x8f0>
    80202d90:	ffffd097          	auipc	ra,0xffffd
    80202d94:	3fe080e7          	jalr	1022(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80202d98:	78ec                	ld	a1,240(s1)
    80202d9a:	00007517          	auipc	a0,0x7
    80202d9e:	b5e50513          	addi	a0,a0,-1186 # 802098f8 <etext+0x8f8>
    80202da2:	ffffd097          	auipc	ra,0xffffd
    80202da6:	3ec080e7          	jalr	1004(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80202daa:	7cec                	ld	a1,248(s1)
    80202dac:	00007517          	auipc	a0,0x7
    80202db0:	b5c50513          	addi	a0,a0,-1188 # 80209908 <etext+0x908>
    80202db4:	ffffd097          	auipc	ra,0xffffd
    80202db8:	3da080e7          	jalr	986(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80202dbc:	748c                	ld	a1,40(s1)
    80202dbe:	00007517          	auipc	a0,0x7
    80202dc2:	84a50513          	addi	a0,a0,-1974 # 80209608 <etext+0x608>
    80202dc6:	ffffd097          	auipc	ra,0xffffd
    80202dca:	3c8080e7          	jalr	968(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80202dce:	788c                	ld	a1,48(s1)
    80202dd0:	00007517          	auipc	a0,0x7
    80202dd4:	b4850513          	addi	a0,a0,-1208 # 80209918 <etext+0x918>
    80202dd8:	ffffd097          	auipc	ra,0xffffd
    80202ddc:	3b6080e7          	jalr	950(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    80202de0:	7c8c                	ld	a1,56(s1)
    80202de2:	00007517          	auipc	a0,0x7
    80202de6:	b3e50513          	addi	a0,a0,-1218 # 80209920 <etext+0x920>
    80202dea:	ffffd097          	auipc	ra,0xffffd
    80202dee:	3a4080e7          	jalr	932(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    80202df2:	60ac                	ld	a1,64(s1)
    80202df4:	00007517          	auipc	a0,0x7
    80202df8:	b3450513          	addi	a0,a0,-1228 # 80209928 <etext+0x928>
    80202dfc:	ffffd097          	auipc	ra,0xffffd
    80202e00:	392080e7          	jalr	914(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80202e04:	6c8c                	ld	a1,24(s1)
    80202e06:	00007517          	auipc	a0,0x7
    80202e0a:	b2a50513          	addi	a0,a0,-1238 # 80209930 <etext+0x930>
    80202e0e:	ffffd097          	auipc	ra,0xffffd
    80202e12:	380080e7          	jalr	896(ra) # 8020018e <printf>
}
    80202e16:	60e2                	ld	ra,24(sp)
    80202e18:	6442                	ld	s0,16(sp)
    80202e1a:	64a2                	ld	s1,8(sp)
    80202e1c:	6105                	addi	sp,sp,32
    80202e1e:	8082                	ret

0000000080202e20 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80202e20:	1101                	addi	sp,sp,-32
    80202e22:	ec06                	sd	ra,24(sp)
    80202e24:	e822                	sd	s0,16(sp)
    80202e26:	e426                	sd	s1,8(sp)
    80202e28:	1000                	addi	s0,sp,32
    80202e2a:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202e2c:	fffff097          	auipc	ra,0xfffff
    80202e30:	c62080e7          	jalr	-926(ra) # 80201a8e <myproc>
  switch (n) {
    80202e34:	4795                	li	a5,5
    80202e36:	0497e163          	bltu	a5,s1,80202e78 <argraw+0x58>
    80202e3a:	048a                	slli	s1,s1,0x2
    80202e3c:	00007717          	auipc	a4,0x7
    80202e40:	f6070713          	addi	a4,a4,-160 # 80209d9c <digits+0x14>
    80202e44:	94ba                	add	s1,s1,a4
    80202e46:	409c                	lw	a5,0(s1)
    80202e48:	97ba                	add	a5,a5,a4
    80202e4a:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80202e4c:	713c                	ld	a5,96(a0)
    80202e4e:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80202e50:	60e2                	ld	ra,24(sp)
    80202e52:	6442                	ld	s0,16(sp)
    80202e54:	64a2                	ld	s1,8(sp)
    80202e56:	6105                	addi	sp,sp,32
    80202e58:	8082                	ret
    return p->trapframe->a1;
    80202e5a:	713c                	ld	a5,96(a0)
    80202e5c:	7fa8                	ld	a0,120(a5)
    80202e5e:	bfcd                	j	80202e50 <argraw+0x30>
    return p->trapframe->a2;
    80202e60:	713c                	ld	a5,96(a0)
    80202e62:	63c8                	ld	a0,128(a5)
    80202e64:	b7f5                	j	80202e50 <argraw+0x30>
    return p->trapframe->a3;
    80202e66:	713c                	ld	a5,96(a0)
    80202e68:	67c8                	ld	a0,136(a5)
    80202e6a:	b7dd                	j	80202e50 <argraw+0x30>
    return p->trapframe->a4;
    80202e6c:	713c                	ld	a5,96(a0)
    80202e6e:	6bc8                	ld	a0,144(a5)
    80202e70:	b7c5                	j	80202e50 <argraw+0x30>
    return p->trapframe->a5;
    80202e72:	713c                	ld	a5,96(a0)
    80202e74:	6fc8                	ld	a0,152(a5)
    80202e76:	bfe9                	j	80202e50 <argraw+0x30>
  panic("argraw");
    80202e78:	00007517          	auipc	a0,0x7
    80202e7c:	ac850513          	addi	a0,a0,-1336 # 80209940 <etext+0x940>
    80202e80:	ffffd097          	auipc	ra,0xffffd
    80202e84:	2c4080e7          	jalr	708(ra) # 80200144 <panic>

0000000080202e88 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80202e88:	7179                	addi	sp,sp,-48
    80202e8a:	f406                	sd	ra,40(sp)
    80202e8c:	f022                	sd	s0,32(sp)
    80202e8e:	ec26                	sd	s1,24(sp)
    80202e90:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    80202e92:	4501                	li	a0,0
    80202e94:	00000097          	auipc	ra,0x0
    80202e98:	f8c080e7          	jalr	-116(ra) # 80202e20 <argraw>
    80202e9c:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80202e9e:	ffffd097          	auipc	ra,0xffffd
    80202ea2:	74a080e7          	jalr	1866(ra) # 802005e8 <freemem_amount>
    80202ea6:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80202eaa:	fffff097          	auipc	ra,0xfffff
    80202eae:	7f8080e7          	jalr	2040(ra) # 802026a2 <procnum>
    80202eb2:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80202eb6:	4641                	li	a2,16
    80202eb8:	fd040593          	addi	a1,s0,-48
    80202ebc:	8526                	mv	a0,s1
    80202ebe:	ffffe097          	auipc	ra,0xffffe
    80202ec2:	4fa080e7          	jalr	1274(ra) # 802013b8 <copyout2>
    return -1;
  }

  return 0;
    80202ec6:	957d                	srai	a0,a0,0x3f
    80202ec8:	70a2                	ld	ra,40(sp)
    80202eca:	7402                	ld	s0,32(sp)
    80202ecc:	64e2                	ld	s1,24(sp)
    80202ece:	6145                	addi	sp,sp,48
    80202ed0:	8082                	ret

0000000080202ed2 <fetchaddr>:
{
    80202ed2:	1101                	addi	sp,sp,-32
    80202ed4:	ec06                	sd	ra,24(sp)
    80202ed6:	e822                	sd	s0,16(sp)
    80202ed8:	e426                	sd	s1,8(sp)
    80202eda:	e04a                	sd	s2,0(sp)
    80202edc:	1000                	addi	s0,sp,32
    80202ede:	84aa                	mv	s1,a0
    80202ee0:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202ee2:	fffff097          	auipc	ra,0xfffff
    80202ee6:	bac080e7          	jalr	-1108(ra) # 80201a8e <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80202eea:	653c                	ld	a5,72(a0)
    80202eec:	02f4f763          	bgeu	s1,a5,80202f1a <fetchaddr+0x48>
    80202ef0:	00848713          	addi	a4,s1,8
    80202ef4:	02e7e563          	bltu	a5,a4,80202f1e <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80202ef8:	4621                	li	a2,8
    80202efa:	85a6                	mv	a1,s1
    80202efc:	854a                	mv	a0,s2
    80202efe:	ffffe097          	auipc	ra,0xffffe
    80202f02:	59a080e7          	jalr	1434(ra) # 80201498 <copyin2>
    80202f06:	00a03533          	snez	a0,a0
    80202f0a:	40a00533          	neg	a0,a0
}
    80202f0e:	60e2                	ld	ra,24(sp)
    80202f10:	6442                	ld	s0,16(sp)
    80202f12:	64a2                	ld	s1,8(sp)
    80202f14:	6902                	ld	s2,0(sp)
    80202f16:	6105                	addi	sp,sp,32
    80202f18:	8082                	ret
    return -1;
    80202f1a:	557d                	li	a0,-1
    80202f1c:	bfcd                	j	80202f0e <fetchaddr+0x3c>
    80202f1e:	557d                	li	a0,-1
    80202f20:	b7fd                	j	80202f0e <fetchaddr+0x3c>

0000000080202f22 <fetchstr>:
{
    80202f22:	1101                	addi	sp,sp,-32
    80202f24:	ec06                	sd	ra,24(sp)
    80202f26:	e822                	sd	s0,16(sp)
    80202f28:	e426                	sd	s1,8(sp)
    80202f2a:	1000                	addi	s0,sp,32
    80202f2c:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80202f2e:	85aa                	mv	a1,a0
    80202f30:	8526                	mv	a0,s1
    80202f32:	ffffe097          	auipc	ra,0xffffe
    80202f36:	674080e7          	jalr	1652(ra) # 802015a6 <copyinstr2>
  if(err < 0)
    80202f3a:	00054763          	bltz	a0,80202f48 <fetchstr+0x26>
  return strlen(buf);
    80202f3e:	8526                	mv	a0,s1
    80202f40:	ffffe097          	auipc	ra,0xffffe
    80202f44:	9c6080e7          	jalr	-1594(ra) # 80200906 <strlen>
}
    80202f48:	60e2                	ld	ra,24(sp)
    80202f4a:	6442                	ld	s0,16(sp)
    80202f4c:	64a2                	ld	s1,8(sp)
    80202f4e:	6105                	addi	sp,sp,32
    80202f50:	8082                	ret

0000000080202f52 <argint>:
{
    80202f52:	1101                	addi	sp,sp,-32
    80202f54:	ec06                	sd	ra,24(sp)
    80202f56:	e822                	sd	s0,16(sp)
    80202f58:	e426                	sd	s1,8(sp)
    80202f5a:	1000                	addi	s0,sp,32
    80202f5c:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202f5e:	00000097          	auipc	ra,0x0
    80202f62:	ec2080e7          	jalr	-318(ra) # 80202e20 <argraw>
    80202f66:	c088                	sw	a0,0(s1)
}
    80202f68:	4501                	li	a0,0
    80202f6a:	60e2                	ld	ra,24(sp)
    80202f6c:	6442                	ld	s0,16(sp)
    80202f6e:	64a2                	ld	s1,8(sp)
    80202f70:	6105                	addi	sp,sp,32
    80202f72:	8082                	ret

0000000080202f74 <sys_test_proc>:
sys_test_proc(void) {
    80202f74:	1101                	addi	sp,sp,-32
    80202f76:	ec06                	sd	ra,24(sp)
    80202f78:	e822                	sd	s0,16(sp)
    80202f7a:	1000                	addi	s0,sp,32
    argint(0, &n);
    80202f7c:	fec40593          	addi	a1,s0,-20
    80202f80:	4501                	li	a0,0
    80202f82:	00000097          	auipc	ra,0x0
    80202f86:	fd0080e7          	jalr	-48(ra) # 80202f52 <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80202f8a:	fffff097          	auipc	ra,0xfffff
    80202f8e:	b04080e7          	jalr	-1276(ra) # 80201a8e <myproc>
    80202f92:	8612                	mv	a2,tp
    80202f94:	fec42683          	lw	a3,-20(s0)
    80202f98:	5d0c                	lw	a1,56(a0)
    80202f9a:	00007517          	auipc	a0,0x7
    80202f9e:	9ae50513          	addi	a0,a0,-1618 # 80209948 <etext+0x948>
    80202fa2:	ffffd097          	auipc	ra,0xffffd
    80202fa6:	1ec080e7          	jalr	492(ra) # 8020018e <printf>
}
    80202faa:	4501                	li	a0,0
    80202fac:	60e2                	ld	ra,24(sp)
    80202fae:	6442                	ld	s0,16(sp)
    80202fb0:	6105                	addi	sp,sp,32
    80202fb2:	8082                	ret

0000000080202fb4 <argaddr>:
{
    80202fb4:	1101                	addi	sp,sp,-32
    80202fb6:	ec06                	sd	ra,24(sp)
    80202fb8:	e822                	sd	s0,16(sp)
    80202fba:	e426                	sd	s1,8(sp)
    80202fbc:	1000                	addi	s0,sp,32
    80202fbe:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202fc0:	00000097          	auipc	ra,0x0
    80202fc4:	e60080e7          	jalr	-416(ra) # 80202e20 <argraw>
    80202fc8:	e088                	sd	a0,0(s1)
}
    80202fca:	4501                	li	a0,0
    80202fcc:	60e2                	ld	ra,24(sp)
    80202fce:	6442                	ld	s0,16(sp)
    80202fd0:	64a2                	ld	s1,8(sp)
    80202fd2:	6105                	addi	sp,sp,32
    80202fd4:	8082                	ret

0000000080202fd6 <argstr>:
{
    80202fd6:	1101                	addi	sp,sp,-32
    80202fd8:	ec06                	sd	ra,24(sp)
    80202fda:	e822                	sd	s0,16(sp)
    80202fdc:	e426                	sd	s1,8(sp)
    80202fde:	e04a                	sd	s2,0(sp)
    80202fe0:	1000                	addi	s0,sp,32
    80202fe2:	84ae                	mv	s1,a1
    80202fe4:	8932                	mv	s2,a2
  *ip = argraw(n);
    80202fe6:	00000097          	auipc	ra,0x0
    80202fea:	e3a080e7          	jalr	-454(ra) # 80202e20 <argraw>
  return fetchstr(addr, buf, max);
    80202fee:	864a                	mv	a2,s2
    80202ff0:	85a6                	mv	a1,s1
    80202ff2:	00000097          	auipc	ra,0x0
    80202ff6:	f30080e7          	jalr	-208(ra) # 80202f22 <fetchstr>
}
    80202ffa:	60e2                	ld	ra,24(sp)
    80202ffc:	6442                	ld	s0,16(sp)
    80202ffe:	64a2                	ld	s1,8(sp)
    80203000:	6902                	ld	s2,0(sp)
    80203002:	6105                	addi	sp,sp,32
    80203004:	8082                	ret

0000000080203006 <syscall>:
{
    80203006:	7179                	addi	sp,sp,-48
    80203008:	f406                	sd	ra,40(sp)
    8020300a:	f022                	sd	s0,32(sp)
    8020300c:	ec26                	sd	s1,24(sp)
    8020300e:	e84a                	sd	s2,16(sp)
    80203010:	e44e                	sd	s3,8(sp)
    80203012:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80203014:	fffff097          	auipc	ra,0xfffff
    80203018:	a7a080e7          	jalr	-1414(ra) # 80201a8e <myproc>
    8020301c:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    8020301e:	06053903          	ld	s2,96(a0)
    80203022:	0a893783          	ld	a5,168(s2)
    80203026:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    8020302a:	37fd                	addiw	a5,a5,-1
    8020302c:	10300713          	li	a4,259
    80203030:	04f76763          	bltu	a4,a5,8020307e <syscall+0x78>
    80203034:	00399713          	slli	a4,s3,0x3
    80203038:	0000b797          	auipc	a5,0xb
    8020303c:	ed078793          	addi	a5,a5,-304 # 8020df08 <syscalls>
    80203040:	97ba                	add	a5,a5,a4
    80203042:	639c                	ld	a5,0(a5)
    80203044:	cf8d                	beqz	a5,8020307e <syscall+0x78>
    p->trapframe->a0 = syscalls[num]();
    80203046:	9782                	jalr	a5
    80203048:	06a93823          	sd	a0,112(s2)
    if ((p->tmask & (1 << num)) != 0) {
    8020304c:	1704a783          	lw	a5,368(s1)
    80203050:	4137d7bb          	sraw	a5,a5,s3
    80203054:	8b85                	andi	a5,a5,1
    80203056:	c3b9                	beqz	a5,8020309c <syscall+0x96>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80203058:	70b8                	ld	a4,96(s1)
    8020305a:	098e                	slli	s3,s3,0x3
    8020305c:	0000b797          	auipc	a5,0xb
    80203060:	6d478793          	addi	a5,a5,1748 # 8020e730 <sysnames>
    80203064:	97ce                	add	a5,a5,s3
    80203066:	7b34                	ld	a3,112(a4)
    80203068:	6390                	ld	a2,0(a5)
    8020306a:	5c8c                	lw	a1,56(s1)
    8020306c:	00007517          	auipc	a0,0x7
    80203070:	90c50513          	addi	a0,a0,-1780 # 80209978 <etext+0x978>
    80203074:	ffffd097          	auipc	ra,0xffffd
    80203078:	11a080e7          	jalr	282(ra) # 8020018e <printf>
    8020307c:	a005                	j	8020309c <syscall+0x96>
    printf("pid %d %s: unknown sys call %d\n",
    8020307e:	86ce                	mv	a3,s3
    80203080:	16048613          	addi	a2,s1,352
    80203084:	5c8c                	lw	a1,56(s1)
    80203086:	00007517          	auipc	a0,0x7
    8020308a:	90a50513          	addi	a0,a0,-1782 # 80209990 <etext+0x990>
    8020308e:	ffffd097          	auipc	ra,0xffffd
    80203092:	100080e7          	jalr	256(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80203096:	70bc                	ld	a5,96(s1)
    80203098:	577d                	li	a4,-1
    8020309a:	fbb8                	sd	a4,112(a5)
}
    8020309c:	70a2                	ld	ra,40(sp)
    8020309e:	7402                	ld	s0,32(sp)
    802030a0:	64e2                	ld	s1,24(sp)
    802030a2:	6942                	ld	s2,16(sp)
    802030a4:	69a2                	ld	s3,8(sp)
    802030a6:	6145                	addi	sp,sp,48
    802030a8:	8082                	ret

00000000802030aa <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    802030aa:	da010113          	addi	sp,sp,-608
    802030ae:	24113c23          	sd	ra,600(sp)
    802030b2:	24813823          	sd	s0,592(sp)
    802030b6:	25213023          	sd	s2,576(sp)
    802030ba:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802030bc:	10400613          	li	a2,260
    802030c0:	eb840593          	addi	a1,s0,-328
    802030c4:	4501                	li	a0,0
    802030c6:	00000097          	auipc	ra,0x0
    802030ca:	f10080e7          	jalr	-240(ra) # 80202fd6 <argstr>
    return -1;
    802030ce:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802030d0:	12054e63          	bltz	a0,8020320c <sys_exec+0x162>
    802030d4:	db040593          	addi	a1,s0,-592
    802030d8:	4505                	li	a0,1
    802030da:	00000097          	auipc	ra,0x0
    802030de:	eda080e7          	jalr	-294(ra) # 80202fb4 <argaddr>
    802030e2:	12054563          	bltz	a0,8020320c <sys_exec+0x162>
    802030e6:	24913423          	sd	s1,584(sp)
    802030ea:	23313c23          	sd	s3,568(sp)
    802030ee:	23413823          	sd	s4,560(sp)
    802030f2:	23513423          	sd	s5,552(sp)
    802030f6:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    802030fa:	db840a13          	addi	s4,s0,-584
    802030fe:	10000613          	li	a2,256
    80203102:	4581                	li	a1,0
    80203104:	8552                	mv	a0,s4
    80203106:	ffffd097          	auipc	ra,0xffffd
    8020310a:	684080e7          	jalr	1668(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    8020310e:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80203110:	89d2                	mv	s3,s4
    80203112:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203114:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80203118:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8020311c:	00391513          	slli	a0,s2,0x3
    80203120:	85d6                	mv	a1,s5
    80203122:	db043783          	ld	a5,-592(s0)
    80203126:	953e                	add	a0,a0,a5
    80203128:	00000097          	auipc	ra,0x0
    8020312c:	daa080e7          	jalr	-598(ra) # 80202ed2 <fetchaddr>
    80203130:	02054a63          	bltz	a0,80203164 <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80203134:	da843783          	ld	a5,-600(s0)
    80203138:	cfa9                	beqz	a5,80203192 <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    8020313a:	ffffd097          	auipc	ra,0xffffd
    8020313e:	448080e7          	jalr	1096(ra) # 80200582 <kalloc>
    80203142:	85aa                	mv	a1,a0
    80203144:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203148:	cd11                	beqz	a0,80203164 <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    8020314a:	6605                	lui	a2,0x1
    8020314c:	da843503          	ld	a0,-600(s0)
    80203150:	00000097          	auipc	ra,0x0
    80203154:	dd2080e7          	jalr	-558(ra) # 80202f22 <fetchstr>
    80203158:	00054663          	bltz	a0,80203164 <sys_exec+0xba>
    if(i >= NELEM(argv)){
    8020315c:	0905                	addi	s2,s2,1
    8020315e:	09a1                	addi	s3,s3,8
    80203160:	fb691ee3          	bne	s2,s6,8020311c <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203164:	100a0a13          	addi	s4,s4,256
    80203168:	6088                	ld	a0,0(s1)
    8020316a:	c551                	beqz	a0,802031f6 <sys_exec+0x14c>
    kfree(argv[i]);
    8020316c:	ffffd097          	auipc	ra,0xffffd
    80203170:	2fc080e7          	jalr	764(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203174:	04a1                	addi	s1,s1,8
    80203176:	ff4499e3          	bne	s1,s4,80203168 <sys_exec+0xbe>
  return -1;
    8020317a:	597d                	li	s2,-1
    8020317c:	24813483          	ld	s1,584(sp)
    80203180:	23813983          	ld	s3,568(sp)
    80203184:	23013a03          	ld	s4,560(sp)
    80203188:	22813a83          	ld	s5,552(sp)
    8020318c:	22013b03          	ld	s6,544(sp)
    80203190:	a8b5                	j	8020320c <sys_exec+0x162>
      argv[i] = 0;
    80203192:	0009079b          	sext.w	a5,s2
    80203196:	078e                	slli	a5,a5,0x3
    80203198:	fc078793          	addi	a5,a5,-64
    8020319c:	97a2                	add	a5,a5,s0
    8020319e:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    802031a2:	db840593          	addi	a1,s0,-584
    802031a6:	eb840513          	addi	a0,s0,-328
    802031aa:	00001097          	auipc	ra,0x1
    802031ae:	0b2080e7          	jalr	178(ra) # 8020425c <exec>
    802031b2:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802031b4:	100a0a13          	addi	s4,s4,256
    802031b8:	6088                	ld	a0,0(s1)
    802031ba:	c11d                	beqz	a0,802031e0 <sys_exec+0x136>
    kfree(argv[i]);
    802031bc:	ffffd097          	auipc	ra,0xffffd
    802031c0:	2ac080e7          	jalr	684(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802031c4:	04a1                	addi	s1,s1,8
    802031c6:	ff4499e3          	bne	s1,s4,802031b8 <sys_exec+0x10e>
    802031ca:	24813483          	ld	s1,584(sp)
    802031ce:	23813983          	ld	s3,568(sp)
    802031d2:	23013a03          	ld	s4,560(sp)
    802031d6:	22813a83          	ld	s5,552(sp)
    802031da:	22013b03          	ld	s6,544(sp)
    802031de:	a03d                	j	8020320c <sys_exec+0x162>
  return ret;
    802031e0:	24813483          	ld	s1,584(sp)
    802031e4:	23813983          	ld	s3,568(sp)
    802031e8:	23013a03          	ld	s4,560(sp)
    802031ec:	22813a83          	ld	s5,552(sp)
    802031f0:	22013b03          	ld	s6,544(sp)
    802031f4:	a821                	j	8020320c <sys_exec+0x162>
  return -1;
    802031f6:	597d                	li	s2,-1
    802031f8:	24813483          	ld	s1,584(sp)
    802031fc:	23813983          	ld	s3,568(sp)
    80203200:	23013a03          	ld	s4,560(sp)
    80203204:	22813a83          	ld	s5,552(sp)
    80203208:	22013b03          	ld	s6,544(sp)
}
    8020320c:	854a                	mv	a0,s2
    8020320e:	25813083          	ld	ra,600(sp)
    80203212:	25013403          	ld	s0,592(sp)
    80203216:	24013903          	ld	s2,576(sp)
    8020321a:	26010113          	addi	sp,sp,608
    8020321e:	8082                	ret

0000000080203220 <sys_exit>:

uint64
sys_exit(void)
{
    80203220:	1101                	addi	sp,sp,-32
    80203222:	ec06                	sd	ra,24(sp)
    80203224:	e822                	sd	s0,16(sp)
    80203226:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    80203228:	fec40593          	addi	a1,s0,-20
    8020322c:	4501                	li	a0,0
    8020322e:	00000097          	auipc	ra,0x0
    80203232:	d24080e7          	jalr	-732(ra) # 80202f52 <argint>
    return -1;
    80203236:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203238:	00054963          	bltz	a0,8020324a <sys_exit+0x2a>
  exit(n);
    8020323c:	fec42503          	lw	a0,-20(s0)
    80203240:	fffff097          	auipc	ra,0xfffff
    80203244:	fb2080e7          	jalr	-78(ra) # 802021f2 <exit>
  return 0;  // not reached
    80203248:	4781                	li	a5,0
}
    8020324a:	853e                	mv	a0,a5
    8020324c:	60e2                	ld	ra,24(sp)
    8020324e:	6442                	ld	s0,16(sp)
    80203250:	6105                	addi	sp,sp,32
    80203252:	8082                	ret

0000000080203254 <sys_getpid>:

uint64
sys_getpid(void)
{
    80203254:	1141                	addi	sp,sp,-16
    80203256:	e406                	sd	ra,8(sp)
    80203258:	e022                	sd	s0,0(sp)
    8020325a:	0800                	addi	s0,sp,16
  return myproc()->pid;
    8020325c:	fffff097          	auipc	ra,0xfffff
    80203260:	832080e7          	jalr	-1998(ra) # 80201a8e <myproc>
}
    80203264:	5d08                	lw	a0,56(a0)
    80203266:	60a2                	ld	ra,8(sp)
    80203268:	6402                	ld	s0,0(sp)
    8020326a:	0141                	addi	sp,sp,16
    8020326c:	8082                	ret

000000008020326e <sys_fork>:

uint64
sys_fork(void)
{
    8020326e:	1141                	addi	sp,sp,-16
    80203270:	e406                	sd	ra,8(sp)
    80203272:	e022                	sd	s0,0(sp)
    80203274:	0800                	addi	s0,sp,16
  return clone(17, 0);
    80203276:	4581                	li	a1,0
    80203278:	4545                	li	a0,17
    8020327a:	fffff097          	auipc	ra,0xfffff
    8020327e:	c1c080e7          	jalr	-996(ra) # 80201e96 <clone>
}
    80203282:	60a2                	ld	ra,8(sp)
    80203284:	6402                	ld	s0,0(sp)
    80203286:	0141                	addi	sp,sp,16
    80203288:	8082                	ret

000000008020328a <sys_wait4>:

uint64
sys_wait4(void)
{
    8020328a:	1101                	addi	sp,sp,-32
    8020328c:	ec06                	sd	ra,24(sp)
    8020328e:	e822                	sd	s0,16(sp)
    80203290:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203292:	fec40593          	addi	a1,s0,-20
    80203296:	4501                	li	a0,0
    80203298:	00000097          	auipc	ra,0x0
    8020329c:	cba080e7          	jalr	-838(ra) # 80202f52 <argint>
    return -1;
    802032a0:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032a2:	04054163          	bltz	a0,802032e4 <sys_wait4+0x5a>
    802032a6:	fe040593          	addi	a1,s0,-32
    802032aa:	4505                	li	a0,1
    802032ac:	00000097          	auipc	ra,0x0
    802032b0:	d08080e7          	jalr	-760(ra) # 80202fb4 <argaddr>
    return -1;
    802032b4:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032b6:	02054763          	bltz	a0,802032e4 <sys_wait4+0x5a>
    802032ba:	fe840593          	addi	a1,s0,-24
    802032be:	4509                	li	a0,2
    802032c0:	00000097          	auipc	ra,0x0
    802032c4:	c92080e7          	jalr	-878(ra) # 80202f52 <argint>
    return -1;
    802032c8:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032ca:	00054d63          	bltz	a0,802032e4 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    802032ce:	fe842603          	lw	a2,-24(s0)
    802032d2:	fe043583          	ld	a1,-32(s0)
    802032d6:	fec42503          	lw	a0,-20(s0)
    802032da:	fffff097          	auipc	ra,0xfffff
    802032de:	3f8080e7          	jalr	1016(ra) # 802026d2 <wait4>
    802032e2:	87aa                	mv	a5,a0
}
    802032e4:	853e                	mv	a0,a5
    802032e6:	60e2                	ld	ra,24(sp)
    802032e8:	6442                	ld	s0,16(sp)
    802032ea:	6105                	addi	sp,sp,32
    802032ec:	8082                	ret

00000000802032ee <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    802032ee:	1101                	addi	sp,sp,-32
    802032f0:	ec06                	sd	ra,24(sp)
    802032f2:	e822                	sd	s0,16(sp)
    802032f4:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    802032f6:	fe840593          	addi	a1,s0,-24
    802032fa:	4501                	li	a0,0
    802032fc:	00000097          	auipc	ra,0x0
    80203300:	cb8080e7          	jalr	-840(ra) # 80202fb4 <argaddr>
    80203304:	87aa                	mv	a5,a0
    return -1;
    80203306:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    80203308:	0007c963          	bltz	a5,8020331a <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    8020330c:	4601                	li	a2,0
    8020330e:	fe843583          	ld	a1,-24(s0)
    80203312:	fffff097          	auipc	ra,0xfffff
    80203316:	3c0080e7          	jalr	960(ra) # 802026d2 <wait4>
}
    8020331a:	60e2                	ld	ra,24(sp)
    8020331c:	6442                	ld	s0,16(sp)
    8020331e:	6105                	addi	sp,sp,32
    80203320:	8082                	ret

0000000080203322 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203322:	7179                	addi	sp,sp,-48
    80203324:	f406                	sd	ra,40(sp)
    80203326:	f022                	sd	s0,32(sp)
    80203328:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    8020332a:	fdc40593          	addi	a1,s0,-36
    8020332e:	4501                	li	a0,0
    80203330:	00000097          	auipc	ra,0x0
    80203334:	c22080e7          	jalr	-990(ra) # 80202f52 <argint>
    80203338:	87aa                	mv	a5,a0
    return -1;
    8020333a:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020333c:	0207c263          	bltz	a5,80203360 <sys_sbrk+0x3e>
    80203340:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    80203342:	ffffe097          	auipc	ra,0xffffe
    80203346:	74c080e7          	jalr	1868(ra) # 80201a8e <myproc>
    8020334a:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    8020334c:	fdc42503          	lw	a0,-36(s0)
    80203350:	fffff097          	auipc	ra,0xfffff
    80203354:	aca080e7          	jalr	-1334(ra) # 80201e1a <growproc>
    80203358:	00054863          	bltz	a0,80203368 <sys_sbrk+0x46>
    return -1;
  return addr;
    8020335c:	8526                	mv	a0,s1
    8020335e:	64e2                	ld	s1,24(sp)
}
    80203360:	70a2                	ld	ra,40(sp)
    80203362:	7402                	ld	s0,32(sp)
    80203364:	6145                	addi	sp,sp,48
    80203366:	8082                	ret
    return -1;
    80203368:	557d                	li	a0,-1
    8020336a:	64e2                	ld	s1,24(sp)
    8020336c:	bfd5                	j	80203360 <sys_sbrk+0x3e>

000000008020336e <sys_sleep>:

uint64
sys_sleep(void)
{
    8020336e:	7139                	addi	sp,sp,-64
    80203370:	fc06                	sd	ra,56(sp)
    80203372:	f822                	sd	s0,48(sp)
    80203374:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    80203376:	fcc40593          	addi	a1,s0,-52
    8020337a:	4501                	li	a0,0
    8020337c:	00000097          	auipc	ra,0x0
    80203380:	bd6080e7          	jalr	-1066(ra) # 80202f52 <argint>
    return -1;
    80203384:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203386:	06054d63          	bltz	a0,80203400 <sys_sleep+0x92>
    8020338a:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    8020338c:	0000c517          	auipc	a0,0xc
    80203390:	a8453503          	ld	a0,-1404(a0) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203394:	ffffd097          	auipc	ra,0xffffd
    80203398:	35a080e7          	jalr	858(ra) # 802006ee <acquire>
  ticks0 = ticks;
    8020339c:	0000c797          	auipc	a5,0xc
    802033a0:	a847b783          	ld	a5,-1404(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x40>
    802033a4:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    802033a8:	fcc42783          	lw	a5,-52(s0)
    802033ac:	c3a1                	beqz	a5,802033ec <sys_sleep+0x7e>
    802033ae:	f426                	sd	s1,40(sp)
    802033b0:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    802033b2:	0000c997          	auipc	s3,0xc
    802033b6:	a5e9b983          	ld	s3,-1442(s3) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033ba:	0000c497          	auipc	s1,0xc
    802033be:	a664b483          	ld	s1,-1434(s1) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    802033c2:	ffffe097          	auipc	ra,0xffffe
    802033c6:	6cc080e7          	jalr	1740(ra) # 80201a8e <myproc>
    802033ca:	591c                	lw	a5,48(a0)
    802033cc:	ef9d                	bnez	a5,8020340a <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    802033ce:	85ce                	mv	a1,s3
    802033d0:	8526                	mv	a0,s1
    802033d2:	fffff097          	auipc	ra,0xfffff
    802033d6:	f5c080e7          	jalr	-164(ra) # 8020232e <sleep>
  while(ticks - ticks0 < n){
    802033da:	409c                	lw	a5,0(s1)
    802033dc:	412787bb          	subw	a5,a5,s2
    802033e0:	fcc42703          	lw	a4,-52(s0)
    802033e4:	fce7efe3          	bltu	a5,a4,802033c2 <sys_sleep+0x54>
    802033e8:	74a2                	ld	s1,40(sp)
    802033ea:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    802033ec:	0000c517          	auipc	a0,0xc
    802033f0:	a2453503          	ld	a0,-1500(a0) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033f4:	ffffd097          	auipc	ra,0xffffd
    802033f8:	34e080e7          	jalr	846(ra) # 80200742 <release>
  return 0;
    802033fc:	4781                	li	a5,0
    802033fe:	7902                	ld	s2,32(sp)
}
    80203400:	853e                	mv	a0,a5
    80203402:	70e2                	ld	ra,56(sp)
    80203404:	7442                	ld	s0,48(sp)
    80203406:	6121                	addi	sp,sp,64
    80203408:	8082                	ret
      release(&tickslock);
    8020340a:	0000c517          	auipc	a0,0xc
    8020340e:	a0653503          	ld	a0,-1530(a0) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203412:	ffffd097          	auipc	ra,0xffffd
    80203416:	330080e7          	jalr	816(ra) # 80200742 <release>
      return -1;
    8020341a:	57fd                	li	a5,-1
    8020341c:	74a2                	ld	s1,40(sp)
    8020341e:	7902                	ld	s2,32(sp)
    80203420:	69e2                	ld	s3,24(sp)
    80203422:	bff9                	j	80203400 <sys_sleep+0x92>

0000000080203424 <sys_kill>:

uint64
sys_kill(void)
{
    80203424:	1101                	addi	sp,sp,-32
    80203426:	ec06                	sd	ra,24(sp)
    80203428:	e822                	sd	s0,16(sp)
    8020342a:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    8020342c:	fec40593          	addi	a1,s0,-20
    80203430:	4501                	li	a0,0
    80203432:	00000097          	auipc	ra,0x0
    80203436:	b20080e7          	jalr	-1248(ra) # 80202f52 <argint>
    8020343a:	87aa                	mv	a5,a0
    return -1;
    8020343c:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    8020343e:	0007c863          	bltz	a5,8020344e <sys_kill+0x2a>
  return kill(pid);
    80203442:	fec42503          	lw	a0,-20(s0)
    80203446:	fffff097          	auipc	ra,0xfffff
    8020344a:	0ce080e7          	jalr	206(ra) # 80202514 <kill>
}
    8020344e:	60e2                	ld	ra,24(sp)
    80203450:	6442                	ld	s0,16(sp)
    80203452:	6105                	addi	sp,sp,32
    80203454:	8082                	ret

0000000080203456 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80203456:	1101                	addi	sp,sp,-32
    80203458:	ec06                	sd	ra,24(sp)
    8020345a:	e822                	sd	s0,16(sp)
    8020345c:	e426                	sd	s1,8(sp)
    8020345e:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80203460:	0000c517          	auipc	a0,0xc
    80203464:	9b053503          	ld	a0,-1616(a0) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203468:	ffffd097          	auipc	ra,0xffffd
    8020346c:	286080e7          	jalr	646(ra) # 802006ee <acquire>
  xticks = ticks;
    80203470:	0000c797          	auipc	a5,0xc
    80203474:	9b07b783          	ld	a5,-1616(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203478:	4384                	lw	s1,0(a5)
  release(&tickslock);
    8020347a:	0000c517          	auipc	a0,0xc
    8020347e:	99653503          	ld	a0,-1642(a0) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203482:	ffffd097          	auipc	ra,0xffffd
    80203486:	2c0080e7          	jalr	704(ra) # 80200742 <release>
  return xticks;
}
    8020348a:	02049513          	slli	a0,s1,0x20
    8020348e:	9101                	srli	a0,a0,0x20
    80203490:	60e2                	ld	ra,24(sp)
    80203492:	6442                	ld	s0,16(sp)
    80203494:	64a2                	ld	s1,8(sp)
    80203496:	6105                	addi	sp,sp,32
    80203498:	8082                	ret

000000008020349a <sys_trace>:

uint64
sys_trace(void)
{
    8020349a:	1101                	addi	sp,sp,-32
    8020349c:	ec06                	sd	ra,24(sp)
    8020349e:	e822                	sd	s0,16(sp)
    802034a0:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    802034a2:	fec40593          	addi	a1,s0,-20
    802034a6:	4501                	li	a0,0
    802034a8:	00000097          	auipc	ra,0x0
    802034ac:	aaa080e7          	jalr	-1366(ra) # 80202f52 <argint>
    return -1;
    802034b0:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    802034b2:	00054b63          	bltz	a0,802034c8 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    802034b6:	ffffe097          	auipc	ra,0xffffe
    802034ba:	5d8080e7          	jalr	1496(ra) # 80201a8e <myproc>
    802034be:	fec42783          	lw	a5,-20(s0)
    802034c2:	16f52823          	sw	a5,368(a0)
  return 0;
    802034c6:	4781                	li	a5,0
}
    802034c8:	853e                	mv	a0,a5
    802034ca:	60e2                	ld	ra,24(sp)
    802034cc:	6442                	ld	s0,16(sp)
    802034ce:	6105                	addi	sp,sp,32
    802034d0:	8082                	ret

00000000802034d2 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    802034d2:	7139                	addi	sp,sp,-64
    802034d4:	fc06                	sd	ra,56(sp)
    802034d6:	f822                	sd	s0,48(sp)
    802034d8:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802034da:	fe840593          	addi	a1,s0,-24
    802034de:	4501                	li	a0,0
    802034e0:	00000097          	auipc	ra,0x0
    802034e4:	ad4080e7          	jalr	-1324(ra) # 80202fb4 <argaddr>
    return -1;
    802034e8:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    802034ea:	04054263          	bltz	a0,8020352e <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    802034ee:	0000c797          	auipc	a5,0xc
    802034f2:	9327b783          	ld	a5,-1742(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x40>
    802034f6:	0007e783          	lwu	a5,0(a5)
    802034fa:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    802034fe:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203502:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    80203506:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    8020350a:	02000613          	li	a2,32
    8020350e:	fc840593          	addi	a1,s0,-56
    80203512:	fe843503          	ld	a0,-24(s0)
    80203516:	ffffe097          	auipc	ra,0xffffe
    8020351a:	ea2080e7          	jalr	-350(ra) # 802013b8 <copyout2>
    8020351e:	00054d63          	bltz	a0,80203538 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203522:	0000c797          	auipc	a5,0xc
    80203526:	8fe7b783          	ld	a5,-1794(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020352a:	0007e783          	lwu	a5,0(a5)
}
    8020352e:	853e                	mv	a0,a5
    80203530:	70e2                	ld	ra,56(sp)
    80203532:	7442                	ld	s0,48(sp)
    80203534:	6121                	addi	sp,sp,64
    80203536:	8082                	ret
    return -1;
    80203538:	57fd                	li	a5,-1
    8020353a:	bfd5                	j	8020352e <sys_times+0x5c>

000000008020353c <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    8020353c:	7125                	addi	sp,sp,-416
    8020353e:	ef06                	sd	ra,408(sp)
    80203540:	eb22                	sd	s0,400(sp)
    80203542:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203544:	fe840593          	addi	a1,s0,-24
    80203548:	4501                	li	a0,0
    8020354a:	00000097          	auipc	ra,0x0
    8020354e:	a6a080e7          	jalr	-1430(ra) # 80202fb4 <argaddr>
    80203552:	87aa                	mv	a5,a0
    return -1;
    80203554:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203556:	0407cb63          	bltz	a5,802035ac <sys_uname+0x70>

  struct utsname un = {
    8020355a:	00007797          	auipc	a5,0x7
    8020355e:	85e78793          	addi	a5,a5,-1954 # 80209db8 <digits+0x30>
    80203562:	e6040713          	addi	a4,s0,-416
    80203566:	00007817          	auipc	a6,0x7
    8020356a:	9d280813          	addi	a6,a6,-1582 # 80209f38 <digits+0x1b0>
    8020356e:	6388                	ld	a0,0(a5)
    80203570:	678c                	ld	a1,8(a5)
    80203572:	6b90                	ld	a2,16(a5)
    80203574:	6f94                	ld	a3,24(a5)
    80203576:	e308                	sd	a0,0(a4)
    80203578:	e70c                	sd	a1,8(a4)
    8020357a:	eb10                	sd	a2,16(a4)
    8020357c:	ef14                	sd	a3,24(a4)
    8020357e:	02078793          	addi	a5,a5,32
    80203582:	02070713          	addi	a4,a4,32
    80203586:	ff0794e3          	bne	a5,a6,8020356e <sys_uname+0x32>
    8020358a:	4394                	lw	a3,0(a5)
    8020358c:	c314                	sw	a3,0(a4)
    8020358e:	0047d783          	lhu	a5,4(a5)
    80203592:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    80203596:	18600613          	li	a2,390
    8020359a:	e6040593          	addi	a1,s0,-416
    8020359e:	fe843503          	ld	a0,-24(s0)
    802035a2:	ffffe097          	auipc	ra,0xffffe
    802035a6:	e16080e7          	jalr	-490(ra) # 802013b8 <copyout2>
    802035aa:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    802035ac:	60fa                	ld	ra,408(sp)
    802035ae:	645a                	ld	s0,400(sp)
    802035b0:	611d                	addi	sp,sp,416
    802035b2:	8082                	ret

00000000802035b4 <sys_getppid>:

uint64
sys_getppid(void)
{
    802035b4:	1101                	addi	sp,sp,-32
    802035b6:	ec06                	sd	ra,24(sp)
    802035b8:	e822                	sd	s0,16(sp)
    802035ba:	e426                	sd	s1,8(sp)
    802035bc:	e04a                	sd	s2,0(sp)
    802035be:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802035c0:	ffffe097          	auipc	ra,0xffffe
    802035c4:	4ce080e7          	jalr	1230(ra) # 80201a8e <myproc>
    802035c8:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    802035ca:	ffffd097          	auipc	ra,0xffffd
    802035ce:	124080e7          	jalr	292(ra) # 802006ee <acquire>
  if(p->parent){
    802035d2:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    802035d4:	4901                	li	s2,0
  if(p->parent){
    802035d6:	c399                	beqz	a5,802035dc <sys_getppid+0x28>
    ppid = p->parent->pid;
    802035d8:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    802035dc:	8526                	mv	a0,s1
    802035de:	ffffd097          	auipc	ra,0xffffd
    802035e2:	164080e7          	jalr	356(ra) # 80200742 <release>

  return ppid;
}
    802035e6:	854a                	mv	a0,s2
    802035e8:	60e2                	ld	ra,24(sp)
    802035ea:	6442                	ld	s0,16(sp)
    802035ec:	64a2                	ld	s1,8(sp)
    802035ee:	6902                	ld	s2,0(sp)
    802035f0:	6105                	addi	sp,sp,32
    802035f2:	8082                	ret

00000000802035f4 <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    802035f4:	1141                	addi	sp,sp,-16
    802035f6:	e406                	sd	ra,8(sp)
    802035f8:	e022                	sd	s0,0(sp)
    802035fa:	0800                	addi	s0,sp,16
  yield();
    802035fc:	fffff097          	auipc	ra,0xfffff
    80203600:	cf6080e7          	jalr	-778(ra) # 802022f2 <yield>
  return 0; // 成功让出后返回 0
}
    80203604:	4501                	li	a0,0
    80203606:	60a2                	ld	ra,8(sp)
    80203608:	6402                	ld	s0,0(sp)
    8020360a:	0141                	addi	sp,sp,16
    8020360c:	8082                	ret

000000008020360e <sys_clone>:

uint64
sys_clone(void)
{
    8020360e:	1101                	addi	sp,sp,-32
    80203610:	ec06                	sd	ra,24(sp)
    80203612:	e822                	sd	s0,16(sp)
    80203614:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203616:	fe840593          	addi	a1,s0,-24
    8020361a:	4501                	li	a0,0
    8020361c:	00000097          	auipc	ra,0x0
    80203620:	936080e7          	jalr	-1738(ra) # 80202f52 <argint>
    return -1;
    80203624:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203626:	02054563          	bltz	a0,80203650 <sys_clone+0x42>
    8020362a:	fe040593          	addi	a1,s0,-32
    8020362e:	4505                	li	a0,1
    80203630:	00000097          	auipc	ra,0x0
    80203634:	984080e7          	jalr	-1660(ra) # 80202fb4 <argaddr>
    return -1;
    80203638:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    8020363a:	00054b63          	bltz	a0,80203650 <sys_clone+0x42>
  
  return clone(flags, stack);
    8020363e:	fe043583          	ld	a1,-32(s0)
    80203642:	fe843503          	ld	a0,-24(s0)
    80203646:	fffff097          	auipc	ra,0xfffff
    8020364a:	850080e7          	jalr	-1968(ra) # 80201e96 <clone>
    8020364e:	87aa                	mv	a5,a0
    80203650:	853e                	mv	a0,a5
    80203652:	60e2                	ld	ra,24(sp)
    80203654:	6442                	ld	s0,16(sp)
    80203656:	6105                	addi	sp,sp,32
    80203658:	8082                	ret

000000008020365a <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    8020365a:	7139                	addi	sp,sp,-64
    8020365c:	fc06                	sd	ra,56(sp)
    8020365e:	f822                	sd	s0,48(sp)
    80203660:	f426                	sd	s1,40(sp)
    80203662:	f04a                	sd	s2,32(sp)
    80203664:	ec4e                	sd	s3,24(sp)
    80203666:	e852                	sd	s4,16(sp)
    80203668:	e456                	sd	s5,8(sp)
    8020366a:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    8020366c:	00006597          	auipc	a1,0x6
    80203670:	43c58593          	addi	a1,a1,1084 # 80209aa8 <etext+0xaa8>
    80203674:	00018517          	auipc	a0,0x18
    80203678:	47c50513          	addi	a0,a0,1148 # 8021baf0 <bcache>
    8020367c:	ffffd097          	auipc	ra,0xffffd
    80203680:	02e080e7          	jalr	46(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203684:	0001c797          	auipc	a5,0x1c
    80203688:	46c78793          	addi	a5,a5,1132 # 8021faf0 <bcache+0x4000>
    8020368c:	0001d717          	auipc	a4,0x1d
    80203690:	acc70713          	addi	a4,a4,-1332 # 80220158 <bcache+0x4668>
    80203694:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203698:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    8020369c:	00018497          	auipc	s1,0x18
    802036a0:	46c48493          	addi	s1,s1,1132 # 8021bb08 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    802036a4:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    802036a6:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    802036a8:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    802036aa:	00006a97          	auipc	s5,0x6
    802036ae:	406a8a93          	addi	s5,s5,1030 # 80209ab0 <etext+0xab0>
    b->refcnt = 0;
    802036b2:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    802036b6:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    802036ba:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    802036be:	6b893783          	ld	a5,1720(s2)
    802036c2:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    802036c4:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    802036c8:	85d6                	mv	a1,s5
    802036ca:	01048513          	addi	a0,s1,16
    802036ce:	00000097          	auipc	ra,0x0
    802036d2:	26c080e7          	jalr	620(ra) # 8020393a <initsleeplock>
    bcache.head.next->prev = b;
    802036d6:	6b893783          	ld	a5,1720(s2)
    802036da:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    802036dc:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    802036e0:	25848493          	addi	s1,s1,600
    802036e4:	fd3497e3          	bne	s1,s3,802036b2 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    802036e8:	70e2                	ld	ra,56(sp)
    802036ea:	7442                	ld	s0,48(sp)
    802036ec:	74a2                	ld	s1,40(sp)
    802036ee:	7902                	ld	s2,32(sp)
    802036f0:	69e2                	ld	s3,24(sp)
    802036f2:	6a42                	ld	s4,16(sp)
    802036f4:	6aa2                	ld	s5,8(sp)
    802036f6:	6121                	addi	sp,sp,64
    802036f8:	8082                	ret

00000000802036fa <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    802036fa:	7179                	addi	sp,sp,-48
    802036fc:	f406                	sd	ra,40(sp)
    802036fe:	f022                	sd	s0,32(sp)
    80203700:	ec26                	sd	s1,24(sp)
    80203702:	e84a                	sd	s2,16(sp)
    80203704:	e44e                	sd	s3,8(sp)
    80203706:	1800                	addi	s0,sp,48
    80203708:	892a                	mv	s2,a0
    8020370a:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    8020370c:	00018517          	auipc	a0,0x18
    80203710:	3e450513          	addi	a0,a0,996 # 8021baf0 <bcache>
    80203714:	ffffd097          	auipc	ra,0xffffd
    80203718:	fda080e7          	jalr	-38(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    8020371c:	0001d497          	auipc	s1,0x1d
    80203720:	a8c4b483          	ld	s1,-1396(s1) # 802201a8 <bcache+0x46b8>
    80203724:	0001d797          	auipc	a5,0x1d
    80203728:	a3478793          	addi	a5,a5,-1484 # 80220158 <bcache+0x4668>
    8020372c:	02f48f63          	beq	s1,a5,8020376a <bread+0x70>
    80203730:	873e                	mv	a4,a5
    80203732:	a021                	j	8020373a <bread+0x40>
    80203734:	68a4                	ld	s1,80(s1)
    80203736:	02e48a63          	beq	s1,a4,8020376a <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    8020373a:	449c                	lw	a5,8(s1)
    8020373c:	ff279ce3          	bne	a5,s2,80203734 <bread+0x3a>
    80203740:	44dc                	lw	a5,12(s1)
    80203742:	ff3799e3          	bne	a5,s3,80203734 <bread+0x3a>
      b->refcnt++;
    80203746:	40bc                	lw	a5,64(s1)
    80203748:	2785                	addiw	a5,a5,1
    8020374a:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    8020374c:	00018517          	auipc	a0,0x18
    80203750:	3a450513          	addi	a0,a0,932 # 8021baf0 <bcache>
    80203754:	ffffd097          	auipc	ra,0xffffd
    80203758:	fee080e7          	jalr	-18(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    8020375c:	01048513          	addi	a0,s1,16
    80203760:	00000097          	auipc	ra,0x0
    80203764:	214080e7          	jalr	532(ra) # 80203974 <acquiresleep>
      return b;
    80203768:	a8b9                	j	802037c6 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    8020376a:	0001d497          	auipc	s1,0x1d
    8020376e:	a364b483          	ld	s1,-1482(s1) # 802201a0 <bcache+0x46b0>
    80203772:	0001d797          	auipc	a5,0x1d
    80203776:	9e678793          	addi	a5,a5,-1562 # 80220158 <bcache+0x4668>
    8020377a:	00f48863          	beq	s1,a5,8020378a <bread+0x90>
    8020377e:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203780:	40bc                	lw	a5,64(s1)
    80203782:	cf81                	beqz	a5,8020379a <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203784:	64a4                	ld	s1,72(s1)
    80203786:	fee49de3          	bne	s1,a4,80203780 <bread+0x86>
  panic("bget: no buffers");
    8020378a:	00006517          	auipc	a0,0x6
    8020378e:	32e50513          	addi	a0,a0,814 # 80209ab8 <etext+0xab8>
    80203792:	ffffd097          	auipc	ra,0xffffd
    80203796:	9b2080e7          	jalr	-1614(ra) # 80200144 <panic>
      b->dev = dev;
    8020379a:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    8020379e:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    802037a2:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    802037a6:	4785                	li	a5,1
    802037a8:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    802037aa:	00018517          	auipc	a0,0x18
    802037ae:	34650513          	addi	a0,a0,838 # 8021baf0 <bcache>
    802037b2:	ffffd097          	auipc	ra,0xffffd
    802037b6:	f90080e7          	jalr	-112(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    802037ba:	01048513          	addi	a0,s1,16
    802037be:	00000097          	auipc	ra,0x0
    802037c2:	1b6080e7          	jalr	438(ra) # 80203974 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    802037c6:	409c                	lw	a5,0(s1)
    802037c8:	cb89                	beqz	a5,802037da <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    802037ca:	8526                	mv	a0,s1
    802037cc:	70a2                	ld	ra,40(sp)
    802037ce:	7402                	ld	s0,32(sp)
    802037d0:	64e2                	ld	s1,24(sp)
    802037d2:	6942                	ld	s2,16(sp)
    802037d4:	69a2                	ld	s3,8(sp)
    802037d6:	6145                	addi	sp,sp,48
    802037d8:	8082                	ret
    disk_read(b);
    802037da:	8526                	mv	a0,s1
    802037dc:	00002097          	auipc	ra,0x2
    802037e0:	ca6080e7          	jalr	-858(ra) # 80205482 <disk_read>
    b->valid = 1;
    802037e4:	4785                	li	a5,1
    802037e6:	c09c                	sw	a5,0(s1)
  return b;
    802037e8:	b7cd                	j	802037ca <bread+0xd0>

00000000802037ea <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    802037ea:	1101                	addi	sp,sp,-32
    802037ec:	ec06                	sd	ra,24(sp)
    802037ee:	e822                	sd	s0,16(sp)
    802037f0:	e426                	sd	s1,8(sp)
    802037f2:	1000                	addi	s0,sp,32
    802037f4:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802037f6:	0541                	addi	a0,a0,16
    802037f8:	00000097          	auipc	ra,0x0
    802037fc:	216080e7          	jalr	534(ra) # 80203a0e <holdingsleep>
    80203800:	c919                	beqz	a0,80203816 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80203802:	8526                	mv	a0,s1
    80203804:	00002097          	auipc	ra,0x2
    80203808:	c98080e7          	jalr	-872(ra) # 8020549c <disk_write>
}
    8020380c:	60e2                	ld	ra,24(sp)
    8020380e:	6442                	ld	s0,16(sp)
    80203810:	64a2                	ld	s1,8(sp)
    80203812:	6105                	addi	sp,sp,32
    80203814:	8082                	ret
    panic("bwrite");
    80203816:	00006517          	auipc	a0,0x6
    8020381a:	2ba50513          	addi	a0,a0,698 # 80209ad0 <etext+0xad0>
    8020381e:	ffffd097          	auipc	ra,0xffffd
    80203822:	926080e7          	jalr	-1754(ra) # 80200144 <panic>

0000000080203826 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80203826:	1101                	addi	sp,sp,-32
    80203828:	ec06                	sd	ra,24(sp)
    8020382a:	e822                	sd	s0,16(sp)
    8020382c:	e426                	sd	s1,8(sp)
    8020382e:	e04a                	sd	s2,0(sp)
    80203830:	1000                	addi	s0,sp,32
    80203832:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203834:	01050913          	addi	s2,a0,16
    80203838:	854a                	mv	a0,s2
    8020383a:	00000097          	auipc	ra,0x0
    8020383e:	1d4080e7          	jalr	468(ra) # 80203a0e <holdingsleep>
    80203842:	c925                	beqz	a0,802038b2 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    80203844:	854a                	mv	a0,s2
    80203846:	00000097          	auipc	ra,0x0
    8020384a:	184080e7          	jalr	388(ra) # 802039ca <releasesleep>

  acquire(&bcache.lock);
    8020384e:	00018517          	auipc	a0,0x18
    80203852:	2a250513          	addi	a0,a0,674 # 8021baf0 <bcache>
    80203856:	ffffd097          	auipc	ra,0xffffd
    8020385a:	e98080e7          	jalr	-360(ra) # 802006ee <acquire>
  b->refcnt--;
    8020385e:	40bc                	lw	a5,64(s1)
    80203860:	37fd                	addiw	a5,a5,-1
    80203862:	0007871b          	sext.w	a4,a5
    80203866:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80203868:	e71d                	bnez	a4,80203896 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    8020386a:	68b8                	ld	a4,80(s1)
    8020386c:	64bc                	ld	a5,72(s1)
    8020386e:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80203870:	68b8                	ld	a4,80(s1)
    80203872:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80203874:	0001c797          	auipc	a5,0x1c
    80203878:	27c78793          	addi	a5,a5,636 # 8021faf0 <bcache+0x4000>
    8020387c:	6b87b703          	ld	a4,1720(a5)
    80203880:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80203882:	0001d717          	auipc	a4,0x1d
    80203886:	8d670713          	addi	a4,a4,-1834 # 80220158 <bcache+0x4668>
    8020388a:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8020388c:	6b87b703          	ld	a4,1720(a5)
    80203890:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203892:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203896:	00018517          	auipc	a0,0x18
    8020389a:	25a50513          	addi	a0,a0,602 # 8021baf0 <bcache>
    8020389e:	ffffd097          	auipc	ra,0xffffd
    802038a2:	ea4080e7          	jalr	-348(ra) # 80200742 <release>
}
    802038a6:	60e2                	ld	ra,24(sp)
    802038a8:	6442                	ld	s0,16(sp)
    802038aa:	64a2                	ld	s1,8(sp)
    802038ac:	6902                	ld	s2,0(sp)
    802038ae:	6105                	addi	sp,sp,32
    802038b0:	8082                	ret
    panic("brelse");
    802038b2:	00006517          	auipc	a0,0x6
    802038b6:	22650513          	addi	a0,a0,550 # 80209ad8 <etext+0xad8>
    802038ba:	ffffd097          	auipc	ra,0xffffd
    802038be:	88a080e7          	jalr	-1910(ra) # 80200144 <panic>

00000000802038c2 <bpin>:

void
bpin(struct buf *b) {
    802038c2:	1101                	addi	sp,sp,-32
    802038c4:	ec06                	sd	ra,24(sp)
    802038c6:	e822                	sd	s0,16(sp)
    802038c8:	e426                	sd	s1,8(sp)
    802038ca:	1000                	addi	s0,sp,32
    802038cc:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802038ce:	00018517          	auipc	a0,0x18
    802038d2:	22250513          	addi	a0,a0,546 # 8021baf0 <bcache>
    802038d6:	ffffd097          	auipc	ra,0xffffd
    802038da:	e18080e7          	jalr	-488(ra) # 802006ee <acquire>
  b->refcnt++;
    802038de:	40bc                	lw	a5,64(s1)
    802038e0:	2785                	addiw	a5,a5,1
    802038e2:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802038e4:	00018517          	auipc	a0,0x18
    802038e8:	20c50513          	addi	a0,a0,524 # 8021baf0 <bcache>
    802038ec:	ffffd097          	auipc	ra,0xffffd
    802038f0:	e56080e7          	jalr	-426(ra) # 80200742 <release>
}
    802038f4:	60e2                	ld	ra,24(sp)
    802038f6:	6442                	ld	s0,16(sp)
    802038f8:	64a2                	ld	s1,8(sp)
    802038fa:	6105                	addi	sp,sp,32
    802038fc:	8082                	ret

00000000802038fe <bunpin>:

void
bunpin(struct buf *b) {
    802038fe:	1101                	addi	sp,sp,-32
    80203900:	ec06                	sd	ra,24(sp)
    80203902:	e822                	sd	s0,16(sp)
    80203904:	e426                	sd	s1,8(sp)
    80203906:	1000                	addi	s0,sp,32
    80203908:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020390a:	00018517          	auipc	a0,0x18
    8020390e:	1e650513          	addi	a0,a0,486 # 8021baf0 <bcache>
    80203912:	ffffd097          	auipc	ra,0xffffd
    80203916:	ddc080e7          	jalr	-548(ra) # 802006ee <acquire>
  b->refcnt--;
    8020391a:	40bc                	lw	a5,64(s1)
    8020391c:	37fd                	addiw	a5,a5,-1
    8020391e:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203920:	00018517          	auipc	a0,0x18
    80203924:	1d050513          	addi	a0,a0,464 # 8021baf0 <bcache>
    80203928:	ffffd097          	auipc	ra,0xffffd
    8020392c:	e1a080e7          	jalr	-486(ra) # 80200742 <release>
}
    80203930:	60e2                	ld	ra,24(sp)
    80203932:	6442                	ld	s0,16(sp)
    80203934:	64a2                	ld	s1,8(sp)
    80203936:	6105                	addi	sp,sp,32
    80203938:	8082                	ret

000000008020393a <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    8020393a:	1101                	addi	sp,sp,-32
    8020393c:	ec06                	sd	ra,24(sp)
    8020393e:	e822                	sd	s0,16(sp)
    80203940:	e426                	sd	s1,8(sp)
    80203942:	e04a                	sd	s2,0(sp)
    80203944:	1000                	addi	s0,sp,32
    80203946:	84aa                	mv	s1,a0
    80203948:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    8020394a:	00006597          	auipc	a1,0x6
    8020394e:	19658593          	addi	a1,a1,406 # 80209ae0 <etext+0xae0>
    80203952:	0521                	addi	a0,a0,8
    80203954:	ffffd097          	auipc	ra,0xffffd
    80203958:	d56080e7          	jalr	-682(ra) # 802006aa <initlock>
  lk->name = name;
    8020395c:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80203960:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203964:	0204a423          	sw	zero,40(s1)
}
    80203968:	60e2                	ld	ra,24(sp)
    8020396a:	6442                	ld	s0,16(sp)
    8020396c:	64a2                	ld	s1,8(sp)
    8020396e:	6902                	ld	s2,0(sp)
    80203970:	6105                	addi	sp,sp,32
    80203972:	8082                	ret

0000000080203974 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80203974:	1101                	addi	sp,sp,-32
    80203976:	ec06                	sd	ra,24(sp)
    80203978:	e822                	sd	s0,16(sp)
    8020397a:	e426                	sd	s1,8(sp)
    8020397c:	e04a                	sd	s2,0(sp)
    8020397e:	1000                	addi	s0,sp,32
    80203980:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203982:	00850913          	addi	s2,a0,8
    80203986:	854a                	mv	a0,s2
    80203988:	ffffd097          	auipc	ra,0xffffd
    8020398c:	d66080e7          	jalr	-666(ra) # 802006ee <acquire>
  while (lk->locked) {
    80203990:	409c                	lw	a5,0(s1)
    80203992:	cb89                	beqz	a5,802039a4 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80203994:	85ca                	mv	a1,s2
    80203996:	8526                	mv	a0,s1
    80203998:	fffff097          	auipc	ra,0xfffff
    8020399c:	996080e7          	jalr	-1642(ra) # 8020232e <sleep>
  while (lk->locked) {
    802039a0:	409c                	lw	a5,0(s1)
    802039a2:	fbed                	bnez	a5,80203994 <acquiresleep+0x20>
  }
  lk->locked = 1;
    802039a4:	4785                	li	a5,1
    802039a6:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    802039a8:	ffffe097          	auipc	ra,0xffffe
    802039ac:	0e6080e7          	jalr	230(ra) # 80201a8e <myproc>
    802039b0:	5d1c                	lw	a5,56(a0)
    802039b2:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    802039b4:	854a                	mv	a0,s2
    802039b6:	ffffd097          	auipc	ra,0xffffd
    802039ba:	d8c080e7          	jalr	-628(ra) # 80200742 <release>
}
    802039be:	60e2                	ld	ra,24(sp)
    802039c0:	6442                	ld	s0,16(sp)
    802039c2:	64a2                	ld	s1,8(sp)
    802039c4:	6902                	ld	s2,0(sp)
    802039c6:	6105                	addi	sp,sp,32
    802039c8:	8082                	ret

00000000802039ca <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    802039ca:	1101                	addi	sp,sp,-32
    802039cc:	ec06                	sd	ra,24(sp)
    802039ce:	e822                	sd	s0,16(sp)
    802039d0:	e426                	sd	s1,8(sp)
    802039d2:	e04a                	sd	s2,0(sp)
    802039d4:	1000                	addi	s0,sp,32
    802039d6:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802039d8:	00850913          	addi	s2,a0,8
    802039dc:	854a                	mv	a0,s2
    802039de:	ffffd097          	auipc	ra,0xffffd
    802039e2:	d10080e7          	jalr	-752(ra) # 802006ee <acquire>
  lk->locked = 0;
    802039e6:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802039ea:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802039ee:	8526                	mv	a0,s1
    802039f0:	fffff097          	auipc	ra,0xfffff
    802039f4:	aba080e7          	jalr	-1350(ra) # 802024aa <wakeup>
  release(&lk->lk);
    802039f8:	854a                	mv	a0,s2
    802039fa:	ffffd097          	auipc	ra,0xffffd
    802039fe:	d48080e7          	jalr	-696(ra) # 80200742 <release>
}
    80203a02:	60e2                	ld	ra,24(sp)
    80203a04:	6442                	ld	s0,16(sp)
    80203a06:	64a2                	ld	s1,8(sp)
    80203a08:	6902                	ld	s2,0(sp)
    80203a0a:	6105                	addi	sp,sp,32
    80203a0c:	8082                	ret

0000000080203a0e <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80203a0e:	7179                	addi	sp,sp,-48
    80203a10:	f406                	sd	ra,40(sp)
    80203a12:	f022                	sd	s0,32(sp)
    80203a14:	ec26                	sd	s1,24(sp)
    80203a16:	e84a                	sd	s2,16(sp)
    80203a18:	1800                	addi	s0,sp,48
    80203a1a:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80203a1c:	00850913          	addi	s2,a0,8
    80203a20:	854a                	mv	a0,s2
    80203a22:	ffffd097          	auipc	ra,0xffffd
    80203a26:	ccc080e7          	jalr	-820(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80203a2a:	409c                	lw	a5,0(s1)
    80203a2c:	ef91                	bnez	a5,80203a48 <holdingsleep+0x3a>
    80203a2e:	4481                	li	s1,0
  release(&lk->lk);
    80203a30:	854a                	mv	a0,s2
    80203a32:	ffffd097          	auipc	ra,0xffffd
    80203a36:	d10080e7          	jalr	-752(ra) # 80200742 <release>
  return r;
}
    80203a3a:	8526                	mv	a0,s1
    80203a3c:	70a2                	ld	ra,40(sp)
    80203a3e:	7402                	ld	s0,32(sp)
    80203a40:	64e2                	ld	s1,24(sp)
    80203a42:	6942                	ld	s2,16(sp)
    80203a44:	6145                	addi	sp,sp,48
    80203a46:	8082                	ret
    80203a48:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80203a4a:	0284a983          	lw	s3,40(s1)
    80203a4e:	ffffe097          	auipc	ra,0xffffe
    80203a52:	040080e7          	jalr	64(ra) # 80201a8e <myproc>
    80203a56:	5d04                	lw	s1,56(a0)
    80203a58:	413484b3          	sub	s1,s1,s3
    80203a5c:	0014b493          	seqz	s1,s1
    80203a60:	69a2                	ld	s3,8(sp)
    80203a62:	b7f9                	j	80203a30 <holdingsleep+0x22>

0000000080203a64 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80203a64:	1101                	addi	sp,sp,-32
    80203a66:	ec06                	sd	ra,24(sp)
    80203a68:	e822                	sd	s0,16(sp)
    80203a6a:	e426                	sd	s1,8(sp)
    80203a6c:	e04a                	sd	s2,0(sp)
    80203a6e:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80203a70:	00006597          	auipc	a1,0x6
    80203a74:	08058593          	addi	a1,a1,128 # 80209af0 <etext+0xaf0>
    80203a78:	0001d517          	auipc	a0,0x1d
    80203a7c:	9d850513          	addi	a0,a0,-1576 # 80220450 <ftable>
    80203a80:	ffffd097          	auipc	ra,0xffffd
    80203a84:	c2a080e7          	jalr	-982(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203a88:	0001d497          	auipc	s1,0x1d
    80203a8c:	9e048493          	addi	s1,s1,-1568 # 80220468 <ftable+0x18>
    80203a90:	0001e917          	auipc	s2,0x1e
    80203a94:	97890913          	addi	s2,s2,-1672 # 80221408 <tickslock>
    memset(f, 0, sizeof(struct file));
    80203a98:	02800613          	li	a2,40
    80203a9c:	4581                	li	a1,0
    80203a9e:	8526                	mv	a0,s1
    80203aa0:	ffffd097          	auipc	ra,0xffffd
    80203aa4:	cea080e7          	jalr	-790(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203aa8:	02848493          	addi	s1,s1,40
    80203aac:	ff2496e3          	bne	s1,s2,80203a98 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80203ab0:	60e2                	ld	ra,24(sp)
    80203ab2:	6442                	ld	s0,16(sp)
    80203ab4:	64a2                	ld	s1,8(sp)
    80203ab6:	6902                	ld	s2,0(sp)
    80203ab8:	6105                	addi	sp,sp,32
    80203aba:	8082                	ret

0000000080203abc <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80203abc:	1101                	addi	sp,sp,-32
    80203abe:	ec06                	sd	ra,24(sp)
    80203ac0:	e822                	sd	s0,16(sp)
    80203ac2:	e426                	sd	s1,8(sp)
    80203ac4:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80203ac6:	0001d517          	auipc	a0,0x1d
    80203aca:	98a50513          	addi	a0,a0,-1654 # 80220450 <ftable>
    80203ace:	ffffd097          	auipc	ra,0xffffd
    80203ad2:	c20080e7          	jalr	-992(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203ad6:	0001d497          	auipc	s1,0x1d
    80203ada:	99248493          	addi	s1,s1,-1646 # 80220468 <ftable+0x18>
    80203ade:	0001e717          	auipc	a4,0x1e
    80203ae2:	92a70713          	addi	a4,a4,-1750 # 80221408 <tickslock>
    if(f->ref == 0){
    80203ae6:	40dc                	lw	a5,4(s1)
    80203ae8:	cf99                	beqz	a5,80203b06 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203aea:	02848493          	addi	s1,s1,40
    80203aee:	fee49ce3          	bne	s1,a4,80203ae6 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80203af2:	0001d517          	auipc	a0,0x1d
    80203af6:	95e50513          	addi	a0,a0,-1698 # 80220450 <ftable>
    80203afa:	ffffd097          	auipc	ra,0xffffd
    80203afe:	c48080e7          	jalr	-952(ra) # 80200742 <release>
  return NULL;
    80203b02:	4481                	li	s1,0
    80203b04:	a819                	j	80203b1a <filealloc+0x5e>
      f->ref = 1;
    80203b06:	4785                	li	a5,1
    80203b08:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80203b0a:	0001d517          	auipc	a0,0x1d
    80203b0e:	94650513          	addi	a0,a0,-1722 # 80220450 <ftable>
    80203b12:	ffffd097          	auipc	ra,0xffffd
    80203b16:	c30080e7          	jalr	-976(ra) # 80200742 <release>
}
    80203b1a:	8526                	mv	a0,s1
    80203b1c:	60e2                	ld	ra,24(sp)
    80203b1e:	6442                	ld	s0,16(sp)
    80203b20:	64a2                	ld	s1,8(sp)
    80203b22:	6105                	addi	sp,sp,32
    80203b24:	8082                	ret

0000000080203b26 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80203b26:	1101                	addi	sp,sp,-32
    80203b28:	ec06                	sd	ra,24(sp)
    80203b2a:	e822                	sd	s0,16(sp)
    80203b2c:	e426                	sd	s1,8(sp)
    80203b2e:	1000                	addi	s0,sp,32
    80203b30:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80203b32:	0001d517          	auipc	a0,0x1d
    80203b36:	91e50513          	addi	a0,a0,-1762 # 80220450 <ftable>
    80203b3a:	ffffd097          	auipc	ra,0xffffd
    80203b3e:	bb4080e7          	jalr	-1100(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203b42:	40dc                	lw	a5,4(s1)
    80203b44:	02f05263          	blez	a5,80203b68 <filedup+0x42>
    panic("filedup");
  f->ref++;
    80203b48:	2785                	addiw	a5,a5,1
    80203b4a:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80203b4c:	0001d517          	auipc	a0,0x1d
    80203b50:	90450513          	addi	a0,a0,-1788 # 80220450 <ftable>
    80203b54:	ffffd097          	auipc	ra,0xffffd
    80203b58:	bee080e7          	jalr	-1042(ra) # 80200742 <release>
  return f;
}
    80203b5c:	8526                	mv	a0,s1
    80203b5e:	60e2                	ld	ra,24(sp)
    80203b60:	6442                	ld	s0,16(sp)
    80203b62:	64a2                	ld	s1,8(sp)
    80203b64:	6105                	addi	sp,sp,32
    80203b66:	8082                	ret
    panic("filedup");
    80203b68:	00006517          	auipc	a0,0x6
    80203b6c:	f9050513          	addi	a0,a0,-112 # 80209af8 <etext+0xaf8>
    80203b70:	ffffc097          	auipc	ra,0xffffc
    80203b74:	5d4080e7          	jalr	1492(ra) # 80200144 <panic>

0000000080203b78 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80203b78:	7139                	addi	sp,sp,-64
    80203b7a:	fc06                	sd	ra,56(sp)
    80203b7c:	f822                	sd	s0,48(sp)
    80203b7e:	f426                	sd	s1,40(sp)
    80203b80:	0080                	addi	s0,sp,64
    80203b82:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80203b84:	0001d517          	auipc	a0,0x1d
    80203b88:	8cc50513          	addi	a0,a0,-1844 # 80220450 <ftable>
    80203b8c:	ffffd097          	auipc	ra,0xffffd
    80203b90:	b62080e7          	jalr	-1182(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203b94:	40dc                	lw	a5,4(s1)
    80203b96:	04f05b63          	blez	a5,80203bec <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80203b9a:	37fd                	addiw	a5,a5,-1
    80203b9c:	0007871b          	sext.w	a4,a5
    80203ba0:	c0dc                	sw	a5,4(s1)
    80203ba2:	06e04163          	bgtz	a4,80203c04 <fileclose+0x8c>
    80203ba6:	f04a                	sd	s2,32(sp)
    80203ba8:	ec4e                	sd	s3,24(sp)
    80203baa:	e852                	sd	s4,16(sp)
    80203bac:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80203bae:	0004a903          	lw	s2,0(s1)
    80203bb2:	0094ca03          	lbu	s4,9(s1)
    80203bb6:	0104b983          	ld	s3,16(s1)
    80203bba:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80203bbe:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80203bc2:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80203bc6:	0001d517          	auipc	a0,0x1d
    80203bca:	88a50513          	addi	a0,a0,-1910 # 80220450 <ftable>
    80203bce:	ffffd097          	auipc	ra,0xffffd
    80203bd2:	b74080e7          	jalr	-1164(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80203bd6:	4785                	li	a5,1
    80203bd8:	04f90363          	beq	s2,a5,80203c1e <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80203bdc:	4789                	li	a5,2
    80203bde:	04f90b63          	beq	s2,a5,80203c34 <fileclose+0xbc>
    80203be2:	7902                	ld	s2,32(sp)
    80203be4:	69e2                	ld	s3,24(sp)
    80203be6:	6a42                	ld	s4,16(sp)
    80203be8:	6aa2                	ld	s5,8(sp)
    80203bea:	a02d                	j	80203c14 <fileclose+0x9c>
    80203bec:	f04a                	sd	s2,32(sp)
    80203bee:	ec4e                	sd	s3,24(sp)
    80203bf0:	e852                	sd	s4,16(sp)
    80203bf2:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80203bf4:	00006517          	auipc	a0,0x6
    80203bf8:	f0c50513          	addi	a0,a0,-244 # 80209b00 <etext+0xb00>
    80203bfc:	ffffc097          	auipc	ra,0xffffc
    80203c00:	548080e7          	jalr	1352(ra) # 80200144 <panic>
    release(&ftable.lock);
    80203c04:	0001d517          	auipc	a0,0x1d
    80203c08:	84c50513          	addi	a0,a0,-1972 # 80220450 <ftable>
    80203c0c:	ffffd097          	auipc	ra,0xffffd
    80203c10:	b36080e7          	jalr	-1226(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    80203c14:	70e2                	ld	ra,56(sp)
    80203c16:	7442                	ld	s0,48(sp)
    80203c18:	74a2                	ld	s1,40(sp)
    80203c1a:	6121                	addi	sp,sp,64
    80203c1c:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80203c1e:	85d2                	mv	a1,s4
    80203c20:	854e                	mv	a0,s3
    80203c22:	00000097          	auipc	ra,0x0
    80203c26:	3e6080e7          	jalr	998(ra) # 80204008 <pipeclose>
    80203c2a:	7902                	ld	s2,32(sp)
    80203c2c:	69e2                	ld	s3,24(sp)
    80203c2e:	6a42                	ld	s4,16(sp)
    80203c30:	6aa2                	ld	s5,8(sp)
    80203c32:	b7cd                	j	80203c14 <fileclose+0x9c>
    eput(ff.ep);
    80203c34:	8556                	mv	a0,s5
    80203c36:	00003097          	auipc	ra,0x3
    80203c3a:	ade080e7          	jalr	-1314(ra) # 80206714 <eput>
    80203c3e:	7902                	ld	s2,32(sp)
    80203c40:	69e2                	ld	s3,24(sp)
    80203c42:	6a42                	ld	s4,16(sp)
    80203c44:	6aa2                	ld	s5,8(sp)
    80203c46:	b7f9                	j	80203c14 <fileclose+0x9c>

0000000080203c48 <filestat>:
filestat(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();
  struct stat st;
  
  if(f->type == FD_ENTRY){
    80203c48:	4118                	lw	a4,0(a0)
    80203c4a:	4789                	li	a5,2
    80203c4c:	04f71e63          	bne	a4,a5,80203ca8 <filestat+0x60>
{
    80203c50:	7159                	addi	sp,sp,-112
    80203c52:	f486                	sd	ra,104(sp)
    80203c54:	f0a2                	sd	s0,96(sp)
    80203c56:	eca6                	sd	s1,88(sp)
    80203c58:	e8ca                	sd	s2,80(sp)
    80203c5a:	e4ce                	sd	s3,72(sp)
    80203c5c:	1880                	addi	s0,sp,112
    80203c5e:	84aa                	mv	s1,a0
    80203c60:	892e                	mv	s2,a1
    elock(f->ep);
    80203c62:	6d08                	ld	a0,24(a0)
    80203c64:	00003097          	auipc	ra,0x3
    80203c68:	a2c080e7          	jalr	-1492(ra) # 80206690 <elock>
    estat(f->ep, &st);
    80203c6c:	f9840993          	addi	s3,s0,-104
    80203c70:	85ce                	mv	a1,s3
    80203c72:	6c88                	ld	a0,24(s1)
    80203c74:	00003097          	auipc	ra,0x3
    80203c78:	bdc080e7          	jalr	-1060(ra) # 80206850 <estat>
    eunlock(f->ep);
    80203c7c:	6c88                	ld	a0,24(s1)
    80203c7e:	00003097          	auipc	ra,0x3
    80203c82:	a48080e7          	jalr	-1464(ra) # 802066c6 <eunlock>
    // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203c86:	03800613          	li	a2,56
    80203c8a:	85ce                	mv	a1,s3
    80203c8c:	854a                	mv	a0,s2
    80203c8e:	ffffd097          	auipc	ra,0xffffd
    80203c92:	72a080e7          	jalr	1834(ra) # 802013b8 <copyout2>
    80203c96:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80203c9a:	70a6                	ld	ra,104(sp)
    80203c9c:	7406                	ld	s0,96(sp)
    80203c9e:	64e6                	ld	s1,88(sp)
    80203ca0:	6946                	ld	s2,80(sp)
    80203ca2:	69a6                	ld	s3,72(sp)
    80203ca4:	6165                	addi	sp,sp,112
    80203ca6:	8082                	ret
  return -1;
    80203ca8:	557d                	li	a0,-1
}
    80203caa:	8082                	ret

0000000080203cac <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80203cac:	7179                	addi	sp,sp,-48
    80203cae:	f406                	sd	ra,40(sp)
    80203cb0:	f022                	sd	s0,32(sp)
    80203cb2:	e84a                	sd	s2,16(sp)
    80203cb4:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80203cb6:	00854783          	lbu	a5,8(a0)
    80203cba:	cbc5                	beqz	a5,80203d6a <fileread+0xbe>
    80203cbc:	ec26                	sd	s1,24(sp)
    80203cbe:	e44e                	sd	s3,8(sp)
    80203cc0:	84aa                	mv	s1,a0
    80203cc2:	892e                	mv	s2,a1
    80203cc4:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80203cc6:	411c                	lw	a5,0(a0)
    80203cc8:	4709                	li	a4,2
    80203cca:	04e78c63          	beq	a5,a4,80203d22 <fileread+0x76>
    80203cce:	470d                	li	a4,3
    80203cd0:	02e78363          	beq	a5,a4,80203cf6 <fileread+0x4a>
    80203cd4:	4705                	li	a4,1
    80203cd6:	08e79263          	bne	a5,a4,80203d5a <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80203cda:	6908                	ld	a0,16(a0)
    80203cdc:	00000097          	auipc	ra,0x0
    80203ce0:	492080e7          	jalr	1170(ra) # 8020416e <piperead>
    80203ce4:	892a                	mv	s2,a0
        break;
    80203ce6:	64e2                	ld	s1,24(sp)
    80203ce8:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80203cea:	854a                	mv	a0,s2
    80203cec:	70a2                	ld	ra,40(sp)
    80203cee:	7402                	ld	s0,32(sp)
    80203cf0:	6942                	ld	s2,16(sp)
    80203cf2:	6145                	addi	sp,sp,48
    80203cf4:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80203cf6:	02451783          	lh	a5,36(a0)
    80203cfa:	03079693          	slli	a3,a5,0x30
    80203cfe:	92c1                	srli	a3,a3,0x30
    80203d00:	4725                	li	a4,9
    80203d02:	06d76663          	bltu	a4,a3,80203d6e <fileread+0xc2>
    80203d06:	0792                	slli	a5,a5,0x4
    80203d08:	0001c717          	auipc	a4,0x1c
    80203d0c:	6a870713          	addi	a4,a4,1704 # 802203b0 <devsw>
    80203d10:	97ba                	add	a5,a5,a4
    80203d12:	639c                	ld	a5,0(a5)
    80203d14:	c3ad                	beqz	a5,80203d76 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80203d16:	4505                	li	a0,1
    80203d18:	9782                	jalr	a5
    80203d1a:	892a                	mv	s2,a0
        break;
    80203d1c:	64e2                	ld	s1,24(sp)
    80203d1e:	69a2                	ld	s3,8(sp)
    80203d20:	b7e9                	j	80203cea <fileread+0x3e>
        elock(f->ep);
    80203d22:	6d08                	ld	a0,24(a0)
    80203d24:	00003097          	auipc	ra,0x3
    80203d28:	96c080e7          	jalr	-1684(ra) # 80206690 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80203d2c:	874e                	mv	a4,s3
    80203d2e:	5094                	lw	a3,32(s1)
    80203d30:	864a                	mv	a2,s2
    80203d32:	4585                	li	a1,1
    80203d34:	6c88                	ld	a0,24(s1)
    80203d36:	00002097          	auipc	ra,0x2
    80203d3a:	020080e7          	jalr	32(ra) # 80205d56 <eread>
    80203d3e:	892a                	mv	s2,a0
    80203d40:	00a05563          	blez	a0,80203d4a <fileread+0x9e>
            f->off += r;
    80203d44:	509c                	lw	a5,32(s1)
    80203d46:	9fa9                	addw	a5,a5,a0
    80203d48:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80203d4a:	6c88                	ld	a0,24(s1)
    80203d4c:	00003097          	auipc	ra,0x3
    80203d50:	97a080e7          	jalr	-1670(ra) # 802066c6 <eunlock>
        break;
    80203d54:	64e2                	ld	s1,24(sp)
    80203d56:	69a2                	ld	s3,8(sp)
    80203d58:	bf49                	j	80203cea <fileread+0x3e>
      panic("fileread");
    80203d5a:	00006517          	auipc	a0,0x6
    80203d5e:	db650513          	addi	a0,a0,-586 # 80209b10 <etext+0xb10>
    80203d62:	ffffc097          	auipc	ra,0xffffc
    80203d66:	3e2080e7          	jalr	994(ra) # 80200144 <panic>
    return -1;
    80203d6a:	597d                	li	s2,-1
    80203d6c:	bfbd                	j	80203cea <fileread+0x3e>
          return -1;
    80203d6e:	597d                	li	s2,-1
    80203d70:	64e2                	ld	s1,24(sp)
    80203d72:	69a2                	ld	s3,8(sp)
    80203d74:	bf9d                	j	80203cea <fileread+0x3e>
    80203d76:	597d                	li	s2,-1
    80203d78:	64e2                	ld	s1,24(sp)
    80203d7a:	69a2                	ld	s3,8(sp)
    80203d7c:	b7bd                	j	80203cea <fileread+0x3e>

0000000080203d7e <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80203d7e:	7179                	addi	sp,sp,-48
    80203d80:	f406                	sd	ra,40(sp)
    80203d82:	f022                	sd	s0,32(sp)
    80203d84:	e84a                	sd	s2,16(sp)
    80203d86:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80203d88:	00954783          	lbu	a5,9(a0)
    80203d8c:	cfdd                	beqz	a5,80203e4a <filewrite+0xcc>
    80203d8e:	ec26                	sd	s1,24(sp)
    80203d90:	e44e                	sd	s3,8(sp)
    80203d92:	84aa                	mv	s1,a0
    80203d94:	892e                	mv	s2,a1
    80203d96:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80203d98:	411c                	lw	a5,0(a0)
    80203d9a:	4705                	li	a4,1
    80203d9c:	04e78a63          	beq	a5,a4,80203df0 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80203da0:	470d                	li	a4,3
    80203da2:	06e78063          	beq	a5,a4,80203e02 <filewrite+0x84>
    80203da6:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80203da8:	4709                	li	a4,2
    80203daa:	08e79863          	bne	a5,a4,80203e3a <filewrite+0xbc>
    elock(f->ep);
    80203dae:	6d08                	ld	a0,24(a0)
    80203db0:	00003097          	auipc	ra,0x3
    80203db4:	8e0080e7          	jalr	-1824(ra) # 80206690 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203db8:	00098a1b          	sext.w	s4,s3
    80203dbc:	8752                	mv	a4,s4
    80203dbe:	5094                	lw	a3,32(s1)
    80203dc0:	864a                	mv	a2,s2
    80203dc2:	4585                	li	a1,1
    80203dc4:	6c88                	ld	a0,24(s1)
    80203dc6:	00002097          	auipc	ra,0x2
    80203dca:	09e080e7          	jalr	158(ra) # 80205e64 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80203dce:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203dd0:	05350f63          	beq	a0,s3,80203e2e <filewrite+0xb0>
    }
    eunlock(f->ep);
    80203dd4:	6c88                	ld	a0,24(s1)
    80203dd6:	00003097          	auipc	ra,0x3
    80203dda:	8f0080e7          	jalr	-1808(ra) # 802066c6 <eunlock>
    80203dde:	64e2                	ld	s1,24(sp)
    80203de0:	69a2                	ld	s3,8(sp)
    80203de2:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80203de4:	854a                	mv	a0,s2
    80203de6:	70a2                	ld	ra,40(sp)
    80203de8:	7402                	ld	s0,32(sp)
    80203dea:	6942                	ld	s2,16(sp)
    80203dec:	6145                	addi	sp,sp,48
    80203dee:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80203df0:	6908                	ld	a0,16(a0)
    80203df2:	00000097          	auipc	ra,0x0
    80203df6:	286080e7          	jalr	646(ra) # 80204078 <pipewrite>
    80203dfa:	892a                	mv	s2,a0
    80203dfc:	64e2                	ld	s1,24(sp)
    80203dfe:	69a2                	ld	s3,8(sp)
    80203e00:	b7d5                	j	80203de4 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80203e02:	02451783          	lh	a5,36(a0)
    80203e06:	03079693          	slli	a3,a5,0x30
    80203e0a:	92c1                	srli	a3,a3,0x30
    80203e0c:	4725                	li	a4,9
    80203e0e:	04d76063          	bltu	a4,a3,80203e4e <filewrite+0xd0>
    80203e12:	0792                	slli	a5,a5,0x4
    80203e14:	0001c717          	auipc	a4,0x1c
    80203e18:	59c70713          	addi	a4,a4,1436 # 802203b0 <devsw>
    80203e1c:	97ba                	add	a5,a5,a4
    80203e1e:	679c                	ld	a5,8(a5)
    80203e20:	cb9d                	beqz	a5,80203e56 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80203e22:	4505                	li	a0,1
    80203e24:	9782                	jalr	a5
    80203e26:	892a                	mv	s2,a0
    80203e28:	64e2                	ld	s1,24(sp)
    80203e2a:	69a2                	ld	s3,8(sp)
    80203e2c:	bf65                	j	80203de4 <filewrite+0x66>
      f->off += n;
    80203e2e:	509c                	lw	a5,32(s1)
    80203e30:	014787bb          	addw	a5,a5,s4
    80203e34:	d09c                	sw	a5,32(s1)
      ret = n;
    80203e36:	894e                	mv	s2,s3
    80203e38:	bf71                	j	80203dd4 <filewrite+0x56>
    panic("filewrite");
    80203e3a:	00006517          	auipc	a0,0x6
    80203e3e:	ce650513          	addi	a0,a0,-794 # 80209b20 <etext+0xb20>
    80203e42:	ffffc097          	auipc	ra,0xffffc
    80203e46:	302080e7          	jalr	770(ra) # 80200144 <panic>
    return -1;
    80203e4a:	597d                	li	s2,-1
    80203e4c:	bf61                	j	80203de4 <filewrite+0x66>
      return -1;
    80203e4e:	597d                	li	s2,-1
    80203e50:	64e2                	ld	s1,24(sp)
    80203e52:	69a2                	ld	s3,8(sp)
    80203e54:	bf41                	j	80203de4 <filewrite+0x66>
    80203e56:	597d                	li	s2,-1
    80203e58:	64e2                	ld	s1,24(sp)
    80203e5a:	69a2                	ld	s3,8(sp)
    80203e5c:	b761                	j	80203de4 <filewrite+0x66>

0000000080203e5e <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203e5e:	00854783          	lbu	a5,8(a0)
    80203e62:	cfcd                	beqz	a5,80203f1c <dirnext+0xbe>
{
    80203e64:	7141                	addi	sp,sp,-496
    80203e66:	f786                	sd	ra,488(sp)
    80203e68:	f3a2                	sd	s0,480(sp)
    80203e6a:	efa6                	sd	s1,472(sp)
    80203e6c:	ff56                	sd	s5,440(sp)
    80203e6e:	1b80                	addi	s0,sp,496
    80203e70:	84aa                	mv	s1,a0
    80203e72:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203e74:	6d18                	ld	a4,24(a0)
    80203e76:	10074783          	lbu	a5,256(a4)
    80203e7a:	8bc1                	andi	a5,a5,16
    return -1;
    80203e7c:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203e7e:	e799                	bnez	a5,80203e8c <dirnext+0x2e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80203e80:	70be                	ld	ra,488(sp)
    80203e82:	741e                	ld	s0,480(sp)
    80203e84:	64fe                	ld	s1,472(sp)
    80203e86:	7afa                	ld	s5,440(sp)
    80203e88:	617d                	addi	sp,sp,496
    80203e8a:	8082                	ret
    80203e8c:	ebca                	sd	s2,464(sp)
    80203e8e:	e7ce                	sd	s3,456(sp)
    80203e90:	e3d2                	sd	s4,448(sp)
  int count = 0;
    80203e92:	e0042e23          	sw	zero,-484(s0)
  elock(f->ep);
    80203e96:	853a                	mv	a0,a4
    80203e98:	00002097          	auipc	ra,0x2
    80203e9c:	7f8080e7          	jalr	2040(ra) # 80206690 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203ea0:	e1c40a13          	addi	s4,s0,-484
    80203ea4:	e5840993          	addi	s3,s0,-424
    80203ea8:	a801                	j	80203eb8 <dirnext+0x5a>
    f->off += count * 32;
    80203eaa:	e1c42783          	lw	a5,-484(s0)
    80203eae:	0057979b          	slliw	a5,a5,0x5
    80203eb2:	5098                	lw	a4,32(s1)
    80203eb4:	9fb9                	addw	a5,a5,a4
    80203eb6:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203eb8:	86d2                	mv	a3,s4
    80203eba:	5090                	lw	a2,32(s1)
    80203ebc:	85ce                	mv	a1,s3
    80203ebe:	6c88                	ld	a0,24(s1)
    80203ec0:	00003097          	auipc	ra,0x3
    80203ec4:	9d8080e7          	jalr	-1576(ra) # 80206898 <enext>
    80203ec8:	892a                	mv	s2,a0
    80203eca:	d165                	beqz	a0,80203eaa <dirnext+0x4c>
  eunlock(f->ep);
    80203ecc:	6c88                	ld	a0,24(s1)
    80203ece:	00002097          	auipc	ra,0x2
    80203ed2:	7f8080e7          	jalr	2040(ra) # 802066c6 <eunlock>
  if (ret == -1)
    80203ed6:	57fd                	li	a5,-1
    return 0;
    80203ed8:	4501                	li	a0,0
  if (ret == -1)
    80203eda:	04f90363          	beq	s2,a5,80203f20 <dirnext+0xc2>
  f->off += count * 32;
    80203ede:	e1c42783          	lw	a5,-484(s0)
    80203ee2:	0057979b          	slliw	a5,a5,0x5
    80203ee6:	5098                	lw	a4,32(s1)
    80203ee8:	9fb9                	addw	a5,a5,a4
    80203eea:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80203eec:	e2040493          	addi	s1,s0,-480
    80203ef0:	85a6                	mv	a1,s1
    80203ef2:	e5840513          	addi	a0,s0,-424
    80203ef6:	00003097          	auipc	ra,0x3
    80203efa:	95a080e7          	jalr	-1702(ra) # 80206850 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203efe:	03800613          	li	a2,56
    80203f02:	85a6                	mv	a1,s1
    80203f04:	8556                	mv	a0,s5
    80203f06:	ffffd097          	auipc	ra,0xffffd
    80203f0a:	4b2080e7          	jalr	1202(ra) # 802013b8 <copyout2>
  return 1;
    80203f0e:	957d                	srai	a0,a0,0x3f
    80203f10:	00156513          	ori	a0,a0,1
    80203f14:	695e                	ld	s2,464(sp)
    80203f16:	69be                	ld	s3,456(sp)
    80203f18:	6a1e                	ld	s4,448(sp)
    80203f1a:	b79d                	j	80203e80 <dirnext+0x22>
    return -1;
    80203f1c:	557d                	li	a0,-1
    80203f1e:	8082                	ret
    80203f20:	695e                	ld	s2,464(sp)
    80203f22:	69be                	ld	s3,456(sp)
    80203f24:	6a1e                	ld	s4,448(sp)
    80203f26:	bfa9                	j	80203e80 <dirnext+0x22>

0000000080203f28 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80203f28:	7179                	addi	sp,sp,-48
    80203f2a:	f406                	sd	ra,40(sp)
    80203f2c:	f022                	sd	s0,32(sp)
    80203f2e:	ec26                	sd	s1,24(sp)
    80203f30:	e052                	sd	s4,0(sp)
    80203f32:	1800                	addi	s0,sp,48
    80203f34:	84aa                	mv	s1,a0
    80203f36:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80203f38:	0005b023          	sd	zero,0(a1)
    80203f3c:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80203f40:	00000097          	auipc	ra,0x0
    80203f44:	b7c080e7          	jalr	-1156(ra) # 80203abc <filealloc>
    80203f48:	e088                	sd	a0,0(s1)
    80203f4a:	cd49                	beqz	a0,80203fe4 <pipealloc+0xbc>
    80203f4c:	00000097          	auipc	ra,0x0
    80203f50:	b70080e7          	jalr	-1168(ra) # 80203abc <filealloc>
    80203f54:	00aa3023          	sd	a0,0(s4)
    80203f58:	c141                	beqz	a0,80203fd8 <pipealloc+0xb0>
    80203f5a:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80203f5c:	ffffc097          	auipc	ra,0xffffc
    80203f60:	626080e7          	jalr	1574(ra) # 80200582 <kalloc>
    80203f64:	892a                	mv	s2,a0
    80203f66:	c13d                	beqz	a0,80203fcc <pipealloc+0xa4>
    80203f68:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80203f6a:	4985                	li	s3,1
    80203f6c:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80203f70:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80203f74:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80203f78:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80203f7c:	00006597          	auipc	a1,0x6
    80203f80:	a4458593          	addi	a1,a1,-1468 # 802099c0 <etext+0x9c0>
    80203f84:	ffffc097          	auipc	ra,0xffffc
    80203f88:	726080e7          	jalr	1830(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80203f8c:	609c                	ld	a5,0(s1)
    80203f8e:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80203f92:	609c                	ld	a5,0(s1)
    80203f94:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80203f98:	609c                	ld	a5,0(s1)
    80203f9a:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80203f9e:	609c                	ld	a5,0(s1)
    80203fa0:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80203fa4:	000a3783          	ld	a5,0(s4)
    80203fa8:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80203fac:	000a3783          	ld	a5,0(s4)
    80203fb0:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80203fb4:	000a3783          	ld	a5,0(s4)
    80203fb8:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80203fbc:	000a3783          	ld	a5,0(s4)
    80203fc0:	0127b823          	sd	s2,16(a5)
  return 0;
    80203fc4:	4501                	li	a0,0
    80203fc6:	6942                	ld	s2,16(sp)
    80203fc8:	69a2                	ld	s3,8(sp)
    80203fca:	a03d                	j	80203ff8 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80203fcc:	6088                	ld	a0,0(s1)
    80203fce:	c119                	beqz	a0,80203fd4 <pipealloc+0xac>
    80203fd0:	6942                	ld	s2,16(sp)
    80203fd2:	a029                	j	80203fdc <pipealloc+0xb4>
    80203fd4:	6942                	ld	s2,16(sp)
    80203fd6:	a039                	j	80203fe4 <pipealloc+0xbc>
    80203fd8:	6088                	ld	a0,0(s1)
    80203fda:	c50d                	beqz	a0,80204004 <pipealloc+0xdc>
    fileclose(*f0);
    80203fdc:	00000097          	auipc	ra,0x0
    80203fe0:	b9c080e7          	jalr	-1124(ra) # 80203b78 <fileclose>
  if(*f1)
    80203fe4:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80203fe8:	557d                	li	a0,-1
  if(*f1)
    80203fea:	c799                	beqz	a5,80203ff8 <pipealloc+0xd0>
    fileclose(*f1);
    80203fec:	853e                	mv	a0,a5
    80203fee:	00000097          	auipc	ra,0x0
    80203ff2:	b8a080e7          	jalr	-1142(ra) # 80203b78 <fileclose>
  return -1;
    80203ff6:	557d                	li	a0,-1
}
    80203ff8:	70a2                	ld	ra,40(sp)
    80203ffa:	7402                	ld	s0,32(sp)
    80203ffc:	64e2                	ld	s1,24(sp)
    80203ffe:	6a02                	ld	s4,0(sp)
    80204000:	6145                	addi	sp,sp,48
    80204002:	8082                	ret
  return -1;
    80204004:	557d                	li	a0,-1
    80204006:	bfcd                	j	80203ff8 <pipealloc+0xd0>

0000000080204008 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80204008:	1101                	addi	sp,sp,-32
    8020400a:	ec06                	sd	ra,24(sp)
    8020400c:	e822                	sd	s0,16(sp)
    8020400e:	e426                	sd	s1,8(sp)
    80204010:	e04a                	sd	s2,0(sp)
    80204012:	1000                	addi	s0,sp,32
    80204014:	84aa                	mv	s1,a0
    80204016:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80204018:	ffffc097          	auipc	ra,0xffffc
    8020401c:	6d6080e7          	jalr	1750(ra) # 802006ee <acquire>
  if(writable){
    80204020:	02090d63          	beqz	s2,8020405a <pipeclose+0x52>
    pi->writeopen = 0;
    80204024:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80204028:	21848513          	addi	a0,s1,536
    8020402c:	ffffe097          	auipc	ra,0xffffe
    80204030:	47e080e7          	jalr	1150(ra) # 802024aa <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    80204034:	2204b783          	ld	a5,544(s1)
    80204038:	eb95                	bnez	a5,8020406c <pipeclose+0x64>
    release(&pi->lock);
    8020403a:	8526                	mv	a0,s1
    8020403c:	ffffc097          	auipc	ra,0xffffc
    80204040:	706080e7          	jalr	1798(ra) # 80200742 <release>
    kfree((char*)pi);
    80204044:	8526                	mv	a0,s1
    80204046:	ffffc097          	auipc	ra,0xffffc
    8020404a:	422080e7          	jalr	1058(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    8020404e:	60e2                	ld	ra,24(sp)
    80204050:	6442                	ld	s0,16(sp)
    80204052:	64a2                	ld	s1,8(sp)
    80204054:	6902                	ld	s2,0(sp)
    80204056:	6105                	addi	sp,sp,32
    80204058:	8082                	ret
    pi->readopen = 0;
    8020405a:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    8020405e:	21c48513          	addi	a0,s1,540
    80204062:	ffffe097          	auipc	ra,0xffffe
    80204066:	448080e7          	jalr	1096(ra) # 802024aa <wakeup>
    8020406a:	b7e9                	j	80204034 <pipeclose+0x2c>
    release(&pi->lock);
    8020406c:	8526                	mv	a0,s1
    8020406e:	ffffc097          	auipc	ra,0xffffc
    80204072:	6d4080e7          	jalr	1748(ra) # 80200742 <release>
}
    80204076:	bfe1                	j	8020404e <pipeclose+0x46>

0000000080204078 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204078:	711d                	addi	sp,sp,-96
    8020407a:	ec86                	sd	ra,88(sp)
    8020407c:	e8a2                	sd	s0,80(sp)
    8020407e:	e4a6                	sd	s1,72(sp)
    80204080:	e0ca                	sd	s2,64(sp)
    80204082:	fc4e                	sd	s3,56(sp)
    80204084:	f852                	sd	s4,48(sp)
    80204086:	f456                	sd	s5,40(sp)
    80204088:	f05a                	sd	s6,32(sp)
    8020408a:	ec5e                	sd	s7,24(sp)
    8020408c:	1080                	addi	s0,sp,96
    8020408e:	84aa                	mv	s1,a0
    80204090:	8b2e                	mv	s6,a1
    80204092:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204094:	ffffe097          	auipc	ra,0xffffe
    80204098:	9fa080e7          	jalr	-1542(ra) # 80201a8e <myproc>
    8020409c:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020409e:	8526                	mv	a0,s1
    802040a0:	ffffc097          	auipc	ra,0xffffc
    802040a4:	64e080e7          	jalr	1614(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    802040a8:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    802040aa:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    802040ae:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    802040b2:	09505063          	blez	s5,80204132 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802040b6:	2184a783          	lw	a5,536(s1)
    802040ba:	21c4a703          	lw	a4,540(s1)
    802040be:	2007879b          	addiw	a5,a5,512
    802040c2:	02f71b63          	bne	a4,a5,802040f8 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    802040c6:	2204a783          	lw	a5,544(s1)
    802040ca:	c3c1                	beqz	a5,8020414a <pipewrite+0xd2>
    802040cc:	03092783          	lw	a5,48(s2)
    802040d0:	efad                	bnez	a5,8020414a <pipewrite+0xd2>
      wakeup(&pi->nread);
    802040d2:	8552                	mv	a0,s4
    802040d4:	ffffe097          	auipc	ra,0xffffe
    802040d8:	3d6080e7          	jalr	982(ra) # 802024aa <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    802040dc:	85a6                	mv	a1,s1
    802040de:	854e                	mv	a0,s3
    802040e0:	ffffe097          	auipc	ra,0xffffe
    802040e4:	24e080e7          	jalr	590(ra) # 8020232e <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802040e8:	2184a783          	lw	a5,536(s1)
    802040ec:	21c4a703          	lw	a4,540(s1)
    802040f0:	2007879b          	addiw	a5,a5,512
    802040f4:	fcf709e3          	beq	a4,a5,802040c6 <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    802040f8:	4605                	li	a2,1
    802040fa:	85da                	mv	a1,s6
    802040fc:	faf40513          	addi	a0,s0,-81
    80204100:	ffffd097          	auipc	ra,0xffffd
    80204104:	398080e7          	jalr	920(ra) # 80201498 <copyin2>
    80204108:	57fd                	li	a5,-1
    8020410a:	02f50463          	beq	a0,a5,80204132 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    8020410e:	21c4a783          	lw	a5,540(s1)
    80204112:	0017871b          	addiw	a4,a5,1
    80204116:	20e4ae23          	sw	a4,540(s1)
    8020411a:	1ff7f793          	andi	a5,a5,511
    8020411e:	97a6                	add	a5,a5,s1
    80204120:	faf44703          	lbu	a4,-81(s0)
    80204124:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80204128:	2b85                	addiw	s7,s7,1
    8020412a:	0b05                	addi	s6,s6,1
    8020412c:	f97a95e3          	bne	s5,s7,802040b6 <pipewrite+0x3e>
    80204130:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80204132:	21848513          	addi	a0,s1,536
    80204136:	ffffe097          	auipc	ra,0xffffe
    8020413a:	374080e7          	jalr	884(ra) # 802024aa <wakeup>
  release(&pi->lock);
    8020413e:	8526                	mv	a0,s1
    80204140:	ffffc097          	auipc	ra,0xffffc
    80204144:	602080e7          	jalr	1538(ra) # 80200742 <release>
  return i;
    80204148:	a039                	j	80204156 <pipewrite+0xde>
        release(&pi->lock);
    8020414a:	8526                	mv	a0,s1
    8020414c:	ffffc097          	auipc	ra,0xffffc
    80204150:	5f6080e7          	jalr	1526(ra) # 80200742 <release>
        return -1;
    80204154:	5bfd                	li	s7,-1
}
    80204156:	855e                	mv	a0,s7
    80204158:	60e6                	ld	ra,88(sp)
    8020415a:	6446                	ld	s0,80(sp)
    8020415c:	64a6                	ld	s1,72(sp)
    8020415e:	6906                	ld	s2,64(sp)
    80204160:	79e2                	ld	s3,56(sp)
    80204162:	7a42                	ld	s4,48(sp)
    80204164:	7aa2                	ld	s5,40(sp)
    80204166:	7b02                	ld	s6,32(sp)
    80204168:	6be2                	ld	s7,24(sp)
    8020416a:	6125                	addi	sp,sp,96
    8020416c:	8082                	ret

000000008020416e <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    8020416e:	715d                	addi	sp,sp,-80
    80204170:	e486                	sd	ra,72(sp)
    80204172:	e0a2                	sd	s0,64(sp)
    80204174:	fc26                	sd	s1,56(sp)
    80204176:	f84a                	sd	s2,48(sp)
    80204178:	f44e                	sd	s3,40(sp)
    8020417a:	f052                	sd	s4,32(sp)
    8020417c:	ec56                	sd	s5,24(sp)
    8020417e:	0880                	addi	s0,sp,80
    80204180:	84aa                	mv	s1,a0
    80204182:	892e                	mv	s2,a1
    80204184:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204186:	ffffe097          	auipc	ra,0xffffe
    8020418a:	908080e7          	jalr	-1784(ra) # 80201a8e <myproc>
    8020418e:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204190:	8526                	mv	a0,s1
    80204192:	ffffc097          	auipc	ra,0xffffc
    80204196:	55c080e7          	jalr	1372(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020419a:	2184a703          	lw	a4,536(s1)
    8020419e:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    802041a2:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    802041a6:	02f71663          	bne	a4,a5,802041d2 <piperead+0x64>
    802041aa:	2244a783          	lw	a5,548(s1)
    802041ae:	cb9d                	beqz	a5,802041e4 <piperead+0x76>
    if(pr->killed){
    802041b0:	0309a783          	lw	a5,48(s3)
    802041b4:	e38d                	bnez	a5,802041d6 <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    802041b6:	85a6                	mv	a1,s1
    802041b8:	8556                	mv	a0,s5
    802041ba:	ffffe097          	auipc	ra,0xffffe
    802041be:	174080e7          	jalr	372(ra) # 8020232e <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    802041c2:	2184a703          	lw	a4,536(s1)
    802041c6:	21c4a783          	lw	a5,540(s1)
    802041ca:	fef700e3          	beq	a4,a5,802041aa <piperead+0x3c>
    802041ce:	e85a                	sd	s6,16(sp)
    802041d0:	a819                	j	802041e6 <piperead+0x78>
    802041d2:	e85a                	sd	s6,16(sp)
    802041d4:	a809                	j	802041e6 <piperead+0x78>
      release(&pi->lock);
    802041d6:	8526                	mv	a0,s1
    802041d8:	ffffc097          	auipc	ra,0xffffc
    802041dc:	56a080e7          	jalr	1386(ra) # 80200742 <release>
      return -1;
    802041e0:	59fd                	li	s3,-1
    802041e2:	a09d                	j	80204248 <piperead+0xda>
    802041e4:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802041e6:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    802041e8:	fbf40b13          	addi	s6,s0,-65
    802041ec:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802041ee:	05405163          	blez	s4,80204230 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    802041f2:	2184a783          	lw	a5,536(s1)
    802041f6:	21c4a703          	lw	a4,540(s1)
    802041fa:	02f70b63          	beq	a4,a5,80204230 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    802041fe:	0017871b          	addiw	a4,a5,1
    80204202:	20e4ac23          	sw	a4,536(s1)
    80204206:	1ff7f793          	andi	a5,a5,511
    8020420a:	97a6                	add	a5,a5,s1
    8020420c:	0187c783          	lbu	a5,24(a5)
    80204210:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204214:	4605                	li	a2,1
    80204216:	85da                	mv	a1,s6
    80204218:	854a                	mv	a0,s2
    8020421a:	ffffd097          	auipc	ra,0xffffd
    8020421e:	19e080e7          	jalr	414(ra) # 802013b8 <copyout2>
    80204222:	01550763          	beq	a0,s5,80204230 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204226:	2985                	addiw	s3,s3,1
    80204228:	0905                	addi	s2,s2,1
    8020422a:	fd3a14e3          	bne	s4,s3,802041f2 <piperead+0x84>
    8020422e:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204230:	21c48513          	addi	a0,s1,540
    80204234:	ffffe097          	auipc	ra,0xffffe
    80204238:	276080e7          	jalr	630(ra) # 802024aa <wakeup>
  release(&pi->lock);
    8020423c:	8526                	mv	a0,s1
    8020423e:	ffffc097          	auipc	ra,0xffffc
    80204242:	504080e7          	jalr	1284(ra) # 80200742 <release>
    80204246:	6b42                	ld	s6,16(sp)
  return i;
}
    80204248:	854e                	mv	a0,s3
    8020424a:	60a6                	ld	ra,72(sp)
    8020424c:	6406                	ld	s0,64(sp)
    8020424e:	74e2                	ld	s1,56(sp)
    80204250:	7942                	ld	s2,48(sp)
    80204252:	79a2                	ld	s3,40(sp)
    80204254:	7a02                	ld	s4,32(sp)
    80204256:	6ae2                	ld	s5,24(sp)
    80204258:	6161                	addi	sp,sp,80
    8020425a:	8082                	ret

000000008020425c <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    8020425c:	de010113          	addi	sp,sp,-544
    80204260:	20113c23          	sd	ra,536(sp)
    80204264:	20813823          	sd	s0,528(sp)
    80204268:	20913423          	sd	s1,520(sp)
    8020426c:	21213023          	sd	s2,512(sp)
    80204270:	1400                	addi	s0,sp,544
    80204272:	892a                	mv	s2,a0
    80204274:	dea43423          	sd	a0,-536(s0)
    80204278:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    8020427c:	ffffe097          	auipc	ra,0xffffe
    80204280:	812080e7          	jalr	-2030(ra) # 80201a8e <myproc>
    80204284:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204286:	ffffc097          	auipc	ra,0xffffc
    8020428a:	2fc080e7          	jalr	764(ra) # 80200582 <kalloc>
    8020428e:	3c050e63          	beqz	a0,8020466a <exec+0x40e>
    80204292:	ffce                	sd	s3,504(sp)
    80204294:	f3da                	sd	s6,480(sp)
    80204296:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204298:	6605                	lui	a2,0x1
    8020429a:	6cac                	ld	a1,88(s1)
    8020429c:	ffffc097          	auipc	ra,0xffffc
    802042a0:	54a080e7          	jalr	1354(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    802042a4:	000b3023          	sd	zero,0(s6)
    802042a8:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    802042ac:	854a                	mv	a0,s2
    802042ae:	00003097          	auipc	ra,0x3
    802042b2:	c22080e7          	jalr	-990(ra) # 80206ed0 <ename>
    802042b6:	89aa                	mv	s3,a0
    802042b8:	3c050063          	beqz	a0,80204678 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    802042bc:	00002097          	auipc	ra,0x2
    802042c0:	3d4080e7          	jalr	980(ra) # 80206690 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    802042c4:	04000713          	li	a4,64
    802042c8:	4681                	li	a3,0
    802042ca:	e4840613          	addi	a2,s0,-440
    802042ce:	4581                	li	a1,0
    802042d0:	854e                	mv	a0,s3
    802042d2:	00002097          	auipc	ra,0x2
    802042d6:	a84080e7          	jalr	-1404(ra) # 80205d56 <eread>
    802042da:	04000793          	li	a5,64
    802042de:	00f51a63          	bne	a0,a5,802042f2 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    802042e2:	e4842703          	lw	a4,-440(s0)
    802042e6:	464c47b7          	lui	a5,0x464c4
    802042ea:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    802042ee:	00f70963          	beq	a4,a5,80204300 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    802042f2:	4581                	li	a1,0
    802042f4:	855a                	mv	a0,s6
    802042f6:	ffffd097          	auipc	ra,0xffffd
    802042fa:	3ce080e7          	jalr	974(ra) # 802016c4 <kvmfree>
  if(ep){
    802042fe:	a60d                	j	80204620 <exec+0x3c4>
    80204300:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204302:	8526                	mv	a0,s1
    80204304:	ffffe097          	auipc	ra,0xffffe
    80204308:	86e080e7          	jalr	-1938(ra) # 80201b72 <proc_pagetable>
    8020430c:	8baa                	mv	s7,a0
    8020430e:	36050363          	beqz	a0,80204674 <exec+0x418>
    80204312:	fbd2                	sd	s4,496(sp)
    80204314:	f7d6                	sd	s5,488(sp)
    80204316:	ebe2                	sd	s8,464(sp)
    80204318:	e7e6                	sd	s9,456(sp)
    8020431a:	e3ea                	sd	s10,448(sp)
    8020431c:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    8020431e:	e6842783          	lw	a5,-408(s0)
    80204322:	e8045703          	lhu	a4,-384(s0)
    80204326:	10070663          	beqz	a4,80204432 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    8020432a:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    8020432c:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    8020432e:	e1040713          	addi	a4,s0,-496
    80204332:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204336:	6d05                	lui	s10,0x1
    80204338:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    8020433c:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    80204340:	6a85                	lui	s5,0x1
    80204342:	a885                	j	802043b2 <exec+0x156>
      panic("loadseg: address should exist");
    80204344:	00005517          	auipc	a0,0x5
    80204348:	7ec50513          	addi	a0,a0,2028 # 80209b30 <etext+0xb30>
    8020434c:	ffffc097          	auipc	ra,0xffffc
    80204350:	df8080e7          	jalr	-520(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204354:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204356:	8726                	mv	a4,s1
    80204358:	012c86bb          	addw	a3,s9,s2
    8020435c:	4581                	li	a1,0
    8020435e:	854e                	mv	a0,s3
    80204360:	00002097          	auipc	ra,0x2
    80204364:	9f6080e7          	jalr	-1546(ra) # 80205d56 <eread>
    80204368:	2501                	sext.w	a0,a0
    8020436a:	28a49463          	bne	s1,a0,802045f2 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    8020436e:	012a893b          	addw	s2,s5,s2
    80204372:	03497563          	bgeu	s2,s4,8020439c <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204376:	02091593          	slli	a1,s2,0x20
    8020437a:	9181                	srli	a1,a1,0x20
    8020437c:	95e2                	add	a1,a1,s8
    8020437e:	855e                	mv	a0,s7
    80204380:	ffffd097          	auipc	ra,0xffffd
    80204384:	84e080e7          	jalr	-1970(ra) # 80200bce <walkaddr>
    80204388:	862a                	mv	a2,a0
    if(pa == NULL)
    8020438a:	dd4d                	beqz	a0,80204344 <exec+0xe8>
    if(sz - i < PGSIZE)
    8020438c:	412a04bb          	subw	s1,s4,s2
    80204390:	0004879b          	sext.w	a5,s1
    80204394:	fcfd70e3          	bgeu	s10,a5,80204354 <exec+0xf8>
    80204398:	84d6                	mv	s1,s5
    8020439a:	bf6d                	j	80204354 <exec+0xf8>
    sz = sz1;
    8020439c:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802043a0:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    802043a2:	e0843783          	ld	a5,-504(s0)
    802043a6:	0387879b          	addiw	a5,a5,56
    802043aa:	e8045703          	lhu	a4,-384(s0)
    802043ae:	08edd363          	bge	s11,a4,80204434 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802043b2:	2781                	sext.w	a5,a5
    802043b4:	e0f43423          	sd	a5,-504(s0)
    802043b8:	03800713          	li	a4,56
    802043bc:	86be                	mv	a3,a5
    802043be:	df043603          	ld	a2,-528(s0)
    802043c2:	4581                	li	a1,0
    802043c4:	854e                	mv	a0,s3
    802043c6:	00002097          	auipc	ra,0x2
    802043ca:	990080e7          	jalr	-1648(ra) # 80205d56 <eread>
    802043ce:	03800793          	li	a5,56
    802043d2:	20f51e63          	bne	a0,a5,802045ee <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    802043d6:	e1042783          	lw	a5,-496(s0)
    802043da:	4705                	li	a4,1
    802043dc:	fce792e3          	bne	a5,a4,802043a0 <exec+0x144>
    if(ph.memsz < ph.filesz)
    802043e0:	e3843683          	ld	a3,-456(s0)
    802043e4:	e3043783          	ld	a5,-464(s0)
    802043e8:	26f6e463          	bltu	a3,a5,80204650 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    802043ec:	e2043783          	ld	a5,-480(s0)
    802043f0:	96be                	add	a3,a3,a5
    802043f2:	26f6e263          	bltu	a3,a5,80204656 <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    802043f6:	8626                	mv	a2,s1
    802043f8:	85da                	mv	a1,s6
    802043fa:	855e                	mv	a0,s7
    802043fc:	ffffd097          	auipc	ra,0xffffd
    80204400:	c42080e7          	jalr	-958(ra) # 8020103e <uvmalloc>
    80204404:	e0a43023          	sd	a0,-512(s0)
    80204408:	24050a63          	beqz	a0,8020465c <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    8020440c:	e2043c03          	ld	s8,-480(s0)
    80204410:	de043783          	ld	a5,-544(s0)
    80204414:	00fc77b3          	and	a5,s8,a5
    80204418:	1c079d63          	bnez	a5,802045f2 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    8020441c:	e1842c83          	lw	s9,-488(s0)
    80204420:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204424:	000a0463          	beqz	s4,8020442c <exec+0x1d0>
    80204428:	4901                	li	s2,0
    8020442a:	b7b1                	j	80204376 <exec+0x11a>
    sz = sz1;
    8020442c:	e0043483          	ld	s1,-512(s0)
    80204430:	bf85                	j	802043a0 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204432:	4481                	li	s1,0
  eunlock(ep);
    80204434:	854e                	mv	a0,s3
    80204436:	00002097          	auipc	ra,0x2
    8020443a:	290080e7          	jalr	656(ra) # 802066c6 <eunlock>
  eput(ep);
    8020443e:	854e                	mv	a0,s3
    80204440:	00002097          	auipc	ra,0x2
    80204444:	2d4080e7          	jalr	724(ra) # 80206714 <eput>
  p = myproc();
    80204448:	ffffd097          	auipc	ra,0xffffd
    8020444c:	646080e7          	jalr	1606(ra) # 80201a8e <myproc>
    80204450:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204452:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204456:	6985                	lui	s3,0x1
    80204458:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    8020445a:	99a6                	add	s3,s3,s1
    8020445c:	77fd                	lui	a5,0xfffff
    8020445e:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204462:	6689                	lui	a3,0x2
    80204464:	96ce                	add	a3,a3,s3
    80204466:	864e                	mv	a2,s3
    80204468:	85da                	mv	a1,s6
    8020446a:	855e                	mv	a0,s7
    8020446c:	ffffd097          	auipc	ra,0xffffd
    80204470:	bd2080e7          	jalr	-1070(ra) # 8020103e <uvmalloc>
    80204474:	892a                	mv	s2,a0
    80204476:	e0a43023          	sd	a0,-512(s0)
    8020447a:	e509                	bnez	a0,80204484 <exec+0x228>
  if(pagetable)
    8020447c:	e1343023          	sd	s3,-512(s0)
    80204480:	4981                	li	s3,0
    80204482:	aa85                	j	802045f2 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204484:	75f9                	lui	a1,0xffffe
    80204486:	95aa                	add	a1,a1,a0
    80204488:	855e                	mv	a0,s7
    8020448a:	ffffd097          	auipc	ra,0xffffd
    8020448e:	e70080e7          	jalr	-400(ra) # 802012fa <uvmclear>
  stackbase = sp - PGSIZE;
    80204492:	7c7d                	lui	s8,0xfffff
    80204494:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204496:	df843783          	ld	a5,-520(s0)
    8020449a:	6388                	ld	a0,0(a5)
    8020449c:	c52d                	beqz	a0,80204506 <exec+0x2aa>
    8020449e:	e8840993          	addi	s3,s0,-376
    802044a2:	f8840c93          	addi	s9,s0,-120
    802044a6:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    802044a8:	ffffc097          	auipc	ra,0xffffc
    802044ac:	45e080e7          	jalr	1118(ra) # 80200906 <strlen>
    802044b0:	0015079b          	addiw	a5,a0,1
    802044b4:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    802044b8:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    802044bc:	1b896363          	bltu	s2,s8,80204662 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    802044c0:	df843d83          	ld	s11,-520(s0)
    802044c4:	000dba03          	ld	s4,0(s11)
    802044c8:	8552                	mv	a0,s4
    802044ca:	ffffc097          	auipc	ra,0xffffc
    802044ce:	43c080e7          	jalr	1084(ra) # 80200906 <strlen>
    802044d2:	0015069b          	addiw	a3,a0,1
    802044d6:	8652                	mv	a2,s4
    802044d8:	85ca                	mv	a1,s2
    802044da:	855e                	mv	a0,s7
    802044dc:	ffffd097          	auipc	ra,0xffffd
    802044e0:	e50080e7          	jalr	-432(ra) # 8020132c <copyout>
    802044e4:	18054163          	bltz	a0,80204666 <exec+0x40a>
    ustack[argc] = sp;
    802044e8:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    802044ec:	0485                	addi	s1,s1,1
    802044ee:	008d8793          	addi	a5,s11,8
    802044f2:	def43c23          	sd	a5,-520(s0)
    802044f6:	008db503          	ld	a0,8(s11)
    802044fa:	c909                	beqz	a0,8020450c <exec+0x2b0>
    if(argc >= MAXARG)
    802044fc:	09a1                	addi	s3,s3,8
    802044fe:	fb9995e3          	bne	s3,s9,802044a8 <exec+0x24c>
  ep = 0;
    80204502:	4981                	li	s3,0
    80204504:	a0fd                	j	802045f2 <exec+0x396>
  sp = sz;
    80204506:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    8020450a:	4481                	li	s1,0
  ustack[argc] = 0;
    8020450c:	00349793          	slli	a5,s1,0x3
    80204510:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdd5f90>
    80204514:	97a2                	add	a5,a5,s0
    80204516:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    8020451a:	00148693          	addi	a3,s1,1
    8020451e:	068e                	slli	a3,a3,0x3
    80204520:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204524:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80204528:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    8020452c:	f58968e3          	bltu	s2,s8,8020447c <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204530:	e8840613          	addi	a2,s0,-376
    80204534:	85ca                	mv	a1,s2
    80204536:	855e                	mv	a0,s7
    80204538:	ffffd097          	auipc	ra,0xffffd
    8020453c:	df4080e7          	jalr	-524(ra) # 8020132c <copyout>
    80204540:	12054763          	bltz	a0,8020466e <exec+0x412>
  p->trapframe->a1 = sp;
    80204544:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80204548:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    8020454c:	de843783          	ld	a5,-536(s0)
    80204550:	0007c703          	lbu	a4,0(a5)
    80204554:	cf11                	beqz	a4,80204570 <exec+0x314>
    80204556:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204558:	02f00693          	li	a3,47
    8020455c:	a039                	j	8020456a <exec+0x30e>
      last = s+1;
    8020455e:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    80204562:	0785                	addi	a5,a5,1
    80204564:	fff7c703          	lbu	a4,-1(a5)
    80204568:	c701                	beqz	a4,80204570 <exec+0x314>
    if(*s == '/')
    8020456a:	fed71ce3          	bne	a4,a3,80204562 <exec+0x306>
    8020456e:	bfc5                	j	8020455e <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80204570:	4641                	li	a2,16
    80204572:	de843583          	ld	a1,-536(s0)
    80204576:	160a8513          	addi	a0,s5,352
    8020457a:	ffffc097          	auipc	ra,0xffffc
    8020457e:	35a080e7          	jalr	858(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204582:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204586:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    8020458a:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    8020458e:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204592:	e0043783          	ld	a5,-512(s0)
    80204596:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    8020459a:	060ab783          	ld	a5,96(s5)
    8020459e:	e6043703          	ld	a4,-416(s0)
    802045a2:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    802045a4:	060ab783          	ld	a5,96(s5)
    802045a8:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    802045ac:	85ea                	mv	a1,s10
    802045ae:	ffffd097          	auipc	ra,0xffffd
    802045b2:	660080e7          	jalr	1632(ra) # 80201c0e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    802045b6:	058ab783          	ld	a5,88(s5)
    802045ba:	83b1                	srli	a5,a5,0xc
    802045bc:	577d                	li	a4,-1
    802045be:	177e                	slli	a4,a4,0x3f
    802045c0:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    802045c2:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802045c6:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    802045ca:	4581                	li	a1,0
    802045cc:	854e                	mv	a0,s3
    802045ce:	ffffd097          	auipc	ra,0xffffd
    802045d2:	0f6080e7          	jalr	246(ra) # 802016c4 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    802045d6:	0004851b          	sext.w	a0,s1
    802045da:	79fe                	ld	s3,504(sp)
    802045dc:	7a5e                	ld	s4,496(sp)
    802045de:	7abe                	ld	s5,488(sp)
    802045e0:	7b1e                	ld	s6,480(sp)
    802045e2:	6bfe                	ld	s7,472(sp)
    802045e4:	6c5e                	ld	s8,464(sp)
    802045e6:	6cbe                	ld	s9,456(sp)
    802045e8:	6d1e                	ld	s10,448(sp)
    802045ea:	7dfa                	ld	s11,440(sp)
    802045ec:	a0b9                	j	8020463a <exec+0x3de>
    802045ee:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    802045f2:	e0043583          	ld	a1,-512(s0)
    802045f6:	855e                	mv	a0,s7
    802045f8:	ffffd097          	auipc	ra,0xffffd
    802045fc:	616080e7          	jalr	1558(ra) # 80201c0e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204600:	4581                	li	a1,0
    80204602:	855a                	mv	a0,s6
    80204604:	ffffd097          	auipc	ra,0xffffd
    80204608:	0c0080e7          	jalr	192(ra) # 802016c4 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    8020460c:	557d                	li	a0,-1
  if(ep){
    8020460e:	06098f63          	beqz	s3,8020468c <exec+0x430>
    80204612:	7a5e                	ld	s4,496(sp)
    80204614:	7abe                	ld	s5,488(sp)
    80204616:	6bfe                	ld	s7,472(sp)
    80204618:	6c5e                	ld	s8,464(sp)
    8020461a:	6cbe                	ld	s9,456(sp)
    8020461c:	6d1e                	ld	s10,448(sp)
    8020461e:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80204620:	854e                	mv	a0,s3
    80204622:	00002097          	auipc	ra,0x2
    80204626:	0a4080e7          	jalr	164(ra) # 802066c6 <eunlock>
    eput(ep);
    8020462a:	854e                	mv	a0,s3
    8020462c:	00002097          	auipc	ra,0x2
    80204630:	0e8080e7          	jalr	232(ra) # 80206714 <eput>
  return -1;
    80204634:	557d                	li	a0,-1
    80204636:	79fe                	ld	s3,504(sp)
    80204638:	7b1e                	ld	s6,480(sp)
}
    8020463a:	21813083          	ld	ra,536(sp)
    8020463e:	21013403          	ld	s0,528(sp)
    80204642:	20813483          	ld	s1,520(sp)
    80204646:	20013903          	ld	s2,512(sp)
    8020464a:	22010113          	addi	sp,sp,544
    8020464e:	8082                	ret
    80204650:	e0943023          	sd	s1,-512(s0)
    80204654:	bf79                	j	802045f2 <exec+0x396>
    80204656:	e0943023          	sd	s1,-512(s0)
    8020465a:	bf61                	j	802045f2 <exec+0x396>
    8020465c:	e0943023          	sd	s1,-512(s0)
    80204660:	bf49                	j	802045f2 <exec+0x396>
  ep = 0;
    80204662:	4981                	li	s3,0
    80204664:	b779                	j	802045f2 <exec+0x396>
    80204666:	4981                	li	s3,0
  if(pagetable)
    80204668:	b769                	j	802045f2 <exec+0x396>
    return -1;
    8020466a:	557d                	li	a0,-1
    8020466c:	b7f9                	j	8020463a <exec+0x3de>
  sz = sz1;
    8020466e:	e0043983          	ld	s3,-512(s0)
    80204672:	b529                	j	8020447c <exec+0x220>
    80204674:	6bfe                	ld	s7,472(sp)
    80204676:	b9b5                	j	802042f2 <exec+0x96>
    kvmfree(kpagetable, 0);
    80204678:	4581                	li	a1,0
    8020467a:	855a                	mv	a0,s6
    8020467c:	ffffd097          	auipc	ra,0xffffd
    80204680:	048080e7          	jalr	72(ra) # 802016c4 <kvmfree>
  return -1;
    80204684:	557d                	li	a0,-1
    80204686:	79fe                	ld	s3,504(sp)
    80204688:	7b1e                	ld	s6,480(sp)
    8020468a:	bf45                	j	8020463a <exec+0x3de>
    8020468c:	79fe                	ld	s3,504(sp)
    8020468e:	7a5e                	ld	s4,496(sp)
    80204690:	7abe                	ld	s5,488(sp)
    80204692:	7b1e                	ld	s6,480(sp)
    80204694:	6bfe                	ld	s7,472(sp)
    80204696:	6c5e                	ld	s8,464(sp)
    80204698:	6cbe                	ld	s9,456(sp)
    8020469a:	6d1e                	ld	s10,448(sp)
    8020469c:	7dfa                	ld	s11,440(sp)
    8020469e:	bf71                	j	8020463a <exec+0x3de>

00000000802046a0 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    802046a0:	7179                	addi	sp,sp,-48
    802046a2:	f406                	sd	ra,40(sp)
    802046a4:	f022                	sd	s0,32(sp)
    802046a6:	ec26                	sd	s1,24(sp)
    802046a8:	e84a                	sd	s2,16(sp)
    802046aa:	1800                	addi	s0,sp,48
    802046ac:	892e                	mv	s2,a1
    802046ae:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    802046b0:	fdc40593          	addi	a1,s0,-36
    802046b4:	fffff097          	auipc	ra,0xfffff
    802046b8:	89e080e7          	jalr	-1890(ra) # 80202f52 <argint>
    802046bc:	04054063          	bltz	a0,802046fc <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    802046c0:	fdc42703          	lw	a4,-36(s0)
    802046c4:	47bd                	li	a5,15
    802046c6:	02e7ed63          	bltu	a5,a4,80204700 <argfd+0x60>
    802046ca:	ffffd097          	auipc	ra,0xffffd
    802046ce:	3c4080e7          	jalr	964(ra) # 80201a8e <myproc>
    802046d2:	fdc42703          	lw	a4,-36(s0)
    802046d6:	01a70793          	addi	a5,a4,26
    802046da:	078e                	slli	a5,a5,0x3
    802046dc:	953e                	add	a0,a0,a5
    802046de:	651c                	ld	a5,8(a0)
    802046e0:	c395                	beqz	a5,80204704 <argfd+0x64>
    return -1;
  if(pfd)
    802046e2:	00090463          	beqz	s2,802046ea <argfd+0x4a>
    *pfd = fd;
    802046e6:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    802046ea:	4501                	li	a0,0
  if(pf)
    802046ec:	c091                	beqz	s1,802046f0 <argfd+0x50>
    *pf = f;
    802046ee:	e09c                	sd	a5,0(s1)
}
    802046f0:	70a2                	ld	ra,40(sp)
    802046f2:	7402                	ld	s0,32(sp)
    802046f4:	64e2                	ld	s1,24(sp)
    802046f6:	6942                	ld	s2,16(sp)
    802046f8:	6145                	addi	sp,sp,48
    802046fa:	8082                	ret
    return -1;
    802046fc:	557d                	li	a0,-1
    802046fe:	bfcd                	j	802046f0 <argfd+0x50>
    return -1;
    80204700:	557d                	li	a0,-1
    80204702:	b7fd                	j	802046f0 <argfd+0x50>
    80204704:	557d                	li	a0,-1
    80204706:	b7ed                	j	802046f0 <argfd+0x50>

0000000080204708 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204708:	1101                	addi	sp,sp,-32
    8020470a:	ec06                	sd	ra,24(sp)
    8020470c:	e822                	sd	s0,16(sp)
    8020470e:	e426                	sd	s1,8(sp)
    80204710:	1000                	addi	s0,sp,32
    80204712:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204714:	ffffd097          	auipc	ra,0xffffd
    80204718:	37a080e7          	jalr	890(ra) # 80201a8e <myproc>
    8020471c:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    8020471e:	0d850793          	addi	a5,a0,216
    80204722:	4501                	li	a0,0
    80204724:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    80204726:	6398                	ld	a4,0(a5)
    80204728:	cb19                	beqz	a4,8020473e <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    8020472a:	2505                	addiw	a0,a0,1
    8020472c:	07a1                	addi	a5,a5,8
    8020472e:	fed51ce3          	bne	a0,a3,80204726 <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204732:	557d                	li	a0,-1
}
    80204734:	60e2                	ld	ra,24(sp)
    80204736:	6442                	ld	s0,16(sp)
    80204738:	64a2                	ld	s1,8(sp)
    8020473a:	6105                	addi	sp,sp,32
    8020473c:	8082                	ret
      p->ofile[fd] = f;
    8020473e:	01a50793          	addi	a5,a0,26
    80204742:	078e                	slli	a5,a5,0x3
    80204744:	963e                	add	a2,a2,a5
    80204746:	e604                	sd	s1,8(a2)
      return fd;
    80204748:	b7f5                	j	80204734 <fdalloc+0x2c>

000000008020474a <create>:
  return filestat(f, st);
}

static struct dirent*
create(char *path, short type, int mode)
{
    8020474a:	7169                	addi	sp,sp,-304
    8020474c:	f606                	sd	ra,296(sp)
    8020474e:	f222                	sd	s0,288(sp)
    80204750:	ee26                	sd	s1,280(sp)
    80204752:	ea4a                	sd	s2,272(sp)
    80204754:	e64e                	sd	s3,264(sp)
    80204756:	1a00                	addi	s0,sp,304
    80204758:	89ae                	mv	s3,a1
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    8020475a:	ed040593          	addi	a1,s0,-304
    8020475e:	00002097          	auipc	ra,0x2
    80204762:	790080e7          	jalr	1936(ra) # 80206eee <enameparent>
    80204766:	84aa                	mv	s1,a0
    80204768:	c545                	beqz	a0,80204810 <create+0xc6>
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
    8020476a:	00002097          	auipc	ra,0x2
    8020476e:	f26080e7          	jalr	-218(ra) # 80206690 <elock>
  if (type == T_DIR) {
    80204772:	fff98613          	addi	a2,s3,-1
    80204776:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    8020477a:	0612                	slli	a2,a2,0x4
    8020477c:	ed040593          	addi	a1,s0,-304
    80204780:	8526                	mv	a0,s1
    80204782:	00002097          	auipc	ra,0x2
    80204786:	45a080e7          	jalr	1114(ra) # 80206bdc <ealloc>
    8020478a:	892a                	mv	s2,a0
    8020478c:	c131                	beqz	a0,802047d0 <create+0x86>
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020478e:	4785                	li	a5,1
    80204790:	04f98b63          	beq	s3,a5,802047e6 <create+0x9c>
    80204794:	4789                	li	a5,2
    80204796:	00f99663          	bne	s3,a5,802047a2 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    8020479a:	10054783          	lbu	a5,256(a0)
    8020479e:	8bc1                	andi	a5,a5,16
    802047a0:	e7b9                	bnez	a5,802047ee <create+0xa4>
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
    802047a2:	8526                	mv	a0,s1
    802047a4:	00002097          	auipc	ra,0x2
    802047a8:	f22080e7          	jalr	-222(ra) # 802066c6 <eunlock>
  eput(dp);
    802047ac:	8526                	mv	a0,s1
    802047ae:	00002097          	auipc	ra,0x2
    802047b2:	f66080e7          	jalr	-154(ra) # 80206714 <eput>

  elock(ep);
    802047b6:	854a                	mv	a0,s2
    802047b8:	00002097          	auipc	ra,0x2
    802047bc:	ed8080e7          	jalr	-296(ra) # 80206690 <elock>
  return ep;
}
    802047c0:	854a                	mv	a0,s2
    802047c2:	70b2                	ld	ra,296(sp)
    802047c4:	7412                	ld	s0,288(sp)
    802047c6:	64f2                	ld	s1,280(sp)
    802047c8:	6952                	ld	s2,272(sp)
    802047ca:	69b2                	ld	s3,264(sp)
    802047cc:	6155                	addi	sp,sp,304
    802047ce:	8082                	ret
    eunlock(dp);
    802047d0:	8526                	mv	a0,s1
    802047d2:	00002097          	auipc	ra,0x2
    802047d6:	ef4080e7          	jalr	-268(ra) # 802066c6 <eunlock>
    eput(dp);
    802047da:	8526                	mv	a0,s1
    802047dc:	00002097          	auipc	ra,0x2
    802047e0:	f38080e7          	jalr	-200(ra) # 80206714 <eput>
    return NULL;
    802047e4:	bff1                	j	802047c0 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802047e6:	10054783          	lbu	a5,256(a0)
    802047ea:	8bc1                	andi	a5,a5,16
    802047ec:	fbdd                	bnez	a5,802047a2 <create+0x58>
    eunlock(dp);
    802047ee:	8526                	mv	a0,s1
    802047f0:	00002097          	auipc	ra,0x2
    802047f4:	ed6080e7          	jalr	-298(ra) # 802066c6 <eunlock>
    eput(ep);
    802047f8:	854a                	mv	a0,s2
    802047fa:	00002097          	auipc	ra,0x2
    802047fe:	f1a080e7          	jalr	-230(ra) # 80206714 <eput>
    eput(dp);
    80204802:	8526                	mv	a0,s1
    80204804:	00002097          	auipc	ra,0x2
    80204808:	f10080e7          	jalr	-240(ra) # 80206714 <eput>
    return NULL;
    8020480c:	4901                	li	s2,0
    8020480e:	bf4d                	j	802047c0 <create+0x76>
    return NULL;
    80204810:	892a                	mv	s2,a0
    80204812:	b77d                	j	802047c0 <create+0x76>

0000000080204814 <sys_dup>:
{
    80204814:	7179                	addi	sp,sp,-48
    80204816:	f406                	sd	ra,40(sp)
    80204818:	f022                	sd	s0,32(sp)
    8020481a:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    8020481c:	fd840613          	addi	a2,s0,-40
    80204820:	4581                	li	a1,0
    80204822:	4501                	li	a0,0
    80204824:	00000097          	auipc	ra,0x0
    80204828:	e7c080e7          	jalr	-388(ra) # 802046a0 <argfd>
    return -1;
    8020482c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    8020482e:	02054763          	bltz	a0,8020485c <sys_dup+0x48>
    80204832:	ec26                	sd	s1,24(sp)
    80204834:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    80204836:	fd843903          	ld	s2,-40(s0)
    8020483a:	854a                	mv	a0,s2
    8020483c:	00000097          	auipc	ra,0x0
    80204840:	ecc080e7          	jalr	-308(ra) # 80204708 <fdalloc>
    80204844:	84aa                	mv	s1,a0
    return -1;
    80204846:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80204848:	00054f63          	bltz	a0,80204866 <sys_dup+0x52>
  filedup(f);
    8020484c:	854a                	mv	a0,s2
    8020484e:	fffff097          	auipc	ra,0xfffff
    80204852:	2d8080e7          	jalr	728(ra) # 80203b26 <filedup>
  return fd;
    80204856:	87a6                	mv	a5,s1
    80204858:	64e2                	ld	s1,24(sp)
    8020485a:	6942                	ld	s2,16(sp)
}
    8020485c:	853e                	mv	a0,a5
    8020485e:	70a2                	ld	ra,40(sp)
    80204860:	7402                	ld	s0,32(sp)
    80204862:	6145                	addi	sp,sp,48
    80204864:	8082                	ret
    80204866:	64e2                	ld	s1,24(sp)
    80204868:	6942                	ld	s2,16(sp)
    8020486a:	bfcd                	j	8020485c <sys_dup+0x48>

000000008020486c <sys_read>:
{
    8020486c:	7179                	addi	sp,sp,-48
    8020486e:	f406                	sd	ra,40(sp)
    80204870:	f022                	sd	s0,32(sp)
    80204872:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204874:	fe840613          	addi	a2,s0,-24
    80204878:	4581                	li	a1,0
    8020487a:	4501                	li	a0,0
    8020487c:	00000097          	auipc	ra,0x0
    80204880:	e24080e7          	jalr	-476(ra) # 802046a0 <argfd>
    return -1;
    80204884:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204886:	04054163          	bltz	a0,802048c8 <sys_read+0x5c>
    8020488a:	fe440593          	addi	a1,s0,-28
    8020488e:	4509                	li	a0,2
    80204890:	ffffe097          	auipc	ra,0xffffe
    80204894:	6c2080e7          	jalr	1730(ra) # 80202f52 <argint>
    return -1;
    80204898:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020489a:	02054763          	bltz	a0,802048c8 <sys_read+0x5c>
    8020489e:	fd840593          	addi	a1,s0,-40
    802048a2:	4505                	li	a0,1
    802048a4:	ffffe097          	auipc	ra,0xffffe
    802048a8:	710080e7          	jalr	1808(ra) # 80202fb4 <argaddr>
    return -1;
    802048ac:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802048ae:	00054d63          	bltz	a0,802048c8 <sys_read+0x5c>
  return fileread(f, p, n);
    802048b2:	fe442603          	lw	a2,-28(s0)
    802048b6:	fd843583          	ld	a1,-40(s0)
    802048ba:	fe843503          	ld	a0,-24(s0)
    802048be:	fffff097          	auipc	ra,0xfffff
    802048c2:	3ee080e7          	jalr	1006(ra) # 80203cac <fileread>
    802048c6:	87aa                	mv	a5,a0
}
    802048c8:	853e                	mv	a0,a5
    802048ca:	70a2                	ld	ra,40(sp)
    802048cc:	7402                	ld	s0,32(sp)
    802048ce:	6145                	addi	sp,sp,48
    802048d0:	8082                	ret

00000000802048d2 <sys_write>:
{
    802048d2:	7179                	addi	sp,sp,-48
    802048d4:	f406                	sd	ra,40(sp)
    802048d6:	f022                	sd	s0,32(sp)
    802048d8:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802048da:	fe840613          	addi	a2,s0,-24
    802048de:	4581                	li	a1,0
    802048e0:	4501                	li	a0,0
    802048e2:	00000097          	auipc	ra,0x0
    802048e6:	dbe080e7          	jalr	-578(ra) # 802046a0 <argfd>
    return -1;
    802048ea:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802048ec:	04054163          	bltz	a0,8020492e <sys_write+0x5c>
    802048f0:	fe440593          	addi	a1,s0,-28
    802048f4:	4509                	li	a0,2
    802048f6:	ffffe097          	auipc	ra,0xffffe
    802048fa:	65c080e7          	jalr	1628(ra) # 80202f52 <argint>
    return -1;
    802048fe:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204900:	02054763          	bltz	a0,8020492e <sys_write+0x5c>
    80204904:	fd840593          	addi	a1,s0,-40
    80204908:	4505                	li	a0,1
    8020490a:	ffffe097          	auipc	ra,0xffffe
    8020490e:	6aa080e7          	jalr	1706(ra) # 80202fb4 <argaddr>
    return -1;
    80204912:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204914:	00054d63          	bltz	a0,8020492e <sys_write+0x5c>
  return filewrite(f, p, n);
    80204918:	fe442603          	lw	a2,-28(s0)
    8020491c:	fd843583          	ld	a1,-40(s0)
    80204920:	fe843503          	ld	a0,-24(s0)
    80204924:	fffff097          	auipc	ra,0xfffff
    80204928:	45a080e7          	jalr	1114(ra) # 80203d7e <filewrite>
    8020492c:	87aa                	mv	a5,a0
}
    8020492e:	853e                	mv	a0,a5
    80204930:	70a2                	ld	ra,40(sp)
    80204932:	7402                	ld	s0,32(sp)
    80204934:	6145                	addi	sp,sp,48
    80204936:	8082                	ret

0000000080204938 <sys_close>:
{
    80204938:	1101                	addi	sp,sp,-32
    8020493a:	ec06                	sd	ra,24(sp)
    8020493c:	e822                	sd	s0,16(sp)
    8020493e:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80204940:	fe040613          	addi	a2,s0,-32
    80204944:	fec40593          	addi	a1,s0,-20
    80204948:	4501                	li	a0,0
    8020494a:	00000097          	auipc	ra,0x0
    8020494e:	d56080e7          	jalr	-682(ra) # 802046a0 <argfd>
    return -1;
    80204952:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80204954:	02054463          	bltz	a0,8020497c <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80204958:	ffffd097          	auipc	ra,0xffffd
    8020495c:	136080e7          	jalr	310(ra) # 80201a8e <myproc>
    80204960:	fec42783          	lw	a5,-20(s0)
    80204964:	07e9                	addi	a5,a5,26
    80204966:	078e                	slli	a5,a5,0x3
    80204968:	953e                	add	a0,a0,a5
    8020496a:	00053423          	sd	zero,8(a0)
  fileclose(f);
    8020496e:	fe043503          	ld	a0,-32(s0)
    80204972:	fffff097          	auipc	ra,0xfffff
    80204976:	206080e7          	jalr	518(ra) # 80203b78 <fileclose>
  return 0;
    8020497a:	4781                	li	a5,0
}
    8020497c:	853e                	mv	a0,a5
    8020497e:	60e2                	ld	ra,24(sp)
    80204980:	6442                	ld	s0,16(sp)
    80204982:	6105                	addi	sp,sp,32
    80204984:	8082                	ret

0000000080204986 <sys_fstat>:
{
    80204986:	1101                	addi	sp,sp,-32
    80204988:	ec06                	sd	ra,24(sp)
    8020498a:	e822                	sd	s0,16(sp)
    8020498c:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020498e:	fe840613          	addi	a2,s0,-24
    80204992:	4581                	li	a1,0
    80204994:	4501                	li	a0,0
    80204996:	00000097          	auipc	ra,0x0
    8020499a:	d0a080e7          	jalr	-758(ra) # 802046a0 <argfd>
    return -1;
    8020499e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802049a0:	02054563          	bltz	a0,802049ca <sys_fstat+0x44>
    802049a4:	fe040593          	addi	a1,s0,-32
    802049a8:	4505                	li	a0,1
    802049aa:	ffffe097          	auipc	ra,0xffffe
    802049ae:	60a080e7          	jalr	1546(ra) # 80202fb4 <argaddr>
    return -1;
    802049b2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802049b4:	00054b63          	bltz	a0,802049ca <sys_fstat+0x44>
  return filestat(f, st);
    802049b8:	fe043583          	ld	a1,-32(s0)
    802049bc:	fe843503          	ld	a0,-24(s0)
    802049c0:	fffff097          	auipc	ra,0xfffff
    802049c4:	288080e7          	jalr	648(ra) # 80203c48 <filestat>
    802049c8:	87aa                	mv	a5,a0
}
    802049ca:	853e                	mv	a0,a5
    802049cc:	60e2                	ld	ra,24(sp)
    802049ce:	6442                	ld	s0,16(sp)
    802049d0:	6105                	addi	sp,sp,32
    802049d2:	8082                	ret

00000000802049d4 <sys_open>:

uint64
sys_open(void)
{
    802049d4:	7129                	addi	sp,sp,-320
    802049d6:	fe06                	sd	ra,312(sp)
    802049d8:	fa22                	sd	s0,304(sp)
    802049da:	0280                	addi	s0,sp,320
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802049dc:	10400613          	li	a2,260
    802049e0:	ec840593          	addi	a1,s0,-312
    802049e4:	4501                	li	a0,0
    802049e6:	ffffe097          	auipc	ra,0xffffe
    802049ea:	5f0080e7          	jalr	1520(ra) # 80202fd6 <argstr>
    802049ee:	87aa                	mv	a5,a0
    return -1;
    802049f0:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802049f2:	0a07c463          	bltz	a5,80204a9a <sys_open+0xc6>
    802049f6:	ec440593          	addi	a1,s0,-316
    802049fa:	4505                	li	a0,1
    802049fc:	ffffe097          	auipc	ra,0xffffe
    80204a00:	556080e7          	jalr	1366(ra) # 80202f52 <argint>
    80204a04:	10054963          	bltz	a0,80204b16 <sys_open+0x142>
    80204a08:	f24a                	sd	s2,288(sp)

  if(omode & O_CREATE){
    80204a0a:	ec442603          	lw	a2,-316(s0)
    80204a0e:	20067793          	andi	a5,a2,512
    80204a12:	cbc1                	beqz	a5,80204aa2 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    80204a14:	4589                	li	a1,2
    80204a16:	ec840513          	addi	a0,s0,-312
    80204a1a:	00000097          	auipc	ra,0x0
    80204a1e:	d30080e7          	jalr	-720(ra) # 8020474a <create>
    80204a22:	892a                	mv	s2,a0
    if(ep == NULL){
    80204a24:	c97d                	beqz	a0,80204b1a <sys_open+0x146>
    80204a26:	ee4e                	sd	s3,280(sp)
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204a28:	fffff097          	auipc	ra,0xfffff
    80204a2c:	094080e7          	jalr	148(ra) # 80203abc <filealloc>
    80204a30:	89aa                	mv	s3,a0
    80204a32:	cd55                	beqz	a0,80204aee <sys_open+0x11a>
    80204a34:	f626                	sd	s1,296(sp)
    80204a36:	00000097          	auipc	ra,0x0
    80204a3a:	cd2080e7          	jalr	-814(ra) # 80204708 <fdalloc>
    80204a3e:	84aa                	mv	s1,a0
    80204a40:	0a054163          	bltz	a0,80204ae2 <sys_open+0x10e>
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    80204a44:	10094783          	lbu	a5,256(s2)
    80204a48:	8bc1                	andi	a5,a5,16
    80204a4a:	e791                	bnez	a5,80204a56 <sys_open+0x82>
    80204a4c:	ec442783          	lw	a5,-316(s0)
    80204a50:	4007f793          	andi	a5,a5,1024
    80204a54:	ebdd                	bnez	a5,80204b0a <sys_open+0x136>
    etrunc(ep);
  }

  f->type = FD_ENTRY;
    80204a56:	4789                	li	a5,2
    80204a58:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80204a5c:	ec442783          	lw	a5,-316(s0)
    80204a60:	0047f693          	andi	a3,a5,4
    80204a64:	4701                	li	a4,0
    80204a66:	c299                	beqz	a3,80204a6c <sys_open+0x98>
    80204a68:	10892703          	lw	a4,264(s2)
    80204a6c:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80204a70:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80204a74:	0017c713          	xori	a4,a5,1
    80204a78:	8b05                	andi	a4,a4,1
    80204a7a:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204a7e:	8b8d                	andi	a5,a5,3
    80204a80:	00f037b3          	snez	a5,a5
    80204a84:	00f984a3          	sb	a5,9(s3)

  eunlock(ep);
    80204a88:	854a                	mv	a0,s2
    80204a8a:	00002097          	auipc	ra,0x2
    80204a8e:	c3c080e7          	jalr	-964(ra) # 802066c6 <eunlock>

  return fd;
    80204a92:	8526                	mv	a0,s1
    80204a94:	74b2                	ld	s1,296(sp)
    80204a96:	7912                	ld	s2,288(sp)
    80204a98:	69f2                	ld	s3,280(sp)
}
    80204a9a:	70f2                	ld	ra,312(sp)
    80204a9c:	7452                	ld	s0,304(sp)
    80204a9e:	6131                	addi	sp,sp,320
    80204aa0:	8082                	ret
    if((ep = ename(path)) == NULL){
    80204aa2:	ec840513          	addi	a0,s0,-312
    80204aa6:	00002097          	auipc	ra,0x2
    80204aaa:	42a080e7          	jalr	1066(ra) # 80206ed0 <ename>
    80204aae:	892a                	mv	s2,a0
    80204ab0:	c925                	beqz	a0,80204b20 <sys_open+0x14c>
    elock(ep);
    80204ab2:	00002097          	auipc	ra,0x2
    80204ab6:	bde080e7          	jalr	-1058(ra) # 80206690 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80204aba:	10094783          	lbu	a5,256(s2)
    80204abe:	8bc1                	andi	a5,a5,16
    80204ac0:	d3bd                	beqz	a5,80204a26 <sys_open+0x52>
    80204ac2:	ec442783          	lw	a5,-316(s0)
    80204ac6:	d3a5                	beqz	a5,80204a26 <sys_open+0x52>
      eunlock(ep);
    80204ac8:	854a                	mv	a0,s2
    80204aca:	00002097          	auipc	ra,0x2
    80204ace:	bfc080e7          	jalr	-1028(ra) # 802066c6 <eunlock>
      eput(ep);
    80204ad2:	854a                	mv	a0,s2
    80204ad4:	00002097          	auipc	ra,0x2
    80204ad8:	c40080e7          	jalr	-960(ra) # 80206714 <eput>
      return -1;
    80204adc:	557d                	li	a0,-1
    80204ade:	7912                	ld	s2,288(sp)
    80204ae0:	bf6d                	j	80204a9a <sys_open+0xc6>
      fileclose(f);
    80204ae2:	854e                	mv	a0,s3
    80204ae4:	fffff097          	auipc	ra,0xfffff
    80204ae8:	094080e7          	jalr	148(ra) # 80203b78 <fileclose>
    80204aec:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    80204aee:	854a                	mv	a0,s2
    80204af0:	00002097          	auipc	ra,0x2
    80204af4:	bd6080e7          	jalr	-1066(ra) # 802066c6 <eunlock>
    eput(ep);
    80204af8:	854a                	mv	a0,s2
    80204afa:	00002097          	auipc	ra,0x2
    80204afe:	c1a080e7          	jalr	-998(ra) # 80206714 <eput>
    return -1;
    80204b02:	557d                	li	a0,-1
    80204b04:	7912                	ld	s2,288(sp)
    80204b06:	69f2                	ld	s3,280(sp)
    80204b08:	bf49                	j	80204a9a <sys_open+0xc6>
    etrunc(ep);
    80204b0a:	854a                	mv	a0,s2
    80204b0c:	00002097          	auipc	ra,0x2
    80204b10:	b1a080e7          	jalr	-1254(ra) # 80206626 <etrunc>
    80204b14:	b789                	j	80204a56 <sys_open+0x82>
    return -1;
    80204b16:	557d                	li	a0,-1
    80204b18:	b749                	j	80204a9a <sys_open+0xc6>
      return -1;
    80204b1a:	557d                	li	a0,-1
    80204b1c:	7912                	ld	s2,288(sp)
    80204b1e:	bfb5                	j	80204a9a <sys_open+0xc6>
      return -1;
    80204b20:	557d                	li	a0,-1
    80204b22:	7912                	ld	s2,288(sp)
    80204b24:	bf9d                	j	80204a9a <sys_open+0xc6>

0000000080204b26 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80204b26:	7169                	addi	sp,sp,-304
    80204b28:	f606                	sd	ra,296(sp)
    80204b2a:	f222                	sd	s0,288(sp)
    80204b2c:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204b2e:	10400613          	li	a2,260
    80204b32:	ed840593          	addi	a1,s0,-296
    80204b36:	4501                	li	a0,0
    80204b38:	ffffe097          	auipc	ra,0xffffe
    80204b3c:	49e080e7          	jalr	1182(ra) # 80202fd6 <argstr>
    return -1;
    80204b40:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204b42:	02054863          	bltz	a0,80204b72 <sys_mkdir+0x4c>
    80204b46:	ee26                	sd	s1,280(sp)
    80204b48:	4601                	li	a2,0
    80204b4a:	4585                	li	a1,1
    80204b4c:	ed840513          	addi	a0,s0,-296
    80204b50:	00000097          	auipc	ra,0x0
    80204b54:	bfa080e7          	jalr	-1030(ra) # 8020474a <create>
    80204b58:	84aa                	mv	s1,a0
    80204b5a:	c10d                	beqz	a0,80204b7c <sys_mkdir+0x56>
  }
  eunlock(ep);
    80204b5c:	00002097          	auipc	ra,0x2
    80204b60:	b6a080e7          	jalr	-1174(ra) # 802066c6 <eunlock>
  eput(ep);
    80204b64:	8526                	mv	a0,s1
    80204b66:	00002097          	auipc	ra,0x2
    80204b6a:	bae080e7          	jalr	-1106(ra) # 80206714 <eput>
  return 0;
    80204b6e:	4781                	li	a5,0
    80204b70:	64f2                	ld	s1,280(sp)
}
    80204b72:	853e                	mv	a0,a5
    80204b74:	70b2                	ld	ra,296(sp)
    80204b76:	7412                	ld	s0,288(sp)
    80204b78:	6155                	addi	sp,sp,304
    80204b7a:	8082                	ret
    return -1;
    80204b7c:	57fd                	li	a5,-1
    80204b7e:	64f2                	ld	s1,280(sp)
    80204b80:	bfcd                	j	80204b72 <sys_mkdir+0x4c>

0000000080204b82 <sys_chdir>:

uint64
sys_chdir(void)
{
    80204b82:	7169                	addi	sp,sp,-304
    80204b84:	f606                	sd	ra,296(sp)
    80204b86:	f222                	sd	s0,288(sp)
    80204b88:	ea4a                	sd	s2,272(sp)
    80204b8a:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
    80204b8c:	ffffd097          	auipc	ra,0xffffd
    80204b90:	f02080e7          	jalr	-254(ra) # 80201a8e <myproc>
    80204b94:	892a                	mv	s2,a0
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204b96:	10400613          	li	a2,260
    80204b9a:	ed840593          	addi	a1,s0,-296
    80204b9e:	4501                	li	a0,0
    80204ba0:	ffffe097          	auipc	ra,0xffffe
    80204ba4:	436080e7          	jalr	1078(ra) # 80202fd6 <argstr>
    return -1;
    80204ba8:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204baa:	04054263          	bltz	a0,80204bee <sys_chdir+0x6c>
    80204bae:	ee26                	sd	s1,280(sp)
    80204bb0:	ed840513          	addi	a0,s0,-296
    80204bb4:	00002097          	auipc	ra,0x2
    80204bb8:	31c080e7          	jalr	796(ra) # 80206ed0 <ename>
    80204bbc:	84aa                	mv	s1,a0
    80204bbe:	c939                	beqz	a0,80204c14 <sys_chdir+0x92>
  }
  elock(ep);
    80204bc0:	00002097          	auipc	ra,0x2
    80204bc4:	ad0080e7          	jalr	-1328(ra) # 80206690 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80204bc8:	1004c783          	lbu	a5,256(s1)
    80204bcc:	8bc1                	andi	a5,a5,16
    80204bce:	c795                	beqz	a5,80204bfa <sys_chdir+0x78>
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
    80204bd0:	8526                	mv	a0,s1
    80204bd2:	00002097          	auipc	ra,0x2
    80204bd6:	af4080e7          	jalr	-1292(ra) # 802066c6 <eunlock>
  eput(p->cwd);
    80204bda:	15893503          	ld	a0,344(s2)
    80204bde:	00002097          	auipc	ra,0x2
    80204be2:	b36080e7          	jalr	-1226(ra) # 80206714 <eput>
  p->cwd = ep;
    80204be6:	14993c23          	sd	s1,344(s2)
  return 0;
    80204bea:	4781                	li	a5,0
    80204bec:	64f2                	ld	s1,280(sp)
}
    80204bee:	853e                	mv	a0,a5
    80204bf0:	70b2                	ld	ra,296(sp)
    80204bf2:	7412                	ld	s0,288(sp)
    80204bf4:	6952                	ld	s2,272(sp)
    80204bf6:	6155                	addi	sp,sp,304
    80204bf8:	8082                	ret
    eunlock(ep);
    80204bfa:	8526                	mv	a0,s1
    80204bfc:	00002097          	auipc	ra,0x2
    80204c00:	aca080e7          	jalr	-1334(ra) # 802066c6 <eunlock>
    eput(ep);
    80204c04:	8526                	mv	a0,s1
    80204c06:	00002097          	auipc	ra,0x2
    80204c0a:	b0e080e7          	jalr	-1266(ra) # 80206714 <eput>
    return -1;
    80204c0e:	57fd                	li	a5,-1
    80204c10:	64f2                	ld	s1,280(sp)
    80204c12:	bff1                	j	80204bee <sys_chdir+0x6c>
    return -1;
    80204c14:	57fd                	li	a5,-1
    80204c16:	64f2                	ld	s1,280(sp)
    80204c18:	bfd9                	j	80204bee <sys_chdir+0x6c>

0000000080204c1a <sys_pipe>:

uint64
sys_pipe(void)
{
    80204c1a:	7139                	addi	sp,sp,-64
    80204c1c:	fc06                	sd	ra,56(sp)
    80204c1e:	f822                	sd	s0,48(sp)
    80204c20:	f426                	sd	s1,40(sp)
    80204c22:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80204c24:	ffffd097          	auipc	ra,0xffffd
    80204c28:	e6a080e7          	jalr	-406(ra) # 80201a8e <myproc>
    80204c2c:	84aa                	mv	s1,a0

  if(argaddr(0, &fdarray) < 0)
    80204c2e:	fd840593          	addi	a1,s0,-40
    80204c32:	4501                	li	a0,0
    80204c34:	ffffe097          	auipc	ra,0xffffe
    80204c38:	380080e7          	jalr	896(ra) # 80202fb4 <argaddr>
    return -1;
    80204c3c:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80204c3e:	0c054e63          	bltz	a0,80204d1a <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    80204c42:	fc840593          	addi	a1,s0,-56
    80204c46:	fd040513          	addi	a0,s0,-48
    80204c4a:	fffff097          	auipc	ra,0xfffff
    80204c4e:	2de080e7          	jalr	734(ra) # 80203f28 <pipealloc>
    return -1;
    80204c52:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80204c54:	0c054363          	bltz	a0,80204d1a <sys_pipe+0x100>
  fd0 = -1;
    80204c58:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80204c5c:	fd043503          	ld	a0,-48(s0)
    80204c60:	00000097          	auipc	ra,0x0
    80204c64:	aa8080e7          	jalr	-1368(ra) # 80204708 <fdalloc>
    80204c68:	fca42223          	sw	a0,-60(s0)
    80204c6c:	08054a63          	bltz	a0,80204d00 <sys_pipe+0xe6>
    80204c70:	fc843503          	ld	a0,-56(s0)
    80204c74:	00000097          	auipc	ra,0x0
    80204c78:	a94080e7          	jalr	-1388(ra) # 80204708 <fdalloc>
    80204c7c:	fca42023          	sw	a0,-64(s0)
    80204c80:	06054763          	bltz	a0,80204cee <sys_pipe+0xd4>
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204c84:	4611                	li	a2,4
    80204c86:	fc440593          	addi	a1,s0,-60
    80204c8a:	fd843503          	ld	a0,-40(s0)
    80204c8e:	ffffc097          	auipc	ra,0xffffc
    80204c92:	72a080e7          	jalr	1834(ra) # 802013b8 <copyout2>
    80204c96:	00054f63          	bltz	a0,80204cb4 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80204c9a:	4611                	li	a2,4
    80204c9c:	fc040593          	addi	a1,s0,-64
    80204ca0:	fd843503          	ld	a0,-40(s0)
    80204ca4:	0511                	addi	a0,a0,4
    80204ca6:	ffffc097          	auipc	ra,0xffffc
    80204caa:	712080e7          	jalr	1810(ra) # 802013b8 <copyout2>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80204cae:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204cb0:	06055563          	bgez	a0,80204d1a <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80204cb4:	fc442783          	lw	a5,-60(s0)
    80204cb8:	07e9                	addi	a5,a5,26
    80204cba:	078e                	slli	a5,a5,0x3
    80204cbc:	97a6                	add	a5,a5,s1
    80204cbe:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80204cc2:	fc042783          	lw	a5,-64(s0)
    80204cc6:	07e9                	addi	a5,a5,26
    80204cc8:	078e                	slli	a5,a5,0x3
    80204cca:	00f48533          	add	a0,s1,a5
    80204cce:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80204cd2:	fd043503          	ld	a0,-48(s0)
    80204cd6:	fffff097          	auipc	ra,0xfffff
    80204cda:	ea2080e7          	jalr	-350(ra) # 80203b78 <fileclose>
    fileclose(wf);
    80204cde:	fc843503          	ld	a0,-56(s0)
    80204ce2:	fffff097          	auipc	ra,0xfffff
    80204ce6:	e96080e7          	jalr	-362(ra) # 80203b78 <fileclose>
    return -1;
    80204cea:	57fd                	li	a5,-1
    80204cec:	a03d                	j	80204d1a <sys_pipe+0x100>
    if(fd0 >= 0)
    80204cee:	fc442783          	lw	a5,-60(s0)
    80204cf2:	0007c763          	bltz	a5,80204d00 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80204cf6:	07e9                	addi	a5,a5,26
    80204cf8:	078e                	slli	a5,a5,0x3
    80204cfa:	97a6                	add	a5,a5,s1
    80204cfc:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80204d00:	fd043503          	ld	a0,-48(s0)
    80204d04:	fffff097          	auipc	ra,0xfffff
    80204d08:	e74080e7          	jalr	-396(ra) # 80203b78 <fileclose>
    fileclose(wf);
    80204d0c:	fc843503          	ld	a0,-56(s0)
    80204d10:	fffff097          	auipc	ra,0xfffff
    80204d14:	e68080e7          	jalr	-408(ra) # 80203b78 <fileclose>
    return -1;
    80204d18:	57fd                	li	a5,-1
}
    80204d1a:	853e                	mv	a0,a5
    80204d1c:	70e2                	ld	ra,56(sp)
    80204d1e:	7442                	ld	s0,48(sp)
    80204d20:	74a2                	ld	s1,40(sp)
    80204d22:	6121                	addi	sp,sp,64
    80204d24:	8082                	ret

0000000080204d26 <sys_dev>:

// To open console device.
uint64
sys_dev(void)
{
    80204d26:	7179                	addi	sp,sp,-48
    80204d28:	f406                	sd	ra,40(sp)
    80204d2a:	f022                	sd	s0,32(sp)
    80204d2c:	1800                	addi	s0,sp,48
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80204d2e:	fdc40593          	addi	a1,s0,-36
    80204d32:	4501                	li	a0,0
    80204d34:	ffffe097          	auipc	ra,0xffffe
    80204d38:	21e080e7          	jalr	542(ra) # 80202f52 <argint>
    80204d3c:	0a054563          	bltz	a0,80204de6 <sys_dev+0xc0>
    80204d40:	fd840593          	addi	a1,s0,-40
    80204d44:	4505                	li	a0,1
    80204d46:	ffffe097          	auipc	ra,0xffffe
    80204d4a:	20c080e7          	jalr	524(ra) # 80202f52 <argint>
    80204d4e:	0a054163          	bltz	a0,80204df0 <sys_dev+0xca>
    80204d52:	fd440593          	addi	a1,s0,-44
    80204d56:	4509                	li	a0,2
    80204d58:	ffffe097          	auipc	ra,0xffffe
    80204d5c:	1fa080e7          	jalr	506(ra) # 80202f52 <argint>
    80204d60:	08054a63          	bltz	a0,80204df4 <sys_dev+0xce>
    return -1;
  }

  if(omode & O_CREATE){
    80204d64:	fdc42783          	lw	a5,-36(s0)
    80204d68:	2007f793          	andi	a5,a5,512
    80204d6c:	efa1                	bnez	a5,80204dc4 <sys_dev+0x9e>
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    80204d6e:	fd842703          	lw	a4,-40(s0)
    80204d72:	47a5                	li	a5,9
    return -1;
    80204d74:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80204d76:	06e7e963          	bltu	a5,a4,80204de8 <sys_dev+0xc2>
    80204d7a:	ec26                	sd	s1,24(sp)

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204d7c:	fffff097          	auipc	ra,0xfffff
    80204d80:	d40080e7          	jalr	-704(ra) # 80203abc <filealloc>
    80204d84:	84aa                	mv	s1,a0
    80204d86:	c92d                	beqz	a0,80204df8 <sys_dev+0xd2>
    80204d88:	00000097          	auipc	ra,0x0
    80204d8c:	980080e7          	jalr	-1664(ra) # 80204708 <fdalloc>
    80204d90:	04054363          	bltz	a0,80204dd6 <sys_dev+0xb0>
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
    80204d94:	478d                	li	a5,3
    80204d96:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80204d98:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80204d9c:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80204da0:	fd842783          	lw	a5,-40(s0)
    80204da4:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80204da8:	fdc42783          	lw	a5,-36(s0)
    80204dac:	0017c713          	xori	a4,a5,1
    80204db0:	8b05                	andi	a4,a4,1
    80204db2:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204db6:	8b8d                	andi	a5,a5,3
    80204db8:	00f037b3          	snez	a5,a5
    80204dbc:	00f484a3          	sb	a5,9(s1)

  return fd;
    80204dc0:	64e2                	ld	s1,24(sp)
    80204dc2:	a01d                	j	80204de8 <sys_dev+0xc2>
    80204dc4:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80204dc6:	00005517          	auipc	a0,0x5
    80204dca:	d8a50513          	addi	a0,a0,-630 # 80209b50 <etext+0xb50>
    80204dce:	ffffb097          	auipc	ra,0xffffb
    80204dd2:	376080e7          	jalr	886(ra) # 80200144 <panic>
      fileclose(f);
    80204dd6:	8526                	mv	a0,s1
    80204dd8:	fffff097          	auipc	ra,0xfffff
    80204ddc:	da0080e7          	jalr	-608(ra) # 80203b78 <fileclose>
    return -1;
    80204de0:	557d                	li	a0,-1
    80204de2:	64e2                	ld	s1,24(sp)
    80204de4:	a011                	j	80204de8 <sys_dev+0xc2>
    return -1;
    80204de6:	557d                	li	a0,-1
}
    80204de8:	70a2                	ld	ra,40(sp)
    80204dea:	7402                	ld	s0,32(sp)
    80204dec:	6145                	addi	sp,sp,48
    80204dee:	8082                	ret
    return -1;
    80204df0:	557d                	li	a0,-1
    80204df2:	bfdd                	j	80204de8 <sys_dev+0xc2>
    80204df4:	557d                	li	a0,-1
    80204df6:	bfcd                	j	80204de8 <sys_dev+0xc2>
    return -1;
    80204df8:	557d                	li	a0,-1
    80204dfa:	64e2                	ld	s1,24(sp)
    80204dfc:	b7f5                	j	80204de8 <sys_dev+0xc2>

0000000080204dfe <sys_readdir>:

// To support ls command
uint64
sys_readdir(void)
{
    80204dfe:	1101                	addi	sp,sp,-32
    80204e00:	ec06                	sd	ra,24(sp)
    80204e02:	e822                	sd	s0,16(sp)
    80204e04:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e06:	fe840613          	addi	a2,s0,-24
    80204e0a:	4581                	li	a1,0
    80204e0c:	4501                	li	a0,0
    80204e0e:	00000097          	auipc	ra,0x0
    80204e12:	892080e7          	jalr	-1902(ra) # 802046a0 <argfd>
    return -1;
    80204e16:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e18:	02054563          	bltz	a0,80204e42 <sys_readdir+0x44>
    80204e1c:	fe040593          	addi	a1,s0,-32
    80204e20:	4505                	li	a0,1
    80204e22:	ffffe097          	auipc	ra,0xffffe
    80204e26:	192080e7          	jalr	402(ra) # 80202fb4 <argaddr>
    return -1;
    80204e2a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e2c:	00054b63          	bltz	a0,80204e42 <sys_readdir+0x44>
  return dirnext(f, p);
    80204e30:	fe043583          	ld	a1,-32(s0)
    80204e34:	fe843503          	ld	a0,-24(s0)
    80204e38:	fffff097          	auipc	ra,0xfffff
    80204e3c:	026080e7          	jalr	38(ra) # 80203e5e <dirnext>
    80204e40:	87aa                	mv	a5,a0
}
    80204e42:	853e                	mv	a0,a5
    80204e44:	60e2                	ld	ra,24(sp)
    80204e46:	6442                	ld	s0,16(sp)
    80204e48:	6105                	addi	sp,sp,32
    80204e4a:	8082                	ret

0000000080204e4c <sys_getcwd>:

// get absolute cwd string
uint64
sys_getcwd(void) {
    80204e4c:	714d                	addi	sp,sp,-336
    80204e4e:	e686                	sd	ra,328(sp)
    80204e50:	e2a2                	sd	s0,320(sp)
    80204e52:	0a80                	addi	s0,sp,336
  uint64 addr;
  int size;
  
  // 1. 参数获取，失败返回 0 (即 NULL)
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204e54:	fb840593          	addi	a1,s0,-72
    80204e58:	4501                	li	a0,0
    80204e5a:	ffffe097          	auipc	ra,0xffffe
    80204e5e:	15a080e7          	jalr	346(ra) # 80202fb4 <argaddr>
    return 0;
    80204e62:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204e64:	0c054063          	bltz	a0,80204f24 <sys_getcwd+0xd8>
    80204e68:	fb440593          	addi	a1,s0,-76
    80204e6c:	4505                	li	a0,1
    80204e6e:	ffffe097          	auipc	ra,0xffffe
    80204e72:	0e4080e7          	jalr	228(ra) # 80202f52 <argint>
    return 0;
    80204e76:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204e78:	0a054663          	bltz	a0,80204f24 <sys_getcwd+0xd8>
    80204e7c:	fe26                	sd	s1,312(sp)
    80204e7e:	f64e                	sd	s3,296(sp)
    80204e80:	f252                	sd	s4,288(sp)
    80204e82:	ee56                	sd	s5,280(sp)

  struct dirent* de = myproc()->cwd;
    80204e84:	ffffd097          	auipc	ra,0xffffd
    80204e88:	c0a080e7          	jalr	-1014(ra) # 80201a8e <myproc>
    80204e8c:	15853483          	ld	s1,344(a0)
  char path[FAT32_MAX_PATH];

  // 2. 从缓冲区末尾开始构造
  char* s = path + sizeof(path) - 1;
  *s = '\0';
    80204e90:	fa0409a3          	sb	zero,-77(s0)

  if (de->parent == NULL) {
    80204e94:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80204e98:	fb340993          	addi	s3,s0,-77
  }
  else {
    while (de->parent) {
      int len = strlen(de->filename);
      s -= len;
      if (s < path)
    80204e9c:	eb040a13          	addi	s4,s0,-336
      memmove(s, de->filename, len); // 拷贝当前目录名

      s--;
      if (s < path)
        return 0;
      *s = '/'; // 加上分隔符
    80204ea0:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80204ea4:	c3a1                	beqz	a5,80204ee4 <sys_getcwd+0x98>
    80204ea6:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80204ea8:	8526                	mv	a0,s1
    80204eaa:	ffffc097          	auipc	ra,0xffffc
    80204eae:	a5c080e7          	jalr	-1444(ra) # 80200906 <strlen>
      s -= len;
    80204eb2:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80204eb6:	09496f63          	bltu	s2,s4,80204f54 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80204eba:	0005061b          	sext.w	a2,a0
    80204ebe:	85a6                	mv	a1,s1
    80204ec0:	854a                	mv	a0,s2
    80204ec2:	ffffc097          	auipc	ra,0xffffc
    80204ec6:	924080e7          	jalr	-1756(ra) # 802007e6 <memmove>
      s--;
    80204eca:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80204ece:	0949ea63          	bltu	s3,s4,80204f62 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80204ed2:	ff590fa3          	sb	s5,-1(s2)

      de = de->parent;
    80204ed6:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80204eda:	1204b783          	ld	a5,288(s1)
    80204ede:	f7e9                	bnez	a5,80204ea8 <sys_getcwd+0x5c>
    80204ee0:	7952                	ld	s2,304(sp)
    80204ee2:	a039                	j	80204ef0 <sys_getcwd+0xa4>
    *s = '/';
    80204ee4:	02f00793          	li	a5,47
    80204ee8:	faf40923          	sb	a5,-78(s0)
    s--;
    80204eec:	fb240993          	addi	s3,s0,-78
    }
  }

  // 3. 核心改动：将路径平移到 path 数组的起始位置
  // 原本 s 指向 path 后半部分的某个位置，现在统一挪到 path[0]
  int actual_len = strlen(s) + 1;
    80204ef0:	854e                	mv	a0,s3
    80204ef2:	ffffc097          	auipc	ra,0xffffc
    80204ef6:	a14080e7          	jalr	-1516(ra) # 80200906 <strlen>
    80204efa:	0015061b          	addiw	a2,a0,1
    80204efe:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80204f02:	8626                	mv	a2,s1
    80204f04:	85ce                	mv	a1,s3
    80204f06:	eb040513          	addi	a0,s0,-336
    80204f0a:	ffffc097          	auipc	ra,0xffffc
    80204f0e:	8dc080e7          	jalr	-1828(ra) # 802007e6 <memmove>

  // 4. 检查用户缓冲区是否够大
  if (actual_len > size) {
    80204f12:	fb442703          	lw	a4,-76(s0)
    return 0;
    80204f16:	4781                	li	a5,0
  if (actual_len > size) {
    80204f18:	00975b63          	bge	a4,s1,80204f2e <sys_getcwd+0xe2>
    80204f1c:	74f2                	ld	s1,312(sp)
    80204f1e:	79b2                	ld	s3,296(sp)
    80204f20:	7a12                	ld	s4,288(sp)
    80204f22:	6af2                	ld	s5,280(sp)
  // 5. 统一从 path 地址开始拷贝，不再纠结指针偏移
  if (copyout2(addr, path, actual_len) < 0)
    return 0;

  return addr;
}
    80204f24:	853e                	mv	a0,a5
    80204f26:	60b6                	ld	ra,328(sp)
    80204f28:	6416                	ld	s0,320(sp)
    80204f2a:	6171                	addi	sp,sp,336
    80204f2c:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80204f2e:	8626                	mv	a2,s1
    80204f30:	eb040593          	addi	a1,s0,-336
    80204f34:	fb843503          	ld	a0,-72(s0)
    80204f38:	ffffc097          	auipc	ra,0xffffc
    80204f3c:	480080e7          	jalr	1152(ra) # 802013b8 <copyout2>
    return 0;
    80204f40:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80204f42:	02054763          	bltz	a0,80204f70 <sys_getcwd+0x124>
  return addr;
    80204f46:	fb843783          	ld	a5,-72(s0)
    80204f4a:	74f2                	ld	s1,312(sp)
    80204f4c:	79b2                	ld	s3,296(sp)
    80204f4e:	7a12                	ld	s4,288(sp)
    80204f50:	6af2                	ld	s5,280(sp)
    80204f52:	bfc9                	j	80204f24 <sys_getcwd+0xd8>
        return 0;
    80204f54:	4781                	li	a5,0
    80204f56:	74f2                	ld	s1,312(sp)
    80204f58:	7952                	ld	s2,304(sp)
    80204f5a:	79b2                	ld	s3,296(sp)
    80204f5c:	7a12                	ld	s4,288(sp)
    80204f5e:	6af2                	ld	s5,280(sp)
    80204f60:	b7d1                	j	80204f24 <sys_getcwd+0xd8>
        return 0;
    80204f62:	4781                	li	a5,0
    80204f64:	74f2                	ld	s1,312(sp)
    80204f66:	7952                	ld	s2,304(sp)
    80204f68:	79b2                	ld	s3,296(sp)
    80204f6a:	7a12                	ld	s4,288(sp)
    80204f6c:	6af2                	ld	s5,280(sp)
    80204f6e:	bf5d                	j	80204f24 <sys_getcwd+0xd8>
    80204f70:	74f2                	ld	s1,312(sp)
    80204f72:	79b2                	ld	s3,296(sp)
    80204f74:	7a12                	ld	s4,288(sp)
    80204f76:	6af2                	ld	s5,280(sp)
    80204f78:	b775                	j	80204f24 <sys_getcwd+0xd8>

0000000080204f7a <sys_remove>:
  return ret == -1;
}

uint64
sys_remove(void)
{
    80204f7a:	d6010113          	addi	sp,sp,-672
    80204f7e:	28113c23          	sd	ra,664(sp)
    80204f82:	28813823          	sd	s0,656(sp)
    80204f86:	1500                	addi	s0,sp,672
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80204f88:	10400613          	li	a2,260
    80204f8c:	ed840593          	addi	a1,s0,-296
    80204f90:	4501                	li	a0,0
    80204f92:	ffffe097          	auipc	ra,0xffffe
    80204f96:	044080e7          	jalr	68(ra) # 80202fd6 <argstr>
    80204f9a:	10a05863          	blez	a0,802050aa <sys_remove+0x130>
    return -1;

  char *s = path + len - 1;
    80204f9e:	157d                	addi	a0,a0,-1
    80204fa0:	ed840713          	addi	a4,s0,-296
    80204fa4:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80204fa8:	02f00693          	li	a3,47
    80204fac:	863a                	mv	a2,a4
    80204fae:	0ae7e063          	bltu	a5,a4,8020504e <sys_remove+0xd4>
    80204fb2:	0007c703          	lbu	a4,0(a5)
    80204fb6:	08d71f63          	bne	a4,a3,80205054 <sys_remove+0xda>
    s--;
    80204fba:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80204fbc:	fec7fbe3          	bgeu	a5,a2,80204fb2 <sys_remove+0x38>
    80204fc0:	28913423          	sd	s1,648(sp)
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    80204fc4:	ed840513          	addi	a0,s0,-296
    80204fc8:	00002097          	auipc	ra,0x2
    80204fcc:	f08080e7          	jalr	-248(ra) # 80206ed0 <ename>
    80204fd0:	84aa                	mv	s1,a0
    80204fd2:	c175                	beqz	a0,802050b6 <sys_remove+0x13c>
    return -1;
  }
  elock(ep);
    80204fd4:	00001097          	auipc	ra,0x1
    80204fd8:	6bc080e7          	jalr	1724(ra) # 80206690 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204fdc:	1004c783          	lbu	a5,256(s1)
    80204fe0:	8bc1                	andi	a5,a5,16
    80204fe2:	c38d                	beqz	a5,80205004 <sys_remove+0x8a>
  ep.valid = 0;
    80204fe4:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204fe8:	d6c40693          	addi	a3,s0,-660
    80204fec:	04000613          	li	a2,64
    80204ff0:	d7040593          	addi	a1,s0,-656
    80204ff4:	8526                	mv	a0,s1
    80204ff6:	00002097          	auipc	ra,0x2
    80204ffa:	8a2080e7          	jalr	-1886(ra) # 80206898 <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204ffe:	57fd                	li	a5,-1
    80205000:	08f51763          	bne	a0,a5,8020508e <sys_remove+0x114>
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
    80205004:	1204b503          	ld	a0,288(s1)
    80205008:	00001097          	auipc	ra,0x1
    8020500c:	688080e7          	jalr	1672(ra) # 80206690 <elock>
  eremove(ep);
    80205010:	8526                	mv	a0,s1
    80205012:	00001097          	auipc	ra,0x1
    80205016:	54a080e7          	jalr	1354(ra) # 8020655c <eremove>
  eunlock(ep->parent);
    8020501a:	1204b503          	ld	a0,288(s1)
    8020501e:	00001097          	auipc	ra,0x1
    80205022:	6a8080e7          	jalr	1704(ra) # 802066c6 <eunlock>
  eunlock(ep);
    80205026:	8526                	mv	a0,s1
    80205028:	00001097          	auipc	ra,0x1
    8020502c:	69e080e7          	jalr	1694(ra) # 802066c6 <eunlock>
  eput(ep);
    80205030:	8526                	mv	a0,s1
    80205032:	00001097          	auipc	ra,0x1
    80205036:	6e2080e7          	jalr	1762(ra) # 80206714 <eput>

  return 0;
    8020503a:	4501                	li	a0,0
    8020503c:	28813483          	ld	s1,648(sp)
}
    80205040:	29813083          	ld	ra,664(sp)
    80205044:	29013403          	ld	s0,656(sp)
    80205048:	2a010113          	addi	sp,sp,672
    8020504c:	8082                	ret
    8020504e:	28913423          	sd	s1,648(sp)
    80205052:	bf8d                	j	80204fc4 <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205054:	ed840713          	addi	a4,s0,-296
    80205058:	02e7e863          	bltu	a5,a4,80205088 <sys_remove+0x10e>
    8020505c:	0007c683          	lbu	a3,0(a5)
    80205060:	02e00713          	li	a4,46
    80205064:	00e68563          	beq	a3,a4,8020506e <sys_remove+0xf4>
    80205068:	28913423          	sd	s1,648(sp)
    8020506c:	bfa1                	j	80204fc4 <sys_remove+0x4a>
    8020506e:	ed840713          	addi	a4,s0,-296
    80205072:	02e78e63          	beq	a5,a4,802050ae <sys_remove+0x134>
    80205076:	fff7c703          	lbu	a4,-1(a5)
    8020507a:	02f00793          	li	a5,47
    8020507e:	02f70a63          	beq	a4,a5,802050b2 <sys_remove+0x138>
    80205082:	28913423          	sd	s1,648(sp)
    80205086:	bf3d                	j	80204fc4 <sys_remove+0x4a>
    80205088:	28913423          	sd	s1,648(sp)
    8020508c:	bf25                	j	80204fc4 <sys_remove+0x4a>
      eunlock(ep);
    8020508e:	8526                	mv	a0,s1
    80205090:	00001097          	auipc	ra,0x1
    80205094:	636080e7          	jalr	1590(ra) # 802066c6 <eunlock>
      eput(ep);
    80205098:	8526                	mv	a0,s1
    8020509a:	00001097          	auipc	ra,0x1
    8020509e:	67a080e7          	jalr	1658(ra) # 80206714 <eput>
      return -1;
    802050a2:	557d                	li	a0,-1
    802050a4:	28813483          	ld	s1,648(sp)
    802050a8:	bf61                	j	80205040 <sys_remove+0xc6>
    return -1;
    802050aa:	557d                	li	a0,-1
    802050ac:	bf51                	j	80205040 <sys_remove+0xc6>
    return -1;
    802050ae:	557d                	li	a0,-1
    802050b0:	bf41                	j	80205040 <sys_remove+0xc6>
    802050b2:	557d                	li	a0,-1
    802050b4:	b771                	j	80205040 <sys_remove+0xc6>
    return -1;
    802050b6:	557d                	li	a0,-1
    802050b8:	28813483          	ld	s1,648(sp)
    802050bc:	b751                	j	80205040 <sys_remove+0xc6>

00000000802050be <sys_rename>:

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
    802050be:	c4010113          	addi	sp,sp,-960
    802050c2:	3a113c23          	sd	ra,952(sp)
    802050c6:	3a813823          	sd	s0,944(sp)
    802050ca:	0780                	addi	s0,sp,960
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802050cc:	10400613          	li	a2,260
    802050d0:	ec840593          	addi	a1,s0,-312
    802050d4:	4501                	li	a0,0
    802050d6:	ffffe097          	auipc	ra,0xffffe
    802050da:	f00080e7          	jalr	-256(ra) # 80202fd6 <argstr>
      return -1;
    802050de:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802050e0:	10054163          	bltz	a0,802051e2 <sys_rename+0x124>
    802050e4:	10400613          	li	a2,260
    802050e8:	dc040593          	addi	a1,s0,-576
    802050ec:	4505                	li	a0,1
    802050ee:	ffffe097          	auipc	ra,0xffffe
    802050f2:	ee8080e7          	jalr	-280(ra) # 80202fd6 <argstr>
      return -1;
    802050f6:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802050f8:	0e054563          	bltz	a0,802051e2 <sys_rename+0x124>
    802050fc:	3a913423          	sd	s1,936(sp)
    80205100:	3b213023          	sd	s2,928(sp)
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205104:	ec840513          	addi	a0,s0,-312
    80205108:	00002097          	auipc	ra,0x2
    8020510c:	dc8080e7          	jalr	-568(ra) # 80206ed0 <ename>
    80205110:	84aa                	mv	s1,a0
    80205112:	1e050f63          	beqz	a0,80205310 <sys_rename+0x252>
    80205116:	ec840593          	addi	a1,s0,-312
    8020511a:	dc040513          	addi	a0,s0,-576
    8020511e:	00002097          	auipc	ra,0x2
    80205122:	dd0080e7          	jalr	-560(ra) # 80206eee <enameparent>
    80205126:	892a                	mv	s2,a0
    80205128:	c949                	beqz	a0,802051ba <sys_rename+0xfc>
    8020512a:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    8020512e:	ec840513          	addi	a0,s0,-312
    80205132:	00001097          	auipc	ra,0x1
    80205136:	e66080e7          	jalr	-410(ra) # 80205f98 <formatname>
    8020513a:	89aa                	mv	s3,a0
    8020513c:	1c050463          	beqz	a0,80205304 <sys_rename+0x246>
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205140:	1d248563          	beq	s1,s2,8020530a <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205144:	87ca                	mv	a5,s2
    80205146:	1207b783          	ld	a5,288(a5)
    8020514a:	c791                	beqz	a5,80205156 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    8020514c:	fef49de3          	bne	s1,a5,80205146 <sys_rename+0x88>
    80205150:	39813983          	ld	s3,920(sp)
    80205154:	a09d                	j	802051ba <sys_rename+0xfc>
    80205156:	39413823          	sd	s4,912(sp)
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    8020515a:	8526                	mv	a0,s1
    8020515c:	00001097          	auipc	ra,0x1
    80205160:	534080e7          	jalr	1332(ra) # 80206690 <elock>
  srclock = 1;
  elock(pdst);
    80205164:	854a                	mv	a0,s2
    80205166:	00001097          	auipc	ra,0x1
    8020516a:	52a080e7          	jalr	1322(ra) # 80206690 <elock>
  dst = dirlookup(pdst, name, &off);
    8020516e:	dbc40613          	addi	a2,s0,-580
    80205172:	85ce                	mv	a1,s3
    80205174:	854a                	mv	a0,s2
    80205176:	00002097          	auipc	ra,0x2
    8020517a:	8fc080e7          	jalr	-1796(ra) # 80206a72 <dirlookup>
    8020517e:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205180:	cd4d                	beqz	a0,8020523a <sys_rename+0x17c>
    eunlock(pdst);
    80205182:	854a                	mv	a0,s2
    80205184:	00001097          	auipc	ra,0x1
    80205188:	542080e7          	jalr	1346(ra) # 802066c6 <eunlock>
    if (src == dst) {
    8020518c:	01448963          	beq	s1,s4,8020519e <sys_rename+0xe0>
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205190:	1004c783          	lbu	a5,256(s1)
    80205194:	100a4703          	lbu	a4,256(s4)
    80205198:	8ff9                	and	a5,a5,a4
    8020519a:	8bc1                	andi	a5,a5,16
    8020519c:	ebb9                	bnez	a5,802051f2 <sys_rename+0x134>

  return 0;

fail:
  if (srclock)
    eunlock(src);
    8020519e:	8526                	mv	a0,s1
    802051a0:	00001097          	auipc	ra,0x1
    802051a4:	526080e7          	jalr	1318(ra) # 802066c6 <eunlock>
  if (dst)
    eput(dst);
    802051a8:	8552                	mv	a0,s4
    802051aa:	00001097          	auipc	ra,0x1
    802051ae:	56a080e7          	jalr	1386(ra) # 80206714 <eput>
    802051b2:	39813983          	ld	s3,920(sp)
    802051b6:	39013a03          	ld	s4,912(sp)
  if (pdst)
    802051ba:	00090763          	beqz	s2,802051c8 <sys_rename+0x10a>
    eput(pdst);
    802051be:	854a                	mv	a0,s2
    802051c0:	00001097          	auipc	ra,0x1
    802051c4:	554080e7          	jalr	1364(ra) # 80206714 <eput>
  if (src)
    eput(src);
  return -1;
    802051c8:	57fd                	li	a5,-1
  if (src)
    802051ca:	14048563          	beqz	s1,80205314 <sys_rename+0x256>
    eput(src);
    802051ce:	8526                	mv	a0,s1
    802051d0:	00001097          	auipc	ra,0x1
    802051d4:	544080e7          	jalr	1348(ra) # 80206714 <eput>
  return -1;
    802051d8:	57fd                	li	a5,-1
    802051da:	3a813483          	ld	s1,936(sp)
    802051de:	3a013903          	ld	s2,928(sp)
}
    802051e2:	853e                	mv	a0,a5
    802051e4:	3b813083          	ld	ra,952(sp)
    802051e8:	3b013403          	ld	s0,944(sp)
    802051ec:	3c010113          	addi	sp,sp,960
    802051f0:	8082                	ret
      elock(dst);
    802051f2:	8552                	mv	a0,s4
    802051f4:	00001097          	auipc	ra,0x1
    802051f8:	49c080e7          	jalr	1180(ra) # 80206690 <elock>
  ep.valid = 0;
    802051fc:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80205200:	c4c40693          	addi	a3,s0,-948
    80205204:	04000613          	li	a2,64
    80205208:	c5040593          	addi	a1,s0,-944
    8020520c:	8552                	mv	a0,s4
    8020520e:	00001097          	auipc	ra,0x1
    80205212:	68a080e7          	jalr	1674(ra) # 80206898 <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205216:	57fd                	li	a5,-1
    80205218:	0ef51063          	bne	a0,a5,802052f8 <sys_rename+0x23a>
      elock(pdst);
    8020521c:	854a                	mv	a0,s2
    8020521e:	00001097          	auipc	ra,0x1
    80205222:	472080e7          	jalr	1138(ra) # 80206690 <elock>
    eremove(dst);
    80205226:	8552                	mv	a0,s4
    80205228:	00001097          	auipc	ra,0x1
    8020522c:	334080e7          	jalr	820(ra) # 8020655c <eremove>
    eunlock(dst);
    80205230:	8552                	mv	a0,s4
    80205232:	00001097          	auipc	ra,0x1
    80205236:	494080e7          	jalr	1172(ra) # 802066c6 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    8020523a:	0ff00613          	li	a2,255
    8020523e:	85ce                	mv	a1,s3
    80205240:	8526                	mv	a0,s1
    80205242:	ffffb097          	auipc	ra,0xffffb
    80205246:	5a4080e7          	jalr	1444(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    8020524a:	dbc42603          	lw	a2,-580(s0)
    8020524e:	85a6                	mv	a1,s1
    80205250:	854a                	mv	a0,s2
    80205252:	00001097          	auipc	ra,0x1
    80205256:	e06080e7          	jalr	-506(ra) # 80206058 <emake>
  if (src->parent != pdst) {
    8020525a:	1204b783          	ld	a5,288(s1)
    8020525e:	01278d63          	beq	a5,s2,80205278 <sys_rename+0x1ba>
    eunlock(pdst);
    80205262:	854a                	mv	a0,s2
    80205264:	00001097          	auipc	ra,0x1
    80205268:	462080e7          	jalr	1122(ra) # 802066c6 <eunlock>
    elock(src->parent);
    8020526c:	1204b503          	ld	a0,288(s1)
    80205270:	00001097          	auipc	ra,0x1
    80205274:	420080e7          	jalr	1056(ra) # 80206690 <elock>
  eremove(src);
    80205278:	8526                	mv	a0,s1
    8020527a:	00001097          	auipc	ra,0x1
    8020527e:	2e2080e7          	jalr	738(ra) # 8020655c <eremove>
  eunlock(src->parent);
    80205282:	1204b503          	ld	a0,288(s1)
    80205286:	00001097          	auipc	ra,0x1
    8020528a:	440080e7          	jalr	1088(ra) # 802066c6 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    8020528e:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205292:	854a                	mv	a0,s2
    80205294:	00001097          	auipc	ra,0x1
    80205298:	19e080e7          	jalr	414(ra) # 80206432 <edup>
    8020529c:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    802052a0:	dbc42783          	lw	a5,-580(s0)
    802052a4:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    802052a8:	4785                	li	a5,1
    802052aa:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    802052ae:	8526                	mv	a0,s1
    802052b0:	00001097          	auipc	ra,0x1
    802052b4:	416080e7          	jalr	1046(ra) # 802066c6 <eunlock>
  eput(psrc);
    802052b8:	854e                	mv	a0,s3
    802052ba:	00001097          	auipc	ra,0x1
    802052be:	45a080e7          	jalr	1114(ra) # 80206714 <eput>
  if (dst) {
    802052c2:	000a0763          	beqz	s4,802052d0 <sys_rename+0x212>
    eput(dst);
    802052c6:	8552                	mv	a0,s4
    802052c8:	00001097          	auipc	ra,0x1
    802052cc:	44c080e7          	jalr	1100(ra) # 80206714 <eput>
  eput(pdst);
    802052d0:	854a                	mv	a0,s2
    802052d2:	00001097          	auipc	ra,0x1
    802052d6:	442080e7          	jalr	1090(ra) # 80206714 <eput>
  eput(src);
    802052da:	8526                	mv	a0,s1
    802052dc:	00001097          	auipc	ra,0x1
    802052e0:	438080e7          	jalr	1080(ra) # 80206714 <eput>
  return 0;
    802052e4:	4781                	li	a5,0
    802052e6:	3a813483          	ld	s1,936(sp)
    802052ea:	3a013903          	ld	s2,928(sp)
    802052ee:	39813983          	ld	s3,920(sp)
    802052f2:	39013a03          	ld	s4,912(sp)
    802052f6:	b5f5                	j	802051e2 <sys_rename+0x124>
        eunlock(dst);
    802052f8:	8552                	mv	a0,s4
    802052fa:	00001097          	auipc	ra,0x1
    802052fe:	3cc080e7          	jalr	972(ra) # 802066c6 <eunlock>
        goto fail;
    80205302:	bd71                	j	8020519e <sys_rename+0xe0>
    80205304:	39813983          	ld	s3,920(sp)
    80205308:	bd4d                	j	802051ba <sys_rename+0xfc>
    8020530a:	39813983          	ld	s3,920(sp)
    8020530e:	b575                	j	802051ba <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205310:	892a                	mv	s2,a0
  if (dst)
    80205312:	b565                	j	802051ba <sys_rename+0xfc>
    80205314:	3a813483          	ld	s1,936(sp)
    80205318:	3a013903          	ld	s2,928(sp)
    8020531c:	b5d9                	j	802051e2 <sys_rename+0x124>

000000008020531e <sys_shutdown>:

uint64 sys_shutdown() {
    8020531e:	1141                	addi	sp,sp,-16
    80205320:	e422                	sd	s0,8(sp)
    80205322:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205324:	4501                	li	a0,0
    80205326:	4581                	li	a1,0
    80205328:	4601                	li	a2,0
    8020532a:	4681                	li	a3,0
    8020532c:	48a1                	li	a7,8
    8020532e:	00000073          	ecall
    sbi_shutdown();
    return 0;
    80205332:	4501                	li	a0,0
    80205334:	6422                	ld	s0,8(sp)
    80205336:	0141                	addi	sp,sp,16
    80205338:	8082                	ret
    8020533a:	0000                	unimp
    8020533c:	0000                	unimp
	...

0000000080205340 <kernelvec>:
    80205340:	7111                	addi	sp,sp,-256
    80205342:	e006                	sd	ra,0(sp)
    80205344:	e40a                	sd	sp,8(sp)
    80205346:	e80e                	sd	gp,16(sp)
    80205348:	ec12                	sd	tp,24(sp)
    8020534a:	f016                	sd	t0,32(sp)
    8020534c:	f41a                	sd	t1,40(sp)
    8020534e:	f81e                	sd	t2,48(sp)
    80205350:	fc22                	sd	s0,56(sp)
    80205352:	e0a6                	sd	s1,64(sp)
    80205354:	e4aa                	sd	a0,72(sp)
    80205356:	e8ae                	sd	a1,80(sp)
    80205358:	ecb2                	sd	a2,88(sp)
    8020535a:	f0b6                	sd	a3,96(sp)
    8020535c:	f4ba                	sd	a4,104(sp)
    8020535e:	f8be                	sd	a5,112(sp)
    80205360:	fcc2                	sd	a6,120(sp)
    80205362:	e146                	sd	a7,128(sp)
    80205364:	e54a                	sd	s2,136(sp)
    80205366:	e94e                	sd	s3,144(sp)
    80205368:	ed52                	sd	s4,152(sp)
    8020536a:	f156                	sd	s5,160(sp)
    8020536c:	f55a                	sd	s6,168(sp)
    8020536e:	f95e                	sd	s7,176(sp)
    80205370:	fd62                	sd	s8,184(sp)
    80205372:	e1e6                	sd	s9,192(sp)
    80205374:	e5ea                	sd	s10,200(sp)
    80205376:	e9ee                	sd	s11,208(sp)
    80205378:	edf2                	sd	t3,216(sp)
    8020537a:	f1f6                	sd	t4,224(sp)
    8020537c:	f5fa                	sd	t5,232(sp)
    8020537e:	f9fe                	sd	t6,240(sp)
    80205380:	f54fd0ef          	jal	80202ad4 <kerneltrap>
    80205384:	6082                	ld	ra,0(sp)
    80205386:	6122                	ld	sp,8(sp)
    80205388:	61c2                	ld	gp,16(sp)
    8020538a:	7282                	ld	t0,32(sp)
    8020538c:	7322                	ld	t1,40(sp)
    8020538e:	73c2                	ld	t2,48(sp)
    80205390:	7462                	ld	s0,56(sp)
    80205392:	6486                	ld	s1,64(sp)
    80205394:	6526                	ld	a0,72(sp)
    80205396:	65c6                	ld	a1,80(sp)
    80205398:	6666                	ld	a2,88(sp)
    8020539a:	7686                	ld	a3,96(sp)
    8020539c:	7726                	ld	a4,104(sp)
    8020539e:	77c6                	ld	a5,112(sp)
    802053a0:	7866                	ld	a6,120(sp)
    802053a2:	688a                	ld	a7,128(sp)
    802053a4:	692a                	ld	s2,136(sp)
    802053a6:	69ca                	ld	s3,144(sp)
    802053a8:	6a6a                	ld	s4,152(sp)
    802053aa:	7a8a                	ld	s5,160(sp)
    802053ac:	7b2a                	ld	s6,168(sp)
    802053ae:	7bca                	ld	s7,176(sp)
    802053b0:	7c6a                	ld	s8,184(sp)
    802053b2:	6c8e                	ld	s9,192(sp)
    802053b4:	6d2e                	ld	s10,200(sp)
    802053b6:	6dce                	ld	s11,208(sp)
    802053b8:	6e6e                	ld	t3,216(sp)
    802053ba:	7e8e                	ld	t4,224(sp)
    802053bc:	7f2e                	ld	t5,232(sp)
    802053be:	7fce                	ld	t6,240(sp)
    802053c0:	6111                	addi	sp,sp,256
    802053c2:	10200073          	sret
	...

00000000802053ce <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    802053ce:	1141                	addi	sp,sp,-16
    802053d0:	e406                	sd	ra,8(sp)
    802053d2:	e022                	sd	s0,0(sp)
    802053d4:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    802053d6:	00004597          	auipc	a1,0x4
    802053da:	78a58593          	addi	a1,a1,1930 # 80209b60 <etext+0xb60>
    802053de:	0001c517          	auipc	a0,0x1c
    802053e2:	02a50513          	addi	a0,a0,42 # 80221408 <tickslock>
    802053e6:	ffffb097          	auipc	ra,0xffffb
    802053ea:	2c4080e7          	jalr	708(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    802053ee:	60a2                	ld	ra,8(sp)
    802053f0:	6402                	ld	s0,0(sp)
    802053f2:	0141                	addi	sp,sp,16
    802053f4:	8082                	ret

00000000802053f6 <set_next_timeout>:

void
set_next_timeout() {
    802053f6:	1141                	addi	sp,sp,-16
    802053f8:	e422                	sd	s0,8(sp)
    802053fa:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    802053fc:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80205400:	001dc7b7          	lui	a5,0x1dc
    80205404:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80205408:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020540a:	4581                	li	a1,0
    8020540c:	4601                	li	a2,0
    8020540e:	4681                	li	a3,0
    80205410:	4881                	li	a7,0
    80205412:	00000073          	ecall
}
    80205416:	6422                	ld	s0,8(sp)
    80205418:	0141                	addi	sp,sp,16
    8020541a:	8082                	ret

000000008020541c <timer_tick>:

void timer_tick() {
    8020541c:	1101                	addi	sp,sp,-32
    8020541e:	ec06                	sd	ra,24(sp)
    80205420:	e822                	sd	s0,16(sp)
    80205422:	e426                	sd	s1,8(sp)
    80205424:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80205426:	0001c497          	auipc	s1,0x1c
    8020542a:	fe248493          	addi	s1,s1,-30 # 80221408 <tickslock>
    8020542e:	8526                	mv	a0,s1
    80205430:	ffffb097          	auipc	ra,0xffffb
    80205434:	2be080e7          	jalr	702(ra) # 802006ee <acquire>
    ticks++;
    80205438:	4c9c                	lw	a5,24(s1)
    8020543a:	2785                	addiw	a5,a5,1
    8020543c:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    8020543e:	0001c517          	auipc	a0,0x1c
    80205442:	fe250513          	addi	a0,a0,-30 # 80221420 <ticks>
    80205446:	ffffd097          	auipc	ra,0xffffd
    8020544a:	064080e7          	jalr	100(ra) # 802024aa <wakeup>
    release(&tickslock);
    8020544e:	8526                	mv	a0,s1
    80205450:	ffffb097          	auipc	ra,0xffffb
    80205454:	2f2080e7          	jalr	754(ra) # 80200742 <release>
    set_next_timeout();
    80205458:	00000097          	auipc	ra,0x0
    8020545c:	f9e080e7          	jalr	-98(ra) # 802053f6 <set_next_timeout>
}
    80205460:	60e2                	ld	ra,24(sp)
    80205462:	6442                	ld	s0,16(sp)
    80205464:	64a2                	ld	s1,8(sp)
    80205466:	6105                	addi	sp,sp,32
    80205468:	8082                	ret

000000008020546a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020546a:	1141                	addi	sp,sp,-16
    8020546c:	e406                	sd	ra,8(sp)
    8020546e:	e022                	sd	s0,0(sp)
    80205470:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80205472:	00002097          	auipc	ra,0x2
    80205476:	fb4080e7          	jalr	-76(ra) # 80207426 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020547a:	60a2                	ld	ra,8(sp)
    8020547c:	6402                	ld	s0,0(sp)
    8020547e:	0141                	addi	sp,sp,16
    80205480:	8082                	ret

0000000080205482 <disk_read>:

void disk_read(struct buf *b)
{
    80205482:	1141                	addi	sp,sp,-16
    80205484:	e406                	sd	ra,8(sp)
    80205486:	e022                	sd	s0,0(sp)
    80205488:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020548a:	4581                	li	a1,0
    8020548c:	00002097          	auipc	ra,0x2
    80205490:	128080e7          	jalr	296(ra) # 802075b4 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205494:	60a2                	ld	ra,8(sp)
    80205496:	6402                	ld	s0,0(sp)
    80205498:	0141                	addi	sp,sp,16
    8020549a:	8082                	ret

000000008020549c <disk_write>:

void disk_write(struct buf *b)
{
    8020549c:	1141                	addi	sp,sp,-16
    8020549e:	e406                	sd	ra,8(sp)
    802054a0:	e022                	sd	s0,0(sp)
    802054a2:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    802054a4:	4585                	li	a1,1
    802054a6:	00002097          	auipc	ra,0x2
    802054aa:	10e080e7          	jalr	270(ra) # 802075b4 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    802054ae:	60a2                	ld	ra,8(sp)
    802054b0:	6402                	ld	s0,0(sp)
    802054b2:	0141                	addi	sp,sp,16
    802054b4:	8082                	ret

00000000802054b6 <disk_intr>:

void disk_intr(void)
{
    802054b6:	1141                	addi	sp,sp,-16
    802054b8:	e406                	sd	ra,8(sp)
    802054ba:	e022                	sd	s0,0(sp)
    802054bc:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    802054be:	00002097          	auipc	ra,0x2
    802054c2:	380080e7          	jalr	896(ra) # 8020783e <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    802054c6:	60a2                	ld	ra,8(sp)
    802054c8:	6402                	ld	s0,0(sp)
    802054ca:	0141                	addi	sp,sp,16
    802054cc:	8082                	ret

00000000802054ce <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    802054ce:	1101                	addi	sp,sp,-32
    802054d0:	ec06                	sd	ra,24(sp)
    802054d2:	e822                	sd	s0,16(sp)
    802054d4:	e426                	sd	s1,8(sp)
    802054d6:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    802054d8:	100007b7          	lui	a5,0x10000
    802054dc:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    802054de:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    802054e0:	00a7ea63          	bltu	a5,a0,802054f4 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802054e4:	0001c797          	auipc	a5,0x1c
    802054e8:	f4c7a783          	lw	a5,-180(a5) # 80221430 <fat+0x8>
    802054ec:	2785                	addiw	a5,a5,1
        return 0;
    802054ee:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802054f0:	00a7f863          	bgeu	a5,a0,80205500 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    802054f4:	8526                	mv	a0,s1
    802054f6:	60e2                	ld	ra,24(sp)
    802054f8:	6442                	ld	s0,16(sp)
    802054fa:	64a2                	ld	s1,8(sp)
    802054fc:	6105                	addi	sp,sp,32
    802054fe:	8082                	ret
    80205500:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205502:	0025149b          	slliw	s1,a0,0x2
    80205506:	0001c917          	auipc	s2,0x1c
    8020550a:	f2290913          	addi	s2,s2,-222 # 80221428 <fat>
    8020550e:	01095783          	lhu	a5,16(s2)
    80205512:	02f4d7bb          	divuw	a5,s1,a5
    80205516:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    8020551a:	9dbd                	addw	a1,a1,a5
    8020551c:	4501                	li	a0,0
    8020551e:	ffffe097          	auipc	ra,0xffffe
    80205522:	1dc080e7          	jalr	476(ra) # 802036fa <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80205526:	01095783          	lhu	a5,16(s2)
    8020552a:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    8020552e:	1482                	slli	s1,s1,0x20
    80205530:	9081                	srli	s1,s1,0x20
    80205532:	009507b3          	add	a5,a0,s1
    80205536:	4fa4                	lw	s1,88(a5)
    brelse(b);
    80205538:	ffffe097          	auipc	ra,0xffffe
    8020553c:	2ee080e7          	jalr	750(ra) # 80203826 <brelse>
    return next_clus;
    80205540:	6902                	ld	s2,0(sp)
    80205542:	bf4d                	j	802054f4 <read_fat+0x26>

0000000080205544 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80205544:	711d                	addi	sp,sp,-96
    80205546:	ec86                	sd	ra,88(sp)
    80205548:	e8a2                	sd	s0,80(sp)
    8020554a:	e4a6                	sd	s1,72(sp)
    8020554c:	e0ca                	sd	s2,64(sp)
    8020554e:	fc4e                	sd	s3,56(sp)
    80205550:	f852                	sd	s4,48(sp)
    80205552:	f456                	sd	s5,40(sp)
    80205554:	f05a                	sd	s6,32(sp)
    80205556:	ec5e                	sd	s7,24(sp)
    80205558:	e862                	sd	s8,16(sp)
    8020555a:	e466                	sd	s9,8(sp)
    8020555c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020555e:	0001c797          	auipc	a5,0x1c
    80205562:	eca78793          	addi	a5,a5,-310 # 80221428 <fat>
    80205566:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020556a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020556e:	539c                	lw	a5,32(a5)
    80205570:	10078263          	beqz	a5,80205674 <alloc_clus+0x130>
    80205574:	0029591b          	srliw	s2,s2,0x2
    80205578:	0009099b          	sext.w	s3,s2
    8020557c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020557e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80205582:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205584:	0001cc97          	auipc	s9,0x1c
    80205588:	ea4c8c93          	addi	s9,s9,-348 # 80221428 <fat>
    8020558c:	a0c9                	j	8020564e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020558e:	10000737          	lui	a4,0x10000
    80205592:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80205594:	c398                	sw	a4,0(a5)
                bwrite(b);
    80205596:	8552                	mv	a0,s4
    80205598:	ffffe097          	auipc	ra,0xffffe
    8020559c:	252080e7          	jalr	594(ra) # 802037ea <bwrite>
                brelse(b);
    802055a0:	8552                	mv	a0,s4
    802055a2:	ffffe097          	auipc	ra,0xffffe
    802055a6:	284080e7          	jalr	644(ra) # 80203826 <brelse>
                uint32 clus = i * ent_per_sec + j;
    802055aa:	0369093b          	mulw	s2,s2,s6
    802055ae:	0099093b          	addw	s2,s2,s1
    802055b2:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802055b6:	0001c717          	auipc	a4,0x1c
    802055ba:	e7270713          	addi	a4,a4,-398 # 80221428 <fat>
    802055be:	01274783          	lbu	a5,18(a4)
    802055c2:	ffe9099b          	addiw	s3,s2,-2
    802055c6:	02f989bb          	mulw	s3,s3,a5
    802055ca:	4318                	lw	a4,0(a4)
    802055cc:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802055d0:	c7b1                	beqz	a5,8020561c <alloc_clus+0xd8>
    802055d2:	4901                	li	s2,0
    802055d4:	0001ca17          	auipc	s4,0x1c
    802055d8:	e54a0a13          	addi	s4,s4,-428 # 80221428 <fat>
        b = bread(0, sec++);
    802055dc:	013905bb          	addw	a1,s2,s3
    802055e0:	4501                	li	a0,0
    802055e2:	ffffe097          	auipc	ra,0xffffe
    802055e6:	118080e7          	jalr	280(ra) # 802036fa <bread>
    802055ea:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    802055ec:	20000613          	li	a2,512
    802055f0:	4581                	li	a1,0
    802055f2:	05850513          	addi	a0,a0,88
    802055f6:	ffffb097          	auipc	ra,0xffffb
    802055fa:	194080e7          	jalr	404(ra) # 8020078a <memset>
        bwrite(b);
    802055fe:	8526                	mv	a0,s1
    80205600:	ffffe097          	auipc	ra,0xffffe
    80205604:	1ea080e7          	jalr	490(ra) # 802037ea <bwrite>
        brelse(b);
    80205608:	8526                	mv	a0,s1
    8020560a:	ffffe097          	auipc	ra,0xffffe
    8020560e:	21c080e7          	jalr	540(ra) # 80203826 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205612:	2905                	addiw	s2,s2,1
    80205614:	012a4783          	lbu	a5,18(s4)
    80205618:	fcf942e3          	blt	s2,a5,802055dc <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020561c:	8556                	mv	a0,s5
    8020561e:	60e6                	ld	ra,88(sp)
    80205620:	6446                	ld	s0,80(sp)
    80205622:	64a6                	ld	s1,72(sp)
    80205624:	6906                	ld	s2,64(sp)
    80205626:	79e2                	ld	s3,56(sp)
    80205628:	7a42                	ld	s4,48(sp)
    8020562a:	7aa2                	ld	s5,40(sp)
    8020562c:	7b02                	ld	s6,32(sp)
    8020562e:	6be2                	ld	s7,24(sp)
    80205630:	6c42                	ld	s8,16(sp)
    80205632:	6ca2                	ld	s9,8(sp)
    80205634:	6125                	addi	sp,sp,96
    80205636:	8082                	ret
        brelse(b);
    80205638:	8552                	mv	a0,s4
    8020563a:	ffffe097          	auipc	ra,0xffffe
    8020563e:	1ec080e7          	jalr	492(ra) # 80203826 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205642:	2b05                	addiw	s6,s6,1
    80205644:	2b85                	addiw	s7,s7,1
    80205646:	020ca783          	lw	a5,32(s9)
    8020564a:	02fb7563          	bgeu	s6,a5,80205674 <alloc_clus+0x130>
        b = bread(dev, sec);
    8020564e:	85de                	mv	a1,s7
    80205650:	8556                	mv	a0,s5
    80205652:	ffffe097          	auipc	ra,0xffffe
    80205656:	0a8080e7          	jalr	168(ra) # 802036fa <bread>
    8020565a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020565c:	fc098ee3          	beqz	s3,80205638 <alloc_clus+0xf4>
    80205660:	05850793          	addi	a5,a0,88
    80205664:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80205666:	4398                	lw	a4,0(a5)
    80205668:	d31d                	beqz	a4,8020558e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020566a:	2485                	addiw	s1,s1,1
    8020566c:	0791                	addi	a5,a5,4
    8020566e:	fe999ce3          	bne	s3,s1,80205666 <alloc_clus+0x122>
    80205672:	b7d9                	j	80205638 <alloc_clus+0xf4>
    panic("no clusters");
    80205674:	00004517          	auipc	a0,0x4
    80205678:	4f450513          	addi	a0,a0,1268 # 80209b68 <etext+0xb68>
    8020567c:	ffffb097          	auipc	ra,0xffffb
    80205680:	ac8080e7          	jalr	-1336(ra) # 80200144 <panic>

0000000080205684 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80205684:	0001c797          	auipc	a5,0x1c
    80205688:	dac7a783          	lw	a5,-596(a5) # 80221430 <fat+0x8>
    8020568c:	2785                	addiw	a5,a5,1
    8020568e:	06a7e963          	bltu	a5,a0,80205700 <write_fat+0x7c>
{
    80205692:	7179                	addi	sp,sp,-48
    80205694:	f406                	sd	ra,40(sp)
    80205696:	f022                	sd	s0,32(sp)
    80205698:	ec26                	sd	s1,24(sp)
    8020569a:	e84a                	sd	s2,16(sp)
    8020569c:	e44e                	sd	s3,8(sp)
    8020569e:	e052                	sd	s4,0(sp)
    802056a0:	1800                	addi	s0,sp,48
    802056a2:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802056a4:	0025149b          	slliw	s1,a0,0x2
    802056a8:	0001ca17          	auipc	s4,0x1c
    802056ac:	d80a0a13          	addi	s4,s4,-640 # 80221428 <fat>
    802056b0:	010a5783          	lhu	a5,16(s4)
    802056b4:	02f4d7bb          	divuw	a5,s1,a5
    802056b8:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    802056bc:	9dbd                	addw	a1,a1,a5
    802056be:	4501                	li	a0,0
    802056c0:	ffffe097          	auipc	ra,0xffffe
    802056c4:	03a080e7          	jalr	58(ra) # 802036fa <bread>
    802056c8:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802056ca:	010a5783          	lhu	a5,16(s4)
    802056ce:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    802056d2:	1482                	slli	s1,s1,0x20
    802056d4:	9081                	srli	s1,s1,0x20
    802056d6:	94aa                	add	s1,s1,a0
    802056d8:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    802056dc:	ffffe097          	auipc	ra,0xffffe
    802056e0:	10e080e7          	jalr	270(ra) # 802037ea <bwrite>
    brelse(b);
    802056e4:	854a                	mv	a0,s2
    802056e6:	ffffe097          	auipc	ra,0xffffe
    802056ea:	140080e7          	jalr	320(ra) # 80203826 <brelse>
    return 0;
    802056ee:	4501                	li	a0,0
}
    802056f0:	70a2                	ld	ra,40(sp)
    802056f2:	7402                	ld	s0,32(sp)
    802056f4:	64e2                	ld	s1,24(sp)
    802056f6:	6942                	ld	s2,16(sp)
    802056f8:	69a2                	ld	s3,8(sp)
    802056fa:	6a02                	ld	s4,0(sp)
    802056fc:	6145                	addi	sp,sp,48
    802056fe:	8082                	ret
        return -1;
    80205700:	557d                	li	a0,-1
}
    80205702:	8082                	ret

0000000080205704 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80205704:	715d                	addi	sp,sp,-80
    80205706:	e486                	sd	ra,72(sp)
    80205708:	e0a2                	sd	s0,64(sp)
    8020570a:	fc26                	sd	s1,56(sp)
    8020570c:	f84a                	sd	s2,48(sp)
    8020570e:	f44e                	sd	s3,40(sp)
    80205710:	f052                	sd	s4,32(sp)
    80205712:	e45e                	sd	s7,8(sp)
    80205714:	0880                	addi	s0,sp,80
    80205716:	84aa                	mv	s1,a0
    80205718:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    8020571a:	0001cb97          	auipc	s7,0x1c
    8020571e:	d1abab83          	lw	s7,-742(s7) # 80221434 <fat+0xc>
    80205722:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    80205726:	11052703          	lw	a4,272(a0)
    8020572a:	07377b63          	bgeu	a4,s3,802057a0 <reloc_clus+0x9c>
    8020572e:	ec56                	sd	s5,24(sp)
    80205730:	e85a                	sd	s6,16(sp)
    80205732:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    80205734:	10000ab7          	lui	s5,0x10000
    80205738:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    8020573a:	a81d                	j	80205770 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    8020573c:	1144c503          	lbu	a0,276(s1)
    80205740:	00000097          	auipc	ra,0x0
    80205744:	e04080e7          	jalr	-508(ra) # 80205544 <alloc_clus>
    80205748:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    8020574c:	85ca                	mv	a1,s2
    8020574e:	10c4a503          	lw	a0,268(s1)
    80205752:	00000097          	auipc	ra,0x0
    80205756:	f32080e7          	jalr	-206(ra) # 80205684 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    8020575a:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    8020575e:	1104a783          	lw	a5,272(s1)
    80205762:	2785                	addiw	a5,a5,1
    80205764:	0007871b          	sext.w	a4,a5
    80205768:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    8020576c:	03377863          	bgeu	a4,s3,8020579c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80205770:	10c4a503          	lw	a0,268(s1)
    80205774:	00000097          	auipc	ra,0x0
    80205778:	d5a080e7          	jalr	-678(ra) # 802054ce <read_fat>
    8020577c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80205780:	fd2adde3          	bge	s5,s2,8020575a <reloc_clus+0x56>
            if (alloc) {
    80205784:	fa0b1ce3          	bnez	s6,8020573c <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80205788:	1044a783          	lw	a5,260(s1)
    8020578c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80205790:	1004a823          	sw	zero,272(s1)
                return -1;
    80205794:	557d                	li	a0,-1
    80205796:	6ae2                	ld	s5,24(sp)
    80205798:	6b42                	ld	s6,16(sp)
    8020579a:	a891                	j	802057ee <reloc_clus+0xea>
    8020579c:	6ae2                	ld	s5,24(sp)
    8020579e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    802057a0:	04e9f163          	bgeu	s3,a4,802057e2 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    802057a4:	1044a783          	lw	a5,260(s1)
    802057a8:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    802057ac:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    802057b0:	037a6963          	bltu	s4,s7,802057e2 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    802057b4:	10000937          	lui	s2,0x10000
    802057b8:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    802057ba:	10c4a503          	lw	a0,268(s1)
    802057be:	00000097          	auipc	ra,0x0
    802057c2:	d10080e7          	jalr	-752(ra) # 802054ce <read_fat>
    802057c6:	2501                	sext.w	a0,a0
    802057c8:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    802057cc:	02a96a63          	bltu	s2,a0,80205800 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    802057d0:	1104a783          	lw	a5,272(s1)
    802057d4:	2785                	addiw	a5,a5,1
    802057d6:	0007871b          	sext.w	a4,a5
    802057da:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    802057de:	fd376ee3          	bltu	a4,s3,802057ba <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    802057e2:	0001c797          	auipc	a5,0x1c
    802057e6:	c527a783          	lw	a5,-942(a5) # 80221434 <fat+0xc>
    802057ea:	02fa753b          	remuw	a0,s4,a5
}
    802057ee:	60a6                	ld	ra,72(sp)
    802057f0:	6406                	ld	s0,64(sp)
    802057f2:	74e2                	ld	s1,56(sp)
    802057f4:	7942                	ld	s2,48(sp)
    802057f6:	79a2                	ld	s3,40(sp)
    802057f8:	7a02                	ld	s4,32(sp)
    802057fa:	6ba2                	ld	s7,8(sp)
    802057fc:	6161                	addi	sp,sp,80
    802057fe:	8082                	ret
    80205800:	ec56                	sd	s5,24(sp)
    80205802:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80205804:	00004517          	auipc	a0,0x4
    80205808:	37450513          	addi	a0,a0,884 # 80209b78 <etext+0xb78>
    8020580c:	ffffb097          	auipc	ra,0xffffb
    80205810:	938080e7          	jalr	-1736(ra) # 80200144 <panic>

0000000080205814 <rw_clus>:
{
    80205814:	7119                	addi	sp,sp,-128
    80205816:	fc86                	sd	ra,120(sp)
    80205818:	f8a2                	sd	s0,112(sp)
    8020581a:	e0da                	sd	s6,64(sp)
    8020581c:	f862                	sd	s8,48(sp)
    8020581e:	0100                	addi	s0,sp,128
    80205820:	f8c43423          	sd	a2,-120(s0)
    80205824:	8b36                	mv	s6,a3
    80205826:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80205828:	00f706bb          	addw	a3,a4,a5
    8020582c:	0001c797          	auipc	a5,0x1c
    80205830:	c087a783          	lw	a5,-1016(a5) # 80221434 <fat+0xc>
    80205834:	04d7ea63          	bltu	a5,a3,80205888 <rw_clus+0x74>
    80205838:	ecce                	sd	s3,88(sp)
    8020583a:	e8d2                	sd	s4,80(sp)
    8020583c:	e4d6                	sd	s5,72(sp)
    8020583e:	f466                	sd	s9,40(sp)
    80205840:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80205842:	0001c797          	auipc	a5,0x1c
    80205846:	be678793          	addi	a5,a5,-1050 # 80221428 <fat>
    8020584a:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    8020584e:	ffe5099b          	addiw	s3,a0,-2
    80205852:	0127c603          	lbu	a2,18(a5)
    80205856:	02c989bb          	mulw	s3,s3,a2
    8020585a:	439c                	lw	a5,0(a5)
    8020585c:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80205860:	02d757bb          	divuw	a5,a4,a3
    80205864:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80205868:	02d7773b          	remuw	a4,a4,a3
    8020586c:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205870:	100c0763          	beqz	s8,8020597e <rw_clus+0x16a>
    80205874:	f4a6                	sd	s1,104(sp)
    80205876:	f0ca                	sd	s2,96(sp)
    80205878:	fc5e                	sd	s7,56(sp)
    8020587a:	f06a                	sd	s10,32(sp)
    8020587c:	ec6e                	sd	s11,24(sp)
    8020587e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80205880:	20000d93          	li	s11,512
        if (bad == -1) {
    80205884:	5d7d                	li	s10,-1
    80205886:	a89d                	j	802058fc <rw_clus+0xe8>
    80205888:	f4a6                	sd	s1,104(sp)
    8020588a:	f0ca                	sd	s2,96(sp)
    8020588c:	ecce                	sd	s3,88(sp)
    8020588e:	e8d2                	sd	s4,80(sp)
    80205890:	e4d6                	sd	s5,72(sp)
    80205892:	fc5e                	sd	s7,56(sp)
    80205894:	f466                	sd	s9,40(sp)
    80205896:	f06a                	sd	s10,32(sp)
    80205898:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020589a:	00004517          	auipc	a0,0x4
    8020589e:	2ee50513          	addi	a0,a0,750 # 80209b88 <etext+0xb88>
    802058a2:	ffffb097          	auipc	ra,0xffffb
    802058a6:	8a2080e7          	jalr	-1886(ra) # 80200144 <panic>
                bwrite(bp);
    802058aa:	854a                	mv	a0,s2
    802058ac:	ffffe097          	auipc	ra,0xffffe
    802058b0:	f3e080e7          	jalr	-194(ra) # 802037ea <bwrite>
        brelse(bp);
    802058b4:	854a                	mv	a0,s2
    802058b6:	ffffe097          	auipc	ra,0xffffe
    802058ba:	f70080e7          	jalr	-144(ra) # 80203826 <brelse>
        if (bad == -1) {
    802058be:	a02d                	j	802058e8 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    802058c0:	05890613          	addi	a2,s2,88
    802058c4:	1682                	slli	a3,a3,0x20
    802058c6:	9281                	srli	a3,a3,0x20
    802058c8:	963a                	add	a2,a2,a4
    802058ca:	85da                	mv	a1,s6
    802058cc:	f8843503          	ld	a0,-120(s0)
    802058d0:	ffffd097          	auipc	ra,0xffffd
    802058d4:	cb4080e7          	jalr	-844(ra) # 80202584 <either_copyout>
    802058d8:	8baa                	mv	s7,a0
        brelse(bp);
    802058da:	854a                	mv	a0,s2
    802058dc:	ffffe097          	auipc	ra,0xffffe
    802058e0:	f4a080e7          	jalr	-182(ra) # 80203826 <brelse>
        if (bad == -1) {
    802058e4:	09ab8f63          	beq	s7,s10,80205982 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802058e8:	01448a3b          	addw	s4,s1,s4
    802058ec:	01548abb          	addw	s5,s1,s5
    802058f0:	1482                	slli	s1,s1,0x20
    802058f2:	9081                	srli	s1,s1,0x20
    802058f4:	9b26                	add	s6,s6,s1
    802058f6:	2985                	addiw	s3,s3,1
    802058f8:	078a7d63          	bgeu	s4,s8,80205972 <rw_clus+0x15e>
        bp = bread(0, sec);
    802058fc:	85ce                	mv	a1,s3
    802058fe:	4501                	li	a0,0
    80205900:	ffffe097          	auipc	ra,0xffffe
    80205904:	dfa080e7          	jalr	-518(ra) # 802036fa <bread>
    80205908:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020590a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    8020590e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80205912:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80205916:	86be                	mv	a3,a5
    80205918:	2781                	sext.w	a5,a5
    8020591a:	0006059b          	sext.w	a1,a2
    8020591e:	00f5f363          	bgeu	a1,a5,80205924 <rw_clus+0x110>
    80205922:	86b2                	mv	a3,a2
    80205924:	0006849b          	sext.w	s1,a3
        if (write) {
    80205928:	f80c8ce3          	beqz	s9,802058c0 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    8020592c:	05890513          	addi	a0,s2,88
    80205930:	1682                	slli	a3,a3,0x20
    80205932:	9281                	srli	a3,a3,0x20
    80205934:	865a                	mv	a2,s6
    80205936:	f8843583          	ld	a1,-120(s0)
    8020593a:	953a                	add	a0,a0,a4
    8020593c:	ffffd097          	auipc	ra,0xffffd
    80205940:	c7e080e7          	jalr	-898(ra) # 802025ba <either_copyin>
    80205944:	f7a513e3          	bne	a0,s10,802058aa <rw_clus+0x96>
        brelse(bp);
    80205948:	854a                	mv	a0,s2
    8020594a:	ffffe097          	auipc	ra,0xffffe
    8020594e:	edc080e7          	jalr	-292(ra) # 80203826 <brelse>
    80205952:	74a6                	ld	s1,104(sp)
    80205954:	7906                	ld	s2,96(sp)
    80205956:	7be2                	ld	s7,56(sp)
    80205958:	7d02                	ld	s10,32(sp)
    8020595a:	6de2                	ld	s11,24(sp)
}
    8020595c:	8552                	mv	a0,s4
    8020595e:	69e6                	ld	s3,88(sp)
    80205960:	6a46                	ld	s4,80(sp)
    80205962:	6aa6                	ld	s5,72(sp)
    80205964:	7ca2                	ld	s9,40(sp)
    80205966:	70e6                	ld	ra,120(sp)
    80205968:	7446                	ld	s0,112(sp)
    8020596a:	6b06                	ld	s6,64(sp)
    8020596c:	7c42                	ld	s8,48(sp)
    8020596e:	6109                	addi	sp,sp,128
    80205970:	8082                	ret
    80205972:	74a6                	ld	s1,104(sp)
    80205974:	7906                	ld	s2,96(sp)
    80205976:	7be2                	ld	s7,56(sp)
    80205978:	7d02                	ld	s10,32(sp)
    8020597a:	6de2                	ld	s11,24(sp)
    8020597c:	b7c5                	j	8020595c <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    8020597e:	8a62                	mv	s4,s8
    80205980:	bff1                	j	8020595c <rw_clus+0x148>
    80205982:	74a6                	ld	s1,104(sp)
    80205984:	7906                	ld	s2,96(sp)
    80205986:	7be2                	ld	s7,56(sp)
    80205988:	7d02                	ld	s10,32(sp)
    8020598a:	6de2                	ld	s11,24(sp)
    8020598c:	bfc1                	j	8020595c <rw_clus+0x148>

000000008020598e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    8020598e:	7139                	addi	sp,sp,-64
    80205990:	fc06                	sd	ra,56(sp)
    80205992:	f822                	sd	s0,48(sp)
    80205994:	f426                	sd	s1,40(sp)
    80205996:	e852                	sd	s4,16(sp)
    80205998:	e456                	sd	s5,8(sp)
    8020599a:	0080                	addi	s0,sp,64
    8020599c:	8a2a                	mv	s4,a0
    8020599e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    802059a0:	0001c517          	auipc	a0,0x1c
    802059a4:	c1850513          	addi	a0,a0,-1000 # 802215b8 <ecache>
    802059a8:	ffffb097          	auipc	ra,0xffffb
    802059ac:	d46080e7          	jalr	-698(ra) # 802006ee <acquire>
    if (name) {
    802059b0:	080a8163          	beqz	s5,80205a32 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    802059b4:	0001c497          	auipc	s1,0x1c
    802059b8:	bc44b483          	ld	s1,-1084(s1) # 80221578 <root+0x128>
    802059bc:	0001c797          	auipc	a5,0x1c
    802059c0:	a9478793          	addi	a5,a5,-1388 # 80221450 <root>
    802059c4:	06f48763          	beq	s1,a5,80205a32 <eget+0xa4>
    802059c8:	f04a                	sd	s2,32(sp)
    802059ca:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    802059cc:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    802059ce:	89be                	mv	s3,a5
    802059d0:	a029                	j	802059da <eget+0x4c>
    802059d2:	1284b483          	ld	s1,296(s1)
    802059d6:	05348c63          	beq	s1,s3,80205a2e <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    802059da:	11649783          	lh	a5,278(s1)
    802059de:	ff279ae3          	bne	a5,s2,802059d2 <eget+0x44>
    802059e2:	1204b783          	ld	a5,288(s1)
    802059e6:	ff4796e3          	bne	a5,s4,802059d2 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    802059ea:	0ff00613          	li	a2,255
    802059ee:	85d6                	mv	a1,s5
    802059f0:	8526                	mv	a0,s1
    802059f2:	ffffb097          	auipc	ra,0xffffb
    802059f6:	e70080e7          	jalr	-400(ra) # 80200862 <strncmp>
    802059fa:	fd61                	bnez	a0,802059d2 <eget+0x44>
                if (ep->ref++ == 0) {
    802059fc:	1184a783          	lw	a5,280(s1)
    80205a00:	0017871b          	addiw	a4,a5,1
    80205a04:	10e4ac23          	sw	a4,280(s1)
    80205a08:	eb81                	bnez	a5,80205a18 <eget+0x8a>
                    ep->parent->ref++;
    80205a0a:	1204b703          	ld	a4,288(s1)
    80205a0e:	11872783          	lw	a5,280(a4)
    80205a12:	2785                	addiw	a5,a5,1
    80205a14:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80205a18:	0001c517          	auipc	a0,0x1c
    80205a1c:	ba050513          	addi	a0,a0,-1120 # 802215b8 <ecache>
    80205a20:	ffffb097          	auipc	ra,0xffffb
    80205a24:	d22080e7          	jalr	-734(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80205a28:	7902                	ld	s2,32(sp)
    80205a2a:	69e2                	ld	s3,24(sp)
    80205a2c:	a0a5                	j	80205a94 <eget+0x106>
    80205a2e:	7902                	ld	s2,32(sp)
    80205a30:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205a32:	0001c497          	auipc	s1,0x1c
    80205a36:	b4e4b483          	ld	s1,-1202(s1) # 80221580 <root+0x130>
    80205a3a:	0001c797          	auipc	a5,0x1c
    80205a3e:	a1678793          	addi	a5,a5,-1514 # 80221450 <root>
    80205a42:	00f48a63          	beq	s1,a5,80205a56 <eget+0xc8>
    80205a46:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80205a48:	1184a783          	lw	a5,280(s1)
    80205a4c:	cf99                	beqz	a5,80205a6a <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205a4e:	1304b483          	ld	s1,304(s1)
    80205a52:	fee49be3          	bne	s1,a4,80205a48 <eget+0xba>
    80205a56:	f04a                	sd	s2,32(sp)
    80205a58:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80205a5a:	00004517          	auipc	a0,0x4
    80205a5e:	14650513          	addi	a0,a0,326 # 80209ba0 <etext+0xba0>
    80205a62:	ffffa097          	auipc	ra,0xffffa
    80205a66:	6e2080e7          	jalr	1762(ra) # 80200144 <panic>
            ep->ref = 1;
    80205a6a:	4785                	li	a5,1
    80205a6c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80205a70:	114a4783          	lbu	a5,276(s4)
    80205a74:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80205a78:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80205a7c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80205a80:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80205a84:	0001c517          	auipc	a0,0x1c
    80205a88:	b3450513          	addi	a0,a0,-1228 # 802215b8 <ecache>
    80205a8c:	ffffb097          	auipc	ra,0xffffb
    80205a90:	cb6080e7          	jalr	-842(ra) # 80200742 <release>
    return 0;
}
    80205a94:	8526                	mv	a0,s1
    80205a96:	70e2                	ld	ra,56(sp)
    80205a98:	7442                	ld	s0,48(sp)
    80205a9a:	74a2                	ld	s1,40(sp)
    80205a9c:	6a42                	ld	s4,16(sp)
    80205a9e:	6aa2                	ld	s5,8(sp)
    80205aa0:	6121                	addi	sp,sp,64
    80205aa2:	8082                	ret

0000000080205aa4 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80205aa4:	7139                	addi	sp,sp,-64
    80205aa6:	fc06                	sd	ra,56(sp)
    80205aa8:	f822                	sd	s0,48(sp)
    80205aaa:	f426                	sd	s1,40(sp)
    80205aac:	f04a                	sd	s2,32(sp)
    80205aae:	0080                	addi	s0,sp,64
    80205ab0:	84aa                	mv	s1,a0
    80205ab2:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80205ab4:	00b5c703          	lbu	a4,11(a1)
    80205ab8:	47bd                	li	a5,15
    80205aba:	08f70463          	beq	a4,a5,80205b42 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80205abe:	4635                	li	a2,13
    80205ac0:	4581                	li	a1,0
    80205ac2:	ffffb097          	auipc	ra,0xffffb
    80205ac6:	cc8080e7          	jalr	-824(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205aca:	00094703          	lbu	a4,0(s2)
    80205ace:	02000793          	li	a5,32
    80205ad2:	0af70d63          	beq	a4,a5,80205b8c <read_entry_name+0xe8>
    80205ad6:	4785                	li	a5,1
    80205ad8:	02000613          	li	a2,32
    80205adc:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80205ade:	00f486b3          	add	a3,s1,a5
    80205ae2:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205ae6:	0007869b          	sext.w	a3,a5
    80205aea:	00f90733          	add	a4,s2,a5
    80205aee:	00074703          	lbu	a4,0(a4)
    80205af2:	00c70563          	beq	a4,a2,80205afc <read_entry_name+0x58>
    80205af6:	0785                	addi	a5,a5,1
    80205af8:	feb793e3          	bne	a5,a1,80205ade <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    80205afc:	00894703          	lbu	a4,8(s2)
    80205b00:	02000793          	li	a5,32
    80205b04:	00f70963          	beq	a4,a5,80205b16 <read_entry_name+0x72>
            buffer[i++] = '.';
    80205b08:	00d487b3          	add	a5,s1,a3
    80205b0c:	02e00713          	li	a4,46
    80205b10:	00e78023          	sb	a4,0(a5)
    80205b14:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205b16:	00890793          	addi	a5,s2,8
    80205b1a:	94b6                	add	s1,s1,a3
    80205b1c:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80205b1e:	02000693          	li	a3,32
    80205b22:	0007c703          	lbu	a4,0(a5)
    80205b26:	00d70863          	beq	a4,a3,80205b36 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    80205b2a:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205b2e:	0785                	addi	a5,a5,1
    80205b30:	0485                	addi	s1,s1,1
    80205b32:	ff2798e3          	bne	a5,s2,80205b22 <read_entry_name+0x7e>
        }
    }
}
    80205b36:	70e2                	ld	ra,56(sp)
    80205b38:	7442                	ld	s0,48(sp)
    80205b3a:	74a2                	ld	s1,40(sp)
    80205b3c:	7902                	ld	s2,32(sp)
    80205b3e:	6121                	addi	sp,sp,64
    80205b40:	8082                	ret
    80205b42:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80205b44:	4629                	li	a2,10
    80205b46:	0585                	addi	a1,a1,1
    80205b48:	fc040993          	addi	s3,s0,-64
    80205b4c:	854e                	mv	a0,s3
    80205b4e:	ffffb097          	auipc	ra,0xffffb
    80205b52:	c98080e7          	jalr	-872(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80205b56:	4615                	li	a2,5
    80205b58:	85ce                	mv	a1,s3
    80205b5a:	8526                	mv	a0,s1
    80205b5c:	ffffb097          	auipc	ra,0xffffb
    80205b60:	e06080e7          	jalr	-506(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80205b64:	4619                	li	a2,6
    80205b66:	00e90593          	addi	a1,s2,14
    80205b6a:	00548513          	addi	a0,s1,5
    80205b6e:	ffffb097          	auipc	ra,0xffffb
    80205b72:	df4080e7          	jalr	-524(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80205b76:	4609                	li	a2,2
    80205b78:	01c90593          	addi	a1,s2,28
    80205b7c:	00b48513          	addi	a0,s1,11
    80205b80:	ffffb097          	auipc	ra,0xffffb
    80205b84:	de2080e7          	jalr	-542(ra) # 80200962 <snstr>
    80205b88:	69e2                	ld	s3,24(sp)
    80205b8a:	b775                	j	80205b36 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205b8c:	4681                	li	a3,0
    80205b8e:	b7bd                	j	80205afc <read_entry_name+0x58>

0000000080205b90 <fat32_init>:
{
    80205b90:	7139                	addi	sp,sp,-64
    80205b92:	fc06                	sd	ra,56(sp)
    80205b94:	f822                	sd	s0,48(sp)
    80205b96:	f426                	sd	s1,40(sp)
    80205b98:	f04a                	sd	s2,32(sp)
    80205b9a:	ec4e                	sd	s3,24(sp)
    80205b9c:	e852                	sd	s4,16(sp)
    80205b9e:	e456                	sd	s5,8(sp)
    80205ba0:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80205ba2:	4581                	li	a1,0
    80205ba4:	4501                	li	a0,0
    80205ba6:	ffffe097          	auipc	ra,0xffffe
    80205baa:	b54080e7          	jalr	-1196(ra) # 802036fa <bread>
    80205bae:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80205bb0:	4615                	li	a2,5
    80205bb2:	00004597          	auipc	a1,0x4
    80205bb6:	00e58593          	addi	a1,a1,14 # 80209bc0 <etext+0xbc0>
    80205bba:	0aa50513          	addi	a0,a0,170
    80205bbe:	ffffb097          	auipc	ra,0xffffb
    80205bc2:	ca4080e7          	jalr	-860(ra) # 80200862 <strncmp>
    80205bc6:	16051863          	bnez	a0,80205d36 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80205bca:	0001c497          	auipc	s1,0x1c
    80205bce:	85e48493          	addi	s1,s1,-1954 # 80221428 <fat>
    80205bd2:	4609                	li	a2,2
    80205bd4:	06390593          	addi	a1,s2,99
    80205bd8:	0001c517          	auipc	a0,0x1c
    80205bdc:	86050513          	addi	a0,a0,-1952 # 80221438 <fat+0x10>
    80205be0:	ffffb097          	auipc	ra,0xffffb
    80205be4:	c06080e7          	jalr	-1018(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80205be8:	06594683          	lbu	a3,101(s2)
    80205bec:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80205bf0:	06695603          	lhu	a2,102(s2)
    80205bf4:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80205bf8:	06894703          	lbu	a4,104(s2)
    80205bfc:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80205c00:	07492783          	lw	a5,116(s2)
    80205c04:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80205c06:	07892783          	lw	a5,120(s2)
    80205c0a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80205c0c:	07c92583          	lw	a1,124(s2)
    80205c10:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80205c12:	08492503          	lw	a0,132(s2)
    80205c16:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80205c18:	02b7073b          	mulw	a4,a4,a1
    80205c1c:	9f31                	addw	a4,a4,a2
    80205c1e:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80205c20:	9f99                	subw	a5,a5,a4
    80205c22:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80205c24:	02d7d7bb          	divuw	a5,a5,a3
    80205c28:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80205c2a:	0104d783          	lhu	a5,16(s1)
    80205c2e:	02d787bb          	mulw	a5,a5,a3
    80205c32:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80205c34:	854a                	mv	a0,s2
    80205c36:	ffffe097          	auipc	ra,0xffffe
    80205c3a:	bf0080e7          	jalr	-1040(ra) # 80203826 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80205c3e:	0104d703          	lhu	a4,16(s1)
    80205c42:	20000793          	li	a5,512
    80205c46:	10f71063          	bne	a4,a5,80205d46 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80205c4a:	00004597          	auipc	a1,0x4
    80205c4e:	fae58593          	addi	a1,a1,-82 # 80209bf8 <etext+0xbf8>
    80205c52:	0001c517          	auipc	a0,0x1c
    80205c56:	96650513          	addi	a0,a0,-1690 # 802215b8 <ecache>
    80205c5a:	ffffb097          	auipc	ra,0xffffb
    80205c5e:	a50080e7          	jalr	-1456(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80205c62:	0001b497          	auipc	s1,0x1b
    80205c66:	7c648493          	addi	s1,s1,1990 # 80221428 <fat>
    80205c6a:	0001b917          	auipc	s2,0x1b
    80205c6e:	7e690913          	addi	s2,s2,2022 # 80221450 <root>
    80205c72:	16800613          	li	a2,360
    80205c76:	4581                	li	a1,0
    80205c78:	854a                	mv	a0,s2
    80205c7a:	ffffb097          	auipc	ra,0xffffb
    80205c7e:	b10080e7          	jalr	-1264(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80205c82:	00004597          	auipc	a1,0x4
    80205c86:	f7e58593          	addi	a1,a1,-130 # 80209c00 <etext+0xc00>
    80205c8a:	0001c517          	auipc	a0,0x1c
    80205c8e:	8fe50513          	addi	a0,a0,-1794 # 80221588 <root+0x138>
    80205c92:	ffffe097          	auipc	ra,0xffffe
    80205c96:	ca8080e7          	jalr	-856(ra) # 8020393a <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80205c9a:	47d1                	li	a5,20
    80205c9c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80205ca0:	50dc                	lw	a5,36(s1)
    80205ca2:	12f4aa23          	sw	a5,308(s1)
    80205ca6:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80205caa:	4785                	li	a5,1
    80205cac:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80205cb0:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80205cb4:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205cb8:	0001c497          	auipc	s1,0x1c
    80205cbc:	91848493          	addi	s1,s1,-1768 # 802215d0 <ecache+0x18>
        de->next = root.next;
    80205cc0:	0001b917          	auipc	s2,0x1b
    80205cc4:	76890913          	addi	s2,s2,1896 # 80221428 <fat>
        de->prev = &root;
    80205cc8:	0001ba97          	auipc	s5,0x1b
    80205ccc:	788a8a93          	addi	s5,s5,1928 # 80221450 <root>
        initsleeplock(&de->lock, "entry");
    80205cd0:	00004a17          	auipc	s4,0x4
    80205cd4:	f30a0a13          	addi	s4,s4,-208 # 80209c00 <etext+0xc00>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205cd8:	00020997          	auipc	s3,0x20
    80205cdc:	f4898993          	addi	s3,s3,-184 # 80225c20 <cons>
        de->dev = 0;
    80205ce0:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80205ce4:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80205ce8:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80205cec:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80205cf0:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80205cf4:	15093783          	ld	a5,336(s2)
    80205cf8:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80205cfc:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80205d00:	85d2                	mv	a1,s4
    80205d02:	13848513          	addi	a0,s1,312
    80205d06:	ffffe097          	auipc	ra,0xffffe
    80205d0a:	c34080e7          	jalr	-972(ra) # 8020393a <initsleeplock>
        root.next->prev = de;
    80205d0e:	15093783          	ld	a5,336(s2)
    80205d12:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80205d16:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d1a:	16848493          	addi	s1,s1,360
    80205d1e:	fd3491e3          	bne	s1,s3,80205ce0 <fat32_init+0x150>
}
    80205d22:	4501                	li	a0,0
    80205d24:	70e2                	ld	ra,56(sp)
    80205d26:	7442                	ld	s0,48(sp)
    80205d28:	74a2                	ld	s1,40(sp)
    80205d2a:	7902                	ld	s2,32(sp)
    80205d2c:	69e2                	ld	s3,24(sp)
    80205d2e:	6a42                	ld	s4,16(sp)
    80205d30:	6aa2                	ld	s5,8(sp)
    80205d32:	6121                	addi	sp,sp,64
    80205d34:	8082                	ret
        panic("not FAT32 volume");
    80205d36:	00004517          	auipc	a0,0x4
    80205d3a:	e9250513          	addi	a0,a0,-366 # 80209bc8 <etext+0xbc8>
    80205d3e:	ffffa097          	auipc	ra,0xffffa
    80205d42:	406080e7          	jalr	1030(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80205d46:	00004517          	auipc	a0,0x4
    80205d4a:	e9a50513          	addi	a0,a0,-358 # 80209be0 <etext+0xbe0>
    80205d4e:	ffffa097          	auipc	ra,0xffffa
    80205d52:	3f6080e7          	jalr	1014(ra) # 80200144 <panic>

0000000080205d56 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205d56:	10852783          	lw	a5,264(a0)
    80205d5a:	10d7e363          	bltu	a5,a3,80205e60 <eread+0x10a>
{
    80205d5e:	711d                	addi	sp,sp,-96
    80205d60:	ec86                	sd	ra,88(sp)
    80205d62:	e8a2                	sd	s0,80(sp)
    80205d64:	e0ca                	sd	s2,64(sp)
    80205d66:	f852                	sd	s4,48(sp)
    80205d68:	f456                	sd	s5,40(sp)
    80205d6a:	f05a                	sd	s6,32(sp)
    80205d6c:	ec5e                	sd	s7,24(sp)
    80205d6e:	1080                	addi	s0,sp,96
    80205d70:	8a2a                	mv	s4,a0
    80205d72:	8bae                	mv	s7,a1
    80205d74:	8ab2                	mv	s5,a2
    80205d76:	8936                	mv	s2,a3
    80205d78:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205d7a:	9eb9                	addw	a3,a3,a4
        return 0;
    80205d7c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205d7e:	0d26e363          	bltu	a3,s2,80205e44 <eread+0xee>
    80205d82:	100a4703          	lbu	a4,256(s4)
    80205d86:	8b41                	andi	a4,a4,16
    80205d88:	ef55                	bnez	a4,80205e44 <eread+0xee>
    80205d8a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80205d8c:	00d7f463          	bgeu	a5,a3,80205d94 <eread+0x3e>
        n = entry->file_size - off;
    80205d90:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205d94:	10ca2703          	lw	a4,268(s4)
    80205d98:	100007b7          	lui	a5,0x10000
    80205d9c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80205d9e:	08e7e863          	bltu	a5,a4,80205e2e <eread+0xd8>
    80205da2:	080b0863          	beqz	s6,80205e32 <eread+0xdc>
    80205da6:	e4a6                	sd	s1,72(sp)
    80205da8:	e862                	sd	s8,16(sp)
    80205daa:	e466                	sd	s9,8(sp)
    80205dac:	e06a                	sd	s10,0(sp)
    80205dae:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205db0:	0001bc97          	auipc	s9,0x1b
    80205db4:	678c8c93          	addi	s9,s9,1656 # 80221428 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205db8:	8c3e                	mv	s8,a5
    80205dba:	a82d                	j	80205df4 <eread+0x9e>
        if (n - tot < m) {
    80205dbc:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80205dc0:	87ea                	mv	a5,s10
    80205dc2:	86d6                	mv	a3,s5
    80205dc4:	865e                	mv	a2,s7
    80205dc6:	4581                	li	a1,0
    80205dc8:	10ca2503          	lw	a0,268(s4)
    80205dcc:	00000097          	auipc	ra,0x0
    80205dd0:	a48080e7          	jalr	-1464(ra) # 80205814 <rw_clus>
    80205dd4:	2501                	sext.w	a0,a0
    80205dd6:	06ad1063          	bne	s10,a0,80205e36 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205dda:	013489bb          	addw	s3,s1,s3
    80205dde:	0124893b          	addw	s2,s1,s2
    80205de2:	1482                	slli	s1,s1,0x20
    80205de4:	9081                	srli	s1,s1,0x20
    80205de6:	9aa6                	add	s5,s5,s1
    80205de8:	10ca2783          	lw	a5,268(s4)
    80205dec:	06fc6563          	bltu	s8,a5,80205e56 <eread+0x100>
    80205df0:	0369fa63          	bgeu	s3,s6,80205e24 <eread+0xce>
        reloc_clus(entry, off, 0);
    80205df4:	4601                	li	a2,0
    80205df6:	85ca                	mv	a1,s2
    80205df8:	8552                	mv	a0,s4
    80205dfa:	00000097          	auipc	ra,0x0
    80205dfe:	90a080e7          	jalr	-1782(ra) # 80205704 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e02:	00cca683          	lw	a3,12(s9)
    80205e06:	02d9763b          	remuw	a2,s2,a3
    80205e0a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205e0e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e12:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205e14:	84be                	mv	s1,a5
    80205e16:	2781                	sext.w	a5,a5
    80205e18:	0006861b          	sext.w	a2,a3
    80205e1c:	faf670e3          	bgeu	a2,a5,80205dbc <eread+0x66>
    80205e20:	84b6                	mv	s1,a3
    80205e22:	bf69                	j	80205dbc <eread+0x66>
    80205e24:	64a6                	ld	s1,72(sp)
    80205e26:	6c42                	ld	s8,16(sp)
    80205e28:	6ca2                	ld	s9,8(sp)
    80205e2a:	6d02                	ld	s10,0(sp)
    80205e2c:	a809                	j	80205e3e <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e2e:	4981                	li	s3,0
    80205e30:	a039                	j	80205e3e <eread+0xe8>
    80205e32:	89da                	mv	s3,s6
    80205e34:	a029                	j	80205e3e <eread+0xe8>
    80205e36:	64a6                	ld	s1,72(sp)
    80205e38:	6c42                	ld	s8,16(sp)
    80205e3a:	6ca2                	ld	s9,8(sp)
    80205e3c:	6d02                	ld	s10,0(sp)
    return tot;
    80205e3e:	0009851b          	sext.w	a0,s3
    80205e42:	79e2                	ld	s3,56(sp)
}
    80205e44:	60e6                	ld	ra,88(sp)
    80205e46:	6446                	ld	s0,80(sp)
    80205e48:	6906                	ld	s2,64(sp)
    80205e4a:	7a42                	ld	s4,48(sp)
    80205e4c:	7aa2                	ld	s5,40(sp)
    80205e4e:	7b02                	ld	s6,32(sp)
    80205e50:	6be2                	ld	s7,24(sp)
    80205e52:	6125                	addi	sp,sp,96
    80205e54:	8082                	ret
    80205e56:	64a6                	ld	s1,72(sp)
    80205e58:	6c42                	ld	s8,16(sp)
    80205e5a:	6ca2                	ld	s9,8(sp)
    80205e5c:	6d02                	ld	s10,0(sp)
    80205e5e:	b7c5                	j	80205e3e <eread+0xe8>
        return 0;
    80205e60:	4501                	li	a0,0
}
    80205e62:	8082                	ret

0000000080205e64 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205e64:	10852783          	lw	a5,264(a0)
    80205e68:	12d7e063          	bltu	a5,a3,80205f88 <ewrite+0x124>
{
    80205e6c:	711d                	addi	sp,sp,-96
    80205e6e:	ec86                	sd	ra,88(sp)
    80205e70:	e8a2                	sd	s0,80(sp)
    80205e72:	e0ca                	sd	s2,64(sp)
    80205e74:	f852                	sd	s4,48(sp)
    80205e76:	f456                	sd	s5,40(sp)
    80205e78:	f05a                	sd	s6,32(sp)
    80205e7a:	ec5e                	sd	s7,24(sp)
    80205e7c:	1080                	addi	s0,sp,96
    80205e7e:	8aaa                	mv	s5,a0
    80205e80:	8bae                	mv	s7,a1
    80205e82:	8a32                	mv	s4,a2
    80205e84:	8936                	mv	s2,a3
    80205e86:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205e88:	00e687bb          	addw	a5,a3,a4
    80205e8c:	10d7e063          	bltu	a5,a3,80205f8c <ewrite+0x128>
    80205e90:	02069793          	slli	a5,a3,0x20
    80205e94:	9381                	srli	a5,a5,0x20
    80205e96:	1702                	slli	a4,a4,0x20
    80205e98:	9301                	srli	a4,a4,0x20
    80205e9a:	97ba                	add	a5,a5,a4
    80205e9c:	577d                	li	a4,-1
    80205e9e:	9301                	srli	a4,a4,0x20
    80205ea0:	0ef76863          	bltu	a4,a5,80205f90 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80205ea4:	10054783          	lbu	a5,256(a0)
    80205ea8:	8b85                	andi	a5,a5,1
    80205eaa:	e7ed                	bnez	a5,80205f94 <ewrite+0x130>
    80205eac:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80205eae:	10452783          	lw	a5,260(a0)
    80205eb2:	cf81                	beqz	a5,80205eca <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205eb4:	0a0b0963          	beqz	s6,80205f66 <ewrite+0x102>
    80205eb8:	e4a6                	sd	s1,72(sp)
    80205eba:	e862                	sd	s8,16(sp)
    80205ebc:	e466                	sd	s9,8(sp)
    80205ebe:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205ec0:	0001bc17          	auipc	s8,0x1b
    80205ec4:	568c0c13          	addi	s8,s8,1384 # 80221428 <fat>
    80205ec8:	a891                	j	80205f1c <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80205eca:	11454503          	lbu	a0,276(a0)
    80205ece:	fffff097          	auipc	ra,0xfffff
    80205ed2:	676080e7          	jalr	1654(ra) # 80205544 <alloc_clus>
    80205ed6:	2501                	sext.w	a0,a0
    80205ed8:	10aaa223          	sw	a0,260(s5)
    80205edc:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80205ee0:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80205ee4:	4785                	li	a5,1
    80205ee6:	10fa8aa3          	sb	a5,277(s5)
    80205eea:	b7e9                	j	80205eb4 <ewrite+0x50>
        if (n - tot < m) {
    80205eec:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80205ef0:	87e6                	mv	a5,s9
    80205ef2:	86d2                	mv	a3,s4
    80205ef4:	865e                	mv	a2,s7
    80205ef6:	4585                	li	a1,1
    80205ef8:	10caa503          	lw	a0,268(s5)
    80205efc:	00000097          	auipc	ra,0x0
    80205f00:	918080e7          	jalr	-1768(ra) # 80205814 <rw_clus>
    80205f04:	2501                	sext.w	a0,a0
    80205f06:	04ac9363          	bne	s9,a0,80205f4c <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f0a:	013489bb          	addw	s3,s1,s3
    80205f0e:	0124893b          	addw	s2,s1,s2
    80205f12:	1482                	slli	s1,s1,0x20
    80205f14:	9081                	srli	s1,s1,0x20
    80205f16:	9a26                	add	s4,s4,s1
    80205f18:	0369fa63          	bgeu	s3,s6,80205f4c <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    80205f1c:	4605                	li	a2,1
    80205f1e:	85ca                	mv	a1,s2
    80205f20:	8556                	mv	a0,s5
    80205f22:	fffff097          	auipc	ra,0xfffff
    80205f26:	7e2080e7          	jalr	2018(ra) # 80205704 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205f2a:	00cc2683          	lw	a3,12(s8)
    80205f2e:	02d9763b          	remuw	a2,s2,a3
    80205f32:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205f36:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205f3a:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205f3c:	84be                	mv	s1,a5
    80205f3e:	2781                	sext.w	a5,a5
    80205f40:	0006861b          	sext.w	a2,a3
    80205f44:	faf674e3          	bgeu	a2,a5,80205eec <ewrite+0x88>
    80205f48:	84b6                	mv	s1,a3
    80205f4a:	b74d                	j	80205eec <ewrite+0x88>
        if(off > entry->file_size) {
    80205f4c:	108aa783          	lw	a5,264(s5)
    80205f50:	0127fd63          	bgeu	a5,s2,80205f6a <ewrite+0x106>
            entry->file_size = off;
    80205f54:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80205f58:	4785                	li	a5,1
    80205f5a:	10fa8aa3          	sb	a5,277(s5)
    80205f5e:	64a6                	ld	s1,72(sp)
    80205f60:	6c42                	ld	s8,16(sp)
    80205f62:	6ca2                	ld	s9,8(sp)
    80205f64:	a031                	j	80205f70 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f66:	89da                	mv	s3,s6
    80205f68:	a021                	j	80205f70 <ewrite+0x10c>
    80205f6a:	64a6                	ld	s1,72(sp)
    80205f6c:	6c42                	ld	s8,16(sp)
    80205f6e:	6ca2                	ld	s9,8(sp)
    return tot;
    80205f70:	0009851b          	sext.w	a0,s3
    80205f74:	79e2                	ld	s3,56(sp)
}
    80205f76:	60e6                	ld	ra,88(sp)
    80205f78:	6446                	ld	s0,80(sp)
    80205f7a:	6906                	ld	s2,64(sp)
    80205f7c:	7a42                	ld	s4,48(sp)
    80205f7e:	7aa2                	ld	s5,40(sp)
    80205f80:	7b02                	ld	s6,32(sp)
    80205f82:	6be2                	ld	s7,24(sp)
    80205f84:	6125                	addi	sp,sp,96
    80205f86:	8082                	ret
        return -1;
    80205f88:	557d                	li	a0,-1
}
    80205f8a:	8082                	ret
        return -1;
    80205f8c:	557d                	li	a0,-1
    80205f8e:	b7e5                	j	80205f76 <ewrite+0x112>
    80205f90:	557d                	li	a0,-1
    80205f92:	b7d5                	j	80205f76 <ewrite+0x112>
    80205f94:	557d                	li	a0,-1
    80205f96:	b7c5                	j	80205f76 <ewrite+0x112>

0000000080205f98 <formatname>:
{
    80205f98:	7179                	addi	sp,sp,-48
    80205f9a:	f406                	sd	ra,40(sp)
    80205f9c:	f022                	sd	s0,32(sp)
    80205f9e:	ec26                	sd	s1,24(sp)
    80205fa0:	e84a                	sd	s2,16(sp)
    80205fa2:	1800                	addi	s0,sp,48
    80205fa4:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80205fa6:	02000793          	li	a5,32
    80205faa:	02e00713          	li	a4,46
    80205fae:	a011                	j	80205fb2 <formatname+0x1a>
    80205fb0:	0485                	addi	s1,s1,1
    80205fb2:	0004c583          	lbu	a1,0(s1)
    80205fb6:	fef58de3          	beq	a1,a5,80205fb0 <formatname+0x18>
    80205fba:	fee58be3          	beq	a1,a4,80205fb0 <formatname+0x18>
    for (p = name; *p; p++) {
    80205fbe:	c5a9                	beqz	a1,80206008 <formatname+0x70>
    80205fc0:	e44e                	sd	s3,8(sp)
    80205fc2:	e052                	sd	s4,0(sp)
    80205fc4:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80205fc6:	49fd                	li	s3,31
    80205fc8:	00009a17          	auipc	s4,0x9
    80205fcc:	e00a0a13          	addi	s4,s4,-512 # 8020edc8 <illegal.1>
    80205fd0:	04b9f063          	bgeu	s3,a1,80206010 <formatname+0x78>
    80205fd4:	8552                	mv	a0,s4
    80205fd6:	ffffb097          	auipc	ra,0xffffb
    80205fda:	a0a080e7          	jalr	-1526(ra) # 802009e0 <strchr>
    80205fde:	e131                	bnez	a0,80206022 <formatname+0x8a>
    for (p = name; *p; p++) {
    80205fe0:	0905                	addi	s2,s2,1
    80205fe2:	00094583          	lbu	a1,0(s2)
    80205fe6:	f5ed                	bnez	a1,80205fd0 <formatname+0x38>
    80205fe8:	69a2                	ld	s3,8(sp)
    80205fea:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    80205fec:	02000713          	li	a4,32
    80205ff0:	86ca                	mv	a3,s2
    while (p-- > name) {
    80205ff2:	0124fd63          	bgeu	s1,s2,8020600c <formatname+0x74>
        if (*p != ' ') {
    80205ff6:	197d                	addi	s2,s2,-1
    80205ff8:	00094783          	lbu	a5,0(s2)
    80205ffc:	fee78ae3          	beq	a5,a4,80205ff0 <formatname+0x58>
            p[1] = '\0';
    80206000:	00068023          	sb	zero,0(a3)
    return name;
    80206004:	8526                	mv	a0,s1
            break;
    80206006:	a801                	j	80206016 <formatname+0x7e>
    for (p = name; *p; p++) {
    80206008:	8926                	mv	s2,s1
    8020600a:	b7cd                	j	80205fec <formatname+0x54>
    return name;
    8020600c:	8526                	mv	a0,s1
    8020600e:	a021                	j	80206016 <formatname+0x7e>
            return 0;
    80206010:	4501                	li	a0,0
    80206012:	69a2                	ld	s3,8(sp)
    80206014:	6a02                	ld	s4,0(sp)
}
    80206016:	70a2                	ld	ra,40(sp)
    80206018:	7402                	ld	s0,32(sp)
    8020601a:	64e2                	ld	s1,24(sp)
    8020601c:	6942                	ld	s2,16(sp)
    8020601e:	6145                	addi	sp,sp,48
    80206020:	8082                	ret
            return 0;
    80206022:	4501                	li	a0,0
    80206024:	69a2                	ld	s3,8(sp)
    80206026:	6a02                	ld	s4,0(sp)
    80206028:	b7fd                	j	80206016 <formatname+0x7e>

000000008020602a <cal_checksum>:
{
    8020602a:	1141                	addi	sp,sp,-16
    8020602c:	e422                	sd	s0,8(sp)
    8020602e:	0800                	addi	s0,sp,16
    80206030:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80206032:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80206036:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80206038:	0015579b          	srliw	a5,a0,0x1
    8020603c:	0075151b          	slliw	a0,a0,0x7
    80206040:	8fc9                	or	a5,a5,a0
    80206042:	0705                	addi	a4,a4,1
    80206044:	fff74683          	lbu	a3,-1(a4)
    80206048:	97b6                	add	a5,a5,a3
    8020604a:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    8020604e:	fee615e3          	bne	a2,a4,80206038 <cal_checksum+0xe>
}
    80206052:	6422                	ld	s0,8(sp)
    80206054:	0141                	addi	sp,sp,16
    80206056:	8082                	ret

0000000080206058 <emake>:
{
    80206058:	7131                	addi	sp,sp,-192
    8020605a:	fd06                	sd	ra,184(sp)
    8020605c:	f922                	sd	s0,176(sp)
    8020605e:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206060:	10054783          	lbu	a5,256(a0)
    80206064:	8bc1                	andi	a5,a5,16
    80206066:	cfc9                	beqz	a5,80206100 <emake+0xa8>
    80206068:	e952                	sd	s4,144(sp)
    8020606a:	f8e2                	sd	s8,112(sp)
    8020606c:	f4e6                	sd	s9,104(sp)
    8020606e:	8a2a                	mv	s4,a0
    80206070:	8cae                	mv	s9,a1
    80206072:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80206074:	01f67793          	andi	a5,a2,31
    80206078:	e7dd                	bnez	a5,80206126 <emake+0xce>
    memset(&de, 0, sizeof(de));
    8020607a:	02000613          	li	a2,32
    8020607e:	4581                	li	a1,0
    80206080:	f7040513          	addi	a0,s0,-144
    80206084:	ffffa097          	auipc	ra,0xffffa
    80206088:	706080e7          	jalr	1798(ra) # 8020078a <memset>
    if (off <= 32) {
    8020608c:	02000793          	li	a5,32
    80206090:	0d87e763          	bltu	a5,s8,8020615e <emake+0x106>
        if (off == 0) {
    80206094:	0a0c1963          	bnez	s8,80206146 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80206098:	462d                	li	a2,11
    8020609a:	00004597          	auipc	a1,0x4
    8020609e:	b9658593          	addi	a1,a1,-1130 # 80209c30 <etext+0xc30>
    802060a2:	f7040513          	addi	a0,s0,-144
    802060a6:	ffffa097          	auipc	ra,0xffffa
    802060aa:	7f2080e7          	jalr	2034(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    802060ae:	47c1                	li	a5,16
    802060b0:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    802060b4:	104ca783          	lw	a5,260(s9)
    802060b8:	0107d71b          	srliw	a4,a5,0x10
    802060bc:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    802060c0:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    802060c4:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    802060c8:	4605                	li	a2,1
    802060ca:	85e2                	mv	a1,s8
    802060cc:	8552                	mv	a0,s4
    802060ce:	fffff097          	auipc	ra,0xfffff
    802060d2:	636080e7          	jalr	1590(ra) # 80205704 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802060d6:	02000793          	li	a5,32
    802060da:	0005071b          	sext.w	a4,a0
    802060de:	f7040693          	addi	a3,s0,-144
    802060e2:	4601                	li	a2,0
    802060e4:	4585                	li	a1,1
    802060e6:	10ca2503          	lw	a0,268(s4)
    802060ea:	fffff097          	auipc	ra,0xfffff
    802060ee:	72a080e7          	jalr	1834(ra) # 80205814 <rw_clus>
    802060f2:	6a4a                	ld	s4,144(sp)
    802060f4:	7c46                	ld	s8,112(sp)
    802060f6:	7ca6                	ld	s9,104(sp)
}
    802060f8:	70ea                	ld	ra,184(sp)
    802060fa:	744a                	ld	s0,176(sp)
    802060fc:	6129                	addi	sp,sp,192
    802060fe:	8082                	ret
    80206100:	f526                	sd	s1,168(sp)
    80206102:	f14a                	sd	s2,160(sp)
    80206104:	ed4e                	sd	s3,152(sp)
    80206106:	e952                	sd	s4,144(sp)
    80206108:	e556                	sd	s5,136(sp)
    8020610a:	e15a                	sd	s6,128(sp)
    8020610c:	fcde                	sd	s7,120(sp)
    8020610e:	f8e2                	sd	s8,112(sp)
    80206110:	f4e6                	sd	s9,104(sp)
    80206112:	f0ea                	sd	s10,96(sp)
    80206114:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80206116:	00004517          	auipc	a0,0x4
    8020611a:	af250513          	addi	a0,a0,-1294 # 80209c08 <etext+0xc08>
    8020611e:	ffffa097          	auipc	ra,0xffffa
    80206122:	026080e7          	jalr	38(ra) # 80200144 <panic>
    80206126:	f526                	sd	s1,168(sp)
    80206128:	f14a                	sd	s2,160(sp)
    8020612a:	ed4e                	sd	s3,152(sp)
    8020612c:	e556                	sd	s5,136(sp)
    8020612e:	e15a                	sd	s6,128(sp)
    80206130:	fcde                	sd	s7,120(sp)
    80206132:	f0ea                	sd	s10,96(sp)
    80206134:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80206136:	00004517          	auipc	a0,0x4
    8020613a:	ae250513          	addi	a0,a0,-1310 # 80209c18 <etext+0xc18>
    8020613e:	ffffa097          	auipc	ra,0xffffa
    80206142:	006080e7          	jalr	6(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80206146:	462d                	li	a2,11
    80206148:	00004597          	auipc	a1,0x4
    8020614c:	af858593          	addi	a1,a1,-1288 # 80209c40 <etext+0xc40>
    80206150:	f7040513          	addi	a0,s0,-144
    80206154:	ffffa097          	auipc	ra,0xffffa
    80206158:	744080e7          	jalr	1860(ra) # 80200898 <strncpy>
    8020615c:	bf89                	j	802060ae <emake+0x56>
    8020615e:	f526                	sd	s1,168(sp)
    80206160:	f14a                	sd	s2,160(sp)
    80206162:	ed4e                	sd	s3,152(sp)
    80206164:	e556                	sd	s5,136(sp)
    80206166:	e15a                	sd	s6,128(sp)
    80206168:	fcde                	sd	s7,120(sp)
    8020616a:	f0ea                	sd	s10,96(sp)
    8020616c:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    8020616e:	84e6                	mv	s1,s9
    80206170:	8566                	mv	a0,s9
    80206172:	ffffa097          	auipc	ra,0xffffa
    80206176:	794080e7          	jalr	1940(ra) # 80200906 <strlen>
    8020617a:	f4a43c23          	sd	a0,-168(s0)
    8020617e:	00c5071b          	addiw	a4,a0,12
    80206182:	47b5                	li	a5,13
    80206184:	02f747bb          	divw	a5,a4,a5
    80206188:	f4f42823          	sw	a5,-176(s0)
    8020618c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80206190:	4631                	li	a2,12
    80206192:	4581                	li	a1,0
    80206194:	f6040513          	addi	a0,s0,-160
    80206198:	ffffa097          	auipc	ra,0xffffa
    8020619c:	5f2080e7          	jalr	1522(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802061a0:	8566                	mv	a0,s9
    802061a2:	ffffa097          	auipc	ra,0xffffa
    802061a6:	764080e7          	jalr	1892(ra) # 80200906 <strlen>
    802061aa:	fff5079b          	addiw	a5,a0,-1
    802061ae:	0207cd63          	bltz	a5,802061e8 <emake+0x190>
    802061b2:	97e6                	add	a5,a5,s9
    802061b4:	ffec8693          	addi	a3,s9,-2
    802061b8:	96aa                	add	a3,a3,a0
    802061ba:	fff5071b          	addiw	a4,a0,-1
    802061be:	1702                	slli	a4,a4,0x20
    802061c0:	9301                	srli	a4,a4,0x20
    802061c2:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    802061c4:	02e00613          	li	a2,46
    802061c8:	89be                	mv	s3,a5
    802061ca:	0007c703          	lbu	a4,0(a5)
    802061ce:	00c70663          	beq	a4,a2,802061da <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802061d2:	17fd                	addi	a5,a5,-1
    802061d4:	fed79ae3          	bne	a5,a3,802061c8 <emake+0x170>
    char c, *p = name;
    802061d8:	89e6                	mv	s3,s9
                c = '_';
    802061da:	4901                	li	s2,0
        if (i == 8 && p) {
    802061dc:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    802061de:	02000b93          	li	s7,32
        if (c == '.') {
    802061e2:	02e00d93          	li	s11,46
    802061e6:	a8e5                	j	802062de <emake+0x286>
    char c, *p = name;
    802061e8:	89e6                	mv	s3,s9
    802061ea:	bfc5                	j	802061da <emake+0x182>
        if (i == 8 && p) {
    802061ec:	10098063          	beqz	s3,802062ec <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    802061f0:	0985                	addi	s3,s3,1
    802061f2:	0959f763          	bgeu	s3,s5,80206280 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    802061f6:	f6040793          	addi	a5,s0,-160
    802061fa:	97ca                	add	a5,a5,s2
    802061fc:	f6140713          	addi	a4,s0,-159
    80206200:	974a                	add	a4,a4,s2
    80206202:	46a9                	li	a3,10
    80206204:	412686bb          	subw	a3,a3,s2
    80206208:	1682                	slli	a3,a3,0x20
    8020620a:	9281                	srli	a3,a3,0x20
    8020620c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    8020620e:	02000693          	li	a3,32
    80206212:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80206216:	0785                	addi	a5,a5,1
    80206218:	fee79de3          	bne	a5,a4,80206212 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    8020621c:	f6040513          	addi	a0,s0,-160
    80206220:	00000097          	auipc	ra,0x0
    80206224:	e0a080e7          	jalr	-502(ra) # 8020602a <cal_checksum>
    80206228:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    8020622c:	47bd                	li	a5,15
    8020622e:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80206232:	f5843783          	ld	a5,-168(s0)
    80206236:	14f05763          	blez	a5,80206384 <emake+0x32c>
    8020623a:	f5042783          	lw	a5,-176(s0)
    8020623e:	37fd                	addiw	a5,a5,-1
    80206240:	f4f42223          	sw	a5,-188(s0)
    80206244:	00179a9b          	slliw	s5,a5,0x1
    80206248:	00fa8abb          	addw	s5,s5,a5
    8020624c:	002a9a9b          	slliw	s5,s5,0x2
    80206250:	00fa8abb          	addw	s5,s5,a5
    80206254:	9ae6                	add	s5,s5,s9
    80206256:	89ea                	mv	s3,s10
    80206258:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020625a:	4b05                	li	s6,1
            int end = 0;
    8020625c:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020625e:	f7140793          	addi	a5,s0,-143
    80206262:	f4f43423          	sd	a5,-184(s0)
    80206266:	0ff00493          	li	s1,255
                switch (j) {
    8020626a:	f7e40793          	addi	a5,s0,-130
    8020626e:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206272:	f8c40793          	addi	a5,s0,-116
    80206276:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020627a:	f7040d93          	addi	s11,s0,-144
    8020627e:	a8d9                	j	80206354 <emake+0x2fc>
                name = p + 1, p = 0;
    80206280:	8ace                	mv	s5,s3
    80206282:	4981                	li	s3,0
    80206284:	a019                	j	8020628a <emake+0x232>
            if (name > p) {                    // last '.'
    80206286:	0159e463          	bltu	s3,s5,8020628e <emake+0x236>
                c = '_';
    8020628a:	87ca                	mv	a5,s2
    8020628c:	a0b9                	j	802062da <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020628e:	4621                	li	a2,8
    80206290:	4126063b          	subw	a2,a2,s2
    80206294:	02000593          	li	a1,32
    80206298:	f6040513          	addi	a0,s0,-160
    8020629c:	954a                	add	a0,a0,s2
    8020629e:	ffffa097          	auipc	ra,0xffffa
    802062a2:	4ec080e7          	jalr	1260(ra) # 8020078a <memset>
                i = 8, p = 0;
    802062a6:	4981                	li	s3,0
    802062a8:	4921                	li	s2,8
    802062aa:	b7c5                	j	8020628a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    802062ac:	85a6                	mv	a1,s1
    802062ae:	00009517          	auipc	a0,0x9
    802062b2:	b2a50513          	addi	a0,a0,-1238 # 8020edd8 <illegal.0>
    802062b6:	ffffa097          	auipc	ra,0xffffa
    802062ba:	72a080e7          	jalr	1834(ra) # 802009e0 <strchr>
    802062be:	c119                	beqz	a0,802062c4 <emake+0x26c>
                c = '_';
    802062c0:	05f00493          	li	s1,95
        shortname[i++] = c;
    802062c4:	0019079b          	addiw	a5,s2,1
    802062c8:	f9090713          	addi	a4,s2,-112
    802062cc:	00870933          	add	s2,a4,s0
    802062d0:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802062d4:	4729                	li	a4,10
    802062d6:	f4f743e3          	blt	a4,a5,8020621c <emake+0x1c4>
                c = '_';
    802062da:	84d6                	mv	s1,s5
    802062dc:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802062de:	00148a93          	addi	s5,s1,1
    802062e2:	0004c483          	lbu	s1,0(s1)
    802062e6:	d881                	beqz	s1,802061f6 <emake+0x19e>
        if (i == 8 && p) {
    802062e8:	f16902e3          	beq	s2,s6,802061ec <emake+0x194>
        if (c == ' ') { continue; }
    802062ec:	f9748fe3          	beq	s1,s7,8020628a <emake+0x232>
        if (c == '.') {
    802062f0:	f9b48be3          	beq	s1,s11,80206286 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    802062f4:	f9f4879b          	addiw	a5,s1,-97
    802062f8:	0ff7f793          	zext.b	a5,a5
    802062fc:	4765                	li	a4,25
    802062fe:	faf767e3          	bltu	a4,a5,802062ac <emake+0x254>
            c += 'A' - 'a';
    80206302:	3481                	addiw	s1,s1,-32
    80206304:	0ff4f493          	zext.b	s1,s1
    80206308:	bf75                	j	802062c4 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020630a:	0407e793          	ori	a5,a5,64
    8020630e:	a0b9                	j	8020635c <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    80206310:	00054683          	lbu	a3,0(a0)
    80206314:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    80206318:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    8020631c:	0505                	addi	a0,a0,1
                    *w++ = 0;
    8020631e:	864a                	mv	a2,s2
    80206320:	a8cd                	j	80206412 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    80206322:	865a                	mv	a2,s6
    80206324:	85de                	mv	a1,s7
    80206326:	8552                	mv	a0,s4
    80206328:	fffff097          	auipc	ra,0xfffff
    8020632c:	3dc080e7          	jalr	988(ra) # 80205704 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    80206330:	02000793          	li	a5,32
    80206334:	0005071b          	sext.w	a4,a0
    80206338:	86ee                	mv	a3,s11
    8020633a:	864a                	mv	a2,s2
    8020633c:	85da                	mv	a1,s6
    8020633e:	10ca2503          	lw	a0,268(s4)
    80206342:	fffff097          	auipc	ra,0xfffff
    80206346:	4d2080e7          	jalr	1234(ra) # 80205814 <rw_clus>
            off += sizeof(de);
    8020634a:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    8020634e:	1acd                	addi	s5,s5,-13
    80206350:	02098263          	beqz	s3,80206374 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80206354:	0ff9f793          	zext.b	a5,s3
    80206358:	fba789e3          	beq	a5,s10,8020630a <emake+0x2b2>
    8020635c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80206360:	39fd                	addiw	s3,s3,-1
    80206362:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206364:	87da                	mv	a5,s6
            int end = 0;
    80206366:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80206368:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    8020636c:	4895                	li	a7,5
    8020636e:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206370:	4e39                	li	t3,14
    80206372:	a859                	j	80206408 <emake+0x3b0>
    80206374:	020c0c1b          	addiw	s8,s8,32
    80206378:	f4442783          	lw	a5,-188(s0)
    8020637c:	0057979b          	slliw	a5,a5,0x5
    80206380:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80206384:	02000613          	li	a2,32
    80206388:	4581                	li	a1,0
    8020638a:	f7040493          	addi	s1,s0,-144
    8020638e:	8526                	mv	a0,s1
    80206390:	ffffa097          	auipc	ra,0xffffa
    80206394:	3fa080e7          	jalr	1018(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206398:	462d                	li	a2,11
    8020639a:	f6040593          	addi	a1,s0,-160
    8020639e:	8526                	mv	a0,s1
    802063a0:	ffffa097          	auipc	ra,0xffffa
    802063a4:	4f8080e7          	jalr	1272(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    802063a8:	100cc783          	lbu	a5,256(s9)
    802063ac:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    802063b0:	104ca783          	lw	a5,260(s9)
    802063b4:	0107d71b          	srliw	a4,a5,0x10
    802063b8:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    802063bc:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    802063c0:	108ca783          	lw	a5,264(s9)
    802063c4:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    802063c8:	4605                	li	a2,1
    802063ca:	85e2                	mv	a1,s8
    802063cc:	8552                	mv	a0,s4
    802063ce:	fffff097          	auipc	ra,0xfffff
    802063d2:	336080e7          	jalr	822(ra) # 80205704 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802063d6:	02000793          	li	a5,32
    802063da:	0005071b          	sext.w	a4,a0
    802063de:	86a6                	mv	a3,s1
    802063e0:	4601                	li	a2,0
    802063e2:	4585                	li	a1,1
    802063e4:	10ca2503          	lw	a0,268(s4)
    802063e8:	fffff097          	auipc	ra,0xfffff
    802063ec:	42c080e7          	jalr	1068(ra) # 80205814 <rw_clus>
}
    802063f0:	74aa                	ld	s1,168(sp)
    802063f2:	790a                	ld	s2,160(sp)
    802063f4:	69ea                	ld	s3,152(sp)
    802063f6:	6aaa                	ld	s5,136(sp)
    802063f8:	6b0a                	ld	s6,128(sp)
    802063fa:	7be6                	ld	s7,120(sp)
    802063fc:	7d06                	ld	s10,96(sp)
    802063fe:	6de6                	ld	s11,88(sp)
    80206400:	b9cd                	j	802060f2 <emake+0x9a>
                switch (j) {
    80206402:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206406:	2785                	addiw	a5,a5,1
                if (end) {
    80206408:	d581                	beqz	a1,80206310 <emake+0x2b8>
                    *w++ = 0xff;
    8020640a:	00270813          	addi	a6,a4,2
    8020640e:	86a6                	mv	a3,s1
    80206410:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80206412:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    80206416:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    8020641a:	ff1784e3          	beq	a5,a7,80206402 <emake+0x3aa>
    8020641e:	00678763          	beq	a5,t1,8020642c <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206422:	2785                	addiw	a5,a5,1
    80206424:	efc78fe3          	beq	a5,t3,80206322 <emake+0x2ca>
    80206428:	8742                	mv	a4,a6
    8020642a:	bff9                	j	80206408 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    8020642c:	f5043703          	ld	a4,-176(s0)
    80206430:	bfd9                	j	80206406 <emake+0x3ae>

0000000080206432 <edup>:
{
    80206432:	1101                	addi	sp,sp,-32
    80206434:	ec06                	sd	ra,24(sp)
    80206436:	e822                	sd	s0,16(sp)
    80206438:	e426                	sd	s1,8(sp)
    8020643a:	1000                	addi	s0,sp,32
    8020643c:	84aa                	mv	s1,a0
    if (entry != 0) {
    8020643e:	c515                	beqz	a0,8020646a <edup+0x38>
        acquire(&ecache.lock);
    80206440:	0001b517          	auipc	a0,0x1b
    80206444:	17850513          	addi	a0,a0,376 # 802215b8 <ecache>
    80206448:	ffffa097          	auipc	ra,0xffffa
    8020644c:	2a6080e7          	jalr	678(ra) # 802006ee <acquire>
        entry->ref++;
    80206450:	1184a783          	lw	a5,280(s1)
    80206454:	2785                	addiw	a5,a5,1
    80206456:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020645a:	0001b517          	auipc	a0,0x1b
    8020645e:	15e50513          	addi	a0,a0,350 # 802215b8 <ecache>
    80206462:	ffffa097          	auipc	ra,0xffffa
    80206466:	2e0080e7          	jalr	736(ra) # 80200742 <release>
}
    8020646a:	8526                	mv	a0,s1
    8020646c:	60e2                	ld	ra,24(sp)
    8020646e:	6442                	ld	s0,16(sp)
    80206470:	64a2                	ld	s1,8(sp)
    80206472:	6105                	addi	sp,sp,32
    80206474:	8082                	ret

0000000080206476 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80206476:	11554783          	lbu	a5,277(a0)
    8020647a:	c3e5                	beqz	a5,8020655a <eupdate+0xe4>
{
    8020647c:	711d                	addi	sp,sp,-96
    8020647e:	ec86                	sd	ra,88(sp)
    80206480:	e8a2                	sd	s0,80(sp)
    80206482:	e4a6                	sd	s1,72(sp)
    80206484:	1080                	addi	s0,sp,96
    80206486:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80206488:	11651703          	lh	a4,278(a0)
    8020648c:	4785                	li	a5,1
    8020648e:	00f70763          	beq	a4,a5,8020649c <eupdate+0x26>
}
    80206492:	60e6                	ld	ra,88(sp)
    80206494:	6446                	ld	s0,80(sp)
    80206496:	64a6                	ld	s1,72(sp)
    80206498:	6125                	addi	sp,sp,96
    8020649a:	8082                	ret
    8020649c:	e0ca                	sd	s2,64(sp)
    8020649e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    802064a0:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    802064a4:	4601                	li	a2,0
    802064a6:	11c52583          	lw	a1,284(a0)
    802064aa:	12053503          	ld	a0,288(a0)
    802064ae:	fffff097          	auipc	ra,0xfffff
    802064b2:	256080e7          	jalr	598(ra) # 80205704 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    802064b6:	1204b803          	ld	a6,288(s1)
    802064ba:	4785                	li	a5,1
    802064bc:	0005071b          	sext.w	a4,a0
    802064c0:	fcc40693          	addi	a3,s0,-52
    802064c4:	4601                	li	a2,0
    802064c6:	4581                	li	a1,0
    802064c8:	10c82503          	lw	a0,268(a6)
    802064cc:	fffff097          	auipc	ra,0xfffff
    802064d0:	348080e7          	jalr	840(ra) # 80205814 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802064d4:	fcc42583          	lw	a1,-52(s0)
    802064d8:	fbf5f593          	andi	a1,a1,-65
    802064dc:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    802064e0:	0055959b          	slliw	a1,a1,0x5
    802064e4:	11c4a783          	lw	a5,284(s1)
    802064e8:	4601                	li	a2,0
    802064ea:	9dbd                	addw	a1,a1,a5
    802064ec:	1204b503          	ld	a0,288(s1)
    802064f0:	fffff097          	auipc	ra,0xfffff
    802064f4:	214080e7          	jalr	532(ra) # 80205704 <reloc_clus>
    802064f8:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    802064fc:	1204b503          	ld	a0,288(s1)
    80206500:	02000793          	li	a5,32
    80206504:	874e                	mv	a4,s3
    80206506:	fa840913          	addi	s2,s0,-88
    8020650a:	86ca                	mv	a3,s2
    8020650c:	4601                	li	a2,0
    8020650e:	4581                	li	a1,0
    80206510:	10c52503          	lw	a0,268(a0)
    80206514:	fffff097          	auipc	ra,0xfffff
    80206518:	300080e7          	jalr	768(ra) # 80205814 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    8020651c:	1044a783          	lw	a5,260(s1)
    80206520:	0107d71b          	srliw	a4,a5,0x10
    80206524:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    80206528:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    8020652c:	1084a783          	lw	a5,264(s1)
    80206530:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206534:	1204b503          	ld	a0,288(s1)
    80206538:	02000793          	li	a5,32
    8020653c:	874e                	mv	a4,s3
    8020653e:	86ca                	mv	a3,s2
    80206540:	4601                	li	a2,0
    80206542:	4585                	li	a1,1
    80206544:	10c52503          	lw	a0,268(a0)
    80206548:	fffff097          	auipc	ra,0xfffff
    8020654c:	2cc080e7          	jalr	716(ra) # 80205814 <rw_clus>
    entry->dirty = 0;
    80206550:	10048aa3          	sb	zero,277(s1)
    80206554:	6906                	ld	s2,64(sp)
    80206556:	79e2                	ld	s3,56(sp)
    80206558:	bf2d                	j	80206492 <eupdate+0x1c>
    8020655a:	8082                	ret

000000008020655c <eremove>:
    if (entry->valid != 1) { return; }
    8020655c:	11651703          	lh	a4,278(a0)
    80206560:	4785                	li	a5,1
    80206562:	00f70363          	beq	a4,a5,80206568 <eremove+0xc>
    80206566:	8082                	ret
{
    80206568:	715d                	addi	sp,sp,-80
    8020656a:	e486                	sd	ra,72(sp)
    8020656c:	e0a2                	sd	s0,64(sp)
    8020656e:	fc26                	sd	s1,56(sp)
    80206570:	f84a                	sd	s2,48(sp)
    80206572:	f44e                	sd	s3,40(sp)
    80206574:	f052                	sd	s4,32(sp)
    80206576:	ec56                	sd	s5,24(sp)
    80206578:	0880                	addi	s0,sp,80
    8020657a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020657c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80206580:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80206584:	4601                	li	a2,0
    80206586:	85d2                	mv	a1,s4
    80206588:	12053503          	ld	a0,288(a0)
    8020658c:	fffff097          	auipc	ra,0xfffff
    80206590:	178080e7          	jalr	376(ra) # 80205704 <reloc_clus>
    80206594:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80206598:	1209b503          	ld	a0,288(s3)
    8020659c:	4785                	li	a5,1
    8020659e:	8726                	mv	a4,s1
    802065a0:	fbc40693          	addi	a3,s0,-68
    802065a4:	4601                	li	a2,0
    802065a6:	4581                	li	a1,0
    802065a8:	10c52503          	lw	a0,268(a0)
    802065ac:	fffff097          	auipc	ra,0xfffff
    802065b0:	268080e7          	jalr	616(ra) # 80205814 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802065b4:	fbc42783          	lw	a5,-68(s0)
    802065b8:	fbf7f793          	andi	a5,a5,-65
    802065bc:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    802065c0:	5795                	li	a5,-27
    802065c2:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    802065c6:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    802065c8:	fbb40a93          	addi	s5,s0,-69
    802065cc:	1209b503          	ld	a0,288(s3)
    802065d0:	4785                	li	a5,1
    802065d2:	8726                	mv	a4,s1
    802065d4:	86d6                	mv	a3,s5
    802065d6:	4601                	li	a2,0
    802065d8:	4585                	li	a1,1
    802065da:	10c52503          	lw	a0,268(a0)
    802065de:	fffff097          	auipc	ra,0xfffff
    802065e2:	236080e7          	jalr	566(ra) # 80205814 <rw_clus>
        off += 32;
    802065e6:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    802065ea:	4601                	li	a2,0
    802065ec:	85d2                	mv	a1,s4
    802065ee:	1209b503          	ld	a0,288(s3)
    802065f2:	fffff097          	auipc	ra,0xfffff
    802065f6:	112080e7          	jalr	274(ra) # 80205704 <reloc_clus>
    802065fa:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    802065fe:	0019079b          	addiw	a5,s2,1
    80206602:	0007891b          	sext.w	s2,a5
    80206606:	fbc42703          	lw	a4,-68(s0)
    8020660a:	fd2771e3          	bgeu	a4,s2,802065cc <eremove+0x70>
    entry->valid = -1;
    8020660e:	57fd                	li	a5,-1
    80206610:	10f99b23          	sh	a5,278(s3)
}
    80206614:	60a6                	ld	ra,72(sp)
    80206616:	6406                	ld	s0,64(sp)
    80206618:	74e2                	ld	s1,56(sp)
    8020661a:	7942                	ld	s2,48(sp)
    8020661c:	79a2                	ld	s3,40(sp)
    8020661e:	7a02                	ld	s4,32(sp)
    80206620:	6ae2                	ld	s5,24(sp)
    80206622:	6161                	addi	sp,sp,80
    80206624:	8082                	ret

0000000080206626 <etrunc>:
{
    80206626:	7179                	addi	sp,sp,-48
    80206628:	f406                	sd	ra,40(sp)
    8020662a:	f022                	sd	s0,32(sp)
    8020662c:	ec26                	sd	s1,24(sp)
    8020662e:	e052                	sd	s4,0(sp)
    80206630:	1800                	addi	s0,sp,48
    80206632:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80206634:	10452483          	lw	s1,260(a0)
    80206638:	ffe4871b          	addiw	a4,s1,-2
    8020663c:	100007b7          	lui	a5,0x10000
    80206640:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80206642:	02e7ea63          	bltu	a5,a4,80206676 <etrunc+0x50>
    80206646:	e84a                	sd	s2,16(sp)
    80206648:	e44e                	sd	s3,8(sp)
    8020664a:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    8020664c:	0004891b          	sext.w	s2,s1
    80206650:	8526                	mv	a0,s1
    80206652:	fffff097          	auipc	ra,0xfffff
    80206656:	e7c080e7          	jalr	-388(ra) # 802054ce <read_fat>
    8020665a:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020665e:	4581                	li	a1,0
    80206660:	854a                	mv	a0,s2
    80206662:	fffff097          	auipc	ra,0xfffff
    80206666:	022080e7          	jalr	34(ra) # 80205684 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    8020666a:	ffe4879b          	addiw	a5,s1,-2
    8020666e:	fcf9ffe3          	bgeu	s3,a5,8020664c <etrunc+0x26>
    80206672:	6942                	ld	s2,16(sp)
    80206674:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80206676:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020667a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020667e:	4785                	li	a5,1
    80206680:	10fa0aa3          	sb	a5,277(s4)
}
    80206684:	70a2                	ld	ra,40(sp)
    80206686:	7402                	ld	s0,32(sp)
    80206688:	64e2                	ld	s1,24(sp)
    8020668a:	6a02                	ld	s4,0(sp)
    8020668c:	6145                	addi	sp,sp,48
    8020668e:	8082                	ret

0000000080206690 <elock>:
{
    80206690:	1141                	addi	sp,sp,-16
    80206692:	e406                	sd	ra,8(sp)
    80206694:	e022                	sd	s0,0(sp)
    80206696:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80206698:	cd19                	beqz	a0,802066b6 <elock+0x26>
    8020669a:	11852783          	lw	a5,280(a0)
    8020669e:	00f05c63          	blez	a5,802066b6 <elock+0x26>
    acquiresleep(&entry->lock);
    802066a2:	13850513          	addi	a0,a0,312
    802066a6:	ffffd097          	auipc	ra,0xffffd
    802066aa:	2ce080e7          	jalr	718(ra) # 80203974 <acquiresleep>
}
    802066ae:	60a2                	ld	ra,8(sp)
    802066b0:	6402                	ld	s0,0(sp)
    802066b2:	0141                	addi	sp,sp,16
    802066b4:	8082                	ret
        panic("elock");
    802066b6:	00003517          	auipc	a0,0x3
    802066ba:	59a50513          	addi	a0,a0,1434 # 80209c50 <etext+0xc50>
    802066be:	ffffa097          	auipc	ra,0xffffa
    802066c2:	a86080e7          	jalr	-1402(ra) # 80200144 <panic>

00000000802066c6 <eunlock>:
{
    802066c6:	1101                	addi	sp,sp,-32
    802066c8:	ec06                	sd	ra,24(sp)
    802066ca:	e822                	sd	s0,16(sp)
    802066cc:	e426                	sd	s1,8(sp)
    802066ce:	e04a                	sd	s2,0(sp)
    802066d0:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    802066d2:	c90d                	beqz	a0,80206704 <eunlock+0x3e>
    802066d4:	84aa                	mv	s1,a0
    802066d6:	13850913          	addi	s2,a0,312
    802066da:	854a                	mv	a0,s2
    802066dc:	ffffd097          	auipc	ra,0xffffd
    802066e0:	332080e7          	jalr	818(ra) # 80203a0e <holdingsleep>
    802066e4:	c105                	beqz	a0,80206704 <eunlock+0x3e>
    802066e6:	1184a783          	lw	a5,280(s1)
    802066ea:	00f05d63          	blez	a5,80206704 <eunlock+0x3e>
    releasesleep(&entry->lock);
    802066ee:	854a                	mv	a0,s2
    802066f0:	ffffd097          	auipc	ra,0xffffd
    802066f4:	2da080e7          	jalr	730(ra) # 802039ca <releasesleep>
}
    802066f8:	60e2                	ld	ra,24(sp)
    802066fa:	6442                	ld	s0,16(sp)
    802066fc:	64a2                	ld	s1,8(sp)
    802066fe:	6902                	ld	s2,0(sp)
    80206700:	6105                	addi	sp,sp,32
    80206702:	8082                	ret
        panic("eunlock");
    80206704:	00003517          	auipc	a0,0x3
    80206708:	55450513          	addi	a0,a0,1364 # 80209c58 <etext+0xc58>
    8020670c:	ffffa097          	auipc	ra,0xffffa
    80206710:	a38080e7          	jalr	-1480(ra) # 80200144 <panic>

0000000080206714 <eput>:
{
    80206714:	1101                	addi	sp,sp,-32
    80206716:	ec06                	sd	ra,24(sp)
    80206718:	e822                	sd	s0,16(sp)
    8020671a:	e426                	sd	s1,8(sp)
    8020671c:	1000                	addi	s0,sp,32
    8020671e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80206720:	0001b517          	auipc	a0,0x1b
    80206724:	e9850513          	addi	a0,a0,-360 # 802215b8 <ecache>
    80206728:	ffffa097          	auipc	ra,0xffffa
    8020672c:	fc6080e7          	jalr	-58(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    80206730:	0001b797          	auipc	a5,0x1b
    80206734:	d2078793          	addi	a5,a5,-736 # 80221450 <root>
    80206738:	00f48a63          	beq	s1,a5,8020674c <eput+0x38>
    8020673c:	11649783          	lh	a5,278(s1)
    80206740:	c791                	beqz	a5,8020674c <eput+0x38>
    80206742:	1184a703          	lw	a4,280(s1)
    80206746:	4785                	li	a5,1
    80206748:	02f70463          	beq	a4,a5,80206770 <eput+0x5c>
    entry->ref--;
    8020674c:	1184a783          	lw	a5,280(s1)
    80206750:	37fd                	addiw	a5,a5,-1
    80206752:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80206756:	0001b517          	auipc	a0,0x1b
    8020675a:	e6250513          	addi	a0,a0,-414 # 802215b8 <ecache>
    8020675e:	ffffa097          	auipc	ra,0xffffa
    80206762:	fe4080e7          	jalr	-28(ra) # 80200742 <release>
}
    80206766:	60e2                	ld	ra,24(sp)
    80206768:	6442                	ld	s0,16(sp)
    8020676a:	64a2                	ld	s1,8(sp)
    8020676c:	6105                	addi	sp,sp,32
    8020676e:	8082                	ret
    80206770:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80206772:	13848913          	addi	s2,s1,312
    80206776:	854a                	mv	a0,s2
    80206778:	ffffd097          	auipc	ra,0xffffd
    8020677c:	1fc080e7          	jalr	508(ra) # 80203974 <acquiresleep>
        entry->next->prev = entry->prev;
    80206780:	1284b703          	ld	a4,296(s1)
    80206784:	1304b783          	ld	a5,304(s1)
    80206788:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020678c:	1284b703          	ld	a4,296(s1)
    80206790:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80206794:	0001b797          	auipc	a5,0x1b
    80206798:	c9478793          	addi	a5,a5,-876 # 80221428 <fat>
    8020679c:	1507b703          	ld	a4,336(a5)
    802067a0:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    802067a4:	0001b697          	auipc	a3,0x1b
    802067a8:	cac68693          	addi	a3,a3,-852 # 80221450 <root>
    802067ac:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    802067b0:	12973823          	sd	s1,304(a4)
        root.next = entry;
    802067b4:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    802067b8:	0001b517          	auipc	a0,0x1b
    802067bc:	e0050513          	addi	a0,a0,-512 # 802215b8 <ecache>
    802067c0:	ffffa097          	auipc	ra,0xffffa
    802067c4:	f82080e7          	jalr	-126(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    802067c8:	11649703          	lh	a4,278(s1)
    802067cc:	57fd                	li	a5,-1
    802067ce:	06f70463          	beq	a4,a5,80206836 <eput+0x122>
            elock(entry->parent);
    802067d2:	1204b503          	ld	a0,288(s1)
    802067d6:	00000097          	auipc	ra,0x0
    802067da:	eba080e7          	jalr	-326(ra) # 80206690 <elock>
            eupdate(entry);
    802067de:	8526                	mv	a0,s1
    802067e0:	00000097          	auipc	ra,0x0
    802067e4:	c96080e7          	jalr	-874(ra) # 80206476 <eupdate>
            eunlock(entry->parent);
    802067e8:	1204b503          	ld	a0,288(s1)
    802067ec:	00000097          	auipc	ra,0x0
    802067f0:	eda080e7          	jalr	-294(ra) # 802066c6 <eunlock>
        releasesleep(&entry->lock);
    802067f4:	854a                	mv	a0,s2
    802067f6:	ffffd097          	auipc	ra,0xffffd
    802067fa:	1d4080e7          	jalr	468(ra) # 802039ca <releasesleep>
        struct dirent *eparent = entry->parent;
    802067fe:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80206802:	0001b517          	auipc	a0,0x1b
    80206806:	db650513          	addi	a0,a0,-586 # 802215b8 <ecache>
    8020680a:	ffffa097          	auipc	ra,0xffffa
    8020680e:	ee4080e7          	jalr	-284(ra) # 802006ee <acquire>
        entry->ref--;
    80206812:	1184a783          	lw	a5,280(s1)
    80206816:	37fd                	addiw	a5,a5,-1
    80206818:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020681c:	0001b517          	auipc	a0,0x1b
    80206820:	d9c50513          	addi	a0,a0,-612 # 802215b8 <ecache>
    80206824:	ffffa097          	auipc	ra,0xffffa
    80206828:	f1e080e7          	jalr	-226(ra) # 80200742 <release>
        if (entry->ref == 0) {
    8020682c:	1184a783          	lw	a5,280(s1)
    80206830:	cb89                	beqz	a5,80206842 <eput+0x12e>
    80206832:	6902                	ld	s2,0(sp)
    80206834:	bf0d                	j	80206766 <eput+0x52>
            etrunc(entry);
    80206836:	8526                	mv	a0,s1
    80206838:	00000097          	auipc	ra,0x0
    8020683c:	dee080e7          	jalr	-530(ra) # 80206626 <etrunc>
    80206840:	bf55                	j	802067f4 <eput+0xe0>
            eput(eparent);
    80206842:	854a                	mv	a0,s2
    80206844:	00000097          	auipc	ra,0x0
    80206848:	ed0080e7          	jalr	-304(ra) # 80206714 <eput>
    8020684c:	6902                	ld	s2,0(sp)
    8020684e:	bf21                	j	80206766 <eput+0x52>

0000000080206850 <estat>:
{
    80206850:	1101                	addi	sp,sp,-32
    80206852:	ec06                	sd	ra,24(sp)
    80206854:	e822                	sd	s0,16(sp)
    80206856:	e426                	sd	s1,8(sp)
    80206858:	e04a                	sd	s2,0(sp)
    8020685a:	1000                	addi	s0,sp,32
    8020685c:	892a                	mv	s2,a0
    8020685e:	84ae                	mv	s1,a1
    strncpy(st->name, de->filename, STAT_MAX_NAME);
    80206860:	02000613          	li	a2,32
    80206864:	85aa                	mv	a1,a0
    80206866:	8526                	mv	a0,s1
    80206868:	ffffa097          	auipc	ra,0xffffa
    8020686c:	030080e7          	jalr	48(ra) # 80200898 <strncpy>
    st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80206870:	10094783          	lbu	a5,256(s2)
    80206874:	8bc1                	andi	a5,a5,16
    80206876:	0017b793          	seqz	a5,a5
    8020687a:	0785                	addi	a5,a5,1
    8020687c:	02f49423          	sh	a5,40(s1)
    st->dev = de->dev;
    80206880:	11494783          	lbu	a5,276(s2)
    80206884:	d0dc                	sw	a5,36(s1)
    st->size = de->file_size;
    80206886:	10896783          	lwu	a5,264(s2)
    8020688a:	f89c                	sd	a5,48(s1)
}
    8020688c:	60e2                	ld	ra,24(sp)
    8020688e:	6442                	ld	s0,16(sp)
    80206890:	64a2                	ld	s1,8(sp)
    80206892:	6902                	ld	s2,0(sp)
    80206894:	6105                	addi	sp,sp,32
    80206896:	8082                	ret

0000000080206898 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80206898:	7119                	addi	sp,sp,-128
    8020689a:	fc86                	sd	ra,120(sp)
    8020689c:	f8a2                	sd	s0,112(sp)
    8020689e:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    802068a0:	10054783          	lbu	a5,256(a0)
    802068a4:	8bc1                	andi	a5,a5,16
    802068a6:	cf8d                	beqz	a5,802068e0 <enext+0x48>
    802068a8:	f4a6                	sd	s1,104(sp)
    802068aa:	f0ca                	sd	s2,96(sp)
    802068ac:	ecce                	sd	s3,88(sp)
    802068ae:	e4d6                	sd	s5,72(sp)
    802068b0:	892a                	mv	s2,a0
    802068b2:	89ae                	mv	s3,a1
    802068b4:	84b2                	mv	s1,a2
    802068b6:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    802068b8:	11659783          	lh	a5,278(a1)
    802068bc:	e3b9                	bnez	a5,80206902 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    802068be:	01f67793          	andi	a5,a2,31
    802068c2:	efa9                	bnez	a5,8020691c <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    802068c4:	11651703          	lh	a4,278(a0)
    802068c8:	4785                	li	a5,1
    802068ca:	557d                	li	a0,-1
    802068cc:	06f70563          	beq	a4,a5,80206936 <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    802068d0:	74a6                	ld	s1,104(sp)
    802068d2:	7906                	ld	s2,96(sp)
    802068d4:	69e6                	ld	s3,88(sp)
    802068d6:	6aa6                	ld	s5,72(sp)
    802068d8:	70e6                	ld	ra,120(sp)
    802068da:	7446                	ld	s0,112(sp)
    802068dc:	6109                	addi	sp,sp,128
    802068de:	8082                	ret
    802068e0:	f4a6                	sd	s1,104(sp)
    802068e2:	f0ca                	sd	s2,96(sp)
    802068e4:	ecce                	sd	s3,88(sp)
    802068e6:	e8d2                	sd	s4,80(sp)
    802068e8:	e4d6                	sd	s5,72(sp)
    802068ea:	e0da                	sd	s6,64(sp)
    802068ec:	fc5e                	sd	s7,56(sp)
    802068ee:	f862                	sd	s8,48(sp)
    802068f0:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    802068f2:	00003517          	auipc	a0,0x3
    802068f6:	36e50513          	addi	a0,a0,878 # 80209c60 <etext+0xc60>
    802068fa:	ffffa097          	auipc	ra,0xffffa
    802068fe:	84a080e7          	jalr	-1974(ra) # 80200144 <panic>
    80206902:	e8d2                	sd	s4,80(sp)
    80206904:	e0da                	sd	s6,64(sp)
    80206906:	fc5e                	sd	s7,56(sp)
    80206908:	f862                	sd	s8,48(sp)
    8020690a:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    8020690c:	00003517          	auipc	a0,0x3
    80206910:	36450513          	addi	a0,a0,868 # 80209c70 <etext+0xc70>
    80206914:	ffffa097          	auipc	ra,0xffffa
    80206918:	830080e7          	jalr	-2000(ra) # 80200144 <panic>
    8020691c:	e8d2                	sd	s4,80(sp)
    8020691e:	e0da                	sd	s6,64(sp)
    80206920:	fc5e                	sd	s7,56(sp)
    80206922:	f862                	sd	s8,48(sp)
    80206924:	f466                	sd	s9,40(sp)
        panic("enext not align");
    80206926:	00003517          	auipc	a0,0x3
    8020692a:	35a50513          	addi	a0,a0,858 # 80209c80 <etext+0xc80>
    8020692e:	ffffa097          	auipc	ra,0xffffa
    80206932:	816080e7          	jalr	-2026(ra) # 80200144 <panic>
    80206936:	e8d2                	sd	s4,80(sp)
    80206938:	e0da                	sd	s6,64(sp)
    8020693a:	fc5e                	sd	s7,56(sp)
    8020693c:	f862                	sd	s8,48(sp)
    8020693e:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80206940:	10000613          	li	a2,256
    80206944:	4581                	li	a1,0
    80206946:	854e                	mv	a0,s3
    80206948:	ffffa097          	auipc	ra,0xffffa
    8020694c:	e42080e7          	jalr	-446(ra) # 8020078a <memset>
    int cnt = 0;
    80206950:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206952:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206954:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80206958:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    8020695c:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    8020695e:	a825                	j	80206996 <enext+0xfe>
            cnt++;
    80206960:	2b05                	addiw	s6,s6,1
            continue;
    80206962:	a805                	j	80206992 <enext+0xfa>
            *count = cnt;
    80206964:	016aa023          	sw	s6,0(s5)
            return 0;
    80206968:	4501                	li	a0,0
    8020696a:	6a46                	ld	s4,80(sp)
    8020696c:	6b06                	ld	s6,64(sp)
    8020696e:	7be2                	ld	s7,56(sp)
    80206970:	7c42                	ld	s8,48(sp)
    80206972:	7ca2                	ld	s9,40(sp)
    80206974:	bfb1                	j	802068d0 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80206976:	fff7079b          	addiw	a5,a4,-1
    8020697a:	0017951b          	slliw	a0,a5,0x1
    8020697e:	9d3d                	addw	a0,a0,a5
    80206980:	0025151b          	slliw	a0,a0,0x2
    80206984:	9d3d                	addw	a0,a0,a5
    80206986:	85d2                	mv	a1,s4
    80206988:	954e                	add	a0,a0,s3
    8020698a:	fffff097          	auipc	ra,0xfffff
    8020698e:	11a080e7          	jalr	282(ra) # 80205aa4 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206992:	0204849b          	addiw	s1,s1,32
    80206996:	4601                	li	a2,0
    80206998:	85a6                	mv	a1,s1
    8020699a:	854a                	mv	a0,s2
    8020699c:	fffff097          	auipc	ra,0xfffff
    802069a0:	d68080e7          	jalr	-664(ra) # 80205704 <reloc_clus>
    802069a4:	0b750363          	beq	a0,s7,80206a4a <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802069a8:	02000793          	li	a5,32
    802069ac:	0005071b          	sext.w	a4,a0
    802069b0:	86d2                	mv	a3,s4
    802069b2:	4601                	li	a2,0
    802069b4:	4581                	li	a1,0
    802069b6:	10c92503          	lw	a0,268(s2)
    802069ba:	fffff097          	auipc	ra,0xfffff
    802069be:	e5a080e7          	jalr	-422(ra) # 80205814 <rw_clus>
    802069c2:	2501                	sext.w	a0,a0
    802069c4:	02000793          	li	a5,32
    802069c8:	08f51763          	bne	a0,a5,80206a56 <enext+0x1be>
    802069cc:	f8044783          	lbu	a5,-128(s0)
    802069d0:	cbd1                	beqz	a5,80206a64 <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    802069d2:	f98787e3          	beq	a5,s8,80206960 <enext+0xc8>
        } else if (cnt) {
    802069d6:	f80b17e3          	bnez	s6,80206964 <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    802069da:	f8b44703          	lbu	a4,-117(s0)
    802069de:	01971d63          	bne	a4,s9,802069f8 <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    802069e2:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    802069e6:	0407f793          	andi	a5,a5,64
    802069ea:	d7d1                	beqz	a5,80206976 <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    802069ec:	0017079b          	addiw	a5,a4,1
    802069f0:	00faa023          	sw	a5,0(s5)
                count = 0;
    802069f4:	4a81                	li	s5,0
    802069f6:	b741                	j	80206976 <enext+0xde>
            if (count) {
    802069f8:	000a8c63          	beqz	s5,80206a10 <enext+0x178>
                *count = 1;
    802069fc:	4785                	li	a5,1
    802069fe:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80206a02:	f8040593          	addi	a1,s0,-128
    80206a06:	854e                	mv	a0,s3
    80206a08:	fffff097          	auipc	ra,0xfffff
    80206a0c:	09c080e7          	jalr	156(ra) # 80205aa4 <read_entry_name>
    entry->attribute = d->sne.attr;
    80206a10:	f8b44783          	lbu	a5,-117(s0)
    80206a14:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80206a18:	f9445783          	lhu	a5,-108(s0)
    80206a1c:	0107979b          	slliw	a5,a5,0x10
    80206a20:	f9a45703          	lhu	a4,-102(s0)
    80206a24:	8fd9                	or	a5,a5,a4
    80206a26:	2781                	sext.w	a5,a5
    80206a28:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80206a2c:	f9c42703          	lw	a4,-100(s0)
    80206a30:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80206a34:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80206a38:	1009a823          	sw	zero,272(s3)
            return 1;
    80206a3c:	4505                	li	a0,1
}
    80206a3e:	6a46                	ld	s4,80(sp)
    80206a40:	6b06                	ld	s6,64(sp)
    80206a42:	7be2                	ld	s7,56(sp)
    80206a44:	7c42                	ld	s8,48(sp)
    80206a46:	7ca2                	ld	s9,40(sp)
    80206a48:	b561                	j	802068d0 <enext+0x38>
    80206a4a:	6a46                	ld	s4,80(sp)
    80206a4c:	6b06                	ld	s6,64(sp)
    80206a4e:	7be2                	ld	s7,56(sp)
    80206a50:	7c42                	ld	s8,48(sp)
    80206a52:	7ca2                	ld	s9,40(sp)
    80206a54:	bdb5                	j	802068d0 <enext+0x38>
            return -1;
    80206a56:	557d                	li	a0,-1
    80206a58:	6a46                	ld	s4,80(sp)
    80206a5a:	6b06                	ld	s6,64(sp)
    80206a5c:	7be2                	ld	s7,56(sp)
    80206a5e:	7c42                	ld	s8,48(sp)
    80206a60:	7ca2                	ld	s9,40(sp)
    80206a62:	b5bd                	j	802068d0 <enext+0x38>
    80206a64:	557d                	li	a0,-1
    80206a66:	6a46                	ld	s4,80(sp)
    80206a68:	6b06                	ld	s6,64(sp)
    80206a6a:	7be2                	ld	s7,56(sp)
    80206a6c:	7c42                	ld	s8,48(sp)
    80206a6e:	7ca2                	ld	s9,40(sp)
    80206a70:	b585                	j	802068d0 <enext+0x38>

0000000080206a72 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80206a72:	711d                	addi	sp,sp,-96
    80206a74:	ec86                	sd	ra,88(sp)
    80206a76:	e8a2                	sd	s0,80(sp)
    80206a78:	e4a6                	sd	s1,72(sp)
    80206a7a:	e0ca                	sd	s2,64(sp)
    80206a7c:	fc4e                	sd	s3,56(sp)
    80206a7e:	f456                	sd	s5,40(sp)
    80206a80:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206a82:	10054783          	lbu	a5,256(a0)
    80206a86:	8bc1                	andi	a5,a5,16
    80206a88:	cbb1                	beqz	a5,80206adc <dirlookup+0x6a>
    80206a8a:	84aa                	mv	s1,a0
    80206a8c:	89ae                	mv	s3,a1
    80206a8e:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80206a90:	0ff00613          	li	a2,255
    80206a94:	00003597          	auipc	a1,0x3
    80206a98:	21458593          	addi	a1,a1,532 # 80209ca8 <etext+0xca8>
    80206a9c:	854e                	mv	a0,s3
    80206a9e:	ffffa097          	auipc	ra,0xffffa
    80206aa2:	dc4080e7          	jalr	-572(ra) # 80200862 <strncmp>
    80206aa6:	c531                	beqz	a0,80206af2 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80206aa8:	0ff00613          	li	a2,255
    80206aac:	00003597          	auipc	a1,0x3
    80206ab0:	20458593          	addi	a1,a1,516 # 80209cb0 <etext+0xcb0>
    80206ab4:	854e                	mv	a0,s3
    80206ab6:	ffffa097          	auipc	ra,0xffffa
    80206aba:	dac080e7          	jalr	-596(ra) # 80200862 <strncmp>
    80206abe:	e125                	bnez	a0,80206b1e <dirlookup+0xac>
        if (dp == &root) {
    80206ac0:	0001b797          	auipc	a5,0x1b
    80206ac4:	99078793          	addi	a5,a5,-1648 # 80221450 <root>
    80206ac8:	04f48463          	beq	s1,a5,80206b10 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80206acc:	1204b503          	ld	a0,288(s1)
    80206ad0:	00000097          	auipc	ra,0x0
    80206ad4:	962080e7          	jalr	-1694(ra) # 80206432 <edup>
    80206ad8:	892a                	mv	s2,a0
    80206ada:	a015                	j	80206afe <dirlookup+0x8c>
    80206adc:	f852                	sd	s4,48(sp)
    80206ade:	f05a                	sd	s6,32(sp)
    80206ae0:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80206ae2:	00003517          	auipc	a0,0x3
    80206ae6:	1ae50513          	addi	a0,a0,430 # 80209c90 <etext+0xc90>
    80206aea:	ffff9097          	auipc	ra,0xffff9
    80206aee:	65a080e7          	jalr	1626(ra) # 80200144 <panic>
        return edup(dp);
    80206af2:	8526                	mv	a0,s1
    80206af4:	00000097          	auipc	ra,0x0
    80206af8:	93e080e7          	jalr	-1730(ra) # 80206432 <edup>
    80206afc:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80206afe:	854a                	mv	a0,s2
    80206b00:	60e6                	ld	ra,88(sp)
    80206b02:	6446                	ld	s0,80(sp)
    80206b04:	64a6                	ld	s1,72(sp)
    80206b06:	6906                	ld	s2,64(sp)
    80206b08:	79e2                	ld	s3,56(sp)
    80206b0a:	7aa2                	ld	s5,40(sp)
    80206b0c:	6125                	addi	sp,sp,96
    80206b0e:	8082                	ret
            return edup(&root);
    80206b10:	853e                	mv	a0,a5
    80206b12:	00000097          	auipc	ra,0x0
    80206b16:	920080e7          	jalr	-1760(ra) # 80206432 <edup>
    80206b1a:	892a                	mv	s2,a0
    80206b1c:	b7cd                	j	80206afe <dirlookup+0x8c>
    if (dp->valid != 1) {
    80206b1e:	11649703          	lh	a4,278(s1)
    80206b22:	4785                	li	a5,1
        return NULL;
    80206b24:	4901                	li	s2,0
    if (dp->valid != 1) {
    80206b26:	fcf71ce3          	bne	a4,a5,80206afe <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80206b2a:	85ce                	mv	a1,s3
    80206b2c:	8526                	mv	a0,s1
    80206b2e:	fffff097          	auipc	ra,0xfffff
    80206b32:	e60080e7          	jalr	-416(ra) # 8020598e <eget>
    80206b36:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80206b38:	11651703          	lh	a4,278(a0)
    80206b3c:	4785                	li	a5,1
    80206b3e:	fcf700e3          	beq	a4,a5,80206afe <dirlookup+0x8c>
    80206b42:	f852                	sd	s4,48(sp)
    80206b44:	f05a                	sd	s6,32(sp)
    80206b46:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80206b48:	854e                	mv	a0,s3
    80206b4a:	ffffa097          	auipc	ra,0xffffa
    80206b4e:	dbc080e7          	jalr	-580(ra) # 80200906 <strlen>
    int count = 0;
    80206b52:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80206b56:	4601                	li	a2,0
    80206b58:	4581                	li	a1,0
    80206b5a:	8526                	mv	a0,s1
    80206b5c:	fffff097          	auipc	ra,0xfffff
    80206b60:	ba8080e7          	jalr	-1112(ra) # 80205704 <reloc_clus>
    uint off = 0;
    80206b64:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80206b66:	fac40b93          	addi	s7,s0,-84
    80206b6a:	5b7d                	li	s6,-1
    80206b6c:	86de                	mv	a3,s7
    80206b6e:	8652                	mv	a2,s4
    80206b70:	85ca                	mv	a1,s2
    80206b72:	8526                	mv	a0,s1
    80206b74:	00000097          	auipc	ra,0x0
    80206b78:	d24080e7          	jalr	-732(ra) # 80206898 <enext>
    80206b7c:	05650263          	beq	a0,s6,80206bc0 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80206b80:	0ff00613          	li	a2,255
    80206b84:	85ca                	mv	a1,s2
    80206b86:	854e                	mv	a0,s3
    80206b88:	ffffa097          	auipc	ra,0xffffa
    80206b8c:	cda080e7          	jalr	-806(ra) # 80200862 <strncmp>
    80206b90:	c901                	beqz	a0,80206ba0 <dirlookup+0x12e>
        off += count << 5;
    80206b92:	fac42783          	lw	a5,-84(s0)
    80206b96:	0057979b          	slliw	a5,a5,0x5
    80206b9a:	01478a3b          	addw	s4,a5,s4
    80206b9e:	b7f9                	j	80206b6c <dirlookup+0xfa>
            ep->parent = edup(dp);
    80206ba0:	8526                	mv	a0,s1
    80206ba2:	00000097          	auipc	ra,0x0
    80206ba6:	890080e7          	jalr	-1904(ra) # 80206432 <edup>
    80206baa:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80206bae:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80206bb2:	4785                	li	a5,1
    80206bb4:	10f91b23          	sh	a5,278(s2)
            return ep;
    80206bb8:	7a42                	ld	s4,48(sp)
    80206bba:	7b02                	ld	s6,32(sp)
    80206bbc:	6be2                	ld	s7,24(sp)
    80206bbe:	b781                	j	80206afe <dirlookup+0x8c>
    if (poff) {
    80206bc0:	000a8463          	beqz	s5,80206bc8 <dirlookup+0x156>
        *poff = off;
    80206bc4:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80206bc8:	854a                	mv	a0,s2
    80206bca:	00000097          	auipc	ra,0x0
    80206bce:	b4a080e7          	jalr	-1206(ra) # 80206714 <eput>
    return NULL;
    80206bd2:	4901                	li	s2,0
    80206bd4:	7a42                	ld	s4,48(sp)
    80206bd6:	7b02                	ld	s6,32(sp)
    80206bd8:	6be2                	ld	s7,24(sp)
    80206bda:	b715                	j	80206afe <dirlookup+0x8c>

0000000080206bdc <ealloc>:
{
    80206bdc:	715d                	addi	sp,sp,-80
    80206bde:	e486                	sd	ra,72(sp)
    80206be0:	e0a2                	sd	s0,64(sp)
    80206be2:	f84a                	sd	s2,48(sp)
    80206be4:	0880                	addi	s0,sp,80
    80206be6:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80206be8:	10054783          	lbu	a5,256(a0)
    80206bec:	8bc1                	andi	a5,a5,16
    80206bee:	cba1                	beqz	a5,80206c3e <ealloc+0x62>
    80206bf0:	fc26                	sd	s1,56(sp)
    80206bf2:	f052                	sd	s4,32(sp)
    80206bf4:	852e                	mv	a0,a1
    80206bf6:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206bf8:	11691703          	lh	a4,278(s2)
    80206bfc:	4785                	li	a5,1
        return NULL;
    80206bfe:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206c00:	02f71763          	bne	a4,a5,80206c2e <ealloc+0x52>
    80206c04:	f44e                	sd	s3,40(sp)
    80206c06:	fffff097          	auipc	ra,0xfffff
    80206c0a:	392080e7          	jalr	914(ra) # 80205f98 <formatname>
    80206c0e:	89aa                	mv	s3,a0
    80206c10:	10050c63          	beqz	a0,80206d28 <ealloc+0x14c>
    uint off = 0;
    80206c14:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80206c18:	fbc40613          	addi	a2,s0,-68
    80206c1c:	85aa                	mv	a1,a0
    80206c1e:	854a                	mv	a0,s2
    80206c20:	00000097          	auipc	ra,0x0
    80206c24:	e52080e7          	jalr	-430(ra) # 80206a72 <dirlookup>
    80206c28:	84aa                	mv	s1,a0
    80206c2a:	c515                	beqz	a0,80206c56 <ealloc+0x7a>
    80206c2c:	79a2                	ld	s3,40(sp)
}
    80206c2e:	8526                	mv	a0,s1
    80206c30:	74e2                	ld	s1,56(sp)
    80206c32:	7a02                	ld	s4,32(sp)
    80206c34:	60a6                	ld	ra,72(sp)
    80206c36:	6406                	ld	s0,64(sp)
    80206c38:	7942                	ld	s2,48(sp)
    80206c3a:	6161                	addi	sp,sp,80
    80206c3c:	8082                	ret
    80206c3e:	fc26                	sd	s1,56(sp)
    80206c40:	f44e                	sd	s3,40(sp)
    80206c42:	f052                	sd	s4,32(sp)
    80206c44:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80206c46:	00003517          	auipc	a0,0x3
    80206c4a:	07250513          	addi	a0,a0,114 # 80209cb8 <etext+0xcb8>
    80206c4e:	ffff9097          	auipc	ra,0xffff9
    80206c52:	4f6080e7          	jalr	1270(ra) # 80200144 <panic>
    80206c56:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80206c58:	85ce                	mv	a1,s3
    80206c5a:	854a                	mv	a0,s2
    80206c5c:	fffff097          	auipc	ra,0xfffff
    80206c60:	d32080e7          	jalr	-718(ra) # 8020598e <eget>
    80206c64:	84aa                	mv	s1,a0
    elock(ep);
    80206c66:	00000097          	auipc	ra,0x0
    80206c6a:	a2a080e7          	jalr	-1494(ra) # 80206690 <elock>
    ep->attribute = attr;
    80206c6e:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80206c72:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80206c76:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80206c7a:	854a                	mv	a0,s2
    80206c7c:	fffff097          	auipc	ra,0xfffff
    80206c80:	7b6080e7          	jalr	1974(ra) # 80206432 <edup>
    80206c84:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80206c88:	fbc42a83          	lw	s5,-68(s0)
    80206c8c:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80206c90:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80206c94:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80206c98:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80206c9c:	0ff00613          	li	a2,255
    80206ca0:	85ce                	mv	a1,s3
    80206ca2:	8526                	mv	a0,s1
    80206ca4:	ffffa097          	auipc	ra,0xffffa
    80206ca8:	bf4080e7          	jalr	-1036(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80206cac:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80206cb0:	47c1                	li	a5,16
    80206cb2:	02fa0a63          	beq	s4,a5,80206ce6 <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80206cb6:	1004c783          	lbu	a5,256(s1)
    80206cba:	0207e793          	ori	a5,a5,32
    80206cbe:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80206cc2:	8656                	mv	a2,s5
    80206cc4:	85a6                	mv	a1,s1
    80206cc6:	854a                	mv	a0,s2
    80206cc8:	fffff097          	auipc	ra,0xfffff
    80206ccc:	390080e7          	jalr	912(ra) # 80206058 <emake>
    ep->valid = 1;
    80206cd0:	4785                	li	a5,1
    80206cd2:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80206cd6:	8526                	mv	a0,s1
    80206cd8:	00000097          	auipc	ra,0x0
    80206cdc:	9ee080e7          	jalr	-1554(ra) # 802066c6 <eunlock>
    return ep;
    80206ce0:	79a2                	ld	s3,40(sp)
    80206ce2:	6ae2                	ld	s5,24(sp)
    80206ce4:	b7a9                	j	80206c2e <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80206ce6:	1004c783          	lbu	a5,256(s1)
    80206cea:	0107e793          	ori	a5,a5,16
    80206cee:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80206cf2:	11494503          	lbu	a0,276(s2)
    80206cf6:	fffff097          	auipc	ra,0xfffff
    80206cfa:	84e080e7          	jalr	-1970(ra) # 80205544 <alloc_clus>
    80206cfe:	2501                	sext.w	a0,a0
    80206d00:	10a4a223          	sw	a0,260(s1)
    80206d04:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80206d08:	4601                	li	a2,0
    80206d0a:	85a6                	mv	a1,s1
    80206d0c:	8526                	mv	a0,s1
    80206d0e:	fffff097          	auipc	ra,0xfffff
    80206d12:	34a080e7          	jalr	842(ra) # 80206058 <emake>
        emake(ep, dp, 32);
    80206d16:	02000613          	li	a2,32
    80206d1a:	85ca                	mv	a1,s2
    80206d1c:	8526                	mv	a0,s1
    80206d1e:	fffff097          	auipc	ra,0xfffff
    80206d22:	33a080e7          	jalr	826(ra) # 80206058 <emake>
    80206d26:	bf71                	j	80206cc2 <ealloc+0xe6>
        return NULL;
    80206d28:	84aa                	mv	s1,a0
    80206d2a:	79a2                	ld	s3,40(sp)
    80206d2c:	b709                	j	80206c2e <ealloc+0x52>

0000000080206d2e <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80206d2e:	715d                	addi	sp,sp,-80
    80206d30:	e486                	sd	ra,72(sp)
    80206d32:	e0a2                	sd	s0,64(sp)
    80206d34:	fc26                	sd	s1,56(sp)
    80206d36:	f44e                	sd	s3,40(sp)
    80206d38:	ec56                	sd	s5,24(sp)
    80206d3a:	e85a                	sd	s6,16(sp)
    80206d3c:	0880                	addi	s0,sp,80
    80206d3e:	84aa                	mv	s1,a0
    80206d40:	8b2e                	mv	s6,a1
    80206d42:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80206d44:	00054783          	lbu	a5,0(a0)
    80206d48:	02f00713          	li	a4,47
    80206d4c:	02e78a63          	beq	a5,a4,80206d80 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80206d50:	4981                	li	s3,0
    } else if (*path != '\0') {
    80206d52:	c7a5                	beqz	a5,80206dba <lookup_path+0x8c>
    80206d54:	f84a                	sd	s2,48(sp)
    80206d56:	f052                	sd	s4,32(sp)
    80206d58:	e45e                	sd	s7,8(sp)
    80206d5a:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80206d5c:	ffffb097          	auipc	ra,0xffffb
    80206d60:	d32080e7          	jalr	-718(ra) # 80201a8e <myproc>
    80206d64:	15853503          	ld	a0,344(a0)
    80206d68:	fffff097          	auipc	ra,0xfffff
    80206d6c:	6ca080e7          	jalr	1738(ra) # 80206432 <edup>
    80206d70:	89aa                	mv	s3,a0
    while (*path == '/') {
    80206d72:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80206d76:	0ff00b93          	li	s7,255
    80206d7a:	0ff00c13          	li	s8,255
    80206d7e:	a8f5                	j	80206e7a <lookup_path+0x14c>
    80206d80:	f84a                	sd	s2,48(sp)
    80206d82:	f052                	sd	s4,32(sp)
    80206d84:	e45e                	sd	s7,8(sp)
    80206d86:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80206d88:	0001a517          	auipc	a0,0x1a
    80206d8c:	6c850513          	addi	a0,a0,1736 # 80221450 <root>
    80206d90:	fffff097          	auipc	ra,0xfffff
    80206d94:	6a2080e7          	jalr	1698(ra) # 80206432 <edup>
    80206d98:	89aa                	mv	s3,a0
    80206d9a:	bfe1                	j	80206d72 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80206d9c:	854e                	mv	a0,s3
    80206d9e:	00000097          	auipc	ra,0x0
    80206da2:	928080e7          	jalr	-1752(ra) # 802066c6 <eunlock>
            eput(entry);
    80206da6:	854e                	mv	a0,s3
    80206da8:	00000097          	auipc	ra,0x0
    80206dac:	96c080e7          	jalr	-1684(ra) # 80206714 <eput>
            return NULL;
    80206db0:	4981                	li	s3,0
    80206db2:	7942                	ld	s2,48(sp)
    80206db4:	7a02                	ld	s4,32(sp)
    80206db6:	6ba2                	ld	s7,8(sp)
    80206db8:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80206dba:	854e                	mv	a0,s3
    80206dbc:	60a6                	ld	ra,72(sp)
    80206dbe:	6406                	ld	s0,64(sp)
    80206dc0:	74e2                	ld	s1,56(sp)
    80206dc2:	79a2                	ld	s3,40(sp)
    80206dc4:	6ae2                	ld	s5,24(sp)
    80206dc6:	6b42                	ld	s6,16(sp)
    80206dc8:	6161                	addi	sp,sp,80
    80206dca:	8082                	ret
            eunlock(entry);
    80206dcc:	854e                	mv	a0,s3
    80206dce:	00000097          	auipc	ra,0x0
    80206dd2:	8f8080e7          	jalr	-1800(ra) # 802066c6 <eunlock>
            return entry;
    80206dd6:	7942                	ld	s2,48(sp)
    80206dd8:	7a02                	ld	s4,32(sp)
    80206dda:	6ba2                	ld	s7,8(sp)
    80206ddc:	6c02                	ld	s8,0(sp)
    80206dde:	bff1                	j	80206dba <lookup_path+0x8c>
            eunlock(entry);
    80206de0:	854e                	mv	a0,s3
    80206de2:	00000097          	auipc	ra,0x0
    80206de6:	8e4080e7          	jalr	-1820(ra) # 802066c6 <eunlock>
            eput(entry);
    80206dea:	854e                	mv	a0,s3
    80206dec:	00000097          	auipc	ra,0x0
    80206df0:	928080e7          	jalr	-1752(ra) # 80206714 <eput>
            return NULL;
    80206df4:	89d2                	mv	s3,s4
    80206df6:	7942                	ld	s2,48(sp)
    80206df8:	7a02                	ld	s4,32(sp)
    80206dfa:	6ba2                	ld	s7,8(sp)
    80206dfc:	6c02                	ld	s8,0(sp)
    80206dfe:	bf75                	j	80206dba <lookup_path+0x8c>
    int len = path - s;
    80206e00:	40b487b3          	sub	a5,s1,a1
    80206e04:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80206e06:	2781                	sext.w	a5,a5
    80206e08:	00fbd363          	bge	s7,a5,80206e0e <lookup_path+0xe0>
    80206e0c:	8662                	mv	a2,s8
    80206e0e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80206e12:	97d6                	add	a5,a5,s5
    80206e14:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80206e18:	2601                	sext.w	a2,a2
    80206e1a:	8556                	mv	a0,s5
    80206e1c:	ffffa097          	auipc	ra,0xffffa
    80206e20:	9ca080e7          	jalr	-1590(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80206e24:	0004c783          	lbu	a5,0(s1)
    80206e28:	01279763          	bne	a5,s2,80206e36 <lookup_path+0x108>
        path++;
    80206e2c:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206e2e:	0004c783          	lbu	a5,0(s1)
    80206e32:	ff278de3          	beq	a5,s2,80206e2c <lookup_path+0xfe>
        elock(entry);
    80206e36:	854e                	mv	a0,s3
    80206e38:	00000097          	auipc	ra,0x0
    80206e3c:	858080e7          	jalr	-1960(ra) # 80206690 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80206e40:	1009c783          	lbu	a5,256(s3)
    80206e44:	8bc1                	andi	a5,a5,16
    80206e46:	dbb9                	beqz	a5,80206d9c <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80206e48:	000b0563          	beqz	s6,80206e52 <lookup_path+0x124>
    80206e4c:	0004c783          	lbu	a5,0(s1)
    80206e50:	dfb5                	beqz	a5,80206dcc <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80206e52:	4601                	li	a2,0
    80206e54:	85d6                	mv	a1,s5
    80206e56:	854e                	mv	a0,s3
    80206e58:	00000097          	auipc	ra,0x0
    80206e5c:	c1a080e7          	jalr	-998(ra) # 80206a72 <dirlookup>
    80206e60:	8a2a                	mv	s4,a0
    80206e62:	dd3d                	beqz	a0,80206de0 <lookup_path+0xb2>
        eunlock(entry);
    80206e64:	854e                	mv	a0,s3
    80206e66:	00000097          	auipc	ra,0x0
    80206e6a:	860080e7          	jalr	-1952(ra) # 802066c6 <eunlock>
        eput(entry);
    80206e6e:	854e                	mv	a0,s3
    80206e70:	00000097          	auipc	ra,0x0
    80206e74:	8a4080e7          	jalr	-1884(ra) # 80206714 <eput>
        entry = next;
    80206e78:	89d2                	mv	s3,s4
    while (*path == '/') {
    80206e7a:	0004c783          	lbu	a5,0(s1)
    80206e7e:	05279463          	bne	a5,s2,80206ec6 <lookup_path+0x198>
        path++;
    80206e82:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206e84:	0004c783          	lbu	a5,0(s1)
    80206e88:	ff278de3          	beq	a5,s2,80206e82 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80206e8c:	cb99                	beqz	a5,80206ea2 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206e8e:	85a6                	mv	a1,s1
    80206e90:	f72788e3          	beq	a5,s2,80206e00 <lookup_path+0xd2>
    80206e94:	d7b5                	beqz	a5,80206e00 <lookup_path+0xd2>
        path++;
    80206e96:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80206e98:	0004c783          	lbu	a5,0(s1)
    80206e9c:	ff279ce3          	bne	a5,s2,80206e94 <lookup_path+0x166>
    80206ea0:	b785                	j	80206e00 <lookup_path+0xd2>
    if (parent) {
    80206ea2:	000b1763          	bnez	s6,80206eb0 <lookup_path+0x182>
    80206ea6:	7942                	ld	s2,48(sp)
    80206ea8:	7a02                	ld	s4,32(sp)
    80206eaa:	6ba2                	ld	s7,8(sp)
    80206eac:	6c02                	ld	s8,0(sp)
    80206eae:	b731                	j	80206dba <lookup_path+0x8c>
        eput(entry);
    80206eb0:	854e                	mv	a0,s3
    80206eb2:	00000097          	auipc	ra,0x0
    80206eb6:	862080e7          	jalr	-1950(ra) # 80206714 <eput>
        return NULL;
    80206eba:	4981                	li	s3,0
    80206ebc:	7942                	ld	s2,48(sp)
    80206ebe:	7a02                	ld	s4,32(sp)
    80206ec0:	6ba2                	ld	s7,8(sp)
    80206ec2:	6c02                	ld	s8,0(sp)
    80206ec4:	bddd                	j	80206dba <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80206ec6:	dff1                	beqz	a5,80206ea2 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206ec8:	0004c783          	lbu	a5,0(s1)
    80206ecc:	85a6                	mv	a1,s1
    80206ece:	b7d9                	j	80206e94 <lookup_path+0x166>

0000000080206ed0 <ename>:

struct dirent *ename(char *path)
{
    80206ed0:	716d                	addi	sp,sp,-272
    80206ed2:	e606                	sd	ra,264(sp)
    80206ed4:	e222                	sd	s0,256(sp)
    80206ed6:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80206ed8:	ef040613          	addi	a2,s0,-272
    80206edc:	4581                	li	a1,0
    80206ede:	00000097          	auipc	ra,0x0
    80206ee2:	e50080e7          	jalr	-432(ra) # 80206d2e <lookup_path>
}
    80206ee6:	60b2                	ld	ra,264(sp)
    80206ee8:	6412                	ld	s0,256(sp)
    80206eea:	6151                	addi	sp,sp,272
    80206eec:	8082                	ret

0000000080206eee <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80206eee:	1141                	addi	sp,sp,-16
    80206ef0:	e406                	sd	ra,8(sp)
    80206ef2:	e022                	sd	s0,0(sp)
    80206ef4:	0800                	addi	s0,sp,16
    80206ef6:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80206ef8:	4585                	li	a1,1
    80206efa:	00000097          	auipc	ra,0x0
    80206efe:	e34080e7          	jalr	-460(ra) # 80206d2e <lookup_path>
}
    80206f02:	60a2                	ld	ra,8(sp)
    80206f04:	6402                	ld	s0,0(sp)
    80206f06:	0141                	addi	sp,sp,16
    80206f08:	8082                	ret

0000000080206f0a <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80206f0a:	1141                	addi	sp,sp,-16
    80206f0c:	e422                	sd	s0,8(sp)
    80206f0e:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80206f10:	00fc37b7          	lui	a5,0xfc3
    80206f14:	07ba                	slli	a5,a5,0xe
    80206f16:	4705                	li	a4,1
    80206f18:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80206f1a:	00fc37b7          	lui	a5,0xfc3
    80206f1e:	07ba                	slli	a5,a5,0xe
    80206f20:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80206f22:	6422                	ld	s0,8(sp)
    80206f24:	0141                	addi	sp,sp,16
    80206f26:	8082                	ret

0000000080206f28 <plicinithart>:

void
plicinithart(void)
{
    80206f28:	1141                	addi	sp,sp,-16
    80206f2a:	e406                	sd	ra,8(sp)
    80206f2c:	e022                	sd	s0,0(sp)
    80206f2e:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206f30:	ffffb097          	auipc	ra,0xffffb
    80206f34:	b32080e7          	jalr	-1230(ra) # 80201a62 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80206f38:	0085171b          	slliw	a4,a0,0x8
    80206f3c:	01f867b7          	lui	a5,0x1f86
    80206f40:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80206f42:	07b6                	slli	a5,a5,0xd
    80206f44:	97ba                	add	a5,a5,a4
    80206f46:	40200713          	li	a4,1026
    80206f4a:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80206f4e:	00d5151b          	slliw	a0,a0,0xd
    80206f52:	03f0c7b7          	lui	a5,0x3f0c
    80206f56:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206f5a:	07b2                	slli	a5,a5,0xc
    80206f5c:	97aa                	add	a5,a5,a0
    80206f5e:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80206f62:	60a2                	ld	ra,8(sp)
    80206f64:	6402                	ld	s0,0(sp)
    80206f66:	0141                	addi	sp,sp,16
    80206f68:	8082                	ret

0000000080206f6a <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80206f6a:	1141                	addi	sp,sp,-16
    80206f6c:	e406                	sd	ra,8(sp)
    80206f6e:	e022                	sd	s0,0(sp)
    80206f70:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206f72:	ffffb097          	auipc	ra,0xffffb
    80206f76:	af0080e7          	jalr	-1296(ra) # 80201a62 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80206f7a:	00d5151b          	slliw	a0,a0,0xd
    80206f7e:	03f0c7b7          	lui	a5,0x3f0c
    80206f82:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206f86:	07b2                	slli	a5,a5,0xc
    80206f88:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80206f8a:	43c8                	lw	a0,4(a5)
    80206f8c:	60a2                	ld	ra,8(sp)
    80206f8e:	6402                	ld	s0,0(sp)
    80206f90:	0141                	addi	sp,sp,16
    80206f92:	8082                	ret

0000000080206f94 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80206f94:	1101                	addi	sp,sp,-32
    80206f96:	ec06                	sd	ra,24(sp)
    80206f98:	e822                	sd	s0,16(sp)
    80206f9a:	e426                	sd	s1,8(sp)
    80206f9c:	1000                	addi	s0,sp,32
    80206f9e:	84aa                	mv	s1,a0
  int hart = cpuid();
    80206fa0:	ffffb097          	auipc	ra,0xffffb
    80206fa4:	ac2080e7          	jalr	-1342(ra) # 80201a62 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80206fa8:	00d5151b          	slliw	a0,a0,0xd
    80206fac:	03f0c7b7          	lui	a5,0x3f0c
    80206fb0:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206fb4:	07b2                	slli	a5,a5,0xc
    80206fb6:	97aa                	add	a5,a5,a0
    80206fb8:	c3c4                	sw	s1,4(a5)
  #endif
}
    80206fba:	60e2                	ld	ra,24(sp)
    80206fbc:	6442                	ld	s0,16(sp)
    80206fbe:	64a2                	ld	s1,8(sp)
    80206fc0:	6105                	addi	sp,sp,32
    80206fc2:	8082                	ret

0000000080206fc4 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80206fc4:	715d                	addi	sp,sp,-80
    80206fc6:	e486                	sd	ra,72(sp)
    80206fc8:	e0a2                	sd	s0,64(sp)
    80206fca:	fc26                	sd	s1,56(sp)
    80206fcc:	f84a                	sd	s2,48(sp)
    80206fce:	f44e                	sd	s3,40(sp)
    80206fd0:	f052                	sd	s4,32(sp)
    80206fd2:	0880                	addi	s0,sp,80
    80206fd4:	8a2a                	mv	s4,a0
    80206fd6:	84ae                	mv	s1,a1
    80206fd8:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80206fda:	0001f517          	auipc	a0,0x1f
    80206fde:	c4650513          	addi	a0,a0,-954 # 80225c20 <cons>
    80206fe2:	ffff9097          	auipc	ra,0xffff9
    80206fe6:	70c080e7          	jalr	1804(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80206fea:	05305263          	blez	s3,8020702e <consolewrite+0x6a>
    80206fee:	ec56                	sd	s5,24(sp)
    80206ff0:	e85a                	sd	s6,16(sp)
    80206ff2:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80206ff4:	fbf40b13          	addi	s6,s0,-65
    80206ff8:	5afd                	li	s5,-1
    80206ffa:	4685                	li	a3,1
    80206ffc:	8626                	mv	a2,s1
    80206ffe:	85d2                	mv	a1,s4
    80207000:	855a                	mv	a0,s6
    80207002:	ffffb097          	auipc	ra,0xffffb
    80207006:	5b8080e7          	jalr	1464(ra) # 802025ba <either_copyin>
    8020700a:	03550463          	beq	a0,s5,80207032 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    8020700e:	fbf44503          	lbu	a0,-65(s0)
    80207012:	4581                	li	a1,0
    80207014:	4601                	li	a2,0
    80207016:	4681                	li	a3,0
    80207018:	4885                	li	a7,1
    8020701a:	00000073          	ecall
  for(i = 0; i < n; i++){
    8020701e:	2905                	addiw	s2,s2,1
    80207020:	0485                	addi	s1,s1,1
    80207022:	fd299ce3          	bne	s3,s2,80206ffa <consolewrite+0x36>
    80207026:	894e                	mv	s2,s3
    80207028:	6ae2                	ld	s5,24(sp)
    8020702a:	6b42                	ld	s6,16(sp)
    8020702c:	a029                	j	80207036 <consolewrite+0x72>
    8020702e:	4901                	li	s2,0
    80207030:	a019                	j	80207036 <consolewrite+0x72>
    80207032:	6ae2                	ld	s5,24(sp)
    80207034:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80207036:	0001f517          	auipc	a0,0x1f
    8020703a:	bea50513          	addi	a0,a0,-1046 # 80225c20 <cons>
    8020703e:	ffff9097          	auipc	ra,0xffff9
    80207042:	704080e7          	jalr	1796(ra) # 80200742 <release>

  return i;
}
    80207046:	854a                	mv	a0,s2
    80207048:	60a6                	ld	ra,72(sp)
    8020704a:	6406                	ld	s0,64(sp)
    8020704c:	74e2                	ld	s1,56(sp)
    8020704e:	7942                	ld	s2,48(sp)
    80207050:	79a2                	ld	s3,40(sp)
    80207052:	7a02                	ld	s4,32(sp)
    80207054:	6161                	addi	sp,sp,80
    80207056:	8082                	ret

0000000080207058 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80207058:	711d                	addi	sp,sp,-96
    8020705a:	ec86                	sd	ra,88(sp)
    8020705c:	e8a2                	sd	s0,80(sp)
    8020705e:	e4a6                	sd	s1,72(sp)
    80207060:	e0ca                	sd	s2,64(sp)
    80207062:	fc4e                	sd	s3,56(sp)
    80207064:	f852                	sd	s4,48(sp)
    80207066:	f456                	sd	s5,40(sp)
    80207068:	f05a                	sd	s6,32(sp)
    8020706a:	1080                	addi	s0,sp,96
    8020706c:	8aaa                	mv	s5,a0
    8020706e:	8a2e                	mv	s4,a1
    80207070:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80207072:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80207076:	0001f517          	auipc	a0,0x1f
    8020707a:	baa50513          	addi	a0,a0,-1110 # 80225c20 <cons>
    8020707e:	ffff9097          	auipc	ra,0xffff9
    80207082:	670080e7          	jalr	1648(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80207086:	0001f497          	auipc	s1,0x1f
    8020708a:	b9a48493          	addi	s1,s1,-1126 # 80225c20 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    8020708e:	0001f917          	auipc	s2,0x1f
    80207092:	c2a90913          	addi	s2,s2,-982 # 80225cb8 <cons+0x98>
  while(n > 0){
    80207096:	0d305463          	blez	s3,8020715e <consoleread+0x106>
    while(cons.r == cons.w){
    8020709a:	0984a783          	lw	a5,152(s1)
    8020709e:	09c4a703          	lw	a4,156(s1)
    802070a2:	0af71963          	bne	a4,a5,80207154 <consoleread+0xfc>
      if(myproc()->killed){
    802070a6:	ffffb097          	auipc	ra,0xffffb
    802070aa:	9e8080e7          	jalr	-1560(ra) # 80201a8e <myproc>
    802070ae:	591c                	lw	a5,48(a0)
    802070b0:	e7ad                	bnez	a5,8020711a <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    802070b2:	85a6                	mv	a1,s1
    802070b4:	854a                	mv	a0,s2
    802070b6:	ffffb097          	auipc	ra,0xffffb
    802070ba:	278080e7          	jalr	632(ra) # 8020232e <sleep>
    while(cons.r == cons.w){
    802070be:	0984a783          	lw	a5,152(s1)
    802070c2:	09c4a703          	lw	a4,156(s1)
    802070c6:	fef700e3          	beq	a4,a5,802070a6 <consoleread+0x4e>
    802070ca:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    802070cc:	0001f717          	auipc	a4,0x1f
    802070d0:	b5470713          	addi	a4,a4,-1196 # 80225c20 <cons>
    802070d4:	0017869b          	addiw	a3,a5,1
    802070d8:	08d72c23          	sw	a3,152(a4)
    802070dc:	07f7f693          	andi	a3,a5,127
    802070e0:	9736                	add	a4,a4,a3
    802070e2:	01874703          	lbu	a4,24(a4)
    802070e6:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    802070ea:	4691                	li	a3,4
    802070ec:	04db8a63          	beq	s7,a3,80207140 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    802070f0:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    802070f4:	4685                	li	a3,1
    802070f6:	faf40613          	addi	a2,s0,-81
    802070fa:	85d2                	mv	a1,s4
    802070fc:	8556                	mv	a0,s5
    802070fe:	ffffb097          	auipc	ra,0xffffb
    80207102:	486080e7          	jalr	1158(ra) # 80202584 <either_copyout>
    80207106:	57fd                	li	a5,-1
    80207108:	04f50a63          	beq	a0,a5,8020715c <consoleread+0x104>
      break;

    dst++;
    8020710c:	0a05                	addi	s4,s4,1
    --n;
    8020710e:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80207110:	47a9                	li	a5,10
    80207112:	06fb8163          	beq	s7,a5,80207174 <consoleread+0x11c>
    80207116:	6be2                	ld	s7,24(sp)
    80207118:	bfbd                	j	80207096 <consoleread+0x3e>
        release(&cons.lock);
    8020711a:	0001f517          	auipc	a0,0x1f
    8020711e:	b0650513          	addi	a0,a0,-1274 # 80225c20 <cons>
    80207122:	ffff9097          	auipc	ra,0xffff9
    80207126:	620080e7          	jalr	1568(ra) # 80200742 <release>
        return -1;
    8020712a:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    8020712c:	60e6                	ld	ra,88(sp)
    8020712e:	6446                	ld	s0,80(sp)
    80207130:	64a6                	ld	s1,72(sp)
    80207132:	6906                	ld	s2,64(sp)
    80207134:	79e2                	ld	s3,56(sp)
    80207136:	7a42                	ld	s4,48(sp)
    80207138:	7aa2                	ld	s5,40(sp)
    8020713a:	7b02                	ld	s6,32(sp)
    8020713c:	6125                	addi	sp,sp,96
    8020713e:	8082                	ret
      if(n < target){
    80207140:	0009871b          	sext.w	a4,s3
    80207144:	01677a63          	bgeu	a4,s6,80207158 <consoleread+0x100>
        cons.r--;
    80207148:	0001f717          	auipc	a4,0x1f
    8020714c:	b6f72823          	sw	a5,-1168(a4) # 80225cb8 <cons+0x98>
    80207150:	6be2                	ld	s7,24(sp)
    80207152:	a031                	j	8020715e <consoleread+0x106>
    80207154:	ec5e                	sd	s7,24(sp)
    80207156:	bf9d                	j	802070cc <consoleread+0x74>
    80207158:	6be2                	ld	s7,24(sp)
    8020715a:	a011                	j	8020715e <consoleread+0x106>
    8020715c:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    8020715e:	0001f517          	auipc	a0,0x1f
    80207162:	ac250513          	addi	a0,a0,-1342 # 80225c20 <cons>
    80207166:	ffff9097          	auipc	ra,0xffff9
    8020716a:	5dc080e7          	jalr	1500(ra) # 80200742 <release>
  return target - n;
    8020716e:	413b053b          	subw	a0,s6,s3
    80207172:	bf6d                	j	8020712c <consoleread+0xd4>
    80207174:	6be2                	ld	s7,24(sp)
    80207176:	b7e5                	j	8020715e <consoleread+0x106>

0000000080207178 <consputc>:
void consputc(int c) {
    80207178:	1141                	addi	sp,sp,-16
    8020717a:	e422                	sd	s0,8(sp)
    8020717c:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    8020717e:	10000793          	li	a5,256
    80207182:	00f50b63          	beq	a0,a5,80207198 <consputc+0x20>
    80207186:	4581                	li	a1,0
    80207188:	4601                	li	a2,0
    8020718a:	4681                	li	a3,0
    8020718c:	4885                	li	a7,1
    8020718e:	00000073          	ecall
}
    80207192:	6422                	ld	s0,8(sp)
    80207194:	0141                	addi	sp,sp,16
    80207196:	8082                	ret
    80207198:	4521                	li	a0,8
    8020719a:	4581                	li	a1,0
    8020719c:	4601                	li	a2,0
    8020719e:	4681                	li	a3,0
    802071a0:	4885                	li	a7,1
    802071a2:	00000073          	ecall
    802071a6:	02000513          	li	a0,32
    802071aa:	00000073          	ecall
    802071ae:	4521                	li	a0,8
    802071b0:	00000073          	ecall
}
    802071b4:	bff9                	j	80207192 <consputc+0x1a>

00000000802071b6 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    802071b6:	1101                	addi	sp,sp,-32
    802071b8:	ec06                	sd	ra,24(sp)
    802071ba:	e822                	sd	s0,16(sp)
    802071bc:	e426                	sd	s1,8(sp)
    802071be:	1000                	addi	s0,sp,32
    802071c0:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    802071c2:	0001f517          	auipc	a0,0x1f
    802071c6:	a5e50513          	addi	a0,a0,-1442 # 80225c20 <cons>
    802071ca:	ffff9097          	auipc	ra,0xffff9
    802071ce:	524080e7          	jalr	1316(ra) # 802006ee <acquire>

  switch(c){
    802071d2:	47d5                	li	a5,21
    802071d4:	0af48563          	beq	s1,a5,8020727e <consoleintr+0xc8>
    802071d8:	0297c963          	blt	a5,s1,8020720a <consoleintr+0x54>
    802071dc:	47a1                	li	a5,8
    802071de:	0ef48c63          	beq	s1,a5,802072d6 <consoleintr+0x120>
    802071e2:	47c1                	li	a5,16
    802071e4:	10f49f63          	bne	s1,a5,80207302 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    802071e8:	ffffb097          	auipc	ra,0xffffb
    802071ec:	406080e7          	jalr	1030(ra) # 802025ee <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    802071f0:	0001f517          	auipc	a0,0x1f
    802071f4:	a3050513          	addi	a0,a0,-1488 # 80225c20 <cons>
    802071f8:	ffff9097          	auipc	ra,0xffff9
    802071fc:	54a080e7          	jalr	1354(ra) # 80200742 <release>
}
    80207200:	60e2                	ld	ra,24(sp)
    80207202:	6442                	ld	s0,16(sp)
    80207204:	64a2                	ld	s1,8(sp)
    80207206:	6105                	addi	sp,sp,32
    80207208:	8082                	ret
  switch(c){
    8020720a:	07f00793          	li	a5,127
    8020720e:	0cf48463          	beq	s1,a5,802072d6 <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207212:	0001f717          	auipc	a4,0x1f
    80207216:	a0e70713          	addi	a4,a4,-1522 # 80225c20 <cons>
    8020721a:	0a072783          	lw	a5,160(a4)
    8020721e:	09872703          	lw	a4,152(a4)
    80207222:	9f99                	subw	a5,a5,a4
    80207224:	07f00713          	li	a4,127
    80207228:	fcf764e3          	bltu	a4,a5,802071f0 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    8020722c:	47b5                	li	a5,13
    8020722e:	0cf48d63          	beq	s1,a5,80207308 <consoleintr+0x152>
      consputc(c);
    80207232:	8526                	mv	a0,s1
    80207234:	00000097          	auipc	ra,0x0
    80207238:	f44080e7          	jalr	-188(ra) # 80207178 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    8020723c:	0001f797          	auipc	a5,0x1f
    80207240:	9e478793          	addi	a5,a5,-1564 # 80225c20 <cons>
    80207244:	0a07a703          	lw	a4,160(a5)
    80207248:	0017069b          	addiw	a3,a4,1
    8020724c:	0006861b          	sext.w	a2,a3
    80207250:	0ad7a023          	sw	a3,160(a5)
    80207254:	07f77713          	andi	a4,a4,127
    80207258:	97ba                	add	a5,a5,a4
    8020725a:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    8020725e:	47a9                	li	a5,10
    80207260:	0cf48b63          	beq	s1,a5,80207336 <consoleintr+0x180>
    80207264:	4791                	li	a5,4
    80207266:	0cf48863          	beq	s1,a5,80207336 <consoleintr+0x180>
    8020726a:	0001f797          	auipc	a5,0x1f
    8020726e:	a4e7a783          	lw	a5,-1458(a5) # 80225cb8 <cons+0x98>
    80207272:	0807879b          	addiw	a5,a5,128
    80207276:	f6f61de3          	bne	a2,a5,802071f0 <consoleintr+0x3a>
    8020727a:	863e                	mv	a2,a5
    8020727c:	a86d                	j	80207336 <consoleintr+0x180>
    8020727e:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80207280:	0001f717          	auipc	a4,0x1f
    80207284:	9a070713          	addi	a4,a4,-1632 # 80225c20 <cons>
    80207288:	0a072783          	lw	a5,160(a4)
    8020728c:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207290:	0001f497          	auipc	s1,0x1f
    80207294:	99048493          	addi	s1,s1,-1648 # 80225c20 <cons>
    while(cons.e != cons.w &&
    80207298:	4929                	li	s2,10
    8020729a:	02f70a63          	beq	a4,a5,802072ce <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020729e:	37fd                	addiw	a5,a5,-1
    802072a0:	07f7f713          	andi	a4,a5,127
    802072a4:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    802072a6:	01874703          	lbu	a4,24(a4)
    802072aa:	03270463          	beq	a4,s2,802072d2 <consoleintr+0x11c>
      cons.e--;
    802072ae:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    802072b2:	10000513          	li	a0,256
    802072b6:	00000097          	auipc	ra,0x0
    802072ba:	ec2080e7          	jalr	-318(ra) # 80207178 <consputc>
    while(cons.e != cons.w &&
    802072be:	0a04a783          	lw	a5,160(s1)
    802072c2:	09c4a703          	lw	a4,156(s1)
    802072c6:	fcf71ce3          	bne	a4,a5,8020729e <consoleintr+0xe8>
    802072ca:	6902                	ld	s2,0(sp)
    802072cc:	b715                	j	802071f0 <consoleintr+0x3a>
    802072ce:	6902                	ld	s2,0(sp)
    802072d0:	b705                	j	802071f0 <consoleintr+0x3a>
    802072d2:	6902                	ld	s2,0(sp)
    802072d4:	bf31                	j	802071f0 <consoleintr+0x3a>
    if(cons.e != cons.w){
    802072d6:	0001f717          	auipc	a4,0x1f
    802072da:	94a70713          	addi	a4,a4,-1718 # 80225c20 <cons>
    802072de:	0a072783          	lw	a5,160(a4)
    802072e2:	09c72703          	lw	a4,156(a4)
    802072e6:	f0f705e3          	beq	a4,a5,802071f0 <consoleintr+0x3a>
      cons.e--;
    802072ea:	37fd                	addiw	a5,a5,-1
    802072ec:	0001f717          	auipc	a4,0x1f
    802072f0:	9cf72a23          	sw	a5,-1580(a4) # 80225cc0 <cons+0xa0>
      consputc(BACKSPACE);
    802072f4:	10000513          	li	a0,256
    802072f8:	00000097          	auipc	ra,0x0
    802072fc:	e80080e7          	jalr	-384(ra) # 80207178 <consputc>
    80207300:	bdc5                	j	802071f0 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207302:	ee0487e3          	beqz	s1,802071f0 <consoleintr+0x3a>
    80207306:	b731                	j	80207212 <consoleintr+0x5c>
      consputc(c);
    80207308:	4529                	li	a0,10
    8020730a:	00000097          	auipc	ra,0x0
    8020730e:	e6e080e7          	jalr	-402(ra) # 80207178 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80207312:	0001f797          	auipc	a5,0x1f
    80207316:	90e78793          	addi	a5,a5,-1778 # 80225c20 <cons>
    8020731a:	0a07a703          	lw	a4,160(a5)
    8020731e:	0017069b          	addiw	a3,a4,1
    80207322:	0006861b          	sext.w	a2,a3
    80207326:	0ad7a023          	sw	a3,160(a5)
    8020732a:	07f77713          	andi	a4,a4,127
    8020732e:	97ba                	add	a5,a5,a4
    80207330:	4729                	li	a4,10
    80207332:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    80207336:	0001f797          	auipc	a5,0x1f
    8020733a:	98c7a323          	sw	a2,-1658(a5) # 80225cbc <cons+0x9c>
        wakeup(&cons.r);
    8020733e:	0001f517          	auipc	a0,0x1f
    80207342:	97a50513          	addi	a0,a0,-1670 # 80225cb8 <cons+0x98>
    80207346:	ffffb097          	auipc	ra,0xffffb
    8020734a:	164080e7          	jalr	356(ra) # 802024aa <wakeup>
    8020734e:	b54d                	j	802071f0 <consoleintr+0x3a>

0000000080207350 <consoleinit>:

void
consoleinit(void)
{
    80207350:	1101                	addi	sp,sp,-32
    80207352:	ec06                	sd	ra,24(sp)
    80207354:	e822                	sd	s0,16(sp)
    80207356:	e426                	sd	s1,8(sp)
    80207358:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    8020735a:	0001f497          	auipc	s1,0x1f
    8020735e:	8c648493          	addi	s1,s1,-1850 # 80225c20 <cons>
    80207362:	00003597          	auipc	a1,0x3
    80207366:	96658593          	addi	a1,a1,-1690 # 80209cc8 <etext+0xcc8>
    8020736a:	8526                	mv	a0,s1
    8020736c:	ffff9097          	auipc	ra,0xffff9
    80207370:	33e080e7          	jalr	830(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    80207374:	0804ac23          	sw	zero,152(s1)
    80207378:	0804ae23          	sw	zero,156(s1)
    8020737c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80207380:	00008797          	auipc	a5,0x8
    80207384:	ab87b783          	ld	a5,-1352(a5) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x58>
    80207388:	00000717          	auipc	a4,0x0
    8020738c:	cd070713          	addi	a4,a4,-816 # 80207058 <consoleread>
    80207390:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207392:	00000717          	auipc	a4,0x0
    80207396:	c3270713          	addi	a4,a4,-974 # 80206fc4 <consolewrite>
    8020739a:	ef98                	sd	a4,24(a5)
}
    8020739c:	60e2                	ld	ra,24(sp)
    8020739e:	6442                	ld	s0,16(sp)
    802073a0:	64a2                	ld	s1,8(sp)
    802073a2:	6105                	addi	sp,sp,32
    802073a4:	8082                	ret

00000000802073a6 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    802073a6:	1141                	addi	sp,sp,-16
    802073a8:	e406                	sd	ra,8(sp)
    802073aa:	e022                	sd	s0,0(sp)
    802073ac:	0800                	addi	s0,sp,16
  if(i >= NUM)
    802073ae:	479d                	li	a5,7
    802073b0:	04a7cb63          	blt	a5,a0,80207406 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    802073b4:	0001f717          	auipc	a4,0x1f
    802073b8:	c4c70713          	addi	a4,a4,-948 # 80226000 <disk>
    802073bc:	972a                	add	a4,a4,a0
    802073be:	6789                	lui	a5,0x2
    802073c0:	97ba                	add	a5,a5,a4
    802073c2:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    802073c6:	eba1                	bnez	a5,80207416 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    802073c8:	00451713          	slli	a4,a0,0x4
    802073cc:	00021797          	auipc	a5,0x21
    802073d0:	c347b783          	ld	a5,-972(a5) # 80228000 <disk+0x2000>
    802073d4:	97ba                	add	a5,a5,a4
    802073d6:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    802073da:	0001f717          	auipc	a4,0x1f
    802073de:	c2670713          	addi	a4,a4,-986 # 80226000 <disk>
    802073e2:	972a                	add	a4,a4,a0
    802073e4:	6789                	lui	a5,0x2
    802073e6:	97ba                	add	a5,a5,a4
    802073e8:	4705                	li	a4,1
    802073ea:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802073ee:	00021517          	auipc	a0,0x21
    802073f2:	c2a50513          	addi	a0,a0,-982 # 80228018 <disk+0x2018>
    802073f6:	ffffb097          	auipc	ra,0xffffb
    802073fa:	0b4080e7          	jalr	180(ra) # 802024aa <wakeup>
}
    802073fe:	60a2                	ld	ra,8(sp)
    80207400:	6402                	ld	s0,0(sp)
    80207402:	0141                	addi	sp,sp,16
    80207404:	8082                	ret
    panic("virtio_disk_intr 1");
    80207406:	00003517          	auipc	a0,0x3
    8020740a:	8ca50513          	addi	a0,a0,-1846 # 80209cd0 <etext+0xcd0>
    8020740e:	ffff9097          	auipc	ra,0xffff9
    80207412:	d36080e7          	jalr	-714(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    80207416:	00003517          	auipc	a0,0x3
    8020741a:	8d250513          	addi	a0,a0,-1838 # 80209ce8 <etext+0xce8>
    8020741e:	ffff9097          	auipc	ra,0xffff9
    80207422:	d26080e7          	jalr	-730(ra) # 80200144 <panic>

0000000080207426 <virtio_disk_init>:
{
    80207426:	1141                	addi	sp,sp,-16
    80207428:	e406                	sd	ra,8(sp)
    8020742a:	e022                	sd	s0,0(sp)
    8020742c:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    8020742e:	00003597          	auipc	a1,0x3
    80207432:	8d258593          	addi	a1,a1,-1838 # 80209d00 <etext+0xd00>
    80207436:	00021517          	auipc	a0,0x21
    8020743a:	c7250513          	addi	a0,a0,-910 # 802280a8 <disk+0x20a8>
    8020743e:	ffff9097          	auipc	ra,0xffff9
    80207442:	26c080e7          	jalr	620(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80207446:	03f107b7          	lui	a5,0x3f10
    8020744a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020744c:	07b2                	slli	a5,a5,0xc
    8020744e:	4398                	lw	a4,0(a5)
    80207450:	2701                	sext.w	a4,a4
    80207452:	747277b7          	lui	a5,0x74727
    80207456:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    8020745a:	12f71563          	bne	a4,a5,80207584 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020745e:	03f107b7          	lui	a5,0x3f10
    80207462:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207464:	07b2                	slli	a5,a5,0xc
    80207466:	0791                	addi	a5,a5,4
    80207468:	439c                	lw	a5,0(a5)
    8020746a:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020746c:	4705                	li	a4,1
    8020746e:	10e79b63          	bne	a5,a4,80207584 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207472:	03f107b7          	lui	a5,0x3f10
    80207476:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207478:	07b2                	slli	a5,a5,0xc
    8020747a:	07a1                	addi	a5,a5,8
    8020747c:	439c                	lw	a5,0(a5)
    8020747e:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207480:	4709                	li	a4,2
    80207482:	10e79163          	bne	a5,a4,80207584 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80207486:	03f107b7          	lui	a5,0x3f10
    8020748a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020748c:	07b2                	slli	a5,a5,0xc
    8020748e:	47d8                	lw	a4,12(a5)
    80207490:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207492:	554d47b7          	lui	a5,0x554d4
    80207496:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020749a:	0ef71563          	bne	a4,a5,80207584 <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020749e:	03f107b7          	lui	a5,0x3f10
    802074a2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074a4:	07b2                	slli	a5,a5,0xc
    802074a6:	4705                	li	a4,1
    802074a8:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802074aa:	470d                	li	a4,3
    802074ac:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    802074ae:	03f10737          	lui	a4,0x3f10
    802074b2:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802074b4:	0732                	slli	a4,a4,0xc
    802074b6:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    802074b8:	c7ffe737          	lui	a4,0xc7ffe
    802074bc:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dd575f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    802074c0:	8ef9                	and	a3,a3,a4
    802074c2:	03f10737          	lui	a4,0x3f10
    802074c6:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802074c8:	0732                	slli	a4,a4,0xc
    802074ca:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    802074cc:	472d                	li	a4,11
    802074ce:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802074d0:	473d                	li	a4,15
    802074d2:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    802074d4:	03f107b7          	lui	a5,0x3f10
    802074d8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074da:	07b2                	slli	a5,a5,0xc
    802074dc:	6705                	lui	a4,0x1
    802074de:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802074e0:	03f107b7          	lui	a5,0x3f10
    802074e4:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074e6:	07b2                	slli	a5,a5,0xc
    802074e8:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802074ec:	03f107b7          	lui	a5,0x3f10
    802074f0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074f2:	07b2                	slli	a5,a5,0xc
    802074f4:	03478793          	addi	a5,a5,52
    802074f8:	439c                	lw	a5,0(a5)
    802074fa:	2781                	sext.w	a5,a5
  if(max == 0)
    802074fc:	cfc1                	beqz	a5,80207594 <virtio_disk_init+0x16e>
  if(max < NUM)
    802074fe:	471d                	li	a4,7
    80207500:	0af77263          	bgeu	a4,a5,802075a4 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80207504:	03f107b7          	lui	a5,0x3f10
    80207508:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020750a:	07b2                	slli	a5,a5,0xc
    8020750c:	4721                	li	a4,8
    8020750e:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80207510:	6609                	lui	a2,0x2
    80207512:	4581                	li	a1,0
    80207514:	0001f517          	auipc	a0,0x1f
    80207518:	aec50513          	addi	a0,a0,-1300 # 80226000 <disk>
    8020751c:	ffff9097          	auipc	ra,0xffff9
    80207520:	26e080e7          	jalr	622(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    80207524:	0001f697          	auipc	a3,0x1f
    80207528:	adc68693          	addi	a3,a3,-1316 # 80226000 <disk>
    8020752c:	00c6d713          	srli	a4,a3,0xc
    80207530:	2701                	sext.w	a4,a4
    80207532:	03f107b7          	lui	a5,0x3f10
    80207536:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207538:	07b2                	slli	a5,a5,0xc
    8020753a:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    8020753c:	00021797          	auipc	a5,0x21
    80207540:	ac478793          	addi	a5,a5,-1340 # 80228000 <disk+0x2000>
    80207544:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    80207546:	0001f717          	auipc	a4,0x1f
    8020754a:	b3a70713          	addi	a4,a4,-1222 # 80226080 <disk+0x80>
    8020754e:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80207550:	00020717          	auipc	a4,0x20
    80207554:	ab070713          	addi	a4,a4,-1360 # 80227000 <disk+0x1000>
    80207558:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    8020755a:	4705                	li	a4,1
    8020755c:	00e78c23          	sb	a4,24(a5)
    80207560:	00e78ca3          	sb	a4,25(a5)
    80207564:	00e78d23          	sb	a4,26(a5)
    80207568:	00e78da3          	sb	a4,27(a5)
    8020756c:	00e78e23          	sb	a4,28(a5)
    80207570:	00e78ea3          	sb	a4,29(a5)
    80207574:	00e78f23          	sb	a4,30(a5)
    80207578:	00e78fa3          	sb	a4,31(a5)
}
    8020757c:	60a2                	ld	ra,8(sp)
    8020757e:	6402                	ld	s0,0(sp)
    80207580:	0141                	addi	sp,sp,16
    80207582:	8082                	ret
    panic("could not find virtio disk");
    80207584:	00002517          	auipc	a0,0x2
    80207588:	78c50513          	addi	a0,a0,1932 # 80209d10 <etext+0xd10>
    8020758c:	ffff9097          	auipc	ra,0xffff9
    80207590:	bb8080e7          	jalr	-1096(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207594:	00002517          	auipc	a0,0x2
    80207598:	79c50513          	addi	a0,a0,1948 # 80209d30 <etext+0xd30>
    8020759c:	ffff9097          	auipc	ra,0xffff9
    802075a0:	ba8080e7          	jalr	-1112(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    802075a4:	00002517          	auipc	a0,0x2
    802075a8:	7ac50513          	addi	a0,a0,1964 # 80209d50 <etext+0xd50>
    802075ac:	ffff9097          	auipc	ra,0xffff9
    802075b0:	b98080e7          	jalr	-1128(ra) # 80200144 <panic>

00000000802075b4 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    802075b4:	7119                	addi	sp,sp,-128
    802075b6:	fc86                	sd	ra,120(sp)
    802075b8:	f8a2                	sd	s0,112(sp)
    802075ba:	f4a6                	sd	s1,104(sp)
    802075bc:	f0ca                	sd	s2,96(sp)
    802075be:	ecce                	sd	s3,88(sp)
    802075c0:	e8d2                	sd	s4,80(sp)
    802075c2:	e4d6                	sd	s5,72(sp)
    802075c4:	e0da                	sd	s6,64(sp)
    802075c6:	fc5e                	sd	s7,56(sp)
    802075c8:	f862                	sd	s8,48(sp)
    802075ca:	f466                	sd	s9,40(sp)
    802075cc:	0100                	addi	s0,sp,128
    802075ce:	8a2a                	mv	s4,a0
    802075d0:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    802075d2:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    802075d6:	00021517          	auipc	a0,0x21
    802075da:	ad250513          	addi	a0,a0,-1326 # 802280a8 <disk+0x20a8>
    802075de:	ffff9097          	auipc	ra,0xffff9
    802075e2:	110080e7          	jalr	272(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    802075e6:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    802075e8:	44a1                	li	s1,8
      disk.free[i] = 0;
    802075ea:	0001fb97          	auipc	s7,0x1f
    802075ee:	a16b8b93          	addi	s7,s7,-1514 # 80226000 <disk>
    802075f2:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    802075f4:	4a8d                	li	s5,3
    802075f6:	a88d                	j	80207668 <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    802075f8:	00fb8733          	add	a4,s7,a5
    802075fc:	975a                	add	a4,a4,s6
    802075fe:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80207602:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80207604:	0207c563          	bltz	a5,8020762e <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    80207608:	2905                	addiw	s2,s2,1
    8020760a:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    8020760c:	19590f63          	beq	s2,s5,802077aa <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    80207610:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80207612:	00021717          	auipc	a4,0x21
    80207616:	a0670713          	addi	a4,a4,-1530 # 80228018 <disk+0x2018>
    8020761a:	87ce                	mv	a5,s3
    if(disk.free[i]){
    8020761c:	00074683          	lbu	a3,0(a4)
    80207620:	fee1                	bnez	a3,802075f8 <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    80207622:	2785                	addiw	a5,a5,1
    80207624:	0705                	addi	a4,a4,1
    80207626:	fe979be3          	bne	a5,s1,8020761c <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    8020762a:	57fd                	li	a5,-1
    8020762c:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    8020762e:	03205163          	blez	s2,80207650 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80207632:	f9042503          	lw	a0,-112(s0)
    80207636:	00000097          	auipc	ra,0x0
    8020763a:	d70080e7          	jalr	-656(ra) # 802073a6 <free_desc>
      for(int j = 0; j < i; j++)
    8020763e:	4785                	li	a5,1
    80207640:	0127d863          	bge	a5,s2,80207650 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80207644:	f9442503          	lw	a0,-108(s0)
    80207648:	00000097          	auipc	ra,0x0
    8020764c:	d5e080e7          	jalr	-674(ra) # 802073a6 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80207650:	00021597          	auipc	a1,0x21
    80207654:	a5858593          	addi	a1,a1,-1448 # 802280a8 <disk+0x20a8>
    80207658:	00021517          	auipc	a0,0x21
    8020765c:	9c050513          	addi	a0,a0,-1600 # 80228018 <disk+0x2018>
    80207660:	ffffb097          	auipc	ra,0xffffb
    80207664:	cce080e7          	jalr	-818(ra) # 8020232e <sleep>
  for(int i = 0; i < 3; i++){
    80207668:	f9040613          	addi	a2,s0,-112
    8020766c:	894e                	mv	s2,s3
    8020766e:	b74d                	j	80207610 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80207670:	00021717          	auipc	a4,0x21
    80207674:	99073703          	ld	a4,-1648(a4) # 80228000 <disk+0x2000>
    80207678:	973e                	add	a4,a4,a5
    8020767a:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    8020767e:	0001f517          	auipc	a0,0x1f
    80207682:	98250513          	addi	a0,a0,-1662 # 80226000 <disk>
    80207686:	00021717          	auipc	a4,0x21
    8020768a:	97a70713          	addi	a4,a4,-1670 # 80228000 <disk+0x2000>
    8020768e:	6314                	ld	a3,0(a4)
    80207690:	96be                	add	a3,a3,a5
    80207692:	00c6d603          	lhu	a2,12(a3)
    80207696:	00166613          	ori	a2,a2,1
    8020769a:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020769e:	f9842683          	lw	a3,-104(s0)
    802076a2:	6310                	ld	a2,0(a4)
    802076a4:	97b2                	add	a5,a5,a2
    802076a6:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    802076aa:	20048613          	addi	a2,s1,512
    802076ae:	0612                	slli	a2,a2,0x4
    802076b0:	962a                	add	a2,a2,a0
    802076b2:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    802076b6:	00469793          	slli	a5,a3,0x4
    802076ba:	630c                	ld	a1,0(a4)
    802076bc:	95be                	add	a1,a1,a5
    802076be:	6689                	lui	a3,0x2
    802076c0:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    802076c4:	96ce                	add	a3,a3,s3
    802076c6:	96aa                	add	a3,a3,a0
    802076c8:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    802076ca:	6314                	ld	a3,0(a4)
    802076cc:	96be                	add	a3,a3,a5
    802076ce:	4585                	li	a1,1
    802076d0:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    802076d2:	6314                	ld	a3,0(a4)
    802076d4:	96be                	add	a3,a3,a5
    802076d6:	4509                	li	a0,2
    802076d8:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    802076dc:	6314                	ld	a3,0(a4)
    802076de:	97b6                	add	a5,a5,a3
    802076e0:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    802076e4:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    802076e8:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    802076ec:	6714                	ld	a3,8(a4)
    802076ee:	0026d783          	lhu	a5,2(a3)
    802076f2:	8b9d                	andi	a5,a5,7
    802076f4:	0789                	addi	a5,a5,2
    802076f6:	0786                	slli	a5,a5,0x1
    802076f8:	96be                	add	a3,a3,a5
    802076fa:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    802076fe:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80207702:	6718                	ld	a4,8(a4)
    80207704:	00275783          	lhu	a5,2(a4)
    80207708:	2785                	addiw	a5,a5,1
    8020770a:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    8020770e:	03f107b7          	lui	a5,0x3f10
    80207712:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207714:	07b2                	slli	a5,a5,0xc
    80207716:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    8020771a:	004a2783          	lw	a5,4(s4)
    8020771e:	02b79163          	bne	a5,a1,80207740 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    80207722:	00021917          	auipc	s2,0x21
    80207726:	98690913          	addi	s2,s2,-1658 # 802280a8 <disk+0x20a8>
  while(b->disk == 1) {
    8020772a:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    8020772c:	85ca                	mv	a1,s2
    8020772e:	8552                	mv	a0,s4
    80207730:	ffffb097          	auipc	ra,0xffffb
    80207734:	bfe080e7          	jalr	-1026(ra) # 8020232e <sleep>
  while(b->disk == 1) {
    80207738:	004a2783          	lw	a5,4(s4)
    8020773c:	fe9788e3          	beq	a5,s1,8020772c <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    80207740:	f9042483          	lw	s1,-112(s0)
    80207744:	20048713          	addi	a4,s1,512
    80207748:	0712                	slli	a4,a4,0x4
    8020774a:	0001f797          	auipc	a5,0x1f
    8020774e:	8b678793          	addi	a5,a5,-1866 # 80226000 <disk>
    80207752:	97ba                	add	a5,a5,a4
    80207754:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207758:	00021917          	auipc	s2,0x21
    8020775c:	8a890913          	addi	s2,s2,-1880 # 80228000 <disk+0x2000>
    80207760:	a019                	j	80207766 <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    80207762:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    80207766:	8526                	mv	a0,s1
    80207768:	00000097          	auipc	ra,0x0
    8020776c:	c3e080e7          	jalr	-962(ra) # 802073a6 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207770:	0492                	slli	s1,s1,0x4
    80207772:	00093783          	ld	a5,0(s2)
    80207776:	97a6                	add	a5,a5,s1
    80207778:	00c7d703          	lhu	a4,12(a5)
    8020777c:	8b05                	andi	a4,a4,1
    8020777e:	f375                	bnez	a4,80207762 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80207780:	00021517          	auipc	a0,0x21
    80207784:	92850513          	addi	a0,a0,-1752 # 802280a8 <disk+0x20a8>
    80207788:	ffff9097          	auipc	ra,0xffff9
    8020778c:	fba080e7          	jalr	-70(ra) # 80200742 <release>
}
    80207790:	70e6                	ld	ra,120(sp)
    80207792:	7446                	ld	s0,112(sp)
    80207794:	74a6                	ld	s1,104(sp)
    80207796:	7906                	ld	s2,96(sp)
    80207798:	69e6                	ld	s3,88(sp)
    8020779a:	6a46                	ld	s4,80(sp)
    8020779c:	6aa6                	ld	s5,72(sp)
    8020779e:	6b06                	ld	s6,64(sp)
    802077a0:	7be2                	ld	s7,56(sp)
    802077a2:	7c42                	ld	s8,48(sp)
    802077a4:	7ca2                	ld	s9,40(sp)
    802077a6:	6109                	addi	sp,sp,128
    802077a8:	8082                	ret
  if(write)
    802077aa:	018037b3          	snez	a5,s8
    802077ae:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    802077b2:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    802077b6:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    802077ba:	ffffa097          	auipc	ra,0xffffa
    802077be:	2d4080e7          	jalr	724(ra) # 80201a8e <myproc>
    802077c2:	f9042483          	lw	s1,-112(s0)
    802077c6:	00449993          	slli	s3,s1,0x4
    802077ca:	00021917          	auipc	s2,0x21
    802077ce:	83690913          	addi	s2,s2,-1994 # 80228000 <disk+0x2000>
    802077d2:	00093a83          	ld	s5,0(s2)
    802077d6:	9ace                	add	s5,s5,s3
    802077d8:	f8040593          	addi	a1,s0,-128
    802077dc:	6d28                	ld	a0,88(a0)
    802077de:	ffff9097          	auipc	ra,0xffff9
    802077e2:	432080e7          	jalr	1074(ra) # 80200c10 <kwalkaddr>
    802077e6:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    802077ea:	00093783          	ld	a5,0(s2)
    802077ee:	97ce                	add	a5,a5,s3
    802077f0:	4741                	li	a4,16
    802077f2:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    802077f4:	00093783          	ld	a5,0(s2)
    802077f8:	97ce                	add	a5,a5,s3
    802077fa:	4705                	li	a4,1
    802077fc:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80207800:	f9442783          	lw	a5,-108(s0)
    80207804:	00093703          	ld	a4,0(s2)
    80207808:	974e                	add	a4,a4,s3
    8020780a:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    8020780e:	0792                	slli	a5,a5,0x4
    80207810:	00093703          	ld	a4,0(s2)
    80207814:	973e                	add	a4,a4,a5
    80207816:	058a0693          	addi	a3,s4,88
    8020781a:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    8020781c:	00093703          	ld	a4,0(s2)
    80207820:	973e                	add	a4,a4,a5
    80207822:	20000693          	li	a3,512
    80207826:	c714                	sw	a3,8(a4)
  if(write)
    80207828:	e40c14e3          	bnez	s8,80207670 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    8020782c:	00020717          	auipc	a4,0x20
    80207830:	7d473703          	ld	a4,2004(a4) # 80228000 <disk+0x2000>
    80207834:	973e                	add	a4,a4,a5
    80207836:	4689                	li	a3,2
    80207838:	00d71623          	sh	a3,12(a4)
    8020783c:	b589                	j	8020767e <virtio_disk_rw+0xca>

000000008020783e <virtio_disk_intr>:

void
virtio_disk_intr()
{
    8020783e:	1101                	addi	sp,sp,-32
    80207840:	ec06                	sd	ra,24(sp)
    80207842:	e822                	sd	s0,16(sp)
    80207844:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80207846:	00021517          	auipc	a0,0x21
    8020784a:	86250513          	addi	a0,a0,-1950 # 802280a8 <disk+0x20a8>
    8020784e:	ffff9097          	auipc	ra,0xffff9
    80207852:	ea0080e7          	jalr	-352(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80207856:	00020717          	auipc	a4,0x20
    8020785a:	7aa70713          	addi	a4,a4,1962 # 80228000 <disk+0x2000>
    8020785e:	02075783          	lhu	a5,32(a4)
    80207862:	6b18                	ld	a4,16(a4)
    80207864:	00275683          	lhu	a3,2(a4)
    80207868:	8ebd                	xor	a3,a3,a5
    8020786a:	8a9d                	andi	a3,a3,7
    8020786c:	ceb9                	beqz	a3,802078ca <virtio_disk_intr+0x8c>
    8020786e:	e426                	sd	s1,8(sp)
    80207870:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80207872:	0001e917          	auipc	s2,0x1e
    80207876:	78e90913          	addi	s2,s2,1934 # 80226000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020787a:	00020497          	auipc	s1,0x20
    8020787e:	78648493          	addi	s1,s1,1926 # 80228000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80207882:	078e                	slli	a5,a5,0x3
    80207884:	973e                	add	a4,a4,a5
    80207886:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80207888:	20078713          	addi	a4,a5,512
    8020788c:	0712                	slli	a4,a4,0x4
    8020788e:	974a                	add	a4,a4,s2
    80207890:	03074703          	lbu	a4,48(a4)
    80207894:	e335                	bnez	a4,802078f8 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80207896:	20078793          	addi	a5,a5,512
    8020789a:	0792                	slli	a5,a5,0x4
    8020789c:	97ca                	add	a5,a5,s2
    8020789e:	7798                	ld	a4,40(a5)
    802078a0:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    802078a4:	7788                	ld	a0,40(a5)
    802078a6:	ffffb097          	auipc	ra,0xffffb
    802078aa:	c04080e7          	jalr	-1020(ra) # 802024aa <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    802078ae:	0204d783          	lhu	a5,32(s1)
    802078b2:	2785                	addiw	a5,a5,1
    802078b4:	8b9d                	andi	a5,a5,7
    802078b6:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802078ba:	6898                	ld	a4,16(s1)
    802078bc:	00275683          	lhu	a3,2(a4)
    802078c0:	8a9d                	andi	a3,a3,7
    802078c2:	fcf690e3          	bne	a3,a5,80207882 <virtio_disk_intr+0x44>
    802078c6:	64a2                	ld	s1,8(sp)
    802078c8:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    802078ca:	03f107b7          	lui	a5,0x3f10
    802078ce:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802078d0:	07b2                	slli	a5,a5,0xc
    802078d2:	53b8                	lw	a4,96(a5)
    802078d4:	8b0d                	andi	a4,a4,3
    802078d6:	03f107b7          	lui	a5,0x3f10
    802078da:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802078dc:	07b2                	slli	a5,a5,0xc
    802078de:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    802078e0:	00020517          	auipc	a0,0x20
    802078e4:	7c850513          	addi	a0,a0,1992 # 802280a8 <disk+0x20a8>
    802078e8:	ffff9097          	auipc	ra,0xffff9
    802078ec:	e5a080e7          	jalr	-422(ra) # 80200742 <release>
}
    802078f0:	60e2                	ld	ra,24(sp)
    802078f2:	6442                	ld	s0,16(sp)
    802078f4:	6105                	addi	sp,sp,32
    802078f6:	8082                	ret
      panic("virtio_disk_intr status");
    802078f8:	00002517          	auipc	a0,0x2
    802078fc:	47850513          	addi	a0,a0,1144 # 80209d70 <etext+0xd70>
    80207900:	ffff9097          	auipc	ra,0xffff9
    80207904:	844080e7          	jalr	-1980(ra) # 80200144 <panic>
	...

0000000080208000 <_trampoline>:
    80208000:	14051573          	csrrw	a0,sscratch,a0
    80208004:	02153423          	sd	ra,40(a0)
    80208008:	02253823          	sd	sp,48(a0)
    8020800c:	02353c23          	sd	gp,56(a0)
    80208010:	04453023          	sd	tp,64(a0)
    80208014:	04553423          	sd	t0,72(a0)
    80208018:	04653823          	sd	t1,80(a0)
    8020801c:	04753c23          	sd	t2,88(a0)
    80208020:	f120                	sd	s0,96(a0)
    80208022:	f524                	sd	s1,104(a0)
    80208024:	fd2c                	sd	a1,120(a0)
    80208026:	e150                	sd	a2,128(a0)
    80208028:	e554                	sd	a3,136(a0)
    8020802a:	e958                	sd	a4,144(a0)
    8020802c:	ed5c                	sd	a5,152(a0)
    8020802e:	0b053023          	sd	a6,160(a0)
    80208032:	0b153423          	sd	a7,168(a0)
    80208036:	0b253823          	sd	s2,176(a0)
    8020803a:	0b353c23          	sd	s3,184(a0)
    8020803e:	0d453023          	sd	s4,192(a0)
    80208042:	0d553423          	sd	s5,200(a0)
    80208046:	0d653823          	sd	s6,208(a0)
    8020804a:	0d753c23          	sd	s7,216(a0)
    8020804e:	0f853023          	sd	s8,224(a0)
    80208052:	0f953423          	sd	s9,232(a0)
    80208056:	0fa53823          	sd	s10,240(a0)
    8020805a:	0fb53c23          	sd	s11,248(a0)
    8020805e:	11c53023          	sd	t3,256(a0)
    80208062:	11d53423          	sd	t4,264(a0)
    80208066:	11e53823          	sd	t5,272(a0)
    8020806a:	11f53c23          	sd	t6,280(a0)
    8020806e:	140022f3          	csrr	t0,sscratch
    80208072:	06553823          	sd	t0,112(a0)
    80208076:	00853103          	ld	sp,8(a0)
    8020807a:	02053203          	ld	tp,32(a0)
    8020807e:	01053283          	ld	t0,16(a0)
    80208082:	00053303          	ld	t1,0(a0)
    80208086:	18031073          	csrw	satp,t1
    8020808a:	12000073          	sfence.vma
    8020808e:	8282                	jr	t0

0000000080208090 <userret>:
    80208090:	18059073          	csrw	satp,a1
    80208094:	12000073          	sfence.vma
    80208098:	07053283          	ld	t0,112(a0)
    8020809c:	14029073          	csrw	sscratch,t0
    802080a0:	02853083          	ld	ra,40(a0)
    802080a4:	03053103          	ld	sp,48(a0)
    802080a8:	03853183          	ld	gp,56(a0)
    802080ac:	04053203          	ld	tp,64(a0)
    802080b0:	04853283          	ld	t0,72(a0)
    802080b4:	05053303          	ld	t1,80(a0)
    802080b8:	05853383          	ld	t2,88(a0)
    802080bc:	7120                	ld	s0,96(a0)
    802080be:	7524                	ld	s1,104(a0)
    802080c0:	7d2c                	ld	a1,120(a0)
    802080c2:	6150                	ld	a2,128(a0)
    802080c4:	6554                	ld	a3,136(a0)
    802080c6:	6958                	ld	a4,144(a0)
    802080c8:	6d5c                	ld	a5,152(a0)
    802080ca:	0a053803          	ld	a6,160(a0)
    802080ce:	0a853883          	ld	a7,168(a0)
    802080d2:	0b053903          	ld	s2,176(a0)
    802080d6:	0b853983          	ld	s3,184(a0)
    802080da:	0c053a03          	ld	s4,192(a0)
    802080de:	0c853a83          	ld	s5,200(a0)
    802080e2:	0d053b03          	ld	s6,208(a0)
    802080e6:	0d853b83          	ld	s7,216(a0)
    802080ea:	0e053c03          	ld	s8,224(a0)
    802080ee:	0e853c83          	ld	s9,232(a0)
    802080f2:	0f053d03          	ld	s10,240(a0)
    802080f6:	0f853d83          	ld	s11,248(a0)
    802080fa:	10053e03          	ld	t3,256(a0)
    802080fe:	10853e83          	ld	t4,264(a0)
    80208102:	11053f03          	ld	t5,272(a0)
    80208106:	11853f83          	ld	t6,280(a0)
    8020810a:	14051573          	csrrw	a0,sscratch,a0
    8020810e:	10200073          	sret
	...
