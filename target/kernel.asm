
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	e5213103          	ld	sp,-430(sp) # 8020ee58 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    80200038:	d5c60613          	addi	a2,a2,-676 # 80209d90 <digits>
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
    8020009a:	152080e7          	jalr	338(ra) # 802071e8 <consputc>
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
    802000d0:	11c080e7          	jalr	284(ra) # 802071e8 <consputc>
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
    802001f0:	ba4a8a93          	addi	s5,s5,-1116 # 80209d90 <digits>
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
    80200236:	fb6080e7          	jalr	-74(ra) # 802071e8 <consputc>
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
    802002ca:	f22080e7          	jalr	-222(ra) # 802071e8 <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00007097          	auipc	ra,0x7
    802002d6:	f16080e7          	jalr	-234(ra) # 802071e8 <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00007097          	auipc	ra,0x7
    802002ea:	f02080e7          	jalr	-254(ra) # 802071e8 <consputc>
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
    80200310:	edc080e7          	jalr	-292(ra) # 802071e8 <consputc>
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
    80200332:	eba080e7          	jalr	-326(ra) # 802071e8 <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00007097          	auipc	ra,0x7
    8020033e:	eae080e7          	jalr	-338(ra) # 802071e8 <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00007097          	auipc	ra,0x7
    80200348:	ea4080e7          	jalr	-348(ra) # 802071e8 <consputc>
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
    80200480:	9b47b783          	ld	a5,-1612(a5) # 8020ee30 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020056c:	8c853503          	ld	a0,-1848(a0) # 8020ee30 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200a32:	e46080e7          	jalr	-442(ra) # 80202874 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00006097          	auipc	ra,0x6
    80200a3a:	562080e7          	jalr	1378(ra) # 80206f98 <plicinithart>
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
    80200a5a:	96a080e7          	jalr	-1686(ra) # 802073c0 <consoleinit>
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
    80200a8a:	9b8080e7          	jalr	-1608(ra) # 8020543e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	de6080e7          	jalr	-538(ra) # 80202874 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	f56080e7          	jalr	-170(ra) # 802019ec <procinit>
    plicinit();
    80200a9e:	00006097          	auipc	ra,0x6
    80200aa2:	4dc080e7          	jalr	1244(ra) # 80206f7a <plicinit>
    plicinithart();
    80200aa6:	00006097          	auipc	ra,0x6
    80200aaa:	4f2080e7          	jalr	1266(ra) # 80206f98 <plicinithart>
    disk_init();
    80200aae:	00005097          	auipc	ra,0x5
    80200ab2:	a2c080e7          	jalr	-1492(ra) # 802054da <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	c18080e7          	jalr	-1000(ra) # 802036ce <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	01a080e7          	jalr	26(ra) # 80203ad8 <fileinit>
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
    80200de8:	0444b483          	ld	s1,68(s1) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e24:	ff05b583          	ld	a1,-16(a1) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201aec:	dc8080e7          	jalr	-568(ra) # 802028b0 <usertrapret>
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
    80201b06:	0fe080e7          	jalr	254(ra) # 80205c00 <fat32_init>
    myproc()->cwd = ename("/");
    80201b0a:	00000097          	auipc	ra,0x0
    80201b0e:	f84080e7          	jalr	-124(ra) # 80201a8e <myproc>
    80201b12:	84aa                	mv	s1,a0
    80201b14:	00008517          	auipc	a0,0x8
    80201b18:	b1450513          	addi	a0,a0,-1260 # 80209628 <etext+0x628>
    80201b1c:	00005097          	auipc	ra,0x5
    80201b20:	424080e7          	jalr	1060(ra) # 80206f40 <ename>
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
    80201b92:	2826b683          	ld	a3,642(a3) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201dbe:	ee068693          	addi	a3,a3,-288 # ee0 <_entry-0x801ff120>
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
    80201f5c:	c42080e7          	jalr	-958(ra) # 80203b9a <filedup>
    80201f60:	00a93023          	sd	a0,0(s2)
    80201f64:	b7e5                	j	80201f4c <clone+0xb6>
  np->cwd = edup(p->cwd);
    80201f66:	158ab503          	ld	a0,344(s5)
    80201f6a:	00004097          	auipc	ra,0x4
    80201f6e:	538080e7          	jalr	1336(ra) # 802064a2 <edup>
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
    8020207e:	dd6bbb83          	ld	s7,-554(s7) # 8020ee50 <_GLOBAL_OFFSET_TABLE_+0x48>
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
    802020c8:	746080e7          	jalr	1862(ra) # 8020280a <swtch>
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
    80202194:	67a080e7          	jalr	1658(ra) # 8020280a <swtch>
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
    80202236:	9ba080e7          	jalr	-1606(ra) # 80203bec <fileclose>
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
    80202252:	536080e7          	jalr	1334(ra) # 80206784 <eput>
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
    80202642:	8aab8b93          	addi	s7,s7,-1878 # 8020dee8 <states.0>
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

int
wait4(int pid, uint64 addr, int options)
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
    802026ea:	e86a                	sd	s10,16(sp)
    802026ec:	1880                	addi	s0,sp,112
    802026ee:	8a2a                	mv	s4,a0
    802026f0:	8c2e                	mv	s8,a1
    802026f2:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    802026f4:	fffff097          	auipc	ra,0xfffff
    802026f8:	39a080e7          	jalr	922(ra) # 80201a8e <myproc>
    802026fc:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    802026fe:	ffffe097          	auipc	ra,0xffffe
    80202702:	ff0080e7          	jalr	-16(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    80202706:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    80202708:	4a91                	li	s5,4
        havekids = 1;
    8020270a:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    8020270c:	00019997          	auipc	s3,0x19
    80202710:	3e498993          	addi	s3,s3,996 # 8021baf0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    80202714:	001bfb93          	andi	s7,s7,1
    80202718:	a0f1                	j	802027e4 <wait4+0x112>
        acquire(&np->lock);
    8020271a:	8526                	mv	a0,s1
    8020271c:	ffffe097          	auipc	ra,0xffffe
    80202720:	fd2080e7          	jalr	-46(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202724:	4c9c                	lw	a5,24(s1)
    80202726:	03578563          	beq	a5,s5,80202750 <wait4+0x7e>
        release(&np->lock);
    8020272a:	8526                	mv	a0,s1
    8020272c:	ffffe097          	auipc	ra,0xffffe
    80202730:	016080e7          	jalr	22(ra) # 80200742 <release>
        havekids = 1;
    80202734:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    80202736:	17848493          	addi	s1,s1,376
    8020273a:	09348863          	beq	s1,s3,802027ca <wait4+0xf8>
      if(np->parent == p){
    8020273e:	709c                	ld	a5,32(s1)
    80202740:	ff279be3          	bne	a5,s2,80202736 <wait4+0x64>
        if(pid > 0 && np->pid != pid)
    80202744:	fd405be3          	blez	s4,8020271a <wait4+0x48>
    80202748:	5c9c                	lw	a5,56(s1)
    8020274a:	fd4788e3          	beq	a5,s4,8020271a <wait4+0x48>
    8020274e:	b7e5                	j	80202736 <wait4+0x64>
          kidpid = np->pid;
    80202750:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    80202754:	58dc                	lw	a5,52(s1)
    80202756:	0087979b          	slliw	a5,a5,0x8
    8020275a:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    8020275e:	000c0c63          	beqz	s8,80202776 <wait4+0xa4>
    80202762:	4611                	li	a2,4
    80202764:	f9c40593          	addi	a1,s0,-100
    80202768:	8562                	mv	a0,s8
    8020276a:	fffff097          	auipc	ra,0xfffff
    8020276e:	c4e080e7          	jalr	-946(ra) # 802013b8 <copyout2>
    80202772:	04054063          	bltz	a0,802027b2 <wait4+0xe0>
          freeproc(np);
    80202776:	8526                	mv	a0,s1
    80202778:	fffff097          	auipc	ra,0xfffff
    8020277c:	4e8080e7          	jalr	1256(ra) # 80201c60 <freeproc>
          release(&np->lock);
    80202780:	8526                	mv	a0,s1
    80202782:	ffffe097          	auipc	ra,0xffffe
    80202786:	fc0080e7          	jalr	-64(ra) # 80200742 <release>
          release(&p->lock);
    8020278a:	854a                	mv	a0,s2
    8020278c:	ffffe097          	auipc	ra,0xffffe
    80202790:	fb6080e7          	jalr	-74(ra) # 80200742 <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    80202794:	856a                	mv	a0,s10
    80202796:	70a6                	ld	ra,104(sp)
    80202798:	7406                	ld	s0,96(sp)
    8020279a:	64e6                	ld	s1,88(sp)
    8020279c:	6946                	ld	s2,80(sp)
    8020279e:	69a6                	ld	s3,72(sp)
    802027a0:	6a06                	ld	s4,64(sp)
    802027a2:	7ae2                	ld	s5,56(sp)
    802027a4:	7b42                	ld	s6,48(sp)
    802027a6:	7ba2                	ld	s7,40(sp)
    802027a8:	7c02                	ld	s8,32(sp)
    802027aa:	6ce2                	ld	s9,24(sp)
    802027ac:	6d42                	ld	s10,16(sp)
    802027ae:	6165                	addi	sp,sp,112
    802027b0:	8082                	ret
            release(&np->lock);
    802027b2:	8526                	mv	a0,s1
    802027b4:	ffffe097          	auipc	ra,0xffffe
    802027b8:	f8e080e7          	jalr	-114(ra) # 80200742 <release>
            release(&p->lock);
    802027bc:	854a                	mv	a0,s2
    802027be:	ffffe097          	auipc	ra,0xffffe
    802027c2:	f84080e7          	jalr	-124(ra) # 80200742 <release>
            return -1;
    802027c6:	5d7d                	li	s10,-1
    802027c8:	b7f1                	j	80202794 <wait4+0xc2>
    if(!havekids || p->killed){
    802027ca:	c31d                	beqz	a4,802027f0 <wait4+0x11e>
    802027cc:	03092d03          	lw	s10,48(s2)
    802027d0:	020d1063          	bnez	s10,802027f0 <wait4+0x11e>
    if(options & 1){
    802027d4:	020b9563          	bnez	s7,802027fe <wait4+0x12c>
    sleep(p, &p->lock);
    802027d8:	85ca                	mv	a1,s2
    802027da:	854a                	mv	a0,s2
    802027dc:	00000097          	auipc	ra,0x0
    802027e0:	b52080e7          	jalr	-1198(ra) # 8020232e <sleep>
    havekids = 0;
    802027e4:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802027e6:	00015497          	auipc	s1,0x15
    802027ea:	99a48493          	addi	s1,s1,-1638 # 80217180 <proc>
    802027ee:	bf81                	j	8020273e <wait4+0x6c>
      release(&p->lock);
    802027f0:	854a                	mv	a0,s2
    802027f2:	ffffe097          	auipc	ra,0xffffe
    802027f6:	f50080e7          	jalr	-176(ra) # 80200742 <release>
      return -1;
    802027fa:	5d7d                	li	s10,-1
    802027fc:	bf61                	j	80202794 <wait4+0xc2>
        release(&p->lock);
    802027fe:	854a                	mv	a0,s2
    80202800:	ffffe097          	auipc	ra,0xffffe
    80202804:	f42080e7          	jalr	-190(ra) # 80200742 <release>
        return 0;
    80202808:	b771                	j	80202794 <wait4+0xc2>

000000008020280a <swtch>:
    8020280a:	00153023          	sd	ra,0(a0)
    8020280e:	00253423          	sd	sp,8(a0)
    80202812:	e900                	sd	s0,16(a0)
    80202814:	ed04                	sd	s1,24(a0)
    80202816:	03253023          	sd	s2,32(a0)
    8020281a:	03353423          	sd	s3,40(a0)
    8020281e:	03453823          	sd	s4,48(a0)
    80202822:	03553c23          	sd	s5,56(a0)
    80202826:	05653023          	sd	s6,64(a0)
    8020282a:	05753423          	sd	s7,72(a0)
    8020282e:	05853823          	sd	s8,80(a0)
    80202832:	05953c23          	sd	s9,88(a0)
    80202836:	07a53023          	sd	s10,96(a0)
    8020283a:	07b53423          	sd	s11,104(a0)
    8020283e:	0005b083          	ld	ra,0(a1)
    80202842:	0085b103          	ld	sp,8(a1)
    80202846:	6980                	ld	s0,16(a1)
    80202848:	6d84                	ld	s1,24(a1)
    8020284a:	0205b903          	ld	s2,32(a1)
    8020284e:	0285b983          	ld	s3,40(a1)
    80202852:	0305ba03          	ld	s4,48(a1)
    80202856:	0385ba83          	ld	s5,56(a1)
    8020285a:	0405bb03          	ld	s6,64(a1)
    8020285e:	0485bb83          	ld	s7,72(a1)
    80202862:	0505bc03          	ld	s8,80(a1)
    80202866:	0585bc83          	ld	s9,88(a1)
    8020286a:	0605bd03          	ld	s10,96(a1)
    8020286e:	0685bd83          	ld	s11,104(a1)
    80202872:	8082                	ret

0000000080202874 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202874:	1141                	addi	sp,sp,-16
    80202876:	e406                	sd	ra,8(sp)
    80202878:	e022                	sd	s0,0(sp)
    8020287a:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    8020287c:	0000c797          	auipc	a5,0xc
    80202880:	5a47b783          	ld	a5,1444(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202884:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202888:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020288c:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202890:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202894:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202898:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    8020289c:	10479073          	csrw	sie,a5
  set_next_timeout();
    802028a0:	00003097          	auipc	ra,0x3
    802028a4:	bc6080e7          	jalr	-1082(ra) # 80205466 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    802028a8:	60a2                	ld	ra,8(sp)
    802028aa:	6402                	ld	s0,0(sp)
    802028ac:	0141                	addi	sp,sp,16
    802028ae:	8082                	ret

00000000802028b0 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    802028b0:	1141                	addi	sp,sp,-16
    802028b2:	e406                	sd	ra,8(sp)
    802028b4:	e022                	sd	s0,0(sp)
    802028b6:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    802028b8:	fffff097          	auipc	ra,0xfffff
    802028bc:	1d6080e7          	jalr	470(ra) # 80201a8e <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028c0:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    802028c4:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802028c6:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    802028ca:	0000c697          	auipc	a3,0xc
    802028ce:	5466b683          	ld	a3,1350(a3) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x8>
    802028d2:	0000c717          	auipc	a4,0xc
    802028d6:	56e73703          	ld	a4,1390(a4) # 8020ee40 <_GLOBAL_OFFSET_TABLE_+0x38>
    802028da:	8f15                	sub	a4,a4,a3
    802028dc:	040007b7          	lui	a5,0x4000
    802028e0:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    802028e2:	07b2                	slli	a5,a5,0xc
    802028e4:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    802028e6:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    802028ea:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    802028ec:	18002673          	csrr	a2,satp
    802028f0:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    802028f2:	7130                	ld	a2,96(a0)
    802028f4:	6138                	ld	a4,64(a0)
    802028f6:	6585                	lui	a1,0x1
    802028f8:	972e                	add	a4,a4,a1
    802028fa:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    802028fc:	7138                	ld	a4,96(a0)
    802028fe:	00000617          	auipc	a2,0x0
    80202902:	0fc60613          	addi	a2,a2,252 # 802029fa <usertrap>
    80202906:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202908:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    8020290a:	8612                	mv	a2,tp
    8020290c:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020290e:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202912:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202916:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020291a:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    8020291e:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202920:	6f18                	ld	a4,24(a4)
    80202922:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202926:	692c                	ld	a1,80(a0)
    80202928:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    8020292a:	0000c717          	auipc	a4,0xc
    8020292e:	4ee73703          	ld	a4,1262(a4) # 8020ee18 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202932:	8f15                	sub	a4,a4,a3
    80202934:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202936:	577d                	li	a4,-1
    80202938:	177e                	slli	a4,a4,0x3f
    8020293a:	8dd9                	or	a1,a1,a4
    8020293c:	02000537          	lui	a0,0x2000
    80202940:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202942:	0536                	slli	a0,a0,0xd
    80202944:	9782                	jalr	a5
}
    80202946:	60a2                	ld	ra,8(sp)
    80202948:	6402                	ld	s0,0(sp)
    8020294a:	0141                	addi	sp,sp,16
    8020294c:	8082                	ret

000000008020294e <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    8020294e:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202952:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202954:	0a07d263          	bgez	a5,802029f8 <devintr+0xaa>
int devintr(void) {
    80202958:	1101                	addi	sp,sp,-32
    8020295a:	ec06                	sd	ra,24(sp)
    8020295c:	e822                	sd	s0,16(sp)
    8020295e:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202960:	0ff7f713          	zext.b	a4,a5
    80202964:	46a5                	li	a3,9
    80202966:	00d70c63          	beq	a4,a3,8020297e <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    8020296a:	577d                	li	a4,-1
    8020296c:	177e                	slli	a4,a4,0x3f
    8020296e:	0715                	addi	a4,a4,5
	else { return 0;}
    80202970:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202972:	06e78d63          	beq	a5,a4,802029ec <devintr+0x9e>
}
    80202976:	60e2                	ld	ra,24(sp)
    80202978:	6442                	ld	s0,16(sp)
    8020297a:	6105                	addi	sp,sp,32
    8020297c:	8082                	ret
    8020297e:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202980:	00004097          	auipc	ra,0x4
    80202984:	65a080e7          	jalr	1626(ra) # 80206fda <plic_claim>
    80202988:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    8020298a:	47a9                	li	a5,10
    8020298c:	00f50963          	beq	a0,a5,8020299e <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202990:	4785                	li	a5,1
    80202992:	02f50e63          	beq	a0,a5,802029ce <devintr+0x80>
		return 1;
    80202996:	4505                	li	a0,1
		else if (irq) {
    80202998:	e0a1                	bnez	s1,802029d8 <devintr+0x8a>
    8020299a:	64a2                	ld	s1,8(sp)
    8020299c:	bfe9                	j	80202976 <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    8020299e:	4501                	li	a0,0
    802029a0:	4581                	li	a1,0
    802029a2:	4601                	li	a2,0
    802029a4:	4681                	li	a3,0
    802029a6:	4889                	li	a7,2
    802029a8:	00000073          	ecall
    802029ac:	2501                	sext.w	a0,a0
			if (-1 != c) {
    802029ae:	57fd                	li	a5,-1
    802029b0:	00f51a63          	bne	a0,a5,802029c4 <devintr+0x76>
		if (irq) { plic_complete(irq);}
    802029b4:	8526                	mv	a0,s1
    802029b6:	00004097          	auipc	ra,0x4
    802029ba:	64e080e7          	jalr	1614(ra) # 80207004 <plic_complete>
		return 1;
    802029be:	4505                	li	a0,1
    802029c0:	64a2                	ld	s1,8(sp)
    802029c2:	bf55                	j	80202976 <devintr+0x28>
				consoleintr(c);
    802029c4:	00005097          	auipc	ra,0x5
    802029c8:	862080e7          	jalr	-1950(ra) # 80207226 <consoleintr>
    802029cc:	b7e5                	j	802029b4 <devintr+0x66>
			disk_intr();
    802029ce:	00003097          	auipc	ra,0x3
    802029d2:	b58080e7          	jalr	-1192(ra) # 80205526 <disk_intr>
		if (irq) { plic_complete(irq);}
    802029d6:	bff9                	j	802029b4 <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    802029d8:	85a6                	mv	a1,s1
    802029da:	00007517          	auipc	a0,0x7
    802029de:	d2650513          	addi	a0,a0,-730 # 80209700 <etext+0x700>
    802029e2:	ffffd097          	auipc	ra,0xffffd
    802029e6:	7ac080e7          	jalr	1964(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    802029ea:	b7e9                	j	802029b4 <devintr+0x66>
		timer_tick();
    802029ec:	00003097          	auipc	ra,0x3
    802029f0:	aa0080e7          	jalr	-1376(ra) # 8020548c <timer_tick>
		return 2;
    802029f4:	4509                	li	a0,2
    802029f6:	b741                	j	80202976 <devintr+0x28>
}
    802029f8:	8082                	ret

00000000802029fa <usertrap>:
{
    802029fa:	1101                	addi	sp,sp,-32
    802029fc:	ec06                	sd	ra,24(sp)
    802029fe:	e822                	sd	s0,16(sp)
    80202a00:	e426                	sd	s1,8(sp)
    80202a02:	e04a                	sd	s2,0(sp)
    80202a04:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a06:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202a0a:	1007f793          	andi	a5,a5,256
    80202a0e:	e3ad                	bnez	a5,80202a70 <usertrap+0x76>
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202a10:	0000c797          	auipc	a5,0xc
    80202a14:	4107b783          	ld	a5,1040(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202a18:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202a1c:	fffff097          	auipc	ra,0xfffff
    80202a20:	072080e7          	jalr	114(ra) # 80201a8e <myproc>
    80202a24:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202a26:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202a28:	14102773          	csrr	a4,sepc
    80202a2c:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202a2e:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202a32:	47a1                	li	a5,8
    80202a34:	04f71c63          	bne	a4,a5,80202a8c <usertrap+0x92>
    if(p->killed)
    80202a38:	591c                	lw	a5,48(a0)
    80202a3a:	e3b9                	bnez	a5,80202a80 <usertrap+0x86>
    p->trapframe->epc += 4;
    80202a3c:	70b8                	ld	a4,96(s1)
    80202a3e:	6f1c                	ld	a5,24(a4)
    80202a40:	0791                	addi	a5,a5,4
    80202a42:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a44:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202a48:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a4c:	10079073          	csrw	sstatus,a5
    syscall();
    80202a50:	00000097          	auipc	ra,0x0
    80202a54:	5d4080e7          	jalr	1492(ra) # 80203024 <syscall>
  if(p->killed)
    80202a58:	589c                	lw	a5,48(s1)
    80202a5a:	ebd1                	bnez	a5,80202aee <usertrap+0xf4>
  usertrapret();
    80202a5c:	00000097          	auipc	ra,0x0
    80202a60:	e54080e7          	jalr	-428(ra) # 802028b0 <usertrapret>
}
    80202a64:	60e2                	ld	ra,24(sp)
    80202a66:	6442                	ld	s0,16(sp)
    80202a68:	64a2                	ld	s1,8(sp)
    80202a6a:	6902                	ld	s2,0(sp)
    80202a6c:	6105                	addi	sp,sp,32
    80202a6e:	8082                	ret
    panic("usertrap: not from user mode");
    80202a70:	00007517          	auipc	a0,0x7
    80202a74:	cb050513          	addi	a0,a0,-848 # 80209720 <etext+0x720>
    80202a78:	ffffd097          	auipc	ra,0xffffd
    80202a7c:	6cc080e7          	jalr	1740(ra) # 80200144 <panic>
      exit(-1);
    80202a80:	557d                	li	a0,-1
    80202a82:	fffff097          	auipc	ra,0xfffff
    80202a86:	770080e7          	jalr	1904(ra) # 802021f2 <exit>
    80202a8a:	bf4d                	j	80202a3c <usertrap+0x42>
  else if((which_dev = devintr()) != 0){
    80202a8c:	00000097          	auipc	ra,0x0
    80202a90:	ec2080e7          	jalr	-318(ra) # 8020294e <devintr>
    80202a94:	892a                	mv	s2,a0
    80202a96:	c501                	beqz	a0,80202a9e <usertrap+0xa4>
  if(p->killed)
    80202a98:	589c                	lw	a5,48(s1)
    80202a9a:	c3b1                	beqz	a5,80202ade <usertrap+0xe4>
    80202a9c:	a825                	j	80202ad4 <usertrap+0xda>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202a9e:	142025f3          	csrr	a1,scause
    printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202aa2:	16048693          	addi	a3,s1,352
    80202aa6:	5c90                	lw	a2,56(s1)
    80202aa8:	00007517          	auipc	a0,0x7
    80202aac:	c9850513          	addi	a0,a0,-872 # 80209740 <etext+0x740>
    80202ab0:	ffffd097          	auipc	ra,0xffffd
    80202ab4:	6de080e7          	jalr	1758(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202ab8:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202abc:	14302673          	csrr	a2,stval
    printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202ac0:	00007517          	auipc	a0,0x7
    80202ac4:	cb050513          	addi	a0,a0,-848 # 80209770 <etext+0x770>
    80202ac8:	ffffd097          	auipc	ra,0xffffd
    80202acc:	6c6080e7          	jalr	1734(ra) # 8020018e <printf>
    p->killed = 1;
    80202ad0:	4785                	li	a5,1
    80202ad2:	d89c                	sw	a5,48(s1)
    exit(-1);
    80202ad4:	557d                	li	a0,-1
    80202ad6:	fffff097          	auipc	ra,0xfffff
    80202ada:	71c080e7          	jalr	1820(ra) # 802021f2 <exit>
  if(which_dev == 2)
    80202ade:	4789                	li	a5,2
    80202ae0:	f6f91ee3          	bne	s2,a5,80202a5c <usertrap+0x62>
    yield();
    80202ae4:	00000097          	auipc	ra,0x0
    80202ae8:	80e080e7          	jalr	-2034(ra) # 802022f2 <yield>
    80202aec:	bf85                	j	80202a5c <usertrap+0x62>
  int which_dev = 0;
    80202aee:	4901                	li	s2,0
    80202af0:	b7d5                	j	80202ad4 <usertrap+0xda>

0000000080202af2 <kerneltrap>:
kerneltrap() {
    80202af2:	7179                	addi	sp,sp,-48
    80202af4:	f406                	sd	ra,40(sp)
    80202af6:	f022                	sd	s0,32(sp)
    80202af8:	ec26                	sd	s1,24(sp)
    80202afa:	e84a                	sd	s2,16(sp)
    80202afc:	e44e                	sd	s3,8(sp)
    80202afe:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202b00:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202b04:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202b08:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202b0c:	1004f793          	andi	a5,s1,256
    80202b10:	cb85                	beqz	a5,80202b40 <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202b12:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202b16:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202b18:	ef85                	bnez	a5,80202b50 <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202b1a:	00000097          	auipc	ra,0x0
    80202b1e:	e34080e7          	jalr	-460(ra) # 8020294e <devintr>
    80202b22:	cd1d                	beqz	a0,80202b60 <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202b24:	4789                	li	a5,2
    80202b26:	08f50b63          	beq	a0,a5,80202bbc <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202b2a:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b2e:	10049073          	csrw	sstatus,s1
}
    80202b32:	70a2                	ld	ra,40(sp)
    80202b34:	7402                	ld	s0,32(sp)
    80202b36:	64e2                	ld	s1,24(sp)
    80202b38:	6942                	ld	s2,16(sp)
    80202b3a:	69a2                	ld	s3,8(sp)
    80202b3c:	6145                	addi	sp,sp,48
    80202b3e:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202b40:	00007517          	auipc	a0,0x7
    80202b44:	c5050513          	addi	a0,a0,-944 # 80209790 <etext+0x790>
    80202b48:	ffffd097          	auipc	ra,0xffffd
    80202b4c:	5fc080e7          	jalr	1532(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202b50:	00007517          	auipc	a0,0x7
    80202b54:	c6850513          	addi	a0,a0,-920 # 802097b8 <etext+0x7b8>
    80202b58:	ffffd097          	auipc	ra,0xffffd
    80202b5c:	5ec080e7          	jalr	1516(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202b60:	85ce                	mv	a1,s3
    80202b62:	00007517          	auipc	a0,0x7
    80202b66:	c7650513          	addi	a0,a0,-906 # 802097d8 <etext+0x7d8>
    80202b6a:	ffffd097          	auipc	ra,0xffffd
    80202b6e:	624080e7          	jalr	1572(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202b72:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202b76:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202b7a:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202b7c:	00007517          	auipc	a0,0x7
    80202b80:	c6c50513          	addi	a0,a0,-916 # 802097e8 <etext+0x7e8>
    80202b84:	ffffd097          	auipc	ra,0xffffd
    80202b88:	60a080e7          	jalr	1546(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202b8c:	fffff097          	auipc	ra,0xfffff
    80202b90:	f02080e7          	jalr	-254(ra) # 80201a8e <myproc>
    if (p != 0) {
    80202b94:	cd01                	beqz	a0,80202bac <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202b96:	16050613          	addi	a2,a0,352
    80202b9a:	5d0c                	lw	a1,56(a0)
    80202b9c:	00007517          	auipc	a0,0x7
    80202ba0:	c6c50513          	addi	a0,a0,-916 # 80209808 <etext+0x808>
    80202ba4:	ffffd097          	auipc	ra,0xffffd
    80202ba8:	5ea080e7          	jalr	1514(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202bac:	00007517          	auipc	a0,0x7
    80202bb0:	c7450513          	addi	a0,a0,-908 # 80209820 <etext+0x820>
    80202bb4:	ffffd097          	auipc	ra,0xffffd
    80202bb8:	590080e7          	jalr	1424(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202bbc:	fffff097          	auipc	ra,0xfffff
    80202bc0:	ed2080e7          	jalr	-302(ra) # 80201a8e <myproc>
    80202bc4:	d13d                	beqz	a0,80202b2a <kerneltrap+0x38>
    80202bc6:	fffff097          	auipc	ra,0xfffff
    80202bca:	ec8080e7          	jalr	-312(ra) # 80201a8e <myproc>
    80202bce:	4d18                	lw	a4,24(a0)
    80202bd0:	478d                	li	a5,3
    80202bd2:	f4f71ce3          	bne	a4,a5,80202b2a <kerneltrap+0x38>
    yield();
    80202bd6:	fffff097          	auipc	ra,0xfffff
    80202bda:	71c080e7          	jalr	1820(ra) # 802022f2 <yield>
    80202bde:	b7b1                	j	80202b2a <kerneltrap+0x38>

0000000080202be0 <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202be0:	1101                	addi	sp,sp,-32
    80202be2:	ec06                	sd	ra,24(sp)
    80202be4:	e822                	sd	s0,16(sp)
    80202be6:	e426                	sd	s1,8(sp)
    80202be8:	1000                	addi	s0,sp,32
    80202bea:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202bec:	792c                	ld	a1,112(a0)
    80202bee:	00007517          	auipc	a0,0x7
    80202bf2:	c4250513          	addi	a0,a0,-958 # 80209830 <etext+0x830>
    80202bf6:	ffffd097          	auipc	ra,0xffffd
    80202bfa:	598080e7          	jalr	1432(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202bfe:	7cac                	ld	a1,120(s1)
    80202c00:	00007517          	auipc	a0,0x7
    80202c04:	c3850513          	addi	a0,a0,-968 # 80209838 <etext+0x838>
    80202c08:	ffffd097          	auipc	ra,0xffffd
    80202c0c:	586080e7          	jalr	1414(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202c10:	60cc                	ld	a1,128(s1)
    80202c12:	00007517          	auipc	a0,0x7
    80202c16:	c2e50513          	addi	a0,a0,-978 # 80209840 <etext+0x840>
    80202c1a:	ffffd097          	auipc	ra,0xffffd
    80202c1e:	574080e7          	jalr	1396(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202c22:	64cc                	ld	a1,136(s1)
    80202c24:	00007517          	auipc	a0,0x7
    80202c28:	c2450513          	addi	a0,a0,-988 # 80209848 <etext+0x848>
    80202c2c:	ffffd097          	auipc	ra,0xffffd
    80202c30:	562080e7          	jalr	1378(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202c34:	68cc                	ld	a1,144(s1)
    80202c36:	00007517          	auipc	a0,0x7
    80202c3a:	c1a50513          	addi	a0,a0,-998 # 80209850 <etext+0x850>
    80202c3e:	ffffd097          	auipc	ra,0xffffd
    80202c42:	550080e7          	jalr	1360(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202c46:	6ccc                	ld	a1,152(s1)
    80202c48:	00007517          	auipc	a0,0x7
    80202c4c:	c1050513          	addi	a0,a0,-1008 # 80209858 <etext+0x858>
    80202c50:	ffffd097          	auipc	ra,0xffffd
    80202c54:	53e080e7          	jalr	1342(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202c58:	70cc                	ld	a1,160(s1)
    80202c5a:	00007517          	auipc	a0,0x7
    80202c5e:	c0650513          	addi	a0,a0,-1018 # 80209860 <etext+0x860>
    80202c62:	ffffd097          	auipc	ra,0xffffd
    80202c66:	52c080e7          	jalr	1324(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80202c6a:	74cc                	ld	a1,168(s1)
    80202c6c:	00007517          	auipc	a0,0x7
    80202c70:	bfc50513          	addi	a0,a0,-1028 # 80209868 <etext+0x868>
    80202c74:	ffffd097          	auipc	ra,0xffffd
    80202c78:	51a080e7          	jalr	1306(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80202c7c:	64ac                	ld	a1,72(s1)
    80202c7e:	00007517          	auipc	a0,0x7
    80202c82:	bf250513          	addi	a0,a0,-1038 # 80209870 <etext+0x870>
    80202c86:	ffffd097          	auipc	ra,0xffffd
    80202c8a:	508080e7          	jalr	1288(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    80202c8e:	68ac                	ld	a1,80(s1)
    80202c90:	00007517          	auipc	a0,0x7
    80202c94:	be850513          	addi	a0,a0,-1048 # 80209878 <etext+0x878>
    80202c98:	ffffd097          	auipc	ra,0xffffd
    80202c9c:	4f6080e7          	jalr	1270(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    80202ca0:	6cac                	ld	a1,88(s1)
    80202ca2:	00007517          	auipc	a0,0x7
    80202ca6:	bde50513          	addi	a0,a0,-1058 # 80209880 <etext+0x880>
    80202caa:	ffffd097          	auipc	ra,0xffffd
    80202cae:	4e4080e7          	jalr	1252(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    80202cb2:	1004b583          	ld	a1,256(s1)
    80202cb6:	00007517          	auipc	a0,0x7
    80202cba:	bd250513          	addi	a0,a0,-1070 # 80209888 <etext+0x888>
    80202cbe:	ffffd097          	auipc	ra,0xffffd
    80202cc2:	4d0080e7          	jalr	1232(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80202cc6:	1084b583          	ld	a1,264(s1)
    80202cca:	00007517          	auipc	a0,0x7
    80202cce:	bc650513          	addi	a0,a0,-1082 # 80209890 <etext+0x890>
    80202cd2:	ffffd097          	auipc	ra,0xffffd
    80202cd6:	4bc080e7          	jalr	1212(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80202cda:	1104b583          	ld	a1,272(s1)
    80202cde:	00007517          	auipc	a0,0x7
    80202ce2:	bba50513          	addi	a0,a0,-1094 # 80209898 <etext+0x898>
    80202ce6:	ffffd097          	auipc	ra,0xffffd
    80202cea:	4a8080e7          	jalr	1192(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    80202cee:	1184b583          	ld	a1,280(s1)
    80202cf2:	00007517          	auipc	a0,0x7
    80202cf6:	bae50513          	addi	a0,a0,-1106 # 802098a0 <etext+0x8a0>
    80202cfa:	ffffd097          	auipc	ra,0xffffd
    80202cfe:	494080e7          	jalr	1172(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80202d02:	70ac                	ld	a1,96(s1)
    80202d04:	00007517          	auipc	a0,0x7
    80202d08:	ba450513          	addi	a0,a0,-1116 # 802098a8 <etext+0x8a8>
    80202d0c:	ffffd097          	auipc	ra,0xffffd
    80202d10:	482080e7          	jalr	1154(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    80202d14:	74ac                	ld	a1,104(s1)
    80202d16:	00007517          	auipc	a0,0x7
    80202d1a:	b9a50513          	addi	a0,a0,-1126 # 802098b0 <etext+0x8b0>
    80202d1e:	ffffd097          	auipc	ra,0xffffd
    80202d22:	470080e7          	jalr	1136(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    80202d26:	78cc                	ld	a1,176(s1)
    80202d28:	00007517          	auipc	a0,0x7
    80202d2c:	b9050513          	addi	a0,a0,-1136 # 802098b8 <etext+0x8b8>
    80202d30:	ffffd097          	auipc	ra,0xffffd
    80202d34:	45e080e7          	jalr	1118(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80202d38:	7ccc                	ld	a1,184(s1)
    80202d3a:	00007517          	auipc	a0,0x7
    80202d3e:	b8650513          	addi	a0,a0,-1146 # 802098c0 <etext+0x8c0>
    80202d42:	ffffd097          	auipc	ra,0xffffd
    80202d46:	44c080e7          	jalr	1100(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80202d4a:	60ec                	ld	a1,192(s1)
    80202d4c:	00007517          	auipc	a0,0x7
    80202d50:	b7c50513          	addi	a0,a0,-1156 # 802098c8 <etext+0x8c8>
    80202d54:	ffffd097          	auipc	ra,0xffffd
    80202d58:	43a080e7          	jalr	1082(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80202d5c:	64ec                	ld	a1,200(s1)
    80202d5e:	00007517          	auipc	a0,0x7
    80202d62:	b7250513          	addi	a0,a0,-1166 # 802098d0 <etext+0x8d0>
    80202d66:	ffffd097          	auipc	ra,0xffffd
    80202d6a:	428080e7          	jalr	1064(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    80202d6e:	68ec                	ld	a1,208(s1)
    80202d70:	00007517          	auipc	a0,0x7
    80202d74:	b6850513          	addi	a0,a0,-1176 # 802098d8 <etext+0x8d8>
    80202d78:	ffffd097          	auipc	ra,0xffffd
    80202d7c:	416080e7          	jalr	1046(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    80202d80:	6cec                	ld	a1,216(s1)
    80202d82:	00007517          	auipc	a0,0x7
    80202d86:	b5e50513          	addi	a0,a0,-1186 # 802098e0 <etext+0x8e0>
    80202d8a:	ffffd097          	auipc	ra,0xffffd
    80202d8e:	404080e7          	jalr	1028(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    80202d92:	70ec                	ld	a1,224(s1)
    80202d94:	00007517          	auipc	a0,0x7
    80202d98:	b5450513          	addi	a0,a0,-1196 # 802098e8 <etext+0x8e8>
    80202d9c:	ffffd097          	auipc	ra,0xffffd
    80202da0:	3f2080e7          	jalr	1010(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80202da4:	74ec                	ld	a1,232(s1)
    80202da6:	00007517          	auipc	a0,0x7
    80202daa:	b4a50513          	addi	a0,a0,-1206 # 802098f0 <etext+0x8f0>
    80202dae:	ffffd097          	auipc	ra,0xffffd
    80202db2:	3e0080e7          	jalr	992(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80202db6:	78ec                	ld	a1,240(s1)
    80202db8:	00007517          	auipc	a0,0x7
    80202dbc:	b4050513          	addi	a0,a0,-1216 # 802098f8 <etext+0x8f8>
    80202dc0:	ffffd097          	auipc	ra,0xffffd
    80202dc4:	3ce080e7          	jalr	974(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80202dc8:	7cec                	ld	a1,248(s1)
    80202dca:	00007517          	auipc	a0,0x7
    80202dce:	b3e50513          	addi	a0,a0,-1218 # 80209908 <etext+0x908>
    80202dd2:	ffffd097          	auipc	ra,0xffffd
    80202dd6:	3bc080e7          	jalr	956(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80202dda:	748c                	ld	a1,40(s1)
    80202ddc:	00007517          	auipc	a0,0x7
    80202de0:	82c50513          	addi	a0,a0,-2004 # 80209608 <etext+0x608>
    80202de4:	ffffd097          	auipc	ra,0xffffd
    80202de8:	3aa080e7          	jalr	938(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80202dec:	788c                	ld	a1,48(s1)
    80202dee:	00007517          	auipc	a0,0x7
    80202df2:	b2a50513          	addi	a0,a0,-1238 # 80209918 <etext+0x918>
    80202df6:	ffffd097          	auipc	ra,0xffffd
    80202dfa:	398080e7          	jalr	920(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    80202dfe:	7c8c                	ld	a1,56(s1)
    80202e00:	00007517          	auipc	a0,0x7
    80202e04:	b2050513          	addi	a0,a0,-1248 # 80209920 <etext+0x920>
    80202e08:	ffffd097          	auipc	ra,0xffffd
    80202e0c:	386080e7          	jalr	902(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    80202e10:	60ac                	ld	a1,64(s1)
    80202e12:	00007517          	auipc	a0,0x7
    80202e16:	b1650513          	addi	a0,a0,-1258 # 80209928 <etext+0x928>
    80202e1a:	ffffd097          	auipc	ra,0xffffd
    80202e1e:	374080e7          	jalr	884(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80202e22:	6c8c                	ld	a1,24(s1)
    80202e24:	00007517          	auipc	a0,0x7
    80202e28:	b0c50513          	addi	a0,a0,-1268 # 80209930 <etext+0x930>
    80202e2c:	ffffd097          	auipc	ra,0xffffd
    80202e30:	362080e7          	jalr	866(ra) # 8020018e <printf>
}
    80202e34:	60e2                	ld	ra,24(sp)
    80202e36:	6442                	ld	s0,16(sp)
    80202e38:	64a2                	ld	s1,8(sp)
    80202e3a:	6105                	addi	sp,sp,32
    80202e3c:	8082                	ret

0000000080202e3e <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80202e3e:	1101                	addi	sp,sp,-32
    80202e40:	ec06                	sd	ra,24(sp)
    80202e42:	e822                	sd	s0,16(sp)
    80202e44:	e426                	sd	s1,8(sp)
    80202e46:	1000                	addi	s0,sp,32
    80202e48:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202e4a:	fffff097          	auipc	ra,0xfffff
    80202e4e:	c44080e7          	jalr	-956(ra) # 80201a8e <myproc>
  switch (n) {
    80202e52:	4795                	li	a5,5
    80202e54:	0497e163          	bltu	a5,s1,80202e96 <argraw+0x58>
    80202e58:	048a                	slli	s1,s1,0x2
    80202e5a:	00007717          	auipc	a4,0x7
    80202e5e:	f4a70713          	addi	a4,a4,-182 # 80209da4 <digits+0x14>
    80202e62:	94ba                	add	s1,s1,a4
    80202e64:	409c                	lw	a5,0(s1)
    80202e66:	97ba                	add	a5,a5,a4
    80202e68:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80202e6a:	713c                	ld	a5,96(a0)
    80202e6c:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80202e6e:	60e2                	ld	ra,24(sp)
    80202e70:	6442                	ld	s0,16(sp)
    80202e72:	64a2                	ld	s1,8(sp)
    80202e74:	6105                	addi	sp,sp,32
    80202e76:	8082                	ret
    return p->trapframe->a1;
    80202e78:	713c                	ld	a5,96(a0)
    80202e7a:	7fa8                	ld	a0,120(a5)
    80202e7c:	bfcd                	j	80202e6e <argraw+0x30>
    return p->trapframe->a2;
    80202e7e:	713c                	ld	a5,96(a0)
    80202e80:	63c8                	ld	a0,128(a5)
    80202e82:	b7f5                	j	80202e6e <argraw+0x30>
    return p->trapframe->a3;
    80202e84:	713c                	ld	a5,96(a0)
    80202e86:	67c8                	ld	a0,136(a5)
    80202e88:	b7dd                	j	80202e6e <argraw+0x30>
    return p->trapframe->a4;
    80202e8a:	713c                	ld	a5,96(a0)
    80202e8c:	6bc8                	ld	a0,144(a5)
    80202e8e:	b7c5                	j	80202e6e <argraw+0x30>
    return p->trapframe->a5;
    80202e90:	713c                	ld	a5,96(a0)
    80202e92:	6fc8                	ld	a0,152(a5)
    80202e94:	bfe9                	j	80202e6e <argraw+0x30>
  panic("argraw");
    80202e96:	00007517          	auipc	a0,0x7
    80202e9a:	aaa50513          	addi	a0,a0,-1366 # 80209940 <etext+0x940>
    80202e9e:	ffffd097          	auipc	ra,0xffffd
    80202ea2:	2a6080e7          	jalr	678(ra) # 80200144 <panic>

0000000080202ea6 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80202ea6:	7179                	addi	sp,sp,-48
    80202ea8:	f406                	sd	ra,40(sp)
    80202eaa:	f022                	sd	s0,32(sp)
    80202eac:	ec26                	sd	s1,24(sp)
    80202eae:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    80202eb0:	4501                	li	a0,0
    80202eb2:	00000097          	auipc	ra,0x0
    80202eb6:	f8c080e7          	jalr	-116(ra) # 80202e3e <argraw>
    80202eba:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80202ebc:	ffffd097          	auipc	ra,0xffffd
    80202ec0:	72c080e7          	jalr	1836(ra) # 802005e8 <freemem_amount>
    80202ec4:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80202ec8:	fffff097          	auipc	ra,0xfffff
    80202ecc:	7da080e7          	jalr	2010(ra) # 802026a2 <procnum>
    80202ed0:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80202ed4:	4641                	li	a2,16
    80202ed6:	fd040593          	addi	a1,s0,-48
    80202eda:	8526                	mv	a0,s1
    80202edc:	ffffe097          	auipc	ra,0xffffe
    80202ee0:	4dc080e7          	jalr	1244(ra) # 802013b8 <copyout2>
    return -1;
  }

  return 0;
    80202ee4:	957d                	srai	a0,a0,0x3f
    80202ee6:	70a2                	ld	ra,40(sp)
    80202ee8:	7402                	ld	s0,32(sp)
    80202eea:	64e2                	ld	s1,24(sp)
    80202eec:	6145                	addi	sp,sp,48
    80202eee:	8082                	ret

0000000080202ef0 <fetchaddr>:
{
    80202ef0:	1101                	addi	sp,sp,-32
    80202ef2:	ec06                	sd	ra,24(sp)
    80202ef4:	e822                	sd	s0,16(sp)
    80202ef6:	e426                	sd	s1,8(sp)
    80202ef8:	e04a                	sd	s2,0(sp)
    80202efa:	1000                	addi	s0,sp,32
    80202efc:	84aa                	mv	s1,a0
    80202efe:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202f00:	fffff097          	auipc	ra,0xfffff
    80202f04:	b8e080e7          	jalr	-1138(ra) # 80201a8e <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80202f08:	653c                	ld	a5,72(a0)
    80202f0a:	02f4f763          	bgeu	s1,a5,80202f38 <fetchaddr+0x48>
    80202f0e:	00848713          	addi	a4,s1,8
    80202f12:	02e7e563          	bltu	a5,a4,80202f3c <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80202f16:	4621                	li	a2,8
    80202f18:	85a6                	mv	a1,s1
    80202f1a:	854a                	mv	a0,s2
    80202f1c:	ffffe097          	auipc	ra,0xffffe
    80202f20:	57c080e7          	jalr	1404(ra) # 80201498 <copyin2>
    80202f24:	00a03533          	snez	a0,a0
    80202f28:	40a00533          	neg	a0,a0
}
    80202f2c:	60e2                	ld	ra,24(sp)
    80202f2e:	6442                	ld	s0,16(sp)
    80202f30:	64a2                	ld	s1,8(sp)
    80202f32:	6902                	ld	s2,0(sp)
    80202f34:	6105                	addi	sp,sp,32
    80202f36:	8082                	ret
    return -1;
    80202f38:	557d                	li	a0,-1
    80202f3a:	bfcd                	j	80202f2c <fetchaddr+0x3c>
    80202f3c:	557d                	li	a0,-1
    80202f3e:	b7fd                	j	80202f2c <fetchaddr+0x3c>

0000000080202f40 <fetchstr>:
{
    80202f40:	1101                	addi	sp,sp,-32
    80202f42:	ec06                	sd	ra,24(sp)
    80202f44:	e822                	sd	s0,16(sp)
    80202f46:	e426                	sd	s1,8(sp)
    80202f48:	1000                	addi	s0,sp,32
    80202f4a:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80202f4c:	85aa                	mv	a1,a0
    80202f4e:	8526                	mv	a0,s1
    80202f50:	ffffe097          	auipc	ra,0xffffe
    80202f54:	656080e7          	jalr	1622(ra) # 802015a6 <copyinstr2>
  if(err < 0)
    80202f58:	00054763          	bltz	a0,80202f66 <fetchstr+0x26>
  return strlen(buf);
    80202f5c:	8526                	mv	a0,s1
    80202f5e:	ffffe097          	auipc	ra,0xffffe
    80202f62:	9a8080e7          	jalr	-1624(ra) # 80200906 <strlen>
}
    80202f66:	60e2                	ld	ra,24(sp)
    80202f68:	6442                	ld	s0,16(sp)
    80202f6a:	64a2                	ld	s1,8(sp)
    80202f6c:	6105                	addi	sp,sp,32
    80202f6e:	8082                	ret

0000000080202f70 <argint>:
{
    80202f70:	1101                	addi	sp,sp,-32
    80202f72:	ec06                	sd	ra,24(sp)
    80202f74:	e822                	sd	s0,16(sp)
    80202f76:	e426                	sd	s1,8(sp)
    80202f78:	1000                	addi	s0,sp,32
    80202f7a:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202f7c:	00000097          	auipc	ra,0x0
    80202f80:	ec2080e7          	jalr	-318(ra) # 80202e3e <argraw>
    80202f84:	c088                	sw	a0,0(s1)
}
    80202f86:	4501                	li	a0,0
    80202f88:	60e2                	ld	ra,24(sp)
    80202f8a:	6442                	ld	s0,16(sp)
    80202f8c:	64a2                	ld	s1,8(sp)
    80202f8e:	6105                	addi	sp,sp,32
    80202f90:	8082                	ret

0000000080202f92 <sys_test_proc>:
sys_test_proc(void) {
    80202f92:	1101                	addi	sp,sp,-32
    80202f94:	ec06                	sd	ra,24(sp)
    80202f96:	e822                	sd	s0,16(sp)
    80202f98:	1000                	addi	s0,sp,32
    argint(0, &n);
    80202f9a:	fec40593          	addi	a1,s0,-20
    80202f9e:	4501                	li	a0,0
    80202fa0:	00000097          	auipc	ra,0x0
    80202fa4:	fd0080e7          	jalr	-48(ra) # 80202f70 <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80202fa8:	fffff097          	auipc	ra,0xfffff
    80202fac:	ae6080e7          	jalr	-1306(ra) # 80201a8e <myproc>
    80202fb0:	8612                	mv	a2,tp
    80202fb2:	fec42683          	lw	a3,-20(s0)
    80202fb6:	5d0c                	lw	a1,56(a0)
    80202fb8:	00007517          	auipc	a0,0x7
    80202fbc:	99050513          	addi	a0,a0,-1648 # 80209948 <etext+0x948>
    80202fc0:	ffffd097          	auipc	ra,0xffffd
    80202fc4:	1ce080e7          	jalr	462(ra) # 8020018e <printf>
}
    80202fc8:	4501                	li	a0,0
    80202fca:	60e2                	ld	ra,24(sp)
    80202fcc:	6442                	ld	s0,16(sp)
    80202fce:	6105                	addi	sp,sp,32
    80202fd0:	8082                	ret

0000000080202fd2 <argaddr>:
{
    80202fd2:	1101                	addi	sp,sp,-32
    80202fd4:	ec06                	sd	ra,24(sp)
    80202fd6:	e822                	sd	s0,16(sp)
    80202fd8:	e426                	sd	s1,8(sp)
    80202fda:	1000                	addi	s0,sp,32
    80202fdc:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202fde:	00000097          	auipc	ra,0x0
    80202fe2:	e60080e7          	jalr	-416(ra) # 80202e3e <argraw>
    80202fe6:	e088                	sd	a0,0(s1)
}
    80202fe8:	4501                	li	a0,0
    80202fea:	60e2                	ld	ra,24(sp)
    80202fec:	6442                	ld	s0,16(sp)
    80202fee:	64a2                	ld	s1,8(sp)
    80202ff0:	6105                	addi	sp,sp,32
    80202ff2:	8082                	ret

0000000080202ff4 <argstr>:
{
    80202ff4:	1101                	addi	sp,sp,-32
    80202ff6:	ec06                	sd	ra,24(sp)
    80202ff8:	e822                	sd	s0,16(sp)
    80202ffa:	e426                	sd	s1,8(sp)
    80202ffc:	e04a                	sd	s2,0(sp)
    80202ffe:	1000                	addi	s0,sp,32
    80203000:	84ae                	mv	s1,a1
    80203002:	8932                	mv	s2,a2
  *ip = argraw(n);
    80203004:	00000097          	auipc	ra,0x0
    80203008:	e3a080e7          	jalr	-454(ra) # 80202e3e <argraw>
  return fetchstr(addr, buf, max);
    8020300c:	864a                	mv	a2,s2
    8020300e:	85a6                	mv	a1,s1
    80203010:	00000097          	auipc	ra,0x0
    80203014:	f30080e7          	jalr	-208(ra) # 80202f40 <fetchstr>
}
    80203018:	60e2                	ld	ra,24(sp)
    8020301a:	6442                	ld	s0,16(sp)
    8020301c:	64a2                	ld	s1,8(sp)
    8020301e:	6902                	ld	s2,0(sp)
    80203020:	6105                	addi	sp,sp,32
    80203022:	8082                	ret

0000000080203024 <syscall>:
{
    80203024:	7179                	addi	sp,sp,-48
    80203026:	f406                	sd	ra,40(sp)
    80203028:	f022                	sd	s0,32(sp)
    8020302a:	ec26                	sd	s1,24(sp)
    8020302c:	e84a                	sd	s2,16(sp)
    8020302e:	e44e                	sd	s3,8(sp)
    80203030:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80203032:	fffff097          	auipc	ra,0xfffff
    80203036:	a5c080e7          	jalr	-1444(ra) # 80201a8e <myproc>
    8020303a:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    8020303c:	06053903          	ld	s2,96(a0)
    80203040:	0a893783          	ld	a5,168(s2)
    80203044:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80203048:	37fd                	addiw	a5,a5,-1
    8020304a:	10300713          	li	a4,259
    8020304e:	04f76763          	bltu	a4,a5,8020309c <syscall+0x78>
    80203052:	00399713          	slli	a4,s3,0x3
    80203056:	0000b797          	auipc	a5,0xb
    8020305a:	eba78793          	addi	a5,a5,-326 # 8020df10 <syscalls>
    8020305e:	97ba                	add	a5,a5,a4
    80203060:	639c                	ld	a5,0(a5)
    80203062:	cf8d                	beqz	a5,8020309c <syscall+0x78>
    p->trapframe->a0 = syscalls[num]();
    80203064:	9782                	jalr	a5
    80203066:	06a93823          	sd	a0,112(s2)
    if ((p->tmask & (1 << num)) != 0) {
    8020306a:	1704a783          	lw	a5,368(s1)
    8020306e:	4137d7bb          	sraw	a5,a5,s3
    80203072:	8b85                	andi	a5,a5,1
    80203074:	c3b9                	beqz	a5,802030ba <syscall+0x96>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80203076:	70b8                	ld	a4,96(s1)
    80203078:	098e                	slli	s3,s3,0x3
    8020307a:	0000b797          	auipc	a5,0xb
    8020307e:	6be78793          	addi	a5,a5,1726 # 8020e738 <sysnames>
    80203082:	97ce                	add	a5,a5,s3
    80203084:	7b34                	ld	a3,112(a4)
    80203086:	6390                	ld	a2,0(a5)
    80203088:	5c8c                	lw	a1,56(s1)
    8020308a:	00007517          	auipc	a0,0x7
    8020308e:	8ee50513          	addi	a0,a0,-1810 # 80209978 <etext+0x978>
    80203092:	ffffd097          	auipc	ra,0xffffd
    80203096:	0fc080e7          	jalr	252(ra) # 8020018e <printf>
    8020309a:	a005                	j	802030ba <syscall+0x96>
    printf("pid %d %s: unknown sys call %d\n",
    8020309c:	86ce                	mv	a3,s3
    8020309e:	16048613          	addi	a2,s1,352
    802030a2:	5c8c                	lw	a1,56(s1)
    802030a4:	00007517          	auipc	a0,0x7
    802030a8:	8ec50513          	addi	a0,a0,-1812 # 80209990 <etext+0x990>
    802030ac:	ffffd097          	auipc	ra,0xffffd
    802030b0:	0e2080e7          	jalr	226(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    802030b4:	70bc                	ld	a5,96(s1)
    802030b6:	577d                	li	a4,-1
    802030b8:	fbb8                	sd	a4,112(a5)
}
    802030ba:	70a2                	ld	ra,40(sp)
    802030bc:	7402                	ld	s0,32(sp)
    802030be:	64e2                	ld	s1,24(sp)
    802030c0:	6942                	ld	s2,16(sp)
    802030c2:	69a2                	ld	s3,8(sp)
    802030c4:	6145                	addi	sp,sp,48
    802030c6:	8082                	ret

00000000802030c8 <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    802030c8:	da010113          	addi	sp,sp,-608
    802030cc:	24113c23          	sd	ra,600(sp)
    802030d0:	24813823          	sd	s0,592(sp)
    802030d4:	25213023          	sd	s2,576(sp)
    802030d8:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802030da:	10400613          	li	a2,260
    802030de:	eb840593          	addi	a1,s0,-328
    802030e2:	4501                	li	a0,0
    802030e4:	00000097          	auipc	ra,0x0
    802030e8:	f10080e7          	jalr	-240(ra) # 80202ff4 <argstr>
    return -1;
    802030ec:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802030ee:	12054e63          	bltz	a0,8020322a <sys_exec+0x162>
    802030f2:	db040593          	addi	a1,s0,-592
    802030f6:	4505                	li	a0,1
    802030f8:	00000097          	auipc	ra,0x0
    802030fc:	eda080e7          	jalr	-294(ra) # 80202fd2 <argaddr>
    80203100:	12054563          	bltz	a0,8020322a <sys_exec+0x162>
    80203104:	24913423          	sd	s1,584(sp)
    80203108:	23313c23          	sd	s3,568(sp)
    8020310c:	23413823          	sd	s4,560(sp)
    80203110:	23513423          	sd	s5,552(sp)
    80203114:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    80203118:	db840a13          	addi	s4,s0,-584
    8020311c:	10000613          	li	a2,256
    80203120:	4581                	li	a1,0
    80203122:	8552                	mv	a0,s4
    80203124:	ffffd097          	auipc	ra,0xffffd
    80203128:	666080e7          	jalr	1638(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    8020312c:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    8020312e:	89d2                	mv	s3,s4
    80203130:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203132:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80203136:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8020313a:	00391513          	slli	a0,s2,0x3
    8020313e:	85d6                	mv	a1,s5
    80203140:	db043783          	ld	a5,-592(s0)
    80203144:	953e                	add	a0,a0,a5
    80203146:	00000097          	auipc	ra,0x0
    8020314a:	daa080e7          	jalr	-598(ra) # 80202ef0 <fetchaddr>
    8020314e:	02054a63          	bltz	a0,80203182 <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80203152:	da843783          	ld	a5,-600(s0)
    80203156:	cfa9                	beqz	a5,802031b0 <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80203158:	ffffd097          	auipc	ra,0xffffd
    8020315c:	42a080e7          	jalr	1066(ra) # 80200582 <kalloc>
    80203160:	85aa                	mv	a1,a0
    80203162:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203166:	cd11                	beqz	a0,80203182 <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    80203168:	6605                	lui	a2,0x1
    8020316a:	da843503          	ld	a0,-600(s0)
    8020316e:	00000097          	auipc	ra,0x0
    80203172:	dd2080e7          	jalr	-558(ra) # 80202f40 <fetchstr>
    80203176:	00054663          	bltz	a0,80203182 <sys_exec+0xba>
    if(i >= NELEM(argv)){
    8020317a:	0905                	addi	s2,s2,1
    8020317c:	09a1                	addi	s3,s3,8
    8020317e:	fb691ee3          	bne	s2,s6,8020313a <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203182:	100a0a13          	addi	s4,s4,256
    80203186:	6088                	ld	a0,0(s1)
    80203188:	c551                	beqz	a0,80203214 <sys_exec+0x14c>
    kfree(argv[i]);
    8020318a:	ffffd097          	auipc	ra,0xffffd
    8020318e:	2de080e7          	jalr	734(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203192:	04a1                	addi	s1,s1,8
    80203194:	ff4499e3          	bne	s1,s4,80203186 <sys_exec+0xbe>
  return -1;
    80203198:	597d                	li	s2,-1
    8020319a:	24813483          	ld	s1,584(sp)
    8020319e:	23813983          	ld	s3,568(sp)
    802031a2:	23013a03          	ld	s4,560(sp)
    802031a6:	22813a83          	ld	s5,552(sp)
    802031aa:	22013b03          	ld	s6,544(sp)
    802031ae:	a8b5                	j	8020322a <sys_exec+0x162>
      argv[i] = 0;
    802031b0:	0009079b          	sext.w	a5,s2
    802031b4:	078e                	slli	a5,a5,0x3
    802031b6:	fc078793          	addi	a5,a5,-64
    802031ba:	97a2                	add	a5,a5,s0
    802031bc:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    802031c0:	db840593          	addi	a1,s0,-584
    802031c4:	eb840513          	addi	a0,s0,-328
    802031c8:	00001097          	auipc	ra,0x1
    802031cc:	108080e7          	jalr	264(ra) # 802042d0 <exec>
    802031d0:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802031d2:	100a0a13          	addi	s4,s4,256
    802031d6:	6088                	ld	a0,0(s1)
    802031d8:	c11d                	beqz	a0,802031fe <sys_exec+0x136>
    kfree(argv[i]);
    802031da:	ffffd097          	auipc	ra,0xffffd
    802031de:	28e080e7          	jalr	654(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802031e2:	04a1                	addi	s1,s1,8
    802031e4:	ff4499e3          	bne	s1,s4,802031d6 <sys_exec+0x10e>
    802031e8:	24813483          	ld	s1,584(sp)
    802031ec:	23813983          	ld	s3,568(sp)
    802031f0:	23013a03          	ld	s4,560(sp)
    802031f4:	22813a83          	ld	s5,552(sp)
    802031f8:	22013b03          	ld	s6,544(sp)
    802031fc:	a03d                	j	8020322a <sys_exec+0x162>
  return ret;
    802031fe:	24813483          	ld	s1,584(sp)
    80203202:	23813983          	ld	s3,568(sp)
    80203206:	23013a03          	ld	s4,560(sp)
    8020320a:	22813a83          	ld	s5,552(sp)
    8020320e:	22013b03          	ld	s6,544(sp)
    80203212:	a821                	j	8020322a <sys_exec+0x162>
  return -1;
    80203214:	597d                	li	s2,-1
    80203216:	24813483          	ld	s1,584(sp)
    8020321a:	23813983          	ld	s3,568(sp)
    8020321e:	23013a03          	ld	s4,560(sp)
    80203222:	22813a83          	ld	s5,552(sp)
    80203226:	22013b03          	ld	s6,544(sp)
}
    8020322a:	854a                	mv	a0,s2
    8020322c:	25813083          	ld	ra,600(sp)
    80203230:	25013403          	ld	s0,592(sp)
    80203234:	24013903          	ld	s2,576(sp)
    80203238:	26010113          	addi	sp,sp,608
    8020323c:	8082                	ret

000000008020323e <sys_exit>:

uint64
sys_exit(void)
{
    8020323e:	1101                	addi	sp,sp,-32
    80203240:	ec06                	sd	ra,24(sp)
    80203242:	e822                	sd	s0,16(sp)
    80203244:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    80203246:	fec40593          	addi	a1,s0,-20
    8020324a:	4501                	li	a0,0
    8020324c:	00000097          	auipc	ra,0x0
    80203250:	d24080e7          	jalr	-732(ra) # 80202f70 <argint>
    return -1;
    80203254:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203256:	00054963          	bltz	a0,80203268 <sys_exit+0x2a>
  exit(n);
    8020325a:	fec42503          	lw	a0,-20(s0)
    8020325e:	fffff097          	auipc	ra,0xfffff
    80203262:	f94080e7          	jalr	-108(ra) # 802021f2 <exit>
  return 0;  // not reached
    80203266:	4781                	li	a5,0
}
    80203268:	853e                	mv	a0,a5
    8020326a:	60e2                	ld	ra,24(sp)
    8020326c:	6442                	ld	s0,16(sp)
    8020326e:	6105                	addi	sp,sp,32
    80203270:	8082                	ret

0000000080203272 <sys_getpid>:

uint64
sys_getpid(void)
{
    80203272:	1141                	addi	sp,sp,-16
    80203274:	e406                	sd	ra,8(sp)
    80203276:	e022                	sd	s0,0(sp)
    80203278:	0800                	addi	s0,sp,16
  return myproc()->pid;
    8020327a:	fffff097          	auipc	ra,0xfffff
    8020327e:	814080e7          	jalr	-2028(ra) # 80201a8e <myproc>
}
    80203282:	5d08                	lw	a0,56(a0)
    80203284:	60a2                	ld	ra,8(sp)
    80203286:	6402                	ld	s0,0(sp)
    80203288:	0141                	addi	sp,sp,16
    8020328a:	8082                	ret

000000008020328c <sys_fork>:

uint64
sys_fork(void)
{
    8020328c:	1141                	addi	sp,sp,-16
    8020328e:	e406                	sd	ra,8(sp)
    80203290:	e022                	sd	s0,0(sp)
    80203292:	0800                	addi	s0,sp,16
  return clone(17, 0);
    80203294:	4581                	li	a1,0
    80203296:	4545                	li	a0,17
    80203298:	fffff097          	auipc	ra,0xfffff
    8020329c:	bfe080e7          	jalr	-1026(ra) # 80201e96 <clone>
}
    802032a0:	60a2                	ld	ra,8(sp)
    802032a2:	6402                	ld	s0,0(sp)
    802032a4:	0141                	addi	sp,sp,16
    802032a6:	8082                	ret

00000000802032a8 <sys_wait4>:

uint64
sys_wait4(void)
{
    802032a8:	1101                	addi	sp,sp,-32
    802032aa:	ec06                	sd	ra,24(sp)
    802032ac:	e822                	sd	s0,16(sp)
    802032ae:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032b0:	fec40593          	addi	a1,s0,-20
    802032b4:	4501                	li	a0,0
    802032b6:	00000097          	auipc	ra,0x0
    802032ba:	cba080e7          	jalr	-838(ra) # 80202f70 <argint>
    return -1;
    802032be:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032c0:	04054163          	bltz	a0,80203302 <sys_wait4+0x5a>
    802032c4:	fe040593          	addi	a1,s0,-32
    802032c8:	4505                	li	a0,1
    802032ca:	00000097          	auipc	ra,0x0
    802032ce:	d08080e7          	jalr	-760(ra) # 80202fd2 <argaddr>
    return -1;
    802032d2:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032d4:	02054763          	bltz	a0,80203302 <sys_wait4+0x5a>
    802032d8:	fe840593          	addi	a1,s0,-24
    802032dc:	4509                	li	a0,2
    802032de:	00000097          	auipc	ra,0x0
    802032e2:	c92080e7          	jalr	-878(ra) # 80202f70 <argint>
    return -1;
    802032e6:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802032e8:	00054d63          	bltz	a0,80203302 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    802032ec:	fe842603          	lw	a2,-24(s0)
    802032f0:	fe043583          	ld	a1,-32(s0)
    802032f4:	fec42503          	lw	a0,-20(s0)
    802032f8:	fffff097          	auipc	ra,0xfffff
    802032fc:	3da080e7          	jalr	986(ra) # 802026d2 <wait4>
    80203300:	87aa                	mv	a5,a0
}
    80203302:	853e                	mv	a0,a5
    80203304:	60e2                	ld	ra,24(sp)
    80203306:	6442                	ld	s0,16(sp)
    80203308:	6105                	addi	sp,sp,32
    8020330a:	8082                	ret

000000008020330c <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    8020330c:	1101                	addi	sp,sp,-32
    8020330e:	ec06                	sd	ra,24(sp)
    80203310:	e822                	sd	s0,16(sp)
    80203312:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    80203314:	fe840593          	addi	a1,s0,-24
    80203318:	4501                	li	a0,0
    8020331a:	00000097          	auipc	ra,0x0
    8020331e:	cb8080e7          	jalr	-840(ra) # 80202fd2 <argaddr>
    80203322:	87aa                	mv	a5,a0
    return -1;
    80203324:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    80203326:	0007c963          	bltz	a5,80203338 <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    8020332a:	4601                	li	a2,0
    8020332c:	fe843583          	ld	a1,-24(s0)
    80203330:	fffff097          	auipc	ra,0xfffff
    80203334:	3a2080e7          	jalr	930(ra) # 802026d2 <wait4>
}
    80203338:	60e2                	ld	ra,24(sp)
    8020333a:	6442                	ld	s0,16(sp)
    8020333c:	6105                	addi	sp,sp,32
    8020333e:	8082                	ret

0000000080203340 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203340:	7179                	addi	sp,sp,-48
    80203342:	f406                	sd	ra,40(sp)
    80203344:	f022                	sd	s0,32(sp)
    80203346:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    80203348:	fdc40593          	addi	a1,s0,-36
    8020334c:	4501                	li	a0,0
    8020334e:	00000097          	auipc	ra,0x0
    80203352:	c22080e7          	jalr	-990(ra) # 80202f70 <argint>
    80203356:	87aa                	mv	a5,a0
    return -1;
    80203358:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020335a:	0207c263          	bltz	a5,8020337e <sys_sbrk+0x3e>
    8020335e:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    80203360:	ffffe097          	auipc	ra,0xffffe
    80203364:	72e080e7          	jalr	1838(ra) # 80201a8e <myproc>
    80203368:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    8020336a:	fdc42503          	lw	a0,-36(s0)
    8020336e:	fffff097          	auipc	ra,0xfffff
    80203372:	aac080e7          	jalr	-1364(ra) # 80201e1a <growproc>
    80203376:	00054863          	bltz	a0,80203386 <sys_sbrk+0x46>
    return -1;
  return addr;
    8020337a:	8526                	mv	a0,s1
    8020337c:	64e2                	ld	s1,24(sp)
}
    8020337e:	70a2                	ld	ra,40(sp)
    80203380:	7402                	ld	s0,32(sp)
    80203382:	6145                	addi	sp,sp,48
    80203384:	8082                	ret
    return -1;
    80203386:	557d                	li	a0,-1
    80203388:	64e2                	ld	s1,24(sp)
    8020338a:	bfd5                	j	8020337e <sys_sbrk+0x3e>

000000008020338c <sys_sleep>:

uint64
sys_sleep(void)
{
    8020338c:	7139                	addi	sp,sp,-64
    8020338e:	fc06                	sd	ra,56(sp)
    80203390:	f822                	sd	s0,48(sp)
    80203392:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    80203394:	fcc40593          	addi	a1,s0,-52
    80203398:	4501                	li	a0,0
    8020339a:	00000097          	auipc	ra,0x0
    8020339e:	bd6080e7          	jalr	-1066(ra) # 80202f70 <argint>
    return -1;
    802033a2:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802033a4:	06054d63          	bltz	a0,8020341e <sys_sleep+0x92>
    802033a8:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    802033aa:	0000c517          	auipc	a0,0xc
    802033ae:	a8e53503          	ld	a0,-1394(a0) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033b2:	ffffd097          	auipc	ra,0xffffd
    802033b6:	33c080e7          	jalr	828(ra) # 802006ee <acquire>
  ticks0 = ticks;
    802033ba:	0000c797          	auipc	a5,0xc
    802033be:	a8e7b783          	ld	a5,-1394(a5) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x40>
    802033c2:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    802033c6:	fcc42783          	lw	a5,-52(s0)
    802033ca:	c3a1                	beqz	a5,8020340a <sys_sleep+0x7e>
    802033cc:	f426                	sd	s1,40(sp)
    802033ce:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    802033d0:	0000c997          	auipc	s3,0xc
    802033d4:	a689b983          	ld	s3,-1432(s3) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033d8:	0000c497          	auipc	s1,0xc
    802033dc:	a704b483          	ld	s1,-1424(s1) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    802033e0:	ffffe097          	auipc	ra,0xffffe
    802033e4:	6ae080e7          	jalr	1710(ra) # 80201a8e <myproc>
    802033e8:	591c                	lw	a5,48(a0)
    802033ea:	ef9d                	bnez	a5,80203428 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    802033ec:	85ce                	mv	a1,s3
    802033ee:	8526                	mv	a0,s1
    802033f0:	fffff097          	auipc	ra,0xfffff
    802033f4:	f3e080e7          	jalr	-194(ra) # 8020232e <sleep>
  while(ticks - ticks0 < n){
    802033f8:	409c                	lw	a5,0(s1)
    802033fa:	412787bb          	subw	a5,a5,s2
    802033fe:	fcc42703          	lw	a4,-52(s0)
    80203402:	fce7efe3          	bltu	a5,a4,802033e0 <sys_sleep+0x54>
    80203406:	74a2                	ld	s1,40(sp)
    80203408:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    8020340a:	0000c517          	auipc	a0,0xc
    8020340e:	a2e53503          	ld	a0,-1490(a0) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203412:	ffffd097          	auipc	ra,0xffffd
    80203416:	330080e7          	jalr	816(ra) # 80200742 <release>
  return 0;
    8020341a:	4781                	li	a5,0
    8020341c:	7902                	ld	s2,32(sp)
}
    8020341e:	853e                	mv	a0,a5
    80203420:	70e2                	ld	ra,56(sp)
    80203422:	7442                	ld	s0,48(sp)
    80203424:	6121                	addi	sp,sp,64
    80203426:	8082                	ret
      release(&tickslock);
    80203428:	0000c517          	auipc	a0,0xc
    8020342c:	a1053503          	ld	a0,-1520(a0) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203430:	ffffd097          	auipc	ra,0xffffd
    80203434:	312080e7          	jalr	786(ra) # 80200742 <release>
      return -1;
    80203438:	57fd                	li	a5,-1
    8020343a:	74a2                	ld	s1,40(sp)
    8020343c:	7902                	ld	s2,32(sp)
    8020343e:	69e2                	ld	s3,24(sp)
    80203440:	bff9                	j	8020341e <sys_sleep+0x92>

0000000080203442 <sys_kill>:

uint64
sys_kill(void)
{
    80203442:	1101                	addi	sp,sp,-32
    80203444:	ec06                	sd	ra,24(sp)
    80203446:	e822                	sd	s0,16(sp)
    80203448:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    8020344a:	fec40593          	addi	a1,s0,-20
    8020344e:	4501                	li	a0,0
    80203450:	00000097          	auipc	ra,0x0
    80203454:	b20080e7          	jalr	-1248(ra) # 80202f70 <argint>
    80203458:	87aa                	mv	a5,a0
    return -1;
    8020345a:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    8020345c:	0007c863          	bltz	a5,8020346c <sys_kill+0x2a>
  return kill(pid);
    80203460:	fec42503          	lw	a0,-20(s0)
    80203464:	fffff097          	auipc	ra,0xfffff
    80203468:	0b0080e7          	jalr	176(ra) # 80202514 <kill>
}
    8020346c:	60e2                	ld	ra,24(sp)
    8020346e:	6442                	ld	s0,16(sp)
    80203470:	6105                	addi	sp,sp,32
    80203472:	8082                	ret

0000000080203474 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80203474:	1101                	addi	sp,sp,-32
    80203476:	ec06                	sd	ra,24(sp)
    80203478:	e822                	sd	s0,16(sp)
    8020347a:	e426                	sd	s1,8(sp)
    8020347c:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    8020347e:	0000c517          	auipc	a0,0xc
    80203482:	9ba53503          	ld	a0,-1606(a0) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203486:	ffffd097          	auipc	ra,0xffffd
    8020348a:	268080e7          	jalr	616(ra) # 802006ee <acquire>
  xticks = ticks;
    8020348e:	0000c797          	auipc	a5,0xc
    80203492:	9ba7b783          	ld	a5,-1606(a5) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203496:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203498:	0000c517          	auipc	a0,0xc
    8020349c:	9a053503          	ld	a0,-1632(a0) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x30>
    802034a0:	ffffd097          	auipc	ra,0xffffd
    802034a4:	2a2080e7          	jalr	674(ra) # 80200742 <release>
  return xticks;
}
    802034a8:	02049513          	slli	a0,s1,0x20
    802034ac:	9101                	srli	a0,a0,0x20
    802034ae:	60e2                	ld	ra,24(sp)
    802034b0:	6442                	ld	s0,16(sp)
    802034b2:	64a2                	ld	s1,8(sp)
    802034b4:	6105                	addi	sp,sp,32
    802034b6:	8082                	ret

00000000802034b8 <sys_trace>:

uint64
sys_trace(void)
{
    802034b8:	1101                	addi	sp,sp,-32
    802034ba:	ec06                	sd	ra,24(sp)
    802034bc:	e822                	sd	s0,16(sp)
    802034be:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    802034c0:	fec40593          	addi	a1,s0,-20
    802034c4:	4501                	li	a0,0
    802034c6:	00000097          	auipc	ra,0x0
    802034ca:	aaa080e7          	jalr	-1366(ra) # 80202f70 <argint>
    return -1;
    802034ce:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    802034d0:	00054b63          	bltz	a0,802034e6 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    802034d4:	ffffe097          	auipc	ra,0xffffe
    802034d8:	5ba080e7          	jalr	1466(ra) # 80201a8e <myproc>
    802034dc:	fec42783          	lw	a5,-20(s0)
    802034e0:	16f52823          	sw	a5,368(a0)
  return 0;
    802034e4:	4781                	li	a5,0
}
    802034e6:	853e                	mv	a0,a5
    802034e8:	60e2                	ld	ra,24(sp)
    802034ea:	6442                	ld	s0,16(sp)
    802034ec:	6105                	addi	sp,sp,32
    802034ee:	8082                	ret

00000000802034f0 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    802034f0:	7139                	addi	sp,sp,-64
    802034f2:	fc06                	sd	ra,56(sp)
    802034f4:	f822                	sd	s0,48(sp)
    802034f6:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802034f8:	fe840593          	addi	a1,s0,-24
    802034fc:	4501                	li	a0,0
    802034fe:	00000097          	auipc	ra,0x0
    80203502:	ad4080e7          	jalr	-1324(ra) # 80202fd2 <argaddr>
    return -1;
    80203506:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    80203508:	04054263          	bltz	a0,8020354c <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    8020350c:	0000c797          	auipc	a5,0xc
    80203510:	93c7b783          	ld	a5,-1732(a5) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203514:	0007e783          	lwu	a5,0(a5)
    80203518:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    8020351c:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203520:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    80203524:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    80203528:	02000613          	li	a2,32
    8020352c:	fc840593          	addi	a1,s0,-56
    80203530:	fe843503          	ld	a0,-24(s0)
    80203534:	ffffe097          	auipc	ra,0xffffe
    80203538:	e84080e7          	jalr	-380(ra) # 802013b8 <copyout2>
    8020353c:	00054d63          	bltz	a0,80203556 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203540:	0000c797          	auipc	a5,0xc
    80203544:	9087b783          	ld	a5,-1784(a5) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203548:	0007e783          	lwu	a5,0(a5)
}
    8020354c:	853e                	mv	a0,a5
    8020354e:	70e2                	ld	ra,56(sp)
    80203550:	7442                	ld	s0,48(sp)
    80203552:	6121                	addi	sp,sp,64
    80203554:	8082                	ret
    return -1;
    80203556:	57fd                	li	a5,-1
    80203558:	bfd5                	j	8020354c <sys_times+0x5c>

000000008020355a <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    8020355a:	7125                	addi	sp,sp,-416
    8020355c:	ef06                	sd	ra,408(sp)
    8020355e:	eb22                	sd	s0,400(sp)
    80203560:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203562:	fe840593          	addi	a1,s0,-24
    80203566:	4501                	li	a0,0
    80203568:	00000097          	auipc	ra,0x0
    8020356c:	a6a080e7          	jalr	-1430(ra) # 80202fd2 <argaddr>
    80203570:	87aa                	mv	a5,a0
    return -1;
    80203572:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203574:	0407cb63          	bltz	a5,802035ca <sys_uname+0x70>

  struct utsname un = {
    80203578:	00007797          	auipc	a5,0x7
    8020357c:	84878793          	addi	a5,a5,-1976 # 80209dc0 <digits+0x30>
    80203580:	e6040713          	addi	a4,s0,-416
    80203584:	00007817          	auipc	a6,0x7
    80203588:	9bc80813          	addi	a6,a6,-1604 # 80209f40 <digits+0x1b0>
    8020358c:	6388                	ld	a0,0(a5)
    8020358e:	678c                	ld	a1,8(a5)
    80203590:	6b90                	ld	a2,16(a5)
    80203592:	6f94                	ld	a3,24(a5)
    80203594:	e308                	sd	a0,0(a4)
    80203596:	e70c                	sd	a1,8(a4)
    80203598:	eb10                	sd	a2,16(a4)
    8020359a:	ef14                	sd	a3,24(a4)
    8020359c:	02078793          	addi	a5,a5,32
    802035a0:	02070713          	addi	a4,a4,32
    802035a4:	ff0794e3          	bne	a5,a6,8020358c <sys_uname+0x32>
    802035a8:	4394                	lw	a3,0(a5)
    802035aa:	c314                	sw	a3,0(a4)
    802035ac:	0047d783          	lhu	a5,4(a5)
    802035b0:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    802035b4:	18600613          	li	a2,390
    802035b8:	e6040593          	addi	a1,s0,-416
    802035bc:	fe843503          	ld	a0,-24(s0)
    802035c0:	ffffe097          	auipc	ra,0xffffe
    802035c4:	df8080e7          	jalr	-520(ra) # 802013b8 <copyout2>
    802035c8:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    802035ca:	60fa                	ld	ra,408(sp)
    802035cc:	645a                	ld	s0,400(sp)
    802035ce:	611d                	addi	sp,sp,416
    802035d0:	8082                	ret

00000000802035d2 <sys_getppid>:

uint64
sys_getppid(void)
{
    802035d2:	1101                	addi	sp,sp,-32
    802035d4:	ec06                	sd	ra,24(sp)
    802035d6:	e822                	sd	s0,16(sp)
    802035d8:	e426                	sd	s1,8(sp)
    802035da:	e04a                	sd	s2,0(sp)
    802035dc:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802035de:	ffffe097          	auipc	ra,0xffffe
    802035e2:	4b0080e7          	jalr	1200(ra) # 80201a8e <myproc>
    802035e6:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    802035e8:	ffffd097          	auipc	ra,0xffffd
    802035ec:	106080e7          	jalr	262(ra) # 802006ee <acquire>
  if(p->parent){
    802035f0:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    802035f2:	4901                	li	s2,0
  if(p->parent){
    802035f4:	c399                	beqz	a5,802035fa <sys_getppid+0x28>
    ppid = p->parent->pid;
    802035f6:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    802035fa:	8526                	mv	a0,s1
    802035fc:	ffffd097          	auipc	ra,0xffffd
    80203600:	146080e7          	jalr	326(ra) # 80200742 <release>

  return ppid;
}
    80203604:	854a                	mv	a0,s2
    80203606:	60e2                	ld	ra,24(sp)
    80203608:	6442                	ld	s0,16(sp)
    8020360a:	64a2                	ld	s1,8(sp)
    8020360c:	6902                	ld	s2,0(sp)
    8020360e:	6105                	addi	sp,sp,32
    80203610:	8082                	ret

0000000080203612 <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    80203612:	1141                	addi	sp,sp,-16
    80203614:	e406                	sd	ra,8(sp)
    80203616:	e022                	sd	s0,0(sp)
    80203618:	0800                	addi	s0,sp,16
  yield();
    8020361a:	fffff097          	auipc	ra,0xfffff
    8020361e:	cd8080e7          	jalr	-808(ra) # 802022f2 <yield>
  return 0; // 成功让出后返回 0
}
    80203622:	4501                	li	a0,0
    80203624:	60a2                	ld	ra,8(sp)
    80203626:	6402                	ld	s0,0(sp)
    80203628:	0141                	addi	sp,sp,16
    8020362a:	8082                	ret

000000008020362c <sys_clone>:

uint64
sys_clone(void)
{
    8020362c:	1101                	addi	sp,sp,-32
    8020362e:	ec06                	sd	ra,24(sp)
    80203630:	e822                	sd	s0,16(sp)
    80203632:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203634:	fe840593          	addi	a1,s0,-24
    80203638:	4501                	li	a0,0
    8020363a:	00000097          	auipc	ra,0x0
    8020363e:	936080e7          	jalr	-1738(ra) # 80202f70 <argint>
    return -1;
    80203642:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203644:	02054563          	bltz	a0,8020366e <sys_clone+0x42>
    80203648:	fe040593          	addi	a1,s0,-32
    8020364c:	4505                	li	a0,1
    8020364e:	00000097          	auipc	ra,0x0
    80203652:	984080e7          	jalr	-1660(ra) # 80202fd2 <argaddr>
    return -1;
    80203656:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203658:	00054b63          	bltz	a0,8020366e <sys_clone+0x42>
  
  return clone(flags, stack);
    8020365c:	fe043583          	ld	a1,-32(s0)
    80203660:	fe843503          	ld	a0,-24(s0)
    80203664:	fffff097          	auipc	ra,0xfffff
    80203668:	832080e7          	jalr	-1998(ra) # 80201e96 <clone>
    8020366c:	87aa                	mv	a5,a0
}
    8020366e:	853e                	mv	a0,a5
    80203670:	60e2                	ld	ra,24(sp)
    80203672:	6442                	ld	s0,16(sp)
    80203674:	6105                	addi	sp,sp,32
    80203676:	8082                	ret

0000000080203678 <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    80203678:	7179                	addi	sp,sp,-48
    8020367a:	f406                	sd	ra,40(sp)
    8020367c:	f022                	sd	s0,32(sp)
    8020367e:	ec26                	sd	s1,24(sp)
    80203680:	e84a                	sd	s2,16(sp)
    80203682:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    80203684:	ffffe097          	auipc	ra,0xffffe
    80203688:	40a080e7          	jalr	1034(ra) # 80201a8e <myproc>
    8020368c:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    8020368e:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    80203692:	fd840593          	addi	a1,s0,-40
    80203696:	4501                	li	a0,0
    80203698:	00000097          	auipc	ra,0x0
    8020369c:	93a080e7          	jalr	-1734(ra) # 80202fd2 <argaddr>
    802036a0:	00054563          	bltz	a0,802036aa <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    802036a4:	fd843503          	ld	a0,-40(s0)
    802036a8:	e901                	bnez	a0,802036b8 <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
    802036aa:	854a                	mv	a0,s2
    802036ac:	70a2                	ld	ra,40(sp)
    802036ae:	7402                	ld	s0,32(sp)
    802036b0:	64e2                	ld	s1,24(sp)
    802036b2:	6942                	ld	s2,16(sp)
    802036b4:	6145                	addi	sp,sp,48
    802036b6:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    802036b8:	4125053b          	subw	a0,a0,s2
    802036bc:	ffffe097          	auipc	ra,0xffffe
    802036c0:	75e080e7          	jalr	1886(ra) # 80201e1a <growproc>
    802036c4:	fe0543e3          	bltz	a0,802036aa <sys_brk+0x32>
  return p->sz;
    802036c8:	0484b903          	ld	s2,72(s1)
    802036cc:	bff9                	j	802036aa <sys_brk+0x32>

00000000802036ce <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    802036ce:	7139                	addi	sp,sp,-64
    802036d0:	fc06                	sd	ra,56(sp)
    802036d2:	f822                	sd	s0,48(sp)
    802036d4:	f426                	sd	s1,40(sp)
    802036d6:	f04a                	sd	s2,32(sp)
    802036d8:	ec4e                	sd	s3,24(sp)
    802036da:	e852                	sd	s4,16(sp)
    802036dc:	e456                	sd	s5,8(sp)
    802036de:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    802036e0:	00006597          	auipc	a1,0x6
    802036e4:	3d058593          	addi	a1,a1,976 # 80209ab0 <etext+0xab0>
    802036e8:	00018517          	auipc	a0,0x18
    802036ec:	40850513          	addi	a0,a0,1032 # 8021baf0 <bcache>
    802036f0:	ffffd097          	auipc	ra,0xffffd
    802036f4:	fba080e7          	jalr	-70(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    802036f8:	0001c797          	auipc	a5,0x1c
    802036fc:	3f878793          	addi	a5,a5,1016 # 8021faf0 <bcache+0x4000>
    80203700:	0001d717          	auipc	a4,0x1d
    80203704:	a5870713          	addi	a4,a4,-1448 # 80220158 <bcache+0x4668>
    80203708:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    8020370c:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203710:	00018497          	auipc	s1,0x18
    80203714:	3f848493          	addi	s1,s1,1016 # 8021bb08 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203718:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    8020371a:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    8020371c:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    8020371e:	00006a97          	auipc	s5,0x6
    80203722:	39aa8a93          	addi	s5,s5,922 # 80209ab8 <etext+0xab8>
    b->refcnt = 0;
    80203726:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    8020372a:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    8020372e:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203732:	6b893783          	ld	a5,1720(s2)
    80203736:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203738:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    8020373c:	85d6                	mv	a1,s5
    8020373e:	01048513          	addi	a0,s1,16
    80203742:	00000097          	auipc	ra,0x0
    80203746:	26c080e7          	jalr	620(ra) # 802039ae <initsleeplock>
    bcache.head.next->prev = b;
    8020374a:	6b893783          	ld	a5,1720(s2)
    8020374e:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203750:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203754:	25848493          	addi	s1,s1,600
    80203758:	fd3497e3          	bne	s1,s3,80203726 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    8020375c:	70e2                	ld	ra,56(sp)
    8020375e:	7442                	ld	s0,48(sp)
    80203760:	74a2                	ld	s1,40(sp)
    80203762:	7902                	ld	s2,32(sp)
    80203764:	69e2                	ld	s3,24(sp)
    80203766:	6a42                	ld	s4,16(sp)
    80203768:	6aa2                	ld	s5,8(sp)
    8020376a:	6121                	addi	sp,sp,64
    8020376c:	8082                	ret

000000008020376e <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    8020376e:	7179                	addi	sp,sp,-48
    80203770:	f406                	sd	ra,40(sp)
    80203772:	f022                	sd	s0,32(sp)
    80203774:	ec26                	sd	s1,24(sp)
    80203776:	e84a                	sd	s2,16(sp)
    80203778:	e44e                	sd	s3,8(sp)
    8020377a:	1800                	addi	s0,sp,48
    8020377c:	892a                	mv	s2,a0
    8020377e:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203780:	00018517          	auipc	a0,0x18
    80203784:	37050513          	addi	a0,a0,880 # 8021baf0 <bcache>
    80203788:	ffffd097          	auipc	ra,0xffffd
    8020378c:	f66080e7          	jalr	-154(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203790:	0001d497          	auipc	s1,0x1d
    80203794:	a184b483          	ld	s1,-1512(s1) # 802201a8 <bcache+0x46b8>
    80203798:	0001d797          	auipc	a5,0x1d
    8020379c:	9c078793          	addi	a5,a5,-1600 # 80220158 <bcache+0x4668>
    802037a0:	02f48f63          	beq	s1,a5,802037de <bread+0x70>
    802037a4:	873e                	mv	a4,a5
    802037a6:	a021                	j	802037ae <bread+0x40>
    802037a8:	68a4                	ld	s1,80(s1)
    802037aa:	02e48a63          	beq	s1,a4,802037de <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    802037ae:	449c                	lw	a5,8(s1)
    802037b0:	ff279ce3          	bne	a5,s2,802037a8 <bread+0x3a>
    802037b4:	44dc                	lw	a5,12(s1)
    802037b6:	ff3799e3          	bne	a5,s3,802037a8 <bread+0x3a>
      b->refcnt++;
    802037ba:	40bc                	lw	a5,64(s1)
    802037bc:	2785                	addiw	a5,a5,1
    802037be:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    802037c0:	00018517          	auipc	a0,0x18
    802037c4:	33050513          	addi	a0,a0,816 # 8021baf0 <bcache>
    802037c8:	ffffd097          	auipc	ra,0xffffd
    802037cc:	f7a080e7          	jalr	-134(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    802037d0:	01048513          	addi	a0,s1,16
    802037d4:	00000097          	auipc	ra,0x0
    802037d8:	214080e7          	jalr	532(ra) # 802039e8 <acquiresleep>
      return b;
    802037dc:	a8b9                	j	8020383a <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    802037de:	0001d497          	auipc	s1,0x1d
    802037e2:	9c24b483          	ld	s1,-1598(s1) # 802201a0 <bcache+0x46b0>
    802037e6:	0001d797          	auipc	a5,0x1d
    802037ea:	97278793          	addi	a5,a5,-1678 # 80220158 <bcache+0x4668>
    802037ee:	00f48863          	beq	s1,a5,802037fe <bread+0x90>
    802037f2:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    802037f4:	40bc                	lw	a5,64(s1)
    802037f6:	cf81                	beqz	a5,8020380e <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    802037f8:	64a4                	ld	s1,72(s1)
    802037fa:	fee49de3          	bne	s1,a4,802037f4 <bread+0x86>
  panic("bget: no buffers");
    802037fe:	00006517          	auipc	a0,0x6
    80203802:	2c250513          	addi	a0,a0,706 # 80209ac0 <etext+0xac0>
    80203806:	ffffd097          	auipc	ra,0xffffd
    8020380a:	93e080e7          	jalr	-1730(ra) # 80200144 <panic>
      b->dev = dev;
    8020380e:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203812:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203816:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    8020381a:	4785                	li	a5,1
    8020381c:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    8020381e:	00018517          	auipc	a0,0x18
    80203822:	2d250513          	addi	a0,a0,722 # 8021baf0 <bcache>
    80203826:	ffffd097          	auipc	ra,0xffffd
    8020382a:	f1c080e7          	jalr	-228(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    8020382e:	01048513          	addi	a0,s1,16
    80203832:	00000097          	auipc	ra,0x0
    80203836:	1b6080e7          	jalr	438(ra) # 802039e8 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    8020383a:	409c                	lw	a5,0(s1)
    8020383c:	cb89                	beqz	a5,8020384e <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    8020383e:	8526                	mv	a0,s1
    80203840:	70a2                	ld	ra,40(sp)
    80203842:	7402                	ld	s0,32(sp)
    80203844:	64e2                	ld	s1,24(sp)
    80203846:	6942                	ld	s2,16(sp)
    80203848:	69a2                	ld	s3,8(sp)
    8020384a:	6145                	addi	sp,sp,48
    8020384c:	8082                	ret
    disk_read(b);
    8020384e:	8526                	mv	a0,s1
    80203850:	00002097          	auipc	ra,0x2
    80203854:	ca2080e7          	jalr	-862(ra) # 802054f2 <disk_read>
    b->valid = 1;
    80203858:	4785                	li	a5,1
    8020385a:	c09c                	sw	a5,0(s1)
  return b;
    8020385c:	b7cd                	j	8020383e <bread+0xd0>

000000008020385e <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    8020385e:	1101                	addi	sp,sp,-32
    80203860:	ec06                	sd	ra,24(sp)
    80203862:	e822                	sd	s0,16(sp)
    80203864:	e426                	sd	s1,8(sp)
    80203866:	1000                	addi	s0,sp,32
    80203868:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    8020386a:	0541                	addi	a0,a0,16
    8020386c:	00000097          	auipc	ra,0x0
    80203870:	216080e7          	jalr	534(ra) # 80203a82 <holdingsleep>
    80203874:	c919                	beqz	a0,8020388a <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80203876:	8526                	mv	a0,s1
    80203878:	00002097          	auipc	ra,0x2
    8020387c:	c94080e7          	jalr	-876(ra) # 8020550c <disk_write>
}
    80203880:	60e2                	ld	ra,24(sp)
    80203882:	6442                	ld	s0,16(sp)
    80203884:	64a2                	ld	s1,8(sp)
    80203886:	6105                	addi	sp,sp,32
    80203888:	8082                	ret
    panic("bwrite");
    8020388a:	00006517          	auipc	a0,0x6
    8020388e:	24e50513          	addi	a0,a0,590 # 80209ad8 <etext+0xad8>
    80203892:	ffffd097          	auipc	ra,0xffffd
    80203896:	8b2080e7          	jalr	-1870(ra) # 80200144 <panic>

000000008020389a <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    8020389a:	1101                	addi	sp,sp,-32
    8020389c:	ec06                	sd	ra,24(sp)
    8020389e:	e822                	sd	s0,16(sp)
    802038a0:	e426                	sd	s1,8(sp)
    802038a2:	e04a                	sd	s2,0(sp)
    802038a4:	1000                	addi	s0,sp,32
    802038a6:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802038a8:	01050913          	addi	s2,a0,16
    802038ac:	854a                	mv	a0,s2
    802038ae:	00000097          	auipc	ra,0x0
    802038b2:	1d4080e7          	jalr	468(ra) # 80203a82 <holdingsleep>
    802038b6:	c925                	beqz	a0,80203926 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802038b8:	854a                	mv	a0,s2
    802038ba:	00000097          	auipc	ra,0x0
    802038be:	184080e7          	jalr	388(ra) # 80203a3e <releasesleep>

  acquire(&bcache.lock);
    802038c2:	00018517          	auipc	a0,0x18
    802038c6:	22e50513          	addi	a0,a0,558 # 8021baf0 <bcache>
    802038ca:	ffffd097          	auipc	ra,0xffffd
    802038ce:	e24080e7          	jalr	-476(ra) # 802006ee <acquire>
  b->refcnt--;
    802038d2:	40bc                	lw	a5,64(s1)
    802038d4:	37fd                	addiw	a5,a5,-1
    802038d6:	0007871b          	sext.w	a4,a5
    802038da:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    802038dc:	e71d                	bnez	a4,8020390a <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    802038de:	68b8                	ld	a4,80(s1)
    802038e0:	64bc                	ld	a5,72(s1)
    802038e2:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    802038e4:	68b8                	ld	a4,80(s1)
    802038e6:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    802038e8:	0001c797          	auipc	a5,0x1c
    802038ec:	20878793          	addi	a5,a5,520 # 8021faf0 <bcache+0x4000>
    802038f0:	6b87b703          	ld	a4,1720(a5)
    802038f4:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    802038f6:	0001d717          	auipc	a4,0x1d
    802038fa:	86270713          	addi	a4,a4,-1950 # 80220158 <bcache+0x4668>
    802038fe:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80203900:	6b87b703          	ld	a4,1720(a5)
    80203904:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203906:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    8020390a:	00018517          	auipc	a0,0x18
    8020390e:	1e650513          	addi	a0,a0,486 # 8021baf0 <bcache>
    80203912:	ffffd097          	auipc	ra,0xffffd
    80203916:	e30080e7          	jalr	-464(ra) # 80200742 <release>
}
    8020391a:	60e2                	ld	ra,24(sp)
    8020391c:	6442                	ld	s0,16(sp)
    8020391e:	64a2                	ld	s1,8(sp)
    80203920:	6902                	ld	s2,0(sp)
    80203922:	6105                	addi	sp,sp,32
    80203924:	8082                	ret
    panic("brelse");
    80203926:	00006517          	auipc	a0,0x6
    8020392a:	1ba50513          	addi	a0,a0,442 # 80209ae0 <etext+0xae0>
    8020392e:	ffffd097          	auipc	ra,0xffffd
    80203932:	816080e7          	jalr	-2026(ra) # 80200144 <panic>

0000000080203936 <bpin>:

void
bpin(struct buf *b) {
    80203936:	1101                	addi	sp,sp,-32
    80203938:	ec06                	sd	ra,24(sp)
    8020393a:	e822                	sd	s0,16(sp)
    8020393c:	e426                	sd	s1,8(sp)
    8020393e:	1000                	addi	s0,sp,32
    80203940:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203942:	00018517          	auipc	a0,0x18
    80203946:	1ae50513          	addi	a0,a0,430 # 8021baf0 <bcache>
    8020394a:	ffffd097          	auipc	ra,0xffffd
    8020394e:	da4080e7          	jalr	-604(ra) # 802006ee <acquire>
  b->refcnt++;
    80203952:	40bc                	lw	a5,64(s1)
    80203954:	2785                	addiw	a5,a5,1
    80203956:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203958:	00018517          	auipc	a0,0x18
    8020395c:	19850513          	addi	a0,a0,408 # 8021baf0 <bcache>
    80203960:	ffffd097          	auipc	ra,0xffffd
    80203964:	de2080e7          	jalr	-542(ra) # 80200742 <release>
}
    80203968:	60e2                	ld	ra,24(sp)
    8020396a:	6442                	ld	s0,16(sp)
    8020396c:	64a2                	ld	s1,8(sp)
    8020396e:	6105                	addi	sp,sp,32
    80203970:	8082                	ret

0000000080203972 <bunpin>:

void
bunpin(struct buf *b) {
    80203972:	1101                	addi	sp,sp,-32
    80203974:	ec06                	sd	ra,24(sp)
    80203976:	e822                	sd	s0,16(sp)
    80203978:	e426                	sd	s1,8(sp)
    8020397a:	1000                	addi	s0,sp,32
    8020397c:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020397e:	00018517          	auipc	a0,0x18
    80203982:	17250513          	addi	a0,a0,370 # 8021baf0 <bcache>
    80203986:	ffffd097          	auipc	ra,0xffffd
    8020398a:	d68080e7          	jalr	-664(ra) # 802006ee <acquire>
  b->refcnt--;
    8020398e:	40bc                	lw	a5,64(s1)
    80203990:	37fd                	addiw	a5,a5,-1
    80203992:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203994:	00018517          	auipc	a0,0x18
    80203998:	15c50513          	addi	a0,a0,348 # 8021baf0 <bcache>
    8020399c:	ffffd097          	auipc	ra,0xffffd
    802039a0:	da6080e7          	jalr	-602(ra) # 80200742 <release>
}
    802039a4:	60e2                	ld	ra,24(sp)
    802039a6:	6442                	ld	s0,16(sp)
    802039a8:	64a2                	ld	s1,8(sp)
    802039aa:	6105                	addi	sp,sp,32
    802039ac:	8082                	ret

00000000802039ae <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802039ae:	1101                	addi	sp,sp,-32
    802039b0:	ec06                	sd	ra,24(sp)
    802039b2:	e822                	sd	s0,16(sp)
    802039b4:	e426                	sd	s1,8(sp)
    802039b6:	e04a                	sd	s2,0(sp)
    802039b8:	1000                	addi	s0,sp,32
    802039ba:	84aa                	mv	s1,a0
    802039bc:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    802039be:	00006597          	auipc	a1,0x6
    802039c2:	12a58593          	addi	a1,a1,298 # 80209ae8 <etext+0xae8>
    802039c6:	0521                	addi	a0,a0,8
    802039c8:	ffffd097          	auipc	ra,0xffffd
    802039cc:	ce2080e7          	jalr	-798(ra) # 802006aa <initlock>
  lk->name = name;
    802039d0:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    802039d4:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802039d8:	0204a423          	sw	zero,40(s1)
}
    802039dc:	60e2                	ld	ra,24(sp)
    802039de:	6442                	ld	s0,16(sp)
    802039e0:	64a2                	ld	s1,8(sp)
    802039e2:	6902                	ld	s2,0(sp)
    802039e4:	6105                	addi	sp,sp,32
    802039e6:	8082                	ret

00000000802039e8 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    802039e8:	1101                	addi	sp,sp,-32
    802039ea:	ec06                	sd	ra,24(sp)
    802039ec:	e822                	sd	s0,16(sp)
    802039ee:	e426                	sd	s1,8(sp)
    802039f0:	e04a                	sd	s2,0(sp)
    802039f2:	1000                	addi	s0,sp,32
    802039f4:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802039f6:	00850913          	addi	s2,a0,8
    802039fa:	854a                	mv	a0,s2
    802039fc:	ffffd097          	auipc	ra,0xffffd
    80203a00:	cf2080e7          	jalr	-782(ra) # 802006ee <acquire>
  while (lk->locked) {
    80203a04:	409c                	lw	a5,0(s1)
    80203a06:	cb89                	beqz	a5,80203a18 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80203a08:	85ca                	mv	a1,s2
    80203a0a:	8526                	mv	a0,s1
    80203a0c:	fffff097          	auipc	ra,0xfffff
    80203a10:	922080e7          	jalr	-1758(ra) # 8020232e <sleep>
  while (lk->locked) {
    80203a14:	409c                	lw	a5,0(s1)
    80203a16:	fbed                	bnez	a5,80203a08 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80203a18:	4785                	li	a5,1
    80203a1a:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80203a1c:	ffffe097          	auipc	ra,0xffffe
    80203a20:	072080e7          	jalr	114(ra) # 80201a8e <myproc>
    80203a24:	5d1c                	lw	a5,56(a0)
    80203a26:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80203a28:	854a                	mv	a0,s2
    80203a2a:	ffffd097          	auipc	ra,0xffffd
    80203a2e:	d18080e7          	jalr	-744(ra) # 80200742 <release>
}
    80203a32:	60e2                	ld	ra,24(sp)
    80203a34:	6442                	ld	s0,16(sp)
    80203a36:	64a2                	ld	s1,8(sp)
    80203a38:	6902                	ld	s2,0(sp)
    80203a3a:	6105                	addi	sp,sp,32
    80203a3c:	8082                	ret

0000000080203a3e <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80203a3e:	1101                	addi	sp,sp,-32
    80203a40:	ec06                	sd	ra,24(sp)
    80203a42:	e822                	sd	s0,16(sp)
    80203a44:	e426                	sd	s1,8(sp)
    80203a46:	e04a                	sd	s2,0(sp)
    80203a48:	1000                	addi	s0,sp,32
    80203a4a:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203a4c:	00850913          	addi	s2,a0,8
    80203a50:	854a                	mv	a0,s2
    80203a52:	ffffd097          	auipc	ra,0xffffd
    80203a56:	c9c080e7          	jalr	-868(ra) # 802006ee <acquire>
  lk->locked = 0;
    80203a5a:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203a5e:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80203a62:	8526                	mv	a0,s1
    80203a64:	fffff097          	auipc	ra,0xfffff
    80203a68:	a46080e7          	jalr	-1466(ra) # 802024aa <wakeup>
  release(&lk->lk);
    80203a6c:	854a                	mv	a0,s2
    80203a6e:	ffffd097          	auipc	ra,0xffffd
    80203a72:	cd4080e7          	jalr	-812(ra) # 80200742 <release>
}
    80203a76:	60e2                	ld	ra,24(sp)
    80203a78:	6442                	ld	s0,16(sp)
    80203a7a:	64a2                	ld	s1,8(sp)
    80203a7c:	6902                	ld	s2,0(sp)
    80203a7e:	6105                	addi	sp,sp,32
    80203a80:	8082                	ret

0000000080203a82 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80203a82:	7179                	addi	sp,sp,-48
    80203a84:	f406                	sd	ra,40(sp)
    80203a86:	f022                	sd	s0,32(sp)
    80203a88:	ec26                	sd	s1,24(sp)
    80203a8a:	e84a                	sd	s2,16(sp)
    80203a8c:	1800                	addi	s0,sp,48
    80203a8e:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80203a90:	00850913          	addi	s2,a0,8
    80203a94:	854a                	mv	a0,s2
    80203a96:	ffffd097          	auipc	ra,0xffffd
    80203a9a:	c58080e7          	jalr	-936(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80203a9e:	409c                	lw	a5,0(s1)
    80203aa0:	ef91                	bnez	a5,80203abc <holdingsleep+0x3a>
    80203aa2:	4481                	li	s1,0
  release(&lk->lk);
    80203aa4:	854a                	mv	a0,s2
    80203aa6:	ffffd097          	auipc	ra,0xffffd
    80203aaa:	c9c080e7          	jalr	-868(ra) # 80200742 <release>
  return r;
}
    80203aae:	8526                	mv	a0,s1
    80203ab0:	70a2                	ld	ra,40(sp)
    80203ab2:	7402                	ld	s0,32(sp)
    80203ab4:	64e2                	ld	s1,24(sp)
    80203ab6:	6942                	ld	s2,16(sp)
    80203ab8:	6145                	addi	sp,sp,48
    80203aba:	8082                	ret
    80203abc:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80203abe:	0284a983          	lw	s3,40(s1)
    80203ac2:	ffffe097          	auipc	ra,0xffffe
    80203ac6:	fcc080e7          	jalr	-52(ra) # 80201a8e <myproc>
    80203aca:	5d04                	lw	s1,56(a0)
    80203acc:	413484b3          	sub	s1,s1,s3
    80203ad0:	0014b493          	seqz	s1,s1
    80203ad4:	69a2                	ld	s3,8(sp)
    80203ad6:	b7f9                	j	80203aa4 <holdingsleep+0x22>

0000000080203ad8 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80203ad8:	1101                	addi	sp,sp,-32
    80203ada:	ec06                	sd	ra,24(sp)
    80203adc:	e822                	sd	s0,16(sp)
    80203ade:	e426                	sd	s1,8(sp)
    80203ae0:	e04a                	sd	s2,0(sp)
    80203ae2:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80203ae4:	00006597          	auipc	a1,0x6
    80203ae8:	01458593          	addi	a1,a1,20 # 80209af8 <etext+0xaf8>
    80203aec:	0001d517          	auipc	a0,0x1d
    80203af0:	96450513          	addi	a0,a0,-1692 # 80220450 <ftable>
    80203af4:	ffffd097          	auipc	ra,0xffffd
    80203af8:	bb6080e7          	jalr	-1098(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203afc:	0001d497          	auipc	s1,0x1d
    80203b00:	96c48493          	addi	s1,s1,-1684 # 80220468 <ftable+0x18>
    80203b04:	0001e917          	auipc	s2,0x1e
    80203b08:	90490913          	addi	s2,s2,-1788 # 80221408 <tickslock>
    memset(f, 0, sizeof(struct file));
    80203b0c:	02800613          	li	a2,40
    80203b10:	4581                	li	a1,0
    80203b12:	8526                	mv	a0,s1
    80203b14:	ffffd097          	auipc	ra,0xffffd
    80203b18:	c76080e7          	jalr	-906(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b1c:	02848493          	addi	s1,s1,40
    80203b20:	ff2496e3          	bne	s1,s2,80203b0c <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80203b24:	60e2                	ld	ra,24(sp)
    80203b26:	6442                	ld	s0,16(sp)
    80203b28:	64a2                	ld	s1,8(sp)
    80203b2a:	6902                	ld	s2,0(sp)
    80203b2c:	6105                	addi	sp,sp,32
    80203b2e:	8082                	ret

0000000080203b30 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80203b30:	1101                	addi	sp,sp,-32
    80203b32:	ec06                	sd	ra,24(sp)
    80203b34:	e822                	sd	s0,16(sp)
    80203b36:	e426                	sd	s1,8(sp)
    80203b38:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80203b3a:	0001d517          	auipc	a0,0x1d
    80203b3e:	91650513          	addi	a0,a0,-1770 # 80220450 <ftable>
    80203b42:	ffffd097          	auipc	ra,0xffffd
    80203b46:	bac080e7          	jalr	-1108(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b4a:	0001d497          	auipc	s1,0x1d
    80203b4e:	91e48493          	addi	s1,s1,-1762 # 80220468 <ftable+0x18>
    80203b52:	0001e717          	auipc	a4,0x1e
    80203b56:	8b670713          	addi	a4,a4,-1866 # 80221408 <tickslock>
    if(f->ref == 0){
    80203b5a:	40dc                	lw	a5,4(s1)
    80203b5c:	cf99                	beqz	a5,80203b7a <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b5e:	02848493          	addi	s1,s1,40
    80203b62:	fee49ce3          	bne	s1,a4,80203b5a <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80203b66:	0001d517          	auipc	a0,0x1d
    80203b6a:	8ea50513          	addi	a0,a0,-1814 # 80220450 <ftable>
    80203b6e:	ffffd097          	auipc	ra,0xffffd
    80203b72:	bd4080e7          	jalr	-1068(ra) # 80200742 <release>
  return NULL;
    80203b76:	4481                	li	s1,0
    80203b78:	a819                	j	80203b8e <filealloc+0x5e>
      f->ref = 1;
    80203b7a:	4785                	li	a5,1
    80203b7c:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80203b7e:	0001d517          	auipc	a0,0x1d
    80203b82:	8d250513          	addi	a0,a0,-1838 # 80220450 <ftable>
    80203b86:	ffffd097          	auipc	ra,0xffffd
    80203b8a:	bbc080e7          	jalr	-1092(ra) # 80200742 <release>
}
    80203b8e:	8526                	mv	a0,s1
    80203b90:	60e2                	ld	ra,24(sp)
    80203b92:	6442                	ld	s0,16(sp)
    80203b94:	64a2                	ld	s1,8(sp)
    80203b96:	6105                	addi	sp,sp,32
    80203b98:	8082                	ret

0000000080203b9a <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80203b9a:	1101                	addi	sp,sp,-32
    80203b9c:	ec06                	sd	ra,24(sp)
    80203b9e:	e822                	sd	s0,16(sp)
    80203ba0:	e426                	sd	s1,8(sp)
    80203ba2:	1000                	addi	s0,sp,32
    80203ba4:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80203ba6:	0001d517          	auipc	a0,0x1d
    80203baa:	8aa50513          	addi	a0,a0,-1878 # 80220450 <ftable>
    80203bae:	ffffd097          	auipc	ra,0xffffd
    80203bb2:	b40080e7          	jalr	-1216(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203bb6:	40dc                	lw	a5,4(s1)
    80203bb8:	02f05263          	blez	a5,80203bdc <filedup+0x42>
    panic("filedup");
  f->ref++;
    80203bbc:	2785                	addiw	a5,a5,1
    80203bbe:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80203bc0:	0001d517          	auipc	a0,0x1d
    80203bc4:	89050513          	addi	a0,a0,-1904 # 80220450 <ftable>
    80203bc8:	ffffd097          	auipc	ra,0xffffd
    80203bcc:	b7a080e7          	jalr	-1158(ra) # 80200742 <release>
  return f;
}
    80203bd0:	8526                	mv	a0,s1
    80203bd2:	60e2                	ld	ra,24(sp)
    80203bd4:	6442                	ld	s0,16(sp)
    80203bd6:	64a2                	ld	s1,8(sp)
    80203bd8:	6105                	addi	sp,sp,32
    80203bda:	8082                	ret
    panic("filedup");
    80203bdc:	00006517          	auipc	a0,0x6
    80203be0:	f2450513          	addi	a0,a0,-220 # 80209b00 <etext+0xb00>
    80203be4:	ffffc097          	auipc	ra,0xffffc
    80203be8:	560080e7          	jalr	1376(ra) # 80200144 <panic>

0000000080203bec <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80203bec:	7139                	addi	sp,sp,-64
    80203bee:	fc06                	sd	ra,56(sp)
    80203bf0:	f822                	sd	s0,48(sp)
    80203bf2:	f426                	sd	s1,40(sp)
    80203bf4:	0080                	addi	s0,sp,64
    80203bf6:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80203bf8:	0001d517          	auipc	a0,0x1d
    80203bfc:	85850513          	addi	a0,a0,-1960 # 80220450 <ftable>
    80203c00:	ffffd097          	auipc	ra,0xffffd
    80203c04:	aee080e7          	jalr	-1298(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203c08:	40dc                	lw	a5,4(s1)
    80203c0a:	04f05b63          	blez	a5,80203c60 <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80203c0e:	37fd                	addiw	a5,a5,-1
    80203c10:	0007871b          	sext.w	a4,a5
    80203c14:	c0dc                	sw	a5,4(s1)
    80203c16:	06e04163          	bgtz	a4,80203c78 <fileclose+0x8c>
    80203c1a:	f04a                	sd	s2,32(sp)
    80203c1c:	ec4e                	sd	s3,24(sp)
    80203c1e:	e852                	sd	s4,16(sp)
    80203c20:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80203c22:	0004a903          	lw	s2,0(s1)
    80203c26:	0094ca03          	lbu	s4,9(s1)
    80203c2a:	0104b983          	ld	s3,16(s1)
    80203c2e:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80203c32:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80203c36:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80203c3a:	0001d517          	auipc	a0,0x1d
    80203c3e:	81650513          	addi	a0,a0,-2026 # 80220450 <ftable>
    80203c42:	ffffd097          	auipc	ra,0xffffd
    80203c46:	b00080e7          	jalr	-1280(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80203c4a:	4785                	li	a5,1
    80203c4c:	04f90363          	beq	s2,a5,80203c92 <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80203c50:	4789                	li	a5,2
    80203c52:	04f90b63          	beq	s2,a5,80203ca8 <fileclose+0xbc>
    80203c56:	7902                	ld	s2,32(sp)
    80203c58:	69e2                	ld	s3,24(sp)
    80203c5a:	6a42                	ld	s4,16(sp)
    80203c5c:	6aa2                	ld	s5,8(sp)
    80203c5e:	a02d                	j	80203c88 <fileclose+0x9c>
    80203c60:	f04a                	sd	s2,32(sp)
    80203c62:	ec4e                	sd	s3,24(sp)
    80203c64:	e852                	sd	s4,16(sp)
    80203c66:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80203c68:	00006517          	auipc	a0,0x6
    80203c6c:	ea050513          	addi	a0,a0,-352 # 80209b08 <etext+0xb08>
    80203c70:	ffffc097          	auipc	ra,0xffffc
    80203c74:	4d4080e7          	jalr	1236(ra) # 80200144 <panic>
    release(&ftable.lock);
    80203c78:	0001c517          	auipc	a0,0x1c
    80203c7c:	7d850513          	addi	a0,a0,2008 # 80220450 <ftable>
    80203c80:	ffffd097          	auipc	ra,0xffffd
    80203c84:	ac2080e7          	jalr	-1342(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    80203c88:	70e2                	ld	ra,56(sp)
    80203c8a:	7442                	ld	s0,48(sp)
    80203c8c:	74a2                	ld	s1,40(sp)
    80203c8e:	6121                	addi	sp,sp,64
    80203c90:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80203c92:	85d2                	mv	a1,s4
    80203c94:	854e                	mv	a0,s3
    80203c96:	00000097          	auipc	ra,0x0
    80203c9a:	3e6080e7          	jalr	998(ra) # 8020407c <pipeclose>
    80203c9e:	7902                	ld	s2,32(sp)
    80203ca0:	69e2                	ld	s3,24(sp)
    80203ca2:	6a42                	ld	s4,16(sp)
    80203ca4:	6aa2                	ld	s5,8(sp)
    80203ca6:	b7cd                	j	80203c88 <fileclose+0x9c>
    eput(ff.ep);
    80203ca8:	8556                	mv	a0,s5
    80203caa:	00003097          	auipc	ra,0x3
    80203cae:	ada080e7          	jalr	-1318(ra) # 80206784 <eput>
    80203cb2:	7902                	ld	s2,32(sp)
    80203cb4:	69e2                	ld	s3,24(sp)
    80203cb6:	6a42                	ld	s4,16(sp)
    80203cb8:	6aa2                	ld	s5,8(sp)
    80203cba:	b7f9                	j	80203c88 <fileclose+0x9c>

0000000080203cbc <filestat>:
filestat(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();
  struct stat st;
  
  if(f->type == FD_ENTRY){
    80203cbc:	4118                	lw	a4,0(a0)
    80203cbe:	4789                	li	a5,2
    80203cc0:	04f71e63          	bne	a4,a5,80203d1c <filestat+0x60>
{
    80203cc4:	7159                	addi	sp,sp,-112
    80203cc6:	f486                	sd	ra,104(sp)
    80203cc8:	f0a2                	sd	s0,96(sp)
    80203cca:	eca6                	sd	s1,88(sp)
    80203ccc:	e8ca                	sd	s2,80(sp)
    80203cce:	e4ce                	sd	s3,72(sp)
    80203cd0:	1880                	addi	s0,sp,112
    80203cd2:	84aa                	mv	s1,a0
    80203cd4:	892e                	mv	s2,a1
    elock(f->ep);
    80203cd6:	6d08                	ld	a0,24(a0)
    80203cd8:	00003097          	auipc	ra,0x3
    80203cdc:	a28080e7          	jalr	-1496(ra) # 80206700 <elock>
    estat(f->ep, &st);
    80203ce0:	f9840993          	addi	s3,s0,-104
    80203ce4:	85ce                	mv	a1,s3
    80203ce6:	6c88                	ld	a0,24(s1)
    80203ce8:	00003097          	auipc	ra,0x3
    80203cec:	bd8080e7          	jalr	-1064(ra) # 802068c0 <estat>
    eunlock(f->ep);
    80203cf0:	6c88                	ld	a0,24(s1)
    80203cf2:	00003097          	auipc	ra,0x3
    80203cf6:	a44080e7          	jalr	-1468(ra) # 80206736 <eunlock>
    // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203cfa:	03800613          	li	a2,56
    80203cfe:	85ce                	mv	a1,s3
    80203d00:	854a                	mv	a0,s2
    80203d02:	ffffd097          	auipc	ra,0xffffd
    80203d06:	6b6080e7          	jalr	1718(ra) # 802013b8 <copyout2>
    80203d0a:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80203d0e:	70a6                	ld	ra,104(sp)
    80203d10:	7406                	ld	s0,96(sp)
    80203d12:	64e6                	ld	s1,88(sp)
    80203d14:	6946                	ld	s2,80(sp)
    80203d16:	69a6                	ld	s3,72(sp)
    80203d18:	6165                	addi	sp,sp,112
    80203d1a:	8082                	ret
  return -1;
    80203d1c:	557d                	li	a0,-1
}
    80203d1e:	8082                	ret

0000000080203d20 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80203d20:	7179                	addi	sp,sp,-48
    80203d22:	f406                	sd	ra,40(sp)
    80203d24:	f022                	sd	s0,32(sp)
    80203d26:	e84a                	sd	s2,16(sp)
    80203d28:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80203d2a:	00854783          	lbu	a5,8(a0)
    80203d2e:	cbc5                	beqz	a5,80203dde <fileread+0xbe>
    80203d30:	ec26                	sd	s1,24(sp)
    80203d32:	e44e                	sd	s3,8(sp)
    80203d34:	84aa                	mv	s1,a0
    80203d36:	892e                	mv	s2,a1
    80203d38:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80203d3a:	411c                	lw	a5,0(a0)
    80203d3c:	4709                	li	a4,2
    80203d3e:	04e78c63          	beq	a5,a4,80203d96 <fileread+0x76>
    80203d42:	470d                	li	a4,3
    80203d44:	02e78363          	beq	a5,a4,80203d6a <fileread+0x4a>
    80203d48:	4705                	li	a4,1
    80203d4a:	08e79263          	bne	a5,a4,80203dce <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80203d4e:	6908                	ld	a0,16(a0)
    80203d50:	00000097          	auipc	ra,0x0
    80203d54:	492080e7          	jalr	1170(ra) # 802041e2 <piperead>
    80203d58:	892a                	mv	s2,a0
        break;
    80203d5a:	64e2                	ld	s1,24(sp)
    80203d5c:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80203d5e:	854a                	mv	a0,s2
    80203d60:	70a2                	ld	ra,40(sp)
    80203d62:	7402                	ld	s0,32(sp)
    80203d64:	6942                	ld	s2,16(sp)
    80203d66:	6145                	addi	sp,sp,48
    80203d68:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80203d6a:	02451783          	lh	a5,36(a0)
    80203d6e:	03079693          	slli	a3,a5,0x30
    80203d72:	92c1                	srli	a3,a3,0x30
    80203d74:	4725                	li	a4,9
    80203d76:	06d76663          	bltu	a4,a3,80203de2 <fileread+0xc2>
    80203d7a:	0792                	slli	a5,a5,0x4
    80203d7c:	0001c717          	auipc	a4,0x1c
    80203d80:	63470713          	addi	a4,a4,1588 # 802203b0 <devsw>
    80203d84:	97ba                	add	a5,a5,a4
    80203d86:	639c                	ld	a5,0(a5)
    80203d88:	c3ad                	beqz	a5,80203dea <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80203d8a:	4505                	li	a0,1
    80203d8c:	9782                	jalr	a5
    80203d8e:	892a                	mv	s2,a0
        break;
    80203d90:	64e2                	ld	s1,24(sp)
    80203d92:	69a2                	ld	s3,8(sp)
    80203d94:	b7e9                	j	80203d5e <fileread+0x3e>
        elock(f->ep);
    80203d96:	6d08                	ld	a0,24(a0)
    80203d98:	00003097          	auipc	ra,0x3
    80203d9c:	968080e7          	jalr	-1688(ra) # 80206700 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80203da0:	874e                	mv	a4,s3
    80203da2:	5094                	lw	a3,32(s1)
    80203da4:	864a                	mv	a2,s2
    80203da6:	4585                	li	a1,1
    80203da8:	6c88                	ld	a0,24(s1)
    80203daa:	00002097          	auipc	ra,0x2
    80203dae:	01c080e7          	jalr	28(ra) # 80205dc6 <eread>
    80203db2:	892a                	mv	s2,a0
    80203db4:	00a05563          	blez	a0,80203dbe <fileread+0x9e>
            f->off += r;
    80203db8:	509c                	lw	a5,32(s1)
    80203dba:	9fa9                	addw	a5,a5,a0
    80203dbc:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80203dbe:	6c88                	ld	a0,24(s1)
    80203dc0:	00003097          	auipc	ra,0x3
    80203dc4:	976080e7          	jalr	-1674(ra) # 80206736 <eunlock>
        break;
    80203dc8:	64e2                	ld	s1,24(sp)
    80203dca:	69a2                	ld	s3,8(sp)
    80203dcc:	bf49                	j	80203d5e <fileread+0x3e>
      panic("fileread");
    80203dce:	00006517          	auipc	a0,0x6
    80203dd2:	d4a50513          	addi	a0,a0,-694 # 80209b18 <etext+0xb18>
    80203dd6:	ffffc097          	auipc	ra,0xffffc
    80203dda:	36e080e7          	jalr	878(ra) # 80200144 <panic>
    return -1;
    80203dde:	597d                	li	s2,-1
    80203de0:	bfbd                	j	80203d5e <fileread+0x3e>
          return -1;
    80203de2:	597d                	li	s2,-1
    80203de4:	64e2                	ld	s1,24(sp)
    80203de6:	69a2                	ld	s3,8(sp)
    80203de8:	bf9d                	j	80203d5e <fileread+0x3e>
    80203dea:	597d                	li	s2,-1
    80203dec:	64e2                	ld	s1,24(sp)
    80203dee:	69a2                	ld	s3,8(sp)
    80203df0:	b7bd                	j	80203d5e <fileread+0x3e>

0000000080203df2 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80203df2:	7179                	addi	sp,sp,-48
    80203df4:	f406                	sd	ra,40(sp)
    80203df6:	f022                	sd	s0,32(sp)
    80203df8:	e84a                	sd	s2,16(sp)
    80203dfa:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80203dfc:	00954783          	lbu	a5,9(a0)
    80203e00:	cfdd                	beqz	a5,80203ebe <filewrite+0xcc>
    80203e02:	ec26                	sd	s1,24(sp)
    80203e04:	e44e                	sd	s3,8(sp)
    80203e06:	84aa                	mv	s1,a0
    80203e08:	892e                	mv	s2,a1
    80203e0a:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80203e0c:	411c                	lw	a5,0(a0)
    80203e0e:	4705                	li	a4,1
    80203e10:	04e78a63          	beq	a5,a4,80203e64 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80203e14:	470d                	li	a4,3
    80203e16:	06e78063          	beq	a5,a4,80203e76 <filewrite+0x84>
    80203e1a:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80203e1c:	4709                	li	a4,2
    80203e1e:	08e79863          	bne	a5,a4,80203eae <filewrite+0xbc>
    elock(f->ep);
    80203e22:	6d08                	ld	a0,24(a0)
    80203e24:	00003097          	auipc	ra,0x3
    80203e28:	8dc080e7          	jalr	-1828(ra) # 80206700 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203e2c:	00098a1b          	sext.w	s4,s3
    80203e30:	8752                	mv	a4,s4
    80203e32:	5094                	lw	a3,32(s1)
    80203e34:	864a                	mv	a2,s2
    80203e36:	4585                	li	a1,1
    80203e38:	6c88                	ld	a0,24(s1)
    80203e3a:	00002097          	auipc	ra,0x2
    80203e3e:	09a080e7          	jalr	154(ra) # 80205ed4 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80203e42:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203e44:	05350f63          	beq	a0,s3,80203ea2 <filewrite+0xb0>
    }
    eunlock(f->ep);
    80203e48:	6c88                	ld	a0,24(s1)
    80203e4a:	00003097          	auipc	ra,0x3
    80203e4e:	8ec080e7          	jalr	-1812(ra) # 80206736 <eunlock>
    80203e52:	64e2                	ld	s1,24(sp)
    80203e54:	69a2                	ld	s3,8(sp)
    80203e56:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80203e58:	854a                	mv	a0,s2
    80203e5a:	70a2                	ld	ra,40(sp)
    80203e5c:	7402                	ld	s0,32(sp)
    80203e5e:	6942                	ld	s2,16(sp)
    80203e60:	6145                	addi	sp,sp,48
    80203e62:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80203e64:	6908                	ld	a0,16(a0)
    80203e66:	00000097          	auipc	ra,0x0
    80203e6a:	286080e7          	jalr	646(ra) # 802040ec <pipewrite>
    80203e6e:	892a                	mv	s2,a0
    80203e70:	64e2                	ld	s1,24(sp)
    80203e72:	69a2                	ld	s3,8(sp)
    80203e74:	b7d5                	j	80203e58 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80203e76:	02451783          	lh	a5,36(a0)
    80203e7a:	03079693          	slli	a3,a5,0x30
    80203e7e:	92c1                	srli	a3,a3,0x30
    80203e80:	4725                	li	a4,9
    80203e82:	04d76063          	bltu	a4,a3,80203ec2 <filewrite+0xd0>
    80203e86:	0792                	slli	a5,a5,0x4
    80203e88:	0001c717          	auipc	a4,0x1c
    80203e8c:	52870713          	addi	a4,a4,1320 # 802203b0 <devsw>
    80203e90:	97ba                	add	a5,a5,a4
    80203e92:	679c                	ld	a5,8(a5)
    80203e94:	cb9d                	beqz	a5,80203eca <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80203e96:	4505                	li	a0,1
    80203e98:	9782                	jalr	a5
    80203e9a:	892a                	mv	s2,a0
    80203e9c:	64e2                	ld	s1,24(sp)
    80203e9e:	69a2                	ld	s3,8(sp)
    80203ea0:	bf65                	j	80203e58 <filewrite+0x66>
      f->off += n;
    80203ea2:	509c                	lw	a5,32(s1)
    80203ea4:	014787bb          	addw	a5,a5,s4
    80203ea8:	d09c                	sw	a5,32(s1)
      ret = n;
    80203eaa:	894e                	mv	s2,s3
    80203eac:	bf71                	j	80203e48 <filewrite+0x56>
    panic("filewrite");
    80203eae:	00006517          	auipc	a0,0x6
    80203eb2:	c7a50513          	addi	a0,a0,-902 # 80209b28 <etext+0xb28>
    80203eb6:	ffffc097          	auipc	ra,0xffffc
    80203eba:	28e080e7          	jalr	654(ra) # 80200144 <panic>
    return -1;
    80203ebe:	597d                	li	s2,-1
    80203ec0:	bf61                	j	80203e58 <filewrite+0x66>
      return -1;
    80203ec2:	597d                	li	s2,-1
    80203ec4:	64e2                	ld	s1,24(sp)
    80203ec6:	69a2                	ld	s3,8(sp)
    80203ec8:	bf41                	j	80203e58 <filewrite+0x66>
    80203eca:	597d                	li	s2,-1
    80203ecc:	64e2                	ld	s1,24(sp)
    80203ece:	69a2                	ld	s3,8(sp)
    80203ed0:	b761                	j	80203e58 <filewrite+0x66>

0000000080203ed2 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203ed2:	00854783          	lbu	a5,8(a0)
    80203ed6:	cfcd                	beqz	a5,80203f90 <dirnext+0xbe>
{
    80203ed8:	7141                	addi	sp,sp,-496
    80203eda:	f786                	sd	ra,488(sp)
    80203edc:	f3a2                	sd	s0,480(sp)
    80203ede:	efa6                	sd	s1,472(sp)
    80203ee0:	ff56                	sd	s5,440(sp)
    80203ee2:	1b80                	addi	s0,sp,496
    80203ee4:	84aa                	mv	s1,a0
    80203ee6:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203ee8:	6d18                	ld	a4,24(a0)
    80203eea:	10074783          	lbu	a5,256(a4)
    80203eee:	8bc1                	andi	a5,a5,16
    return -1;
    80203ef0:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203ef2:	e799                	bnez	a5,80203f00 <dirnext+0x2e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80203ef4:	70be                	ld	ra,488(sp)
    80203ef6:	741e                	ld	s0,480(sp)
    80203ef8:	64fe                	ld	s1,472(sp)
    80203efa:	7afa                	ld	s5,440(sp)
    80203efc:	617d                	addi	sp,sp,496
    80203efe:	8082                	ret
    80203f00:	ebca                	sd	s2,464(sp)
    80203f02:	e7ce                	sd	s3,456(sp)
    80203f04:	e3d2                	sd	s4,448(sp)
  int count = 0;
    80203f06:	e0042e23          	sw	zero,-484(s0)
  elock(f->ep);
    80203f0a:	853a                	mv	a0,a4
    80203f0c:	00002097          	auipc	ra,0x2
    80203f10:	7f4080e7          	jalr	2036(ra) # 80206700 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203f14:	e1c40a13          	addi	s4,s0,-484
    80203f18:	e5840993          	addi	s3,s0,-424
    80203f1c:	a801                	j	80203f2c <dirnext+0x5a>
    f->off += count * 32;
    80203f1e:	e1c42783          	lw	a5,-484(s0)
    80203f22:	0057979b          	slliw	a5,a5,0x5
    80203f26:	5098                	lw	a4,32(s1)
    80203f28:	9fb9                	addw	a5,a5,a4
    80203f2a:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203f2c:	86d2                	mv	a3,s4
    80203f2e:	5090                	lw	a2,32(s1)
    80203f30:	85ce                	mv	a1,s3
    80203f32:	6c88                	ld	a0,24(s1)
    80203f34:	00003097          	auipc	ra,0x3
    80203f38:	9d4080e7          	jalr	-1580(ra) # 80206908 <enext>
    80203f3c:	892a                	mv	s2,a0
    80203f3e:	d165                	beqz	a0,80203f1e <dirnext+0x4c>
  eunlock(f->ep);
    80203f40:	6c88                	ld	a0,24(s1)
    80203f42:	00002097          	auipc	ra,0x2
    80203f46:	7f4080e7          	jalr	2036(ra) # 80206736 <eunlock>
  if (ret == -1)
    80203f4a:	57fd                	li	a5,-1
    return 0;
    80203f4c:	4501                	li	a0,0
  if (ret == -1)
    80203f4e:	04f90363          	beq	s2,a5,80203f94 <dirnext+0xc2>
  f->off += count * 32;
    80203f52:	e1c42783          	lw	a5,-484(s0)
    80203f56:	0057979b          	slliw	a5,a5,0x5
    80203f5a:	5098                	lw	a4,32(s1)
    80203f5c:	9fb9                	addw	a5,a5,a4
    80203f5e:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80203f60:	e2040493          	addi	s1,s0,-480
    80203f64:	85a6                	mv	a1,s1
    80203f66:	e5840513          	addi	a0,s0,-424
    80203f6a:	00003097          	auipc	ra,0x3
    80203f6e:	956080e7          	jalr	-1706(ra) # 802068c0 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203f72:	03800613          	li	a2,56
    80203f76:	85a6                	mv	a1,s1
    80203f78:	8556                	mv	a0,s5
    80203f7a:	ffffd097          	auipc	ra,0xffffd
    80203f7e:	43e080e7          	jalr	1086(ra) # 802013b8 <copyout2>
  return 1;
    80203f82:	957d                	srai	a0,a0,0x3f
    80203f84:	00156513          	ori	a0,a0,1
    80203f88:	695e                	ld	s2,464(sp)
    80203f8a:	69be                	ld	s3,456(sp)
    80203f8c:	6a1e                	ld	s4,448(sp)
    80203f8e:	b79d                	j	80203ef4 <dirnext+0x22>
    return -1;
    80203f90:	557d                	li	a0,-1
    80203f92:	8082                	ret
    80203f94:	695e                	ld	s2,464(sp)
    80203f96:	69be                	ld	s3,456(sp)
    80203f98:	6a1e                	ld	s4,448(sp)
    80203f9a:	bfa9                	j	80203ef4 <dirnext+0x22>

0000000080203f9c <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80203f9c:	7179                	addi	sp,sp,-48
    80203f9e:	f406                	sd	ra,40(sp)
    80203fa0:	f022                	sd	s0,32(sp)
    80203fa2:	ec26                	sd	s1,24(sp)
    80203fa4:	e052                	sd	s4,0(sp)
    80203fa6:	1800                	addi	s0,sp,48
    80203fa8:	84aa                	mv	s1,a0
    80203faa:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80203fac:	0005b023          	sd	zero,0(a1)
    80203fb0:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80203fb4:	00000097          	auipc	ra,0x0
    80203fb8:	b7c080e7          	jalr	-1156(ra) # 80203b30 <filealloc>
    80203fbc:	e088                	sd	a0,0(s1)
    80203fbe:	cd49                	beqz	a0,80204058 <pipealloc+0xbc>
    80203fc0:	00000097          	auipc	ra,0x0
    80203fc4:	b70080e7          	jalr	-1168(ra) # 80203b30 <filealloc>
    80203fc8:	00aa3023          	sd	a0,0(s4)
    80203fcc:	c141                	beqz	a0,8020404c <pipealloc+0xb0>
    80203fce:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80203fd0:	ffffc097          	auipc	ra,0xffffc
    80203fd4:	5b2080e7          	jalr	1458(ra) # 80200582 <kalloc>
    80203fd8:	892a                	mv	s2,a0
    80203fda:	c13d                	beqz	a0,80204040 <pipealloc+0xa4>
    80203fdc:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80203fde:	4985                	li	s3,1
    80203fe0:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80203fe4:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80203fe8:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80203fec:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80203ff0:	00006597          	auipc	a1,0x6
    80203ff4:	9d058593          	addi	a1,a1,-1584 # 802099c0 <etext+0x9c0>
    80203ff8:	ffffc097          	auipc	ra,0xffffc
    80203ffc:	6b2080e7          	jalr	1714(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80204000:	609c                	ld	a5,0(s1)
    80204002:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204006:	609c                	ld	a5,0(s1)
    80204008:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    8020400c:	609c                	ld	a5,0(s1)
    8020400e:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80204012:	609c                	ld	a5,0(s1)
    80204014:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204018:	000a3783          	ld	a5,0(s4)
    8020401c:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80204020:	000a3783          	ld	a5,0(s4)
    80204024:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204028:	000a3783          	ld	a5,0(s4)
    8020402c:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80204030:	000a3783          	ld	a5,0(s4)
    80204034:	0127b823          	sd	s2,16(a5)
  return 0;
    80204038:	4501                	li	a0,0
    8020403a:	6942                	ld	s2,16(sp)
    8020403c:	69a2                	ld	s3,8(sp)
    8020403e:	a03d                	j	8020406c <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80204040:	6088                	ld	a0,0(s1)
    80204042:	c119                	beqz	a0,80204048 <pipealloc+0xac>
    80204044:	6942                	ld	s2,16(sp)
    80204046:	a029                	j	80204050 <pipealloc+0xb4>
    80204048:	6942                	ld	s2,16(sp)
    8020404a:	a039                	j	80204058 <pipealloc+0xbc>
    8020404c:	6088                	ld	a0,0(s1)
    8020404e:	c50d                	beqz	a0,80204078 <pipealloc+0xdc>
    fileclose(*f0);
    80204050:	00000097          	auipc	ra,0x0
    80204054:	b9c080e7          	jalr	-1124(ra) # 80203bec <fileclose>
  if(*f1)
    80204058:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    8020405c:	557d                	li	a0,-1
  if(*f1)
    8020405e:	c799                	beqz	a5,8020406c <pipealloc+0xd0>
    fileclose(*f1);
    80204060:	853e                	mv	a0,a5
    80204062:	00000097          	auipc	ra,0x0
    80204066:	b8a080e7          	jalr	-1142(ra) # 80203bec <fileclose>
  return -1;
    8020406a:	557d                	li	a0,-1
}
    8020406c:	70a2                	ld	ra,40(sp)
    8020406e:	7402                	ld	s0,32(sp)
    80204070:	64e2                	ld	s1,24(sp)
    80204072:	6a02                	ld	s4,0(sp)
    80204074:	6145                	addi	sp,sp,48
    80204076:	8082                	ret
  return -1;
    80204078:	557d                	li	a0,-1
    8020407a:	bfcd                	j	8020406c <pipealloc+0xd0>

000000008020407c <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    8020407c:	1101                	addi	sp,sp,-32
    8020407e:	ec06                	sd	ra,24(sp)
    80204080:	e822                	sd	s0,16(sp)
    80204082:	e426                	sd	s1,8(sp)
    80204084:	e04a                	sd	s2,0(sp)
    80204086:	1000                	addi	s0,sp,32
    80204088:	84aa                	mv	s1,a0
    8020408a:	892e                	mv	s2,a1
  acquire(&pi->lock);
    8020408c:	ffffc097          	auipc	ra,0xffffc
    80204090:	662080e7          	jalr	1634(ra) # 802006ee <acquire>
  if(writable){
    80204094:	02090d63          	beqz	s2,802040ce <pipeclose+0x52>
    pi->writeopen = 0;
    80204098:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    8020409c:	21848513          	addi	a0,s1,536
    802040a0:	ffffe097          	auipc	ra,0xffffe
    802040a4:	40a080e7          	jalr	1034(ra) # 802024aa <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    802040a8:	2204b783          	ld	a5,544(s1)
    802040ac:	eb95                	bnez	a5,802040e0 <pipeclose+0x64>
    release(&pi->lock);
    802040ae:	8526                	mv	a0,s1
    802040b0:	ffffc097          	auipc	ra,0xffffc
    802040b4:	692080e7          	jalr	1682(ra) # 80200742 <release>
    kfree((char*)pi);
    802040b8:	8526                	mv	a0,s1
    802040ba:	ffffc097          	auipc	ra,0xffffc
    802040be:	3ae080e7          	jalr	942(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    802040c2:	60e2                	ld	ra,24(sp)
    802040c4:	6442                	ld	s0,16(sp)
    802040c6:	64a2                	ld	s1,8(sp)
    802040c8:	6902                	ld	s2,0(sp)
    802040ca:	6105                	addi	sp,sp,32
    802040cc:	8082                	ret
    pi->readopen = 0;
    802040ce:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    802040d2:	21c48513          	addi	a0,s1,540
    802040d6:	ffffe097          	auipc	ra,0xffffe
    802040da:	3d4080e7          	jalr	980(ra) # 802024aa <wakeup>
    802040de:	b7e9                	j	802040a8 <pipeclose+0x2c>
    release(&pi->lock);
    802040e0:	8526                	mv	a0,s1
    802040e2:	ffffc097          	auipc	ra,0xffffc
    802040e6:	660080e7          	jalr	1632(ra) # 80200742 <release>
}
    802040ea:	bfe1                	j	802040c2 <pipeclose+0x46>

00000000802040ec <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    802040ec:	711d                	addi	sp,sp,-96
    802040ee:	ec86                	sd	ra,88(sp)
    802040f0:	e8a2                	sd	s0,80(sp)
    802040f2:	e4a6                	sd	s1,72(sp)
    802040f4:	e0ca                	sd	s2,64(sp)
    802040f6:	fc4e                	sd	s3,56(sp)
    802040f8:	f852                	sd	s4,48(sp)
    802040fa:	f456                	sd	s5,40(sp)
    802040fc:	f05a                	sd	s6,32(sp)
    802040fe:	ec5e                	sd	s7,24(sp)
    80204100:	1080                	addi	s0,sp,96
    80204102:	84aa                	mv	s1,a0
    80204104:	8b2e                	mv	s6,a1
    80204106:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204108:	ffffe097          	auipc	ra,0xffffe
    8020410c:	986080e7          	jalr	-1658(ra) # 80201a8e <myproc>
    80204110:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80204112:	8526                	mv	a0,s1
    80204114:	ffffc097          	auipc	ra,0xffffc
    80204118:	5da080e7          	jalr	1498(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    8020411c:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    8020411e:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80204122:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80204126:	09505063          	blez	s5,802041a6 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    8020412a:	2184a783          	lw	a5,536(s1)
    8020412e:	21c4a703          	lw	a4,540(s1)
    80204132:	2007879b          	addiw	a5,a5,512
    80204136:	02f71b63          	bne	a4,a5,8020416c <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    8020413a:	2204a783          	lw	a5,544(s1)
    8020413e:	c3c1                	beqz	a5,802041be <pipewrite+0xd2>
    80204140:	03092783          	lw	a5,48(s2)
    80204144:	efad                	bnez	a5,802041be <pipewrite+0xd2>
      wakeup(&pi->nread);
    80204146:	8552                	mv	a0,s4
    80204148:	ffffe097          	auipc	ra,0xffffe
    8020414c:	362080e7          	jalr	866(ra) # 802024aa <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80204150:	85a6                	mv	a1,s1
    80204152:	854e                	mv	a0,s3
    80204154:	ffffe097          	auipc	ra,0xffffe
    80204158:	1da080e7          	jalr	474(ra) # 8020232e <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    8020415c:	2184a783          	lw	a5,536(s1)
    80204160:	21c4a703          	lw	a4,540(s1)
    80204164:	2007879b          	addiw	a5,a5,512
    80204168:	fcf709e3          	beq	a4,a5,8020413a <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    8020416c:	4605                	li	a2,1
    8020416e:	85da                	mv	a1,s6
    80204170:	faf40513          	addi	a0,s0,-81
    80204174:	ffffd097          	auipc	ra,0xffffd
    80204178:	324080e7          	jalr	804(ra) # 80201498 <copyin2>
    8020417c:	57fd                	li	a5,-1
    8020417e:	02f50463          	beq	a0,a5,802041a6 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80204182:	21c4a783          	lw	a5,540(s1)
    80204186:	0017871b          	addiw	a4,a5,1
    8020418a:	20e4ae23          	sw	a4,540(s1)
    8020418e:	1ff7f793          	andi	a5,a5,511
    80204192:	97a6                	add	a5,a5,s1
    80204194:	faf44703          	lbu	a4,-81(s0)
    80204198:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    8020419c:	2b85                	addiw	s7,s7,1
    8020419e:	0b05                	addi	s6,s6,1
    802041a0:	f97a95e3          	bne	s5,s7,8020412a <pipewrite+0x3e>
    802041a4:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    802041a6:	21848513          	addi	a0,s1,536
    802041aa:	ffffe097          	auipc	ra,0xffffe
    802041ae:	300080e7          	jalr	768(ra) # 802024aa <wakeup>
  release(&pi->lock);
    802041b2:	8526                	mv	a0,s1
    802041b4:	ffffc097          	auipc	ra,0xffffc
    802041b8:	58e080e7          	jalr	1422(ra) # 80200742 <release>
  return i;
    802041bc:	a039                	j	802041ca <pipewrite+0xde>
        release(&pi->lock);
    802041be:	8526                	mv	a0,s1
    802041c0:	ffffc097          	auipc	ra,0xffffc
    802041c4:	582080e7          	jalr	1410(ra) # 80200742 <release>
        return -1;
    802041c8:	5bfd                	li	s7,-1
}
    802041ca:	855e                	mv	a0,s7
    802041cc:	60e6                	ld	ra,88(sp)
    802041ce:	6446                	ld	s0,80(sp)
    802041d0:	64a6                	ld	s1,72(sp)
    802041d2:	6906                	ld	s2,64(sp)
    802041d4:	79e2                	ld	s3,56(sp)
    802041d6:	7a42                	ld	s4,48(sp)
    802041d8:	7aa2                	ld	s5,40(sp)
    802041da:	7b02                	ld	s6,32(sp)
    802041dc:	6be2                	ld	s7,24(sp)
    802041de:	6125                	addi	sp,sp,96
    802041e0:	8082                	ret

00000000802041e2 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    802041e2:	715d                	addi	sp,sp,-80
    802041e4:	e486                	sd	ra,72(sp)
    802041e6:	e0a2                	sd	s0,64(sp)
    802041e8:	fc26                	sd	s1,56(sp)
    802041ea:	f84a                	sd	s2,48(sp)
    802041ec:	f44e                	sd	s3,40(sp)
    802041ee:	f052                	sd	s4,32(sp)
    802041f0:	ec56                	sd	s5,24(sp)
    802041f2:	0880                	addi	s0,sp,80
    802041f4:	84aa                	mv	s1,a0
    802041f6:	892e                	mv	s2,a1
    802041f8:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    802041fa:	ffffe097          	auipc	ra,0xffffe
    802041fe:	894080e7          	jalr	-1900(ra) # 80201a8e <myproc>
    80204202:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204204:	8526                	mv	a0,s1
    80204206:	ffffc097          	auipc	ra,0xffffc
    8020420a:	4e8080e7          	jalr	1256(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020420e:	2184a703          	lw	a4,536(s1)
    80204212:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204216:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020421a:	02f71663          	bne	a4,a5,80204246 <piperead+0x64>
    8020421e:	2244a783          	lw	a5,548(s1)
    80204222:	cb9d                	beqz	a5,80204258 <piperead+0x76>
    if(pr->killed){
    80204224:	0309a783          	lw	a5,48(s3)
    80204228:	e38d                	bnez	a5,8020424a <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8020422a:	85a6                	mv	a1,s1
    8020422c:	8556                	mv	a0,s5
    8020422e:	ffffe097          	auipc	ra,0xffffe
    80204232:	100080e7          	jalr	256(ra) # 8020232e <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204236:	2184a703          	lw	a4,536(s1)
    8020423a:	21c4a783          	lw	a5,540(s1)
    8020423e:	fef700e3          	beq	a4,a5,8020421e <piperead+0x3c>
    80204242:	e85a                	sd	s6,16(sp)
    80204244:	a819                	j	8020425a <piperead+0x78>
    80204246:	e85a                	sd	s6,16(sp)
    80204248:	a809                	j	8020425a <piperead+0x78>
      release(&pi->lock);
    8020424a:	8526                	mv	a0,s1
    8020424c:	ffffc097          	auipc	ra,0xffffc
    80204250:	4f6080e7          	jalr	1270(ra) # 80200742 <release>
      return -1;
    80204254:	59fd                	li	s3,-1
    80204256:	a09d                	j	802042bc <piperead+0xda>
    80204258:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8020425a:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    8020425c:	fbf40b13          	addi	s6,s0,-65
    80204260:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204262:	05405163          	blez	s4,802042a4 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80204266:	2184a783          	lw	a5,536(s1)
    8020426a:	21c4a703          	lw	a4,540(s1)
    8020426e:	02f70b63          	beq	a4,a5,802042a4 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80204272:	0017871b          	addiw	a4,a5,1
    80204276:	20e4ac23          	sw	a4,536(s1)
    8020427a:	1ff7f793          	andi	a5,a5,511
    8020427e:	97a6                	add	a5,a5,s1
    80204280:	0187c783          	lbu	a5,24(a5)
    80204284:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204288:	4605                	li	a2,1
    8020428a:	85da                	mv	a1,s6
    8020428c:	854a                	mv	a0,s2
    8020428e:	ffffd097          	auipc	ra,0xffffd
    80204292:	12a080e7          	jalr	298(ra) # 802013b8 <copyout2>
    80204296:	01550763          	beq	a0,s5,802042a4 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8020429a:	2985                	addiw	s3,s3,1
    8020429c:	0905                	addi	s2,s2,1
    8020429e:	fd3a14e3          	bne	s4,s3,80204266 <piperead+0x84>
    802042a2:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    802042a4:	21c48513          	addi	a0,s1,540
    802042a8:	ffffe097          	auipc	ra,0xffffe
    802042ac:	202080e7          	jalr	514(ra) # 802024aa <wakeup>
  release(&pi->lock);
    802042b0:	8526                	mv	a0,s1
    802042b2:	ffffc097          	auipc	ra,0xffffc
    802042b6:	490080e7          	jalr	1168(ra) # 80200742 <release>
    802042ba:	6b42                	ld	s6,16(sp)
  return i;
}
    802042bc:	854e                	mv	a0,s3
    802042be:	60a6                	ld	ra,72(sp)
    802042c0:	6406                	ld	s0,64(sp)
    802042c2:	74e2                	ld	s1,56(sp)
    802042c4:	7942                	ld	s2,48(sp)
    802042c6:	79a2                	ld	s3,40(sp)
    802042c8:	7a02                	ld	s4,32(sp)
    802042ca:	6ae2                	ld	s5,24(sp)
    802042cc:	6161                	addi	sp,sp,80
    802042ce:	8082                	ret

00000000802042d0 <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    802042d0:	de010113          	addi	sp,sp,-544
    802042d4:	20113c23          	sd	ra,536(sp)
    802042d8:	20813823          	sd	s0,528(sp)
    802042dc:	20913423          	sd	s1,520(sp)
    802042e0:	21213023          	sd	s2,512(sp)
    802042e4:	1400                	addi	s0,sp,544
    802042e6:	892a                	mv	s2,a0
    802042e8:	dea43423          	sd	a0,-536(s0)
    802042ec:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    802042f0:	ffffd097          	auipc	ra,0xffffd
    802042f4:	79e080e7          	jalr	1950(ra) # 80201a8e <myproc>
    802042f8:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    802042fa:	ffffc097          	auipc	ra,0xffffc
    802042fe:	288080e7          	jalr	648(ra) # 80200582 <kalloc>
    80204302:	3c050e63          	beqz	a0,802046de <exec+0x40e>
    80204306:	ffce                	sd	s3,504(sp)
    80204308:	f3da                	sd	s6,480(sp)
    8020430a:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    8020430c:	6605                	lui	a2,0x1
    8020430e:	6cac                	ld	a1,88(s1)
    80204310:	ffffc097          	auipc	ra,0xffffc
    80204314:	4d6080e7          	jalr	1238(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204318:	000b3023          	sd	zero,0(s6)
    8020431c:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204320:	854a                	mv	a0,s2
    80204322:	00003097          	auipc	ra,0x3
    80204326:	c1e080e7          	jalr	-994(ra) # 80206f40 <ename>
    8020432a:	89aa                	mv	s3,a0
    8020432c:	3c050063          	beqz	a0,802046ec <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204330:	00002097          	auipc	ra,0x2
    80204334:	3d0080e7          	jalr	976(ra) # 80206700 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204338:	04000713          	li	a4,64
    8020433c:	4681                	li	a3,0
    8020433e:	e4840613          	addi	a2,s0,-440
    80204342:	4581                	li	a1,0
    80204344:	854e                	mv	a0,s3
    80204346:	00002097          	auipc	ra,0x2
    8020434a:	a80080e7          	jalr	-1408(ra) # 80205dc6 <eread>
    8020434e:	04000793          	li	a5,64
    80204352:	00f51a63          	bne	a0,a5,80204366 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204356:	e4842703          	lw	a4,-440(s0)
    8020435a:	464c47b7          	lui	a5,0x464c4
    8020435e:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204362:	00f70963          	beq	a4,a5,80204374 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204366:	4581                	li	a1,0
    80204368:	855a                	mv	a0,s6
    8020436a:	ffffd097          	auipc	ra,0xffffd
    8020436e:	35a080e7          	jalr	858(ra) # 802016c4 <kvmfree>
  if(ep){
    80204372:	a60d                	j	80204694 <exec+0x3c4>
    80204374:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204376:	8526                	mv	a0,s1
    80204378:	ffffd097          	auipc	ra,0xffffd
    8020437c:	7fa080e7          	jalr	2042(ra) # 80201b72 <proc_pagetable>
    80204380:	8baa                	mv	s7,a0
    80204382:	36050363          	beqz	a0,802046e8 <exec+0x418>
    80204386:	fbd2                	sd	s4,496(sp)
    80204388:	f7d6                	sd	s5,488(sp)
    8020438a:	ebe2                	sd	s8,464(sp)
    8020438c:	e7e6                	sd	s9,456(sp)
    8020438e:	e3ea                	sd	s10,448(sp)
    80204390:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204392:	e6842783          	lw	a5,-408(s0)
    80204396:	e8045703          	lhu	a4,-384(s0)
    8020439a:	10070663          	beqz	a4,802044a6 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    8020439e:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802043a0:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802043a2:	e1040713          	addi	a4,s0,-496
    802043a6:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    802043aa:	6d05                	lui	s10,0x1
    802043ac:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    802043b0:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    802043b4:	6a85                	lui	s5,0x1
    802043b6:	a885                	j	80204426 <exec+0x156>
      panic("loadseg: address should exist");
    802043b8:	00005517          	auipc	a0,0x5
    802043bc:	78050513          	addi	a0,a0,1920 # 80209b38 <etext+0xb38>
    802043c0:	ffffc097          	auipc	ra,0xffffc
    802043c4:	d84080e7          	jalr	-636(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    802043c8:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    802043ca:	8726                	mv	a4,s1
    802043cc:	012c86bb          	addw	a3,s9,s2
    802043d0:	4581                	li	a1,0
    802043d2:	854e                	mv	a0,s3
    802043d4:	00002097          	auipc	ra,0x2
    802043d8:	9f2080e7          	jalr	-1550(ra) # 80205dc6 <eread>
    802043dc:	2501                	sext.w	a0,a0
    802043de:	28a49463          	bne	s1,a0,80204666 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    802043e2:	012a893b          	addw	s2,s5,s2
    802043e6:	03497563          	bgeu	s2,s4,80204410 <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    802043ea:	02091593          	slli	a1,s2,0x20
    802043ee:	9181                	srli	a1,a1,0x20
    802043f0:	95e2                	add	a1,a1,s8
    802043f2:	855e                	mv	a0,s7
    802043f4:	ffffc097          	auipc	ra,0xffffc
    802043f8:	7da080e7          	jalr	2010(ra) # 80200bce <walkaddr>
    802043fc:	862a                	mv	a2,a0
    if(pa == NULL)
    802043fe:	dd4d                	beqz	a0,802043b8 <exec+0xe8>
    if(sz - i < PGSIZE)
    80204400:	412a04bb          	subw	s1,s4,s2
    80204404:	0004879b          	sext.w	a5,s1
    80204408:	fcfd70e3          	bgeu	s10,a5,802043c8 <exec+0xf8>
    8020440c:	84d6                	mv	s1,s5
    8020440e:	bf6d                	j	802043c8 <exec+0xf8>
    sz = sz1;
    80204410:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204414:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204416:	e0843783          	ld	a5,-504(s0)
    8020441a:	0387879b          	addiw	a5,a5,56
    8020441e:	e8045703          	lhu	a4,-384(s0)
    80204422:	08edd363          	bge	s11,a4,802044a8 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204426:	2781                	sext.w	a5,a5
    80204428:	e0f43423          	sd	a5,-504(s0)
    8020442c:	03800713          	li	a4,56
    80204430:	86be                	mv	a3,a5
    80204432:	df043603          	ld	a2,-528(s0)
    80204436:	4581                	li	a1,0
    80204438:	854e                	mv	a0,s3
    8020443a:	00002097          	auipc	ra,0x2
    8020443e:	98c080e7          	jalr	-1652(ra) # 80205dc6 <eread>
    80204442:	03800793          	li	a5,56
    80204446:	20f51e63          	bne	a0,a5,80204662 <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    8020444a:	e1042783          	lw	a5,-496(s0)
    8020444e:	4705                	li	a4,1
    80204450:	fce792e3          	bne	a5,a4,80204414 <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204454:	e3843683          	ld	a3,-456(s0)
    80204458:	e3043783          	ld	a5,-464(s0)
    8020445c:	26f6e463          	bltu	a3,a5,802046c4 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204460:	e2043783          	ld	a5,-480(s0)
    80204464:	96be                	add	a3,a3,a5
    80204466:	26f6e263          	bltu	a3,a5,802046ca <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    8020446a:	8626                	mv	a2,s1
    8020446c:	85da                	mv	a1,s6
    8020446e:	855e                	mv	a0,s7
    80204470:	ffffd097          	auipc	ra,0xffffd
    80204474:	bce080e7          	jalr	-1074(ra) # 8020103e <uvmalloc>
    80204478:	e0a43023          	sd	a0,-512(s0)
    8020447c:	24050a63          	beqz	a0,802046d0 <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    80204480:	e2043c03          	ld	s8,-480(s0)
    80204484:	de043783          	ld	a5,-544(s0)
    80204488:	00fc77b3          	and	a5,s8,a5
    8020448c:	1c079d63          	bnez	a5,80204666 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204490:	e1842c83          	lw	s9,-488(s0)
    80204494:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204498:	000a0463          	beqz	s4,802044a0 <exec+0x1d0>
    8020449c:	4901                	li	s2,0
    8020449e:	b7b1                	j	802043ea <exec+0x11a>
    sz = sz1;
    802044a0:	e0043483          	ld	s1,-512(s0)
    802044a4:	bf85                	j	80204414 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802044a6:	4481                	li	s1,0
  eunlock(ep);
    802044a8:	854e                	mv	a0,s3
    802044aa:	00002097          	auipc	ra,0x2
    802044ae:	28c080e7          	jalr	652(ra) # 80206736 <eunlock>
  eput(ep);
    802044b2:	854e                	mv	a0,s3
    802044b4:	00002097          	auipc	ra,0x2
    802044b8:	2d0080e7          	jalr	720(ra) # 80206784 <eput>
  p = myproc();
    802044bc:	ffffd097          	auipc	ra,0xffffd
    802044c0:	5d2080e7          	jalr	1490(ra) # 80201a8e <myproc>
    802044c4:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    802044c6:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    802044ca:	6985                	lui	s3,0x1
    802044cc:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    802044ce:	99a6                	add	s3,s3,s1
    802044d0:	77fd                	lui	a5,0xfffff
    802044d2:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    802044d6:	6689                	lui	a3,0x2
    802044d8:	96ce                	add	a3,a3,s3
    802044da:	864e                	mv	a2,s3
    802044dc:	85da                	mv	a1,s6
    802044de:	855e                	mv	a0,s7
    802044e0:	ffffd097          	auipc	ra,0xffffd
    802044e4:	b5e080e7          	jalr	-1186(ra) # 8020103e <uvmalloc>
    802044e8:	892a                	mv	s2,a0
    802044ea:	e0a43023          	sd	a0,-512(s0)
    802044ee:	e509                	bnez	a0,802044f8 <exec+0x228>
  if(pagetable)
    802044f0:	e1343023          	sd	s3,-512(s0)
    802044f4:	4981                	li	s3,0
    802044f6:	aa85                	j	80204666 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    802044f8:	75f9                	lui	a1,0xffffe
    802044fa:	95aa                	add	a1,a1,a0
    802044fc:	855e                	mv	a0,s7
    802044fe:	ffffd097          	auipc	ra,0xffffd
    80204502:	dfc080e7          	jalr	-516(ra) # 802012fa <uvmclear>
  stackbase = sp - PGSIZE;
    80204506:	7c7d                	lui	s8,0xfffff
    80204508:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    8020450a:	df843783          	ld	a5,-520(s0)
    8020450e:	6388                	ld	a0,0(a5)
    80204510:	c52d                	beqz	a0,8020457a <exec+0x2aa>
    80204512:	e8840993          	addi	s3,s0,-376
    80204516:	f8840c93          	addi	s9,s0,-120
    8020451a:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    8020451c:	ffffc097          	auipc	ra,0xffffc
    80204520:	3ea080e7          	jalr	1002(ra) # 80200906 <strlen>
    80204524:	0015079b          	addiw	a5,a0,1
    80204528:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    8020452c:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204530:	1b896363          	bltu	s2,s8,802046d6 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204534:	df843d83          	ld	s11,-520(s0)
    80204538:	000dba03          	ld	s4,0(s11)
    8020453c:	8552                	mv	a0,s4
    8020453e:	ffffc097          	auipc	ra,0xffffc
    80204542:	3c8080e7          	jalr	968(ra) # 80200906 <strlen>
    80204546:	0015069b          	addiw	a3,a0,1
    8020454a:	8652                	mv	a2,s4
    8020454c:	85ca                	mv	a1,s2
    8020454e:	855e                	mv	a0,s7
    80204550:	ffffd097          	auipc	ra,0xffffd
    80204554:	ddc080e7          	jalr	-548(ra) # 8020132c <copyout>
    80204558:	18054163          	bltz	a0,802046da <exec+0x40a>
    ustack[argc] = sp;
    8020455c:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204560:	0485                	addi	s1,s1,1
    80204562:	008d8793          	addi	a5,s11,8
    80204566:	def43c23          	sd	a5,-520(s0)
    8020456a:	008db503          	ld	a0,8(s11)
    8020456e:	c909                	beqz	a0,80204580 <exec+0x2b0>
    if(argc >= MAXARG)
    80204570:	09a1                	addi	s3,s3,8
    80204572:	fb9995e3          	bne	s3,s9,8020451c <exec+0x24c>
  ep = 0;
    80204576:	4981                	li	s3,0
    80204578:	a0fd                	j	80204666 <exec+0x396>
  sp = sz;
    8020457a:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    8020457e:	4481                	li	s1,0
  ustack[argc] = 0;
    80204580:	00349793          	slli	a5,s1,0x3
    80204584:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdd5f90>
    80204588:	97a2                	add	a5,a5,s0
    8020458a:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    8020458e:	00148693          	addi	a3,s1,1
    80204592:	068e                	slli	a3,a3,0x3
    80204594:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204598:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    8020459c:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    802045a0:	f58968e3          	bltu	s2,s8,802044f0 <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    802045a4:	e8840613          	addi	a2,s0,-376
    802045a8:	85ca                	mv	a1,s2
    802045aa:	855e                	mv	a0,s7
    802045ac:	ffffd097          	auipc	ra,0xffffd
    802045b0:	d80080e7          	jalr	-640(ra) # 8020132c <copyout>
    802045b4:	12054763          	bltz	a0,802046e2 <exec+0x412>
  p->trapframe->a1 = sp;
    802045b8:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    802045bc:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    802045c0:	de843783          	ld	a5,-536(s0)
    802045c4:	0007c703          	lbu	a4,0(a5)
    802045c8:	cf11                	beqz	a4,802045e4 <exec+0x314>
    802045ca:	0785                	addi	a5,a5,1
    if(*s == '/')
    802045cc:	02f00693          	li	a3,47
    802045d0:	a039                	j	802045de <exec+0x30e>
      last = s+1;
    802045d2:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    802045d6:	0785                	addi	a5,a5,1
    802045d8:	fff7c703          	lbu	a4,-1(a5)
    802045dc:	c701                	beqz	a4,802045e4 <exec+0x314>
    if(*s == '/')
    802045de:	fed71ce3          	bne	a4,a3,802045d6 <exec+0x306>
    802045e2:	bfc5                	j	802045d2 <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    802045e4:	4641                	li	a2,16
    802045e6:	de843583          	ld	a1,-536(s0)
    802045ea:	160a8513          	addi	a0,s5,352
    802045ee:	ffffc097          	auipc	ra,0xffffc
    802045f2:	2e6080e7          	jalr	742(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    802045f6:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    802045fa:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    802045fe:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80204602:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204606:	e0043783          	ld	a5,-512(s0)
    8020460a:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    8020460e:	060ab783          	ld	a5,96(s5)
    80204612:	e6043703          	ld	a4,-416(s0)
    80204616:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204618:	060ab783          	ld	a5,96(s5)
    8020461c:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204620:	85ea                	mv	a1,s10
    80204622:	ffffd097          	auipc	ra,0xffffd
    80204626:	5ec080e7          	jalr	1516(ra) # 80201c0e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    8020462a:	058ab783          	ld	a5,88(s5)
    8020462e:	83b1                	srli	a5,a5,0xc
    80204630:	577d                	li	a4,-1
    80204632:	177e                	slli	a4,a4,0x3f
    80204634:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204636:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    8020463a:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    8020463e:	4581                	li	a1,0
    80204640:	854e                	mv	a0,s3
    80204642:	ffffd097          	auipc	ra,0xffffd
    80204646:	082080e7          	jalr	130(ra) # 802016c4 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    8020464a:	0004851b          	sext.w	a0,s1
    8020464e:	79fe                	ld	s3,504(sp)
    80204650:	7a5e                	ld	s4,496(sp)
    80204652:	7abe                	ld	s5,488(sp)
    80204654:	7b1e                	ld	s6,480(sp)
    80204656:	6bfe                	ld	s7,472(sp)
    80204658:	6c5e                	ld	s8,464(sp)
    8020465a:	6cbe                	ld	s9,456(sp)
    8020465c:	6d1e                	ld	s10,448(sp)
    8020465e:	7dfa                	ld	s11,440(sp)
    80204660:	a0b9                	j	802046ae <exec+0x3de>
    80204662:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    80204666:	e0043583          	ld	a1,-512(s0)
    8020466a:	855e                	mv	a0,s7
    8020466c:	ffffd097          	auipc	ra,0xffffd
    80204670:	5a2080e7          	jalr	1442(ra) # 80201c0e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204674:	4581                	li	a1,0
    80204676:	855a                	mv	a0,s6
    80204678:	ffffd097          	auipc	ra,0xffffd
    8020467c:	04c080e7          	jalr	76(ra) # 802016c4 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204680:	557d                	li	a0,-1
  if(ep){
    80204682:	06098f63          	beqz	s3,80204700 <exec+0x430>
    80204686:	7a5e                	ld	s4,496(sp)
    80204688:	7abe                	ld	s5,488(sp)
    8020468a:	6bfe                	ld	s7,472(sp)
    8020468c:	6c5e                	ld	s8,464(sp)
    8020468e:	6cbe                	ld	s9,456(sp)
    80204690:	6d1e                	ld	s10,448(sp)
    80204692:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80204694:	854e                	mv	a0,s3
    80204696:	00002097          	auipc	ra,0x2
    8020469a:	0a0080e7          	jalr	160(ra) # 80206736 <eunlock>
    eput(ep);
    8020469e:	854e                	mv	a0,s3
    802046a0:	00002097          	auipc	ra,0x2
    802046a4:	0e4080e7          	jalr	228(ra) # 80206784 <eput>
  return -1;
    802046a8:	557d                	li	a0,-1
    802046aa:	79fe                	ld	s3,504(sp)
    802046ac:	7b1e                	ld	s6,480(sp)
}
    802046ae:	21813083          	ld	ra,536(sp)
    802046b2:	21013403          	ld	s0,528(sp)
    802046b6:	20813483          	ld	s1,520(sp)
    802046ba:	20013903          	ld	s2,512(sp)
    802046be:	22010113          	addi	sp,sp,544
    802046c2:	8082                	ret
    802046c4:	e0943023          	sd	s1,-512(s0)
    802046c8:	bf79                	j	80204666 <exec+0x396>
    802046ca:	e0943023          	sd	s1,-512(s0)
    802046ce:	bf61                	j	80204666 <exec+0x396>
    802046d0:	e0943023          	sd	s1,-512(s0)
    802046d4:	bf49                	j	80204666 <exec+0x396>
  ep = 0;
    802046d6:	4981                	li	s3,0
    802046d8:	b779                	j	80204666 <exec+0x396>
    802046da:	4981                	li	s3,0
  if(pagetable)
    802046dc:	b769                	j	80204666 <exec+0x396>
    return -1;
    802046de:	557d                	li	a0,-1
    802046e0:	b7f9                	j	802046ae <exec+0x3de>
  sz = sz1;
    802046e2:	e0043983          	ld	s3,-512(s0)
    802046e6:	b529                	j	802044f0 <exec+0x220>
    802046e8:	6bfe                	ld	s7,472(sp)
    802046ea:	b9b5                	j	80204366 <exec+0x96>
    kvmfree(kpagetable, 0);
    802046ec:	4581                	li	a1,0
    802046ee:	855a                	mv	a0,s6
    802046f0:	ffffd097          	auipc	ra,0xffffd
    802046f4:	fd4080e7          	jalr	-44(ra) # 802016c4 <kvmfree>
  return -1;
    802046f8:	557d                	li	a0,-1
    802046fa:	79fe                	ld	s3,504(sp)
    802046fc:	7b1e                	ld	s6,480(sp)
    802046fe:	bf45                	j	802046ae <exec+0x3de>
    80204700:	79fe                	ld	s3,504(sp)
    80204702:	7a5e                	ld	s4,496(sp)
    80204704:	7abe                	ld	s5,488(sp)
    80204706:	7b1e                	ld	s6,480(sp)
    80204708:	6bfe                	ld	s7,472(sp)
    8020470a:	6c5e                	ld	s8,464(sp)
    8020470c:	6cbe                	ld	s9,456(sp)
    8020470e:	6d1e                	ld	s10,448(sp)
    80204710:	7dfa                	ld	s11,440(sp)
    80204712:	bf71                	j	802046ae <exec+0x3de>

0000000080204714 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204714:	7179                	addi	sp,sp,-48
    80204716:	f406                	sd	ra,40(sp)
    80204718:	f022                	sd	s0,32(sp)
    8020471a:	ec26                	sd	s1,24(sp)
    8020471c:	e84a                	sd	s2,16(sp)
    8020471e:	1800                	addi	s0,sp,48
    80204720:	892e                	mv	s2,a1
    80204722:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204724:	fdc40593          	addi	a1,s0,-36
    80204728:	fffff097          	auipc	ra,0xfffff
    8020472c:	848080e7          	jalr	-1976(ra) # 80202f70 <argint>
    80204730:	04054063          	bltz	a0,80204770 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204734:	fdc42703          	lw	a4,-36(s0)
    80204738:	47bd                	li	a5,15
    8020473a:	02e7ed63          	bltu	a5,a4,80204774 <argfd+0x60>
    8020473e:	ffffd097          	auipc	ra,0xffffd
    80204742:	350080e7          	jalr	848(ra) # 80201a8e <myproc>
    80204746:	fdc42703          	lw	a4,-36(s0)
    8020474a:	01a70793          	addi	a5,a4,26
    8020474e:	078e                	slli	a5,a5,0x3
    80204750:	953e                	add	a0,a0,a5
    80204752:	651c                	ld	a5,8(a0)
    80204754:	c395                	beqz	a5,80204778 <argfd+0x64>
    return -1;
  if(pfd)
    80204756:	00090463          	beqz	s2,8020475e <argfd+0x4a>
    *pfd = fd;
    8020475a:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    8020475e:	4501                	li	a0,0
  if(pf)
    80204760:	c091                	beqz	s1,80204764 <argfd+0x50>
    *pf = f;
    80204762:	e09c                	sd	a5,0(s1)
}
    80204764:	70a2                	ld	ra,40(sp)
    80204766:	7402                	ld	s0,32(sp)
    80204768:	64e2                	ld	s1,24(sp)
    8020476a:	6942                	ld	s2,16(sp)
    8020476c:	6145                	addi	sp,sp,48
    8020476e:	8082                	ret
    return -1;
    80204770:	557d                	li	a0,-1
    80204772:	bfcd                	j	80204764 <argfd+0x50>
    return -1;
    80204774:	557d                	li	a0,-1
    80204776:	b7fd                	j	80204764 <argfd+0x50>
    80204778:	557d                	li	a0,-1
    8020477a:	b7ed                	j	80204764 <argfd+0x50>

000000008020477c <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    8020477c:	1101                	addi	sp,sp,-32
    8020477e:	ec06                	sd	ra,24(sp)
    80204780:	e822                	sd	s0,16(sp)
    80204782:	e426                	sd	s1,8(sp)
    80204784:	1000                	addi	s0,sp,32
    80204786:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204788:	ffffd097          	auipc	ra,0xffffd
    8020478c:	306080e7          	jalr	774(ra) # 80201a8e <myproc>
    80204790:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204792:	0d850793          	addi	a5,a0,216
    80204796:	4501                	li	a0,0
    80204798:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    8020479a:	6398                	ld	a4,0(a5)
    8020479c:	cb19                	beqz	a4,802047b2 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    8020479e:	2505                	addiw	a0,a0,1
    802047a0:	07a1                	addi	a5,a5,8
    802047a2:	fed51ce3          	bne	a0,a3,8020479a <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    802047a6:	557d                	li	a0,-1
}
    802047a8:	60e2                	ld	ra,24(sp)
    802047aa:	6442                	ld	s0,16(sp)
    802047ac:	64a2                	ld	s1,8(sp)
    802047ae:	6105                	addi	sp,sp,32
    802047b0:	8082                	ret
      p->ofile[fd] = f;
    802047b2:	01a50793          	addi	a5,a0,26
    802047b6:	078e                	slli	a5,a5,0x3
    802047b8:	963e                	add	a2,a2,a5
    802047ba:	e604                	sd	s1,8(a2)
      return fd;
    802047bc:	b7f5                	j	802047a8 <fdalloc+0x2c>

00000000802047be <create>:
  return filestat(f, st);
}

static struct dirent*
create(char *path, short type, int mode)
{
    802047be:	7169                	addi	sp,sp,-304
    802047c0:	f606                	sd	ra,296(sp)
    802047c2:	f222                	sd	s0,288(sp)
    802047c4:	ee26                	sd	s1,280(sp)
    802047c6:	ea4a                	sd	s2,272(sp)
    802047c8:	e64e                	sd	s3,264(sp)
    802047ca:	1a00                	addi	s0,sp,304
    802047cc:	89ae                	mv	s3,a1
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    802047ce:	ed040593          	addi	a1,s0,-304
    802047d2:	00002097          	auipc	ra,0x2
    802047d6:	78c080e7          	jalr	1932(ra) # 80206f5e <enameparent>
    802047da:	84aa                	mv	s1,a0
    802047dc:	c545                	beqz	a0,80204884 <create+0xc6>
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
    802047de:	00002097          	auipc	ra,0x2
    802047e2:	f22080e7          	jalr	-222(ra) # 80206700 <elock>
  if (type == T_DIR) {
    802047e6:	fff98613          	addi	a2,s3,-1
    802047ea:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    802047ee:	0612                	slli	a2,a2,0x4
    802047f0:	ed040593          	addi	a1,s0,-304
    802047f4:	8526                	mv	a0,s1
    802047f6:	00002097          	auipc	ra,0x2
    802047fa:	456080e7          	jalr	1110(ra) # 80206c4c <ealloc>
    802047fe:	892a                	mv	s2,a0
    80204800:	c131                	beqz	a0,80204844 <create+0x86>
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80204802:	4785                	li	a5,1
    80204804:	04f98b63          	beq	s3,a5,8020485a <create+0x9c>
    80204808:	4789                	li	a5,2
    8020480a:	00f99663          	bne	s3,a5,80204816 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    8020480e:	10054783          	lbu	a5,256(a0)
    80204812:	8bc1                	andi	a5,a5,16
    80204814:	e7b9                	bnez	a5,80204862 <create+0xa4>
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
    80204816:	8526                	mv	a0,s1
    80204818:	00002097          	auipc	ra,0x2
    8020481c:	f1e080e7          	jalr	-226(ra) # 80206736 <eunlock>
  eput(dp);
    80204820:	8526                	mv	a0,s1
    80204822:	00002097          	auipc	ra,0x2
    80204826:	f62080e7          	jalr	-158(ra) # 80206784 <eput>

  elock(ep);
    8020482a:	854a                	mv	a0,s2
    8020482c:	00002097          	auipc	ra,0x2
    80204830:	ed4080e7          	jalr	-300(ra) # 80206700 <elock>
  return ep;
}
    80204834:	854a                	mv	a0,s2
    80204836:	70b2                	ld	ra,296(sp)
    80204838:	7412                	ld	s0,288(sp)
    8020483a:	64f2                	ld	s1,280(sp)
    8020483c:	6952                	ld	s2,272(sp)
    8020483e:	69b2                	ld	s3,264(sp)
    80204840:	6155                	addi	sp,sp,304
    80204842:	8082                	ret
    eunlock(dp);
    80204844:	8526                	mv	a0,s1
    80204846:	00002097          	auipc	ra,0x2
    8020484a:	ef0080e7          	jalr	-272(ra) # 80206736 <eunlock>
    eput(dp);
    8020484e:	8526                	mv	a0,s1
    80204850:	00002097          	auipc	ra,0x2
    80204854:	f34080e7          	jalr	-204(ra) # 80206784 <eput>
    return NULL;
    80204858:	bff1                	j	80204834 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020485a:	10054783          	lbu	a5,256(a0)
    8020485e:	8bc1                	andi	a5,a5,16
    80204860:	fbdd                	bnez	a5,80204816 <create+0x58>
    eunlock(dp);
    80204862:	8526                	mv	a0,s1
    80204864:	00002097          	auipc	ra,0x2
    80204868:	ed2080e7          	jalr	-302(ra) # 80206736 <eunlock>
    eput(ep);
    8020486c:	854a                	mv	a0,s2
    8020486e:	00002097          	auipc	ra,0x2
    80204872:	f16080e7          	jalr	-234(ra) # 80206784 <eput>
    eput(dp);
    80204876:	8526                	mv	a0,s1
    80204878:	00002097          	auipc	ra,0x2
    8020487c:	f0c080e7          	jalr	-244(ra) # 80206784 <eput>
    return NULL;
    80204880:	4901                	li	s2,0
    80204882:	bf4d                	j	80204834 <create+0x76>
    return NULL;
    80204884:	892a                	mv	s2,a0
    80204886:	b77d                	j	80204834 <create+0x76>

0000000080204888 <sys_dup>:
{
    80204888:	7179                	addi	sp,sp,-48
    8020488a:	f406                	sd	ra,40(sp)
    8020488c:	f022                	sd	s0,32(sp)
    8020488e:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80204890:	fd840613          	addi	a2,s0,-40
    80204894:	4581                	li	a1,0
    80204896:	4501                	li	a0,0
    80204898:	00000097          	auipc	ra,0x0
    8020489c:	e7c080e7          	jalr	-388(ra) # 80204714 <argfd>
    return -1;
    802048a0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802048a2:	02054763          	bltz	a0,802048d0 <sys_dup+0x48>
    802048a6:	ec26                	sd	s1,24(sp)
    802048a8:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802048aa:	fd843903          	ld	s2,-40(s0)
    802048ae:	854a                	mv	a0,s2
    802048b0:	00000097          	auipc	ra,0x0
    802048b4:	ecc080e7          	jalr	-308(ra) # 8020477c <fdalloc>
    802048b8:	84aa                	mv	s1,a0
    return -1;
    802048ba:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    802048bc:	00054f63          	bltz	a0,802048da <sys_dup+0x52>
  filedup(f);
    802048c0:	854a                	mv	a0,s2
    802048c2:	fffff097          	auipc	ra,0xfffff
    802048c6:	2d8080e7          	jalr	728(ra) # 80203b9a <filedup>
  return fd;
    802048ca:	87a6                	mv	a5,s1
    802048cc:	64e2                	ld	s1,24(sp)
    802048ce:	6942                	ld	s2,16(sp)
}
    802048d0:	853e                	mv	a0,a5
    802048d2:	70a2                	ld	ra,40(sp)
    802048d4:	7402                	ld	s0,32(sp)
    802048d6:	6145                	addi	sp,sp,48
    802048d8:	8082                	ret
    802048da:	64e2                	ld	s1,24(sp)
    802048dc:	6942                	ld	s2,16(sp)
    802048de:	bfcd                	j	802048d0 <sys_dup+0x48>

00000000802048e0 <sys_read>:
{
    802048e0:	7179                	addi	sp,sp,-48
    802048e2:	f406                	sd	ra,40(sp)
    802048e4:	f022                	sd	s0,32(sp)
    802048e6:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802048e8:	fe840613          	addi	a2,s0,-24
    802048ec:	4581                	li	a1,0
    802048ee:	4501                	li	a0,0
    802048f0:	00000097          	auipc	ra,0x0
    802048f4:	e24080e7          	jalr	-476(ra) # 80204714 <argfd>
    return -1;
    802048f8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802048fa:	04054163          	bltz	a0,8020493c <sys_read+0x5c>
    802048fe:	fe440593          	addi	a1,s0,-28
    80204902:	4509                	li	a0,2
    80204904:	ffffe097          	auipc	ra,0xffffe
    80204908:	66c080e7          	jalr	1644(ra) # 80202f70 <argint>
    return -1;
    8020490c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020490e:	02054763          	bltz	a0,8020493c <sys_read+0x5c>
    80204912:	fd840593          	addi	a1,s0,-40
    80204916:	4505                	li	a0,1
    80204918:	ffffe097          	auipc	ra,0xffffe
    8020491c:	6ba080e7          	jalr	1722(ra) # 80202fd2 <argaddr>
    return -1;
    80204920:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204922:	00054d63          	bltz	a0,8020493c <sys_read+0x5c>
  return fileread(f, p, n);
    80204926:	fe442603          	lw	a2,-28(s0)
    8020492a:	fd843583          	ld	a1,-40(s0)
    8020492e:	fe843503          	ld	a0,-24(s0)
    80204932:	fffff097          	auipc	ra,0xfffff
    80204936:	3ee080e7          	jalr	1006(ra) # 80203d20 <fileread>
    8020493a:	87aa                	mv	a5,a0
}
    8020493c:	853e                	mv	a0,a5
    8020493e:	70a2                	ld	ra,40(sp)
    80204940:	7402                	ld	s0,32(sp)
    80204942:	6145                	addi	sp,sp,48
    80204944:	8082                	ret

0000000080204946 <sys_write>:
{
    80204946:	7179                	addi	sp,sp,-48
    80204948:	f406                	sd	ra,40(sp)
    8020494a:	f022                	sd	s0,32(sp)
    8020494c:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020494e:	fe840613          	addi	a2,s0,-24
    80204952:	4581                	li	a1,0
    80204954:	4501                	li	a0,0
    80204956:	00000097          	auipc	ra,0x0
    8020495a:	dbe080e7          	jalr	-578(ra) # 80204714 <argfd>
    return -1;
    8020495e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204960:	04054163          	bltz	a0,802049a2 <sys_write+0x5c>
    80204964:	fe440593          	addi	a1,s0,-28
    80204968:	4509                	li	a0,2
    8020496a:	ffffe097          	auipc	ra,0xffffe
    8020496e:	606080e7          	jalr	1542(ra) # 80202f70 <argint>
    return -1;
    80204972:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204974:	02054763          	bltz	a0,802049a2 <sys_write+0x5c>
    80204978:	fd840593          	addi	a1,s0,-40
    8020497c:	4505                	li	a0,1
    8020497e:	ffffe097          	auipc	ra,0xffffe
    80204982:	654080e7          	jalr	1620(ra) # 80202fd2 <argaddr>
    return -1;
    80204986:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204988:	00054d63          	bltz	a0,802049a2 <sys_write+0x5c>
  return filewrite(f, p, n);
    8020498c:	fe442603          	lw	a2,-28(s0)
    80204990:	fd843583          	ld	a1,-40(s0)
    80204994:	fe843503          	ld	a0,-24(s0)
    80204998:	fffff097          	auipc	ra,0xfffff
    8020499c:	45a080e7          	jalr	1114(ra) # 80203df2 <filewrite>
    802049a0:	87aa                	mv	a5,a0
}
    802049a2:	853e                	mv	a0,a5
    802049a4:	70a2                	ld	ra,40(sp)
    802049a6:	7402                	ld	s0,32(sp)
    802049a8:	6145                	addi	sp,sp,48
    802049aa:	8082                	ret

00000000802049ac <sys_close>:
{
    802049ac:	1101                	addi	sp,sp,-32
    802049ae:	ec06                	sd	ra,24(sp)
    802049b0:	e822                	sd	s0,16(sp)
    802049b2:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    802049b4:	fe040613          	addi	a2,s0,-32
    802049b8:	fec40593          	addi	a1,s0,-20
    802049bc:	4501                	li	a0,0
    802049be:	00000097          	auipc	ra,0x0
    802049c2:	d56080e7          	jalr	-682(ra) # 80204714 <argfd>
    return -1;
    802049c6:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    802049c8:	02054463          	bltz	a0,802049f0 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    802049cc:	ffffd097          	auipc	ra,0xffffd
    802049d0:	0c2080e7          	jalr	194(ra) # 80201a8e <myproc>
    802049d4:	fec42783          	lw	a5,-20(s0)
    802049d8:	07e9                	addi	a5,a5,26
    802049da:	078e                	slli	a5,a5,0x3
    802049dc:	953e                	add	a0,a0,a5
    802049de:	00053423          	sd	zero,8(a0)
  fileclose(f);
    802049e2:	fe043503          	ld	a0,-32(s0)
    802049e6:	fffff097          	auipc	ra,0xfffff
    802049ea:	206080e7          	jalr	518(ra) # 80203bec <fileclose>
  return 0;
    802049ee:	4781                	li	a5,0
}
    802049f0:	853e                	mv	a0,a5
    802049f2:	60e2                	ld	ra,24(sp)
    802049f4:	6442                	ld	s0,16(sp)
    802049f6:	6105                	addi	sp,sp,32
    802049f8:	8082                	ret

00000000802049fa <sys_fstat>:
{
    802049fa:	1101                	addi	sp,sp,-32
    802049fc:	ec06                	sd	ra,24(sp)
    802049fe:	e822                	sd	s0,16(sp)
    80204a00:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a02:	fe840613          	addi	a2,s0,-24
    80204a06:	4581                	li	a1,0
    80204a08:	4501                	li	a0,0
    80204a0a:	00000097          	auipc	ra,0x0
    80204a0e:	d0a080e7          	jalr	-758(ra) # 80204714 <argfd>
    return -1;
    80204a12:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a14:	02054563          	bltz	a0,80204a3e <sys_fstat+0x44>
    80204a18:	fe040593          	addi	a1,s0,-32
    80204a1c:	4505                	li	a0,1
    80204a1e:	ffffe097          	auipc	ra,0xffffe
    80204a22:	5b4080e7          	jalr	1460(ra) # 80202fd2 <argaddr>
    return -1;
    80204a26:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a28:	00054b63          	bltz	a0,80204a3e <sys_fstat+0x44>
  return filestat(f, st);
    80204a2c:	fe043583          	ld	a1,-32(s0)
    80204a30:	fe843503          	ld	a0,-24(s0)
    80204a34:	fffff097          	auipc	ra,0xfffff
    80204a38:	288080e7          	jalr	648(ra) # 80203cbc <filestat>
    80204a3c:	87aa                	mv	a5,a0
}
    80204a3e:	853e                	mv	a0,a5
    80204a40:	60e2                	ld	ra,24(sp)
    80204a42:	6442                	ld	s0,16(sp)
    80204a44:	6105                	addi	sp,sp,32
    80204a46:	8082                	ret

0000000080204a48 <sys_open>:

uint64
sys_open(void)
{
    80204a48:	7129                	addi	sp,sp,-320
    80204a4a:	fe06                	sd	ra,312(sp)
    80204a4c:	fa22                	sd	s0,304(sp)
    80204a4e:	0280                	addi	s0,sp,320
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80204a50:	10400613          	li	a2,260
    80204a54:	ec840593          	addi	a1,s0,-312
    80204a58:	4501                	li	a0,0
    80204a5a:	ffffe097          	auipc	ra,0xffffe
    80204a5e:	59a080e7          	jalr	1434(ra) # 80202ff4 <argstr>
    80204a62:	87aa                	mv	a5,a0
    return -1;
    80204a64:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80204a66:	0a07c463          	bltz	a5,80204b0e <sys_open+0xc6>
    80204a6a:	ec440593          	addi	a1,s0,-316
    80204a6e:	4505                	li	a0,1
    80204a70:	ffffe097          	auipc	ra,0xffffe
    80204a74:	500080e7          	jalr	1280(ra) # 80202f70 <argint>
    80204a78:	10054963          	bltz	a0,80204b8a <sys_open+0x142>
    80204a7c:	f24a                	sd	s2,288(sp)

  if(omode & O_CREATE){
    80204a7e:	ec442603          	lw	a2,-316(s0)
    80204a82:	20067793          	andi	a5,a2,512
    80204a86:	cbc1                	beqz	a5,80204b16 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    80204a88:	4589                	li	a1,2
    80204a8a:	ec840513          	addi	a0,s0,-312
    80204a8e:	00000097          	auipc	ra,0x0
    80204a92:	d30080e7          	jalr	-720(ra) # 802047be <create>
    80204a96:	892a                	mv	s2,a0
    if(ep == NULL){
    80204a98:	c97d                	beqz	a0,80204b8e <sys_open+0x146>
    80204a9a:	ee4e                	sd	s3,280(sp)
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204a9c:	fffff097          	auipc	ra,0xfffff
    80204aa0:	094080e7          	jalr	148(ra) # 80203b30 <filealloc>
    80204aa4:	89aa                	mv	s3,a0
    80204aa6:	cd55                	beqz	a0,80204b62 <sys_open+0x11a>
    80204aa8:	f626                	sd	s1,296(sp)
    80204aaa:	00000097          	auipc	ra,0x0
    80204aae:	cd2080e7          	jalr	-814(ra) # 8020477c <fdalloc>
    80204ab2:	84aa                	mv	s1,a0
    80204ab4:	0a054163          	bltz	a0,80204b56 <sys_open+0x10e>
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    80204ab8:	10094783          	lbu	a5,256(s2)
    80204abc:	8bc1                	andi	a5,a5,16
    80204abe:	e791                	bnez	a5,80204aca <sys_open+0x82>
    80204ac0:	ec442783          	lw	a5,-316(s0)
    80204ac4:	4007f793          	andi	a5,a5,1024
    80204ac8:	ebdd                	bnez	a5,80204b7e <sys_open+0x136>
    etrunc(ep);
  }

  f->type = FD_ENTRY;
    80204aca:	4789                	li	a5,2
    80204acc:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80204ad0:	ec442783          	lw	a5,-316(s0)
    80204ad4:	0047f693          	andi	a3,a5,4
    80204ad8:	4701                	li	a4,0
    80204ada:	c299                	beqz	a3,80204ae0 <sys_open+0x98>
    80204adc:	10892703          	lw	a4,264(s2)
    80204ae0:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80204ae4:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80204ae8:	0017c713          	xori	a4,a5,1
    80204aec:	8b05                	andi	a4,a4,1
    80204aee:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204af2:	8b8d                	andi	a5,a5,3
    80204af4:	00f037b3          	snez	a5,a5
    80204af8:	00f984a3          	sb	a5,9(s3)

  eunlock(ep);
    80204afc:	854a                	mv	a0,s2
    80204afe:	00002097          	auipc	ra,0x2
    80204b02:	c38080e7          	jalr	-968(ra) # 80206736 <eunlock>

  return fd;
    80204b06:	8526                	mv	a0,s1
    80204b08:	74b2                	ld	s1,296(sp)
    80204b0a:	7912                	ld	s2,288(sp)
    80204b0c:	69f2                	ld	s3,280(sp)
}
    80204b0e:	70f2                	ld	ra,312(sp)
    80204b10:	7452                	ld	s0,304(sp)
    80204b12:	6131                	addi	sp,sp,320
    80204b14:	8082                	ret
    if((ep = ename(path)) == NULL){
    80204b16:	ec840513          	addi	a0,s0,-312
    80204b1a:	00002097          	auipc	ra,0x2
    80204b1e:	426080e7          	jalr	1062(ra) # 80206f40 <ename>
    80204b22:	892a                	mv	s2,a0
    80204b24:	c925                	beqz	a0,80204b94 <sys_open+0x14c>
    elock(ep);
    80204b26:	00002097          	auipc	ra,0x2
    80204b2a:	bda080e7          	jalr	-1062(ra) # 80206700 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80204b2e:	10094783          	lbu	a5,256(s2)
    80204b32:	8bc1                	andi	a5,a5,16
    80204b34:	d3bd                	beqz	a5,80204a9a <sys_open+0x52>
    80204b36:	ec442783          	lw	a5,-316(s0)
    80204b3a:	d3a5                	beqz	a5,80204a9a <sys_open+0x52>
      eunlock(ep);
    80204b3c:	854a                	mv	a0,s2
    80204b3e:	00002097          	auipc	ra,0x2
    80204b42:	bf8080e7          	jalr	-1032(ra) # 80206736 <eunlock>
      eput(ep);
    80204b46:	854a                	mv	a0,s2
    80204b48:	00002097          	auipc	ra,0x2
    80204b4c:	c3c080e7          	jalr	-964(ra) # 80206784 <eput>
      return -1;
    80204b50:	557d                	li	a0,-1
    80204b52:	7912                	ld	s2,288(sp)
    80204b54:	bf6d                	j	80204b0e <sys_open+0xc6>
      fileclose(f);
    80204b56:	854e                	mv	a0,s3
    80204b58:	fffff097          	auipc	ra,0xfffff
    80204b5c:	094080e7          	jalr	148(ra) # 80203bec <fileclose>
    80204b60:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    80204b62:	854a                	mv	a0,s2
    80204b64:	00002097          	auipc	ra,0x2
    80204b68:	bd2080e7          	jalr	-1070(ra) # 80206736 <eunlock>
    eput(ep);
    80204b6c:	854a                	mv	a0,s2
    80204b6e:	00002097          	auipc	ra,0x2
    80204b72:	c16080e7          	jalr	-1002(ra) # 80206784 <eput>
    return -1;
    80204b76:	557d                	li	a0,-1
    80204b78:	7912                	ld	s2,288(sp)
    80204b7a:	69f2                	ld	s3,280(sp)
    80204b7c:	bf49                	j	80204b0e <sys_open+0xc6>
    etrunc(ep);
    80204b7e:	854a                	mv	a0,s2
    80204b80:	00002097          	auipc	ra,0x2
    80204b84:	b16080e7          	jalr	-1258(ra) # 80206696 <etrunc>
    80204b88:	b789                	j	80204aca <sys_open+0x82>
    return -1;
    80204b8a:	557d                	li	a0,-1
    80204b8c:	b749                	j	80204b0e <sys_open+0xc6>
      return -1;
    80204b8e:	557d                	li	a0,-1
    80204b90:	7912                	ld	s2,288(sp)
    80204b92:	bfb5                	j	80204b0e <sys_open+0xc6>
      return -1;
    80204b94:	557d                	li	a0,-1
    80204b96:	7912                	ld	s2,288(sp)
    80204b98:	bf9d                	j	80204b0e <sys_open+0xc6>

0000000080204b9a <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80204b9a:	7169                	addi	sp,sp,-304
    80204b9c:	f606                	sd	ra,296(sp)
    80204b9e:	f222                	sd	s0,288(sp)
    80204ba0:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204ba2:	10400613          	li	a2,260
    80204ba6:	ed840593          	addi	a1,s0,-296
    80204baa:	4501                	li	a0,0
    80204bac:	ffffe097          	auipc	ra,0xffffe
    80204bb0:	448080e7          	jalr	1096(ra) # 80202ff4 <argstr>
    return -1;
    80204bb4:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204bb6:	02054863          	bltz	a0,80204be6 <sys_mkdir+0x4c>
    80204bba:	ee26                	sd	s1,280(sp)
    80204bbc:	4601                	li	a2,0
    80204bbe:	4585                	li	a1,1
    80204bc0:	ed840513          	addi	a0,s0,-296
    80204bc4:	00000097          	auipc	ra,0x0
    80204bc8:	bfa080e7          	jalr	-1030(ra) # 802047be <create>
    80204bcc:	84aa                	mv	s1,a0
    80204bce:	c10d                	beqz	a0,80204bf0 <sys_mkdir+0x56>
  }
  eunlock(ep);
    80204bd0:	00002097          	auipc	ra,0x2
    80204bd4:	b66080e7          	jalr	-1178(ra) # 80206736 <eunlock>
  eput(ep);
    80204bd8:	8526                	mv	a0,s1
    80204bda:	00002097          	auipc	ra,0x2
    80204bde:	baa080e7          	jalr	-1110(ra) # 80206784 <eput>
  return 0;
    80204be2:	4781                	li	a5,0
    80204be4:	64f2                	ld	s1,280(sp)
}
    80204be6:	853e                	mv	a0,a5
    80204be8:	70b2                	ld	ra,296(sp)
    80204bea:	7412                	ld	s0,288(sp)
    80204bec:	6155                	addi	sp,sp,304
    80204bee:	8082                	ret
    return -1;
    80204bf0:	57fd                	li	a5,-1
    80204bf2:	64f2                	ld	s1,280(sp)
    80204bf4:	bfcd                	j	80204be6 <sys_mkdir+0x4c>

0000000080204bf6 <sys_chdir>:

uint64
sys_chdir(void)
{
    80204bf6:	7169                	addi	sp,sp,-304
    80204bf8:	f606                	sd	ra,296(sp)
    80204bfa:	f222                	sd	s0,288(sp)
    80204bfc:	ea4a                	sd	s2,272(sp)
    80204bfe:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
    80204c00:	ffffd097          	auipc	ra,0xffffd
    80204c04:	e8e080e7          	jalr	-370(ra) # 80201a8e <myproc>
    80204c08:	892a                	mv	s2,a0
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204c0a:	10400613          	li	a2,260
    80204c0e:	ed840593          	addi	a1,s0,-296
    80204c12:	4501                	li	a0,0
    80204c14:	ffffe097          	auipc	ra,0xffffe
    80204c18:	3e0080e7          	jalr	992(ra) # 80202ff4 <argstr>
    return -1;
    80204c1c:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204c1e:	04054263          	bltz	a0,80204c62 <sys_chdir+0x6c>
    80204c22:	ee26                	sd	s1,280(sp)
    80204c24:	ed840513          	addi	a0,s0,-296
    80204c28:	00002097          	auipc	ra,0x2
    80204c2c:	318080e7          	jalr	792(ra) # 80206f40 <ename>
    80204c30:	84aa                	mv	s1,a0
    80204c32:	c939                	beqz	a0,80204c88 <sys_chdir+0x92>
  }
  elock(ep);
    80204c34:	00002097          	auipc	ra,0x2
    80204c38:	acc080e7          	jalr	-1332(ra) # 80206700 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80204c3c:	1004c783          	lbu	a5,256(s1)
    80204c40:	8bc1                	andi	a5,a5,16
    80204c42:	c795                	beqz	a5,80204c6e <sys_chdir+0x78>
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
    80204c44:	8526                	mv	a0,s1
    80204c46:	00002097          	auipc	ra,0x2
    80204c4a:	af0080e7          	jalr	-1296(ra) # 80206736 <eunlock>
  eput(p->cwd);
    80204c4e:	15893503          	ld	a0,344(s2)
    80204c52:	00002097          	auipc	ra,0x2
    80204c56:	b32080e7          	jalr	-1230(ra) # 80206784 <eput>
  p->cwd = ep;
    80204c5a:	14993c23          	sd	s1,344(s2)
  return 0;
    80204c5e:	4781                	li	a5,0
    80204c60:	64f2                	ld	s1,280(sp)
}
    80204c62:	853e                	mv	a0,a5
    80204c64:	70b2                	ld	ra,296(sp)
    80204c66:	7412                	ld	s0,288(sp)
    80204c68:	6952                	ld	s2,272(sp)
    80204c6a:	6155                	addi	sp,sp,304
    80204c6c:	8082                	ret
    eunlock(ep);
    80204c6e:	8526                	mv	a0,s1
    80204c70:	00002097          	auipc	ra,0x2
    80204c74:	ac6080e7          	jalr	-1338(ra) # 80206736 <eunlock>
    eput(ep);
    80204c78:	8526                	mv	a0,s1
    80204c7a:	00002097          	auipc	ra,0x2
    80204c7e:	b0a080e7          	jalr	-1270(ra) # 80206784 <eput>
    return -1;
    80204c82:	57fd                	li	a5,-1
    80204c84:	64f2                	ld	s1,280(sp)
    80204c86:	bff1                	j	80204c62 <sys_chdir+0x6c>
    return -1;
    80204c88:	57fd                	li	a5,-1
    80204c8a:	64f2                	ld	s1,280(sp)
    80204c8c:	bfd9                	j	80204c62 <sys_chdir+0x6c>

0000000080204c8e <sys_pipe>:

uint64
sys_pipe(void)
{
    80204c8e:	7139                	addi	sp,sp,-64
    80204c90:	fc06                	sd	ra,56(sp)
    80204c92:	f822                	sd	s0,48(sp)
    80204c94:	f426                	sd	s1,40(sp)
    80204c96:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80204c98:	ffffd097          	auipc	ra,0xffffd
    80204c9c:	df6080e7          	jalr	-522(ra) # 80201a8e <myproc>
    80204ca0:	84aa                	mv	s1,a0

  if(argaddr(0, &fdarray) < 0)
    80204ca2:	fd840593          	addi	a1,s0,-40
    80204ca6:	4501                	li	a0,0
    80204ca8:	ffffe097          	auipc	ra,0xffffe
    80204cac:	32a080e7          	jalr	810(ra) # 80202fd2 <argaddr>
    return -1;
    80204cb0:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80204cb2:	0c054e63          	bltz	a0,80204d8e <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    80204cb6:	fc840593          	addi	a1,s0,-56
    80204cba:	fd040513          	addi	a0,s0,-48
    80204cbe:	fffff097          	auipc	ra,0xfffff
    80204cc2:	2de080e7          	jalr	734(ra) # 80203f9c <pipealloc>
    return -1;
    80204cc6:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80204cc8:	0c054363          	bltz	a0,80204d8e <sys_pipe+0x100>
  fd0 = -1;
    80204ccc:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80204cd0:	fd043503          	ld	a0,-48(s0)
    80204cd4:	00000097          	auipc	ra,0x0
    80204cd8:	aa8080e7          	jalr	-1368(ra) # 8020477c <fdalloc>
    80204cdc:	fca42223          	sw	a0,-60(s0)
    80204ce0:	08054a63          	bltz	a0,80204d74 <sys_pipe+0xe6>
    80204ce4:	fc843503          	ld	a0,-56(s0)
    80204ce8:	00000097          	auipc	ra,0x0
    80204cec:	a94080e7          	jalr	-1388(ra) # 8020477c <fdalloc>
    80204cf0:	fca42023          	sw	a0,-64(s0)
    80204cf4:	06054763          	bltz	a0,80204d62 <sys_pipe+0xd4>
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204cf8:	4611                	li	a2,4
    80204cfa:	fc440593          	addi	a1,s0,-60
    80204cfe:	fd843503          	ld	a0,-40(s0)
    80204d02:	ffffc097          	auipc	ra,0xffffc
    80204d06:	6b6080e7          	jalr	1718(ra) # 802013b8 <copyout2>
    80204d0a:	00054f63          	bltz	a0,80204d28 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80204d0e:	4611                	li	a2,4
    80204d10:	fc040593          	addi	a1,s0,-64
    80204d14:	fd843503          	ld	a0,-40(s0)
    80204d18:	0511                	addi	a0,a0,4
    80204d1a:	ffffc097          	auipc	ra,0xffffc
    80204d1e:	69e080e7          	jalr	1694(ra) # 802013b8 <copyout2>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80204d22:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204d24:	06055563          	bgez	a0,80204d8e <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80204d28:	fc442783          	lw	a5,-60(s0)
    80204d2c:	07e9                	addi	a5,a5,26
    80204d2e:	078e                	slli	a5,a5,0x3
    80204d30:	97a6                	add	a5,a5,s1
    80204d32:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80204d36:	fc042783          	lw	a5,-64(s0)
    80204d3a:	07e9                	addi	a5,a5,26
    80204d3c:	078e                	slli	a5,a5,0x3
    80204d3e:	00f48533          	add	a0,s1,a5
    80204d42:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80204d46:	fd043503          	ld	a0,-48(s0)
    80204d4a:	fffff097          	auipc	ra,0xfffff
    80204d4e:	ea2080e7          	jalr	-350(ra) # 80203bec <fileclose>
    fileclose(wf);
    80204d52:	fc843503          	ld	a0,-56(s0)
    80204d56:	fffff097          	auipc	ra,0xfffff
    80204d5a:	e96080e7          	jalr	-362(ra) # 80203bec <fileclose>
    return -1;
    80204d5e:	57fd                	li	a5,-1
    80204d60:	a03d                	j	80204d8e <sys_pipe+0x100>
    if(fd0 >= 0)
    80204d62:	fc442783          	lw	a5,-60(s0)
    80204d66:	0007c763          	bltz	a5,80204d74 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80204d6a:	07e9                	addi	a5,a5,26
    80204d6c:	078e                	slli	a5,a5,0x3
    80204d6e:	97a6                	add	a5,a5,s1
    80204d70:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80204d74:	fd043503          	ld	a0,-48(s0)
    80204d78:	fffff097          	auipc	ra,0xfffff
    80204d7c:	e74080e7          	jalr	-396(ra) # 80203bec <fileclose>
    fileclose(wf);
    80204d80:	fc843503          	ld	a0,-56(s0)
    80204d84:	fffff097          	auipc	ra,0xfffff
    80204d88:	e68080e7          	jalr	-408(ra) # 80203bec <fileclose>
    return -1;
    80204d8c:	57fd                	li	a5,-1
}
    80204d8e:	853e                	mv	a0,a5
    80204d90:	70e2                	ld	ra,56(sp)
    80204d92:	7442                	ld	s0,48(sp)
    80204d94:	74a2                	ld	s1,40(sp)
    80204d96:	6121                	addi	sp,sp,64
    80204d98:	8082                	ret

0000000080204d9a <sys_dev>:

// To open console device.
uint64
sys_dev(void)
{
    80204d9a:	7179                	addi	sp,sp,-48
    80204d9c:	f406                	sd	ra,40(sp)
    80204d9e:	f022                	sd	s0,32(sp)
    80204da0:	1800                	addi	s0,sp,48
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80204da2:	fdc40593          	addi	a1,s0,-36
    80204da6:	4501                	li	a0,0
    80204da8:	ffffe097          	auipc	ra,0xffffe
    80204dac:	1c8080e7          	jalr	456(ra) # 80202f70 <argint>
    80204db0:	0a054563          	bltz	a0,80204e5a <sys_dev+0xc0>
    80204db4:	fd840593          	addi	a1,s0,-40
    80204db8:	4505                	li	a0,1
    80204dba:	ffffe097          	auipc	ra,0xffffe
    80204dbe:	1b6080e7          	jalr	438(ra) # 80202f70 <argint>
    80204dc2:	0a054163          	bltz	a0,80204e64 <sys_dev+0xca>
    80204dc6:	fd440593          	addi	a1,s0,-44
    80204dca:	4509                	li	a0,2
    80204dcc:	ffffe097          	auipc	ra,0xffffe
    80204dd0:	1a4080e7          	jalr	420(ra) # 80202f70 <argint>
    80204dd4:	08054a63          	bltz	a0,80204e68 <sys_dev+0xce>
    return -1;
  }

  if(omode & O_CREATE){
    80204dd8:	fdc42783          	lw	a5,-36(s0)
    80204ddc:	2007f793          	andi	a5,a5,512
    80204de0:	efa1                	bnez	a5,80204e38 <sys_dev+0x9e>
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    80204de2:	fd842703          	lw	a4,-40(s0)
    80204de6:	47a5                	li	a5,9
    return -1;
    80204de8:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80204dea:	06e7e963          	bltu	a5,a4,80204e5c <sys_dev+0xc2>
    80204dee:	ec26                	sd	s1,24(sp)

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204df0:	fffff097          	auipc	ra,0xfffff
    80204df4:	d40080e7          	jalr	-704(ra) # 80203b30 <filealloc>
    80204df8:	84aa                	mv	s1,a0
    80204dfa:	c92d                	beqz	a0,80204e6c <sys_dev+0xd2>
    80204dfc:	00000097          	auipc	ra,0x0
    80204e00:	980080e7          	jalr	-1664(ra) # 8020477c <fdalloc>
    80204e04:	04054363          	bltz	a0,80204e4a <sys_dev+0xb0>
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
    80204e08:	478d                	li	a5,3
    80204e0a:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80204e0c:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80204e10:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80204e14:	fd842783          	lw	a5,-40(s0)
    80204e18:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80204e1c:	fdc42783          	lw	a5,-36(s0)
    80204e20:	0017c713          	xori	a4,a5,1
    80204e24:	8b05                	andi	a4,a4,1
    80204e26:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204e2a:	8b8d                	andi	a5,a5,3
    80204e2c:	00f037b3          	snez	a5,a5
    80204e30:	00f484a3          	sb	a5,9(s1)

  return fd;
    80204e34:	64e2                	ld	s1,24(sp)
    80204e36:	a01d                	j	80204e5c <sys_dev+0xc2>
    80204e38:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80204e3a:	00005517          	auipc	a0,0x5
    80204e3e:	d1e50513          	addi	a0,a0,-738 # 80209b58 <etext+0xb58>
    80204e42:	ffffb097          	auipc	ra,0xffffb
    80204e46:	302080e7          	jalr	770(ra) # 80200144 <panic>
      fileclose(f);
    80204e4a:	8526                	mv	a0,s1
    80204e4c:	fffff097          	auipc	ra,0xfffff
    80204e50:	da0080e7          	jalr	-608(ra) # 80203bec <fileclose>
    return -1;
    80204e54:	557d                	li	a0,-1
    80204e56:	64e2                	ld	s1,24(sp)
    80204e58:	a011                	j	80204e5c <sys_dev+0xc2>
    return -1;
    80204e5a:	557d                	li	a0,-1
}
    80204e5c:	70a2                	ld	ra,40(sp)
    80204e5e:	7402                	ld	s0,32(sp)
    80204e60:	6145                	addi	sp,sp,48
    80204e62:	8082                	ret
    return -1;
    80204e64:	557d                	li	a0,-1
    80204e66:	bfdd                	j	80204e5c <sys_dev+0xc2>
    80204e68:	557d                	li	a0,-1
    80204e6a:	bfcd                	j	80204e5c <sys_dev+0xc2>
    return -1;
    80204e6c:	557d                	li	a0,-1
    80204e6e:	64e2                	ld	s1,24(sp)
    80204e70:	b7f5                	j	80204e5c <sys_dev+0xc2>

0000000080204e72 <sys_readdir>:

// To support ls command
uint64
sys_readdir(void)
{
    80204e72:	1101                	addi	sp,sp,-32
    80204e74:	ec06                	sd	ra,24(sp)
    80204e76:	e822                	sd	s0,16(sp)
    80204e78:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e7a:	fe840613          	addi	a2,s0,-24
    80204e7e:	4581                	li	a1,0
    80204e80:	4501                	li	a0,0
    80204e82:	00000097          	auipc	ra,0x0
    80204e86:	892080e7          	jalr	-1902(ra) # 80204714 <argfd>
    return -1;
    80204e8a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e8c:	02054563          	bltz	a0,80204eb6 <sys_readdir+0x44>
    80204e90:	fe040593          	addi	a1,s0,-32
    80204e94:	4505                	li	a0,1
    80204e96:	ffffe097          	auipc	ra,0xffffe
    80204e9a:	13c080e7          	jalr	316(ra) # 80202fd2 <argaddr>
    return -1;
    80204e9e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204ea0:	00054b63          	bltz	a0,80204eb6 <sys_readdir+0x44>
  return dirnext(f, p);
    80204ea4:	fe043583          	ld	a1,-32(s0)
    80204ea8:	fe843503          	ld	a0,-24(s0)
    80204eac:	fffff097          	auipc	ra,0xfffff
    80204eb0:	026080e7          	jalr	38(ra) # 80203ed2 <dirnext>
    80204eb4:	87aa                	mv	a5,a0
}
    80204eb6:	853e                	mv	a0,a5
    80204eb8:	60e2                	ld	ra,24(sp)
    80204eba:	6442                	ld	s0,16(sp)
    80204ebc:	6105                	addi	sp,sp,32
    80204ebe:	8082                	ret

0000000080204ec0 <sys_getcwd>:

// get absolute cwd string
uint64
sys_getcwd(void) {
    80204ec0:	714d                	addi	sp,sp,-336
    80204ec2:	e686                	sd	ra,328(sp)
    80204ec4:	e2a2                	sd	s0,320(sp)
    80204ec6:	0a80                	addi	s0,sp,336
  uint64 addr;
  int size;
  
  // 1. 参数获取，失败返回 0 (即 NULL)
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204ec8:	fb840593          	addi	a1,s0,-72
    80204ecc:	4501                	li	a0,0
    80204ece:	ffffe097          	auipc	ra,0xffffe
    80204ed2:	104080e7          	jalr	260(ra) # 80202fd2 <argaddr>
    return 0;
    80204ed6:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204ed8:	0c054063          	bltz	a0,80204f98 <sys_getcwd+0xd8>
    80204edc:	fb440593          	addi	a1,s0,-76
    80204ee0:	4505                	li	a0,1
    80204ee2:	ffffe097          	auipc	ra,0xffffe
    80204ee6:	08e080e7          	jalr	142(ra) # 80202f70 <argint>
    return 0;
    80204eea:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204eec:	0a054663          	bltz	a0,80204f98 <sys_getcwd+0xd8>
    80204ef0:	fe26                	sd	s1,312(sp)
    80204ef2:	f64e                	sd	s3,296(sp)
    80204ef4:	f252                	sd	s4,288(sp)
    80204ef6:	ee56                	sd	s5,280(sp)

  struct dirent* de = myproc()->cwd;
    80204ef8:	ffffd097          	auipc	ra,0xffffd
    80204efc:	b96080e7          	jalr	-1130(ra) # 80201a8e <myproc>
    80204f00:	15853483          	ld	s1,344(a0)
  char path[FAT32_MAX_PATH];

  // 2. 从缓冲区末尾开始构造
  char* s = path + sizeof(path) - 1;
  *s = '\0';
    80204f04:	fa0409a3          	sb	zero,-77(s0)

  if (de->parent == NULL) {
    80204f08:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80204f0c:	fb340993          	addi	s3,s0,-77
  }
  else {
    while (de->parent) {
      int len = strlen(de->filename);
      s -= len;
      if (s < path)
    80204f10:	eb040a13          	addi	s4,s0,-336
      memmove(s, de->filename, len); // 拷贝当前目录名

      s--;
      if (s < path)
        return 0;
      *s = '/'; // 加上分隔符
    80204f14:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80204f18:	c3a1                	beqz	a5,80204f58 <sys_getcwd+0x98>
    80204f1a:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80204f1c:	8526                	mv	a0,s1
    80204f1e:	ffffc097          	auipc	ra,0xffffc
    80204f22:	9e8080e7          	jalr	-1560(ra) # 80200906 <strlen>
      s -= len;
    80204f26:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80204f2a:	09496f63          	bltu	s2,s4,80204fc8 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80204f2e:	0005061b          	sext.w	a2,a0
    80204f32:	85a6                	mv	a1,s1
    80204f34:	854a                	mv	a0,s2
    80204f36:	ffffc097          	auipc	ra,0xffffc
    80204f3a:	8b0080e7          	jalr	-1872(ra) # 802007e6 <memmove>
      s--;
    80204f3e:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80204f42:	0949ea63          	bltu	s3,s4,80204fd6 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80204f46:	ff590fa3          	sb	s5,-1(s2)

      de = de->parent;
    80204f4a:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80204f4e:	1204b783          	ld	a5,288(s1)
    80204f52:	f7e9                	bnez	a5,80204f1c <sys_getcwd+0x5c>
    80204f54:	7952                	ld	s2,304(sp)
    80204f56:	a039                	j	80204f64 <sys_getcwd+0xa4>
    *s = '/';
    80204f58:	02f00793          	li	a5,47
    80204f5c:	faf40923          	sb	a5,-78(s0)
    s--;
    80204f60:	fb240993          	addi	s3,s0,-78
    }
  }

  // 3. 核心改动：将路径平移到 path 数组的起始位置
  // 原本 s 指向 path 后半部分的某个位置，现在统一挪到 path[0]
  int actual_len = strlen(s) + 1;
    80204f64:	854e                	mv	a0,s3
    80204f66:	ffffc097          	auipc	ra,0xffffc
    80204f6a:	9a0080e7          	jalr	-1632(ra) # 80200906 <strlen>
    80204f6e:	0015061b          	addiw	a2,a0,1
    80204f72:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80204f76:	8626                	mv	a2,s1
    80204f78:	85ce                	mv	a1,s3
    80204f7a:	eb040513          	addi	a0,s0,-336
    80204f7e:	ffffc097          	auipc	ra,0xffffc
    80204f82:	868080e7          	jalr	-1944(ra) # 802007e6 <memmove>

  // 4. 检查用户缓冲区是否够大
  if (actual_len > size) {
    80204f86:	fb442703          	lw	a4,-76(s0)
    return 0;
    80204f8a:	4781                	li	a5,0
  if (actual_len > size) {
    80204f8c:	00975b63          	bge	a4,s1,80204fa2 <sys_getcwd+0xe2>
    80204f90:	74f2                	ld	s1,312(sp)
    80204f92:	79b2                	ld	s3,296(sp)
    80204f94:	7a12                	ld	s4,288(sp)
    80204f96:	6af2                	ld	s5,280(sp)
  // 5. 统一从 path 地址开始拷贝，不再纠结指针偏移
  if (copyout2(addr, path, actual_len) < 0)
    return 0;

  return addr;
}
    80204f98:	853e                	mv	a0,a5
    80204f9a:	60b6                	ld	ra,328(sp)
    80204f9c:	6416                	ld	s0,320(sp)
    80204f9e:	6171                	addi	sp,sp,336
    80204fa0:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80204fa2:	8626                	mv	a2,s1
    80204fa4:	eb040593          	addi	a1,s0,-336
    80204fa8:	fb843503          	ld	a0,-72(s0)
    80204fac:	ffffc097          	auipc	ra,0xffffc
    80204fb0:	40c080e7          	jalr	1036(ra) # 802013b8 <copyout2>
    return 0;
    80204fb4:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80204fb6:	02054763          	bltz	a0,80204fe4 <sys_getcwd+0x124>
  return addr;
    80204fba:	fb843783          	ld	a5,-72(s0)
    80204fbe:	74f2                	ld	s1,312(sp)
    80204fc0:	79b2                	ld	s3,296(sp)
    80204fc2:	7a12                	ld	s4,288(sp)
    80204fc4:	6af2                	ld	s5,280(sp)
    80204fc6:	bfc9                	j	80204f98 <sys_getcwd+0xd8>
        return 0;
    80204fc8:	4781                	li	a5,0
    80204fca:	74f2                	ld	s1,312(sp)
    80204fcc:	7952                	ld	s2,304(sp)
    80204fce:	79b2                	ld	s3,296(sp)
    80204fd0:	7a12                	ld	s4,288(sp)
    80204fd2:	6af2                	ld	s5,280(sp)
    80204fd4:	b7d1                	j	80204f98 <sys_getcwd+0xd8>
        return 0;
    80204fd6:	4781                	li	a5,0
    80204fd8:	74f2                	ld	s1,312(sp)
    80204fda:	7952                	ld	s2,304(sp)
    80204fdc:	79b2                	ld	s3,296(sp)
    80204fde:	7a12                	ld	s4,288(sp)
    80204fe0:	6af2                	ld	s5,280(sp)
    80204fe2:	bf5d                	j	80204f98 <sys_getcwd+0xd8>
    80204fe4:	74f2                	ld	s1,312(sp)
    80204fe6:	79b2                	ld	s3,296(sp)
    80204fe8:	7a12                	ld	s4,288(sp)
    80204fea:	6af2                	ld	s5,280(sp)
    80204fec:	b775                	j	80204f98 <sys_getcwd+0xd8>

0000000080204fee <sys_remove>:
  return ret == -1;
}

uint64
sys_remove(void)
{
    80204fee:	d6010113          	addi	sp,sp,-672
    80204ff2:	28113c23          	sd	ra,664(sp)
    80204ff6:	28813823          	sd	s0,656(sp)
    80204ffa:	1500                	addi	s0,sp,672
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80204ffc:	10400613          	li	a2,260
    80205000:	ed840593          	addi	a1,s0,-296
    80205004:	4501                	li	a0,0
    80205006:	ffffe097          	auipc	ra,0xffffe
    8020500a:	fee080e7          	jalr	-18(ra) # 80202ff4 <argstr>
    8020500e:	10a05863          	blez	a0,8020511e <sys_remove+0x130>
    return -1;

  char *s = path + len - 1;
    80205012:	157d                	addi	a0,a0,-1
    80205014:	ed840713          	addi	a4,s0,-296
    80205018:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    8020501c:	02f00693          	li	a3,47
    80205020:	863a                	mv	a2,a4
    80205022:	0ae7e063          	bltu	a5,a4,802050c2 <sys_remove+0xd4>
    80205026:	0007c703          	lbu	a4,0(a5)
    8020502a:	08d71f63          	bne	a4,a3,802050c8 <sys_remove+0xda>
    s--;
    8020502e:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205030:	fec7fbe3          	bgeu	a5,a2,80205026 <sys_remove+0x38>
    80205034:	28913423          	sd	s1,648(sp)
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    80205038:	ed840513          	addi	a0,s0,-296
    8020503c:	00002097          	auipc	ra,0x2
    80205040:	f04080e7          	jalr	-252(ra) # 80206f40 <ename>
    80205044:	84aa                	mv	s1,a0
    80205046:	c175                	beqz	a0,8020512a <sys_remove+0x13c>
    return -1;
  }
  elock(ep);
    80205048:	00001097          	auipc	ra,0x1
    8020504c:	6b8080e7          	jalr	1720(ra) # 80206700 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205050:	1004c783          	lbu	a5,256(s1)
    80205054:	8bc1                	andi	a5,a5,16
    80205056:	c38d                	beqz	a5,80205078 <sys_remove+0x8a>
  ep.valid = 0;
    80205058:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    8020505c:	d6c40693          	addi	a3,s0,-660
    80205060:	04000613          	li	a2,64
    80205064:	d7040593          	addi	a1,s0,-656
    80205068:	8526                	mv	a0,s1
    8020506a:	00002097          	auipc	ra,0x2
    8020506e:	89e080e7          	jalr	-1890(ra) # 80206908 <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205072:	57fd                	li	a5,-1
    80205074:	08f51763          	bne	a0,a5,80205102 <sys_remove+0x114>
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
    80205078:	1204b503          	ld	a0,288(s1)
    8020507c:	00001097          	auipc	ra,0x1
    80205080:	684080e7          	jalr	1668(ra) # 80206700 <elock>
  eremove(ep);
    80205084:	8526                	mv	a0,s1
    80205086:	00001097          	auipc	ra,0x1
    8020508a:	546080e7          	jalr	1350(ra) # 802065cc <eremove>
  eunlock(ep->parent);
    8020508e:	1204b503          	ld	a0,288(s1)
    80205092:	00001097          	auipc	ra,0x1
    80205096:	6a4080e7          	jalr	1700(ra) # 80206736 <eunlock>
  eunlock(ep);
    8020509a:	8526                	mv	a0,s1
    8020509c:	00001097          	auipc	ra,0x1
    802050a0:	69a080e7          	jalr	1690(ra) # 80206736 <eunlock>
  eput(ep);
    802050a4:	8526                	mv	a0,s1
    802050a6:	00001097          	auipc	ra,0x1
    802050aa:	6de080e7          	jalr	1758(ra) # 80206784 <eput>

  return 0;
    802050ae:	4501                	li	a0,0
    802050b0:	28813483          	ld	s1,648(sp)
}
    802050b4:	29813083          	ld	ra,664(sp)
    802050b8:	29013403          	ld	s0,656(sp)
    802050bc:	2a010113          	addi	sp,sp,672
    802050c0:	8082                	ret
    802050c2:	28913423          	sd	s1,648(sp)
    802050c6:	bf8d                	j	80205038 <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    802050c8:	ed840713          	addi	a4,s0,-296
    802050cc:	02e7e863          	bltu	a5,a4,802050fc <sys_remove+0x10e>
    802050d0:	0007c683          	lbu	a3,0(a5)
    802050d4:	02e00713          	li	a4,46
    802050d8:	00e68563          	beq	a3,a4,802050e2 <sys_remove+0xf4>
    802050dc:	28913423          	sd	s1,648(sp)
    802050e0:	bfa1                	j	80205038 <sys_remove+0x4a>
    802050e2:	ed840713          	addi	a4,s0,-296
    802050e6:	02e78e63          	beq	a5,a4,80205122 <sys_remove+0x134>
    802050ea:	fff7c703          	lbu	a4,-1(a5)
    802050ee:	02f00793          	li	a5,47
    802050f2:	02f70a63          	beq	a4,a5,80205126 <sys_remove+0x138>
    802050f6:	28913423          	sd	s1,648(sp)
    802050fa:	bf3d                	j	80205038 <sys_remove+0x4a>
    802050fc:	28913423          	sd	s1,648(sp)
    80205100:	bf25                	j	80205038 <sys_remove+0x4a>
      eunlock(ep);
    80205102:	8526                	mv	a0,s1
    80205104:	00001097          	auipc	ra,0x1
    80205108:	632080e7          	jalr	1586(ra) # 80206736 <eunlock>
      eput(ep);
    8020510c:	8526                	mv	a0,s1
    8020510e:	00001097          	auipc	ra,0x1
    80205112:	676080e7          	jalr	1654(ra) # 80206784 <eput>
      return -1;
    80205116:	557d                	li	a0,-1
    80205118:	28813483          	ld	s1,648(sp)
    8020511c:	bf61                	j	802050b4 <sys_remove+0xc6>
    return -1;
    8020511e:	557d                	li	a0,-1
    80205120:	bf51                	j	802050b4 <sys_remove+0xc6>
    return -1;
    80205122:	557d                	li	a0,-1
    80205124:	bf41                	j	802050b4 <sys_remove+0xc6>
    80205126:	557d                	li	a0,-1
    80205128:	b771                	j	802050b4 <sys_remove+0xc6>
    return -1;
    8020512a:	557d                	li	a0,-1
    8020512c:	28813483          	ld	s1,648(sp)
    80205130:	b751                	j	802050b4 <sys_remove+0xc6>

0000000080205132 <sys_rename>:

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
    80205132:	c4010113          	addi	sp,sp,-960
    80205136:	3a113c23          	sd	ra,952(sp)
    8020513a:	3a813823          	sd	s0,944(sp)
    8020513e:	0780                	addi	s0,sp,960
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205140:	10400613          	li	a2,260
    80205144:	ec840593          	addi	a1,s0,-312
    80205148:	4501                	li	a0,0
    8020514a:	ffffe097          	auipc	ra,0xffffe
    8020514e:	eaa080e7          	jalr	-342(ra) # 80202ff4 <argstr>
      return -1;
    80205152:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205154:	10054163          	bltz	a0,80205256 <sys_rename+0x124>
    80205158:	10400613          	li	a2,260
    8020515c:	dc040593          	addi	a1,s0,-576
    80205160:	4505                	li	a0,1
    80205162:	ffffe097          	auipc	ra,0xffffe
    80205166:	e92080e7          	jalr	-366(ra) # 80202ff4 <argstr>
      return -1;
    8020516a:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    8020516c:	0e054563          	bltz	a0,80205256 <sys_rename+0x124>
    80205170:	3a913423          	sd	s1,936(sp)
    80205174:	3b213023          	sd	s2,928(sp)
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205178:	ec840513          	addi	a0,s0,-312
    8020517c:	00002097          	auipc	ra,0x2
    80205180:	dc4080e7          	jalr	-572(ra) # 80206f40 <ename>
    80205184:	84aa                	mv	s1,a0
    80205186:	1e050f63          	beqz	a0,80205384 <sys_rename+0x252>
    8020518a:	ec840593          	addi	a1,s0,-312
    8020518e:	dc040513          	addi	a0,s0,-576
    80205192:	00002097          	auipc	ra,0x2
    80205196:	dcc080e7          	jalr	-564(ra) # 80206f5e <enameparent>
    8020519a:	892a                	mv	s2,a0
    8020519c:	c949                	beqz	a0,8020522e <sys_rename+0xfc>
    8020519e:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    802051a2:	ec840513          	addi	a0,s0,-312
    802051a6:	00001097          	auipc	ra,0x1
    802051aa:	e62080e7          	jalr	-414(ra) # 80206008 <formatname>
    802051ae:	89aa                	mv	s3,a0
    802051b0:	1c050463          	beqz	a0,80205378 <sys_rename+0x246>
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
    802051b4:	1d248563          	beq	s1,s2,8020537e <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    802051b8:	87ca                	mv	a5,s2
    802051ba:	1207b783          	ld	a5,288(a5)
    802051be:	c791                	beqz	a5,802051ca <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    802051c0:	fef49de3          	bne	s1,a5,802051ba <sys_rename+0x88>
    802051c4:	39813983          	ld	s3,920(sp)
    802051c8:	a09d                	j	8020522e <sys_rename+0xfc>
    802051ca:	39413823          	sd	s4,912(sp)
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    802051ce:	8526                	mv	a0,s1
    802051d0:	00001097          	auipc	ra,0x1
    802051d4:	530080e7          	jalr	1328(ra) # 80206700 <elock>
  srclock = 1;
  elock(pdst);
    802051d8:	854a                	mv	a0,s2
    802051da:	00001097          	auipc	ra,0x1
    802051de:	526080e7          	jalr	1318(ra) # 80206700 <elock>
  dst = dirlookup(pdst, name, &off);
    802051e2:	dbc40613          	addi	a2,s0,-580
    802051e6:	85ce                	mv	a1,s3
    802051e8:	854a                	mv	a0,s2
    802051ea:	00002097          	auipc	ra,0x2
    802051ee:	8f8080e7          	jalr	-1800(ra) # 80206ae2 <dirlookup>
    802051f2:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    802051f4:	cd4d                	beqz	a0,802052ae <sys_rename+0x17c>
    eunlock(pdst);
    802051f6:	854a                	mv	a0,s2
    802051f8:	00001097          	auipc	ra,0x1
    802051fc:	53e080e7          	jalr	1342(ra) # 80206736 <eunlock>
    if (src == dst) {
    80205200:	01448963          	beq	s1,s4,80205212 <sys_rename+0xe0>
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205204:	1004c783          	lbu	a5,256(s1)
    80205208:	100a4703          	lbu	a4,256(s4)
    8020520c:	8ff9                	and	a5,a5,a4
    8020520e:	8bc1                	andi	a5,a5,16
    80205210:	ebb9                	bnez	a5,80205266 <sys_rename+0x134>

  return 0;

fail:
  if (srclock)
    eunlock(src);
    80205212:	8526                	mv	a0,s1
    80205214:	00001097          	auipc	ra,0x1
    80205218:	522080e7          	jalr	1314(ra) # 80206736 <eunlock>
  if (dst)
    eput(dst);
    8020521c:	8552                	mv	a0,s4
    8020521e:	00001097          	auipc	ra,0x1
    80205222:	566080e7          	jalr	1382(ra) # 80206784 <eput>
    80205226:	39813983          	ld	s3,920(sp)
    8020522a:	39013a03          	ld	s4,912(sp)
  if (pdst)
    8020522e:	00090763          	beqz	s2,8020523c <sys_rename+0x10a>
    eput(pdst);
    80205232:	854a                	mv	a0,s2
    80205234:	00001097          	auipc	ra,0x1
    80205238:	550080e7          	jalr	1360(ra) # 80206784 <eput>
  if (src)
    eput(src);
  return -1;
    8020523c:	57fd                	li	a5,-1
  if (src)
    8020523e:	14048563          	beqz	s1,80205388 <sys_rename+0x256>
    eput(src);
    80205242:	8526                	mv	a0,s1
    80205244:	00001097          	auipc	ra,0x1
    80205248:	540080e7          	jalr	1344(ra) # 80206784 <eput>
  return -1;
    8020524c:	57fd                	li	a5,-1
    8020524e:	3a813483          	ld	s1,936(sp)
    80205252:	3a013903          	ld	s2,928(sp)
}
    80205256:	853e                	mv	a0,a5
    80205258:	3b813083          	ld	ra,952(sp)
    8020525c:	3b013403          	ld	s0,944(sp)
    80205260:	3c010113          	addi	sp,sp,960
    80205264:	8082                	ret
      elock(dst);
    80205266:	8552                	mv	a0,s4
    80205268:	00001097          	auipc	ra,0x1
    8020526c:	498080e7          	jalr	1176(ra) # 80206700 <elock>
  ep.valid = 0;
    80205270:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80205274:	c4c40693          	addi	a3,s0,-948
    80205278:	04000613          	li	a2,64
    8020527c:	c5040593          	addi	a1,s0,-944
    80205280:	8552                	mv	a0,s4
    80205282:	00001097          	auipc	ra,0x1
    80205286:	686080e7          	jalr	1670(ra) # 80206908 <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    8020528a:	57fd                	li	a5,-1
    8020528c:	0ef51063          	bne	a0,a5,8020536c <sys_rename+0x23a>
      elock(pdst);
    80205290:	854a                	mv	a0,s2
    80205292:	00001097          	auipc	ra,0x1
    80205296:	46e080e7          	jalr	1134(ra) # 80206700 <elock>
    eremove(dst);
    8020529a:	8552                	mv	a0,s4
    8020529c:	00001097          	auipc	ra,0x1
    802052a0:	330080e7          	jalr	816(ra) # 802065cc <eremove>
    eunlock(dst);
    802052a4:	8552                	mv	a0,s4
    802052a6:	00001097          	auipc	ra,0x1
    802052aa:	490080e7          	jalr	1168(ra) # 80206736 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    802052ae:	0ff00613          	li	a2,255
    802052b2:	85ce                	mv	a1,s3
    802052b4:	8526                	mv	a0,s1
    802052b6:	ffffb097          	auipc	ra,0xffffb
    802052ba:	530080e7          	jalr	1328(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    802052be:	dbc42603          	lw	a2,-580(s0)
    802052c2:	85a6                	mv	a1,s1
    802052c4:	854a                	mv	a0,s2
    802052c6:	00001097          	auipc	ra,0x1
    802052ca:	e02080e7          	jalr	-510(ra) # 802060c8 <emake>
  if (src->parent != pdst) {
    802052ce:	1204b783          	ld	a5,288(s1)
    802052d2:	01278d63          	beq	a5,s2,802052ec <sys_rename+0x1ba>
    eunlock(pdst);
    802052d6:	854a                	mv	a0,s2
    802052d8:	00001097          	auipc	ra,0x1
    802052dc:	45e080e7          	jalr	1118(ra) # 80206736 <eunlock>
    elock(src->parent);
    802052e0:	1204b503          	ld	a0,288(s1)
    802052e4:	00001097          	auipc	ra,0x1
    802052e8:	41c080e7          	jalr	1052(ra) # 80206700 <elock>
  eremove(src);
    802052ec:	8526                	mv	a0,s1
    802052ee:	00001097          	auipc	ra,0x1
    802052f2:	2de080e7          	jalr	734(ra) # 802065cc <eremove>
  eunlock(src->parent);
    802052f6:	1204b503          	ld	a0,288(s1)
    802052fa:	00001097          	auipc	ra,0x1
    802052fe:	43c080e7          	jalr	1084(ra) # 80206736 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205302:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205306:	854a                	mv	a0,s2
    80205308:	00001097          	auipc	ra,0x1
    8020530c:	19a080e7          	jalr	410(ra) # 802064a2 <edup>
    80205310:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205314:	dbc42783          	lw	a5,-580(s0)
    80205318:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    8020531c:	4785                	li	a5,1
    8020531e:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205322:	8526                	mv	a0,s1
    80205324:	00001097          	auipc	ra,0x1
    80205328:	412080e7          	jalr	1042(ra) # 80206736 <eunlock>
  eput(psrc);
    8020532c:	854e                	mv	a0,s3
    8020532e:	00001097          	auipc	ra,0x1
    80205332:	456080e7          	jalr	1110(ra) # 80206784 <eput>
  if (dst) {
    80205336:	000a0763          	beqz	s4,80205344 <sys_rename+0x212>
    eput(dst);
    8020533a:	8552                	mv	a0,s4
    8020533c:	00001097          	auipc	ra,0x1
    80205340:	448080e7          	jalr	1096(ra) # 80206784 <eput>
  eput(pdst);
    80205344:	854a                	mv	a0,s2
    80205346:	00001097          	auipc	ra,0x1
    8020534a:	43e080e7          	jalr	1086(ra) # 80206784 <eput>
  eput(src);
    8020534e:	8526                	mv	a0,s1
    80205350:	00001097          	auipc	ra,0x1
    80205354:	434080e7          	jalr	1076(ra) # 80206784 <eput>
  return 0;
    80205358:	4781                	li	a5,0
    8020535a:	3a813483          	ld	s1,936(sp)
    8020535e:	3a013903          	ld	s2,928(sp)
    80205362:	39813983          	ld	s3,920(sp)
    80205366:	39013a03          	ld	s4,912(sp)
    8020536a:	b5f5                	j	80205256 <sys_rename+0x124>
        eunlock(dst);
    8020536c:	8552                	mv	a0,s4
    8020536e:	00001097          	auipc	ra,0x1
    80205372:	3c8080e7          	jalr	968(ra) # 80206736 <eunlock>
        goto fail;
    80205376:	bd71                	j	80205212 <sys_rename+0xe0>
    80205378:	39813983          	ld	s3,920(sp)
    8020537c:	bd4d                	j	8020522e <sys_rename+0xfc>
    8020537e:	39813983          	ld	s3,920(sp)
    80205382:	b575                	j	8020522e <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205384:	892a                	mv	s2,a0
  if (dst)
    80205386:	b565                	j	8020522e <sys_rename+0xfc>
    80205388:	3a813483          	ld	s1,936(sp)
    8020538c:	3a013903          	ld	s2,928(sp)
    80205390:	b5d9                	j	80205256 <sys_rename+0x124>

0000000080205392 <sys_shutdown>:

uint64 sys_shutdown() {
    80205392:	1141                	addi	sp,sp,-16
    80205394:	e422                	sd	s0,8(sp)
    80205396:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205398:	4501                	li	a0,0
    8020539a:	4581                	li	a1,0
    8020539c:	4601                	li	a2,0
    8020539e:	4681                	li	a3,0
    802053a0:	48a1                	li	a7,8
    802053a2:	00000073          	ecall
    sbi_shutdown();
    return 0;
    802053a6:	4501                	li	a0,0
    802053a8:	6422                	ld	s0,8(sp)
    802053aa:	0141                	addi	sp,sp,16
    802053ac:	8082                	ret
	...

00000000802053b0 <kernelvec>:
    802053b0:	7111                	addi	sp,sp,-256
    802053b2:	e006                	sd	ra,0(sp)
    802053b4:	e40a                	sd	sp,8(sp)
    802053b6:	e80e                	sd	gp,16(sp)
    802053b8:	ec12                	sd	tp,24(sp)
    802053ba:	f016                	sd	t0,32(sp)
    802053bc:	f41a                	sd	t1,40(sp)
    802053be:	f81e                	sd	t2,48(sp)
    802053c0:	fc22                	sd	s0,56(sp)
    802053c2:	e0a6                	sd	s1,64(sp)
    802053c4:	e4aa                	sd	a0,72(sp)
    802053c6:	e8ae                	sd	a1,80(sp)
    802053c8:	ecb2                	sd	a2,88(sp)
    802053ca:	f0b6                	sd	a3,96(sp)
    802053cc:	f4ba                	sd	a4,104(sp)
    802053ce:	f8be                	sd	a5,112(sp)
    802053d0:	fcc2                	sd	a6,120(sp)
    802053d2:	e146                	sd	a7,128(sp)
    802053d4:	e54a                	sd	s2,136(sp)
    802053d6:	e94e                	sd	s3,144(sp)
    802053d8:	ed52                	sd	s4,152(sp)
    802053da:	f156                	sd	s5,160(sp)
    802053dc:	f55a                	sd	s6,168(sp)
    802053de:	f95e                	sd	s7,176(sp)
    802053e0:	fd62                	sd	s8,184(sp)
    802053e2:	e1e6                	sd	s9,192(sp)
    802053e4:	e5ea                	sd	s10,200(sp)
    802053e6:	e9ee                	sd	s11,208(sp)
    802053e8:	edf2                	sd	t3,216(sp)
    802053ea:	f1f6                	sd	t4,224(sp)
    802053ec:	f5fa                	sd	t5,232(sp)
    802053ee:	f9fe                	sd	t6,240(sp)
    802053f0:	f02fd0ef          	jal	80202af2 <kerneltrap>
    802053f4:	6082                	ld	ra,0(sp)
    802053f6:	6122                	ld	sp,8(sp)
    802053f8:	61c2                	ld	gp,16(sp)
    802053fa:	7282                	ld	t0,32(sp)
    802053fc:	7322                	ld	t1,40(sp)
    802053fe:	73c2                	ld	t2,48(sp)
    80205400:	7462                	ld	s0,56(sp)
    80205402:	6486                	ld	s1,64(sp)
    80205404:	6526                	ld	a0,72(sp)
    80205406:	65c6                	ld	a1,80(sp)
    80205408:	6666                	ld	a2,88(sp)
    8020540a:	7686                	ld	a3,96(sp)
    8020540c:	7726                	ld	a4,104(sp)
    8020540e:	77c6                	ld	a5,112(sp)
    80205410:	7866                	ld	a6,120(sp)
    80205412:	688a                	ld	a7,128(sp)
    80205414:	692a                	ld	s2,136(sp)
    80205416:	69ca                	ld	s3,144(sp)
    80205418:	6a6a                	ld	s4,152(sp)
    8020541a:	7a8a                	ld	s5,160(sp)
    8020541c:	7b2a                	ld	s6,168(sp)
    8020541e:	7bca                	ld	s7,176(sp)
    80205420:	7c6a                	ld	s8,184(sp)
    80205422:	6c8e                	ld	s9,192(sp)
    80205424:	6d2e                	ld	s10,200(sp)
    80205426:	6dce                	ld	s11,208(sp)
    80205428:	6e6e                	ld	t3,216(sp)
    8020542a:	7e8e                	ld	t4,224(sp)
    8020542c:	7f2e                	ld	t5,232(sp)
    8020542e:	7fce                	ld	t6,240(sp)
    80205430:	6111                	addi	sp,sp,256
    80205432:	10200073          	sret
	...

000000008020543e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020543e:	1141                	addi	sp,sp,-16
    80205440:	e406                	sd	ra,8(sp)
    80205442:	e022                	sd	s0,0(sp)
    80205444:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80205446:	00004597          	auipc	a1,0x4
    8020544a:	72258593          	addi	a1,a1,1826 # 80209b68 <etext+0xb68>
    8020544e:	0001c517          	auipc	a0,0x1c
    80205452:	fba50513          	addi	a0,a0,-70 # 80221408 <tickslock>
    80205456:	ffffb097          	auipc	ra,0xffffb
    8020545a:	254080e7          	jalr	596(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020545e:	60a2                	ld	ra,8(sp)
    80205460:	6402                	ld	s0,0(sp)
    80205462:	0141                	addi	sp,sp,16
    80205464:	8082                	ret

0000000080205466 <set_next_timeout>:

void
set_next_timeout() {
    80205466:	1141                	addi	sp,sp,-16
    80205468:	e422                	sd	s0,8(sp)
    8020546a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020546c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80205470:	001dc7b7          	lui	a5,0x1dc
    80205474:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80205478:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020547a:	4581                	li	a1,0
    8020547c:	4601                	li	a2,0
    8020547e:	4681                	li	a3,0
    80205480:	4881                	li	a7,0
    80205482:	00000073          	ecall
}
    80205486:	6422                	ld	s0,8(sp)
    80205488:	0141                	addi	sp,sp,16
    8020548a:	8082                	ret

000000008020548c <timer_tick>:

void timer_tick() {
    8020548c:	1101                	addi	sp,sp,-32
    8020548e:	ec06                	sd	ra,24(sp)
    80205490:	e822                	sd	s0,16(sp)
    80205492:	e426                	sd	s1,8(sp)
    80205494:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80205496:	0001c497          	auipc	s1,0x1c
    8020549a:	f7248493          	addi	s1,s1,-142 # 80221408 <tickslock>
    8020549e:	8526                	mv	a0,s1
    802054a0:	ffffb097          	auipc	ra,0xffffb
    802054a4:	24e080e7          	jalr	590(ra) # 802006ee <acquire>
    ticks++;
    802054a8:	4c9c                	lw	a5,24(s1)
    802054aa:	2785                	addiw	a5,a5,1
    802054ac:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802054ae:	0001c517          	auipc	a0,0x1c
    802054b2:	f7250513          	addi	a0,a0,-142 # 80221420 <ticks>
    802054b6:	ffffd097          	auipc	ra,0xffffd
    802054ba:	ff4080e7          	jalr	-12(ra) # 802024aa <wakeup>
    release(&tickslock);
    802054be:	8526                	mv	a0,s1
    802054c0:	ffffb097          	auipc	ra,0xffffb
    802054c4:	282080e7          	jalr	642(ra) # 80200742 <release>
    set_next_timeout();
    802054c8:	00000097          	auipc	ra,0x0
    802054cc:	f9e080e7          	jalr	-98(ra) # 80205466 <set_next_timeout>
}
    802054d0:	60e2                	ld	ra,24(sp)
    802054d2:	6442                	ld	s0,16(sp)
    802054d4:	64a2                	ld	s1,8(sp)
    802054d6:	6105                	addi	sp,sp,32
    802054d8:	8082                	ret

00000000802054da <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    802054da:	1141                	addi	sp,sp,-16
    802054dc:	e406                	sd	ra,8(sp)
    802054de:	e022                	sd	s0,0(sp)
    802054e0:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    802054e2:	00002097          	auipc	ra,0x2
    802054e6:	fb4080e7          	jalr	-76(ra) # 80207496 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    802054ea:	60a2                	ld	ra,8(sp)
    802054ec:	6402                	ld	s0,0(sp)
    802054ee:	0141                	addi	sp,sp,16
    802054f0:	8082                	ret

00000000802054f2 <disk_read>:

void disk_read(struct buf *b)
{
    802054f2:	1141                	addi	sp,sp,-16
    802054f4:	e406                	sd	ra,8(sp)
    802054f6:	e022                	sd	s0,0(sp)
    802054f8:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    802054fa:	4581                	li	a1,0
    802054fc:	00002097          	auipc	ra,0x2
    80205500:	128080e7          	jalr	296(ra) # 80207624 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205504:	60a2                	ld	ra,8(sp)
    80205506:	6402                	ld	s0,0(sp)
    80205508:	0141                	addi	sp,sp,16
    8020550a:	8082                	ret

000000008020550c <disk_write>:

void disk_write(struct buf *b)
{
    8020550c:	1141                	addi	sp,sp,-16
    8020550e:	e406                	sd	ra,8(sp)
    80205510:	e022                	sd	s0,0(sp)
    80205512:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80205514:	4585                	li	a1,1
    80205516:	00002097          	auipc	ra,0x2
    8020551a:	10e080e7          	jalr	270(ra) # 80207624 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020551e:	60a2                	ld	ra,8(sp)
    80205520:	6402                	ld	s0,0(sp)
    80205522:	0141                	addi	sp,sp,16
    80205524:	8082                	ret

0000000080205526 <disk_intr>:

void disk_intr(void)
{
    80205526:	1141                	addi	sp,sp,-16
    80205528:	e406                	sd	ra,8(sp)
    8020552a:	e022                	sd	s0,0(sp)
    8020552c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020552e:	00002097          	auipc	ra,0x2
    80205532:	380080e7          	jalr	896(ra) # 802078ae <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80205536:	60a2                	ld	ra,8(sp)
    80205538:	6402                	ld	s0,0(sp)
    8020553a:	0141                	addi	sp,sp,16
    8020553c:	8082                	ret

000000008020553e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020553e:	1101                	addi	sp,sp,-32
    80205540:	ec06                	sd	ra,24(sp)
    80205542:	e822                	sd	s0,16(sp)
    80205544:	e426                	sd	s1,8(sp)
    80205546:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80205548:	100007b7          	lui	a5,0x10000
    8020554c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    8020554e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80205550:	00a7ea63          	bltu	a5,a0,80205564 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205554:	0001c797          	auipc	a5,0x1c
    80205558:	edc7a783          	lw	a5,-292(a5) # 80221430 <fat+0x8>
    8020555c:	2785                	addiw	a5,a5,1
        return 0;
    8020555e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205560:	00a7f863          	bgeu	a5,a0,80205570 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80205564:	8526                	mv	a0,s1
    80205566:	60e2                	ld	ra,24(sp)
    80205568:	6442                	ld	s0,16(sp)
    8020556a:	64a2                	ld	s1,8(sp)
    8020556c:	6105                	addi	sp,sp,32
    8020556e:	8082                	ret
    80205570:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205572:	0025149b          	slliw	s1,a0,0x2
    80205576:	0001c917          	auipc	s2,0x1c
    8020557a:	eb290913          	addi	s2,s2,-334 # 80221428 <fat>
    8020557e:	01095783          	lhu	a5,16(s2)
    80205582:	02f4d7bb          	divuw	a5,s1,a5
    80205586:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    8020558a:	9dbd                	addw	a1,a1,a5
    8020558c:	4501                	li	a0,0
    8020558e:	ffffe097          	auipc	ra,0xffffe
    80205592:	1e0080e7          	jalr	480(ra) # 8020376e <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80205596:	01095783          	lhu	a5,16(s2)
    8020559a:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    8020559e:	1482                	slli	s1,s1,0x20
    802055a0:	9081                	srli	s1,s1,0x20
    802055a2:	009507b3          	add	a5,a0,s1
    802055a6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802055a8:	ffffe097          	auipc	ra,0xffffe
    802055ac:	2f2080e7          	jalr	754(ra) # 8020389a <brelse>
    return next_clus;
    802055b0:	6902                	ld	s2,0(sp)
    802055b2:	bf4d                	j	80205564 <read_fat+0x26>

00000000802055b4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    802055b4:	711d                	addi	sp,sp,-96
    802055b6:	ec86                	sd	ra,88(sp)
    802055b8:	e8a2                	sd	s0,80(sp)
    802055ba:	e4a6                	sd	s1,72(sp)
    802055bc:	e0ca                	sd	s2,64(sp)
    802055be:	fc4e                	sd	s3,56(sp)
    802055c0:	f852                	sd	s4,48(sp)
    802055c2:	f456                	sd	s5,40(sp)
    802055c4:	f05a                	sd	s6,32(sp)
    802055c6:	ec5e                	sd	s7,24(sp)
    802055c8:	e862                	sd	s8,16(sp)
    802055ca:	e466                	sd	s9,8(sp)
    802055cc:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    802055ce:	0001c797          	auipc	a5,0x1c
    802055d2:	e5a78793          	addi	a5,a5,-422 # 80221428 <fat>
    802055d6:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    802055da:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802055de:	539c                	lw	a5,32(a5)
    802055e0:	10078263          	beqz	a5,802056e4 <alloc_clus+0x130>
    802055e4:	0029591b          	srliw	s2,s2,0x2
    802055e8:	0009099b          	sext.w	s3,s2
    802055ec:	4b01                	li	s6,0
        b = bread(dev, sec);
    802055ee:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802055f2:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802055f4:	0001cc97          	auipc	s9,0x1c
    802055f8:	e34c8c93          	addi	s9,s9,-460 # 80221428 <fat>
    802055fc:	a0c9                	j	802056be <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    802055fe:	10000737          	lui	a4,0x10000
    80205602:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80205604:	c398                	sw	a4,0(a5)
                bwrite(b);
    80205606:	8552                	mv	a0,s4
    80205608:	ffffe097          	auipc	ra,0xffffe
    8020560c:	256080e7          	jalr	598(ra) # 8020385e <bwrite>
                brelse(b);
    80205610:	8552                	mv	a0,s4
    80205612:	ffffe097          	auipc	ra,0xffffe
    80205616:	288080e7          	jalr	648(ra) # 8020389a <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020561a:	0369093b          	mulw	s2,s2,s6
    8020561e:	0099093b          	addw	s2,s2,s1
    80205622:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80205626:	0001c717          	auipc	a4,0x1c
    8020562a:	e0270713          	addi	a4,a4,-510 # 80221428 <fat>
    8020562e:	01274783          	lbu	a5,18(a4)
    80205632:	ffe9099b          	addiw	s3,s2,-2
    80205636:	02f989bb          	mulw	s3,s3,a5
    8020563a:	4318                	lw	a4,0(a4)
    8020563c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205640:	c7b1                	beqz	a5,8020568c <alloc_clus+0xd8>
    80205642:	4901                	li	s2,0
    80205644:	0001ca17          	auipc	s4,0x1c
    80205648:	de4a0a13          	addi	s4,s4,-540 # 80221428 <fat>
        b = bread(0, sec++);
    8020564c:	013905bb          	addw	a1,s2,s3
    80205650:	4501                	li	a0,0
    80205652:	ffffe097          	auipc	ra,0xffffe
    80205656:	11c080e7          	jalr	284(ra) # 8020376e <bread>
    8020565a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020565c:	20000613          	li	a2,512
    80205660:	4581                	li	a1,0
    80205662:	05850513          	addi	a0,a0,88
    80205666:	ffffb097          	auipc	ra,0xffffb
    8020566a:	124080e7          	jalr	292(ra) # 8020078a <memset>
        bwrite(b);
    8020566e:	8526                	mv	a0,s1
    80205670:	ffffe097          	auipc	ra,0xffffe
    80205674:	1ee080e7          	jalr	494(ra) # 8020385e <bwrite>
        brelse(b);
    80205678:	8526                	mv	a0,s1
    8020567a:	ffffe097          	auipc	ra,0xffffe
    8020567e:	220080e7          	jalr	544(ra) # 8020389a <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205682:	2905                	addiw	s2,s2,1
    80205684:	012a4783          	lbu	a5,18(s4)
    80205688:	fcf942e3          	blt	s2,a5,8020564c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020568c:	8556                	mv	a0,s5
    8020568e:	60e6                	ld	ra,88(sp)
    80205690:	6446                	ld	s0,80(sp)
    80205692:	64a6                	ld	s1,72(sp)
    80205694:	6906                	ld	s2,64(sp)
    80205696:	79e2                	ld	s3,56(sp)
    80205698:	7a42                	ld	s4,48(sp)
    8020569a:	7aa2                	ld	s5,40(sp)
    8020569c:	7b02                	ld	s6,32(sp)
    8020569e:	6be2                	ld	s7,24(sp)
    802056a0:	6c42                	ld	s8,16(sp)
    802056a2:	6ca2                	ld	s9,8(sp)
    802056a4:	6125                	addi	sp,sp,96
    802056a6:	8082                	ret
        brelse(b);
    802056a8:	8552                	mv	a0,s4
    802056aa:	ffffe097          	auipc	ra,0xffffe
    802056ae:	1f0080e7          	jalr	496(ra) # 8020389a <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802056b2:	2b05                	addiw	s6,s6,1
    802056b4:	2b85                	addiw	s7,s7,1
    802056b6:	020ca783          	lw	a5,32(s9)
    802056ba:	02fb7563          	bgeu	s6,a5,802056e4 <alloc_clus+0x130>
        b = bread(dev, sec);
    802056be:	85de                	mv	a1,s7
    802056c0:	8556                	mv	a0,s5
    802056c2:	ffffe097          	auipc	ra,0xffffe
    802056c6:	0ac080e7          	jalr	172(ra) # 8020376e <bread>
    802056ca:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802056cc:	fc098ee3          	beqz	s3,802056a8 <alloc_clus+0xf4>
    802056d0:	05850793          	addi	a5,a0,88
    802056d4:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    802056d6:	4398                	lw	a4,0(a5)
    802056d8:	d31d                	beqz	a4,802055fe <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802056da:	2485                	addiw	s1,s1,1
    802056dc:	0791                	addi	a5,a5,4
    802056de:	fe999ce3          	bne	s3,s1,802056d6 <alloc_clus+0x122>
    802056e2:	b7d9                	j	802056a8 <alloc_clus+0xf4>
    panic("no clusters");
    802056e4:	00004517          	auipc	a0,0x4
    802056e8:	48c50513          	addi	a0,a0,1164 # 80209b70 <etext+0xb70>
    802056ec:	ffffb097          	auipc	ra,0xffffb
    802056f0:	a58080e7          	jalr	-1448(ra) # 80200144 <panic>

00000000802056f4 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    802056f4:	0001c797          	auipc	a5,0x1c
    802056f8:	d3c7a783          	lw	a5,-708(a5) # 80221430 <fat+0x8>
    802056fc:	2785                	addiw	a5,a5,1
    802056fe:	06a7e963          	bltu	a5,a0,80205770 <write_fat+0x7c>
{
    80205702:	7179                	addi	sp,sp,-48
    80205704:	f406                	sd	ra,40(sp)
    80205706:	f022                	sd	s0,32(sp)
    80205708:	ec26                	sd	s1,24(sp)
    8020570a:	e84a                	sd	s2,16(sp)
    8020570c:	e44e                	sd	s3,8(sp)
    8020570e:	e052                	sd	s4,0(sp)
    80205710:	1800                	addi	s0,sp,48
    80205712:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205714:	0025149b          	slliw	s1,a0,0x2
    80205718:	0001ca17          	auipc	s4,0x1c
    8020571c:	d10a0a13          	addi	s4,s4,-752 # 80221428 <fat>
    80205720:	010a5783          	lhu	a5,16(s4)
    80205724:	02f4d7bb          	divuw	a5,s1,a5
    80205728:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020572c:	9dbd                	addw	a1,a1,a5
    8020572e:	4501                	li	a0,0
    80205730:	ffffe097          	auipc	ra,0xffffe
    80205734:	03e080e7          	jalr	62(ra) # 8020376e <bread>
    80205738:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020573a:	010a5783          	lhu	a5,16(s4)
    8020573e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80205742:	1482                	slli	s1,s1,0x20
    80205744:	9081                	srli	s1,s1,0x20
    80205746:	94aa                	add	s1,s1,a0
    80205748:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020574c:	ffffe097          	auipc	ra,0xffffe
    80205750:	112080e7          	jalr	274(ra) # 8020385e <bwrite>
    brelse(b);
    80205754:	854a                	mv	a0,s2
    80205756:	ffffe097          	auipc	ra,0xffffe
    8020575a:	144080e7          	jalr	324(ra) # 8020389a <brelse>
    return 0;
    8020575e:	4501                	li	a0,0
}
    80205760:	70a2                	ld	ra,40(sp)
    80205762:	7402                	ld	s0,32(sp)
    80205764:	64e2                	ld	s1,24(sp)
    80205766:	6942                	ld	s2,16(sp)
    80205768:	69a2                	ld	s3,8(sp)
    8020576a:	6a02                	ld	s4,0(sp)
    8020576c:	6145                	addi	sp,sp,48
    8020576e:	8082                	ret
        return -1;
    80205770:	557d                	li	a0,-1
}
    80205772:	8082                	ret

0000000080205774 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80205774:	715d                	addi	sp,sp,-80
    80205776:	e486                	sd	ra,72(sp)
    80205778:	e0a2                	sd	s0,64(sp)
    8020577a:	fc26                	sd	s1,56(sp)
    8020577c:	f84a                	sd	s2,48(sp)
    8020577e:	f44e                	sd	s3,40(sp)
    80205780:	f052                	sd	s4,32(sp)
    80205782:	e45e                	sd	s7,8(sp)
    80205784:	0880                	addi	s0,sp,80
    80205786:	84aa                	mv	s1,a0
    80205788:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    8020578a:	0001cb97          	auipc	s7,0x1c
    8020578e:	caabab83          	lw	s7,-854(s7) # 80221434 <fat+0xc>
    80205792:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    80205796:	11052703          	lw	a4,272(a0)
    8020579a:	07377b63          	bgeu	a4,s3,80205810 <reloc_clus+0x9c>
    8020579e:	ec56                	sd	s5,24(sp)
    802057a0:	e85a                	sd	s6,16(sp)
    802057a2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802057a4:	10000ab7          	lui	s5,0x10000
    802057a8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802057aa:	a81d                	j	802057e0 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802057ac:	1144c503          	lbu	a0,276(s1)
    802057b0:	00000097          	auipc	ra,0x0
    802057b4:	e04080e7          	jalr	-508(ra) # 802055b4 <alloc_clus>
    802057b8:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802057bc:	85ca                	mv	a1,s2
    802057be:	10c4a503          	lw	a0,268(s1)
    802057c2:	00000097          	auipc	ra,0x0
    802057c6:	f32080e7          	jalr	-206(ra) # 802056f4 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    802057ca:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    802057ce:	1104a783          	lw	a5,272(s1)
    802057d2:	2785                	addiw	a5,a5,1
    802057d4:	0007871b          	sext.w	a4,a5
    802057d8:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    802057dc:	03377863          	bgeu	a4,s3,8020580c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    802057e0:	10c4a503          	lw	a0,268(s1)
    802057e4:	00000097          	auipc	ra,0x0
    802057e8:	d5a080e7          	jalr	-678(ra) # 8020553e <read_fat>
    802057ec:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    802057f0:	fd2adde3          	bge	s5,s2,802057ca <reloc_clus+0x56>
            if (alloc) {
    802057f4:	fa0b1ce3          	bnez	s6,802057ac <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    802057f8:	1044a783          	lw	a5,260(s1)
    802057fc:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80205800:	1004a823          	sw	zero,272(s1)
                return -1;
    80205804:	557d                	li	a0,-1
    80205806:	6ae2                	ld	s5,24(sp)
    80205808:	6b42                	ld	s6,16(sp)
    8020580a:	a891                	j	8020585e <reloc_clus+0xea>
    8020580c:	6ae2                	ld	s5,24(sp)
    8020580e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80205810:	04e9f163          	bgeu	s3,a4,80205852 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80205814:	1044a783          	lw	a5,260(s1)
    80205818:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    8020581c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80205820:	037a6963          	bltu	s4,s7,80205852 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80205824:	10000937          	lui	s2,0x10000
    80205828:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    8020582a:	10c4a503          	lw	a0,268(s1)
    8020582e:	00000097          	auipc	ra,0x0
    80205832:	d10080e7          	jalr	-752(ra) # 8020553e <read_fat>
    80205836:	2501                	sext.w	a0,a0
    80205838:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    8020583c:	02a96a63          	bltu	s2,a0,80205870 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80205840:	1104a783          	lw	a5,272(s1)
    80205844:	2785                	addiw	a5,a5,1
    80205846:	0007871b          	sext.w	a4,a5
    8020584a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020584e:	fd376ee3          	bltu	a4,s3,8020582a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80205852:	0001c797          	auipc	a5,0x1c
    80205856:	be27a783          	lw	a5,-1054(a5) # 80221434 <fat+0xc>
    8020585a:	02fa753b          	remuw	a0,s4,a5
}
    8020585e:	60a6                	ld	ra,72(sp)
    80205860:	6406                	ld	s0,64(sp)
    80205862:	74e2                	ld	s1,56(sp)
    80205864:	7942                	ld	s2,48(sp)
    80205866:	79a2                	ld	s3,40(sp)
    80205868:	7a02                	ld	s4,32(sp)
    8020586a:	6ba2                	ld	s7,8(sp)
    8020586c:	6161                	addi	sp,sp,80
    8020586e:	8082                	ret
    80205870:	ec56                	sd	s5,24(sp)
    80205872:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80205874:	00004517          	auipc	a0,0x4
    80205878:	30c50513          	addi	a0,a0,780 # 80209b80 <etext+0xb80>
    8020587c:	ffffb097          	auipc	ra,0xffffb
    80205880:	8c8080e7          	jalr	-1848(ra) # 80200144 <panic>

0000000080205884 <rw_clus>:
{
    80205884:	7119                	addi	sp,sp,-128
    80205886:	fc86                	sd	ra,120(sp)
    80205888:	f8a2                	sd	s0,112(sp)
    8020588a:	e0da                	sd	s6,64(sp)
    8020588c:	f862                	sd	s8,48(sp)
    8020588e:	0100                	addi	s0,sp,128
    80205890:	f8c43423          	sd	a2,-120(s0)
    80205894:	8b36                	mv	s6,a3
    80205896:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80205898:	00f706bb          	addw	a3,a4,a5
    8020589c:	0001c797          	auipc	a5,0x1c
    802058a0:	b987a783          	lw	a5,-1128(a5) # 80221434 <fat+0xc>
    802058a4:	04d7ea63          	bltu	a5,a3,802058f8 <rw_clus+0x74>
    802058a8:	ecce                	sd	s3,88(sp)
    802058aa:	e8d2                	sd	s4,80(sp)
    802058ac:	e4d6                	sd	s5,72(sp)
    802058ae:	f466                	sd	s9,40(sp)
    802058b0:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802058b2:	0001c797          	auipc	a5,0x1c
    802058b6:	b7678793          	addi	a5,a5,-1162 # 80221428 <fat>
    802058ba:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802058be:	ffe5099b          	addiw	s3,a0,-2
    802058c2:	0127c603          	lbu	a2,18(a5)
    802058c6:	02c989bb          	mulw	s3,s3,a2
    802058ca:	439c                	lw	a5,0(a5)
    802058cc:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802058d0:	02d757bb          	divuw	a5,a4,a3
    802058d4:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    802058d8:	02d7773b          	remuw	a4,a4,a3
    802058dc:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802058e0:	100c0763          	beqz	s8,802059ee <rw_clus+0x16a>
    802058e4:	f4a6                	sd	s1,104(sp)
    802058e6:	f0ca                	sd	s2,96(sp)
    802058e8:	fc5e                	sd	s7,56(sp)
    802058ea:	f06a                	sd	s10,32(sp)
    802058ec:	ec6e                	sd	s11,24(sp)
    802058ee:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    802058f0:	20000d93          	li	s11,512
        if (bad == -1) {
    802058f4:	5d7d                	li	s10,-1
    802058f6:	a89d                	j	8020596c <rw_clus+0xe8>
    802058f8:	f4a6                	sd	s1,104(sp)
    802058fa:	f0ca                	sd	s2,96(sp)
    802058fc:	ecce                	sd	s3,88(sp)
    802058fe:	e8d2                	sd	s4,80(sp)
    80205900:	e4d6                	sd	s5,72(sp)
    80205902:	fc5e                	sd	s7,56(sp)
    80205904:	f466                	sd	s9,40(sp)
    80205906:	f06a                	sd	s10,32(sp)
    80205908:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020590a:	00004517          	auipc	a0,0x4
    8020590e:	28650513          	addi	a0,a0,646 # 80209b90 <etext+0xb90>
    80205912:	ffffb097          	auipc	ra,0xffffb
    80205916:	832080e7          	jalr	-1998(ra) # 80200144 <panic>
                bwrite(bp);
    8020591a:	854a                	mv	a0,s2
    8020591c:	ffffe097          	auipc	ra,0xffffe
    80205920:	f42080e7          	jalr	-190(ra) # 8020385e <bwrite>
        brelse(bp);
    80205924:	854a                	mv	a0,s2
    80205926:	ffffe097          	auipc	ra,0xffffe
    8020592a:	f74080e7          	jalr	-140(ra) # 8020389a <brelse>
        if (bad == -1) {
    8020592e:	a02d                	j	80205958 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80205930:	05890613          	addi	a2,s2,88
    80205934:	1682                	slli	a3,a3,0x20
    80205936:	9281                	srli	a3,a3,0x20
    80205938:	963a                	add	a2,a2,a4
    8020593a:	85da                	mv	a1,s6
    8020593c:	f8843503          	ld	a0,-120(s0)
    80205940:	ffffd097          	auipc	ra,0xffffd
    80205944:	c44080e7          	jalr	-956(ra) # 80202584 <either_copyout>
    80205948:	8baa                	mv	s7,a0
        brelse(bp);
    8020594a:	854a                	mv	a0,s2
    8020594c:	ffffe097          	auipc	ra,0xffffe
    80205950:	f4e080e7          	jalr	-178(ra) # 8020389a <brelse>
        if (bad == -1) {
    80205954:	09ab8f63          	beq	s7,s10,802059f2 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205958:	01448a3b          	addw	s4,s1,s4
    8020595c:	01548abb          	addw	s5,s1,s5
    80205960:	1482                	slli	s1,s1,0x20
    80205962:	9081                	srli	s1,s1,0x20
    80205964:	9b26                	add	s6,s6,s1
    80205966:	2985                	addiw	s3,s3,1
    80205968:	078a7d63          	bgeu	s4,s8,802059e2 <rw_clus+0x15e>
        bp = bread(0, sec);
    8020596c:	85ce                	mv	a1,s3
    8020596e:	4501                	li	a0,0
    80205970:	ffffe097          	auipc	ra,0xffffe
    80205974:	dfe080e7          	jalr	-514(ra) # 8020376e <bread>
    80205978:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020597a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    8020597e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80205982:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80205986:	86be                	mv	a3,a5
    80205988:	2781                	sext.w	a5,a5
    8020598a:	0006059b          	sext.w	a1,a2
    8020598e:	00f5f363          	bgeu	a1,a5,80205994 <rw_clus+0x110>
    80205992:	86b2                	mv	a3,a2
    80205994:	0006849b          	sext.w	s1,a3
        if (write) {
    80205998:	f80c8ce3          	beqz	s9,80205930 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    8020599c:	05890513          	addi	a0,s2,88
    802059a0:	1682                	slli	a3,a3,0x20
    802059a2:	9281                	srli	a3,a3,0x20
    802059a4:	865a                	mv	a2,s6
    802059a6:	f8843583          	ld	a1,-120(s0)
    802059aa:	953a                	add	a0,a0,a4
    802059ac:	ffffd097          	auipc	ra,0xffffd
    802059b0:	c0e080e7          	jalr	-1010(ra) # 802025ba <either_copyin>
    802059b4:	f7a513e3          	bne	a0,s10,8020591a <rw_clus+0x96>
        brelse(bp);
    802059b8:	854a                	mv	a0,s2
    802059ba:	ffffe097          	auipc	ra,0xffffe
    802059be:	ee0080e7          	jalr	-288(ra) # 8020389a <brelse>
    802059c2:	74a6                	ld	s1,104(sp)
    802059c4:	7906                	ld	s2,96(sp)
    802059c6:	7be2                	ld	s7,56(sp)
    802059c8:	7d02                	ld	s10,32(sp)
    802059ca:	6de2                	ld	s11,24(sp)
}
    802059cc:	8552                	mv	a0,s4
    802059ce:	69e6                	ld	s3,88(sp)
    802059d0:	6a46                	ld	s4,80(sp)
    802059d2:	6aa6                	ld	s5,72(sp)
    802059d4:	7ca2                	ld	s9,40(sp)
    802059d6:	70e6                	ld	ra,120(sp)
    802059d8:	7446                	ld	s0,112(sp)
    802059da:	6b06                	ld	s6,64(sp)
    802059dc:	7c42                	ld	s8,48(sp)
    802059de:	6109                	addi	sp,sp,128
    802059e0:	8082                	ret
    802059e2:	74a6                	ld	s1,104(sp)
    802059e4:	7906                	ld	s2,96(sp)
    802059e6:	7be2                	ld	s7,56(sp)
    802059e8:	7d02                	ld	s10,32(sp)
    802059ea:	6de2                	ld	s11,24(sp)
    802059ec:	b7c5                	j	802059cc <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802059ee:	8a62                	mv	s4,s8
    802059f0:	bff1                	j	802059cc <rw_clus+0x148>
    802059f2:	74a6                	ld	s1,104(sp)
    802059f4:	7906                	ld	s2,96(sp)
    802059f6:	7be2                	ld	s7,56(sp)
    802059f8:	7d02                	ld	s10,32(sp)
    802059fa:	6de2                	ld	s11,24(sp)
    802059fc:	bfc1                	j	802059cc <rw_clus+0x148>

00000000802059fe <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    802059fe:	7139                	addi	sp,sp,-64
    80205a00:	fc06                	sd	ra,56(sp)
    80205a02:	f822                	sd	s0,48(sp)
    80205a04:	f426                	sd	s1,40(sp)
    80205a06:	e852                	sd	s4,16(sp)
    80205a08:	e456                	sd	s5,8(sp)
    80205a0a:	0080                	addi	s0,sp,64
    80205a0c:	8a2a                	mv	s4,a0
    80205a0e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80205a10:	0001c517          	auipc	a0,0x1c
    80205a14:	ba850513          	addi	a0,a0,-1112 # 802215b8 <ecache>
    80205a18:	ffffb097          	auipc	ra,0xffffb
    80205a1c:	cd6080e7          	jalr	-810(ra) # 802006ee <acquire>
    if (name) {
    80205a20:	080a8163          	beqz	s5,80205aa2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205a24:	0001c497          	auipc	s1,0x1c
    80205a28:	b544b483          	ld	s1,-1196(s1) # 80221578 <root+0x128>
    80205a2c:	0001c797          	auipc	a5,0x1c
    80205a30:	a2478793          	addi	a5,a5,-1500 # 80221450 <root>
    80205a34:	06f48763          	beq	s1,a5,80205aa2 <eget+0xa4>
    80205a38:	f04a                	sd	s2,32(sp)
    80205a3a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    80205a3c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205a3e:	89be                	mv	s3,a5
    80205a40:	a029                	j	80205a4a <eget+0x4c>
    80205a42:	1284b483          	ld	s1,296(s1)
    80205a46:	05348c63          	beq	s1,s3,80205a9e <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    80205a4a:	11649783          	lh	a5,278(s1)
    80205a4e:	ff279ae3          	bne	a5,s2,80205a42 <eget+0x44>
    80205a52:	1204b783          	ld	a5,288(s1)
    80205a56:	ff4796e3          	bne	a5,s4,80205a42 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80205a5a:	0ff00613          	li	a2,255
    80205a5e:	85d6                	mv	a1,s5
    80205a60:	8526                	mv	a0,s1
    80205a62:	ffffb097          	auipc	ra,0xffffb
    80205a66:	e00080e7          	jalr	-512(ra) # 80200862 <strncmp>
    80205a6a:	fd61                	bnez	a0,80205a42 <eget+0x44>
                if (ep->ref++ == 0) {
    80205a6c:	1184a783          	lw	a5,280(s1)
    80205a70:	0017871b          	addiw	a4,a5,1
    80205a74:	10e4ac23          	sw	a4,280(s1)
    80205a78:	eb81                	bnez	a5,80205a88 <eget+0x8a>
                    ep->parent->ref++;
    80205a7a:	1204b703          	ld	a4,288(s1)
    80205a7e:	11872783          	lw	a5,280(a4)
    80205a82:	2785                	addiw	a5,a5,1
    80205a84:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80205a88:	0001c517          	auipc	a0,0x1c
    80205a8c:	b3050513          	addi	a0,a0,-1232 # 802215b8 <ecache>
    80205a90:	ffffb097          	auipc	ra,0xffffb
    80205a94:	cb2080e7          	jalr	-846(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80205a98:	7902                	ld	s2,32(sp)
    80205a9a:	69e2                	ld	s3,24(sp)
    80205a9c:	a0a5                	j	80205b04 <eget+0x106>
    80205a9e:	7902                	ld	s2,32(sp)
    80205aa0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205aa2:	0001c497          	auipc	s1,0x1c
    80205aa6:	ade4b483          	ld	s1,-1314(s1) # 80221580 <root+0x130>
    80205aaa:	0001c797          	auipc	a5,0x1c
    80205aae:	9a678793          	addi	a5,a5,-1626 # 80221450 <root>
    80205ab2:	00f48a63          	beq	s1,a5,80205ac6 <eget+0xc8>
    80205ab6:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80205ab8:	1184a783          	lw	a5,280(s1)
    80205abc:	cf99                	beqz	a5,80205ada <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205abe:	1304b483          	ld	s1,304(s1)
    80205ac2:	fee49be3          	bne	s1,a4,80205ab8 <eget+0xba>
    80205ac6:	f04a                	sd	s2,32(sp)
    80205ac8:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80205aca:	00004517          	auipc	a0,0x4
    80205ace:	0de50513          	addi	a0,a0,222 # 80209ba8 <etext+0xba8>
    80205ad2:	ffffa097          	auipc	ra,0xffffa
    80205ad6:	672080e7          	jalr	1650(ra) # 80200144 <panic>
            ep->ref = 1;
    80205ada:	4785                	li	a5,1
    80205adc:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80205ae0:	114a4783          	lbu	a5,276(s4)
    80205ae4:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80205ae8:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80205aec:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80205af0:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80205af4:	0001c517          	auipc	a0,0x1c
    80205af8:	ac450513          	addi	a0,a0,-1340 # 802215b8 <ecache>
    80205afc:	ffffb097          	auipc	ra,0xffffb
    80205b00:	c46080e7          	jalr	-954(ra) # 80200742 <release>
    return 0;
}
    80205b04:	8526                	mv	a0,s1
    80205b06:	70e2                	ld	ra,56(sp)
    80205b08:	7442                	ld	s0,48(sp)
    80205b0a:	74a2                	ld	s1,40(sp)
    80205b0c:	6a42                	ld	s4,16(sp)
    80205b0e:	6aa2                	ld	s5,8(sp)
    80205b10:	6121                	addi	sp,sp,64
    80205b12:	8082                	ret

0000000080205b14 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80205b14:	7139                	addi	sp,sp,-64
    80205b16:	fc06                	sd	ra,56(sp)
    80205b18:	f822                	sd	s0,48(sp)
    80205b1a:	f426                	sd	s1,40(sp)
    80205b1c:	f04a                	sd	s2,32(sp)
    80205b1e:	0080                	addi	s0,sp,64
    80205b20:	84aa                	mv	s1,a0
    80205b22:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80205b24:	00b5c703          	lbu	a4,11(a1)
    80205b28:	47bd                	li	a5,15
    80205b2a:	08f70463          	beq	a4,a5,80205bb2 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80205b2e:	4635                	li	a2,13
    80205b30:	4581                	li	a1,0
    80205b32:	ffffb097          	auipc	ra,0xffffb
    80205b36:	c58080e7          	jalr	-936(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205b3a:	00094703          	lbu	a4,0(s2)
    80205b3e:	02000793          	li	a5,32
    80205b42:	0af70d63          	beq	a4,a5,80205bfc <read_entry_name+0xe8>
    80205b46:	4785                	li	a5,1
    80205b48:	02000613          	li	a2,32
    80205b4c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80205b4e:	00f486b3          	add	a3,s1,a5
    80205b52:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205b56:	0007869b          	sext.w	a3,a5
    80205b5a:	00f90733          	add	a4,s2,a5
    80205b5e:	00074703          	lbu	a4,0(a4)
    80205b62:	00c70563          	beq	a4,a2,80205b6c <read_entry_name+0x58>
    80205b66:	0785                	addi	a5,a5,1
    80205b68:	feb793e3          	bne	a5,a1,80205b4e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    80205b6c:	00894703          	lbu	a4,8(s2)
    80205b70:	02000793          	li	a5,32
    80205b74:	00f70963          	beq	a4,a5,80205b86 <read_entry_name+0x72>
            buffer[i++] = '.';
    80205b78:	00d487b3          	add	a5,s1,a3
    80205b7c:	02e00713          	li	a4,46
    80205b80:	00e78023          	sb	a4,0(a5)
    80205b84:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205b86:	00890793          	addi	a5,s2,8
    80205b8a:	94b6                	add	s1,s1,a3
    80205b8c:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80205b8e:	02000693          	li	a3,32
    80205b92:	0007c703          	lbu	a4,0(a5)
    80205b96:	00d70863          	beq	a4,a3,80205ba6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    80205b9a:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205b9e:	0785                	addi	a5,a5,1
    80205ba0:	0485                	addi	s1,s1,1
    80205ba2:	ff2798e3          	bne	a5,s2,80205b92 <read_entry_name+0x7e>
        }
    }
}
    80205ba6:	70e2                	ld	ra,56(sp)
    80205ba8:	7442                	ld	s0,48(sp)
    80205baa:	74a2                	ld	s1,40(sp)
    80205bac:	7902                	ld	s2,32(sp)
    80205bae:	6121                	addi	sp,sp,64
    80205bb0:	8082                	ret
    80205bb2:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80205bb4:	4629                	li	a2,10
    80205bb6:	0585                	addi	a1,a1,1
    80205bb8:	fc040993          	addi	s3,s0,-64
    80205bbc:	854e                	mv	a0,s3
    80205bbe:	ffffb097          	auipc	ra,0xffffb
    80205bc2:	c28080e7          	jalr	-984(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80205bc6:	4615                	li	a2,5
    80205bc8:	85ce                	mv	a1,s3
    80205bca:	8526                	mv	a0,s1
    80205bcc:	ffffb097          	auipc	ra,0xffffb
    80205bd0:	d96080e7          	jalr	-618(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80205bd4:	4619                	li	a2,6
    80205bd6:	00e90593          	addi	a1,s2,14
    80205bda:	00548513          	addi	a0,s1,5
    80205bde:	ffffb097          	auipc	ra,0xffffb
    80205be2:	d84080e7          	jalr	-636(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80205be6:	4609                	li	a2,2
    80205be8:	01c90593          	addi	a1,s2,28
    80205bec:	00b48513          	addi	a0,s1,11
    80205bf0:	ffffb097          	auipc	ra,0xffffb
    80205bf4:	d72080e7          	jalr	-654(ra) # 80200962 <snstr>
    80205bf8:	69e2                	ld	s3,24(sp)
    80205bfa:	b775                	j	80205ba6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205bfc:	4681                	li	a3,0
    80205bfe:	b7bd                	j	80205b6c <read_entry_name+0x58>

0000000080205c00 <fat32_init>:
{
    80205c00:	7139                	addi	sp,sp,-64
    80205c02:	fc06                	sd	ra,56(sp)
    80205c04:	f822                	sd	s0,48(sp)
    80205c06:	f426                	sd	s1,40(sp)
    80205c08:	f04a                	sd	s2,32(sp)
    80205c0a:	ec4e                	sd	s3,24(sp)
    80205c0c:	e852                	sd	s4,16(sp)
    80205c0e:	e456                	sd	s5,8(sp)
    80205c10:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80205c12:	4581                	li	a1,0
    80205c14:	4501                	li	a0,0
    80205c16:	ffffe097          	auipc	ra,0xffffe
    80205c1a:	b58080e7          	jalr	-1192(ra) # 8020376e <bread>
    80205c1e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80205c20:	4615                	li	a2,5
    80205c22:	00004597          	auipc	a1,0x4
    80205c26:	fa658593          	addi	a1,a1,-90 # 80209bc8 <etext+0xbc8>
    80205c2a:	0aa50513          	addi	a0,a0,170
    80205c2e:	ffffb097          	auipc	ra,0xffffb
    80205c32:	c34080e7          	jalr	-972(ra) # 80200862 <strncmp>
    80205c36:	16051863          	bnez	a0,80205da6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80205c3a:	0001b497          	auipc	s1,0x1b
    80205c3e:	7ee48493          	addi	s1,s1,2030 # 80221428 <fat>
    80205c42:	4609                	li	a2,2
    80205c44:	06390593          	addi	a1,s2,99
    80205c48:	0001b517          	auipc	a0,0x1b
    80205c4c:	7f050513          	addi	a0,a0,2032 # 80221438 <fat+0x10>
    80205c50:	ffffb097          	auipc	ra,0xffffb
    80205c54:	b96080e7          	jalr	-1130(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80205c58:	06594683          	lbu	a3,101(s2)
    80205c5c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80205c60:	06695603          	lhu	a2,102(s2)
    80205c64:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80205c68:	06894703          	lbu	a4,104(s2)
    80205c6c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80205c70:	07492783          	lw	a5,116(s2)
    80205c74:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80205c76:	07892783          	lw	a5,120(s2)
    80205c7a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80205c7c:	07c92583          	lw	a1,124(s2)
    80205c80:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80205c82:	08492503          	lw	a0,132(s2)
    80205c86:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80205c88:	02b7073b          	mulw	a4,a4,a1
    80205c8c:	9f31                	addw	a4,a4,a2
    80205c8e:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80205c90:	9f99                	subw	a5,a5,a4
    80205c92:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80205c94:	02d7d7bb          	divuw	a5,a5,a3
    80205c98:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80205c9a:	0104d783          	lhu	a5,16(s1)
    80205c9e:	02d787bb          	mulw	a5,a5,a3
    80205ca2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80205ca4:	854a                	mv	a0,s2
    80205ca6:	ffffe097          	auipc	ra,0xffffe
    80205caa:	bf4080e7          	jalr	-1036(ra) # 8020389a <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80205cae:	0104d703          	lhu	a4,16(s1)
    80205cb2:	20000793          	li	a5,512
    80205cb6:	10f71063          	bne	a4,a5,80205db6 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80205cba:	00004597          	auipc	a1,0x4
    80205cbe:	f4658593          	addi	a1,a1,-186 # 80209c00 <etext+0xc00>
    80205cc2:	0001c517          	auipc	a0,0x1c
    80205cc6:	8f650513          	addi	a0,a0,-1802 # 802215b8 <ecache>
    80205cca:	ffffb097          	auipc	ra,0xffffb
    80205cce:	9e0080e7          	jalr	-1568(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80205cd2:	0001b497          	auipc	s1,0x1b
    80205cd6:	75648493          	addi	s1,s1,1878 # 80221428 <fat>
    80205cda:	0001b917          	auipc	s2,0x1b
    80205cde:	77690913          	addi	s2,s2,1910 # 80221450 <root>
    80205ce2:	16800613          	li	a2,360
    80205ce6:	4581                	li	a1,0
    80205ce8:	854a                	mv	a0,s2
    80205cea:	ffffb097          	auipc	ra,0xffffb
    80205cee:	aa0080e7          	jalr	-1376(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80205cf2:	00004597          	auipc	a1,0x4
    80205cf6:	f1658593          	addi	a1,a1,-234 # 80209c08 <etext+0xc08>
    80205cfa:	0001c517          	auipc	a0,0x1c
    80205cfe:	88e50513          	addi	a0,a0,-1906 # 80221588 <root+0x138>
    80205d02:	ffffe097          	auipc	ra,0xffffe
    80205d06:	cac080e7          	jalr	-852(ra) # 802039ae <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80205d0a:	47d1                	li	a5,20
    80205d0c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80205d10:	50dc                	lw	a5,36(s1)
    80205d12:	12f4aa23          	sw	a5,308(s1)
    80205d16:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80205d1a:	4785                	li	a5,1
    80205d1c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80205d20:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80205d24:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d28:	0001c497          	auipc	s1,0x1c
    80205d2c:	8a848493          	addi	s1,s1,-1880 # 802215d0 <ecache+0x18>
        de->next = root.next;
    80205d30:	0001b917          	auipc	s2,0x1b
    80205d34:	6f890913          	addi	s2,s2,1784 # 80221428 <fat>
        de->prev = &root;
    80205d38:	0001ba97          	auipc	s5,0x1b
    80205d3c:	718a8a93          	addi	s5,s5,1816 # 80221450 <root>
        initsleeplock(&de->lock, "entry");
    80205d40:	00004a17          	auipc	s4,0x4
    80205d44:	ec8a0a13          	addi	s4,s4,-312 # 80209c08 <etext+0xc08>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d48:	00020997          	auipc	s3,0x20
    80205d4c:	ed898993          	addi	s3,s3,-296 # 80225c20 <cons>
        de->dev = 0;
    80205d50:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80205d54:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80205d58:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80205d5c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80205d60:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80205d64:	15093783          	ld	a5,336(s2)
    80205d68:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80205d6c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80205d70:	85d2                	mv	a1,s4
    80205d72:	13848513          	addi	a0,s1,312
    80205d76:	ffffe097          	auipc	ra,0xffffe
    80205d7a:	c38080e7          	jalr	-968(ra) # 802039ae <initsleeplock>
        root.next->prev = de;
    80205d7e:	15093783          	ld	a5,336(s2)
    80205d82:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80205d86:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d8a:	16848493          	addi	s1,s1,360
    80205d8e:	fd3491e3          	bne	s1,s3,80205d50 <fat32_init+0x150>
}
    80205d92:	4501                	li	a0,0
    80205d94:	70e2                	ld	ra,56(sp)
    80205d96:	7442                	ld	s0,48(sp)
    80205d98:	74a2                	ld	s1,40(sp)
    80205d9a:	7902                	ld	s2,32(sp)
    80205d9c:	69e2                	ld	s3,24(sp)
    80205d9e:	6a42                	ld	s4,16(sp)
    80205da0:	6aa2                	ld	s5,8(sp)
    80205da2:	6121                	addi	sp,sp,64
    80205da4:	8082                	ret
        panic("not FAT32 volume");
    80205da6:	00004517          	auipc	a0,0x4
    80205daa:	e2a50513          	addi	a0,a0,-470 # 80209bd0 <etext+0xbd0>
    80205dae:	ffffa097          	auipc	ra,0xffffa
    80205db2:	396080e7          	jalr	918(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80205db6:	00004517          	auipc	a0,0x4
    80205dba:	e3250513          	addi	a0,a0,-462 # 80209be8 <etext+0xbe8>
    80205dbe:	ffffa097          	auipc	ra,0xffffa
    80205dc2:	386080e7          	jalr	902(ra) # 80200144 <panic>

0000000080205dc6 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205dc6:	10852783          	lw	a5,264(a0)
    80205dca:	10d7e363          	bltu	a5,a3,80205ed0 <eread+0x10a>
{
    80205dce:	711d                	addi	sp,sp,-96
    80205dd0:	ec86                	sd	ra,88(sp)
    80205dd2:	e8a2                	sd	s0,80(sp)
    80205dd4:	e0ca                	sd	s2,64(sp)
    80205dd6:	f852                	sd	s4,48(sp)
    80205dd8:	f456                	sd	s5,40(sp)
    80205dda:	f05a                	sd	s6,32(sp)
    80205ddc:	ec5e                	sd	s7,24(sp)
    80205dde:	1080                	addi	s0,sp,96
    80205de0:	8a2a                	mv	s4,a0
    80205de2:	8bae                	mv	s7,a1
    80205de4:	8ab2                	mv	s5,a2
    80205de6:	8936                	mv	s2,a3
    80205de8:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205dea:	9eb9                	addw	a3,a3,a4
        return 0;
    80205dec:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205dee:	0d26e363          	bltu	a3,s2,80205eb4 <eread+0xee>
    80205df2:	100a4703          	lbu	a4,256(s4)
    80205df6:	8b41                	andi	a4,a4,16
    80205df8:	ef55                	bnez	a4,80205eb4 <eread+0xee>
    80205dfa:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80205dfc:	00d7f463          	bgeu	a5,a3,80205e04 <eread+0x3e>
        n = entry->file_size - off;
    80205e00:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e04:	10ca2703          	lw	a4,268(s4)
    80205e08:	100007b7          	lui	a5,0x10000
    80205e0c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80205e0e:	08e7e863          	bltu	a5,a4,80205e9e <eread+0xd8>
    80205e12:	080b0863          	beqz	s6,80205ea2 <eread+0xdc>
    80205e16:	e4a6                	sd	s1,72(sp)
    80205e18:	e862                	sd	s8,16(sp)
    80205e1a:	e466                	sd	s9,8(sp)
    80205e1c:	e06a                	sd	s10,0(sp)
    80205e1e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e20:	0001bc97          	auipc	s9,0x1b
    80205e24:	608c8c93          	addi	s9,s9,1544 # 80221428 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e28:	8c3e                	mv	s8,a5
    80205e2a:	a82d                	j	80205e64 <eread+0x9e>
        if (n - tot < m) {
    80205e2c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80205e30:	87ea                	mv	a5,s10
    80205e32:	86d6                	mv	a3,s5
    80205e34:	865e                	mv	a2,s7
    80205e36:	4581                	li	a1,0
    80205e38:	10ca2503          	lw	a0,268(s4)
    80205e3c:	00000097          	auipc	ra,0x0
    80205e40:	a48080e7          	jalr	-1464(ra) # 80205884 <rw_clus>
    80205e44:	2501                	sext.w	a0,a0
    80205e46:	06ad1063          	bne	s10,a0,80205ea6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e4a:	013489bb          	addw	s3,s1,s3
    80205e4e:	0124893b          	addw	s2,s1,s2
    80205e52:	1482                	slli	s1,s1,0x20
    80205e54:	9081                	srli	s1,s1,0x20
    80205e56:	9aa6                	add	s5,s5,s1
    80205e58:	10ca2783          	lw	a5,268(s4)
    80205e5c:	06fc6563          	bltu	s8,a5,80205ec6 <eread+0x100>
    80205e60:	0369fa63          	bgeu	s3,s6,80205e94 <eread+0xce>
        reloc_clus(entry, off, 0);
    80205e64:	4601                	li	a2,0
    80205e66:	85ca                	mv	a1,s2
    80205e68:	8552                	mv	a0,s4
    80205e6a:	00000097          	auipc	ra,0x0
    80205e6e:	90a080e7          	jalr	-1782(ra) # 80205774 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e72:	00cca683          	lw	a3,12(s9)
    80205e76:	02d9763b          	remuw	a2,s2,a3
    80205e7a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205e7e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e82:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205e84:	84be                	mv	s1,a5
    80205e86:	2781                	sext.w	a5,a5
    80205e88:	0006861b          	sext.w	a2,a3
    80205e8c:	faf670e3          	bgeu	a2,a5,80205e2c <eread+0x66>
    80205e90:	84b6                	mv	s1,a3
    80205e92:	bf69                	j	80205e2c <eread+0x66>
    80205e94:	64a6                	ld	s1,72(sp)
    80205e96:	6c42                	ld	s8,16(sp)
    80205e98:	6ca2                	ld	s9,8(sp)
    80205e9a:	6d02                	ld	s10,0(sp)
    80205e9c:	a809                	j	80205eae <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e9e:	4981                	li	s3,0
    80205ea0:	a039                	j	80205eae <eread+0xe8>
    80205ea2:	89da                	mv	s3,s6
    80205ea4:	a029                	j	80205eae <eread+0xe8>
    80205ea6:	64a6                	ld	s1,72(sp)
    80205ea8:	6c42                	ld	s8,16(sp)
    80205eaa:	6ca2                	ld	s9,8(sp)
    80205eac:	6d02                	ld	s10,0(sp)
    return tot;
    80205eae:	0009851b          	sext.w	a0,s3
    80205eb2:	79e2                	ld	s3,56(sp)
}
    80205eb4:	60e6                	ld	ra,88(sp)
    80205eb6:	6446                	ld	s0,80(sp)
    80205eb8:	6906                	ld	s2,64(sp)
    80205eba:	7a42                	ld	s4,48(sp)
    80205ebc:	7aa2                	ld	s5,40(sp)
    80205ebe:	7b02                	ld	s6,32(sp)
    80205ec0:	6be2                	ld	s7,24(sp)
    80205ec2:	6125                	addi	sp,sp,96
    80205ec4:	8082                	ret
    80205ec6:	64a6                	ld	s1,72(sp)
    80205ec8:	6c42                	ld	s8,16(sp)
    80205eca:	6ca2                	ld	s9,8(sp)
    80205ecc:	6d02                	ld	s10,0(sp)
    80205ece:	b7c5                	j	80205eae <eread+0xe8>
        return 0;
    80205ed0:	4501                	li	a0,0
}
    80205ed2:	8082                	ret

0000000080205ed4 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205ed4:	10852783          	lw	a5,264(a0)
    80205ed8:	12d7e063          	bltu	a5,a3,80205ff8 <ewrite+0x124>
{
    80205edc:	711d                	addi	sp,sp,-96
    80205ede:	ec86                	sd	ra,88(sp)
    80205ee0:	e8a2                	sd	s0,80(sp)
    80205ee2:	e0ca                	sd	s2,64(sp)
    80205ee4:	f852                	sd	s4,48(sp)
    80205ee6:	f456                	sd	s5,40(sp)
    80205ee8:	f05a                	sd	s6,32(sp)
    80205eea:	ec5e                	sd	s7,24(sp)
    80205eec:	1080                	addi	s0,sp,96
    80205eee:	8aaa                	mv	s5,a0
    80205ef0:	8bae                	mv	s7,a1
    80205ef2:	8a32                	mv	s4,a2
    80205ef4:	8936                	mv	s2,a3
    80205ef6:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205ef8:	00e687bb          	addw	a5,a3,a4
    80205efc:	10d7e063          	bltu	a5,a3,80205ffc <ewrite+0x128>
    80205f00:	02069793          	slli	a5,a3,0x20
    80205f04:	9381                	srli	a5,a5,0x20
    80205f06:	1702                	slli	a4,a4,0x20
    80205f08:	9301                	srli	a4,a4,0x20
    80205f0a:	97ba                	add	a5,a5,a4
    80205f0c:	577d                	li	a4,-1
    80205f0e:	9301                	srli	a4,a4,0x20
    80205f10:	0ef76863          	bltu	a4,a5,80206000 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80205f14:	10054783          	lbu	a5,256(a0)
    80205f18:	8b85                	andi	a5,a5,1
    80205f1a:	e7ed                	bnez	a5,80206004 <ewrite+0x130>
    80205f1c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80205f1e:	10452783          	lw	a5,260(a0)
    80205f22:	cf81                	beqz	a5,80205f3a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f24:	0a0b0963          	beqz	s6,80205fd6 <ewrite+0x102>
    80205f28:	e4a6                	sd	s1,72(sp)
    80205f2a:	e862                	sd	s8,16(sp)
    80205f2c:	e466                	sd	s9,8(sp)
    80205f2e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205f30:	0001bc17          	auipc	s8,0x1b
    80205f34:	4f8c0c13          	addi	s8,s8,1272 # 80221428 <fat>
    80205f38:	a891                	j	80205f8c <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80205f3a:	11454503          	lbu	a0,276(a0)
    80205f3e:	fffff097          	auipc	ra,0xfffff
    80205f42:	676080e7          	jalr	1654(ra) # 802055b4 <alloc_clus>
    80205f46:	2501                	sext.w	a0,a0
    80205f48:	10aaa223          	sw	a0,260(s5)
    80205f4c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80205f50:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80205f54:	4785                	li	a5,1
    80205f56:	10fa8aa3          	sb	a5,277(s5)
    80205f5a:	b7e9                	j	80205f24 <ewrite+0x50>
        if (n - tot < m) {
    80205f5c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80205f60:	87e6                	mv	a5,s9
    80205f62:	86d2                	mv	a3,s4
    80205f64:	865e                	mv	a2,s7
    80205f66:	4585                	li	a1,1
    80205f68:	10caa503          	lw	a0,268(s5)
    80205f6c:	00000097          	auipc	ra,0x0
    80205f70:	918080e7          	jalr	-1768(ra) # 80205884 <rw_clus>
    80205f74:	2501                	sext.w	a0,a0
    80205f76:	04ac9363          	bne	s9,a0,80205fbc <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f7a:	013489bb          	addw	s3,s1,s3
    80205f7e:	0124893b          	addw	s2,s1,s2
    80205f82:	1482                	slli	s1,s1,0x20
    80205f84:	9081                	srli	s1,s1,0x20
    80205f86:	9a26                	add	s4,s4,s1
    80205f88:	0369fa63          	bgeu	s3,s6,80205fbc <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    80205f8c:	4605                	li	a2,1
    80205f8e:	85ca                	mv	a1,s2
    80205f90:	8556                	mv	a0,s5
    80205f92:	fffff097          	auipc	ra,0xfffff
    80205f96:	7e2080e7          	jalr	2018(ra) # 80205774 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205f9a:	00cc2683          	lw	a3,12(s8)
    80205f9e:	02d9763b          	remuw	a2,s2,a3
    80205fa2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205fa6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205faa:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205fac:	84be                	mv	s1,a5
    80205fae:	2781                	sext.w	a5,a5
    80205fb0:	0006861b          	sext.w	a2,a3
    80205fb4:	faf674e3          	bgeu	a2,a5,80205f5c <ewrite+0x88>
    80205fb8:	84b6                	mv	s1,a3
    80205fba:	b74d                	j	80205f5c <ewrite+0x88>
        if(off > entry->file_size) {
    80205fbc:	108aa783          	lw	a5,264(s5)
    80205fc0:	0127fd63          	bgeu	a5,s2,80205fda <ewrite+0x106>
            entry->file_size = off;
    80205fc4:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80205fc8:	4785                	li	a5,1
    80205fca:	10fa8aa3          	sb	a5,277(s5)
    80205fce:	64a6                	ld	s1,72(sp)
    80205fd0:	6c42                	ld	s8,16(sp)
    80205fd2:	6ca2                	ld	s9,8(sp)
    80205fd4:	a031                	j	80205fe0 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205fd6:	89da                	mv	s3,s6
    80205fd8:	a021                	j	80205fe0 <ewrite+0x10c>
    80205fda:	64a6                	ld	s1,72(sp)
    80205fdc:	6c42                	ld	s8,16(sp)
    80205fde:	6ca2                	ld	s9,8(sp)
    return tot;
    80205fe0:	0009851b          	sext.w	a0,s3
    80205fe4:	79e2                	ld	s3,56(sp)
}
    80205fe6:	60e6                	ld	ra,88(sp)
    80205fe8:	6446                	ld	s0,80(sp)
    80205fea:	6906                	ld	s2,64(sp)
    80205fec:	7a42                	ld	s4,48(sp)
    80205fee:	7aa2                	ld	s5,40(sp)
    80205ff0:	7b02                	ld	s6,32(sp)
    80205ff2:	6be2                	ld	s7,24(sp)
    80205ff4:	6125                	addi	sp,sp,96
    80205ff6:	8082                	ret
        return -1;
    80205ff8:	557d                	li	a0,-1
}
    80205ffa:	8082                	ret
        return -1;
    80205ffc:	557d                	li	a0,-1
    80205ffe:	b7e5                	j	80205fe6 <ewrite+0x112>
    80206000:	557d                	li	a0,-1
    80206002:	b7d5                	j	80205fe6 <ewrite+0x112>
    80206004:	557d                	li	a0,-1
    80206006:	b7c5                	j	80205fe6 <ewrite+0x112>

0000000080206008 <formatname>:
{
    80206008:	7179                	addi	sp,sp,-48
    8020600a:	f406                	sd	ra,40(sp)
    8020600c:	f022                	sd	s0,32(sp)
    8020600e:	ec26                	sd	s1,24(sp)
    80206010:	e84a                	sd	s2,16(sp)
    80206012:	1800                	addi	s0,sp,48
    80206014:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80206016:	02000793          	li	a5,32
    8020601a:	02e00713          	li	a4,46
    8020601e:	a011                	j	80206022 <formatname+0x1a>
    80206020:	0485                	addi	s1,s1,1
    80206022:	0004c583          	lbu	a1,0(s1)
    80206026:	fef58de3          	beq	a1,a5,80206020 <formatname+0x18>
    8020602a:	fee58be3          	beq	a1,a4,80206020 <formatname+0x18>
    for (p = name; *p; p++) {
    8020602e:	c5a9                	beqz	a1,80206078 <formatname+0x70>
    80206030:	e44e                	sd	s3,8(sp)
    80206032:	e052                	sd	s4,0(sp)
    80206034:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80206036:	49fd                	li	s3,31
    80206038:	00009a17          	auipc	s4,0x9
    8020603c:	db8a0a13          	addi	s4,s4,-584 # 8020edf0 <illegal.1>
    80206040:	04b9f063          	bgeu	s3,a1,80206080 <formatname+0x78>
    80206044:	8552                	mv	a0,s4
    80206046:	ffffb097          	auipc	ra,0xffffb
    8020604a:	99a080e7          	jalr	-1638(ra) # 802009e0 <strchr>
    8020604e:	e131                	bnez	a0,80206092 <formatname+0x8a>
    for (p = name; *p; p++) {
    80206050:	0905                	addi	s2,s2,1
    80206052:	00094583          	lbu	a1,0(s2)
    80206056:	f5ed                	bnez	a1,80206040 <formatname+0x38>
    80206058:	69a2                	ld	s3,8(sp)
    8020605a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    8020605c:	02000713          	li	a4,32
    80206060:	86ca                	mv	a3,s2
    while (p-- > name) {
    80206062:	0124fd63          	bgeu	s1,s2,8020607c <formatname+0x74>
        if (*p != ' ') {
    80206066:	197d                	addi	s2,s2,-1
    80206068:	00094783          	lbu	a5,0(s2)
    8020606c:	fee78ae3          	beq	a5,a4,80206060 <formatname+0x58>
            p[1] = '\0';
    80206070:	00068023          	sb	zero,0(a3)
    return name;
    80206074:	8526                	mv	a0,s1
            break;
    80206076:	a801                	j	80206086 <formatname+0x7e>
    for (p = name; *p; p++) {
    80206078:	8926                	mv	s2,s1
    8020607a:	b7cd                	j	8020605c <formatname+0x54>
    return name;
    8020607c:	8526                	mv	a0,s1
    8020607e:	a021                	j	80206086 <formatname+0x7e>
            return 0;
    80206080:	4501                	li	a0,0
    80206082:	69a2                	ld	s3,8(sp)
    80206084:	6a02                	ld	s4,0(sp)
}
    80206086:	70a2                	ld	ra,40(sp)
    80206088:	7402                	ld	s0,32(sp)
    8020608a:	64e2                	ld	s1,24(sp)
    8020608c:	6942                	ld	s2,16(sp)
    8020608e:	6145                	addi	sp,sp,48
    80206090:	8082                	ret
            return 0;
    80206092:	4501                	li	a0,0
    80206094:	69a2                	ld	s3,8(sp)
    80206096:	6a02                	ld	s4,0(sp)
    80206098:	b7fd                	j	80206086 <formatname+0x7e>

000000008020609a <cal_checksum>:
{
    8020609a:	1141                	addi	sp,sp,-16
    8020609c:	e422                	sd	s0,8(sp)
    8020609e:	0800                	addi	s0,sp,16
    802060a0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802060a2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    802060a6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    802060a8:	0015579b          	srliw	a5,a0,0x1
    802060ac:	0075151b          	slliw	a0,a0,0x7
    802060b0:	8fc9                	or	a5,a5,a0
    802060b2:	0705                	addi	a4,a4,1
    802060b4:	fff74683          	lbu	a3,-1(a4)
    802060b8:	97b6                	add	a5,a5,a3
    802060ba:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802060be:	fee615e3          	bne	a2,a4,802060a8 <cal_checksum+0xe>
}
    802060c2:	6422                	ld	s0,8(sp)
    802060c4:	0141                	addi	sp,sp,16
    802060c6:	8082                	ret

00000000802060c8 <emake>:
{
    802060c8:	7131                	addi	sp,sp,-192
    802060ca:	fd06                	sd	ra,184(sp)
    802060cc:	f922                	sd	s0,176(sp)
    802060ce:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    802060d0:	10054783          	lbu	a5,256(a0)
    802060d4:	8bc1                	andi	a5,a5,16
    802060d6:	cfc9                	beqz	a5,80206170 <emake+0xa8>
    802060d8:	e952                	sd	s4,144(sp)
    802060da:	f8e2                	sd	s8,112(sp)
    802060dc:	f4e6                	sd	s9,104(sp)
    802060de:	8a2a                	mv	s4,a0
    802060e0:	8cae                	mv	s9,a1
    802060e2:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    802060e4:	01f67793          	andi	a5,a2,31
    802060e8:	e7dd                	bnez	a5,80206196 <emake+0xce>
    memset(&de, 0, sizeof(de));
    802060ea:	02000613          	li	a2,32
    802060ee:	4581                	li	a1,0
    802060f0:	f7040513          	addi	a0,s0,-144
    802060f4:	ffffa097          	auipc	ra,0xffffa
    802060f8:	696080e7          	jalr	1686(ra) # 8020078a <memset>
    if (off <= 32) {
    802060fc:	02000793          	li	a5,32
    80206100:	0d87e763          	bltu	a5,s8,802061ce <emake+0x106>
        if (off == 0) {
    80206104:	0a0c1963          	bnez	s8,802061b6 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80206108:	462d                	li	a2,11
    8020610a:	00004597          	auipc	a1,0x4
    8020610e:	b2e58593          	addi	a1,a1,-1234 # 80209c38 <etext+0xc38>
    80206112:	f7040513          	addi	a0,s0,-144
    80206116:	ffffa097          	auipc	ra,0xffffa
    8020611a:	782080e7          	jalr	1922(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    8020611e:	47c1                	li	a5,16
    80206120:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80206124:	104ca783          	lw	a5,260(s9)
    80206128:	0107d71b          	srliw	a4,a5,0x10
    8020612c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80206130:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80206134:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206138:	4605                	li	a2,1
    8020613a:	85e2                	mv	a1,s8
    8020613c:	8552                	mv	a0,s4
    8020613e:	fffff097          	auipc	ra,0xfffff
    80206142:	636080e7          	jalr	1590(ra) # 80205774 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206146:	02000793          	li	a5,32
    8020614a:	0005071b          	sext.w	a4,a0
    8020614e:	f7040693          	addi	a3,s0,-144
    80206152:	4601                	li	a2,0
    80206154:	4585                	li	a1,1
    80206156:	10ca2503          	lw	a0,268(s4)
    8020615a:	fffff097          	auipc	ra,0xfffff
    8020615e:	72a080e7          	jalr	1834(ra) # 80205884 <rw_clus>
    80206162:	6a4a                	ld	s4,144(sp)
    80206164:	7c46                	ld	s8,112(sp)
    80206166:	7ca6                	ld	s9,104(sp)
}
    80206168:	70ea                	ld	ra,184(sp)
    8020616a:	744a                	ld	s0,176(sp)
    8020616c:	6129                	addi	sp,sp,192
    8020616e:	8082                	ret
    80206170:	f526                	sd	s1,168(sp)
    80206172:	f14a                	sd	s2,160(sp)
    80206174:	ed4e                	sd	s3,152(sp)
    80206176:	e952                	sd	s4,144(sp)
    80206178:	e556                	sd	s5,136(sp)
    8020617a:	e15a                	sd	s6,128(sp)
    8020617c:	fcde                	sd	s7,120(sp)
    8020617e:	f8e2                	sd	s8,112(sp)
    80206180:	f4e6                	sd	s9,104(sp)
    80206182:	f0ea                	sd	s10,96(sp)
    80206184:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80206186:	00004517          	auipc	a0,0x4
    8020618a:	a8a50513          	addi	a0,a0,-1398 # 80209c10 <etext+0xc10>
    8020618e:	ffffa097          	auipc	ra,0xffffa
    80206192:	fb6080e7          	jalr	-74(ra) # 80200144 <panic>
    80206196:	f526                	sd	s1,168(sp)
    80206198:	f14a                	sd	s2,160(sp)
    8020619a:	ed4e                	sd	s3,152(sp)
    8020619c:	e556                	sd	s5,136(sp)
    8020619e:	e15a                	sd	s6,128(sp)
    802061a0:	fcde                	sd	s7,120(sp)
    802061a2:	f0ea                	sd	s10,96(sp)
    802061a4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    802061a6:	00004517          	auipc	a0,0x4
    802061aa:	a7a50513          	addi	a0,a0,-1414 # 80209c20 <etext+0xc20>
    802061ae:	ffffa097          	auipc	ra,0xffffa
    802061b2:	f96080e7          	jalr	-106(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    802061b6:	462d                	li	a2,11
    802061b8:	00004597          	auipc	a1,0x4
    802061bc:	a9058593          	addi	a1,a1,-1392 # 80209c48 <etext+0xc48>
    802061c0:	f7040513          	addi	a0,s0,-144
    802061c4:	ffffa097          	auipc	ra,0xffffa
    802061c8:	6d4080e7          	jalr	1748(ra) # 80200898 <strncpy>
    802061cc:	bf89                	j	8020611e <emake+0x56>
    802061ce:	f526                	sd	s1,168(sp)
    802061d0:	f14a                	sd	s2,160(sp)
    802061d2:	ed4e                	sd	s3,152(sp)
    802061d4:	e556                	sd	s5,136(sp)
    802061d6:	e15a                	sd	s6,128(sp)
    802061d8:	fcde                	sd	s7,120(sp)
    802061da:	f0ea                	sd	s10,96(sp)
    802061dc:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    802061de:	84e6                	mv	s1,s9
    802061e0:	8566                	mv	a0,s9
    802061e2:	ffffa097          	auipc	ra,0xffffa
    802061e6:	724080e7          	jalr	1828(ra) # 80200906 <strlen>
    802061ea:	f4a43c23          	sd	a0,-168(s0)
    802061ee:	00c5071b          	addiw	a4,a0,12
    802061f2:	47b5                	li	a5,13
    802061f4:	02f747bb          	divw	a5,a4,a5
    802061f8:	f4f42823          	sw	a5,-176(s0)
    802061fc:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80206200:	4631                	li	a2,12
    80206202:	4581                	li	a1,0
    80206204:	f6040513          	addi	a0,s0,-160
    80206208:	ffffa097          	auipc	ra,0xffffa
    8020620c:	582080e7          	jalr	1410(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206210:	8566                	mv	a0,s9
    80206212:	ffffa097          	auipc	ra,0xffffa
    80206216:	6f4080e7          	jalr	1780(ra) # 80200906 <strlen>
    8020621a:	fff5079b          	addiw	a5,a0,-1
    8020621e:	0207cd63          	bltz	a5,80206258 <emake+0x190>
    80206222:	97e6                	add	a5,a5,s9
    80206224:	ffec8693          	addi	a3,s9,-2
    80206228:	96aa                	add	a3,a3,a0
    8020622a:	fff5071b          	addiw	a4,a0,-1
    8020622e:	1702                	slli	a4,a4,0x20
    80206230:	9301                	srli	a4,a4,0x20
    80206232:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80206234:	02e00613          	li	a2,46
    80206238:	89be                	mv	s3,a5
    8020623a:	0007c703          	lbu	a4,0(a5)
    8020623e:	00c70663          	beq	a4,a2,8020624a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206242:	17fd                	addi	a5,a5,-1
    80206244:	fed79ae3          	bne	a5,a3,80206238 <emake+0x170>
    char c, *p = name;
    80206248:	89e6                	mv	s3,s9
                c = '_';
    8020624a:	4901                	li	s2,0
        if (i == 8 && p) {
    8020624c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    8020624e:	02000b93          	li	s7,32
        if (c == '.') {
    80206252:	02e00d93          	li	s11,46
    80206256:	a8e5                	j	8020634e <emake+0x286>
    char c, *p = name;
    80206258:	89e6                	mv	s3,s9
    8020625a:	bfc5                	j	8020624a <emake+0x182>
        if (i == 8 && p) {
    8020625c:	10098063          	beqz	s3,8020635c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80206260:	0985                	addi	s3,s3,1
    80206262:	0959f763          	bgeu	s3,s5,802062f0 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80206266:	f6040793          	addi	a5,s0,-160
    8020626a:	97ca                	add	a5,a5,s2
    8020626c:	f6140713          	addi	a4,s0,-159
    80206270:	974a                	add	a4,a4,s2
    80206272:	46a9                	li	a3,10
    80206274:	412686bb          	subw	a3,a3,s2
    80206278:	1682                	slli	a3,a3,0x20
    8020627a:	9281                	srli	a3,a3,0x20
    8020627c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    8020627e:	02000693          	li	a3,32
    80206282:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80206286:	0785                	addi	a5,a5,1
    80206288:	fee79de3          	bne	a5,a4,80206282 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    8020628c:	f6040513          	addi	a0,s0,-160
    80206290:	00000097          	auipc	ra,0x0
    80206294:	e0a080e7          	jalr	-502(ra) # 8020609a <cal_checksum>
    80206298:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    8020629c:	47bd                	li	a5,15
    8020629e:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    802062a2:	f5843783          	ld	a5,-168(s0)
    802062a6:	14f05763          	blez	a5,802063f4 <emake+0x32c>
    802062aa:	f5042783          	lw	a5,-176(s0)
    802062ae:	37fd                	addiw	a5,a5,-1
    802062b0:	f4f42223          	sw	a5,-188(s0)
    802062b4:	00179a9b          	slliw	s5,a5,0x1
    802062b8:	00fa8abb          	addw	s5,s5,a5
    802062bc:	002a9a9b          	slliw	s5,s5,0x2
    802062c0:	00fa8abb          	addw	s5,s5,a5
    802062c4:	9ae6                	add	s5,s5,s9
    802062c6:	89ea                	mv	s3,s10
    802062c8:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802062ca:	4b05                	li	s6,1
            int end = 0;
    802062cc:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    802062ce:	f7140793          	addi	a5,s0,-143
    802062d2:	f4f43423          	sd	a5,-184(s0)
    802062d6:	0ff00493          	li	s1,255
                switch (j) {
    802062da:	f7e40793          	addi	a5,s0,-130
    802062de:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    802062e2:	f8c40793          	addi	a5,s0,-116
    802062e6:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802062ea:	f7040d93          	addi	s11,s0,-144
    802062ee:	a8d9                	j	802063c4 <emake+0x2fc>
                name = p + 1, p = 0;
    802062f0:	8ace                	mv	s5,s3
    802062f2:	4981                	li	s3,0
    802062f4:	a019                	j	802062fa <emake+0x232>
            if (name > p) {                    // last '.'
    802062f6:	0159e463          	bltu	s3,s5,802062fe <emake+0x236>
                c = '_';
    802062fa:	87ca                	mv	a5,s2
    802062fc:	a0b9                	j	8020634a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    802062fe:	4621                	li	a2,8
    80206300:	4126063b          	subw	a2,a2,s2
    80206304:	02000593          	li	a1,32
    80206308:	f6040513          	addi	a0,s0,-160
    8020630c:	954a                	add	a0,a0,s2
    8020630e:	ffffa097          	auipc	ra,0xffffa
    80206312:	47c080e7          	jalr	1148(ra) # 8020078a <memset>
                i = 8, p = 0;
    80206316:	4981                	li	s3,0
    80206318:	4921                	li	s2,8
    8020631a:	b7c5                	j	802062fa <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    8020631c:	85a6                	mv	a1,s1
    8020631e:	00009517          	auipc	a0,0x9
    80206322:	ae250513          	addi	a0,a0,-1310 # 8020ee00 <illegal.0>
    80206326:	ffffa097          	auipc	ra,0xffffa
    8020632a:	6ba080e7          	jalr	1722(ra) # 802009e0 <strchr>
    8020632e:	c119                	beqz	a0,80206334 <emake+0x26c>
                c = '_';
    80206330:	05f00493          	li	s1,95
        shortname[i++] = c;
    80206334:	0019079b          	addiw	a5,s2,1
    80206338:	f9090713          	addi	a4,s2,-112
    8020633c:	00870933          	add	s2,a4,s0
    80206340:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206344:	4729                	li	a4,10
    80206346:	f4f743e3          	blt	a4,a5,8020628c <emake+0x1c4>
                c = '_';
    8020634a:	84d6                	mv	s1,s5
    8020634c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    8020634e:	00148a93          	addi	s5,s1,1
    80206352:	0004c483          	lbu	s1,0(s1)
    80206356:	d881                	beqz	s1,80206266 <emake+0x19e>
        if (i == 8 && p) {
    80206358:	f16902e3          	beq	s2,s6,8020625c <emake+0x194>
        if (c == ' ') { continue; }
    8020635c:	f9748fe3          	beq	s1,s7,802062fa <emake+0x232>
        if (c == '.') {
    80206360:	f9b48be3          	beq	s1,s11,802062f6 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80206364:	f9f4879b          	addiw	a5,s1,-97
    80206368:	0ff7f793          	zext.b	a5,a5
    8020636c:	4765                	li	a4,25
    8020636e:	faf767e3          	bltu	a4,a5,8020631c <emake+0x254>
            c += 'A' - 'a';
    80206372:	3481                	addiw	s1,s1,-32
    80206374:	0ff4f493          	zext.b	s1,s1
    80206378:	bf75                	j	80206334 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020637a:	0407e793          	ori	a5,a5,64
    8020637e:	a0b9                	j	802063cc <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    80206380:	00054683          	lbu	a3,0(a0)
    80206384:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    80206388:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    8020638c:	0505                	addi	a0,a0,1
                    *w++ = 0;
    8020638e:	864a                	mv	a2,s2
    80206390:	a8cd                	j	80206482 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    80206392:	865a                	mv	a2,s6
    80206394:	85de                	mv	a1,s7
    80206396:	8552                	mv	a0,s4
    80206398:	fffff097          	auipc	ra,0xfffff
    8020639c:	3dc080e7          	jalr	988(ra) # 80205774 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802063a0:	02000793          	li	a5,32
    802063a4:	0005071b          	sext.w	a4,a0
    802063a8:	86ee                	mv	a3,s11
    802063aa:	864a                	mv	a2,s2
    802063ac:	85da                	mv	a1,s6
    802063ae:	10ca2503          	lw	a0,268(s4)
    802063b2:	fffff097          	auipc	ra,0xfffff
    802063b6:	4d2080e7          	jalr	1234(ra) # 80205884 <rw_clus>
            off += sizeof(de);
    802063ba:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    802063be:	1acd                	addi	s5,s5,-13
    802063c0:	02098263          	beqz	s3,802063e4 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    802063c4:	0ff9f793          	zext.b	a5,s3
    802063c8:	fba789e3          	beq	a5,s10,8020637a <emake+0x2b2>
    802063cc:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    802063d0:	39fd                	addiw	s3,s3,-1
    802063d2:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802063d4:	87da                	mv	a5,s6
            int end = 0;
    802063d6:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    802063d8:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    802063dc:	4895                	li	a7,5
    802063de:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802063e0:	4e39                	li	t3,14
    802063e2:	a859                	j	80206478 <emake+0x3b0>
    802063e4:	020c0c1b          	addiw	s8,s8,32
    802063e8:	f4442783          	lw	a5,-188(s0)
    802063ec:	0057979b          	slliw	a5,a5,0x5
    802063f0:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    802063f4:	02000613          	li	a2,32
    802063f8:	4581                	li	a1,0
    802063fa:	f7040493          	addi	s1,s0,-144
    802063fe:	8526                	mv	a0,s1
    80206400:	ffffa097          	auipc	ra,0xffffa
    80206404:	38a080e7          	jalr	906(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206408:	462d                	li	a2,11
    8020640a:	f6040593          	addi	a1,s0,-160
    8020640e:	8526                	mv	a0,s1
    80206410:	ffffa097          	auipc	ra,0xffffa
    80206414:	488080e7          	jalr	1160(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80206418:	100cc783          	lbu	a5,256(s9)
    8020641c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80206420:	104ca783          	lw	a5,260(s9)
    80206424:	0107d71b          	srliw	a4,a5,0x10
    80206428:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    8020642c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80206430:	108ca783          	lw	a5,264(s9)
    80206434:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206438:	4605                	li	a2,1
    8020643a:	85e2                	mv	a1,s8
    8020643c:	8552                	mv	a0,s4
    8020643e:	fffff097          	auipc	ra,0xfffff
    80206442:	336080e7          	jalr	822(ra) # 80205774 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206446:	02000793          	li	a5,32
    8020644a:	0005071b          	sext.w	a4,a0
    8020644e:	86a6                	mv	a3,s1
    80206450:	4601                	li	a2,0
    80206452:	4585                	li	a1,1
    80206454:	10ca2503          	lw	a0,268(s4)
    80206458:	fffff097          	auipc	ra,0xfffff
    8020645c:	42c080e7          	jalr	1068(ra) # 80205884 <rw_clus>
}
    80206460:	74aa                	ld	s1,168(sp)
    80206462:	790a                	ld	s2,160(sp)
    80206464:	69ea                	ld	s3,152(sp)
    80206466:	6aaa                	ld	s5,136(sp)
    80206468:	6b0a                	ld	s6,128(sp)
    8020646a:	7be6                	ld	s7,120(sp)
    8020646c:	7d06                	ld	s10,96(sp)
    8020646e:	6de6                	ld	s11,88(sp)
    80206470:	b9cd                	j	80206162 <emake+0x9a>
                switch (j) {
    80206472:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206476:	2785                	addiw	a5,a5,1
                if (end) {
    80206478:	d581                	beqz	a1,80206380 <emake+0x2b8>
                    *w++ = 0xff;
    8020647a:	00270813          	addi	a6,a4,2
    8020647e:	86a6                	mv	a3,s1
    80206480:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80206482:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    80206486:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    8020648a:	ff1784e3          	beq	a5,a7,80206472 <emake+0x3aa>
    8020648e:	00678763          	beq	a5,t1,8020649c <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206492:	2785                	addiw	a5,a5,1
    80206494:	efc78fe3          	beq	a5,t3,80206392 <emake+0x2ca>
    80206498:	8742                	mv	a4,a6
    8020649a:	bff9                	j	80206478 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    8020649c:	f5043703          	ld	a4,-176(s0)
    802064a0:	bfd9                	j	80206476 <emake+0x3ae>

00000000802064a2 <edup>:
{
    802064a2:	1101                	addi	sp,sp,-32
    802064a4:	ec06                	sd	ra,24(sp)
    802064a6:	e822                	sd	s0,16(sp)
    802064a8:	e426                	sd	s1,8(sp)
    802064aa:	1000                	addi	s0,sp,32
    802064ac:	84aa                	mv	s1,a0
    if (entry != 0) {
    802064ae:	c515                	beqz	a0,802064da <edup+0x38>
        acquire(&ecache.lock);
    802064b0:	0001b517          	auipc	a0,0x1b
    802064b4:	10850513          	addi	a0,a0,264 # 802215b8 <ecache>
    802064b8:	ffffa097          	auipc	ra,0xffffa
    802064bc:	236080e7          	jalr	566(ra) # 802006ee <acquire>
        entry->ref++;
    802064c0:	1184a783          	lw	a5,280(s1)
    802064c4:	2785                	addiw	a5,a5,1
    802064c6:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802064ca:	0001b517          	auipc	a0,0x1b
    802064ce:	0ee50513          	addi	a0,a0,238 # 802215b8 <ecache>
    802064d2:	ffffa097          	auipc	ra,0xffffa
    802064d6:	270080e7          	jalr	624(ra) # 80200742 <release>
}
    802064da:	8526                	mv	a0,s1
    802064dc:	60e2                	ld	ra,24(sp)
    802064de:	6442                	ld	s0,16(sp)
    802064e0:	64a2                	ld	s1,8(sp)
    802064e2:	6105                	addi	sp,sp,32
    802064e4:	8082                	ret

00000000802064e6 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    802064e6:	11554783          	lbu	a5,277(a0)
    802064ea:	c3e5                	beqz	a5,802065ca <eupdate+0xe4>
{
    802064ec:	711d                	addi	sp,sp,-96
    802064ee:	ec86                	sd	ra,88(sp)
    802064f0:	e8a2                	sd	s0,80(sp)
    802064f2:	e4a6                	sd	s1,72(sp)
    802064f4:	1080                	addi	s0,sp,96
    802064f6:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    802064f8:	11651703          	lh	a4,278(a0)
    802064fc:	4785                	li	a5,1
    802064fe:	00f70763          	beq	a4,a5,8020650c <eupdate+0x26>
}
    80206502:	60e6                	ld	ra,88(sp)
    80206504:	6446                	ld	s0,80(sp)
    80206506:	64a6                	ld	s1,72(sp)
    80206508:	6125                	addi	sp,sp,96
    8020650a:	8082                	ret
    8020650c:	e0ca                	sd	s2,64(sp)
    8020650e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80206510:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80206514:	4601                	li	a2,0
    80206516:	11c52583          	lw	a1,284(a0)
    8020651a:	12053503          	ld	a0,288(a0)
    8020651e:	fffff097          	auipc	ra,0xfffff
    80206522:	256080e7          	jalr	598(ra) # 80205774 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80206526:	1204b803          	ld	a6,288(s1)
    8020652a:	4785                	li	a5,1
    8020652c:	0005071b          	sext.w	a4,a0
    80206530:	fcc40693          	addi	a3,s0,-52
    80206534:	4601                	li	a2,0
    80206536:	4581                	li	a1,0
    80206538:	10c82503          	lw	a0,268(a6)
    8020653c:	fffff097          	auipc	ra,0xfffff
    80206540:	348080e7          	jalr	840(ra) # 80205884 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206544:	fcc42583          	lw	a1,-52(s0)
    80206548:	fbf5f593          	andi	a1,a1,-65
    8020654c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80206550:	0055959b          	slliw	a1,a1,0x5
    80206554:	11c4a783          	lw	a5,284(s1)
    80206558:	4601                	li	a2,0
    8020655a:	9dbd                	addw	a1,a1,a5
    8020655c:	1204b503          	ld	a0,288(s1)
    80206560:	fffff097          	auipc	ra,0xfffff
    80206564:	214080e7          	jalr	532(ra) # 80205774 <reloc_clus>
    80206568:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020656c:	1204b503          	ld	a0,288(s1)
    80206570:	02000793          	li	a5,32
    80206574:	874e                	mv	a4,s3
    80206576:	fa840913          	addi	s2,s0,-88
    8020657a:	86ca                	mv	a3,s2
    8020657c:	4601                	li	a2,0
    8020657e:	4581                	li	a1,0
    80206580:	10c52503          	lw	a0,268(a0)
    80206584:	fffff097          	auipc	ra,0xfffff
    80206588:	300080e7          	jalr	768(ra) # 80205884 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    8020658c:	1044a783          	lw	a5,260(s1)
    80206590:	0107d71b          	srliw	a4,a5,0x10
    80206594:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    80206598:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    8020659c:	1084a783          	lw	a5,264(s1)
    802065a0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802065a4:	1204b503          	ld	a0,288(s1)
    802065a8:	02000793          	li	a5,32
    802065ac:	874e                	mv	a4,s3
    802065ae:	86ca                	mv	a3,s2
    802065b0:	4601                	li	a2,0
    802065b2:	4585                	li	a1,1
    802065b4:	10c52503          	lw	a0,268(a0)
    802065b8:	fffff097          	auipc	ra,0xfffff
    802065bc:	2cc080e7          	jalr	716(ra) # 80205884 <rw_clus>
    entry->dirty = 0;
    802065c0:	10048aa3          	sb	zero,277(s1)
    802065c4:	6906                	ld	s2,64(sp)
    802065c6:	79e2                	ld	s3,56(sp)
    802065c8:	bf2d                	j	80206502 <eupdate+0x1c>
    802065ca:	8082                	ret

00000000802065cc <eremove>:
    if (entry->valid != 1) { return; }
    802065cc:	11651703          	lh	a4,278(a0)
    802065d0:	4785                	li	a5,1
    802065d2:	00f70363          	beq	a4,a5,802065d8 <eremove+0xc>
    802065d6:	8082                	ret
{
    802065d8:	715d                	addi	sp,sp,-80
    802065da:	e486                	sd	ra,72(sp)
    802065dc:	e0a2                	sd	s0,64(sp)
    802065de:	fc26                	sd	s1,56(sp)
    802065e0:	f84a                	sd	s2,48(sp)
    802065e2:	f44e                	sd	s3,40(sp)
    802065e4:	f052                	sd	s4,32(sp)
    802065e6:	ec56                	sd	s5,24(sp)
    802065e8:	0880                	addi	s0,sp,80
    802065ea:	89aa                	mv	s3,a0
    uint entcnt = 0;
    802065ec:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    802065f0:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    802065f4:	4601                	li	a2,0
    802065f6:	85d2                	mv	a1,s4
    802065f8:	12053503          	ld	a0,288(a0)
    802065fc:	fffff097          	auipc	ra,0xfffff
    80206600:	178080e7          	jalr	376(ra) # 80205774 <reloc_clus>
    80206604:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80206608:	1209b503          	ld	a0,288(s3)
    8020660c:	4785                	li	a5,1
    8020660e:	8726                	mv	a4,s1
    80206610:	fbc40693          	addi	a3,s0,-68
    80206614:	4601                	li	a2,0
    80206616:	4581                	li	a1,0
    80206618:	10c52503          	lw	a0,268(a0)
    8020661c:	fffff097          	auipc	ra,0xfffff
    80206620:	268080e7          	jalr	616(ra) # 80205884 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206624:	fbc42783          	lw	a5,-68(s0)
    80206628:	fbf7f793          	andi	a5,a5,-65
    8020662c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80206630:	5795                	li	a5,-27
    80206632:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80206636:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80206638:	fbb40a93          	addi	s5,s0,-69
    8020663c:	1209b503          	ld	a0,288(s3)
    80206640:	4785                	li	a5,1
    80206642:	8726                	mv	a4,s1
    80206644:	86d6                	mv	a3,s5
    80206646:	4601                	li	a2,0
    80206648:	4585                	li	a1,1
    8020664a:	10c52503          	lw	a0,268(a0)
    8020664e:	fffff097          	auipc	ra,0xfffff
    80206652:	236080e7          	jalr	566(ra) # 80205884 <rw_clus>
        off += 32;
    80206656:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    8020665a:	4601                	li	a2,0
    8020665c:	85d2                	mv	a1,s4
    8020665e:	1209b503          	ld	a0,288(s3)
    80206662:	fffff097          	auipc	ra,0xfffff
    80206666:	112080e7          	jalr	274(ra) # 80205774 <reloc_clus>
    8020666a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020666e:	0019079b          	addiw	a5,s2,1
    80206672:	0007891b          	sext.w	s2,a5
    80206676:	fbc42703          	lw	a4,-68(s0)
    8020667a:	fd2771e3          	bgeu	a4,s2,8020663c <eremove+0x70>
    entry->valid = -1;
    8020667e:	57fd                	li	a5,-1
    80206680:	10f99b23          	sh	a5,278(s3)
}
    80206684:	60a6                	ld	ra,72(sp)
    80206686:	6406                	ld	s0,64(sp)
    80206688:	74e2                	ld	s1,56(sp)
    8020668a:	7942                	ld	s2,48(sp)
    8020668c:	79a2                	ld	s3,40(sp)
    8020668e:	7a02                	ld	s4,32(sp)
    80206690:	6ae2                	ld	s5,24(sp)
    80206692:	6161                	addi	sp,sp,80
    80206694:	8082                	ret

0000000080206696 <etrunc>:
{
    80206696:	7179                	addi	sp,sp,-48
    80206698:	f406                	sd	ra,40(sp)
    8020669a:	f022                	sd	s0,32(sp)
    8020669c:	ec26                	sd	s1,24(sp)
    8020669e:	e052                	sd	s4,0(sp)
    802066a0:	1800                	addi	s0,sp,48
    802066a2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802066a4:	10452483          	lw	s1,260(a0)
    802066a8:	ffe4871b          	addiw	a4,s1,-2
    802066ac:	100007b7          	lui	a5,0x10000
    802066b0:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802066b2:	02e7ea63          	bltu	a5,a4,802066e6 <etrunc+0x50>
    802066b6:	e84a                	sd	s2,16(sp)
    802066b8:	e44e                	sd	s3,8(sp)
    802066ba:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802066bc:	0004891b          	sext.w	s2,s1
    802066c0:	8526                	mv	a0,s1
    802066c2:	fffff097          	auipc	ra,0xfffff
    802066c6:	e7c080e7          	jalr	-388(ra) # 8020553e <read_fat>
    802066ca:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    802066ce:	4581                	li	a1,0
    802066d0:	854a                	mv	a0,s2
    802066d2:	fffff097          	auipc	ra,0xfffff
    802066d6:	022080e7          	jalr	34(ra) # 802056f4 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802066da:	ffe4879b          	addiw	a5,s1,-2
    802066de:	fcf9ffe3          	bgeu	s3,a5,802066bc <etrunc+0x26>
    802066e2:	6942                	ld	s2,16(sp)
    802066e4:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    802066e6:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    802066ea:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    802066ee:	4785                	li	a5,1
    802066f0:	10fa0aa3          	sb	a5,277(s4)
}
    802066f4:	70a2                	ld	ra,40(sp)
    802066f6:	7402                	ld	s0,32(sp)
    802066f8:	64e2                	ld	s1,24(sp)
    802066fa:	6a02                	ld	s4,0(sp)
    802066fc:	6145                	addi	sp,sp,48
    802066fe:	8082                	ret

0000000080206700 <elock>:
{
    80206700:	1141                	addi	sp,sp,-16
    80206702:	e406                	sd	ra,8(sp)
    80206704:	e022                	sd	s0,0(sp)
    80206706:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80206708:	cd19                	beqz	a0,80206726 <elock+0x26>
    8020670a:	11852783          	lw	a5,280(a0)
    8020670e:	00f05c63          	blez	a5,80206726 <elock+0x26>
    acquiresleep(&entry->lock);
    80206712:	13850513          	addi	a0,a0,312
    80206716:	ffffd097          	auipc	ra,0xffffd
    8020671a:	2d2080e7          	jalr	722(ra) # 802039e8 <acquiresleep>
}
    8020671e:	60a2                	ld	ra,8(sp)
    80206720:	6402                	ld	s0,0(sp)
    80206722:	0141                	addi	sp,sp,16
    80206724:	8082                	ret
        panic("elock");
    80206726:	00003517          	auipc	a0,0x3
    8020672a:	53250513          	addi	a0,a0,1330 # 80209c58 <etext+0xc58>
    8020672e:	ffffa097          	auipc	ra,0xffffa
    80206732:	a16080e7          	jalr	-1514(ra) # 80200144 <panic>

0000000080206736 <eunlock>:
{
    80206736:	1101                	addi	sp,sp,-32
    80206738:	ec06                	sd	ra,24(sp)
    8020673a:	e822                	sd	s0,16(sp)
    8020673c:	e426                	sd	s1,8(sp)
    8020673e:	e04a                	sd	s2,0(sp)
    80206740:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80206742:	c90d                	beqz	a0,80206774 <eunlock+0x3e>
    80206744:	84aa                	mv	s1,a0
    80206746:	13850913          	addi	s2,a0,312
    8020674a:	854a                	mv	a0,s2
    8020674c:	ffffd097          	auipc	ra,0xffffd
    80206750:	336080e7          	jalr	822(ra) # 80203a82 <holdingsleep>
    80206754:	c105                	beqz	a0,80206774 <eunlock+0x3e>
    80206756:	1184a783          	lw	a5,280(s1)
    8020675a:	00f05d63          	blez	a5,80206774 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020675e:	854a                	mv	a0,s2
    80206760:	ffffd097          	auipc	ra,0xffffd
    80206764:	2de080e7          	jalr	734(ra) # 80203a3e <releasesleep>
}
    80206768:	60e2                	ld	ra,24(sp)
    8020676a:	6442                	ld	s0,16(sp)
    8020676c:	64a2                	ld	s1,8(sp)
    8020676e:	6902                	ld	s2,0(sp)
    80206770:	6105                	addi	sp,sp,32
    80206772:	8082                	ret
        panic("eunlock");
    80206774:	00003517          	auipc	a0,0x3
    80206778:	4ec50513          	addi	a0,a0,1260 # 80209c60 <etext+0xc60>
    8020677c:	ffffa097          	auipc	ra,0xffffa
    80206780:	9c8080e7          	jalr	-1592(ra) # 80200144 <panic>

0000000080206784 <eput>:
{
    80206784:	1101                	addi	sp,sp,-32
    80206786:	ec06                	sd	ra,24(sp)
    80206788:	e822                	sd	s0,16(sp)
    8020678a:	e426                	sd	s1,8(sp)
    8020678c:	1000                	addi	s0,sp,32
    8020678e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80206790:	0001b517          	auipc	a0,0x1b
    80206794:	e2850513          	addi	a0,a0,-472 # 802215b8 <ecache>
    80206798:	ffffa097          	auipc	ra,0xffffa
    8020679c:	f56080e7          	jalr	-170(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802067a0:	0001b797          	auipc	a5,0x1b
    802067a4:	cb078793          	addi	a5,a5,-848 # 80221450 <root>
    802067a8:	00f48a63          	beq	s1,a5,802067bc <eput+0x38>
    802067ac:	11649783          	lh	a5,278(s1)
    802067b0:	c791                	beqz	a5,802067bc <eput+0x38>
    802067b2:	1184a703          	lw	a4,280(s1)
    802067b6:	4785                	li	a5,1
    802067b8:	02f70463          	beq	a4,a5,802067e0 <eput+0x5c>
    entry->ref--;
    802067bc:	1184a783          	lw	a5,280(s1)
    802067c0:	37fd                	addiw	a5,a5,-1
    802067c2:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    802067c6:	0001b517          	auipc	a0,0x1b
    802067ca:	df250513          	addi	a0,a0,-526 # 802215b8 <ecache>
    802067ce:	ffffa097          	auipc	ra,0xffffa
    802067d2:	f74080e7          	jalr	-140(ra) # 80200742 <release>
}
    802067d6:	60e2                	ld	ra,24(sp)
    802067d8:	6442                	ld	s0,16(sp)
    802067da:	64a2                	ld	s1,8(sp)
    802067dc:	6105                	addi	sp,sp,32
    802067de:	8082                	ret
    802067e0:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    802067e2:	13848913          	addi	s2,s1,312
    802067e6:	854a                	mv	a0,s2
    802067e8:	ffffd097          	auipc	ra,0xffffd
    802067ec:	200080e7          	jalr	512(ra) # 802039e8 <acquiresleep>
        entry->next->prev = entry->prev;
    802067f0:	1284b703          	ld	a4,296(s1)
    802067f4:	1304b783          	ld	a5,304(s1)
    802067f8:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    802067fc:	1284b703          	ld	a4,296(s1)
    80206800:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80206804:	0001b797          	auipc	a5,0x1b
    80206808:	c2478793          	addi	a5,a5,-988 # 80221428 <fat>
    8020680c:	1507b703          	ld	a4,336(a5)
    80206810:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80206814:	0001b697          	auipc	a3,0x1b
    80206818:	c3c68693          	addi	a3,a3,-964 # 80221450 <root>
    8020681c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80206820:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80206824:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80206828:	0001b517          	auipc	a0,0x1b
    8020682c:	d9050513          	addi	a0,a0,-624 # 802215b8 <ecache>
    80206830:	ffffa097          	auipc	ra,0xffffa
    80206834:	f12080e7          	jalr	-238(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80206838:	11649703          	lh	a4,278(s1)
    8020683c:	57fd                	li	a5,-1
    8020683e:	06f70463          	beq	a4,a5,802068a6 <eput+0x122>
            elock(entry->parent);
    80206842:	1204b503          	ld	a0,288(s1)
    80206846:	00000097          	auipc	ra,0x0
    8020684a:	eba080e7          	jalr	-326(ra) # 80206700 <elock>
            eupdate(entry);
    8020684e:	8526                	mv	a0,s1
    80206850:	00000097          	auipc	ra,0x0
    80206854:	c96080e7          	jalr	-874(ra) # 802064e6 <eupdate>
            eunlock(entry->parent);
    80206858:	1204b503          	ld	a0,288(s1)
    8020685c:	00000097          	auipc	ra,0x0
    80206860:	eda080e7          	jalr	-294(ra) # 80206736 <eunlock>
        releasesleep(&entry->lock);
    80206864:	854a                	mv	a0,s2
    80206866:	ffffd097          	auipc	ra,0xffffd
    8020686a:	1d8080e7          	jalr	472(ra) # 80203a3e <releasesleep>
        struct dirent *eparent = entry->parent;
    8020686e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80206872:	0001b517          	auipc	a0,0x1b
    80206876:	d4650513          	addi	a0,a0,-698 # 802215b8 <ecache>
    8020687a:	ffffa097          	auipc	ra,0xffffa
    8020687e:	e74080e7          	jalr	-396(ra) # 802006ee <acquire>
        entry->ref--;
    80206882:	1184a783          	lw	a5,280(s1)
    80206886:	37fd                	addiw	a5,a5,-1
    80206888:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020688c:	0001b517          	auipc	a0,0x1b
    80206890:	d2c50513          	addi	a0,a0,-724 # 802215b8 <ecache>
    80206894:	ffffa097          	auipc	ra,0xffffa
    80206898:	eae080e7          	jalr	-338(ra) # 80200742 <release>
        if (entry->ref == 0) {
    8020689c:	1184a783          	lw	a5,280(s1)
    802068a0:	cb89                	beqz	a5,802068b2 <eput+0x12e>
    802068a2:	6902                	ld	s2,0(sp)
    802068a4:	bf0d                	j	802067d6 <eput+0x52>
            etrunc(entry);
    802068a6:	8526                	mv	a0,s1
    802068a8:	00000097          	auipc	ra,0x0
    802068ac:	dee080e7          	jalr	-530(ra) # 80206696 <etrunc>
    802068b0:	bf55                	j	80206864 <eput+0xe0>
            eput(eparent);
    802068b2:	854a                	mv	a0,s2
    802068b4:	00000097          	auipc	ra,0x0
    802068b8:	ed0080e7          	jalr	-304(ra) # 80206784 <eput>
    802068bc:	6902                	ld	s2,0(sp)
    802068be:	bf21                	j	802067d6 <eput+0x52>

00000000802068c0 <estat>:
{
    802068c0:	1101                	addi	sp,sp,-32
    802068c2:	ec06                	sd	ra,24(sp)
    802068c4:	e822                	sd	s0,16(sp)
    802068c6:	e426                	sd	s1,8(sp)
    802068c8:	e04a                	sd	s2,0(sp)
    802068ca:	1000                	addi	s0,sp,32
    802068cc:	892a                	mv	s2,a0
    802068ce:	84ae                	mv	s1,a1
    strncpy(st->name, de->filename, STAT_MAX_NAME);
    802068d0:	02000613          	li	a2,32
    802068d4:	85aa                	mv	a1,a0
    802068d6:	8526                	mv	a0,s1
    802068d8:	ffffa097          	auipc	ra,0xffffa
    802068dc:	fc0080e7          	jalr	-64(ra) # 80200898 <strncpy>
    st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    802068e0:	10094783          	lbu	a5,256(s2)
    802068e4:	8bc1                	andi	a5,a5,16
    802068e6:	0017b793          	seqz	a5,a5
    802068ea:	0785                	addi	a5,a5,1
    802068ec:	02f49423          	sh	a5,40(s1)
    st->dev = de->dev;
    802068f0:	11494783          	lbu	a5,276(s2)
    802068f4:	d0dc                	sw	a5,36(s1)
    st->size = de->file_size;
    802068f6:	10896783          	lwu	a5,264(s2)
    802068fa:	f89c                	sd	a5,48(s1)
}
    802068fc:	60e2                	ld	ra,24(sp)
    802068fe:	6442                	ld	s0,16(sp)
    80206900:	64a2                	ld	s1,8(sp)
    80206902:	6902                	ld	s2,0(sp)
    80206904:	6105                	addi	sp,sp,32
    80206906:	8082                	ret

0000000080206908 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80206908:	7119                	addi	sp,sp,-128
    8020690a:	fc86                	sd	ra,120(sp)
    8020690c:	f8a2                	sd	s0,112(sp)
    8020690e:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206910:	10054783          	lbu	a5,256(a0)
    80206914:	8bc1                	andi	a5,a5,16
    80206916:	cf8d                	beqz	a5,80206950 <enext+0x48>
    80206918:	f4a6                	sd	s1,104(sp)
    8020691a:	f0ca                	sd	s2,96(sp)
    8020691c:	ecce                	sd	s3,88(sp)
    8020691e:	e4d6                	sd	s5,72(sp)
    80206920:	892a                	mv	s2,a0
    80206922:	89ae                	mv	s3,a1
    80206924:	84b2                	mv	s1,a2
    80206926:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80206928:	11659783          	lh	a5,278(a1)
    8020692c:	e3b9                	bnez	a5,80206972 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    8020692e:	01f67793          	andi	a5,a2,31
    80206932:	efa9                	bnez	a5,8020698c <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80206934:	11651703          	lh	a4,278(a0)
    80206938:	4785                	li	a5,1
    8020693a:	557d                	li	a0,-1
    8020693c:	06f70563          	beq	a4,a5,802069a6 <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80206940:	74a6                	ld	s1,104(sp)
    80206942:	7906                	ld	s2,96(sp)
    80206944:	69e6                	ld	s3,88(sp)
    80206946:	6aa6                	ld	s5,72(sp)
    80206948:	70e6                	ld	ra,120(sp)
    8020694a:	7446                	ld	s0,112(sp)
    8020694c:	6109                	addi	sp,sp,128
    8020694e:	8082                	ret
    80206950:	f4a6                	sd	s1,104(sp)
    80206952:	f0ca                	sd	s2,96(sp)
    80206954:	ecce                	sd	s3,88(sp)
    80206956:	e8d2                	sd	s4,80(sp)
    80206958:	e4d6                	sd	s5,72(sp)
    8020695a:	e0da                	sd	s6,64(sp)
    8020695c:	fc5e                	sd	s7,56(sp)
    8020695e:	f862                	sd	s8,48(sp)
    80206960:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80206962:	00003517          	auipc	a0,0x3
    80206966:	30650513          	addi	a0,a0,774 # 80209c68 <etext+0xc68>
    8020696a:	ffff9097          	auipc	ra,0xffff9
    8020696e:	7da080e7          	jalr	2010(ra) # 80200144 <panic>
    80206972:	e8d2                	sd	s4,80(sp)
    80206974:	e0da                	sd	s6,64(sp)
    80206976:	fc5e                	sd	s7,56(sp)
    80206978:	f862                	sd	s8,48(sp)
    8020697a:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    8020697c:	00003517          	auipc	a0,0x3
    80206980:	2fc50513          	addi	a0,a0,764 # 80209c78 <etext+0xc78>
    80206984:	ffff9097          	auipc	ra,0xffff9
    80206988:	7c0080e7          	jalr	1984(ra) # 80200144 <panic>
    8020698c:	e8d2                	sd	s4,80(sp)
    8020698e:	e0da                	sd	s6,64(sp)
    80206990:	fc5e                	sd	s7,56(sp)
    80206992:	f862                	sd	s8,48(sp)
    80206994:	f466                	sd	s9,40(sp)
        panic("enext not align");
    80206996:	00003517          	auipc	a0,0x3
    8020699a:	2f250513          	addi	a0,a0,754 # 80209c88 <etext+0xc88>
    8020699e:	ffff9097          	auipc	ra,0xffff9
    802069a2:	7a6080e7          	jalr	1958(ra) # 80200144 <panic>
    802069a6:	e8d2                	sd	s4,80(sp)
    802069a8:	e0da                	sd	s6,64(sp)
    802069aa:	fc5e                	sd	s7,56(sp)
    802069ac:	f862                	sd	s8,48(sp)
    802069ae:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802069b0:	10000613          	li	a2,256
    802069b4:	4581                	li	a1,0
    802069b6:	854e                	mv	a0,s3
    802069b8:	ffffa097          	auipc	ra,0xffffa
    802069bc:	dd2080e7          	jalr	-558(ra) # 8020078a <memset>
    int cnt = 0;
    802069c0:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802069c2:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802069c4:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802069c8:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    802069cc:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802069ce:	a825                	j	80206a06 <enext+0xfe>
            cnt++;
    802069d0:	2b05                	addiw	s6,s6,1
            continue;
    802069d2:	a805                	j	80206a02 <enext+0xfa>
            *count = cnt;
    802069d4:	016aa023          	sw	s6,0(s5)
            return 0;
    802069d8:	4501                	li	a0,0
    802069da:	6a46                	ld	s4,80(sp)
    802069dc:	6b06                	ld	s6,64(sp)
    802069de:	7be2                	ld	s7,56(sp)
    802069e0:	7c42                	ld	s8,48(sp)
    802069e2:	7ca2                	ld	s9,40(sp)
    802069e4:	bfb1                	j	80206940 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    802069e6:	fff7079b          	addiw	a5,a4,-1
    802069ea:	0017951b          	slliw	a0,a5,0x1
    802069ee:	9d3d                	addw	a0,a0,a5
    802069f0:	0025151b          	slliw	a0,a0,0x2
    802069f4:	9d3d                	addw	a0,a0,a5
    802069f6:	85d2                	mv	a1,s4
    802069f8:	954e                	add	a0,a0,s3
    802069fa:	fffff097          	auipc	ra,0xfffff
    802069fe:	11a080e7          	jalr	282(ra) # 80205b14 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206a02:	0204849b          	addiw	s1,s1,32
    80206a06:	4601                	li	a2,0
    80206a08:	85a6                	mv	a1,s1
    80206a0a:	854a                	mv	a0,s2
    80206a0c:	fffff097          	auipc	ra,0xfffff
    80206a10:	d68080e7          	jalr	-664(ra) # 80205774 <reloc_clus>
    80206a14:	0b750363          	beq	a0,s7,80206aba <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206a18:	02000793          	li	a5,32
    80206a1c:	0005071b          	sext.w	a4,a0
    80206a20:	86d2                	mv	a3,s4
    80206a22:	4601                	li	a2,0
    80206a24:	4581                	li	a1,0
    80206a26:	10c92503          	lw	a0,268(s2)
    80206a2a:	fffff097          	auipc	ra,0xfffff
    80206a2e:	e5a080e7          	jalr	-422(ra) # 80205884 <rw_clus>
    80206a32:	2501                	sext.w	a0,a0
    80206a34:	02000793          	li	a5,32
    80206a38:	08f51763          	bne	a0,a5,80206ac6 <enext+0x1be>
    80206a3c:	f8044783          	lbu	a5,-128(s0)
    80206a40:	cbd1                	beqz	a5,80206ad4 <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80206a42:	f98787e3          	beq	a5,s8,802069d0 <enext+0xc8>
        } else if (cnt) {
    80206a46:	f80b17e3          	bnez	s6,802069d4 <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80206a4a:	f8b44703          	lbu	a4,-117(s0)
    80206a4e:	01971d63          	bne	a4,s9,80206a68 <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80206a52:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80206a56:	0407f793          	andi	a5,a5,64
    80206a5a:	d7d1                	beqz	a5,802069e6 <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80206a5c:	0017079b          	addiw	a5,a4,1
    80206a60:	00faa023          	sw	a5,0(s5)
                count = 0;
    80206a64:	4a81                	li	s5,0
    80206a66:	b741                	j	802069e6 <enext+0xde>
            if (count) {
    80206a68:	000a8c63          	beqz	s5,80206a80 <enext+0x178>
                *count = 1;
    80206a6c:	4785                	li	a5,1
    80206a6e:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80206a72:	f8040593          	addi	a1,s0,-128
    80206a76:	854e                	mv	a0,s3
    80206a78:	fffff097          	auipc	ra,0xfffff
    80206a7c:	09c080e7          	jalr	156(ra) # 80205b14 <read_entry_name>
    entry->attribute = d->sne.attr;
    80206a80:	f8b44783          	lbu	a5,-117(s0)
    80206a84:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80206a88:	f9445783          	lhu	a5,-108(s0)
    80206a8c:	0107979b          	slliw	a5,a5,0x10
    80206a90:	f9a45703          	lhu	a4,-102(s0)
    80206a94:	8fd9                	or	a5,a5,a4
    80206a96:	2781                	sext.w	a5,a5
    80206a98:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80206a9c:	f9c42703          	lw	a4,-100(s0)
    80206aa0:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80206aa4:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80206aa8:	1009a823          	sw	zero,272(s3)
            return 1;
    80206aac:	4505                	li	a0,1
}
    80206aae:	6a46                	ld	s4,80(sp)
    80206ab0:	6b06                	ld	s6,64(sp)
    80206ab2:	7be2                	ld	s7,56(sp)
    80206ab4:	7c42                	ld	s8,48(sp)
    80206ab6:	7ca2                	ld	s9,40(sp)
    80206ab8:	b561                	j	80206940 <enext+0x38>
    80206aba:	6a46                	ld	s4,80(sp)
    80206abc:	6b06                	ld	s6,64(sp)
    80206abe:	7be2                	ld	s7,56(sp)
    80206ac0:	7c42                	ld	s8,48(sp)
    80206ac2:	7ca2                	ld	s9,40(sp)
    80206ac4:	bdb5                	j	80206940 <enext+0x38>
            return -1;
    80206ac6:	557d                	li	a0,-1
    80206ac8:	6a46                	ld	s4,80(sp)
    80206aca:	6b06                	ld	s6,64(sp)
    80206acc:	7be2                	ld	s7,56(sp)
    80206ace:	7c42                	ld	s8,48(sp)
    80206ad0:	7ca2                	ld	s9,40(sp)
    80206ad2:	b5bd                	j	80206940 <enext+0x38>
    80206ad4:	557d                	li	a0,-1
    80206ad6:	6a46                	ld	s4,80(sp)
    80206ad8:	6b06                	ld	s6,64(sp)
    80206ada:	7be2                	ld	s7,56(sp)
    80206adc:	7c42                	ld	s8,48(sp)
    80206ade:	7ca2                	ld	s9,40(sp)
    80206ae0:	b585                	j	80206940 <enext+0x38>

0000000080206ae2 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80206ae2:	711d                	addi	sp,sp,-96
    80206ae4:	ec86                	sd	ra,88(sp)
    80206ae6:	e8a2                	sd	s0,80(sp)
    80206ae8:	e4a6                	sd	s1,72(sp)
    80206aea:	e0ca                	sd	s2,64(sp)
    80206aec:	fc4e                	sd	s3,56(sp)
    80206aee:	f456                	sd	s5,40(sp)
    80206af0:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206af2:	10054783          	lbu	a5,256(a0)
    80206af6:	8bc1                	andi	a5,a5,16
    80206af8:	cbb1                	beqz	a5,80206b4c <dirlookup+0x6a>
    80206afa:	84aa                	mv	s1,a0
    80206afc:	89ae                	mv	s3,a1
    80206afe:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80206b00:	0ff00613          	li	a2,255
    80206b04:	00003597          	auipc	a1,0x3
    80206b08:	1ac58593          	addi	a1,a1,428 # 80209cb0 <etext+0xcb0>
    80206b0c:	854e                	mv	a0,s3
    80206b0e:	ffffa097          	auipc	ra,0xffffa
    80206b12:	d54080e7          	jalr	-684(ra) # 80200862 <strncmp>
    80206b16:	c531                	beqz	a0,80206b62 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80206b18:	0ff00613          	li	a2,255
    80206b1c:	00003597          	auipc	a1,0x3
    80206b20:	19c58593          	addi	a1,a1,412 # 80209cb8 <etext+0xcb8>
    80206b24:	854e                	mv	a0,s3
    80206b26:	ffffa097          	auipc	ra,0xffffa
    80206b2a:	d3c080e7          	jalr	-708(ra) # 80200862 <strncmp>
    80206b2e:	e125                	bnez	a0,80206b8e <dirlookup+0xac>
        if (dp == &root) {
    80206b30:	0001b797          	auipc	a5,0x1b
    80206b34:	92078793          	addi	a5,a5,-1760 # 80221450 <root>
    80206b38:	04f48463          	beq	s1,a5,80206b80 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80206b3c:	1204b503          	ld	a0,288(s1)
    80206b40:	00000097          	auipc	ra,0x0
    80206b44:	962080e7          	jalr	-1694(ra) # 802064a2 <edup>
    80206b48:	892a                	mv	s2,a0
    80206b4a:	a015                	j	80206b6e <dirlookup+0x8c>
    80206b4c:	f852                	sd	s4,48(sp)
    80206b4e:	f05a                	sd	s6,32(sp)
    80206b50:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80206b52:	00003517          	auipc	a0,0x3
    80206b56:	14650513          	addi	a0,a0,326 # 80209c98 <etext+0xc98>
    80206b5a:	ffff9097          	auipc	ra,0xffff9
    80206b5e:	5ea080e7          	jalr	1514(ra) # 80200144 <panic>
        return edup(dp);
    80206b62:	8526                	mv	a0,s1
    80206b64:	00000097          	auipc	ra,0x0
    80206b68:	93e080e7          	jalr	-1730(ra) # 802064a2 <edup>
    80206b6c:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80206b6e:	854a                	mv	a0,s2
    80206b70:	60e6                	ld	ra,88(sp)
    80206b72:	6446                	ld	s0,80(sp)
    80206b74:	64a6                	ld	s1,72(sp)
    80206b76:	6906                	ld	s2,64(sp)
    80206b78:	79e2                	ld	s3,56(sp)
    80206b7a:	7aa2                	ld	s5,40(sp)
    80206b7c:	6125                	addi	sp,sp,96
    80206b7e:	8082                	ret
            return edup(&root);
    80206b80:	853e                	mv	a0,a5
    80206b82:	00000097          	auipc	ra,0x0
    80206b86:	920080e7          	jalr	-1760(ra) # 802064a2 <edup>
    80206b8a:	892a                	mv	s2,a0
    80206b8c:	b7cd                	j	80206b6e <dirlookup+0x8c>
    if (dp->valid != 1) {
    80206b8e:	11649703          	lh	a4,278(s1)
    80206b92:	4785                	li	a5,1
        return NULL;
    80206b94:	4901                	li	s2,0
    if (dp->valid != 1) {
    80206b96:	fcf71ce3          	bne	a4,a5,80206b6e <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80206b9a:	85ce                	mv	a1,s3
    80206b9c:	8526                	mv	a0,s1
    80206b9e:	fffff097          	auipc	ra,0xfffff
    80206ba2:	e60080e7          	jalr	-416(ra) # 802059fe <eget>
    80206ba6:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80206ba8:	11651703          	lh	a4,278(a0)
    80206bac:	4785                	li	a5,1
    80206bae:	fcf700e3          	beq	a4,a5,80206b6e <dirlookup+0x8c>
    80206bb2:	f852                	sd	s4,48(sp)
    80206bb4:	f05a                	sd	s6,32(sp)
    80206bb6:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80206bb8:	854e                	mv	a0,s3
    80206bba:	ffffa097          	auipc	ra,0xffffa
    80206bbe:	d4c080e7          	jalr	-692(ra) # 80200906 <strlen>
    int count = 0;
    80206bc2:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80206bc6:	4601                	li	a2,0
    80206bc8:	4581                	li	a1,0
    80206bca:	8526                	mv	a0,s1
    80206bcc:	fffff097          	auipc	ra,0xfffff
    80206bd0:	ba8080e7          	jalr	-1112(ra) # 80205774 <reloc_clus>
    uint off = 0;
    80206bd4:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80206bd6:	fac40b93          	addi	s7,s0,-84
    80206bda:	5b7d                	li	s6,-1
    80206bdc:	86de                	mv	a3,s7
    80206bde:	8652                	mv	a2,s4
    80206be0:	85ca                	mv	a1,s2
    80206be2:	8526                	mv	a0,s1
    80206be4:	00000097          	auipc	ra,0x0
    80206be8:	d24080e7          	jalr	-732(ra) # 80206908 <enext>
    80206bec:	05650263          	beq	a0,s6,80206c30 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80206bf0:	0ff00613          	li	a2,255
    80206bf4:	85ca                	mv	a1,s2
    80206bf6:	854e                	mv	a0,s3
    80206bf8:	ffffa097          	auipc	ra,0xffffa
    80206bfc:	c6a080e7          	jalr	-918(ra) # 80200862 <strncmp>
    80206c00:	c901                	beqz	a0,80206c10 <dirlookup+0x12e>
        off += count << 5;
    80206c02:	fac42783          	lw	a5,-84(s0)
    80206c06:	0057979b          	slliw	a5,a5,0x5
    80206c0a:	01478a3b          	addw	s4,a5,s4
    80206c0e:	b7f9                	j	80206bdc <dirlookup+0xfa>
            ep->parent = edup(dp);
    80206c10:	8526                	mv	a0,s1
    80206c12:	00000097          	auipc	ra,0x0
    80206c16:	890080e7          	jalr	-1904(ra) # 802064a2 <edup>
    80206c1a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80206c1e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80206c22:	4785                	li	a5,1
    80206c24:	10f91b23          	sh	a5,278(s2)
            return ep;
    80206c28:	7a42                	ld	s4,48(sp)
    80206c2a:	7b02                	ld	s6,32(sp)
    80206c2c:	6be2                	ld	s7,24(sp)
    80206c2e:	b781                	j	80206b6e <dirlookup+0x8c>
    if (poff) {
    80206c30:	000a8463          	beqz	s5,80206c38 <dirlookup+0x156>
        *poff = off;
    80206c34:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80206c38:	854a                	mv	a0,s2
    80206c3a:	00000097          	auipc	ra,0x0
    80206c3e:	b4a080e7          	jalr	-1206(ra) # 80206784 <eput>
    return NULL;
    80206c42:	4901                	li	s2,0
    80206c44:	7a42                	ld	s4,48(sp)
    80206c46:	7b02                	ld	s6,32(sp)
    80206c48:	6be2                	ld	s7,24(sp)
    80206c4a:	b715                	j	80206b6e <dirlookup+0x8c>

0000000080206c4c <ealloc>:
{
    80206c4c:	715d                	addi	sp,sp,-80
    80206c4e:	e486                	sd	ra,72(sp)
    80206c50:	e0a2                	sd	s0,64(sp)
    80206c52:	f84a                	sd	s2,48(sp)
    80206c54:	0880                	addi	s0,sp,80
    80206c56:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80206c58:	10054783          	lbu	a5,256(a0)
    80206c5c:	8bc1                	andi	a5,a5,16
    80206c5e:	cba1                	beqz	a5,80206cae <ealloc+0x62>
    80206c60:	fc26                	sd	s1,56(sp)
    80206c62:	f052                	sd	s4,32(sp)
    80206c64:	852e                	mv	a0,a1
    80206c66:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206c68:	11691703          	lh	a4,278(s2)
    80206c6c:	4785                	li	a5,1
        return NULL;
    80206c6e:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206c70:	02f71763          	bne	a4,a5,80206c9e <ealloc+0x52>
    80206c74:	f44e                	sd	s3,40(sp)
    80206c76:	fffff097          	auipc	ra,0xfffff
    80206c7a:	392080e7          	jalr	914(ra) # 80206008 <formatname>
    80206c7e:	89aa                	mv	s3,a0
    80206c80:	10050c63          	beqz	a0,80206d98 <ealloc+0x14c>
    uint off = 0;
    80206c84:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80206c88:	fbc40613          	addi	a2,s0,-68
    80206c8c:	85aa                	mv	a1,a0
    80206c8e:	854a                	mv	a0,s2
    80206c90:	00000097          	auipc	ra,0x0
    80206c94:	e52080e7          	jalr	-430(ra) # 80206ae2 <dirlookup>
    80206c98:	84aa                	mv	s1,a0
    80206c9a:	c515                	beqz	a0,80206cc6 <ealloc+0x7a>
    80206c9c:	79a2                	ld	s3,40(sp)
}
    80206c9e:	8526                	mv	a0,s1
    80206ca0:	74e2                	ld	s1,56(sp)
    80206ca2:	7a02                	ld	s4,32(sp)
    80206ca4:	60a6                	ld	ra,72(sp)
    80206ca6:	6406                	ld	s0,64(sp)
    80206ca8:	7942                	ld	s2,48(sp)
    80206caa:	6161                	addi	sp,sp,80
    80206cac:	8082                	ret
    80206cae:	fc26                	sd	s1,56(sp)
    80206cb0:	f44e                	sd	s3,40(sp)
    80206cb2:	f052                	sd	s4,32(sp)
    80206cb4:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80206cb6:	00003517          	auipc	a0,0x3
    80206cba:	00a50513          	addi	a0,a0,10 # 80209cc0 <etext+0xcc0>
    80206cbe:	ffff9097          	auipc	ra,0xffff9
    80206cc2:	486080e7          	jalr	1158(ra) # 80200144 <panic>
    80206cc6:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80206cc8:	85ce                	mv	a1,s3
    80206cca:	854a                	mv	a0,s2
    80206ccc:	fffff097          	auipc	ra,0xfffff
    80206cd0:	d32080e7          	jalr	-718(ra) # 802059fe <eget>
    80206cd4:	84aa                	mv	s1,a0
    elock(ep);
    80206cd6:	00000097          	auipc	ra,0x0
    80206cda:	a2a080e7          	jalr	-1494(ra) # 80206700 <elock>
    ep->attribute = attr;
    80206cde:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80206ce2:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80206ce6:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80206cea:	854a                	mv	a0,s2
    80206cec:	fffff097          	auipc	ra,0xfffff
    80206cf0:	7b6080e7          	jalr	1974(ra) # 802064a2 <edup>
    80206cf4:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80206cf8:	fbc42a83          	lw	s5,-68(s0)
    80206cfc:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80206d00:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80206d04:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80206d08:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80206d0c:	0ff00613          	li	a2,255
    80206d10:	85ce                	mv	a1,s3
    80206d12:	8526                	mv	a0,s1
    80206d14:	ffffa097          	auipc	ra,0xffffa
    80206d18:	b84080e7          	jalr	-1148(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80206d1c:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80206d20:	47c1                	li	a5,16
    80206d22:	02fa0a63          	beq	s4,a5,80206d56 <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80206d26:	1004c783          	lbu	a5,256(s1)
    80206d2a:	0207e793          	ori	a5,a5,32
    80206d2e:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80206d32:	8656                	mv	a2,s5
    80206d34:	85a6                	mv	a1,s1
    80206d36:	854a                	mv	a0,s2
    80206d38:	fffff097          	auipc	ra,0xfffff
    80206d3c:	390080e7          	jalr	912(ra) # 802060c8 <emake>
    ep->valid = 1;
    80206d40:	4785                	li	a5,1
    80206d42:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80206d46:	8526                	mv	a0,s1
    80206d48:	00000097          	auipc	ra,0x0
    80206d4c:	9ee080e7          	jalr	-1554(ra) # 80206736 <eunlock>
    return ep;
    80206d50:	79a2                	ld	s3,40(sp)
    80206d52:	6ae2                	ld	s5,24(sp)
    80206d54:	b7a9                	j	80206c9e <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80206d56:	1004c783          	lbu	a5,256(s1)
    80206d5a:	0107e793          	ori	a5,a5,16
    80206d5e:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80206d62:	11494503          	lbu	a0,276(s2)
    80206d66:	fffff097          	auipc	ra,0xfffff
    80206d6a:	84e080e7          	jalr	-1970(ra) # 802055b4 <alloc_clus>
    80206d6e:	2501                	sext.w	a0,a0
    80206d70:	10a4a223          	sw	a0,260(s1)
    80206d74:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80206d78:	4601                	li	a2,0
    80206d7a:	85a6                	mv	a1,s1
    80206d7c:	8526                	mv	a0,s1
    80206d7e:	fffff097          	auipc	ra,0xfffff
    80206d82:	34a080e7          	jalr	842(ra) # 802060c8 <emake>
        emake(ep, dp, 32);
    80206d86:	02000613          	li	a2,32
    80206d8a:	85ca                	mv	a1,s2
    80206d8c:	8526                	mv	a0,s1
    80206d8e:	fffff097          	auipc	ra,0xfffff
    80206d92:	33a080e7          	jalr	826(ra) # 802060c8 <emake>
    80206d96:	bf71                	j	80206d32 <ealloc+0xe6>
        return NULL;
    80206d98:	84aa                	mv	s1,a0
    80206d9a:	79a2                	ld	s3,40(sp)
    80206d9c:	b709                	j	80206c9e <ealloc+0x52>

0000000080206d9e <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80206d9e:	715d                	addi	sp,sp,-80
    80206da0:	e486                	sd	ra,72(sp)
    80206da2:	e0a2                	sd	s0,64(sp)
    80206da4:	fc26                	sd	s1,56(sp)
    80206da6:	f44e                	sd	s3,40(sp)
    80206da8:	ec56                	sd	s5,24(sp)
    80206daa:	e85a                	sd	s6,16(sp)
    80206dac:	0880                	addi	s0,sp,80
    80206dae:	84aa                	mv	s1,a0
    80206db0:	8b2e                	mv	s6,a1
    80206db2:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80206db4:	00054783          	lbu	a5,0(a0)
    80206db8:	02f00713          	li	a4,47
    80206dbc:	02e78a63          	beq	a5,a4,80206df0 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80206dc0:	4981                	li	s3,0
    } else if (*path != '\0') {
    80206dc2:	c7a5                	beqz	a5,80206e2a <lookup_path+0x8c>
    80206dc4:	f84a                	sd	s2,48(sp)
    80206dc6:	f052                	sd	s4,32(sp)
    80206dc8:	e45e                	sd	s7,8(sp)
    80206dca:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80206dcc:	ffffb097          	auipc	ra,0xffffb
    80206dd0:	cc2080e7          	jalr	-830(ra) # 80201a8e <myproc>
    80206dd4:	15853503          	ld	a0,344(a0)
    80206dd8:	fffff097          	auipc	ra,0xfffff
    80206ddc:	6ca080e7          	jalr	1738(ra) # 802064a2 <edup>
    80206de0:	89aa                	mv	s3,a0
    while (*path == '/') {
    80206de2:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80206de6:	0ff00b93          	li	s7,255
    80206dea:	0ff00c13          	li	s8,255
    80206dee:	a8f5                	j	80206eea <lookup_path+0x14c>
    80206df0:	f84a                	sd	s2,48(sp)
    80206df2:	f052                	sd	s4,32(sp)
    80206df4:	e45e                	sd	s7,8(sp)
    80206df6:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80206df8:	0001a517          	auipc	a0,0x1a
    80206dfc:	65850513          	addi	a0,a0,1624 # 80221450 <root>
    80206e00:	fffff097          	auipc	ra,0xfffff
    80206e04:	6a2080e7          	jalr	1698(ra) # 802064a2 <edup>
    80206e08:	89aa                	mv	s3,a0
    80206e0a:	bfe1                	j	80206de2 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80206e0c:	854e                	mv	a0,s3
    80206e0e:	00000097          	auipc	ra,0x0
    80206e12:	928080e7          	jalr	-1752(ra) # 80206736 <eunlock>
            eput(entry);
    80206e16:	854e                	mv	a0,s3
    80206e18:	00000097          	auipc	ra,0x0
    80206e1c:	96c080e7          	jalr	-1684(ra) # 80206784 <eput>
            return NULL;
    80206e20:	4981                	li	s3,0
    80206e22:	7942                	ld	s2,48(sp)
    80206e24:	7a02                	ld	s4,32(sp)
    80206e26:	6ba2                	ld	s7,8(sp)
    80206e28:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80206e2a:	854e                	mv	a0,s3
    80206e2c:	60a6                	ld	ra,72(sp)
    80206e2e:	6406                	ld	s0,64(sp)
    80206e30:	74e2                	ld	s1,56(sp)
    80206e32:	79a2                	ld	s3,40(sp)
    80206e34:	6ae2                	ld	s5,24(sp)
    80206e36:	6b42                	ld	s6,16(sp)
    80206e38:	6161                	addi	sp,sp,80
    80206e3a:	8082                	ret
            eunlock(entry);
    80206e3c:	854e                	mv	a0,s3
    80206e3e:	00000097          	auipc	ra,0x0
    80206e42:	8f8080e7          	jalr	-1800(ra) # 80206736 <eunlock>
            return entry;
    80206e46:	7942                	ld	s2,48(sp)
    80206e48:	7a02                	ld	s4,32(sp)
    80206e4a:	6ba2                	ld	s7,8(sp)
    80206e4c:	6c02                	ld	s8,0(sp)
    80206e4e:	bff1                	j	80206e2a <lookup_path+0x8c>
            eunlock(entry);
    80206e50:	854e                	mv	a0,s3
    80206e52:	00000097          	auipc	ra,0x0
    80206e56:	8e4080e7          	jalr	-1820(ra) # 80206736 <eunlock>
            eput(entry);
    80206e5a:	854e                	mv	a0,s3
    80206e5c:	00000097          	auipc	ra,0x0
    80206e60:	928080e7          	jalr	-1752(ra) # 80206784 <eput>
            return NULL;
    80206e64:	89d2                	mv	s3,s4
    80206e66:	7942                	ld	s2,48(sp)
    80206e68:	7a02                	ld	s4,32(sp)
    80206e6a:	6ba2                	ld	s7,8(sp)
    80206e6c:	6c02                	ld	s8,0(sp)
    80206e6e:	bf75                	j	80206e2a <lookup_path+0x8c>
    int len = path - s;
    80206e70:	40b487b3          	sub	a5,s1,a1
    80206e74:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80206e76:	2781                	sext.w	a5,a5
    80206e78:	00fbd363          	bge	s7,a5,80206e7e <lookup_path+0xe0>
    80206e7c:	8662                	mv	a2,s8
    80206e7e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80206e82:	97d6                	add	a5,a5,s5
    80206e84:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80206e88:	2601                	sext.w	a2,a2
    80206e8a:	8556                	mv	a0,s5
    80206e8c:	ffffa097          	auipc	ra,0xffffa
    80206e90:	95a080e7          	jalr	-1702(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80206e94:	0004c783          	lbu	a5,0(s1)
    80206e98:	01279763          	bne	a5,s2,80206ea6 <lookup_path+0x108>
        path++;
    80206e9c:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206e9e:	0004c783          	lbu	a5,0(s1)
    80206ea2:	ff278de3          	beq	a5,s2,80206e9c <lookup_path+0xfe>
        elock(entry);
    80206ea6:	854e                	mv	a0,s3
    80206ea8:	00000097          	auipc	ra,0x0
    80206eac:	858080e7          	jalr	-1960(ra) # 80206700 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80206eb0:	1009c783          	lbu	a5,256(s3)
    80206eb4:	8bc1                	andi	a5,a5,16
    80206eb6:	dbb9                	beqz	a5,80206e0c <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80206eb8:	000b0563          	beqz	s6,80206ec2 <lookup_path+0x124>
    80206ebc:	0004c783          	lbu	a5,0(s1)
    80206ec0:	dfb5                	beqz	a5,80206e3c <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80206ec2:	4601                	li	a2,0
    80206ec4:	85d6                	mv	a1,s5
    80206ec6:	854e                	mv	a0,s3
    80206ec8:	00000097          	auipc	ra,0x0
    80206ecc:	c1a080e7          	jalr	-998(ra) # 80206ae2 <dirlookup>
    80206ed0:	8a2a                	mv	s4,a0
    80206ed2:	dd3d                	beqz	a0,80206e50 <lookup_path+0xb2>
        eunlock(entry);
    80206ed4:	854e                	mv	a0,s3
    80206ed6:	00000097          	auipc	ra,0x0
    80206eda:	860080e7          	jalr	-1952(ra) # 80206736 <eunlock>
        eput(entry);
    80206ede:	854e                	mv	a0,s3
    80206ee0:	00000097          	auipc	ra,0x0
    80206ee4:	8a4080e7          	jalr	-1884(ra) # 80206784 <eput>
        entry = next;
    80206ee8:	89d2                	mv	s3,s4
    while (*path == '/') {
    80206eea:	0004c783          	lbu	a5,0(s1)
    80206eee:	05279463          	bne	a5,s2,80206f36 <lookup_path+0x198>
        path++;
    80206ef2:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206ef4:	0004c783          	lbu	a5,0(s1)
    80206ef8:	ff278de3          	beq	a5,s2,80206ef2 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80206efc:	cb99                	beqz	a5,80206f12 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206efe:	85a6                	mv	a1,s1
    80206f00:	f72788e3          	beq	a5,s2,80206e70 <lookup_path+0xd2>
    80206f04:	d7b5                	beqz	a5,80206e70 <lookup_path+0xd2>
        path++;
    80206f06:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80206f08:	0004c783          	lbu	a5,0(s1)
    80206f0c:	ff279ce3          	bne	a5,s2,80206f04 <lookup_path+0x166>
    80206f10:	b785                	j	80206e70 <lookup_path+0xd2>
    if (parent) {
    80206f12:	000b1763          	bnez	s6,80206f20 <lookup_path+0x182>
    80206f16:	7942                	ld	s2,48(sp)
    80206f18:	7a02                	ld	s4,32(sp)
    80206f1a:	6ba2                	ld	s7,8(sp)
    80206f1c:	6c02                	ld	s8,0(sp)
    80206f1e:	b731                	j	80206e2a <lookup_path+0x8c>
        eput(entry);
    80206f20:	854e                	mv	a0,s3
    80206f22:	00000097          	auipc	ra,0x0
    80206f26:	862080e7          	jalr	-1950(ra) # 80206784 <eput>
        return NULL;
    80206f2a:	4981                	li	s3,0
    80206f2c:	7942                	ld	s2,48(sp)
    80206f2e:	7a02                	ld	s4,32(sp)
    80206f30:	6ba2                	ld	s7,8(sp)
    80206f32:	6c02                	ld	s8,0(sp)
    80206f34:	bddd                	j	80206e2a <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80206f36:	dff1                	beqz	a5,80206f12 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206f38:	0004c783          	lbu	a5,0(s1)
    80206f3c:	85a6                	mv	a1,s1
    80206f3e:	b7d9                	j	80206f04 <lookup_path+0x166>

0000000080206f40 <ename>:

struct dirent *ename(char *path)
{
    80206f40:	716d                	addi	sp,sp,-272
    80206f42:	e606                	sd	ra,264(sp)
    80206f44:	e222                	sd	s0,256(sp)
    80206f46:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80206f48:	ef040613          	addi	a2,s0,-272
    80206f4c:	4581                	li	a1,0
    80206f4e:	00000097          	auipc	ra,0x0
    80206f52:	e50080e7          	jalr	-432(ra) # 80206d9e <lookup_path>
}
    80206f56:	60b2                	ld	ra,264(sp)
    80206f58:	6412                	ld	s0,256(sp)
    80206f5a:	6151                	addi	sp,sp,272
    80206f5c:	8082                	ret

0000000080206f5e <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80206f5e:	1141                	addi	sp,sp,-16
    80206f60:	e406                	sd	ra,8(sp)
    80206f62:	e022                	sd	s0,0(sp)
    80206f64:	0800                	addi	s0,sp,16
    80206f66:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80206f68:	4585                	li	a1,1
    80206f6a:	00000097          	auipc	ra,0x0
    80206f6e:	e34080e7          	jalr	-460(ra) # 80206d9e <lookup_path>
}
    80206f72:	60a2                	ld	ra,8(sp)
    80206f74:	6402                	ld	s0,0(sp)
    80206f76:	0141                	addi	sp,sp,16
    80206f78:	8082                	ret

0000000080206f7a <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80206f7a:	1141                	addi	sp,sp,-16
    80206f7c:	e422                	sd	s0,8(sp)
    80206f7e:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80206f80:	00fc37b7          	lui	a5,0xfc3
    80206f84:	07ba                	slli	a5,a5,0xe
    80206f86:	4705                	li	a4,1
    80206f88:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80206f8a:	00fc37b7          	lui	a5,0xfc3
    80206f8e:	07ba                	slli	a5,a5,0xe
    80206f90:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80206f92:	6422                	ld	s0,8(sp)
    80206f94:	0141                	addi	sp,sp,16
    80206f96:	8082                	ret

0000000080206f98 <plicinithart>:

void
plicinithart(void)
{
    80206f98:	1141                	addi	sp,sp,-16
    80206f9a:	e406                	sd	ra,8(sp)
    80206f9c:	e022                	sd	s0,0(sp)
    80206f9e:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206fa0:	ffffb097          	auipc	ra,0xffffb
    80206fa4:	ac2080e7          	jalr	-1342(ra) # 80201a62 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80206fa8:	0085171b          	slliw	a4,a0,0x8
    80206fac:	01f867b7          	lui	a5,0x1f86
    80206fb0:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80206fb2:	07b6                	slli	a5,a5,0xd
    80206fb4:	97ba                	add	a5,a5,a4
    80206fb6:	40200713          	li	a4,1026
    80206fba:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80206fbe:	00d5151b          	slliw	a0,a0,0xd
    80206fc2:	03f0c7b7          	lui	a5,0x3f0c
    80206fc6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206fca:	07b2                	slli	a5,a5,0xc
    80206fcc:	97aa                	add	a5,a5,a0
    80206fce:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80206fd2:	60a2                	ld	ra,8(sp)
    80206fd4:	6402                	ld	s0,0(sp)
    80206fd6:	0141                	addi	sp,sp,16
    80206fd8:	8082                	ret

0000000080206fda <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80206fda:	1141                	addi	sp,sp,-16
    80206fdc:	e406                	sd	ra,8(sp)
    80206fde:	e022                	sd	s0,0(sp)
    80206fe0:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206fe2:	ffffb097          	auipc	ra,0xffffb
    80206fe6:	a80080e7          	jalr	-1408(ra) # 80201a62 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80206fea:	00d5151b          	slliw	a0,a0,0xd
    80206fee:	03f0c7b7          	lui	a5,0x3f0c
    80206ff2:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206ff6:	07b2                	slli	a5,a5,0xc
    80206ff8:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80206ffa:	43c8                	lw	a0,4(a5)
    80206ffc:	60a2                	ld	ra,8(sp)
    80206ffe:	6402                	ld	s0,0(sp)
    80207000:	0141                	addi	sp,sp,16
    80207002:	8082                	ret

0000000080207004 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80207004:	1101                	addi	sp,sp,-32
    80207006:	ec06                	sd	ra,24(sp)
    80207008:	e822                	sd	s0,16(sp)
    8020700a:	e426                	sd	s1,8(sp)
    8020700c:	1000                	addi	s0,sp,32
    8020700e:	84aa                	mv	s1,a0
  int hart = cpuid();
    80207010:	ffffb097          	auipc	ra,0xffffb
    80207014:	a52080e7          	jalr	-1454(ra) # 80201a62 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80207018:	00d5151b          	slliw	a0,a0,0xd
    8020701c:	03f0c7b7          	lui	a5,0x3f0c
    80207020:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207024:	07b2                	slli	a5,a5,0xc
    80207026:	97aa                	add	a5,a5,a0
    80207028:	c3c4                	sw	s1,4(a5)
  #endif
}
    8020702a:	60e2                	ld	ra,24(sp)
    8020702c:	6442                	ld	s0,16(sp)
    8020702e:	64a2                	ld	s1,8(sp)
    80207030:	6105                	addi	sp,sp,32
    80207032:	8082                	ret

0000000080207034 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80207034:	715d                	addi	sp,sp,-80
    80207036:	e486                	sd	ra,72(sp)
    80207038:	e0a2                	sd	s0,64(sp)
    8020703a:	fc26                	sd	s1,56(sp)
    8020703c:	f84a                	sd	s2,48(sp)
    8020703e:	f44e                	sd	s3,40(sp)
    80207040:	f052                	sd	s4,32(sp)
    80207042:	0880                	addi	s0,sp,80
    80207044:	8a2a                	mv	s4,a0
    80207046:	84ae                	mv	s1,a1
    80207048:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    8020704a:	0001f517          	auipc	a0,0x1f
    8020704e:	bd650513          	addi	a0,a0,-1066 # 80225c20 <cons>
    80207052:	ffff9097          	auipc	ra,0xffff9
    80207056:	69c080e7          	jalr	1692(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    8020705a:	05305263          	blez	s3,8020709e <consolewrite+0x6a>
    8020705e:	ec56                	sd	s5,24(sp)
    80207060:	e85a                	sd	s6,16(sp)
    80207062:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80207064:	fbf40b13          	addi	s6,s0,-65
    80207068:	5afd                	li	s5,-1
    8020706a:	4685                	li	a3,1
    8020706c:	8626                	mv	a2,s1
    8020706e:	85d2                	mv	a1,s4
    80207070:	855a                	mv	a0,s6
    80207072:	ffffb097          	auipc	ra,0xffffb
    80207076:	548080e7          	jalr	1352(ra) # 802025ba <either_copyin>
    8020707a:	03550463          	beq	a0,s5,802070a2 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    8020707e:	fbf44503          	lbu	a0,-65(s0)
    80207082:	4581                	li	a1,0
    80207084:	4601                	li	a2,0
    80207086:	4681                	li	a3,0
    80207088:	4885                	li	a7,1
    8020708a:	00000073          	ecall
  for(i = 0; i < n; i++){
    8020708e:	2905                	addiw	s2,s2,1
    80207090:	0485                	addi	s1,s1,1
    80207092:	fd299ce3          	bne	s3,s2,8020706a <consolewrite+0x36>
    80207096:	894e                	mv	s2,s3
    80207098:	6ae2                	ld	s5,24(sp)
    8020709a:	6b42                	ld	s6,16(sp)
    8020709c:	a029                	j	802070a6 <consolewrite+0x72>
    8020709e:	4901                	li	s2,0
    802070a0:	a019                	j	802070a6 <consolewrite+0x72>
    802070a2:	6ae2                	ld	s5,24(sp)
    802070a4:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    802070a6:	0001f517          	auipc	a0,0x1f
    802070aa:	b7a50513          	addi	a0,a0,-1158 # 80225c20 <cons>
    802070ae:	ffff9097          	auipc	ra,0xffff9
    802070b2:	694080e7          	jalr	1684(ra) # 80200742 <release>

  return i;
}
    802070b6:	854a                	mv	a0,s2
    802070b8:	60a6                	ld	ra,72(sp)
    802070ba:	6406                	ld	s0,64(sp)
    802070bc:	74e2                	ld	s1,56(sp)
    802070be:	7942                	ld	s2,48(sp)
    802070c0:	79a2                	ld	s3,40(sp)
    802070c2:	7a02                	ld	s4,32(sp)
    802070c4:	6161                	addi	sp,sp,80
    802070c6:	8082                	ret

00000000802070c8 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    802070c8:	711d                	addi	sp,sp,-96
    802070ca:	ec86                	sd	ra,88(sp)
    802070cc:	e8a2                	sd	s0,80(sp)
    802070ce:	e4a6                	sd	s1,72(sp)
    802070d0:	e0ca                	sd	s2,64(sp)
    802070d2:	fc4e                	sd	s3,56(sp)
    802070d4:	f852                	sd	s4,48(sp)
    802070d6:	f456                	sd	s5,40(sp)
    802070d8:	f05a                	sd	s6,32(sp)
    802070da:	1080                	addi	s0,sp,96
    802070dc:	8aaa                	mv	s5,a0
    802070de:	8a2e                	mv	s4,a1
    802070e0:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    802070e2:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    802070e6:	0001f517          	auipc	a0,0x1f
    802070ea:	b3a50513          	addi	a0,a0,-1222 # 80225c20 <cons>
    802070ee:	ffff9097          	auipc	ra,0xffff9
    802070f2:	600080e7          	jalr	1536(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    802070f6:	0001f497          	auipc	s1,0x1f
    802070fa:	b2a48493          	addi	s1,s1,-1238 # 80225c20 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    802070fe:	0001f917          	auipc	s2,0x1f
    80207102:	bba90913          	addi	s2,s2,-1094 # 80225cb8 <cons+0x98>
  while(n > 0){
    80207106:	0d305463          	blez	s3,802071ce <consoleread+0x106>
    while(cons.r == cons.w){
    8020710a:	0984a783          	lw	a5,152(s1)
    8020710e:	09c4a703          	lw	a4,156(s1)
    80207112:	0af71963          	bne	a4,a5,802071c4 <consoleread+0xfc>
      if(myproc()->killed){
    80207116:	ffffb097          	auipc	ra,0xffffb
    8020711a:	978080e7          	jalr	-1672(ra) # 80201a8e <myproc>
    8020711e:	591c                	lw	a5,48(a0)
    80207120:	e7ad                	bnez	a5,8020718a <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80207122:	85a6                	mv	a1,s1
    80207124:	854a                	mv	a0,s2
    80207126:	ffffb097          	auipc	ra,0xffffb
    8020712a:	208080e7          	jalr	520(ra) # 8020232e <sleep>
    while(cons.r == cons.w){
    8020712e:	0984a783          	lw	a5,152(s1)
    80207132:	09c4a703          	lw	a4,156(s1)
    80207136:	fef700e3          	beq	a4,a5,80207116 <consoleread+0x4e>
    8020713a:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    8020713c:	0001f717          	auipc	a4,0x1f
    80207140:	ae470713          	addi	a4,a4,-1308 # 80225c20 <cons>
    80207144:	0017869b          	addiw	a3,a5,1
    80207148:	08d72c23          	sw	a3,152(a4)
    8020714c:	07f7f693          	andi	a3,a5,127
    80207150:	9736                	add	a4,a4,a3
    80207152:	01874703          	lbu	a4,24(a4)
    80207156:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    8020715a:	4691                	li	a3,4
    8020715c:	04db8a63          	beq	s7,a3,802071b0 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80207160:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207164:	4685                	li	a3,1
    80207166:	faf40613          	addi	a2,s0,-81
    8020716a:	85d2                	mv	a1,s4
    8020716c:	8556                	mv	a0,s5
    8020716e:	ffffb097          	auipc	ra,0xffffb
    80207172:	416080e7          	jalr	1046(ra) # 80202584 <either_copyout>
    80207176:	57fd                	li	a5,-1
    80207178:	04f50a63          	beq	a0,a5,802071cc <consoleread+0x104>
      break;

    dst++;
    8020717c:	0a05                	addi	s4,s4,1
    --n;
    8020717e:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80207180:	47a9                	li	a5,10
    80207182:	06fb8163          	beq	s7,a5,802071e4 <consoleread+0x11c>
    80207186:	6be2                	ld	s7,24(sp)
    80207188:	bfbd                	j	80207106 <consoleread+0x3e>
        release(&cons.lock);
    8020718a:	0001f517          	auipc	a0,0x1f
    8020718e:	a9650513          	addi	a0,a0,-1386 # 80225c20 <cons>
    80207192:	ffff9097          	auipc	ra,0xffff9
    80207196:	5b0080e7          	jalr	1456(ra) # 80200742 <release>
        return -1;
    8020719a:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    8020719c:	60e6                	ld	ra,88(sp)
    8020719e:	6446                	ld	s0,80(sp)
    802071a0:	64a6                	ld	s1,72(sp)
    802071a2:	6906                	ld	s2,64(sp)
    802071a4:	79e2                	ld	s3,56(sp)
    802071a6:	7a42                	ld	s4,48(sp)
    802071a8:	7aa2                	ld	s5,40(sp)
    802071aa:	7b02                	ld	s6,32(sp)
    802071ac:	6125                	addi	sp,sp,96
    802071ae:	8082                	ret
      if(n < target){
    802071b0:	0009871b          	sext.w	a4,s3
    802071b4:	01677a63          	bgeu	a4,s6,802071c8 <consoleread+0x100>
        cons.r--;
    802071b8:	0001f717          	auipc	a4,0x1f
    802071bc:	b0f72023          	sw	a5,-1280(a4) # 80225cb8 <cons+0x98>
    802071c0:	6be2                	ld	s7,24(sp)
    802071c2:	a031                	j	802071ce <consoleread+0x106>
    802071c4:	ec5e                	sd	s7,24(sp)
    802071c6:	bf9d                	j	8020713c <consoleread+0x74>
    802071c8:	6be2                	ld	s7,24(sp)
    802071ca:	a011                	j	802071ce <consoleread+0x106>
    802071cc:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    802071ce:	0001f517          	auipc	a0,0x1f
    802071d2:	a5250513          	addi	a0,a0,-1454 # 80225c20 <cons>
    802071d6:	ffff9097          	auipc	ra,0xffff9
    802071da:	56c080e7          	jalr	1388(ra) # 80200742 <release>
  return target - n;
    802071de:	413b053b          	subw	a0,s6,s3
    802071e2:	bf6d                	j	8020719c <consoleread+0xd4>
    802071e4:	6be2                	ld	s7,24(sp)
    802071e6:	b7e5                	j	802071ce <consoleread+0x106>

00000000802071e8 <consputc>:
void consputc(int c) {
    802071e8:	1141                	addi	sp,sp,-16
    802071ea:	e422                	sd	s0,8(sp)
    802071ec:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    802071ee:	10000793          	li	a5,256
    802071f2:	00f50b63          	beq	a0,a5,80207208 <consputc+0x20>
    802071f6:	4581                	li	a1,0
    802071f8:	4601                	li	a2,0
    802071fa:	4681                	li	a3,0
    802071fc:	4885                	li	a7,1
    802071fe:	00000073          	ecall
}
    80207202:	6422                	ld	s0,8(sp)
    80207204:	0141                	addi	sp,sp,16
    80207206:	8082                	ret
    80207208:	4521                	li	a0,8
    8020720a:	4581                	li	a1,0
    8020720c:	4601                	li	a2,0
    8020720e:	4681                	li	a3,0
    80207210:	4885                	li	a7,1
    80207212:	00000073          	ecall
    80207216:	02000513          	li	a0,32
    8020721a:	00000073          	ecall
    8020721e:	4521                	li	a0,8
    80207220:	00000073          	ecall
}
    80207224:	bff9                	j	80207202 <consputc+0x1a>

0000000080207226 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80207226:	1101                	addi	sp,sp,-32
    80207228:	ec06                	sd	ra,24(sp)
    8020722a:	e822                	sd	s0,16(sp)
    8020722c:	e426                	sd	s1,8(sp)
    8020722e:	1000                	addi	s0,sp,32
    80207230:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80207232:	0001f517          	auipc	a0,0x1f
    80207236:	9ee50513          	addi	a0,a0,-1554 # 80225c20 <cons>
    8020723a:	ffff9097          	auipc	ra,0xffff9
    8020723e:	4b4080e7          	jalr	1204(ra) # 802006ee <acquire>

  switch(c){
    80207242:	47d5                	li	a5,21
    80207244:	0af48563          	beq	s1,a5,802072ee <consoleintr+0xc8>
    80207248:	0297c963          	blt	a5,s1,8020727a <consoleintr+0x54>
    8020724c:	47a1                	li	a5,8
    8020724e:	0ef48c63          	beq	s1,a5,80207346 <consoleintr+0x120>
    80207252:	47c1                	li	a5,16
    80207254:	10f49f63          	bne	s1,a5,80207372 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    80207258:	ffffb097          	auipc	ra,0xffffb
    8020725c:	396080e7          	jalr	918(ra) # 802025ee <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80207260:	0001f517          	auipc	a0,0x1f
    80207264:	9c050513          	addi	a0,a0,-1600 # 80225c20 <cons>
    80207268:	ffff9097          	auipc	ra,0xffff9
    8020726c:	4da080e7          	jalr	1242(ra) # 80200742 <release>
}
    80207270:	60e2                	ld	ra,24(sp)
    80207272:	6442                	ld	s0,16(sp)
    80207274:	64a2                	ld	s1,8(sp)
    80207276:	6105                	addi	sp,sp,32
    80207278:	8082                	ret
  switch(c){
    8020727a:	07f00793          	li	a5,127
    8020727e:	0cf48463          	beq	s1,a5,80207346 <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207282:	0001f717          	auipc	a4,0x1f
    80207286:	99e70713          	addi	a4,a4,-1634 # 80225c20 <cons>
    8020728a:	0a072783          	lw	a5,160(a4)
    8020728e:	09872703          	lw	a4,152(a4)
    80207292:	9f99                	subw	a5,a5,a4
    80207294:	07f00713          	li	a4,127
    80207298:	fcf764e3          	bltu	a4,a5,80207260 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    8020729c:	47b5                	li	a5,13
    8020729e:	0cf48d63          	beq	s1,a5,80207378 <consoleintr+0x152>
      consputc(c);
    802072a2:	8526                	mv	a0,s1
    802072a4:	00000097          	auipc	ra,0x0
    802072a8:	f44080e7          	jalr	-188(ra) # 802071e8 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802072ac:	0001f797          	auipc	a5,0x1f
    802072b0:	97478793          	addi	a5,a5,-1676 # 80225c20 <cons>
    802072b4:	0a07a703          	lw	a4,160(a5)
    802072b8:	0017069b          	addiw	a3,a4,1
    802072bc:	0006861b          	sext.w	a2,a3
    802072c0:	0ad7a023          	sw	a3,160(a5)
    802072c4:	07f77713          	andi	a4,a4,127
    802072c8:	97ba                	add	a5,a5,a4
    802072ca:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    802072ce:	47a9                	li	a5,10
    802072d0:	0cf48b63          	beq	s1,a5,802073a6 <consoleintr+0x180>
    802072d4:	4791                	li	a5,4
    802072d6:	0cf48863          	beq	s1,a5,802073a6 <consoleintr+0x180>
    802072da:	0001f797          	auipc	a5,0x1f
    802072de:	9de7a783          	lw	a5,-1570(a5) # 80225cb8 <cons+0x98>
    802072e2:	0807879b          	addiw	a5,a5,128
    802072e6:	f6f61de3          	bne	a2,a5,80207260 <consoleintr+0x3a>
    802072ea:	863e                	mv	a2,a5
    802072ec:	a86d                	j	802073a6 <consoleintr+0x180>
    802072ee:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    802072f0:	0001f717          	auipc	a4,0x1f
    802072f4:	93070713          	addi	a4,a4,-1744 # 80225c20 <cons>
    802072f8:	0a072783          	lw	a5,160(a4)
    802072fc:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207300:	0001f497          	auipc	s1,0x1f
    80207304:	92048493          	addi	s1,s1,-1760 # 80225c20 <cons>
    while(cons.e != cons.w &&
    80207308:	4929                	li	s2,10
    8020730a:	02f70a63          	beq	a4,a5,8020733e <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020730e:	37fd                	addiw	a5,a5,-1
    80207310:	07f7f713          	andi	a4,a5,127
    80207314:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80207316:	01874703          	lbu	a4,24(a4)
    8020731a:	03270463          	beq	a4,s2,80207342 <consoleintr+0x11c>
      cons.e--;
    8020731e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80207322:	10000513          	li	a0,256
    80207326:	00000097          	auipc	ra,0x0
    8020732a:	ec2080e7          	jalr	-318(ra) # 802071e8 <consputc>
    while(cons.e != cons.w &&
    8020732e:	0a04a783          	lw	a5,160(s1)
    80207332:	09c4a703          	lw	a4,156(s1)
    80207336:	fcf71ce3          	bne	a4,a5,8020730e <consoleintr+0xe8>
    8020733a:	6902                	ld	s2,0(sp)
    8020733c:	b715                	j	80207260 <consoleintr+0x3a>
    8020733e:	6902                	ld	s2,0(sp)
    80207340:	b705                	j	80207260 <consoleintr+0x3a>
    80207342:	6902                	ld	s2,0(sp)
    80207344:	bf31                	j	80207260 <consoleintr+0x3a>
    if(cons.e != cons.w){
    80207346:	0001f717          	auipc	a4,0x1f
    8020734a:	8da70713          	addi	a4,a4,-1830 # 80225c20 <cons>
    8020734e:	0a072783          	lw	a5,160(a4)
    80207352:	09c72703          	lw	a4,156(a4)
    80207356:	f0f705e3          	beq	a4,a5,80207260 <consoleintr+0x3a>
      cons.e--;
    8020735a:	37fd                	addiw	a5,a5,-1
    8020735c:	0001f717          	auipc	a4,0x1f
    80207360:	96f72223          	sw	a5,-1692(a4) # 80225cc0 <cons+0xa0>
      consputc(BACKSPACE);
    80207364:	10000513          	li	a0,256
    80207368:	00000097          	auipc	ra,0x0
    8020736c:	e80080e7          	jalr	-384(ra) # 802071e8 <consputc>
    80207370:	bdc5                	j	80207260 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207372:	ee0487e3          	beqz	s1,80207260 <consoleintr+0x3a>
    80207376:	b731                	j	80207282 <consoleintr+0x5c>
      consputc(c);
    80207378:	4529                	li	a0,10
    8020737a:	00000097          	auipc	ra,0x0
    8020737e:	e6e080e7          	jalr	-402(ra) # 802071e8 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80207382:	0001f797          	auipc	a5,0x1f
    80207386:	89e78793          	addi	a5,a5,-1890 # 80225c20 <cons>
    8020738a:	0a07a703          	lw	a4,160(a5)
    8020738e:	0017069b          	addiw	a3,a4,1
    80207392:	0006861b          	sext.w	a2,a3
    80207396:	0ad7a023          	sw	a3,160(a5)
    8020739a:	07f77713          	andi	a4,a4,127
    8020739e:	97ba                	add	a5,a5,a4
    802073a0:	4729                	li	a4,10
    802073a2:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802073a6:	0001f797          	auipc	a5,0x1f
    802073aa:	90c7ab23          	sw	a2,-1770(a5) # 80225cbc <cons+0x9c>
        wakeup(&cons.r);
    802073ae:	0001f517          	auipc	a0,0x1f
    802073b2:	90a50513          	addi	a0,a0,-1782 # 80225cb8 <cons+0x98>
    802073b6:	ffffb097          	auipc	ra,0xffffb
    802073ba:	0f4080e7          	jalr	244(ra) # 802024aa <wakeup>
    802073be:	b54d                	j	80207260 <consoleintr+0x3a>

00000000802073c0 <consoleinit>:

void
consoleinit(void)
{
    802073c0:	1101                	addi	sp,sp,-32
    802073c2:	ec06                	sd	ra,24(sp)
    802073c4:	e822                	sd	s0,16(sp)
    802073c6:	e426                	sd	s1,8(sp)
    802073c8:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    802073ca:	0001f497          	auipc	s1,0x1f
    802073ce:	85648493          	addi	s1,s1,-1962 # 80225c20 <cons>
    802073d2:	00003597          	auipc	a1,0x3
    802073d6:	8fe58593          	addi	a1,a1,-1794 # 80209cd0 <etext+0xcd0>
    802073da:	8526                	mv	a0,s1
    802073dc:	ffff9097          	auipc	ra,0xffff9
    802073e0:	2ce080e7          	jalr	718(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    802073e4:	0804ac23          	sw	zero,152(s1)
    802073e8:	0804ae23          	sw	zero,156(s1)
    802073ec:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    802073f0:	00008797          	auipc	a5,0x8
    802073f4:	a707b783          	ld	a5,-1424(a5) # 8020ee60 <_GLOBAL_OFFSET_TABLE_+0x58>
    802073f8:	00000717          	auipc	a4,0x0
    802073fc:	cd070713          	addi	a4,a4,-816 # 802070c8 <consoleread>
    80207400:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207402:	00000717          	auipc	a4,0x0
    80207406:	c3270713          	addi	a4,a4,-974 # 80207034 <consolewrite>
    8020740a:	ef98                	sd	a4,24(a5)
}
    8020740c:	60e2                	ld	ra,24(sp)
    8020740e:	6442                	ld	s0,16(sp)
    80207410:	64a2                	ld	s1,8(sp)
    80207412:	6105                	addi	sp,sp,32
    80207414:	8082                	ret

0000000080207416 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80207416:	1141                	addi	sp,sp,-16
    80207418:	e406                	sd	ra,8(sp)
    8020741a:	e022                	sd	s0,0(sp)
    8020741c:	0800                	addi	s0,sp,16
  if(i >= NUM)
    8020741e:	479d                	li	a5,7
    80207420:	04a7cb63          	blt	a5,a0,80207476 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80207424:	0001f717          	auipc	a4,0x1f
    80207428:	bdc70713          	addi	a4,a4,-1060 # 80226000 <disk>
    8020742c:	972a                	add	a4,a4,a0
    8020742e:	6789                	lui	a5,0x2
    80207430:	97ba                	add	a5,a5,a4
    80207432:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80207436:	eba1                	bnez	a5,80207486 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80207438:	00451713          	slli	a4,a0,0x4
    8020743c:	00021797          	auipc	a5,0x21
    80207440:	bc47b783          	ld	a5,-1084(a5) # 80228000 <disk+0x2000>
    80207444:	97ba                	add	a5,a5,a4
    80207446:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    8020744a:	0001f717          	auipc	a4,0x1f
    8020744e:	bb670713          	addi	a4,a4,-1098 # 80226000 <disk>
    80207452:	972a                	add	a4,a4,a0
    80207454:	6789                	lui	a5,0x2
    80207456:	97ba                	add	a5,a5,a4
    80207458:	4705                	li	a4,1
    8020745a:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    8020745e:	00021517          	auipc	a0,0x21
    80207462:	bba50513          	addi	a0,a0,-1094 # 80228018 <disk+0x2018>
    80207466:	ffffb097          	auipc	ra,0xffffb
    8020746a:	044080e7          	jalr	68(ra) # 802024aa <wakeup>
}
    8020746e:	60a2                	ld	ra,8(sp)
    80207470:	6402                	ld	s0,0(sp)
    80207472:	0141                	addi	sp,sp,16
    80207474:	8082                	ret
    panic("virtio_disk_intr 1");
    80207476:	00003517          	auipc	a0,0x3
    8020747a:	86250513          	addi	a0,a0,-1950 # 80209cd8 <etext+0xcd8>
    8020747e:	ffff9097          	auipc	ra,0xffff9
    80207482:	cc6080e7          	jalr	-826(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    80207486:	00003517          	auipc	a0,0x3
    8020748a:	86a50513          	addi	a0,a0,-1942 # 80209cf0 <etext+0xcf0>
    8020748e:	ffff9097          	auipc	ra,0xffff9
    80207492:	cb6080e7          	jalr	-842(ra) # 80200144 <panic>

0000000080207496 <virtio_disk_init>:
{
    80207496:	1141                	addi	sp,sp,-16
    80207498:	e406                	sd	ra,8(sp)
    8020749a:	e022                	sd	s0,0(sp)
    8020749c:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    8020749e:	00003597          	auipc	a1,0x3
    802074a2:	86a58593          	addi	a1,a1,-1942 # 80209d08 <etext+0xd08>
    802074a6:	00021517          	auipc	a0,0x21
    802074aa:	c0250513          	addi	a0,a0,-1022 # 802280a8 <disk+0x20a8>
    802074ae:	ffff9097          	auipc	ra,0xffff9
    802074b2:	1fc080e7          	jalr	508(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802074b6:	03f107b7          	lui	a5,0x3f10
    802074ba:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074bc:	07b2                	slli	a5,a5,0xc
    802074be:	4398                	lw	a4,0(a5)
    802074c0:	2701                	sext.w	a4,a4
    802074c2:	747277b7          	lui	a5,0x74727
    802074c6:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    802074ca:	12f71563          	bne	a4,a5,802075f4 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802074ce:	03f107b7          	lui	a5,0x3f10
    802074d2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074d4:	07b2                	slli	a5,a5,0xc
    802074d6:	0791                	addi	a5,a5,4
    802074d8:	439c                	lw	a5,0(a5)
    802074da:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802074dc:	4705                	li	a4,1
    802074de:	10e79b63          	bne	a5,a4,802075f4 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    802074e2:	03f107b7          	lui	a5,0x3f10
    802074e6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074e8:	07b2                	slli	a5,a5,0xc
    802074ea:	07a1                	addi	a5,a5,8
    802074ec:	439c                	lw	a5,0(a5)
    802074ee:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802074f0:	4709                	li	a4,2
    802074f2:	10e79163          	bne	a5,a4,802075f4 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    802074f6:	03f107b7          	lui	a5,0x3f10
    802074fa:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074fc:	07b2                	slli	a5,a5,0xc
    802074fe:	47d8                	lw	a4,12(a5)
    80207500:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207502:	554d47b7          	lui	a5,0x554d4
    80207506:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020750a:	0ef71563          	bne	a4,a5,802075f4 <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020750e:	03f107b7          	lui	a5,0x3f10
    80207512:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207514:	07b2                	slli	a5,a5,0xc
    80207516:	4705                	li	a4,1
    80207518:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020751a:	470d                	li	a4,3
    8020751c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8020751e:	03f10737          	lui	a4,0x3f10
    80207522:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207524:	0732                	slli	a4,a4,0xc
    80207526:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80207528:	c7ffe737          	lui	a4,0xc7ffe
    8020752c:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dd575f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80207530:	8ef9                	and	a3,a3,a4
    80207532:	03f10737          	lui	a4,0x3f10
    80207536:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207538:	0732                	slli	a4,a4,0xc
    8020753a:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020753c:	472d                	li	a4,11
    8020753e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207540:	473d                	li	a4,15
    80207542:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80207544:	03f107b7          	lui	a5,0x3f10
    80207548:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020754a:	07b2                	slli	a5,a5,0xc
    8020754c:	6705                	lui	a4,0x1
    8020754e:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80207550:	03f107b7          	lui	a5,0x3f10
    80207554:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207556:	07b2                	slli	a5,a5,0xc
    80207558:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    8020755c:	03f107b7          	lui	a5,0x3f10
    80207560:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207562:	07b2                	slli	a5,a5,0xc
    80207564:	03478793          	addi	a5,a5,52
    80207568:	439c                	lw	a5,0(a5)
    8020756a:	2781                	sext.w	a5,a5
  if(max == 0)
    8020756c:	cfc1                	beqz	a5,80207604 <virtio_disk_init+0x16e>
  if(max < NUM)
    8020756e:	471d                	li	a4,7
    80207570:	0af77263          	bgeu	a4,a5,80207614 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80207574:	03f107b7          	lui	a5,0x3f10
    80207578:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020757a:	07b2                	slli	a5,a5,0xc
    8020757c:	4721                	li	a4,8
    8020757e:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80207580:	6609                	lui	a2,0x2
    80207582:	4581                	li	a1,0
    80207584:	0001f517          	auipc	a0,0x1f
    80207588:	a7c50513          	addi	a0,a0,-1412 # 80226000 <disk>
    8020758c:	ffff9097          	auipc	ra,0xffff9
    80207590:	1fe080e7          	jalr	510(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    80207594:	0001f697          	auipc	a3,0x1f
    80207598:	a6c68693          	addi	a3,a3,-1428 # 80226000 <disk>
    8020759c:	00c6d713          	srli	a4,a3,0xc
    802075a0:	2701                	sext.w	a4,a4
    802075a2:	03f107b7          	lui	a5,0x3f10
    802075a6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802075a8:	07b2                	slli	a5,a5,0xc
    802075aa:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    802075ac:	00021797          	auipc	a5,0x21
    802075b0:	a5478793          	addi	a5,a5,-1452 # 80228000 <disk+0x2000>
    802075b4:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    802075b6:	0001f717          	auipc	a4,0x1f
    802075ba:	aca70713          	addi	a4,a4,-1334 # 80226080 <disk+0x80>
    802075be:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    802075c0:	00020717          	auipc	a4,0x20
    802075c4:	a4070713          	addi	a4,a4,-1472 # 80227000 <disk+0x1000>
    802075c8:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    802075ca:	4705                	li	a4,1
    802075cc:	00e78c23          	sb	a4,24(a5)
    802075d0:	00e78ca3          	sb	a4,25(a5)
    802075d4:	00e78d23          	sb	a4,26(a5)
    802075d8:	00e78da3          	sb	a4,27(a5)
    802075dc:	00e78e23          	sb	a4,28(a5)
    802075e0:	00e78ea3          	sb	a4,29(a5)
    802075e4:	00e78f23          	sb	a4,30(a5)
    802075e8:	00e78fa3          	sb	a4,31(a5)
}
    802075ec:	60a2                	ld	ra,8(sp)
    802075ee:	6402                	ld	s0,0(sp)
    802075f0:	0141                	addi	sp,sp,16
    802075f2:	8082                	ret
    panic("could not find virtio disk");
    802075f4:	00002517          	auipc	a0,0x2
    802075f8:	72450513          	addi	a0,a0,1828 # 80209d18 <etext+0xd18>
    802075fc:	ffff9097          	auipc	ra,0xffff9
    80207600:	b48080e7          	jalr	-1208(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207604:	00002517          	auipc	a0,0x2
    80207608:	73450513          	addi	a0,a0,1844 # 80209d38 <etext+0xd38>
    8020760c:	ffff9097          	auipc	ra,0xffff9
    80207610:	b38080e7          	jalr	-1224(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80207614:	00002517          	auipc	a0,0x2
    80207618:	74450513          	addi	a0,a0,1860 # 80209d58 <etext+0xd58>
    8020761c:	ffff9097          	auipc	ra,0xffff9
    80207620:	b28080e7          	jalr	-1240(ra) # 80200144 <panic>

0000000080207624 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80207624:	7119                	addi	sp,sp,-128
    80207626:	fc86                	sd	ra,120(sp)
    80207628:	f8a2                	sd	s0,112(sp)
    8020762a:	f4a6                	sd	s1,104(sp)
    8020762c:	f0ca                	sd	s2,96(sp)
    8020762e:	ecce                	sd	s3,88(sp)
    80207630:	e8d2                	sd	s4,80(sp)
    80207632:	e4d6                	sd	s5,72(sp)
    80207634:	e0da                	sd	s6,64(sp)
    80207636:	fc5e                	sd	s7,56(sp)
    80207638:	f862                	sd	s8,48(sp)
    8020763a:	f466                	sd	s9,40(sp)
    8020763c:	0100                	addi	s0,sp,128
    8020763e:	8a2a                	mv	s4,a0
    80207640:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80207642:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    80207646:	00021517          	auipc	a0,0x21
    8020764a:	a6250513          	addi	a0,a0,-1438 # 802280a8 <disk+0x20a8>
    8020764e:	ffff9097          	auipc	ra,0xffff9
    80207652:	0a0080e7          	jalr	160(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    80207656:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    80207658:	44a1                	li	s1,8
      disk.free[i] = 0;
    8020765a:	0001fb97          	auipc	s7,0x1f
    8020765e:	9a6b8b93          	addi	s7,s7,-1626 # 80226000 <disk>
    80207662:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    80207664:	4a8d                	li	s5,3
    80207666:	a88d                	j	802076d8 <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    80207668:	00fb8733          	add	a4,s7,a5
    8020766c:	975a                	add	a4,a4,s6
    8020766e:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80207672:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80207674:	0207c563          	bltz	a5,8020769e <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    80207678:	2905                	addiw	s2,s2,1
    8020767a:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    8020767c:	19590f63          	beq	s2,s5,8020781a <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    80207680:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80207682:	00021717          	auipc	a4,0x21
    80207686:	99670713          	addi	a4,a4,-1642 # 80228018 <disk+0x2018>
    8020768a:	87ce                	mv	a5,s3
    if(disk.free[i]){
    8020768c:	00074683          	lbu	a3,0(a4)
    80207690:	fee1                	bnez	a3,80207668 <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    80207692:	2785                	addiw	a5,a5,1
    80207694:	0705                	addi	a4,a4,1
    80207696:	fe979be3          	bne	a5,s1,8020768c <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    8020769a:	57fd                	li	a5,-1
    8020769c:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    8020769e:	03205163          	blez	s2,802076c0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802076a2:	f9042503          	lw	a0,-112(s0)
    802076a6:	00000097          	auipc	ra,0x0
    802076aa:	d70080e7          	jalr	-656(ra) # 80207416 <free_desc>
      for(int j = 0; j < i; j++)
    802076ae:	4785                	li	a5,1
    802076b0:	0127d863          	bge	a5,s2,802076c0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802076b4:	f9442503          	lw	a0,-108(s0)
    802076b8:	00000097          	auipc	ra,0x0
    802076bc:	d5e080e7          	jalr	-674(ra) # 80207416 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802076c0:	00021597          	auipc	a1,0x21
    802076c4:	9e858593          	addi	a1,a1,-1560 # 802280a8 <disk+0x20a8>
    802076c8:	00021517          	auipc	a0,0x21
    802076cc:	95050513          	addi	a0,a0,-1712 # 80228018 <disk+0x2018>
    802076d0:	ffffb097          	auipc	ra,0xffffb
    802076d4:	c5e080e7          	jalr	-930(ra) # 8020232e <sleep>
  for(int i = 0; i < 3; i++){
    802076d8:	f9040613          	addi	a2,s0,-112
    802076dc:	894e                	mv	s2,s3
    802076de:	b74d                	j	80207680 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    802076e0:	00021717          	auipc	a4,0x21
    802076e4:	92073703          	ld	a4,-1760(a4) # 80228000 <disk+0x2000>
    802076e8:	973e                	add	a4,a4,a5
    802076ea:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    802076ee:	0001f517          	auipc	a0,0x1f
    802076f2:	91250513          	addi	a0,a0,-1774 # 80226000 <disk>
    802076f6:	00021717          	auipc	a4,0x21
    802076fa:	90a70713          	addi	a4,a4,-1782 # 80228000 <disk+0x2000>
    802076fe:	6314                	ld	a3,0(a4)
    80207700:	96be                	add	a3,a3,a5
    80207702:	00c6d603          	lhu	a2,12(a3)
    80207706:	00166613          	ori	a2,a2,1
    8020770a:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020770e:	f9842683          	lw	a3,-104(s0)
    80207712:	6310                	ld	a2,0(a4)
    80207714:	97b2                	add	a5,a5,a2
    80207716:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    8020771a:	20048613          	addi	a2,s1,512
    8020771e:	0612                	slli	a2,a2,0x4
    80207720:	962a                	add	a2,a2,a0
    80207722:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80207726:	00469793          	slli	a5,a3,0x4
    8020772a:	630c                	ld	a1,0(a4)
    8020772c:	95be                	add	a1,a1,a5
    8020772e:	6689                	lui	a3,0x2
    80207730:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80207734:	96ce                	add	a3,a3,s3
    80207736:	96aa                	add	a3,a3,a0
    80207738:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    8020773a:	6314                	ld	a3,0(a4)
    8020773c:	96be                	add	a3,a3,a5
    8020773e:	4585                	li	a1,1
    80207740:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80207742:	6314                	ld	a3,0(a4)
    80207744:	96be                	add	a3,a3,a5
    80207746:	4509                	li	a0,2
    80207748:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    8020774c:	6314                	ld	a3,0(a4)
    8020774e:	97b6                	add	a5,a5,a3
    80207750:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80207754:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    80207758:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    8020775c:	6714                	ld	a3,8(a4)
    8020775e:	0026d783          	lhu	a5,2(a3)
    80207762:	8b9d                	andi	a5,a5,7
    80207764:	0789                	addi	a5,a5,2
    80207766:	0786                	slli	a5,a5,0x1
    80207768:	96be                	add	a3,a3,a5
    8020776a:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    8020776e:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80207772:	6718                	ld	a4,8(a4)
    80207774:	00275783          	lhu	a5,2(a4)
    80207778:	2785                	addiw	a5,a5,1
    8020777a:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    8020777e:	03f107b7          	lui	a5,0x3f10
    80207782:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207784:	07b2                	slli	a5,a5,0xc
    80207786:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    8020778a:	004a2783          	lw	a5,4(s4)
    8020778e:	02b79163          	bne	a5,a1,802077b0 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    80207792:	00021917          	auipc	s2,0x21
    80207796:	91690913          	addi	s2,s2,-1770 # 802280a8 <disk+0x20a8>
  while(b->disk == 1) {
    8020779a:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    8020779c:	85ca                	mv	a1,s2
    8020779e:	8552                	mv	a0,s4
    802077a0:	ffffb097          	auipc	ra,0xffffb
    802077a4:	b8e080e7          	jalr	-1138(ra) # 8020232e <sleep>
  while(b->disk == 1) {
    802077a8:	004a2783          	lw	a5,4(s4)
    802077ac:	fe9788e3          	beq	a5,s1,8020779c <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    802077b0:	f9042483          	lw	s1,-112(s0)
    802077b4:	20048713          	addi	a4,s1,512
    802077b8:	0712                	slli	a4,a4,0x4
    802077ba:	0001f797          	auipc	a5,0x1f
    802077be:	84678793          	addi	a5,a5,-1978 # 80226000 <disk>
    802077c2:	97ba                	add	a5,a5,a4
    802077c4:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802077c8:	00021917          	auipc	s2,0x21
    802077cc:	83890913          	addi	s2,s2,-1992 # 80228000 <disk+0x2000>
    802077d0:	a019                	j	802077d6 <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    802077d2:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802077d6:	8526                	mv	a0,s1
    802077d8:	00000097          	auipc	ra,0x0
    802077dc:	c3e080e7          	jalr	-962(ra) # 80207416 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802077e0:	0492                	slli	s1,s1,0x4
    802077e2:	00093783          	ld	a5,0(s2)
    802077e6:	97a6                	add	a5,a5,s1
    802077e8:	00c7d703          	lhu	a4,12(a5)
    802077ec:	8b05                	andi	a4,a4,1
    802077ee:	f375                	bnez	a4,802077d2 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    802077f0:	00021517          	auipc	a0,0x21
    802077f4:	8b850513          	addi	a0,a0,-1864 # 802280a8 <disk+0x20a8>
    802077f8:	ffff9097          	auipc	ra,0xffff9
    802077fc:	f4a080e7          	jalr	-182(ra) # 80200742 <release>
}
    80207800:	70e6                	ld	ra,120(sp)
    80207802:	7446                	ld	s0,112(sp)
    80207804:	74a6                	ld	s1,104(sp)
    80207806:	7906                	ld	s2,96(sp)
    80207808:	69e6                	ld	s3,88(sp)
    8020780a:	6a46                	ld	s4,80(sp)
    8020780c:	6aa6                	ld	s5,72(sp)
    8020780e:	6b06                	ld	s6,64(sp)
    80207810:	7be2                	ld	s7,56(sp)
    80207812:	7c42                	ld	s8,48(sp)
    80207814:	7ca2                	ld	s9,40(sp)
    80207816:	6109                	addi	sp,sp,128
    80207818:	8082                	ret
  if(write)
    8020781a:	018037b3          	snez	a5,s8
    8020781e:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80207822:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80207826:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    8020782a:	ffffa097          	auipc	ra,0xffffa
    8020782e:	264080e7          	jalr	612(ra) # 80201a8e <myproc>
    80207832:	f9042483          	lw	s1,-112(s0)
    80207836:	00449993          	slli	s3,s1,0x4
    8020783a:	00020917          	auipc	s2,0x20
    8020783e:	7c690913          	addi	s2,s2,1990 # 80228000 <disk+0x2000>
    80207842:	00093a83          	ld	s5,0(s2)
    80207846:	9ace                	add	s5,s5,s3
    80207848:	f8040593          	addi	a1,s0,-128
    8020784c:	6d28                	ld	a0,88(a0)
    8020784e:	ffff9097          	auipc	ra,0xffff9
    80207852:	3c2080e7          	jalr	962(ra) # 80200c10 <kwalkaddr>
    80207856:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    8020785a:	00093783          	ld	a5,0(s2)
    8020785e:	97ce                	add	a5,a5,s3
    80207860:	4741                	li	a4,16
    80207862:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80207864:	00093783          	ld	a5,0(s2)
    80207868:	97ce                	add	a5,a5,s3
    8020786a:	4705                	li	a4,1
    8020786c:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80207870:	f9442783          	lw	a5,-108(s0)
    80207874:	00093703          	ld	a4,0(s2)
    80207878:	974e                	add	a4,a4,s3
    8020787a:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    8020787e:	0792                	slli	a5,a5,0x4
    80207880:	00093703          	ld	a4,0(s2)
    80207884:	973e                	add	a4,a4,a5
    80207886:	058a0693          	addi	a3,s4,88
    8020788a:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    8020788c:	00093703          	ld	a4,0(s2)
    80207890:	973e                	add	a4,a4,a5
    80207892:	20000693          	li	a3,512
    80207896:	c714                	sw	a3,8(a4)
  if(write)
    80207898:	e40c14e3          	bnez	s8,802076e0 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    8020789c:	00020717          	auipc	a4,0x20
    802078a0:	76473703          	ld	a4,1892(a4) # 80228000 <disk+0x2000>
    802078a4:	973e                	add	a4,a4,a5
    802078a6:	4689                	li	a3,2
    802078a8:	00d71623          	sh	a3,12(a4)
    802078ac:	b589                	j	802076ee <virtio_disk_rw+0xca>

00000000802078ae <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802078ae:	1101                	addi	sp,sp,-32
    802078b0:	ec06                	sd	ra,24(sp)
    802078b2:	e822                	sd	s0,16(sp)
    802078b4:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    802078b6:	00020517          	auipc	a0,0x20
    802078ba:	7f250513          	addi	a0,a0,2034 # 802280a8 <disk+0x20a8>
    802078be:	ffff9097          	auipc	ra,0xffff9
    802078c2:	e30080e7          	jalr	-464(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802078c6:	00020717          	auipc	a4,0x20
    802078ca:	73a70713          	addi	a4,a4,1850 # 80228000 <disk+0x2000>
    802078ce:	02075783          	lhu	a5,32(a4)
    802078d2:	6b18                	ld	a4,16(a4)
    802078d4:	00275683          	lhu	a3,2(a4)
    802078d8:	8ebd                	xor	a3,a3,a5
    802078da:	8a9d                	andi	a3,a3,7
    802078dc:	ceb9                	beqz	a3,8020793a <virtio_disk_intr+0x8c>
    802078de:	e426                	sd	s1,8(sp)
    802078e0:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    802078e2:	0001e917          	auipc	s2,0x1e
    802078e6:	71e90913          	addi	s2,s2,1822 # 80226000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    802078ea:	00020497          	auipc	s1,0x20
    802078ee:	71648493          	addi	s1,s1,1814 # 80228000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    802078f2:	078e                	slli	a5,a5,0x3
    802078f4:	973e                	add	a4,a4,a5
    802078f6:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    802078f8:	20078713          	addi	a4,a5,512
    802078fc:	0712                	slli	a4,a4,0x4
    802078fe:	974a                	add	a4,a4,s2
    80207900:	03074703          	lbu	a4,48(a4)
    80207904:	e335                	bnez	a4,80207968 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80207906:	20078793          	addi	a5,a5,512
    8020790a:	0792                	slli	a5,a5,0x4
    8020790c:	97ca                	add	a5,a5,s2
    8020790e:	7798                	ld	a4,40(a5)
    80207910:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80207914:	7788                	ld	a0,40(a5)
    80207916:	ffffb097          	auipc	ra,0xffffb
    8020791a:	b94080e7          	jalr	-1132(ra) # 802024aa <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020791e:	0204d783          	lhu	a5,32(s1)
    80207922:	2785                	addiw	a5,a5,1
    80207924:	8b9d                	andi	a5,a5,7
    80207926:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    8020792a:	6898                	ld	a4,16(s1)
    8020792c:	00275683          	lhu	a3,2(a4)
    80207930:	8a9d                	andi	a3,a3,7
    80207932:	fcf690e3          	bne	a3,a5,802078f2 <virtio_disk_intr+0x44>
    80207936:	64a2                	ld	s1,8(sp)
    80207938:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    8020793a:	03f107b7          	lui	a5,0x3f10
    8020793e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207940:	07b2                	slli	a5,a5,0xc
    80207942:	53b8                	lw	a4,96(a5)
    80207944:	8b0d                	andi	a4,a4,3
    80207946:	03f107b7          	lui	a5,0x3f10
    8020794a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020794c:	07b2                	slli	a5,a5,0xc
    8020794e:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80207950:	00020517          	auipc	a0,0x20
    80207954:	75850513          	addi	a0,a0,1880 # 802280a8 <disk+0x20a8>
    80207958:	ffff9097          	auipc	ra,0xffff9
    8020795c:	dea080e7          	jalr	-534(ra) # 80200742 <release>
}
    80207960:	60e2                	ld	ra,24(sp)
    80207962:	6442                	ld	s0,16(sp)
    80207964:	6105                	addi	sp,sp,32
    80207966:	8082                	ret
      panic("virtio_disk_intr status");
    80207968:	00002517          	auipc	a0,0x2
    8020796c:	41050513          	addi	a0,a0,1040 # 80209d78 <etext+0xd78>
    80207970:	ffff8097          	auipc	ra,0xffff8
    80207974:	7d4080e7          	jalr	2004(ra) # 80200144 <panic>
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
