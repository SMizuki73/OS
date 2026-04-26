
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	e4213103          	ld	sp,-446(sp) # 8020ee48 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    8020009a:	172080e7          	jalr	370(ra) # 80207208 <consputc>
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
    802000d0:	13c080e7          	jalr	316(ra) # 80207208 <consputc>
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
    80200236:	fd6080e7          	jalr	-42(ra) # 80207208 <consputc>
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
    802002ca:	f42080e7          	jalr	-190(ra) # 80207208 <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00007097          	auipc	ra,0x7
    802002d6:	f36080e7          	jalr	-202(ra) # 80207208 <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00007097          	auipc	ra,0x7
    802002ea:	f22080e7          	jalr	-222(ra) # 80207208 <consputc>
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
    80200310:	efc080e7          	jalr	-260(ra) # 80207208 <consputc>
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
    80200332:	eda080e7          	jalr	-294(ra) # 80207208 <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00007097          	auipc	ra,0x7
    8020033e:	ece080e7          	jalr	-306(ra) # 80207208 <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00007097          	auipc	ra,0x7
    80200348:	ec4080e7          	jalr	-316(ra) # 80207208 <consputc>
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
    80200480:	9a47b783          	ld	a5,-1628(a5) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020056c:	8b853503          	ld	a0,-1864(a0) # 8020ee20 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200a3a:	582080e7          	jalr	1410(ra) # 80206fb8 <plicinithart>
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
    80200a5a:	98a080e7          	jalr	-1654(ra) # 802073e0 <consoleinit>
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
    80200a8a:	9d8080e7          	jalr	-1576(ra) # 8020545e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	de6080e7          	jalr	-538(ra) # 80202874 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	f56080e7          	jalr	-170(ra) # 802019ec <procinit>
    plicinit();
    80200a9e:	00006097          	auipc	ra,0x6
    80200aa2:	4fc080e7          	jalr	1276(ra) # 80206f9a <plicinit>
    plicinithart();
    80200aa6:	00006097          	auipc	ra,0x6
    80200aaa:	512080e7          	jalr	1298(ra) # 80206fb8 <plicinithart>
    disk_init();
    80200aae:	00005097          	auipc	ra,0x5
    80200ab2:	a4c080e7          	jalr	-1460(ra) # 802054fa <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	c32080e7          	jalr	-974(ra) # 802036e8 <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	034080e7          	jalr	52(ra) # 80203af2 <fileinit>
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
    80200de8:	0344b483          	ld	s1,52(s1) # 8020ee18 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e24:	fe05b583          	ld	a1,-32(a1) # 8020ee00 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201b06:	11e080e7          	jalr	286(ra) # 80205c20 <fat32_init>
    myproc()->cwd = ename("/");
    80201b0a:	00000097          	auipc	ra,0x0
    80201b0e:	f84080e7          	jalr	-124(ra) # 80201a8e <myproc>
    80201b12:	84aa                	mv	s1,a0
    80201b14:	00008517          	auipc	a0,0x8
    80201b18:	b1450513          	addi	a0,a0,-1260 # 80209628 <etext+0x628>
    80201b1c:	00005097          	auipc	ra,0x5
    80201b20:	444080e7          	jalr	1092(ra) # 80206f60 <ename>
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
    80201b92:	2726b683          	ld	a3,626(a3) # 8020ee00 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201dbe:	ed068693          	addi	a3,a3,-304 # ed0 <_entry-0x801ff130>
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
    80201f5c:	c5c080e7          	jalr	-932(ra) # 80203bb4 <filedup>
    80201f60:	00a93023          	sd	a0,0(s2)
    80201f64:	b7e5                	j	80201f4c <clone+0xb6>
  np->cwd = edup(p->cwd);
    80201f66:	158ab503          	ld	a0,344(s5)
    80201f6a:	00004097          	auipc	ra,0x4
    80201f6e:	558080e7          	jalr	1368(ra) # 802064c2 <edup>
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
    8020207e:	dc6bbb83          	ld	s7,-570(s7) # 8020ee40 <_GLOBAL_OFFSET_TABLE_+0x48>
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
    80202236:	9d4080e7          	jalr	-1580(ra) # 80203c06 <fileclose>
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
    80202252:	556080e7          	jalr	1366(ra) # 802067a4 <eput>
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
    80202642:	89ab8b93          	addi	s7,s7,-1894 # 8020ded8 <states.0>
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
    80202880:	5947b783          	ld	a5,1428(a5) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x18>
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
    802028a4:	be6080e7          	jalr	-1050(ra) # 80205486 <set_next_timeout>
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
    802028ce:	5366b683          	ld	a3,1334(a3) # 8020ee00 <_GLOBAL_OFFSET_TABLE_+0x8>
    802028d2:	0000c717          	auipc	a4,0xc
    802028d6:	55e73703          	ld	a4,1374(a4) # 8020ee30 <_GLOBAL_OFFSET_TABLE_+0x38>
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
    8020292e:	4de73703          	ld	a4,1246(a4) # 8020ee08 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    80202984:	67a080e7          	jalr	1658(ra) # 80206ffa <plic_claim>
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
    802029ba:	66e080e7          	jalr	1646(ra) # 80207024 <plic_complete>
		return 1;
    802029be:	4505                	li	a0,1
    802029c0:	64a2                	ld	s1,8(sp)
    802029c2:	bf55                	j	80202976 <devintr+0x28>
				consoleintr(c);
    802029c4:	00005097          	auipc	ra,0x5
    802029c8:	882080e7          	jalr	-1918(ra) # 80207246 <consoleintr>
    802029cc:	b7e5                	j	802029b4 <devintr+0x66>
			disk_intr();
    802029ce:	00003097          	auipc	ra,0x3
    802029d2:	b78080e7          	jalr	-1160(ra) # 80205546 <disk_intr>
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
    802029f0:	ac0080e7          	jalr	-1344(ra) # 802054ac <timer_tick>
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
    80202a14:	4007b783          	ld	a5,1024(a5) # 8020ee10 <_GLOBAL_OFFSET_TABLE_+0x18>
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
    8020305a:	eaa78793          	addi	a5,a5,-342 # 8020df00 <syscalls>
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
    8020307e:	6ae78793          	addi	a5,a5,1710 # 8020e728 <sysnames>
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
    802031cc:	122080e7          	jalr	290(ra) # 802042ea <exec>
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
    802033ae:	a7e53503          	ld	a0,-1410(a0) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033b2:	ffffd097          	auipc	ra,0xffffd
    802033b6:	33c080e7          	jalr	828(ra) # 802006ee <acquire>
  ticks0 = ticks;
    802033ba:	0000c797          	auipc	a5,0xc
    802033be:	a7e7b783          	ld	a5,-1410(a5) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    802033d4:	a589b983          	ld	s3,-1448(s3) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
    802033d8:	0000c497          	auipc	s1,0xc
    802033dc:	a604b483          	ld	s1,-1440(s1) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    8020340e:	a1e53503          	ld	a0,-1506(a0) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    8020342c:	a0053503          	ld	a0,-1536(a0) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203482:	9aa53503          	ld	a0,-1622(a0) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203486:	ffffd097          	auipc	ra,0xffffd
    8020348a:	268080e7          	jalr	616(ra) # 802006ee <acquire>
  xticks = ticks;
    8020348e:	0000c797          	auipc	a5,0xc
    80203492:	9aa7b783          	ld	a5,-1622(a5) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203496:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203498:	0000c517          	auipc	a0,0xc
    8020349c:	99053503          	ld	a0,-1648(a0) # 8020ee28 <_GLOBAL_OFFSET_TABLE_+0x30>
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
    80203510:	92c7b783          	ld	a5,-1748(a5) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80203544:	8f87b783          	ld	a5,-1800(a5) # 8020ee38 <_GLOBAL_OFFSET_TABLE_+0x40>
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

uint64
sys_brk(void)
{
    80203678:	7179                	addi	sp,sp,-48
    8020367a:	f406                	sd	ra,40(sp)
    8020367c:	f022                	sd	s0,32(sp)
    8020367e:	ec26                	sd	s1,24(sp)
    80203680:	e84a                	sd	s2,16(sp)
    80203682:	1800                	addi	s0,sp,48
  uint64 target_addr;
  struct proc *p = myproc();
    80203684:	ffffe097          	auipc	ra,0xffffe
    80203688:	40a080e7          	jalr	1034(ra) # 80201a8e <myproc>
    8020368c:	84aa                	mv	s1,a0
  uint64 current_sz = p->sz; // 获取当前堆顶位置
    8020368e:	04853903          	ld	s2,72(a0)

  // 获取参数 addr
  if(argaddr(0, &target_addr) < 0)
    80203692:	fd840593          	addi	a1,s0,-40
    80203696:	4501                	li	a0,0
    80203698:	00000097          	auipc	ra,0x0
    8020369c:	93a080e7          	jalr	-1734(ra) # 80202fd2 <argaddr>
    802036a0:	00054b63          	bltz	a0,802036b6 <sys_brk+0x3e>
    return current_sz; // 获取参数失败，返回当前大小

  //brk(0) 直接返回当前堆位置
  if(target_addr == 0)
    802036a4:	fd843503          	ld	a0,-40(s0)
    802036a8:	c519                	beqz	a0,802036b6 <sys_brk+0x3e>
    return current_sz;

  // xv6 的 growproc 是按“增量”分配的 (正数扩容，负数缩容)
  // 而 brk 传入的是“目标绝对地址”，需要做个减法转换
  if(target_addr > current_sz) {
    802036aa:	00a96d63          	bltu	s2,a0,802036c4 <sys_brk+0x4c>
    // 扩大内存
    if(growproc(target_addr - current_sz) < 0) {
      return current_sz; // 分配失败，返回原来的堆位置
    }
  } else if (target_addr < current_sz) {
    802036ae:	03256463          	bltu	a0,s2,802036d6 <sys_brk+0x5e>
      return current_sz; 
    }
  }

  // 成功后，返回全新的堆顶位置
  return p->sz; 
    802036b2:	0484b903          	ld	s2,72(s1)
    802036b6:	854a                	mv	a0,s2
    802036b8:	70a2                	ld	ra,40(sp)
    802036ba:	7402                	ld	s0,32(sp)
    802036bc:	64e2                	ld	s1,24(sp)
    802036be:	6942                	ld	s2,16(sp)
    802036c0:	6145                	addi	sp,sp,48
    802036c2:	8082                	ret
    if(growproc(target_addr - current_sz) < 0) {
    802036c4:	4125053b          	subw	a0,a0,s2
    802036c8:	ffffe097          	auipc	ra,0xffffe
    802036cc:	752080e7          	jalr	1874(ra) # 80201e1a <growproc>
    802036d0:	fe0551e3          	bgez	a0,802036b2 <sys_brk+0x3a>
    802036d4:	b7cd                	j	802036b6 <sys_brk+0x3e>
    if(growproc(target_addr - current_sz) < 0) {
    802036d6:	4125053b          	subw	a0,a0,s2
    802036da:	ffffe097          	auipc	ra,0xffffe
    802036de:	740080e7          	jalr	1856(ra) # 80201e1a <growproc>
    802036e2:	fc0558e3          	bgez	a0,802036b2 <sys_brk+0x3a>
    802036e6:	bfc1                	j	802036b6 <sys_brk+0x3e>

00000000802036e8 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    802036e8:	7139                	addi	sp,sp,-64
    802036ea:	fc06                	sd	ra,56(sp)
    802036ec:	f822                	sd	s0,48(sp)
    802036ee:	f426                	sd	s1,40(sp)
    802036f0:	f04a                	sd	s2,32(sp)
    802036f2:	ec4e                	sd	s3,24(sp)
    802036f4:	e852                	sd	s4,16(sp)
    802036f6:	e456                	sd	s5,8(sp)
    802036f8:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    802036fa:	00006597          	auipc	a1,0x6
    802036fe:	3b658593          	addi	a1,a1,950 # 80209ab0 <etext+0xab0>
    80203702:	00018517          	auipc	a0,0x18
    80203706:	3ee50513          	addi	a0,a0,1006 # 8021baf0 <bcache>
    8020370a:	ffffd097          	auipc	ra,0xffffd
    8020370e:	fa0080e7          	jalr	-96(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203712:	0001c797          	auipc	a5,0x1c
    80203716:	3de78793          	addi	a5,a5,990 # 8021faf0 <bcache+0x4000>
    8020371a:	0001d717          	auipc	a4,0x1d
    8020371e:	a3e70713          	addi	a4,a4,-1474 # 80220158 <bcache+0x4668>
    80203722:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203726:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    8020372a:	00018497          	auipc	s1,0x18
    8020372e:	3de48493          	addi	s1,s1,990 # 8021bb08 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203732:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203734:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203736:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203738:	00006a97          	auipc	s5,0x6
    8020373c:	380a8a93          	addi	s5,s5,896 # 80209ab8 <etext+0xab8>
    b->refcnt = 0;
    80203740:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203744:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203748:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    8020374c:	6b893783          	ld	a5,1720(s2)
    80203750:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203752:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203756:	85d6                	mv	a1,s5
    80203758:	01048513          	addi	a0,s1,16
    8020375c:	00000097          	auipc	ra,0x0
    80203760:	26c080e7          	jalr	620(ra) # 802039c8 <initsleeplock>
    bcache.head.next->prev = b;
    80203764:	6b893783          	ld	a5,1720(s2)
    80203768:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    8020376a:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    8020376e:	25848493          	addi	s1,s1,600
    80203772:	fd3497e3          	bne	s1,s3,80203740 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203776:	70e2                	ld	ra,56(sp)
    80203778:	7442                	ld	s0,48(sp)
    8020377a:	74a2                	ld	s1,40(sp)
    8020377c:	7902                	ld	s2,32(sp)
    8020377e:	69e2                	ld	s3,24(sp)
    80203780:	6a42                	ld	s4,16(sp)
    80203782:	6aa2                	ld	s5,8(sp)
    80203784:	6121                	addi	sp,sp,64
    80203786:	8082                	ret

0000000080203788 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203788:	7179                	addi	sp,sp,-48
    8020378a:	f406                	sd	ra,40(sp)
    8020378c:	f022                	sd	s0,32(sp)
    8020378e:	ec26                	sd	s1,24(sp)
    80203790:	e84a                	sd	s2,16(sp)
    80203792:	e44e                	sd	s3,8(sp)
    80203794:	1800                	addi	s0,sp,48
    80203796:	892a                	mv	s2,a0
    80203798:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    8020379a:	00018517          	auipc	a0,0x18
    8020379e:	35650513          	addi	a0,a0,854 # 8021baf0 <bcache>
    802037a2:	ffffd097          	auipc	ra,0xffffd
    802037a6:	f4c080e7          	jalr	-180(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    802037aa:	0001d497          	auipc	s1,0x1d
    802037ae:	9fe4b483          	ld	s1,-1538(s1) # 802201a8 <bcache+0x46b8>
    802037b2:	0001d797          	auipc	a5,0x1d
    802037b6:	9a678793          	addi	a5,a5,-1626 # 80220158 <bcache+0x4668>
    802037ba:	02f48f63          	beq	s1,a5,802037f8 <bread+0x70>
    802037be:	873e                	mv	a4,a5
    802037c0:	a021                	j	802037c8 <bread+0x40>
    802037c2:	68a4                	ld	s1,80(s1)
    802037c4:	02e48a63          	beq	s1,a4,802037f8 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    802037c8:	449c                	lw	a5,8(s1)
    802037ca:	ff279ce3          	bne	a5,s2,802037c2 <bread+0x3a>
    802037ce:	44dc                	lw	a5,12(s1)
    802037d0:	ff3799e3          	bne	a5,s3,802037c2 <bread+0x3a>
      b->refcnt++;
    802037d4:	40bc                	lw	a5,64(s1)
    802037d6:	2785                	addiw	a5,a5,1
    802037d8:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    802037da:	00018517          	auipc	a0,0x18
    802037de:	31650513          	addi	a0,a0,790 # 8021baf0 <bcache>
    802037e2:	ffffd097          	auipc	ra,0xffffd
    802037e6:	f60080e7          	jalr	-160(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    802037ea:	01048513          	addi	a0,s1,16
    802037ee:	00000097          	auipc	ra,0x0
    802037f2:	214080e7          	jalr	532(ra) # 80203a02 <acquiresleep>
      return b;
    802037f6:	a8b9                	j	80203854 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    802037f8:	0001d497          	auipc	s1,0x1d
    802037fc:	9a84b483          	ld	s1,-1624(s1) # 802201a0 <bcache+0x46b0>
    80203800:	0001d797          	auipc	a5,0x1d
    80203804:	95878793          	addi	a5,a5,-1704 # 80220158 <bcache+0x4668>
    80203808:	00f48863          	beq	s1,a5,80203818 <bread+0x90>
    8020380c:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    8020380e:	40bc                	lw	a5,64(s1)
    80203810:	cf81                	beqz	a5,80203828 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203812:	64a4                	ld	s1,72(s1)
    80203814:	fee49de3          	bne	s1,a4,8020380e <bread+0x86>
  panic("bget: no buffers");
    80203818:	00006517          	auipc	a0,0x6
    8020381c:	2a850513          	addi	a0,a0,680 # 80209ac0 <etext+0xac0>
    80203820:	ffffd097          	auipc	ra,0xffffd
    80203824:	924080e7          	jalr	-1756(ra) # 80200144 <panic>
      b->dev = dev;
    80203828:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    8020382c:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203830:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203834:	4785                	li	a5,1
    80203836:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203838:	00018517          	auipc	a0,0x18
    8020383c:	2b850513          	addi	a0,a0,696 # 8021baf0 <bcache>
    80203840:	ffffd097          	auipc	ra,0xffffd
    80203844:	f02080e7          	jalr	-254(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203848:	01048513          	addi	a0,s1,16
    8020384c:	00000097          	auipc	ra,0x0
    80203850:	1b6080e7          	jalr	438(ra) # 80203a02 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203854:	409c                	lw	a5,0(s1)
    80203856:	cb89                	beqz	a5,80203868 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203858:	8526                	mv	a0,s1
    8020385a:	70a2                	ld	ra,40(sp)
    8020385c:	7402                	ld	s0,32(sp)
    8020385e:	64e2                	ld	s1,24(sp)
    80203860:	6942                	ld	s2,16(sp)
    80203862:	69a2                	ld	s3,8(sp)
    80203864:	6145                	addi	sp,sp,48
    80203866:	8082                	ret
    disk_read(b);
    80203868:	8526                	mv	a0,s1
    8020386a:	00002097          	auipc	ra,0x2
    8020386e:	ca8080e7          	jalr	-856(ra) # 80205512 <disk_read>
    b->valid = 1;
    80203872:	4785                	li	a5,1
    80203874:	c09c                	sw	a5,0(s1)
  return b;
    80203876:	b7cd                	j	80203858 <bread+0xd0>

0000000080203878 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80203878:	1101                	addi	sp,sp,-32
    8020387a:	ec06                	sd	ra,24(sp)
    8020387c:	e822                	sd	s0,16(sp)
    8020387e:	e426                	sd	s1,8(sp)
    80203880:	1000                	addi	s0,sp,32
    80203882:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203884:	0541                	addi	a0,a0,16
    80203886:	00000097          	auipc	ra,0x0
    8020388a:	216080e7          	jalr	534(ra) # 80203a9c <holdingsleep>
    8020388e:	c919                	beqz	a0,802038a4 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80203890:	8526                	mv	a0,s1
    80203892:	00002097          	auipc	ra,0x2
    80203896:	c9a080e7          	jalr	-870(ra) # 8020552c <disk_write>
}
    8020389a:	60e2                	ld	ra,24(sp)
    8020389c:	6442                	ld	s0,16(sp)
    8020389e:	64a2                	ld	s1,8(sp)
    802038a0:	6105                	addi	sp,sp,32
    802038a2:	8082                	ret
    panic("bwrite");
    802038a4:	00006517          	auipc	a0,0x6
    802038a8:	23450513          	addi	a0,a0,564 # 80209ad8 <etext+0xad8>
    802038ac:	ffffd097          	auipc	ra,0xffffd
    802038b0:	898080e7          	jalr	-1896(ra) # 80200144 <panic>

00000000802038b4 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    802038b4:	1101                	addi	sp,sp,-32
    802038b6:	ec06                	sd	ra,24(sp)
    802038b8:	e822                	sd	s0,16(sp)
    802038ba:	e426                	sd	s1,8(sp)
    802038bc:	e04a                	sd	s2,0(sp)
    802038be:	1000                	addi	s0,sp,32
    802038c0:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802038c2:	01050913          	addi	s2,a0,16
    802038c6:	854a                	mv	a0,s2
    802038c8:	00000097          	auipc	ra,0x0
    802038cc:	1d4080e7          	jalr	468(ra) # 80203a9c <holdingsleep>
    802038d0:	c925                	beqz	a0,80203940 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802038d2:	854a                	mv	a0,s2
    802038d4:	00000097          	auipc	ra,0x0
    802038d8:	184080e7          	jalr	388(ra) # 80203a58 <releasesleep>

  acquire(&bcache.lock);
    802038dc:	00018517          	auipc	a0,0x18
    802038e0:	21450513          	addi	a0,a0,532 # 8021baf0 <bcache>
    802038e4:	ffffd097          	auipc	ra,0xffffd
    802038e8:	e0a080e7          	jalr	-502(ra) # 802006ee <acquire>
  b->refcnt--;
    802038ec:	40bc                	lw	a5,64(s1)
    802038ee:	37fd                	addiw	a5,a5,-1
    802038f0:	0007871b          	sext.w	a4,a5
    802038f4:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    802038f6:	e71d                	bnez	a4,80203924 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    802038f8:	68b8                	ld	a4,80(s1)
    802038fa:	64bc                	ld	a5,72(s1)
    802038fc:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    802038fe:	68b8                	ld	a4,80(s1)
    80203900:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80203902:	0001c797          	auipc	a5,0x1c
    80203906:	1ee78793          	addi	a5,a5,494 # 8021faf0 <bcache+0x4000>
    8020390a:	6b87b703          	ld	a4,1720(a5)
    8020390e:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80203910:	0001d717          	auipc	a4,0x1d
    80203914:	84870713          	addi	a4,a4,-1976 # 80220158 <bcache+0x4668>
    80203918:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8020391a:	6b87b703          	ld	a4,1720(a5)
    8020391e:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203920:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203924:	00018517          	auipc	a0,0x18
    80203928:	1cc50513          	addi	a0,a0,460 # 8021baf0 <bcache>
    8020392c:	ffffd097          	auipc	ra,0xffffd
    80203930:	e16080e7          	jalr	-490(ra) # 80200742 <release>
}
    80203934:	60e2                	ld	ra,24(sp)
    80203936:	6442                	ld	s0,16(sp)
    80203938:	64a2                	ld	s1,8(sp)
    8020393a:	6902                	ld	s2,0(sp)
    8020393c:	6105                	addi	sp,sp,32
    8020393e:	8082                	ret
    panic("brelse");
    80203940:	00006517          	auipc	a0,0x6
    80203944:	1a050513          	addi	a0,a0,416 # 80209ae0 <etext+0xae0>
    80203948:	ffffc097          	auipc	ra,0xffffc
    8020394c:	7fc080e7          	jalr	2044(ra) # 80200144 <panic>

0000000080203950 <bpin>:

void
bpin(struct buf *b) {
    80203950:	1101                	addi	sp,sp,-32
    80203952:	ec06                	sd	ra,24(sp)
    80203954:	e822                	sd	s0,16(sp)
    80203956:	e426                	sd	s1,8(sp)
    80203958:	1000                	addi	s0,sp,32
    8020395a:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020395c:	00018517          	auipc	a0,0x18
    80203960:	19450513          	addi	a0,a0,404 # 8021baf0 <bcache>
    80203964:	ffffd097          	auipc	ra,0xffffd
    80203968:	d8a080e7          	jalr	-630(ra) # 802006ee <acquire>
  b->refcnt++;
    8020396c:	40bc                	lw	a5,64(s1)
    8020396e:	2785                	addiw	a5,a5,1
    80203970:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203972:	00018517          	auipc	a0,0x18
    80203976:	17e50513          	addi	a0,a0,382 # 8021baf0 <bcache>
    8020397a:	ffffd097          	auipc	ra,0xffffd
    8020397e:	dc8080e7          	jalr	-568(ra) # 80200742 <release>
}
    80203982:	60e2                	ld	ra,24(sp)
    80203984:	6442                	ld	s0,16(sp)
    80203986:	64a2                	ld	s1,8(sp)
    80203988:	6105                	addi	sp,sp,32
    8020398a:	8082                	ret

000000008020398c <bunpin>:

void
bunpin(struct buf *b) {
    8020398c:	1101                	addi	sp,sp,-32
    8020398e:	ec06                	sd	ra,24(sp)
    80203990:	e822                	sd	s0,16(sp)
    80203992:	e426                	sd	s1,8(sp)
    80203994:	1000                	addi	s0,sp,32
    80203996:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203998:	00018517          	auipc	a0,0x18
    8020399c:	15850513          	addi	a0,a0,344 # 8021baf0 <bcache>
    802039a0:	ffffd097          	auipc	ra,0xffffd
    802039a4:	d4e080e7          	jalr	-690(ra) # 802006ee <acquire>
  b->refcnt--;
    802039a8:	40bc                	lw	a5,64(s1)
    802039aa:	37fd                	addiw	a5,a5,-1
    802039ac:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802039ae:	00018517          	auipc	a0,0x18
    802039b2:	14250513          	addi	a0,a0,322 # 8021baf0 <bcache>
    802039b6:	ffffd097          	auipc	ra,0xffffd
    802039ba:	d8c080e7          	jalr	-628(ra) # 80200742 <release>
}
    802039be:	60e2                	ld	ra,24(sp)
    802039c0:	6442                	ld	s0,16(sp)
    802039c2:	64a2                	ld	s1,8(sp)
    802039c4:	6105                	addi	sp,sp,32
    802039c6:	8082                	ret

00000000802039c8 <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802039c8:	1101                	addi	sp,sp,-32
    802039ca:	ec06                	sd	ra,24(sp)
    802039cc:	e822                	sd	s0,16(sp)
    802039ce:	e426                	sd	s1,8(sp)
    802039d0:	e04a                	sd	s2,0(sp)
    802039d2:	1000                	addi	s0,sp,32
    802039d4:	84aa                	mv	s1,a0
    802039d6:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    802039d8:	00006597          	auipc	a1,0x6
    802039dc:	11058593          	addi	a1,a1,272 # 80209ae8 <etext+0xae8>
    802039e0:	0521                	addi	a0,a0,8
    802039e2:	ffffd097          	auipc	ra,0xffffd
    802039e6:	cc8080e7          	jalr	-824(ra) # 802006aa <initlock>
  lk->name = name;
    802039ea:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    802039ee:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802039f2:	0204a423          	sw	zero,40(s1)
}
    802039f6:	60e2                	ld	ra,24(sp)
    802039f8:	6442                	ld	s0,16(sp)
    802039fa:	64a2                	ld	s1,8(sp)
    802039fc:	6902                	ld	s2,0(sp)
    802039fe:	6105                	addi	sp,sp,32
    80203a00:	8082                	ret

0000000080203a02 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80203a02:	1101                	addi	sp,sp,-32
    80203a04:	ec06                	sd	ra,24(sp)
    80203a06:	e822                	sd	s0,16(sp)
    80203a08:	e426                	sd	s1,8(sp)
    80203a0a:	e04a                	sd	s2,0(sp)
    80203a0c:	1000                	addi	s0,sp,32
    80203a0e:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203a10:	00850913          	addi	s2,a0,8
    80203a14:	854a                	mv	a0,s2
    80203a16:	ffffd097          	auipc	ra,0xffffd
    80203a1a:	cd8080e7          	jalr	-808(ra) # 802006ee <acquire>
  while (lk->locked) {
    80203a1e:	409c                	lw	a5,0(s1)
    80203a20:	cb89                	beqz	a5,80203a32 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80203a22:	85ca                	mv	a1,s2
    80203a24:	8526                	mv	a0,s1
    80203a26:	fffff097          	auipc	ra,0xfffff
    80203a2a:	908080e7          	jalr	-1784(ra) # 8020232e <sleep>
  while (lk->locked) {
    80203a2e:	409c                	lw	a5,0(s1)
    80203a30:	fbed                	bnez	a5,80203a22 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80203a32:	4785                	li	a5,1
    80203a34:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80203a36:	ffffe097          	auipc	ra,0xffffe
    80203a3a:	058080e7          	jalr	88(ra) # 80201a8e <myproc>
    80203a3e:	5d1c                	lw	a5,56(a0)
    80203a40:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80203a42:	854a                	mv	a0,s2
    80203a44:	ffffd097          	auipc	ra,0xffffd
    80203a48:	cfe080e7          	jalr	-770(ra) # 80200742 <release>
}
    80203a4c:	60e2                	ld	ra,24(sp)
    80203a4e:	6442                	ld	s0,16(sp)
    80203a50:	64a2                	ld	s1,8(sp)
    80203a52:	6902                	ld	s2,0(sp)
    80203a54:	6105                	addi	sp,sp,32
    80203a56:	8082                	ret

0000000080203a58 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80203a58:	1101                	addi	sp,sp,-32
    80203a5a:	ec06                	sd	ra,24(sp)
    80203a5c:	e822                	sd	s0,16(sp)
    80203a5e:	e426                	sd	s1,8(sp)
    80203a60:	e04a                	sd	s2,0(sp)
    80203a62:	1000                	addi	s0,sp,32
    80203a64:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203a66:	00850913          	addi	s2,a0,8
    80203a6a:	854a                	mv	a0,s2
    80203a6c:	ffffd097          	auipc	ra,0xffffd
    80203a70:	c82080e7          	jalr	-894(ra) # 802006ee <acquire>
  lk->locked = 0;
    80203a74:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203a78:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80203a7c:	8526                	mv	a0,s1
    80203a7e:	fffff097          	auipc	ra,0xfffff
    80203a82:	a2c080e7          	jalr	-1492(ra) # 802024aa <wakeup>
  release(&lk->lk);
    80203a86:	854a                	mv	a0,s2
    80203a88:	ffffd097          	auipc	ra,0xffffd
    80203a8c:	cba080e7          	jalr	-838(ra) # 80200742 <release>
}
    80203a90:	60e2                	ld	ra,24(sp)
    80203a92:	6442                	ld	s0,16(sp)
    80203a94:	64a2                	ld	s1,8(sp)
    80203a96:	6902                	ld	s2,0(sp)
    80203a98:	6105                	addi	sp,sp,32
    80203a9a:	8082                	ret

0000000080203a9c <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80203a9c:	7179                	addi	sp,sp,-48
    80203a9e:	f406                	sd	ra,40(sp)
    80203aa0:	f022                	sd	s0,32(sp)
    80203aa2:	ec26                	sd	s1,24(sp)
    80203aa4:	e84a                	sd	s2,16(sp)
    80203aa6:	1800                	addi	s0,sp,48
    80203aa8:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80203aaa:	00850913          	addi	s2,a0,8
    80203aae:	854a                	mv	a0,s2
    80203ab0:	ffffd097          	auipc	ra,0xffffd
    80203ab4:	c3e080e7          	jalr	-962(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80203ab8:	409c                	lw	a5,0(s1)
    80203aba:	ef91                	bnez	a5,80203ad6 <holdingsleep+0x3a>
    80203abc:	4481                	li	s1,0
  release(&lk->lk);
    80203abe:	854a                	mv	a0,s2
    80203ac0:	ffffd097          	auipc	ra,0xffffd
    80203ac4:	c82080e7          	jalr	-894(ra) # 80200742 <release>
  return r;
}
    80203ac8:	8526                	mv	a0,s1
    80203aca:	70a2                	ld	ra,40(sp)
    80203acc:	7402                	ld	s0,32(sp)
    80203ace:	64e2                	ld	s1,24(sp)
    80203ad0:	6942                	ld	s2,16(sp)
    80203ad2:	6145                	addi	sp,sp,48
    80203ad4:	8082                	ret
    80203ad6:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80203ad8:	0284a983          	lw	s3,40(s1)
    80203adc:	ffffe097          	auipc	ra,0xffffe
    80203ae0:	fb2080e7          	jalr	-78(ra) # 80201a8e <myproc>
    80203ae4:	5d04                	lw	s1,56(a0)
    80203ae6:	413484b3          	sub	s1,s1,s3
    80203aea:	0014b493          	seqz	s1,s1
    80203aee:	69a2                	ld	s3,8(sp)
    80203af0:	b7f9                	j	80203abe <holdingsleep+0x22>

0000000080203af2 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80203af2:	1101                	addi	sp,sp,-32
    80203af4:	ec06                	sd	ra,24(sp)
    80203af6:	e822                	sd	s0,16(sp)
    80203af8:	e426                	sd	s1,8(sp)
    80203afa:	e04a                	sd	s2,0(sp)
    80203afc:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80203afe:	00006597          	auipc	a1,0x6
    80203b02:	ffa58593          	addi	a1,a1,-6 # 80209af8 <etext+0xaf8>
    80203b06:	0001d517          	auipc	a0,0x1d
    80203b0a:	94a50513          	addi	a0,a0,-1718 # 80220450 <ftable>
    80203b0e:	ffffd097          	auipc	ra,0xffffd
    80203b12:	b9c080e7          	jalr	-1124(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b16:	0001d497          	auipc	s1,0x1d
    80203b1a:	95248493          	addi	s1,s1,-1710 # 80220468 <ftable+0x18>
    80203b1e:	0001e917          	auipc	s2,0x1e
    80203b22:	8ea90913          	addi	s2,s2,-1814 # 80221408 <tickslock>
    memset(f, 0, sizeof(struct file));
    80203b26:	02800613          	li	a2,40
    80203b2a:	4581                	li	a1,0
    80203b2c:	8526                	mv	a0,s1
    80203b2e:	ffffd097          	auipc	ra,0xffffd
    80203b32:	c5c080e7          	jalr	-932(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b36:	02848493          	addi	s1,s1,40
    80203b3a:	ff2496e3          	bne	s1,s2,80203b26 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80203b3e:	60e2                	ld	ra,24(sp)
    80203b40:	6442                	ld	s0,16(sp)
    80203b42:	64a2                	ld	s1,8(sp)
    80203b44:	6902                	ld	s2,0(sp)
    80203b46:	6105                	addi	sp,sp,32
    80203b48:	8082                	ret

0000000080203b4a <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80203b4a:	1101                	addi	sp,sp,-32
    80203b4c:	ec06                	sd	ra,24(sp)
    80203b4e:	e822                	sd	s0,16(sp)
    80203b50:	e426                	sd	s1,8(sp)
    80203b52:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80203b54:	0001d517          	auipc	a0,0x1d
    80203b58:	8fc50513          	addi	a0,a0,-1796 # 80220450 <ftable>
    80203b5c:	ffffd097          	auipc	ra,0xffffd
    80203b60:	b92080e7          	jalr	-1134(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b64:	0001d497          	auipc	s1,0x1d
    80203b68:	90448493          	addi	s1,s1,-1788 # 80220468 <ftable+0x18>
    80203b6c:	0001e717          	auipc	a4,0x1e
    80203b70:	89c70713          	addi	a4,a4,-1892 # 80221408 <tickslock>
    if(f->ref == 0){
    80203b74:	40dc                	lw	a5,4(s1)
    80203b76:	cf99                	beqz	a5,80203b94 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203b78:	02848493          	addi	s1,s1,40
    80203b7c:	fee49ce3          	bne	s1,a4,80203b74 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80203b80:	0001d517          	auipc	a0,0x1d
    80203b84:	8d050513          	addi	a0,a0,-1840 # 80220450 <ftable>
    80203b88:	ffffd097          	auipc	ra,0xffffd
    80203b8c:	bba080e7          	jalr	-1094(ra) # 80200742 <release>
  return NULL;
    80203b90:	4481                	li	s1,0
    80203b92:	a819                	j	80203ba8 <filealloc+0x5e>
      f->ref = 1;
    80203b94:	4785                	li	a5,1
    80203b96:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80203b98:	0001d517          	auipc	a0,0x1d
    80203b9c:	8b850513          	addi	a0,a0,-1864 # 80220450 <ftable>
    80203ba0:	ffffd097          	auipc	ra,0xffffd
    80203ba4:	ba2080e7          	jalr	-1118(ra) # 80200742 <release>
}
    80203ba8:	8526                	mv	a0,s1
    80203baa:	60e2                	ld	ra,24(sp)
    80203bac:	6442                	ld	s0,16(sp)
    80203bae:	64a2                	ld	s1,8(sp)
    80203bb0:	6105                	addi	sp,sp,32
    80203bb2:	8082                	ret

0000000080203bb4 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80203bb4:	1101                	addi	sp,sp,-32
    80203bb6:	ec06                	sd	ra,24(sp)
    80203bb8:	e822                	sd	s0,16(sp)
    80203bba:	e426                	sd	s1,8(sp)
    80203bbc:	1000                	addi	s0,sp,32
    80203bbe:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80203bc0:	0001d517          	auipc	a0,0x1d
    80203bc4:	89050513          	addi	a0,a0,-1904 # 80220450 <ftable>
    80203bc8:	ffffd097          	auipc	ra,0xffffd
    80203bcc:	b26080e7          	jalr	-1242(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203bd0:	40dc                	lw	a5,4(s1)
    80203bd2:	02f05263          	blez	a5,80203bf6 <filedup+0x42>
    panic("filedup");
  f->ref++;
    80203bd6:	2785                	addiw	a5,a5,1
    80203bd8:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80203bda:	0001d517          	auipc	a0,0x1d
    80203bde:	87650513          	addi	a0,a0,-1930 # 80220450 <ftable>
    80203be2:	ffffd097          	auipc	ra,0xffffd
    80203be6:	b60080e7          	jalr	-1184(ra) # 80200742 <release>
  return f;
}
    80203bea:	8526                	mv	a0,s1
    80203bec:	60e2                	ld	ra,24(sp)
    80203bee:	6442                	ld	s0,16(sp)
    80203bf0:	64a2                	ld	s1,8(sp)
    80203bf2:	6105                	addi	sp,sp,32
    80203bf4:	8082                	ret
    panic("filedup");
    80203bf6:	00006517          	auipc	a0,0x6
    80203bfa:	f0a50513          	addi	a0,a0,-246 # 80209b00 <etext+0xb00>
    80203bfe:	ffffc097          	auipc	ra,0xffffc
    80203c02:	546080e7          	jalr	1350(ra) # 80200144 <panic>

0000000080203c06 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80203c06:	7139                	addi	sp,sp,-64
    80203c08:	fc06                	sd	ra,56(sp)
    80203c0a:	f822                	sd	s0,48(sp)
    80203c0c:	f426                	sd	s1,40(sp)
    80203c0e:	0080                	addi	s0,sp,64
    80203c10:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80203c12:	0001d517          	auipc	a0,0x1d
    80203c16:	83e50513          	addi	a0,a0,-1986 # 80220450 <ftable>
    80203c1a:	ffffd097          	auipc	ra,0xffffd
    80203c1e:	ad4080e7          	jalr	-1324(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203c22:	40dc                	lw	a5,4(s1)
    80203c24:	04f05b63          	blez	a5,80203c7a <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80203c28:	37fd                	addiw	a5,a5,-1
    80203c2a:	0007871b          	sext.w	a4,a5
    80203c2e:	c0dc                	sw	a5,4(s1)
    80203c30:	06e04163          	bgtz	a4,80203c92 <fileclose+0x8c>
    80203c34:	f04a                	sd	s2,32(sp)
    80203c36:	ec4e                	sd	s3,24(sp)
    80203c38:	e852                	sd	s4,16(sp)
    80203c3a:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80203c3c:	0004a903          	lw	s2,0(s1)
    80203c40:	0094ca03          	lbu	s4,9(s1)
    80203c44:	0104b983          	ld	s3,16(s1)
    80203c48:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80203c4c:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80203c50:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80203c54:	0001c517          	auipc	a0,0x1c
    80203c58:	7fc50513          	addi	a0,a0,2044 # 80220450 <ftable>
    80203c5c:	ffffd097          	auipc	ra,0xffffd
    80203c60:	ae6080e7          	jalr	-1306(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80203c64:	4785                	li	a5,1
    80203c66:	04f90363          	beq	s2,a5,80203cac <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80203c6a:	4789                	li	a5,2
    80203c6c:	04f90b63          	beq	s2,a5,80203cc2 <fileclose+0xbc>
    80203c70:	7902                	ld	s2,32(sp)
    80203c72:	69e2                	ld	s3,24(sp)
    80203c74:	6a42                	ld	s4,16(sp)
    80203c76:	6aa2                	ld	s5,8(sp)
    80203c78:	a02d                	j	80203ca2 <fileclose+0x9c>
    80203c7a:	f04a                	sd	s2,32(sp)
    80203c7c:	ec4e                	sd	s3,24(sp)
    80203c7e:	e852                	sd	s4,16(sp)
    80203c80:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80203c82:	00006517          	auipc	a0,0x6
    80203c86:	e8650513          	addi	a0,a0,-378 # 80209b08 <etext+0xb08>
    80203c8a:	ffffc097          	auipc	ra,0xffffc
    80203c8e:	4ba080e7          	jalr	1210(ra) # 80200144 <panic>
    release(&ftable.lock);
    80203c92:	0001c517          	auipc	a0,0x1c
    80203c96:	7be50513          	addi	a0,a0,1982 # 80220450 <ftable>
    80203c9a:	ffffd097          	auipc	ra,0xffffd
    80203c9e:	aa8080e7          	jalr	-1368(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    80203ca2:	70e2                	ld	ra,56(sp)
    80203ca4:	7442                	ld	s0,48(sp)
    80203ca6:	74a2                	ld	s1,40(sp)
    80203ca8:	6121                	addi	sp,sp,64
    80203caa:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80203cac:	85d2                	mv	a1,s4
    80203cae:	854e                	mv	a0,s3
    80203cb0:	00000097          	auipc	ra,0x0
    80203cb4:	3e6080e7          	jalr	998(ra) # 80204096 <pipeclose>
    80203cb8:	7902                	ld	s2,32(sp)
    80203cba:	69e2                	ld	s3,24(sp)
    80203cbc:	6a42                	ld	s4,16(sp)
    80203cbe:	6aa2                	ld	s5,8(sp)
    80203cc0:	b7cd                	j	80203ca2 <fileclose+0x9c>
    eput(ff.ep);
    80203cc2:	8556                	mv	a0,s5
    80203cc4:	00003097          	auipc	ra,0x3
    80203cc8:	ae0080e7          	jalr	-1312(ra) # 802067a4 <eput>
    80203ccc:	7902                	ld	s2,32(sp)
    80203cce:	69e2                	ld	s3,24(sp)
    80203cd0:	6a42                	ld	s4,16(sp)
    80203cd2:	6aa2                	ld	s5,8(sp)
    80203cd4:	b7f9                	j	80203ca2 <fileclose+0x9c>

0000000080203cd6 <filestat>:
filestat(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();
  struct stat st;
  
  if(f->type == FD_ENTRY){
    80203cd6:	4118                	lw	a4,0(a0)
    80203cd8:	4789                	li	a5,2
    80203cda:	04f71e63          	bne	a4,a5,80203d36 <filestat+0x60>
{
    80203cde:	7159                	addi	sp,sp,-112
    80203ce0:	f486                	sd	ra,104(sp)
    80203ce2:	f0a2                	sd	s0,96(sp)
    80203ce4:	eca6                	sd	s1,88(sp)
    80203ce6:	e8ca                	sd	s2,80(sp)
    80203ce8:	e4ce                	sd	s3,72(sp)
    80203cea:	1880                	addi	s0,sp,112
    80203cec:	84aa                	mv	s1,a0
    80203cee:	892e                	mv	s2,a1
    elock(f->ep);
    80203cf0:	6d08                	ld	a0,24(a0)
    80203cf2:	00003097          	auipc	ra,0x3
    80203cf6:	a2e080e7          	jalr	-1490(ra) # 80206720 <elock>
    estat(f->ep, &st);
    80203cfa:	f9840993          	addi	s3,s0,-104
    80203cfe:	85ce                	mv	a1,s3
    80203d00:	6c88                	ld	a0,24(s1)
    80203d02:	00003097          	auipc	ra,0x3
    80203d06:	bde080e7          	jalr	-1058(ra) # 802068e0 <estat>
    eunlock(f->ep);
    80203d0a:	6c88                	ld	a0,24(s1)
    80203d0c:	00003097          	auipc	ra,0x3
    80203d10:	a4a080e7          	jalr	-1462(ra) # 80206756 <eunlock>
    // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203d14:	03800613          	li	a2,56
    80203d18:	85ce                	mv	a1,s3
    80203d1a:	854a                	mv	a0,s2
    80203d1c:	ffffd097          	auipc	ra,0xffffd
    80203d20:	69c080e7          	jalr	1692(ra) # 802013b8 <copyout2>
    80203d24:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80203d28:	70a6                	ld	ra,104(sp)
    80203d2a:	7406                	ld	s0,96(sp)
    80203d2c:	64e6                	ld	s1,88(sp)
    80203d2e:	6946                	ld	s2,80(sp)
    80203d30:	69a6                	ld	s3,72(sp)
    80203d32:	6165                	addi	sp,sp,112
    80203d34:	8082                	ret
  return -1;
    80203d36:	557d                	li	a0,-1
}
    80203d38:	8082                	ret

0000000080203d3a <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80203d3a:	7179                	addi	sp,sp,-48
    80203d3c:	f406                	sd	ra,40(sp)
    80203d3e:	f022                	sd	s0,32(sp)
    80203d40:	e84a                	sd	s2,16(sp)
    80203d42:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80203d44:	00854783          	lbu	a5,8(a0)
    80203d48:	cbc5                	beqz	a5,80203df8 <fileread+0xbe>
    80203d4a:	ec26                	sd	s1,24(sp)
    80203d4c:	e44e                	sd	s3,8(sp)
    80203d4e:	84aa                	mv	s1,a0
    80203d50:	892e                	mv	s2,a1
    80203d52:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80203d54:	411c                	lw	a5,0(a0)
    80203d56:	4709                	li	a4,2
    80203d58:	04e78c63          	beq	a5,a4,80203db0 <fileread+0x76>
    80203d5c:	470d                	li	a4,3
    80203d5e:	02e78363          	beq	a5,a4,80203d84 <fileread+0x4a>
    80203d62:	4705                	li	a4,1
    80203d64:	08e79263          	bne	a5,a4,80203de8 <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80203d68:	6908                	ld	a0,16(a0)
    80203d6a:	00000097          	auipc	ra,0x0
    80203d6e:	492080e7          	jalr	1170(ra) # 802041fc <piperead>
    80203d72:	892a                	mv	s2,a0
        break;
    80203d74:	64e2                	ld	s1,24(sp)
    80203d76:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80203d78:	854a                	mv	a0,s2
    80203d7a:	70a2                	ld	ra,40(sp)
    80203d7c:	7402                	ld	s0,32(sp)
    80203d7e:	6942                	ld	s2,16(sp)
    80203d80:	6145                	addi	sp,sp,48
    80203d82:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80203d84:	02451783          	lh	a5,36(a0)
    80203d88:	03079693          	slli	a3,a5,0x30
    80203d8c:	92c1                	srli	a3,a3,0x30
    80203d8e:	4725                	li	a4,9
    80203d90:	06d76663          	bltu	a4,a3,80203dfc <fileread+0xc2>
    80203d94:	0792                	slli	a5,a5,0x4
    80203d96:	0001c717          	auipc	a4,0x1c
    80203d9a:	61a70713          	addi	a4,a4,1562 # 802203b0 <devsw>
    80203d9e:	97ba                	add	a5,a5,a4
    80203da0:	639c                	ld	a5,0(a5)
    80203da2:	c3ad                	beqz	a5,80203e04 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80203da4:	4505                	li	a0,1
    80203da6:	9782                	jalr	a5
    80203da8:	892a                	mv	s2,a0
        break;
    80203daa:	64e2                	ld	s1,24(sp)
    80203dac:	69a2                	ld	s3,8(sp)
    80203dae:	b7e9                	j	80203d78 <fileread+0x3e>
        elock(f->ep);
    80203db0:	6d08                	ld	a0,24(a0)
    80203db2:	00003097          	auipc	ra,0x3
    80203db6:	96e080e7          	jalr	-1682(ra) # 80206720 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80203dba:	874e                	mv	a4,s3
    80203dbc:	5094                	lw	a3,32(s1)
    80203dbe:	864a                	mv	a2,s2
    80203dc0:	4585                	li	a1,1
    80203dc2:	6c88                	ld	a0,24(s1)
    80203dc4:	00002097          	auipc	ra,0x2
    80203dc8:	022080e7          	jalr	34(ra) # 80205de6 <eread>
    80203dcc:	892a                	mv	s2,a0
    80203dce:	00a05563          	blez	a0,80203dd8 <fileread+0x9e>
            f->off += r;
    80203dd2:	509c                	lw	a5,32(s1)
    80203dd4:	9fa9                	addw	a5,a5,a0
    80203dd6:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80203dd8:	6c88                	ld	a0,24(s1)
    80203dda:	00003097          	auipc	ra,0x3
    80203dde:	97c080e7          	jalr	-1668(ra) # 80206756 <eunlock>
        break;
    80203de2:	64e2                	ld	s1,24(sp)
    80203de4:	69a2                	ld	s3,8(sp)
    80203de6:	bf49                	j	80203d78 <fileread+0x3e>
      panic("fileread");
    80203de8:	00006517          	auipc	a0,0x6
    80203dec:	d3050513          	addi	a0,a0,-720 # 80209b18 <etext+0xb18>
    80203df0:	ffffc097          	auipc	ra,0xffffc
    80203df4:	354080e7          	jalr	852(ra) # 80200144 <panic>
    return -1;
    80203df8:	597d                	li	s2,-1
    80203dfa:	bfbd                	j	80203d78 <fileread+0x3e>
          return -1;
    80203dfc:	597d                	li	s2,-1
    80203dfe:	64e2                	ld	s1,24(sp)
    80203e00:	69a2                	ld	s3,8(sp)
    80203e02:	bf9d                	j	80203d78 <fileread+0x3e>
    80203e04:	597d                	li	s2,-1
    80203e06:	64e2                	ld	s1,24(sp)
    80203e08:	69a2                	ld	s3,8(sp)
    80203e0a:	b7bd                	j	80203d78 <fileread+0x3e>

0000000080203e0c <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80203e0c:	7179                	addi	sp,sp,-48
    80203e0e:	f406                	sd	ra,40(sp)
    80203e10:	f022                	sd	s0,32(sp)
    80203e12:	e84a                	sd	s2,16(sp)
    80203e14:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80203e16:	00954783          	lbu	a5,9(a0)
    80203e1a:	cfdd                	beqz	a5,80203ed8 <filewrite+0xcc>
    80203e1c:	ec26                	sd	s1,24(sp)
    80203e1e:	e44e                	sd	s3,8(sp)
    80203e20:	84aa                	mv	s1,a0
    80203e22:	892e                	mv	s2,a1
    80203e24:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80203e26:	411c                	lw	a5,0(a0)
    80203e28:	4705                	li	a4,1
    80203e2a:	04e78a63          	beq	a5,a4,80203e7e <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80203e2e:	470d                	li	a4,3
    80203e30:	06e78063          	beq	a5,a4,80203e90 <filewrite+0x84>
    80203e34:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80203e36:	4709                	li	a4,2
    80203e38:	08e79863          	bne	a5,a4,80203ec8 <filewrite+0xbc>
    elock(f->ep);
    80203e3c:	6d08                	ld	a0,24(a0)
    80203e3e:	00003097          	auipc	ra,0x3
    80203e42:	8e2080e7          	jalr	-1822(ra) # 80206720 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203e46:	00098a1b          	sext.w	s4,s3
    80203e4a:	8752                	mv	a4,s4
    80203e4c:	5094                	lw	a3,32(s1)
    80203e4e:	864a                	mv	a2,s2
    80203e50:	4585                	li	a1,1
    80203e52:	6c88                	ld	a0,24(s1)
    80203e54:	00002097          	auipc	ra,0x2
    80203e58:	0a0080e7          	jalr	160(ra) # 80205ef4 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80203e5c:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203e5e:	05350f63          	beq	a0,s3,80203ebc <filewrite+0xb0>
    }
    eunlock(f->ep);
    80203e62:	6c88                	ld	a0,24(s1)
    80203e64:	00003097          	auipc	ra,0x3
    80203e68:	8f2080e7          	jalr	-1806(ra) # 80206756 <eunlock>
    80203e6c:	64e2                	ld	s1,24(sp)
    80203e6e:	69a2                	ld	s3,8(sp)
    80203e70:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80203e72:	854a                	mv	a0,s2
    80203e74:	70a2                	ld	ra,40(sp)
    80203e76:	7402                	ld	s0,32(sp)
    80203e78:	6942                	ld	s2,16(sp)
    80203e7a:	6145                	addi	sp,sp,48
    80203e7c:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80203e7e:	6908                	ld	a0,16(a0)
    80203e80:	00000097          	auipc	ra,0x0
    80203e84:	286080e7          	jalr	646(ra) # 80204106 <pipewrite>
    80203e88:	892a                	mv	s2,a0
    80203e8a:	64e2                	ld	s1,24(sp)
    80203e8c:	69a2                	ld	s3,8(sp)
    80203e8e:	b7d5                	j	80203e72 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80203e90:	02451783          	lh	a5,36(a0)
    80203e94:	03079693          	slli	a3,a5,0x30
    80203e98:	92c1                	srli	a3,a3,0x30
    80203e9a:	4725                	li	a4,9
    80203e9c:	04d76063          	bltu	a4,a3,80203edc <filewrite+0xd0>
    80203ea0:	0792                	slli	a5,a5,0x4
    80203ea2:	0001c717          	auipc	a4,0x1c
    80203ea6:	50e70713          	addi	a4,a4,1294 # 802203b0 <devsw>
    80203eaa:	97ba                	add	a5,a5,a4
    80203eac:	679c                	ld	a5,8(a5)
    80203eae:	cb9d                	beqz	a5,80203ee4 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80203eb0:	4505                	li	a0,1
    80203eb2:	9782                	jalr	a5
    80203eb4:	892a                	mv	s2,a0
    80203eb6:	64e2                	ld	s1,24(sp)
    80203eb8:	69a2                	ld	s3,8(sp)
    80203eba:	bf65                	j	80203e72 <filewrite+0x66>
      f->off += n;
    80203ebc:	509c                	lw	a5,32(s1)
    80203ebe:	014787bb          	addw	a5,a5,s4
    80203ec2:	d09c                	sw	a5,32(s1)
      ret = n;
    80203ec4:	894e                	mv	s2,s3
    80203ec6:	bf71                	j	80203e62 <filewrite+0x56>
    panic("filewrite");
    80203ec8:	00006517          	auipc	a0,0x6
    80203ecc:	c6050513          	addi	a0,a0,-928 # 80209b28 <etext+0xb28>
    80203ed0:	ffffc097          	auipc	ra,0xffffc
    80203ed4:	274080e7          	jalr	628(ra) # 80200144 <panic>
    return -1;
    80203ed8:	597d                	li	s2,-1
    80203eda:	bf61                	j	80203e72 <filewrite+0x66>
      return -1;
    80203edc:	597d                	li	s2,-1
    80203ede:	64e2                	ld	s1,24(sp)
    80203ee0:	69a2                	ld	s3,8(sp)
    80203ee2:	bf41                	j	80203e72 <filewrite+0x66>
    80203ee4:	597d                	li	s2,-1
    80203ee6:	64e2                	ld	s1,24(sp)
    80203ee8:	69a2                	ld	s3,8(sp)
    80203eea:	b761                	j	80203e72 <filewrite+0x66>

0000000080203eec <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203eec:	00854783          	lbu	a5,8(a0)
    80203ef0:	cfcd                	beqz	a5,80203faa <dirnext+0xbe>
{
    80203ef2:	7141                	addi	sp,sp,-496
    80203ef4:	f786                	sd	ra,488(sp)
    80203ef6:	f3a2                	sd	s0,480(sp)
    80203ef8:	efa6                	sd	s1,472(sp)
    80203efa:	ff56                	sd	s5,440(sp)
    80203efc:	1b80                	addi	s0,sp,496
    80203efe:	84aa                	mv	s1,a0
    80203f00:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203f02:	6d18                	ld	a4,24(a0)
    80203f04:	10074783          	lbu	a5,256(a4)
    80203f08:	8bc1                	andi	a5,a5,16
    return -1;
    80203f0a:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203f0c:	e799                	bnez	a5,80203f1a <dirnext+0x2e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80203f0e:	70be                	ld	ra,488(sp)
    80203f10:	741e                	ld	s0,480(sp)
    80203f12:	64fe                	ld	s1,472(sp)
    80203f14:	7afa                	ld	s5,440(sp)
    80203f16:	617d                	addi	sp,sp,496
    80203f18:	8082                	ret
    80203f1a:	ebca                	sd	s2,464(sp)
    80203f1c:	e7ce                	sd	s3,456(sp)
    80203f1e:	e3d2                	sd	s4,448(sp)
  int count = 0;
    80203f20:	e0042e23          	sw	zero,-484(s0)
  elock(f->ep);
    80203f24:	853a                	mv	a0,a4
    80203f26:	00002097          	auipc	ra,0x2
    80203f2a:	7fa080e7          	jalr	2042(ra) # 80206720 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203f2e:	e1c40a13          	addi	s4,s0,-484
    80203f32:	e5840993          	addi	s3,s0,-424
    80203f36:	a801                	j	80203f46 <dirnext+0x5a>
    f->off += count * 32;
    80203f38:	e1c42783          	lw	a5,-484(s0)
    80203f3c:	0057979b          	slliw	a5,a5,0x5
    80203f40:	5098                	lw	a4,32(s1)
    80203f42:	9fb9                	addw	a5,a5,a4
    80203f44:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203f46:	86d2                	mv	a3,s4
    80203f48:	5090                	lw	a2,32(s1)
    80203f4a:	85ce                	mv	a1,s3
    80203f4c:	6c88                	ld	a0,24(s1)
    80203f4e:	00003097          	auipc	ra,0x3
    80203f52:	9da080e7          	jalr	-1574(ra) # 80206928 <enext>
    80203f56:	892a                	mv	s2,a0
    80203f58:	d165                	beqz	a0,80203f38 <dirnext+0x4c>
  eunlock(f->ep);
    80203f5a:	6c88                	ld	a0,24(s1)
    80203f5c:	00002097          	auipc	ra,0x2
    80203f60:	7fa080e7          	jalr	2042(ra) # 80206756 <eunlock>
  if (ret == -1)
    80203f64:	57fd                	li	a5,-1
    return 0;
    80203f66:	4501                	li	a0,0
  if (ret == -1)
    80203f68:	04f90363          	beq	s2,a5,80203fae <dirnext+0xc2>
  f->off += count * 32;
    80203f6c:	e1c42783          	lw	a5,-484(s0)
    80203f70:	0057979b          	slliw	a5,a5,0x5
    80203f74:	5098                	lw	a4,32(s1)
    80203f76:	9fb9                	addw	a5,a5,a4
    80203f78:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80203f7a:	e2040493          	addi	s1,s0,-480
    80203f7e:	85a6                	mv	a1,s1
    80203f80:	e5840513          	addi	a0,s0,-424
    80203f84:	00003097          	auipc	ra,0x3
    80203f88:	95c080e7          	jalr	-1700(ra) # 802068e0 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203f8c:	03800613          	li	a2,56
    80203f90:	85a6                	mv	a1,s1
    80203f92:	8556                	mv	a0,s5
    80203f94:	ffffd097          	auipc	ra,0xffffd
    80203f98:	424080e7          	jalr	1060(ra) # 802013b8 <copyout2>
  return 1;
    80203f9c:	957d                	srai	a0,a0,0x3f
    80203f9e:	00156513          	ori	a0,a0,1
    80203fa2:	695e                	ld	s2,464(sp)
    80203fa4:	69be                	ld	s3,456(sp)
    80203fa6:	6a1e                	ld	s4,448(sp)
    80203fa8:	b79d                	j	80203f0e <dirnext+0x22>
    return -1;
    80203faa:	557d                	li	a0,-1
    80203fac:	8082                	ret
    80203fae:	695e                	ld	s2,464(sp)
    80203fb0:	69be                	ld	s3,456(sp)
    80203fb2:	6a1e                	ld	s4,448(sp)
    80203fb4:	bfa9                	j	80203f0e <dirnext+0x22>

0000000080203fb6 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80203fb6:	7179                	addi	sp,sp,-48
    80203fb8:	f406                	sd	ra,40(sp)
    80203fba:	f022                	sd	s0,32(sp)
    80203fbc:	ec26                	sd	s1,24(sp)
    80203fbe:	e052                	sd	s4,0(sp)
    80203fc0:	1800                	addi	s0,sp,48
    80203fc2:	84aa                	mv	s1,a0
    80203fc4:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80203fc6:	0005b023          	sd	zero,0(a1)
    80203fca:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80203fce:	00000097          	auipc	ra,0x0
    80203fd2:	b7c080e7          	jalr	-1156(ra) # 80203b4a <filealloc>
    80203fd6:	e088                	sd	a0,0(s1)
    80203fd8:	cd49                	beqz	a0,80204072 <pipealloc+0xbc>
    80203fda:	00000097          	auipc	ra,0x0
    80203fde:	b70080e7          	jalr	-1168(ra) # 80203b4a <filealloc>
    80203fe2:	00aa3023          	sd	a0,0(s4)
    80203fe6:	c141                	beqz	a0,80204066 <pipealloc+0xb0>
    80203fe8:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80203fea:	ffffc097          	auipc	ra,0xffffc
    80203fee:	598080e7          	jalr	1432(ra) # 80200582 <kalloc>
    80203ff2:	892a                	mv	s2,a0
    80203ff4:	c13d                	beqz	a0,8020405a <pipealloc+0xa4>
    80203ff6:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80203ff8:	4985                	li	s3,1
    80203ffa:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80203ffe:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204002:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204006:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    8020400a:	00006597          	auipc	a1,0x6
    8020400e:	9b658593          	addi	a1,a1,-1610 # 802099c0 <etext+0x9c0>
    80204012:	ffffc097          	auipc	ra,0xffffc
    80204016:	698080e7          	jalr	1688(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    8020401a:	609c                	ld	a5,0(s1)
    8020401c:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204020:	609c                	ld	a5,0(s1)
    80204022:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204026:	609c                	ld	a5,0(s1)
    80204028:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    8020402c:	609c                	ld	a5,0(s1)
    8020402e:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204032:	000a3783          	ld	a5,0(s4)
    80204036:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    8020403a:	000a3783          	ld	a5,0(s4)
    8020403e:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204042:	000a3783          	ld	a5,0(s4)
    80204046:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    8020404a:	000a3783          	ld	a5,0(s4)
    8020404e:	0127b823          	sd	s2,16(a5)
  return 0;
    80204052:	4501                	li	a0,0
    80204054:	6942                	ld	s2,16(sp)
    80204056:	69a2                	ld	s3,8(sp)
    80204058:	a03d                	j	80204086 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    8020405a:	6088                	ld	a0,0(s1)
    8020405c:	c119                	beqz	a0,80204062 <pipealloc+0xac>
    8020405e:	6942                	ld	s2,16(sp)
    80204060:	a029                	j	8020406a <pipealloc+0xb4>
    80204062:	6942                	ld	s2,16(sp)
    80204064:	a039                	j	80204072 <pipealloc+0xbc>
    80204066:	6088                	ld	a0,0(s1)
    80204068:	c50d                	beqz	a0,80204092 <pipealloc+0xdc>
    fileclose(*f0);
    8020406a:	00000097          	auipc	ra,0x0
    8020406e:	b9c080e7          	jalr	-1124(ra) # 80203c06 <fileclose>
  if(*f1)
    80204072:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80204076:	557d                	li	a0,-1
  if(*f1)
    80204078:	c799                	beqz	a5,80204086 <pipealloc+0xd0>
    fileclose(*f1);
    8020407a:	853e                	mv	a0,a5
    8020407c:	00000097          	auipc	ra,0x0
    80204080:	b8a080e7          	jalr	-1142(ra) # 80203c06 <fileclose>
  return -1;
    80204084:	557d                	li	a0,-1
}
    80204086:	70a2                	ld	ra,40(sp)
    80204088:	7402                	ld	s0,32(sp)
    8020408a:	64e2                	ld	s1,24(sp)
    8020408c:	6a02                	ld	s4,0(sp)
    8020408e:	6145                	addi	sp,sp,48
    80204090:	8082                	ret
  return -1;
    80204092:	557d                	li	a0,-1
    80204094:	bfcd                	j	80204086 <pipealloc+0xd0>

0000000080204096 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80204096:	1101                	addi	sp,sp,-32
    80204098:	ec06                	sd	ra,24(sp)
    8020409a:	e822                	sd	s0,16(sp)
    8020409c:	e426                	sd	s1,8(sp)
    8020409e:	e04a                	sd	s2,0(sp)
    802040a0:	1000                	addi	s0,sp,32
    802040a2:	84aa                	mv	s1,a0
    802040a4:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802040a6:	ffffc097          	auipc	ra,0xffffc
    802040aa:	648080e7          	jalr	1608(ra) # 802006ee <acquire>
  if(writable){
    802040ae:	02090d63          	beqz	s2,802040e8 <pipeclose+0x52>
    pi->writeopen = 0;
    802040b2:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    802040b6:	21848513          	addi	a0,s1,536
    802040ba:	ffffe097          	auipc	ra,0xffffe
    802040be:	3f0080e7          	jalr	1008(ra) # 802024aa <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    802040c2:	2204b783          	ld	a5,544(s1)
    802040c6:	eb95                	bnez	a5,802040fa <pipeclose+0x64>
    release(&pi->lock);
    802040c8:	8526                	mv	a0,s1
    802040ca:	ffffc097          	auipc	ra,0xffffc
    802040ce:	678080e7          	jalr	1656(ra) # 80200742 <release>
    kfree((char*)pi);
    802040d2:	8526                	mv	a0,s1
    802040d4:	ffffc097          	auipc	ra,0xffffc
    802040d8:	394080e7          	jalr	916(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    802040dc:	60e2                	ld	ra,24(sp)
    802040de:	6442                	ld	s0,16(sp)
    802040e0:	64a2                	ld	s1,8(sp)
    802040e2:	6902                	ld	s2,0(sp)
    802040e4:	6105                	addi	sp,sp,32
    802040e6:	8082                	ret
    pi->readopen = 0;
    802040e8:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    802040ec:	21c48513          	addi	a0,s1,540
    802040f0:	ffffe097          	auipc	ra,0xffffe
    802040f4:	3ba080e7          	jalr	954(ra) # 802024aa <wakeup>
    802040f8:	b7e9                	j	802040c2 <pipeclose+0x2c>
    release(&pi->lock);
    802040fa:	8526                	mv	a0,s1
    802040fc:	ffffc097          	auipc	ra,0xffffc
    80204100:	646080e7          	jalr	1606(ra) # 80200742 <release>
}
    80204104:	bfe1                	j	802040dc <pipeclose+0x46>

0000000080204106 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204106:	711d                	addi	sp,sp,-96
    80204108:	ec86                	sd	ra,88(sp)
    8020410a:	e8a2                	sd	s0,80(sp)
    8020410c:	e4a6                	sd	s1,72(sp)
    8020410e:	e0ca                	sd	s2,64(sp)
    80204110:	fc4e                	sd	s3,56(sp)
    80204112:	f852                	sd	s4,48(sp)
    80204114:	f456                	sd	s5,40(sp)
    80204116:	f05a                	sd	s6,32(sp)
    80204118:	ec5e                	sd	s7,24(sp)
    8020411a:	1080                	addi	s0,sp,96
    8020411c:	84aa                	mv	s1,a0
    8020411e:	8b2e                	mv	s6,a1
    80204120:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204122:	ffffe097          	auipc	ra,0xffffe
    80204126:	96c080e7          	jalr	-1684(ra) # 80201a8e <myproc>
    8020412a:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020412c:	8526                	mv	a0,s1
    8020412e:	ffffc097          	auipc	ra,0xffffc
    80204132:	5c0080e7          	jalr	1472(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80204136:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80204138:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    8020413c:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80204140:	09505063          	blez	s5,802041c0 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204144:	2184a783          	lw	a5,536(s1)
    80204148:	21c4a703          	lw	a4,540(s1)
    8020414c:	2007879b          	addiw	a5,a5,512
    80204150:	02f71b63          	bne	a4,a5,80204186 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80204154:	2204a783          	lw	a5,544(s1)
    80204158:	c3c1                	beqz	a5,802041d8 <pipewrite+0xd2>
    8020415a:	03092783          	lw	a5,48(s2)
    8020415e:	efad                	bnez	a5,802041d8 <pipewrite+0xd2>
      wakeup(&pi->nread);
    80204160:	8552                	mv	a0,s4
    80204162:	ffffe097          	auipc	ra,0xffffe
    80204166:	348080e7          	jalr	840(ra) # 802024aa <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    8020416a:	85a6                	mv	a1,s1
    8020416c:	854e                	mv	a0,s3
    8020416e:	ffffe097          	auipc	ra,0xffffe
    80204172:	1c0080e7          	jalr	448(ra) # 8020232e <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204176:	2184a783          	lw	a5,536(s1)
    8020417a:	21c4a703          	lw	a4,540(s1)
    8020417e:	2007879b          	addiw	a5,a5,512
    80204182:	fcf709e3          	beq	a4,a5,80204154 <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204186:	4605                	li	a2,1
    80204188:	85da                	mv	a1,s6
    8020418a:	faf40513          	addi	a0,s0,-81
    8020418e:	ffffd097          	auipc	ra,0xffffd
    80204192:	30a080e7          	jalr	778(ra) # 80201498 <copyin2>
    80204196:	57fd                	li	a5,-1
    80204198:	02f50463          	beq	a0,a5,802041c0 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    8020419c:	21c4a783          	lw	a5,540(s1)
    802041a0:	0017871b          	addiw	a4,a5,1
    802041a4:	20e4ae23          	sw	a4,540(s1)
    802041a8:	1ff7f793          	andi	a5,a5,511
    802041ac:	97a6                	add	a5,a5,s1
    802041ae:	faf44703          	lbu	a4,-81(s0)
    802041b2:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    802041b6:	2b85                	addiw	s7,s7,1
    802041b8:	0b05                	addi	s6,s6,1
    802041ba:	f97a95e3          	bne	s5,s7,80204144 <pipewrite+0x3e>
    802041be:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    802041c0:	21848513          	addi	a0,s1,536
    802041c4:	ffffe097          	auipc	ra,0xffffe
    802041c8:	2e6080e7          	jalr	742(ra) # 802024aa <wakeup>
  release(&pi->lock);
    802041cc:	8526                	mv	a0,s1
    802041ce:	ffffc097          	auipc	ra,0xffffc
    802041d2:	574080e7          	jalr	1396(ra) # 80200742 <release>
  return i;
    802041d6:	a039                	j	802041e4 <pipewrite+0xde>
        release(&pi->lock);
    802041d8:	8526                	mv	a0,s1
    802041da:	ffffc097          	auipc	ra,0xffffc
    802041de:	568080e7          	jalr	1384(ra) # 80200742 <release>
        return -1;
    802041e2:	5bfd                	li	s7,-1
}
    802041e4:	855e                	mv	a0,s7
    802041e6:	60e6                	ld	ra,88(sp)
    802041e8:	6446                	ld	s0,80(sp)
    802041ea:	64a6                	ld	s1,72(sp)
    802041ec:	6906                	ld	s2,64(sp)
    802041ee:	79e2                	ld	s3,56(sp)
    802041f0:	7a42                	ld	s4,48(sp)
    802041f2:	7aa2                	ld	s5,40(sp)
    802041f4:	7b02                	ld	s6,32(sp)
    802041f6:	6be2                	ld	s7,24(sp)
    802041f8:	6125                	addi	sp,sp,96
    802041fa:	8082                	ret

00000000802041fc <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    802041fc:	715d                	addi	sp,sp,-80
    802041fe:	e486                	sd	ra,72(sp)
    80204200:	e0a2                	sd	s0,64(sp)
    80204202:	fc26                	sd	s1,56(sp)
    80204204:	f84a                	sd	s2,48(sp)
    80204206:	f44e                	sd	s3,40(sp)
    80204208:	f052                	sd	s4,32(sp)
    8020420a:	ec56                	sd	s5,24(sp)
    8020420c:	0880                	addi	s0,sp,80
    8020420e:	84aa                	mv	s1,a0
    80204210:	892e                	mv	s2,a1
    80204212:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204214:	ffffe097          	auipc	ra,0xffffe
    80204218:	87a080e7          	jalr	-1926(ra) # 80201a8e <myproc>
    8020421c:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    8020421e:	8526                	mv	a0,s1
    80204220:	ffffc097          	auipc	ra,0xffffc
    80204224:	4ce080e7          	jalr	1230(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204228:	2184a703          	lw	a4,536(s1)
    8020422c:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204230:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204234:	02f71663          	bne	a4,a5,80204260 <piperead+0x64>
    80204238:	2244a783          	lw	a5,548(s1)
    8020423c:	cb9d                	beqz	a5,80204272 <piperead+0x76>
    if(pr->killed){
    8020423e:	0309a783          	lw	a5,48(s3)
    80204242:	e38d                	bnez	a5,80204264 <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204244:	85a6                	mv	a1,s1
    80204246:	8556                	mv	a0,s5
    80204248:	ffffe097          	auipc	ra,0xffffe
    8020424c:	0e6080e7          	jalr	230(ra) # 8020232e <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204250:	2184a703          	lw	a4,536(s1)
    80204254:	21c4a783          	lw	a5,540(s1)
    80204258:	fef700e3          	beq	a4,a5,80204238 <piperead+0x3c>
    8020425c:	e85a                	sd	s6,16(sp)
    8020425e:	a819                	j	80204274 <piperead+0x78>
    80204260:	e85a                	sd	s6,16(sp)
    80204262:	a809                	j	80204274 <piperead+0x78>
      release(&pi->lock);
    80204264:	8526                	mv	a0,s1
    80204266:	ffffc097          	auipc	ra,0xffffc
    8020426a:	4dc080e7          	jalr	1244(ra) # 80200742 <release>
      return -1;
    8020426e:	59fd                	li	s3,-1
    80204270:	a09d                	j	802042d6 <piperead+0xda>
    80204272:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204274:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204276:	fbf40b13          	addi	s6,s0,-65
    8020427a:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8020427c:	05405163          	blez	s4,802042be <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80204280:	2184a783          	lw	a5,536(s1)
    80204284:	21c4a703          	lw	a4,540(s1)
    80204288:	02f70b63          	beq	a4,a5,802042be <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    8020428c:	0017871b          	addiw	a4,a5,1
    80204290:	20e4ac23          	sw	a4,536(s1)
    80204294:	1ff7f793          	andi	a5,a5,511
    80204298:	97a6                	add	a5,a5,s1
    8020429a:	0187c783          	lbu	a5,24(a5)
    8020429e:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    802042a2:	4605                	li	a2,1
    802042a4:	85da                	mv	a1,s6
    802042a6:	854a                	mv	a0,s2
    802042a8:	ffffd097          	auipc	ra,0xffffd
    802042ac:	110080e7          	jalr	272(ra) # 802013b8 <copyout2>
    802042b0:	01550763          	beq	a0,s5,802042be <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802042b4:	2985                	addiw	s3,s3,1
    802042b6:	0905                	addi	s2,s2,1
    802042b8:	fd3a14e3          	bne	s4,s3,80204280 <piperead+0x84>
    802042bc:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    802042be:	21c48513          	addi	a0,s1,540
    802042c2:	ffffe097          	auipc	ra,0xffffe
    802042c6:	1e8080e7          	jalr	488(ra) # 802024aa <wakeup>
  release(&pi->lock);
    802042ca:	8526                	mv	a0,s1
    802042cc:	ffffc097          	auipc	ra,0xffffc
    802042d0:	476080e7          	jalr	1142(ra) # 80200742 <release>
    802042d4:	6b42                	ld	s6,16(sp)
  return i;
}
    802042d6:	854e                	mv	a0,s3
    802042d8:	60a6                	ld	ra,72(sp)
    802042da:	6406                	ld	s0,64(sp)
    802042dc:	74e2                	ld	s1,56(sp)
    802042de:	7942                	ld	s2,48(sp)
    802042e0:	79a2                	ld	s3,40(sp)
    802042e2:	7a02                	ld	s4,32(sp)
    802042e4:	6ae2                	ld	s5,24(sp)
    802042e6:	6161                	addi	sp,sp,80
    802042e8:	8082                	ret

00000000802042ea <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    802042ea:	de010113          	addi	sp,sp,-544
    802042ee:	20113c23          	sd	ra,536(sp)
    802042f2:	20813823          	sd	s0,528(sp)
    802042f6:	20913423          	sd	s1,520(sp)
    802042fa:	21213023          	sd	s2,512(sp)
    802042fe:	1400                	addi	s0,sp,544
    80204300:	892a                	mv	s2,a0
    80204302:	dea43423          	sd	a0,-536(s0)
    80204306:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    8020430a:	ffffd097          	auipc	ra,0xffffd
    8020430e:	784080e7          	jalr	1924(ra) # 80201a8e <myproc>
    80204312:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204314:	ffffc097          	auipc	ra,0xffffc
    80204318:	26e080e7          	jalr	622(ra) # 80200582 <kalloc>
    8020431c:	3c050e63          	beqz	a0,802046f8 <exec+0x40e>
    80204320:	ffce                	sd	s3,504(sp)
    80204322:	f3da                	sd	s6,480(sp)
    80204324:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204326:	6605                	lui	a2,0x1
    80204328:	6cac                	ld	a1,88(s1)
    8020432a:	ffffc097          	auipc	ra,0xffffc
    8020432e:	4bc080e7          	jalr	1212(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204332:	000b3023          	sd	zero,0(s6)
    80204336:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    8020433a:	854a                	mv	a0,s2
    8020433c:	00003097          	auipc	ra,0x3
    80204340:	c24080e7          	jalr	-988(ra) # 80206f60 <ename>
    80204344:	89aa                	mv	s3,a0
    80204346:	3c050063          	beqz	a0,80204706 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    8020434a:	00002097          	auipc	ra,0x2
    8020434e:	3d6080e7          	jalr	982(ra) # 80206720 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204352:	04000713          	li	a4,64
    80204356:	4681                	li	a3,0
    80204358:	e4840613          	addi	a2,s0,-440
    8020435c:	4581                	li	a1,0
    8020435e:	854e                	mv	a0,s3
    80204360:	00002097          	auipc	ra,0x2
    80204364:	a86080e7          	jalr	-1402(ra) # 80205de6 <eread>
    80204368:	04000793          	li	a5,64
    8020436c:	00f51a63          	bne	a0,a5,80204380 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204370:	e4842703          	lw	a4,-440(s0)
    80204374:	464c47b7          	lui	a5,0x464c4
    80204378:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    8020437c:	00f70963          	beq	a4,a5,8020438e <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204380:	4581                	li	a1,0
    80204382:	855a                	mv	a0,s6
    80204384:	ffffd097          	auipc	ra,0xffffd
    80204388:	340080e7          	jalr	832(ra) # 802016c4 <kvmfree>
  if(ep){
    8020438c:	a60d                	j	802046ae <exec+0x3c4>
    8020438e:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204390:	8526                	mv	a0,s1
    80204392:	ffffd097          	auipc	ra,0xffffd
    80204396:	7e0080e7          	jalr	2016(ra) # 80201b72 <proc_pagetable>
    8020439a:	8baa                	mv	s7,a0
    8020439c:	36050363          	beqz	a0,80204702 <exec+0x418>
    802043a0:	fbd2                	sd	s4,496(sp)
    802043a2:	f7d6                	sd	s5,488(sp)
    802043a4:	ebe2                	sd	s8,464(sp)
    802043a6:	e7e6                	sd	s9,456(sp)
    802043a8:	e3ea                	sd	s10,448(sp)
    802043aa:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802043ac:	e6842783          	lw	a5,-408(s0)
    802043b0:	e8045703          	lhu	a4,-384(s0)
    802043b4:	10070663          	beqz	a4,802044c0 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802043b8:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802043ba:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802043bc:	e1040713          	addi	a4,s0,-496
    802043c0:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    802043c4:	6d05                	lui	s10,0x1
    802043c6:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    802043ca:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    802043ce:	6a85                	lui	s5,0x1
    802043d0:	a885                	j	80204440 <exec+0x156>
      panic("loadseg: address should exist");
    802043d2:	00005517          	auipc	a0,0x5
    802043d6:	76650513          	addi	a0,a0,1894 # 80209b38 <etext+0xb38>
    802043da:	ffffc097          	auipc	ra,0xffffc
    802043de:	d6a080e7          	jalr	-662(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    802043e2:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    802043e4:	8726                	mv	a4,s1
    802043e6:	012c86bb          	addw	a3,s9,s2
    802043ea:	4581                	li	a1,0
    802043ec:	854e                	mv	a0,s3
    802043ee:	00002097          	auipc	ra,0x2
    802043f2:	9f8080e7          	jalr	-1544(ra) # 80205de6 <eread>
    802043f6:	2501                	sext.w	a0,a0
    802043f8:	28a49463          	bne	s1,a0,80204680 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    802043fc:	012a893b          	addw	s2,s5,s2
    80204400:	03497563          	bgeu	s2,s4,8020442a <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204404:	02091593          	slli	a1,s2,0x20
    80204408:	9181                	srli	a1,a1,0x20
    8020440a:	95e2                	add	a1,a1,s8
    8020440c:	855e                	mv	a0,s7
    8020440e:	ffffc097          	auipc	ra,0xffffc
    80204412:	7c0080e7          	jalr	1984(ra) # 80200bce <walkaddr>
    80204416:	862a                	mv	a2,a0
    if(pa == NULL)
    80204418:	dd4d                	beqz	a0,802043d2 <exec+0xe8>
    if(sz - i < PGSIZE)
    8020441a:	412a04bb          	subw	s1,s4,s2
    8020441e:	0004879b          	sext.w	a5,s1
    80204422:	fcfd70e3          	bgeu	s10,a5,802043e2 <exec+0xf8>
    80204426:	84d6                	mv	s1,s5
    80204428:	bf6d                	j	802043e2 <exec+0xf8>
    sz = sz1;
    8020442a:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    8020442e:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204430:	e0843783          	ld	a5,-504(s0)
    80204434:	0387879b          	addiw	a5,a5,56
    80204438:	e8045703          	lhu	a4,-384(s0)
    8020443c:	08edd363          	bge	s11,a4,802044c2 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204440:	2781                	sext.w	a5,a5
    80204442:	e0f43423          	sd	a5,-504(s0)
    80204446:	03800713          	li	a4,56
    8020444a:	86be                	mv	a3,a5
    8020444c:	df043603          	ld	a2,-528(s0)
    80204450:	4581                	li	a1,0
    80204452:	854e                	mv	a0,s3
    80204454:	00002097          	auipc	ra,0x2
    80204458:	992080e7          	jalr	-1646(ra) # 80205de6 <eread>
    8020445c:	03800793          	li	a5,56
    80204460:	20f51e63          	bne	a0,a5,8020467c <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204464:	e1042783          	lw	a5,-496(s0)
    80204468:	4705                	li	a4,1
    8020446a:	fce792e3          	bne	a5,a4,8020442e <exec+0x144>
    if(ph.memsz < ph.filesz)
    8020446e:	e3843683          	ld	a3,-456(s0)
    80204472:	e3043783          	ld	a5,-464(s0)
    80204476:	26f6e463          	bltu	a3,a5,802046de <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    8020447a:	e2043783          	ld	a5,-480(s0)
    8020447e:	96be                	add	a3,a3,a5
    80204480:	26f6e263          	bltu	a3,a5,802046e4 <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204484:	8626                	mv	a2,s1
    80204486:	85da                	mv	a1,s6
    80204488:	855e                	mv	a0,s7
    8020448a:	ffffd097          	auipc	ra,0xffffd
    8020448e:	bb4080e7          	jalr	-1100(ra) # 8020103e <uvmalloc>
    80204492:	e0a43023          	sd	a0,-512(s0)
    80204496:	24050a63          	beqz	a0,802046ea <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    8020449a:	e2043c03          	ld	s8,-480(s0)
    8020449e:	de043783          	ld	a5,-544(s0)
    802044a2:	00fc77b3          	and	a5,s8,a5
    802044a6:	1c079d63          	bnez	a5,80204680 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    802044aa:	e1842c83          	lw	s9,-488(s0)
    802044ae:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    802044b2:	000a0463          	beqz	s4,802044ba <exec+0x1d0>
    802044b6:	4901                	li	s2,0
    802044b8:	b7b1                	j	80204404 <exec+0x11a>
    sz = sz1;
    802044ba:	e0043483          	ld	s1,-512(s0)
    802044be:	bf85                	j	8020442e <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802044c0:	4481                	li	s1,0
  eunlock(ep);
    802044c2:	854e                	mv	a0,s3
    802044c4:	00002097          	auipc	ra,0x2
    802044c8:	292080e7          	jalr	658(ra) # 80206756 <eunlock>
  eput(ep);
    802044cc:	854e                	mv	a0,s3
    802044ce:	00002097          	auipc	ra,0x2
    802044d2:	2d6080e7          	jalr	726(ra) # 802067a4 <eput>
  p = myproc();
    802044d6:	ffffd097          	auipc	ra,0xffffd
    802044da:	5b8080e7          	jalr	1464(ra) # 80201a8e <myproc>
    802044de:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    802044e0:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    802044e4:	6985                	lui	s3,0x1
    802044e6:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    802044e8:	99a6                	add	s3,s3,s1
    802044ea:	77fd                	lui	a5,0xfffff
    802044ec:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    802044f0:	6689                	lui	a3,0x2
    802044f2:	96ce                	add	a3,a3,s3
    802044f4:	864e                	mv	a2,s3
    802044f6:	85da                	mv	a1,s6
    802044f8:	855e                	mv	a0,s7
    802044fa:	ffffd097          	auipc	ra,0xffffd
    802044fe:	b44080e7          	jalr	-1212(ra) # 8020103e <uvmalloc>
    80204502:	892a                	mv	s2,a0
    80204504:	e0a43023          	sd	a0,-512(s0)
    80204508:	e509                	bnez	a0,80204512 <exec+0x228>
  if(pagetable)
    8020450a:	e1343023          	sd	s3,-512(s0)
    8020450e:	4981                	li	s3,0
    80204510:	aa85                	j	80204680 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204512:	75f9                	lui	a1,0xffffe
    80204514:	95aa                	add	a1,a1,a0
    80204516:	855e                	mv	a0,s7
    80204518:	ffffd097          	auipc	ra,0xffffd
    8020451c:	de2080e7          	jalr	-542(ra) # 802012fa <uvmclear>
  stackbase = sp - PGSIZE;
    80204520:	7c7d                	lui	s8,0xfffff
    80204522:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204524:	df843783          	ld	a5,-520(s0)
    80204528:	6388                	ld	a0,0(a5)
    8020452a:	c52d                	beqz	a0,80204594 <exec+0x2aa>
    8020452c:	e8840993          	addi	s3,s0,-376
    80204530:	f8840c93          	addi	s9,s0,-120
    80204534:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204536:	ffffc097          	auipc	ra,0xffffc
    8020453a:	3d0080e7          	jalr	976(ra) # 80200906 <strlen>
    8020453e:	0015079b          	addiw	a5,a0,1
    80204542:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204546:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    8020454a:	1b896363          	bltu	s2,s8,802046f0 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    8020454e:	df843d83          	ld	s11,-520(s0)
    80204552:	000dba03          	ld	s4,0(s11)
    80204556:	8552                	mv	a0,s4
    80204558:	ffffc097          	auipc	ra,0xffffc
    8020455c:	3ae080e7          	jalr	942(ra) # 80200906 <strlen>
    80204560:	0015069b          	addiw	a3,a0,1
    80204564:	8652                	mv	a2,s4
    80204566:	85ca                	mv	a1,s2
    80204568:	855e                	mv	a0,s7
    8020456a:	ffffd097          	auipc	ra,0xffffd
    8020456e:	dc2080e7          	jalr	-574(ra) # 8020132c <copyout>
    80204572:	18054163          	bltz	a0,802046f4 <exec+0x40a>
    ustack[argc] = sp;
    80204576:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    8020457a:	0485                	addi	s1,s1,1
    8020457c:	008d8793          	addi	a5,s11,8
    80204580:	def43c23          	sd	a5,-520(s0)
    80204584:	008db503          	ld	a0,8(s11)
    80204588:	c909                	beqz	a0,8020459a <exec+0x2b0>
    if(argc >= MAXARG)
    8020458a:	09a1                	addi	s3,s3,8
    8020458c:	fb9995e3          	bne	s3,s9,80204536 <exec+0x24c>
  ep = 0;
    80204590:	4981                	li	s3,0
    80204592:	a0fd                	j	80204680 <exec+0x396>
  sp = sz;
    80204594:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    80204598:	4481                	li	s1,0
  ustack[argc] = 0;
    8020459a:	00349793          	slli	a5,s1,0x3
    8020459e:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdd5f90>
    802045a2:	97a2                	add	a5,a5,s0
    802045a4:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    802045a8:	00148693          	addi	a3,s1,1
    802045ac:	068e                	slli	a3,a3,0x3
    802045ae:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    802045b2:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    802045b6:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    802045ba:	f58968e3          	bltu	s2,s8,8020450a <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    802045be:	e8840613          	addi	a2,s0,-376
    802045c2:	85ca                	mv	a1,s2
    802045c4:	855e                	mv	a0,s7
    802045c6:	ffffd097          	auipc	ra,0xffffd
    802045ca:	d66080e7          	jalr	-666(ra) # 8020132c <copyout>
    802045ce:	12054763          	bltz	a0,802046fc <exec+0x412>
  p->trapframe->a1 = sp;
    802045d2:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    802045d6:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    802045da:	de843783          	ld	a5,-536(s0)
    802045de:	0007c703          	lbu	a4,0(a5)
    802045e2:	cf11                	beqz	a4,802045fe <exec+0x314>
    802045e4:	0785                	addi	a5,a5,1
    if(*s == '/')
    802045e6:	02f00693          	li	a3,47
    802045ea:	a039                	j	802045f8 <exec+0x30e>
      last = s+1;
    802045ec:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    802045f0:	0785                	addi	a5,a5,1
    802045f2:	fff7c703          	lbu	a4,-1(a5)
    802045f6:	c701                	beqz	a4,802045fe <exec+0x314>
    if(*s == '/')
    802045f8:	fed71ce3          	bne	a4,a3,802045f0 <exec+0x306>
    802045fc:	bfc5                	j	802045ec <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    802045fe:	4641                	li	a2,16
    80204600:	de843583          	ld	a1,-536(s0)
    80204604:	160a8513          	addi	a0,s5,352
    80204608:	ffffc097          	auipc	ra,0xffffc
    8020460c:	2cc080e7          	jalr	716(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204610:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204614:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204618:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    8020461c:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204620:	e0043783          	ld	a5,-512(s0)
    80204624:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204628:	060ab783          	ld	a5,96(s5)
    8020462c:	e6043703          	ld	a4,-416(s0)
    80204630:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204632:	060ab783          	ld	a5,96(s5)
    80204636:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    8020463a:	85ea                	mv	a1,s10
    8020463c:	ffffd097          	auipc	ra,0xffffd
    80204640:	5d2080e7          	jalr	1490(ra) # 80201c0e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204644:	058ab783          	ld	a5,88(s5)
    80204648:	83b1                	srli	a5,a5,0xc
    8020464a:	577d                	li	a4,-1
    8020464c:	177e                	slli	a4,a4,0x3f
    8020464e:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204650:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204654:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204658:	4581                	li	a1,0
    8020465a:	854e                	mv	a0,s3
    8020465c:	ffffd097          	auipc	ra,0xffffd
    80204660:	068080e7          	jalr	104(ra) # 802016c4 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204664:	0004851b          	sext.w	a0,s1
    80204668:	79fe                	ld	s3,504(sp)
    8020466a:	7a5e                	ld	s4,496(sp)
    8020466c:	7abe                	ld	s5,488(sp)
    8020466e:	7b1e                	ld	s6,480(sp)
    80204670:	6bfe                	ld	s7,472(sp)
    80204672:	6c5e                	ld	s8,464(sp)
    80204674:	6cbe                	ld	s9,456(sp)
    80204676:	6d1e                	ld	s10,448(sp)
    80204678:	7dfa                	ld	s11,440(sp)
    8020467a:	a0b9                	j	802046c8 <exec+0x3de>
    8020467c:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    80204680:	e0043583          	ld	a1,-512(s0)
    80204684:	855e                	mv	a0,s7
    80204686:	ffffd097          	auipc	ra,0xffffd
    8020468a:	588080e7          	jalr	1416(ra) # 80201c0e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    8020468e:	4581                	li	a1,0
    80204690:	855a                	mv	a0,s6
    80204692:	ffffd097          	auipc	ra,0xffffd
    80204696:	032080e7          	jalr	50(ra) # 802016c4 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    8020469a:	557d                	li	a0,-1
  if(ep){
    8020469c:	06098f63          	beqz	s3,8020471a <exec+0x430>
    802046a0:	7a5e                	ld	s4,496(sp)
    802046a2:	7abe                	ld	s5,488(sp)
    802046a4:	6bfe                	ld	s7,472(sp)
    802046a6:	6c5e                	ld	s8,464(sp)
    802046a8:	6cbe                	ld	s9,456(sp)
    802046aa:	6d1e                	ld	s10,448(sp)
    802046ac:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    802046ae:	854e                	mv	a0,s3
    802046b0:	00002097          	auipc	ra,0x2
    802046b4:	0a6080e7          	jalr	166(ra) # 80206756 <eunlock>
    eput(ep);
    802046b8:	854e                	mv	a0,s3
    802046ba:	00002097          	auipc	ra,0x2
    802046be:	0ea080e7          	jalr	234(ra) # 802067a4 <eput>
  return -1;
    802046c2:	557d                	li	a0,-1
    802046c4:	79fe                	ld	s3,504(sp)
    802046c6:	7b1e                	ld	s6,480(sp)
}
    802046c8:	21813083          	ld	ra,536(sp)
    802046cc:	21013403          	ld	s0,528(sp)
    802046d0:	20813483          	ld	s1,520(sp)
    802046d4:	20013903          	ld	s2,512(sp)
    802046d8:	22010113          	addi	sp,sp,544
    802046dc:	8082                	ret
    802046de:	e0943023          	sd	s1,-512(s0)
    802046e2:	bf79                	j	80204680 <exec+0x396>
    802046e4:	e0943023          	sd	s1,-512(s0)
    802046e8:	bf61                	j	80204680 <exec+0x396>
    802046ea:	e0943023          	sd	s1,-512(s0)
    802046ee:	bf49                	j	80204680 <exec+0x396>
  ep = 0;
    802046f0:	4981                	li	s3,0
    802046f2:	b779                	j	80204680 <exec+0x396>
    802046f4:	4981                	li	s3,0
  if(pagetable)
    802046f6:	b769                	j	80204680 <exec+0x396>
    return -1;
    802046f8:	557d                	li	a0,-1
    802046fa:	b7f9                	j	802046c8 <exec+0x3de>
  sz = sz1;
    802046fc:	e0043983          	ld	s3,-512(s0)
    80204700:	b529                	j	8020450a <exec+0x220>
    80204702:	6bfe                	ld	s7,472(sp)
    80204704:	b9b5                	j	80204380 <exec+0x96>
    kvmfree(kpagetable, 0);
    80204706:	4581                	li	a1,0
    80204708:	855a                	mv	a0,s6
    8020470a:	ffffd097          	auipc	ra,0xffffd
    8020470e:	fba080e7          	jalr	-70(ra) # 802016c4 <kvmfree>
  return -1;
    80204712:	557d                	li	a0,-1
    80204714:	79fe                	ld	s3,504(sp)
    80204716:	7b1e                	ld	s6,480(sp)
    80204718:	bf45                	j	802046c8 <exec+0x3de>
    8020471a:	79fe                	ld	s3,504(sp)
    8020471c:	7a5e                	ld	s4,496(sp)
    8020471e:	7abe                	ld	s5,488(sp)
    80204720:	7b1e                	ld	s6,480(sp)
    80204722:	6bfe                	ld	s7,472(sp)
    80204724:	6c5e                	ld	s8,464(sp)
    80204726:	6cbe                	ld	s9,456(sp)
    80204728:	6d1e                	ld	s10,448(sp)
    8020472a:	7dfa                	ld	s11,440(sp)
    8020472c:	bf71                	j	802046c8 <exec+0x3de>

000000008020472e <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    8020472e:	7179                	addi	sp,sp,-48
    80204730:	f406                	sd	ra,40(sp)
    80204732:	f022                	sd	s0,32(sp)
    80204734:	ec26                	sd	s1,24(sp)
    80204736:	e84a                	sd	s2,16(sp)
    80204738:	1800                	addi	s0,sp,48
    8020473a:	892e                	mv	s2,a1
    8020473c:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    8020473e:	fdc40593          	addi	a1,s0,-36
    80204742:	fffff097          	auipc	ra,0xfffff
    80204746:	82e080e7          	jalr	-2002(ra) # 80202f70 <argint>
    8020474a:	04054063          	bltz	a0,8020478a <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    8020474e:	fdc42703          	lw	a4,-36(s0)
    80204752:	47bd                	li	a5,15
    80204754:	02e7ed63          	bltu	a5,a4,8020478e <argfd+0x60>
    80204758:	ffffd097          	auipc	ra,0xffffd
    8020475c:	336080e7          	jalr	822(ra) # 80201a8e <myproc>
    80204760:	fdc42703          	lw	a4,-36(s0)
    80204764:	01a70793          	addi	a5,a4,26
    80204768:	078e                	slli	a5,a5,0x3
    8020476a:	953e                	add	a0,a0,a5
    8020476c:	651c                	ld	a5,8(a0)
    8020476e:	c395                	beqz	a5,80204792 <argfd+0x64>
    return -1;
  if(pfd)
    80204770:	00090463          	beqz	s2,80204778 <argfd+0x4a>
    *pfd = fd;
    80204774:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204778:	4501                	li	a0,0
  if(pf)
    8020477a:	c091                	beqz	s1,8020477e <argfd+0x50>
    *pf = f;
    8020477c:	e09c                	sd	a5,0(s1)
}
    8020477e:	70a2                	ld	ra,40(sp)
    80204780:	7402                	ld	s0,32(sp)
    80204782:	64e2                	ld	s1,24(sp)
    80204784:	6942                	ld	s2,16(sp)
    80204786:	6145                	addi	sp,sp,48
    80204788:	8082                	ret
    return -1;
    8020478a:	557d                	li	a0,-1
    8020478c:	bfcd                	j	8020477e <argfd+0x50>
    return -1;
    8020478e:	557d                	li	a0,-1
    80204790:	b7fd                	j	8020477e <argfd+0x50>
    80204792:	557d                	li	a0,-1
    80204794:	b7ed                	j	8020477e <argfd+0x50>

0000000080204796 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204796:	1101                	addi	sp,sp,-32
    80204798:	ec06                	sd	ra,24(sp)
    8020479a:	e822                	sd	s0,16(sp)
    8020479c:	e426                	sd	s1,8(sp)
    8020479e:	1000                	addi	s0,sp,32
    802047a0:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    802047a2:	ffffd097          	auipc	ra,0xffffd
    802047a6:	2ec080e7          	jalr	748(ra) # 80201a8e <myproc>
    802047aa:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    802047ac:	0d850793          	addi	a5,a0,216
    802047b0:	4501                	li	a0,0
    802047b2:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    802047b4:	6398                	ld	a4,0(a5)
    802047b6:	cb19                	beqz	a4,802047cc <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    802047b8:	2505                	addiw	a0,a0,1
    802047ba:	07a1                	addi	a5,a5,8
    802047bc:	fed51ce3          	bne	a0,a3,802047b4 <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    802047c0:	557d                	li	a0,-1
}
    802047c2:	60e2                	ld	ra,24(sp)
    802047c4:	6442                	ld	s0,16(sp)
    802047c6:	64a2                	ld	s1,8(sp)
    802047c8:	6105                	addi	sp,sp,32
    802047ca:	8082                	ret
      p->ofile[fd] = f;
    802047cc:	01a50793          	addi	a5,a0,26
    802047d0:	078e                	slli	a5,a5,0x3
    802047d2:	963e                	add	a2,a2,a5
    802047d4:	e604                	sd	s1,8(a2)
      return fd;
    802047d6:	b7f5                	j	802047c2 <fdalloc+0x2c>

00000000802047d8 <create>:
  return filestat(f, st);
}

static struct dirent*
create(char *path, short type, int mode)
{
    802047d8:	7169                	addi	sp,sp,-304
    802047da:	f606                	sd	ra,296(sp)
    802047dc:	f222                	sd	s0,288(sp)
    802047de:	ee26                	sd	s1,280(sp)
    802047e0:	ea4a                	sd	s2,272(sp)
    802047e2:	e64e                	sd	s3,264(sp)
    802047e4:	1a00                	addi	s0,sp,304
    802047e6:	89ae                	mv	s3,a1
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    802047e8:	ed040593          	addi	a1,s0,-304
    802047ec:	00002097          	auipc	ra,0x2
    802047f0:	792080e7          	jalr	1938(ra) # 80206f7e <enameparent>
    802047f4:	84aa                	mv	s1,a0
    802047f6:	c545                	beqz	a0,8020489e <create+0xc6>
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
    802047f8:	00002097          	auipc	ra,0x2
    802047fc:	f28080e7          	jalr	-216(ra) # 80206720 <elock>
  if (type == T_DIR) {
    80204800:	fff98613          	addi	a2,s3,-1
    80204804:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    80204808:	0612                	slli	a2,a2,0x4
    8020480a:	ed040593          	addi	a1,s0,-304
    8020480e:	8526                	mv	a0,s1
    80204810:	00002097          	auipc	ra,0x2
    80204814:	45c080e7          	jalr	1116(ra) # 80206c6c <ealloc>
    80204818:	892a                	mv	s2,a0
    8020481a:	c131                	beqz	a0,8020485e <create+0x86>
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020481c:	4785                	li	a5,1
    8020481e:	04f98b63          	beq	s3,a5,80204874 <create+0x9c>
    80204822:	4789                	li	a5,2
    80204824:	00f99663          	bne	s3,a5,80204830 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80204828:	10054783          	lbu	a5,256(a0)
    8020482c:	8bc1                	andi	a5,a5,16
    8020482e:	e7b9                	bnez	a5,8020487c <create+0xa4>
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
    80204830:	8526                	mv	a0,s1
    80204832:	00002097          	auipc	ra,0x2
    80204836:	f24080e7          	jalr	-220(ra) # 80206756 <eunlock>
  eput(dp);
    8020483a:	8526                	mv	a0,s1
    8020483c:	00002097          	auipc	ra,0x2
    80204840:	f68080e7          	jalr	-152(ra) # 802067a4 <eput>

  elock(ep);
    80204844:	854a                	mv	a0,s2
    80204846:	00002097          	auipc	ra,0x2
    8020484a:	eda080e7          	jalr	-294(ra) # 80206720 <elock>
  return ep;
}
    8020484e:	854a                	mv	a0,s2
    80204850:	70b2                	ld	ra,296(sp)
    80204852:	7412                	ld	s0,288(sp)
    80204854:	64f2                	ld	s1,280(sp)
    80204856:	6952                	ld	s2,272(sp)
    80204858:	69b2                	ld	s3,264(sp)
    8020485a:	6155                	addi	sp,sp,304
    8020485c:	8082                	ret
    eunlock(dp);
    8020485e:	8526                	mv	a0,s1
    80204860:	00002097          	auipc	ra,0x2
    80204864:	ef6080e7          	jalr	-266(ra) # 80206756 <eunlock>
    eput(dp);
    80204868:	8526                	mv	a0,s1
    8020486a:	00002097          	auipc	ra,0x2
    8020486e:	f3a080e7          	jalr	-198(ra) # 802067a4 <eput>
    return NULL;
    80204872:	bff1                	j	8020484e <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80204874:	10054783          	lbu	a5,256(a0)
    80204878:	8bc1                	andi	a5,a5,16
    8020487a:	fbdd                	bnez	a5,80204830 <create+0x58>
    eunlock(dp);
    8020487c:	8526                	mv	a0,s1
    8020487e:	00002097          	auipc	ra,0x2
    80204882:	ed8080e7          	jalr	-296(ra) # 80206756 <eunlock>
    eput(ep);
    80204886:	854a                	mv	a0,s2
    80204888:	00002097          	auipc	ra,0x2
    8020488c:	f1c080e7          	jalr	-228(ra) # 802067a4 <eput>
    eput(dp);
    80204890:	8526                	mv	a0,s1
    80204892:	00002097          	auipc	ra,0x2
    80204896:	f12080e7          	jalr	-238(ra) # 802067a4 <eput>
    return NULL;
    8020489a:	4901                	li	s2,0
    8020489c:	bf4d                	j	8020484e <create+0x76>
    return NULL;
    8020489e:	892a                	mv	s2,a0
    802048a0:	b77d                	j	8020484e <create+0x76>

00000000802048a2 <sys_dup>:
{
    802048a2:	7179                	addi	sp,sp,-48
    802048a4:	f406                	sd	ra,40(sp)
    802048a6:	f022                	sd	s0,32(sp)
    802048a8:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    802048aa:	fd840613          	addi	a2,s0,-40
    802048ae:	4581                	li	a1,0
    802048b0:	4501                	li	a0,0
    802048b2:	00000097          	auipc	ra,0x0
    802048b6:	e7c080e7          	jalr	-388(ra) # 8020472e <argfd>
    return -1;
    802048ba:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802048bc:	02054763          	bltz	a0,802048ea <sys_dup+0x48>
    802048c0:	ec26                	sd	s1,24(sp)
    802048c2:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802048c4:	fd843903          	ld	s2,-40(s0)
    802048c8:	854a                	mv	a0,s2
    802048ca:	00000097          	auipc	ra,0x0
    802048ce:	ecc080e7          	jalr	-308(ra) # 80204796 <fdalloc>
    802048d2:	84aa                	mv	s1,a0
    return -1;
    802048d4:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    802048d6:	00054f63          	bltz	a0,802048f4 <sys_dup+0x52>
  filedup(f);
    802048da:	854a                	mv	a0,s2
    802048dc:	fffff097          	auipc	ra,0xfffff
    802048e0:	2d8080e7          	jalr	728(ra) # 80203bb4 <filedup>
  return fd;
    802048e4:	87a6                	mv	a5,s1
    802048e6:	64e2                	ld	s1,24(sp)
    802048e8:	6942                	ld	s2,16(sp)
}
    802048ea:	853e                	mv	a0,a5
    802048ec:	70a2                	ld	ra,40(sp)
    802048ee:	7402                	ld	s0,32(sp)
    802048f0:	6145                	addi	sp,sp,48
    802048f2:	8082                	ret
    802048f4:	64e2                	ld	s1,24(sp)
    802048f6:	6942                	ld	s2,16(sp)
    802048f8:	bfcd                	j	802048ea <sys_dup+0x48>

00000000802048fa <sys_read>:
{
    802048fa:	7179                	addi	sp,sp,-48
    802048fc:	f406                	sd	ra,40(sp)
    802048fe:	f022                	sd	s0,32(sp)
    80204900:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204902:	fe840613          	addi	a2,s0,-24
    80204906:	4581                	li	a1,0
    80204908:	4501                	li	a0,0
    8020490a:	00000097          	auipc	ra,0x0
    8020490e:	e24080e7          	jalr	-476(ra) # 8020472e <argfd>
    return -1;
    80204912:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204914:	04054163          	bltz	a0,80204956 <sys_read+0x5c>
    80204918:	fe440593          	addi	a1,s0,-28
    8020491c:	4509                	li	a0,2
    8020491e:	ffffe097          	auipc	ra,0xffffe
    80204922:	652080e7          	jalr	1618(ra) # 80202f70 <argint>
    return -1;
    80204926:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204928:	02054763          	bltz	a0,80204956 <sys_read+0x5c>
    8020492c:	fd840593          	addi	a1,s0,-40
    80204930:	4505                	li	a0,1
    80204932:	ffffe097          	auipc	ra,0xffffe
    80204936:	6a0080e7          	jalr	1696(ra) # 80202fd2 <argaddr>
    return -1;
    8020493a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020493c:	00054d63          	bltz	a0,80204956 <sys_read+0x5c>
  return fileread(f, p, n);
    80204940:	fe442603          	lw	a2,-28(s0)
    80204944:	fd843583          	ld	a1,-40(s0)
    80204948:	fe843503          	ld	a0,-24(s0)
    8020494c:	fffff097          	auipc	ra,0xfffff
    80204950:	3ee080e7          	jalr	1006(ra) # 80203d3a <fileread>
    80204954:	87aa                	mv	a5,a0
}
    80204956:	853e                	mv	a0,a5
    80204958:	70a2                	ld	ra,40(sp)
    8020495a:	7402                	ld	s0,32(sp)
    8020495c:	6145                	addi	sp,sp,48
    8020495e:	8082                	ret

0000000080204960 <sys_write>:
{
    80204960:	7179                	addi	sp,sp,-48
    80204962:	f406                	sd	ra,40(sp)
    80204964:	f022                	sd	s0,32(sp)
    80204966:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204968:	fe840613          	addi	a2,s0,-24
    8020496c:	4581                	li	a1,0
    8020496e:	4501                	li	a0,0
    80204970:	00000097          	auipc	ra,0x0
    80204974:	dbe080e7          	jalr	-578(ra) # 8020472e <argfd>
    return -1;
    80204978:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020497a:	04054163          	bltz	a0,802049bc <sys_write+0x5c>
    8020497e:	fe440593          	addi	a1,s0,-28
    80204982:	4509                	li	a0,2
    80204984:	ffffe097          	auipc	ra,0xffffe
    80204988:	5ec080e7          	jalr	1516(ra) # 80202f70 <argint>
    return -1;
    8020498c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020498e:	02054763          	bltz	a0,802049bc <sys_write+0x5c>
    80204992:	fd840593          	addi	a1,s0,-40
    80204996:	4505                	li	a0,1
    80204998:	ffffe097          	auipc	ra,0xffffe
    8020499c:	63a080e7          	jalr	1594(ra) # 80202fd2 <argaddr>
    return -1;
    802049a0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802049a2:	00054d63          	bltz	a0,802049bc <sys_write+0x5c>
  return filewrite(f, p, n);
    802049a6:	fe442603          	lw	a2,-28(s0)
    802049aa:	fd843583          	ld	a1,-40(s0)
    802049ae:	fe843503          	ld	a0,-24(s0)
    802049b2:	fffff097          	auipc	ra,0xfffff
    802049b6:	45a080e7          	jalr	1114(ra) # 80203e0c <filewrite>
    802049ba:	87aa                	mv	a5,a0
}
    802049bc:	853e                	mv	a0,a5
    802049be:	70a2                	ld	ra,40(sp)
    802049c0:	7402                	ld	s0,32(sp)
    802049c2:	6145                	addi	sp,sp,48
    802049c4:	8082                	ret

00000000802049c6 <sys_close>:
{
    802049c6:	1101                	addi	sp,sp,-32
    802049c8:	ec06                	sd	ra,24(sp)
    802049ca:	e822                	sd	s0,16(sp)
    802049cc:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    802049ce:	fe040613          	addi	a2,s0,-32
    802049d2:	fec40593          	addi	a1,s0,-20
    802049d6:	4501                	li	a0,0
    802049d8:	00000097          	auipc	ra,0x0
    802049dc:	d56080e7          	jalr	-682(ra) # 8020472e <argfd>
    return -1;
    802049e0:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    802049e2:	02054463          	bltz	a0,80204a0a <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    802049e6:	ffffd097          	auipc	ra,0xffffd
    802049ea:	0a8080e7          	jalr	168(ra) # 80201a8e <myproc>
    802049ee:	fec42783          	lw	a5,-20(s0)
    802049f2:	07e9                	addi	a5,a5,26
    802049f4:	078e                	slli	a5,a5,0x3
    802049f6:	953e                	add	a0,a0,a5
    802049f8:	00053423          	sd	zero,8(a0)
  fileclose(f);
    802049fc:	fe043503          	ld	a0,-32(s0)
    80204a00:	fffff097          	auipc	ra,0xfffff
    80204a04:	206080e7          	jalr	518(ra) # 80203c06 <fileclose>
  return 0;
    80204a08:	4781                	li	a5,0
}
    80204a0a:	853e                	mv	a0,a5
    80204a0c:	60e2                	ld	ra,24(sp)
    80204a0e:	6442                	ld	s0,16(sp)
    80204a10:	6105                	addi	sp,sp,32
    80204a12:	8082                	ret

0000000080204a14 <sys_fstat>:
{
    80204a14:	1101                	addi	sp,sp,-32
    80204a16:	ec06                	sd	ra,24(sp)
    80204a18:	e822                	sd	s0,16(sp)
    80204a1a:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a1c:	fe840613          	addi	a2,s0,-24
    80204a20:	4581                	li	a1,0
    80204a22:	4501                	li	a0,0
    80204a24:	00000097          	auipc	ra,0x0
    80204a28:	d0a080e7          	jalr	-758(ra) # 8020472e <argfd>
    return -1;
    80204a2c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a2e:	02054563          	bltz	a0,80204a58 <sys_fstat+0x44>
    80204a32:	fe040593          	addi	a1,s0,-32
    80204a36:	4505                	li	a0,1
    80204a38:	ffffe097          	auipc	ra,0xffffe
    80204a3c:	59a080e7          	jalr	1434(ra) # 80202fd2 <argaddr>
    return -1;
    80204a40:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204a42:	00054b63          	bltz	a0,80204a58 <sys_fstat+0x44>
  return filestat(f, st);
    80204a46:	fe043583          	ld	a1,-32(s0)
    80204a4a:	fe843503          	ld	a0,-24(s0)
    80204a4e:	fffff097          	auipc	ra,0xfffff
    80204a52:	288080e7          	jalr	648(ra) # 80203cd6 <filestat>
    80204a56:	87aa                	mv	a5,a0
}
    80204a58:	853e                	mv	a0,a5
    80204a5a:	60e2                	ld	ra,24(sp)
    80204a5c:	6442                	ld	s0,16(sp)
    80204a5e:	6105                	addi	sp,sp,32
    80204a60:	8082                	ret

0000000080204a62 <sys_open>:

uint64
sys_open(void)
{
    80204a62:	7129                	addi	sp,sp,-320
    80204a64:	fe06                	sd	ra,312(sp)
    80204a66:	fa22                	sd	s0,304(sp)
    80204a68:	0280                	addi	s0,sp,320
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80204a6a:	10400613          	li	a2,260
    80204a6e:	ec840593          	addi	a1,s0,-312
    80204a72:	4501                	li	a0,0
    80204a74:	ffffe097          	auipc	ra,0xffffe
    80204a78:	580080e7          	jalr	1408(ra) # 80202ff4 <argstr>
    80204a7c:	87aa                	mv	a5,a0
    return -1;
    80204a7e:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80204a80:	0a07c463          	bltz	a5,80204b28 <sys_open+0xc6>
    80204a84:	ec440593          	addi	a1,s0,-316
    80204a88:	4505                	li	a0,1
    80204a8a:	ffffe097          	auipc	ra,0xffffe
    80204a8e:	4e6080e7          	jalr	1254(ra) # 80202f70 <argint>
    80204a92:	10054963          	bltz	a0,80204ba4 <sys_open+0x142>
    80204a96:	f24a                	sd	s2,288(sp)

  if(omode & O_CREATE){
    80204a98:	ec442603          	lw	a2,-316(s0)
    80204a9c:	20067793          	andi	a5,a2,512
    80204aa0:	cbc1                	beqz	a5,80204b30 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    80204aa2:	4589                	li	a1,2
    80204aa4:	ec840513          	addi	a0,s0,-312
    80204aa8:	00000097          	auipc	ra,0x0
    80204aac:	d30080e7          	jalr	-720(ra) # 802047d8 <create>
    80204ab0:	892a                	mv	s2,a0
    if(ep == NULL){
    80204ab2:	c97d                	beqz	a0,80204ba8 <sys_open+0x146>
    80204ab4:	ee4e                	sd	s3,280(sp)
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204ab6:	fffff097          	auipc	ra,0xfffff
    80204aba:	094080e7          	jalr	148(ra) # 80203b4a <filealloc>
    80204abe:	89aa                	mv	s3,a0
    80204ac0:	cd55                	beqz	a0,80204b7c <sys_open+0x11a>
    80204ac2:	f626                	sd	s1,296(sp)
    80204ac4:	00000097          	auipc	ra,0x0
    80204ac8:	cd2080e7          	jalr	-814(ra) # 80204796 <fdalloc>
    80204acc:	84aa                	mv	s1,a0
    80204ace:	0a054163          	bltz	a0,80204b70 <sys_open+0x10e>
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    80204ad2:	10094783          	lbu	a5,256(s2)
    80204ad6:	8bc1                	andi	a5,a5,16
    80204ad8:	e791                	bnez	a5,80204ae4 <sys_open+0x82>
    80204ada:	ec442783          	lw	a5,-316(s0)
    80204ade:	4007f793          	andi	a5,a5,1024
    80204ae2:	ebdd                	bnez	a5,80204b98 <sys_open+0x136>
    etrunc(ep);
  }

  f->type = FD_ENTRY;
    80204ae4:	4789                	li	a5,2
    80204ae6:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80204aea:	ec442783          	lw	a5,-316(s0)
    80204aee:	0047f693          	andi	a3,a5,4
    80204af2:	4701                	li	a4,0
    80204af4:	c299                	beqz	a3,80204afa <sys_open+0x98>
    80204af6:	10892703          	lw	a4,264(s2)
    80204afa:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80204afe:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80204b02:	0017c713          	xori	a4,a5,1
    80204b06:	8b05                	andi	a4,a4,1
    80204b08:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204b0c:	8b8d                	andi	a5,a5,3
    80204b0e:	00f037b3          	snez	a5,a5
    80204b12:	00f984a3          	sb	a5,9(s3)

  eunlock(ep);
    80204b16:	854a                	mv	a0,s2
    80204b18:	00002097          	auipc	ra,0x2
    80204b1c:	c3e080e7          	jalr	-962(ra) # 80206756 <eunlock>

  return fd;
    80204b20:	8526                	mv	a0,s1
    80204b22:	74b2                	ld	s1,296(sp)
    80204b24:	7912                	ld	s2,288(sp)
    80204b26:	69f2                	ld	s3,280(sp)
}
    80204b28:	70f2                	ld	ra,312(sp)
    80204b2a:	7452                	ld	s0,304(sp)
    80204b2c:	6131                	addi	sp,sp,320
    80204b2e:	8082                	ret
    if((ep = ename(path)) == NULL){
    80204b30:	ec840513          	addi	a0,s0,-312
    80204b34:	00002097          	auipc	ra,0x2
    80204b38:	42c080e7          	jalr	1068(ra) # 80206f60 <ename>
    80204b3c:	892a                	mv	s2,a0
    80204b3e:	c925                	beqz	a0,80204bae <sys_open+0x14c>
    elock(ep);
    80204b40:	00002097          	auipc	ra,0x2
    80204b44:	be0080e7          	jalr	-1056(ra) # 80206720 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80204b48:	10094783          	lbu	a5,256(s2)
    80204b4c:	8bc1                	andi	a5,a5,16
    80204b4e:	d3bd                	beqz	a5,80204ab4 <sys_open+0x52>
    80204b50:	ec442783          	lw	a5,-316(s0)
    80204b54:	d3a5                	beqz	a5,80204ab4 <sys_open+0x52>
      eunlock(ep);
    80204b56:	854a                	mv	a0,s2
    80204b58:	00002097          	auipc	ra,0x2
    80204b5c:	bfe080e7          	jalr	-1026(ra) # 80206756 <eunlock>
      eput(ep);
    80204b60:	854a                	mv	a0,s2
    80204b62:	00002097          	auipc	ra,0x2
    80204b66:	c42080e7          	jalr	-958(ra) # 802067a4 <eput>
      return -1;
    80204b6a:	557d                	li	a0,-1
    80204b6c:	7912                	ld	s2,288(sp)
    80204b6e:	bf6d                	j	80204b28 <sys_open+0xc6>
      fileclose(f);
    80204b70:	854e                	mv	a0,s3
    80204b72:	fffff097          	auipc	ra,0xfffff
    80204b76:	094080e7          	jalr	148(ra) # 80203c06 <fileclose>
    80204b7a:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    80204b7c:	854a                	mv	a0,s2
    80204b7e:	00002097          	auipc	ra,0x2
    80204b82:	bd8080e7          	jalr	-1064(ra) # 80206756 <eunlock>
    eput(ep);
    80204b86:	854a                	mv	a0,s2
    80204b88:	00002097          	auipc	ra,0x2
    80204b8c:	c1c080e7          	jalr	-996(ra) # 802067a4 <eput>
    return -1;
    80204b90:	557d                	li	a0,-1
    80204b92:	7912                	ld	s2,288(sp)
    80204b94:	69f2                	ld	s3,280(sp)
    80204b96:	bf49                	j	80204b28 <sys_open+0xc6>
    etrunc(ep);
    80204b98:	854a                	mv	a0,s2
    80204b9a:	00002097          	auipc	ra,0x2
    80204b9e:	b1c080e7          	jalr	-1252(ra) # 802066b6 <etrunc>
    80204ba2:	b789                	j	80204ae4 <sys_open+0x82>
    return -1;
    80204ba4:	557d                	li	a0,-1
    80204ba6:	b749                	j	80204b28 <sys_open+0xc6>
      return -1;
    80204ba8:	557d                	li	a0,-1
    80204baa:	7912                	ld	s2,288(sp)
    80204bac:	bfb5                	j	80204b28 <sys_open+0xc6>
      return -1;
    80204bae:	557d                	li	a0,-1
    80204bb0:	7912                	ld	s2,288(sp)
    80204bb2:	bf9d                	j	80204b28 <sys_open+0xc6>

0000000080204bb4 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80204bb4:	7169                	addi	sp,sp,-304
    80204bb6:	f606                	sd	ra,296(sp)
    80204bb8:	f222                	sd	s0,288(sp)
    80204bba:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204bbc:	10400613          	li	a2,260
    80204bc0:	ed840593          	addi	a1,s0,-296
    80204bc4:	4501                	li	a0,0
    80204bc6:	ffffe097          	auipc	ra,0xffffe
    80204bca:	42e080e7          	jalr	1070(ra) # 80202ff4 <argstr>
    return -1;
    80204bce:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80204bd0:	02054863          	bltz	a0,80204c00 <sys_mkdir+0x4c>
    80204bd4:	ee26                	sd	s1,280(sp)
    80204bd6:	4601                	li	a2,0
    80204bd8:	4585                	li	a1,1
    80204bda:	ed840513          	addi	a0,s0,-296
    80204bde:	00000097          	auipc	ra,0x0
    80204be2:	bfa080e7          	jalr	-1030(ra) # 802047d8 <create>
    80204be6:	84aa                	mv	s1,a0
    80204be8:	c10d                	beqz	a0,80204c0a <sys_mkdir+0x56>
  }
  eunlock(ep);
    80204bea:	00002097          	auipc	ra,0x2
    80204bee:	b6c080e7          	jalr	-1172(ra) # 80206756 <eunlock>
  eput(ep);
    80204bf2:	8526                	mv	a0,s1
    80204bf4:	00002097          	auipc	ra,0x2
    80204bf8:	bb0080e7          	jalr	-1104(ra) # 802067a4 <eput>
  return 0;
    80204bfc:	4781                	li	a5,0
    80204bfe:	64f2                	ld	s1,280(sp)
}
    80204c00:	853e                	mv	a0,a5
    80204c02:	70b2                	ld	ra,296(sp)
    80204c04:	7412                	ld	s0,288(sp)
    80204c06:	6155                	addi	sp,sp,304
    80204c08:	8082                	ret
    return -1;
    80204c0a:	57fd                	li	a5,-1
    80204c0c:	64f2                	ld	s1,280(sp)
    80204c0e:	bfcd                	j	80204c00 <sys_mkdir+0x4c>

0000000080204c10 <sys_chdir>:

uint64
sys_chdir(void)
{
    80204c10:	7169                	addi	sp,sp,-304
    80204c12:	f606                	sd	ra,296(sp)
    80204c14:	f222                	sd	s0,288(sp)
    80204c16:	ea4a                	sd	s2,272(sp)
    80204c18:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
    80204c1a:	ffffd097          	auipc	ra,0xffffd
    80204c1e:	e74080e7          	jalr	-396(ra) # 80201a8e <myproc>
    80204c22:	892a                	mv	s2,a0
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204c24:	10400613          	li	a2,260
    80204c28:	ed840593          	addi	a1,s0,-296
    80204c2c:	4501                	li	a0,0
    80204c2e:	ffffe097          	auipc	ra,0xffffe
    80204c32:	3c6080e7          	jalr	966(ra) # 80202ff4 <argstr>
    return -1;
    80204c36:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204c38:	04054263          	bltz	a0,80204c7c <sys_chdir+0x6c>
    80204c3c:	ee26                	sd	s1,280(sp)
    80204c3e:	ed840513          	addi	a0,s0,-296
    80204c42:	00002097          	auipc	ra,0x2
    80204c46:	31e080e7          	jalr	798(ra) # 80206f60 <ename>
    80204c4a:	84aa                	mv	s1,a0
    80204c4c:	c939                	beqz	a0,80204ca2 <sys_chdir+0x92>
  }
  elock(ep);
    80204c4e:	00002097          	auipc	ra,0x2
    80204c52:	ad2080e7          	jalr	-1326(ra) # 80206720 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80204c56:	1004c783          	lbu	a5,256(s1)
    80204c5a:	8bc1                	andi	a5,a5,16
    80204c5c:	c795                	beqz	a5,80204c88 <sys_chdir+0x78>
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
    80204c5e:	8526                	mv	a0,s1
    80204c60:	00002097          	auipc	ra,0x2
    80204c64:	af6080e7          	jalr	-1290(ra) # 80206756 <eunlock>
  eput(p->cwd);
    80204c68:	15893503          	ld	a0,344(s2)
    80204c6c:	00002097          	auipc	ra,0x2
    80204c70:	b38080e7          	jalr	-1224(ra) # 802067a4 <eput>
  p->cwd = ep;
    80204c74:	14993c23          	sd	s1,344(s2)
  return 0;
    80204c78:	4781                	li	a5,0
    80204c7a:	64f2                	ld	s1,280(sp)
}
    80204c7c:	853e                	mv	a0,a5
    80204c7e:	70b2                	ld	ra,296(sp)
    80204c80:	7412                	ld	s0,288(sp)
    80204c82:	6952                	ld	s2,272(sp)
    80204c84:	6155                	addi	sp,sp,304
    80204c86:	8082                	ret
    eunlock(ep);
    80204c88:	8526                	mv	a0,s1
    80204c8a:	00002097          	auipc	ra,0x2
    80204c8e:	acc080e7          	jalr	-1332(ra) # 80206756 <eunlock>
    eput(ep);
    80204c92:	8526                	mv	a0,s1
    80204c94:	00002097          	auipc	ra,0x2
    80204c98:	b10080e7          	jalr	-1264(ra) # 802067a4 <eput>
    return -1;
    80204c9c:	57fd                	li	a5,-1
    80204c9e:	64f2                	ld	s1,280(sp)
    80204ca0:	bff1                	j	80204c7c <sys_chdir+0x6c>
    return -1;
    80204ca2:	57fd                	li	a5,-1
    80204ca4:	64f2                	ld	s1,280(sp)
    80204ca6:	bfd9                	j	80204c7c <sys_chdir+0x6c>

0000000080204ca8 <sys_pipe>:

uint64
sys_pipe(void)
{
    80204ca8:	7139                	addi	sp,sp,-64
    80204caa:	fc06                	sd	ra,56(sp)
    80204cac:	f822                	sd	s0,48(sp)
    80204cae:	f426                	sd	s1,40(sp)
    80204cb0:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80204cb2:	ffffd097          	auipc	ra,0xffffd
    80204cb6:	ddc080e7          	jalr	-548(ra) # 80201a8e <myproc>
    80204cba:	84aa                	mv	s1,a0

  if(argaddr(0, &fdarray) < 0)
    80204cbc:	fd840593          	addi	a1,s0,-40
    80204cc0:	4501                	li	a0,0
    80204cc2:	ffffe097          	auipc	ra,0xffffe
    80204cc6:	310080e7          	jalr	784(ra) # 80202fd2 <argaddr>
    return -1;
    80204cca:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80204ccc:	0c054e63          	bltz	a0,80204da8 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    80204cd0:	fc840593          	addi	a1,s0,-56
    80204cd4:	fd040513          	addi	a0,s0,-48
    80204cd8:	fffff097          	auipc	ra,0xfffff
    80204cdc:	2de080e7          	jalr	734(ra) # 80203fb6 <pipealloc>
    return -1;
    80204ce0:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80204ce2:	0c054363          	bltz	a0,80204da8 <sys_pipe+0x100>
  fd0 = -1;
    80204ce6:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80204cea:	fd043503          	ld	a0,-48(s0)
    80204cee:	00000097          	auipc	ra,0x0
    80204cf2:	aa8080e7          	jalr	-1368(ra) # 80204796 <fdalloc>
    80204cf6:	fca42223          	sw	a0,-60(s0)
    80204cfa:	08054a63          	bltz	a0,80204d8e <sys_pipe+0xe6>
    80204cfe:	fc843503          	ld	a0,-56(s0)
    80204d02:	00000097          	auipc	ra,0x0
    80204d06:	a94080e7          	jalr	-1388(ra) # 80204796 <fdalloc>
    80204d0a:	fca42023          	sw	a0,-64(s0)
    80204d0e:	06054763          	bltz	a0,80204d7c <sys_pipe+0xd4>
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204d12:	4611                	li	a2,4
    80204d14:	fc440593          	addi	a1,s0,-60
    80204d18:	fd843503          	ld	a0,-40(s0)
    80204d1c:	ffffc097          	auipc	ra,0xffffc
    80204d20:	69c080e7          	jalr	1692(ra) # 802013b8 <copyout2>
    80204d24:	00054f63          	bltz	a0,80204d42 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80204d28:	4611                	li	a2,4
    80204d2a:	fc040593          	addi	a1,s0,-64
    80204d2e:	fd843503          	ld	a0,-40(s0)
    80204d32:	0511                	addi	a0,a0,4
    80204d34:	ffffc097          	auipc	ra,0xffffc
    80204d38:	684080e7          	jalr	1668(ra) # 802013b8 <copyout2>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80204d3c:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204d3e:	06055563          	bgez	a0,80204da8 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80204d42:	fc442783          	lw	a5,-60(s0)
    80204d46:	07e9                	addi	a5,a5,26
    80204d48:	078e                	slli	a5,a5,0x3
    80204d4a:	97a6                	add	a5,a5,s1
    80204d4c:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80204d50:	fc042783          	lw	a5,-64(s0)
    80204d54:	07e9                	addi	a5,a5,26
    80204d56:	078e                	slli	a5,a5,0x3
    80204d58:	00f48533          	add	a0,s1,a5
    80204d5c:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80204d60:	fd043503          	ld	a0,-48(s0)
    80204d64:	fffff097          	auipc	ra,0xfffff
    80204d68:	ea2080e7          	jalr	-350(ra) # 80203c06 <fileclose>
    fileclose(wf);
    80204d6c:	fc843503          	ld	a0,-56(s0)
    80204d70:	fffff097          	auipc	ra,0xfffff
    80204d74:	e96080e7          	jalr	-362(ra) # 80203c06 <fileclose>
    return -1;
    80204d78:	57fd                	li	a5,-1
    80204d7a:	a03d                	j	80204da8 <sys_pipe+0x100>
    if(fd0 >= 0)
    80204d7c:	fc442783          	lw	a5,-60(s0)
    80204d80:	0007c763          	bltz	a5,80204d8e <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80204d84:	07e9                	addi	a5,a5,26
    80204d86:	078e                	slli	a5,a5,0x3
    80204d88:	97a6                	add	a5,a5,s1
    80204d8a:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80204d8e:	fd043503          	ld	a0,-48(s0)
    80204d92:	fffff097          	auipc	ra,0xfffff
    80204d96:	e74080e7          	jalr	-396(ra) # 80203c06 <fileclose>
    fileclose(wf);
    80204d9a:	fc843503          	ld	a0,-56(s0)
    80204d9e:	fffff097          	auipc	ra,0xfffff
    80204da2:	e68080e7          	jalr	-408(ra) # 80203c06 <fileclose>
    return -1;
    80204da6:	57fd                	li	a5,-1
}
    80204da8:	853e                	mv	a0,a5
    80204daa:	70e2                	ld	ra,56(sp)
    80204dac:	7442                	ld	s0,48(sp)
    80204dae:	74a2                	ld	s1,40(sp)
    80204db0:	6121                	addi	sp,sp,64
    80204db2:	8082                	ret

0000000080204db4 <sys_dev>:

// To open console device.
uint64
sys_dev(void)
{
    80204db4:	7179                	addi	sp,sp,-48
    80204db6:	f406                	sd	ra,40(sp)
    80204db8:	f022                	sd	s0,32(sp)
    80204dba:	1800                	addi	s0,sp,48
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80204dbc:	fdc40593          	addi	a1,s0,-36
    80204dc0:	4501                	li	a0,0
    80204dc2:	ffffe097          	auipc	ra,0xffffe
    80204dc6:	1ae080e7          	jalr	430(ra) # 80202f70 <argint>
    80204dca:	0a054563          	bltz	a0,80204e74 <sys_dev+0xc0>
    80204dce:	fd840593          	addi	a1,s0,-40
    80204dd2:	4505                	li	a0,1
    80204dd4:	ffffe097          	auipc	ra,0xffffe
    80204dd8:	19c080e7          	jalr	412(ra) # 80202f70 <argint>
    80204ddc:	0a054163          	bltz	a0,80204e7e <sys_dev+0xca>
    80204de0:	fd440593          	addi	a1,s0,-44
    80204de4:	4509                	li	a0,2
    80204de6:	ffffe097          	auipc	ra,0xffffe
    80204dea:	18a080e7          	jalr	394(ra) # 80202f70 <argint>
    80204dee:	08054a63          	bltz	a0,80204e82 <sys_dev+0xce>
    return -1;
  }

  if(omode & O_CREATE){
    80204df2:	fdc42783          	lw	a5,-36(s0)
    80204df6:	2007f793          	andi	a5,a5,512
    80204dfa:	efa1                	bnez	a5,80204e52 <sys_dev+0x9e>
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    80204dfc:	fd842703          	lw	a4,-40(s0)
    80204e00:	47a5                	li	a5,9
    return -1;
    80204e02:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80204e04:	06e7e963          	bltu	a5,a4,80204e76 <sys_dev+0xc2>
    80204e08:	ec26                	sd	s1,24(sp)

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204e0a:	fffff097          	auipc	ra,0xfffff
    80204e0e:	d40080e7          	jalr	-704(ra) # 80203b4a <filealloc>
    80204e12:	84aa                	mv	s1,a0
    80204e14:	c92d                	beqz	a0,80204e86 <sys_dev+0xd2>
    80204e16:	00000097          	auipc	ra,0x0
    80204e1a:	980080e7          	jalr	-1664(ra) # 80204796 <fdalloc>
    80204e1e:	04054363          	bltz	a0,80204e64 <sys_dev+0xb0>
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
    80204e22:	478d                	li	a5,3
    80204e24:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80204e26:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80204e2a:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80204e2e:	fd842783          	lw	a5,-40(s0)
    80204e32:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80204e36:	fdc42783          	lw	a5,-36(s0)
    80204e3a:	0017c713          	xori	a4,a5,1
    80204e3e:	8b05                	andi	a4,a4,1
    80204e40:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204e44:	8b8d                	andi	a5,a5,3
    80204e46:	00f037b3          	snez	a5,a5
    80204e4a:	00f484a3          	sb	a5,9(s1)

  return fd;
    80204e4e:	64e2                	ld	s1,24(sp)
    80204e50:	a01d                	j	80204e76 <sys_dev+0xc2>
    80204e52:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80204e54:	00005517          	auipc	a0,0x5
    80204e58:	d0450513          	addi	a0,a0,-764 # 80209b58 <etext+0xb58>
    80204e5c:	ffffb097          	auipc	ra,0xffffb
    80204e60:	2e8080e7          	jalr	744(ra) # 80200144 <panic>
      fileclose(f);
    80204e64:	8526                	mv	a0,s1
    80204e66:	fffff097          	auipc	ra,0xfffff
    80204e6a:	da0080e7          	jalr	-608(ra) # 80203c06 <fileclose>
    return -1;
    80204e6e:	557d                	li	a0,-1
    80204e70:	64e2                	ld	s1,24(sp)
    80204e72:	a011                	j	80204e76 <sys_dev+0xc2>
    return -1;
    80204e74:	557d                	li	a0,-1
}
    80204e76:	70a2                	ld	ra,40(sp)
    80204e78:	7402                	ld	s0,32(sp)
    80204e7a:	6145                	addi	sp,sp,48
    80204e7c:	8082                	ret
    return -1;
    80204e7e:	557d                	li	a0,-1
    80204e80:	bfdd                	j	80204e76 <sys_dev+0xc2>
    80204e82:	557d                	li	a0,-1
    80204e84:	bfcd                	j	80204e76 <sys_dev+0xc2>
    return -1;
    80204e86:	557d                	li	a0,-1
    80204e88:	64e2                	ld	s1,24(sp)
    80204e8a:	b7f5                	j	80204e76 <sys_dev+0xc2>

0000000080204e8c <sys_readdir>:

// To support ls command
uint64
sys_readdir(void)
{
    80204e8c:	1101                	addi	sp,sp,-32
    80204e8e:	ec06                	sd	ra,24(sp)
    80204e90:	e822                	sd	s0,16(sp)
    80204e92:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204e94:	fe840613          	addi	a2,s0,-24
    80204e98:	4581                	li	a1,0
    80204e9a:	4501                	li	a0,0
    80204e9c:	00000097          	auipc	ra,0x0
    80204ea0:	892080e7          	jalr	-1902(ra) # 8020472e <argfd>
    return -1;
    80204ea4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204ea6:	02054563          	bltz	a0,80204ed0 <sys_readdir+0x44>
    80204eaa:	fe040593          	addi	a1,s0,-32
    80204eae:	4505                	li	a0,1
    80204eb0:	ffffe097          	auipc	ra,0xffffe
    80204eb4:	122080e7          	jalr	290(ra) # 80202fd2 <argaddr>
    return -1;
    80204eb8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204eba:	00054b63          	bltz	a0,80204ed0 <sys_readdir+0x44>
  return dirnext(f, p);
    80204ebe:	fe043583          	ld	a1,-32(s0)
    80204ec2:	fe843503          	ld	a0,-24(s0)
    80204ec6:	fffff097          	auipc	ra,0xfffff
    80204eca:	026080e7          	jalr	38(ra) # 80203eec <dirnext>
    80204ece:	87aa                	mv	a5,a0
}
    80204ed0:	853e                	mv	a0,a5
    80204ed2:	60e2                	ld	ra,24(sp)
    80204ed4:	6442                	ld	s0,16(sp)
    80204ed6:	6105                	addi	sp,sp,32
    80204ed8:	8082                	ret

0000000080204eda <sys_getcwd>:

// get absolute cwd string
uint64
sys_getcwd(void) {
    80204eda:	714d                	addi	sp,sp,-336
    80204edc:	e686                	sd	ra,328(sp)
    80204ede:	e2a2                	sd	s0,320(sp)
    80204ee0:	0a80                	addi	s0,sp,336
  uint64 addr;
  int size;
  
  // 1. 参数获取，失败返回 0 (即 NULL)
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204ee2:	fb840593          	addi	a1,s0,-72
    80204ee6:	4501                	li	a0,0
    80204ee8:	ffffe097          	auipc	ra,0xffffe
    80204eec:	0ea080e7          	jalr	234(ra) # 80202fd2 <argaddr>
    return 0;
    80204ef0:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204ef2:	0c054063          	bltz	a0,80204fb2 <sys_getcwd+0xd8>
    80204ef6:	fb440593          	addi	a1,s0,-76
    80204efa:	4505                	li	a0,1
    80204efc:	ffffe097          	auipc	ra,0xffffe
    80204f00:	074080e7          	jalr	116(ra) # 80202f70 <argint>
    return 0;
    80204f04:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204f06:	0a054663          	bltz	a0,80204fb2 <sys_getcwd+0xd8>
    80204f0a:	fe26                	sd	s1,312(sp)
    80204f0c:	f64e                	sd	s3,296(sp)
    80204f0e:	f252                	sd	s4,288(sp)
    80204f10:	ee56                	sd	s5,280(sp)

  struct dirent* de = myproc()->cwd;
    80204f12:	ffffd097          	auipc	ra,0xffffd
    80204f16:	b7c080e7          	jalr	-1156(ra) # 80201a8e <myproc>
    80204f1a:	15853483          	ld	s1,344(a0)
  char path[FAT32_MAX_PATH];

  // 2. 从缓冲区末尾开始构造
  char* s = path + sizeof(path) - 1;
  *s = '\0';
    80204f1e:	fa0409a3          	sb	zero,-77(s0)

  if (de->parent == NULL) {
    80204f22:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80204f26:	fb340993          	addi	s3,s0,-77
  }
  else {
    while (de->parent) {
      int len = strlen(de->filename);
      s -= len;
      if (s < path)
    80204f2a:	eb040a13          	addi	s4,s0,-336
      memmove(s, de->filename, len); // 拷贝当前目录名

      s--;
      if (s < path)
        return 0;
      *s = '/'; // 加上分隔符
    80204f2e:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80204f32:	c3a1                	beqz	a5,80204f72 <sys_getcwd+0x98>
    80204f34:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80204f36:	8526                	mv	a0,s1
    80204f38:	ffffc097          	auipc	ra,0xffffc
    80204f3c:	9ce080e7          	jalr	-1586(ra) # 80200906 <strlen>
      s -= len;
    80204f40:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80204f44:	09496f63          	bltu	s2,s4,80204fe2 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80204f48:	0005061b          	sext.w	a2,a0
    80204f4c:	85a6                	mv	a1,s1
    80204f4e:	854a                	mv	a0,s2
    80204f50:	ffffc097          	auipc	ra,0xffffc
    80204f54:	896080e7          	jalr	-1898(ra) # 802007e6 <memmove>
      s--;
    80204f58:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80204f5c:	0949ea63          	bltu	s3,s4,80204ff0 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80204f60:	ff590fa3          	sb	s5,-1(s2)

      de = de->parent;
    80204f64:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80204f68:	1204b783          	ld	a5,288(s1)
    80204f6c:	f7e9                	bnez	a5,80204f36 <sys_getcwd+0x5c>
    80204f6e:	7952                	ld	s2,304(sp)
    80204f70:	a039                	j	80204f7e <sys_getcwd+0xa4>
    *s = '/';
    80204f72:	02f00793          	li	a5,47
    80204f76:	faf40923          	sb	a5,-78(s0)
    s--;
    80204f7a:	fb240993          	addi	s3,s0,-78
    }
  }

  // 3. 核心改动：将路径平移到 path 数组的起始位置
  // 原本 s 指向 path 后半部分的某个位置，现在统一挪到 path[0]
  int actual_len = strlen(s) + 1;
    80204f7e:	854e                	mv	a0,s3
    80204f80:	ffffc097          	auipc	ra,0xffffc
    80204f84:	986080e7          	jalr	-1658(ra) # 80200906 <strlen>
    80204f88:	0015061b          	addiw	a2,a0,1
    80204f8c:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80204f90:	8626                	mv	a2,s1
    80204f92:	85ce                	mv	a1,s3
    80204f94:	eb040513          	addi	a0,s0,-336
    80204f98:	ffffc097          	auipc	ra,0xffffc
    80204f9c:	84e080e7          	jalr	-1970(ra) # 802007e6 <memmove>

  // 4. 检查用户缓冲区是否够大
  if (actual_len > size) {
    80204fa0:	fb442703          	lw	a4,-76(s0)
    return 0;
    80204fa4:	4781                	li	a5,0
  if (actual_len > size) {
    80204fa6:	00975b63          	bge	a4,s1,80204fbc <sys_getcwd+0xe2>
    80204faa:	74f2                	ld	s1,312(sp)
    80204fac:	79b2                	ld	s3,296(sp)
    80204fae:	7a12                	ld	s4,288(sp)
    80204fb0:	6af2                	ld	s5,280(sp)
  // 5. 统一从 path 地址开始拷贝，不再纠结指针偏移
  if (copyout2(addr, path, actual_len) < 0)
    return 0;

  return addr;
}
    80204fb2:	853e                	mv	a0,a5
    80204fb4:	60b6                	ld	ra,328(sp)
    80204fb6:	6416                	ld	s0,320(sp)
    80204fb8:	6171                	addi	sp,sp,336
    80204fba:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80204fbc:	8626                	mv	a2,s1
    80204fbe:	eb040593          	addi	a1,s0,-336
    80204fc2:	fb843503          	ld	a0,-72(s0)
    80204fc6:	ffffc097          	auipc	ra,0xffffc
    80204fca:	3f2080e7          	jalr	1010(ra) # 802013b8 <copyout2>
    return 0;
    80204fce:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80204fd0:	02054763          	bltz	a0,80204ffe <sys_getcwd+0x124>
  return addr;
    80204fd4:	fb843783          	ld	a5,-72(s0)
    80204fd8:	74f2                	ld	s1,312(sp)
    80204fda:	79b2                	ld	s3,296(sp)
    80204fdc:	7a12                	ld	s4,288(sp)
    80204fde:	6af2                	ld	s5,280(sp)
    80204fe0:	bfc9                	j	80204fb2 <sys_getcwd+0xd8>
        return 0;
    80204fe2:	4781                	li	a5,0
    80204fe4:	74f2                	ld	s1,312(sp)
    80204fe6:	7952                	ld	s2,304(sp)
    80204fe8:	79b2                	ld	s3,296(sp)
    80204fea:	7a12                	ld	s4,288(sp)
    80204fec:	6af2                	ld	s5,280(sp)
    80204fee:	b7d1                	j	80204fb2 <sys_getcwd+0xd8>
        return 0;
    80204ff0:	4781                	li	a5,0
    80204ff2:	74f2                	ld	s1,312(sp)
    80204ff4:	7952                	ld	s2,304(sp)
    80204ff6:	79b2                	ld	s3,296(sp)
    80204ff8:	7a12                	ld	s4,288(sp)
    80204ffa:	6af2                	ld	s5,280(sp)
    80204ffc:	bf5d                	j	80204fb2 <sys_getcwd+0xd8>
    80204ffe:	74f2                	ld	s1,312(sp)
    80205000:	79b2                	ld	s3,296(sp)
    80205002:	7a12                	ld	s4,288(sp)
    80205004:	6af2                	ld	s5,280(sp)
    80205006:	b775                	j	80204fb2 <sys_getcwd+0xd8>

0000000080205008 <sys_remove>:
  return ret == -1;
}

uint64
sys_remove(void)
{
    80205008:	d6010113          	addi	sp,sp,-672
    8020500c:	28113c23          	sd	ra,664(sp)
    80205010:	28813823          	sd	s0,656(sp)
    80205014:	1500                	addi	s0,sp,672
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205016:	10400613          	li	a2,260
    8020501a:	ed840593          	addi	a1,s0,-296
    8020501e:	4501                	li	a0,0
    80205020:	ffffe097          	auipc	ra,0xffffe
    80205024:	fd4080e7          	jalr	-44(ra) # 80202ff4 <argstr>
    80205028:	10a05863          	blez	a0,80205138 <sys_remove+0x130>
    return -1;

  char *s = path + len - 1;
    8020502c:	157d                	addi	a0,a0,-1
    8020502e:	ed840713          	addi	a4,s0,-296
    80205032:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205036:	02f00693          	li	a3,47
    8020503a:	863a                	mv	a2,a4
    8020503c:	0ae7e063          	bltu	a5,a4,802050dc <sys_remove+0xd4>
    80205040:	0007c703          	lbu	a4,0(a5)
    80205044:	08d71f63          	bne	a4,a3,802050e2 <sys_remove+0xda>
    s--;
    80205048:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    8020504a:	fec7fbe3          	bgeu	a5,a2,80205040 <sys_remove+0x38>
    8020504e:	28913423          	sd	s1,648(sp)
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    80205052:	ed840513          	addi	a0,s0,-296
    80205056:	00002097          	auipc	ra,0x2
    8020505a:	f0a080e7          	jalr	-246(ra) # 80206f60 <ename>
    8020505e:	84aa                	mv	s1,a0
    80205060:	c175                	beqz	a0,80205144 <sys_remove+0x13c>
    return -1;
  }
  elock(ep);
    80205062:	00001097          	auipc	ra,0x1
    80205066:	6be080e7          	jalr	1726(ra) # 80206720 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020506a:	1004c783          	lbu	a5,256(s1)
    8020506e:	8bc1                	andi	a5,a5,16
    80205070:	c38d                	beqz	a5,80205092 <sys_remove+0x8a>
  ep.valid = 0;
    80205072:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80205076:	d6c40693          	addi	a3,s0,-660
    8020507a:	04000613          	li	a2,64
    8020507e:	d7040593          	addi	a1,s0,-656
    80205082:	8526                	mv	a0,s1
    80205084:	00002097          	auipc	ra,0x2
    80205088:	8a4080e7          	jalr	-1884(ra) # 80206928 <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020508c:	57fd                	li	a5,-1
    8020508e:	08f51763          	bne	a0,a5,8020511c <sys_remove+0x114>
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
    80205092:	1204b503          	ld	a0,288(s1)
    80205096:	00001097          	auipc	ra,0x1
    8020509a:	68a080e7          	jalr	1674(ra) # 80206720 <elock>
  eremove(ep);
    8020509e:	8526                	mv	a0,s1
    802050a0:	00001097          	auipc	ra,0x1
    802050a4:	54c080e7          	jalr	1356(ra) # 802065ec <eremove>
  eunlock(ep->parent);
    802050a8:	1204b503          	ld	a0,288(s1)
    802050ac:	00001097          	auipc	ra,0x1
    802050b0:	6aa080e7          	jalr	1706(ra) # 80206756 <eunlock>
  eunlock(ep);
    802050b4:	8526                	mv	a0,s1
    802050b6:	00001097          	auipc	ra,0x1
    802050ba:	6a0080e7          	jalr	1696(ra) # 80206756 <eunlock>
  eput(ep);
    802050be:	8526                	mv	a0,s1
    802050c0:	00001097          	auipc	ra,0x1
    802050c4:	6e4080e7          	jalr	1764(ra) # 802067a4 <eput>

  return 0;
    802050c8:	4501                	li	a0,0
    802050ca:	28813483          	ld	s1,648(sp)
}
    802050ce:	29813083          	ld	ra,664(sp)
    802050d2:	29013403          	ld	s0,656(sp)
    802050d6:	2a010113          	addi	sp,sp,672
    802050da:	8082                	ret
    802050dc:	28913423          	sd	s1,648(sp)
    802050e0:	bf8d                	j	80205052 <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    802050e2:	ed840713          	addi	a4,s0,-296
    802050e6:	02e7e863          	bltu	a5,a4,80205116 <sys_remove+0x10e>
    802050ea:	0007c683          	lbu	a3,0(a5)
    802050ee:	02e00713          	li	a4,46
    802050f2:	00e68563          	beq	a3,a4,802050fc <sys_remove+0xf4>
    802050f6:	28913423          	sd	s1,648(sp)
    802050fa:	bfa1                	j	80205052 <sys_remove+0x4a>
    802050fc:	ed840713          	addi	a4,s0,-296
    80205100:	02e78e63          	beq	a5,a4,8020513c <sys_remove+0x134>
    80205104:	fff7c703          	lbu	a4,-1(a5)
    80205108:	02f00793          	li	a5,47
    8020510c:	02f70a63          	beq	a4,a5,80205140 <sys_remove+0x138>
    80205110:	28913423          	sd	s1,648(sp)
    80205114:	bf3d                	j	80205052 <sys_remove+0x4a>
    80205116:	28913423          	sd	s1,648(sp)
    8020511a:	bf25                	j	80205052 <sys_remove+0x4a>
      eunlock(ep);
    8020511c:	8526                	mv	a0,s1
    8020511e:	00001097          	auipc	ra,0x1
    80205122:	638080e7          	jalr	1592(ra) # 80206756 <eunlock>
      eput(ep);
    80205126:	8526                	mv	a0,s1
    80205128:	00001097          	auipc	ra,0x1
    8020512c:	67c080e7          	jalr	1660(ra) # 802067a4 <eput>
      return -1;
    80205130:	557d                	li	a0,-1
    80205132:	28813483          	ld	s1,648(sp)
    80205136:	bf61                	j	802050ce <sys_remove+0xc6>
    return -1;
    80205138:	557d                	li	a0,-1
    8020513a:	bf51                	j	802050ce <sys_remove+0xc6>
    return -1;
    8020513c:	557d                	li	a0,-1
    8020513e:	bf41                	j	802050ce <sys_remove+0xc6>
    80205140:	557d                	li	a0,-1
    80205142:	b771                	j	802050ce <sys_remove+0xc6>
    return -1;
    80205144:	557d                	li	a0,-1
    80205146:	28813483          	ld	s1,648(sp)
    8020514a:	b751                	j	802050ce <sys_remove+0xc6>

000000008020514c <sys_rename>:

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
    8020514c:	c4010113          	addi	sp,sp,-960
    80205150:	3a113c23          	sd	ra,952(sp)
    80205154:	3a813823          	sd	s0,944(sp)
    80205158:	0780                	addi	s0,sp,960
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    8020515a:	10400613          	li	a2,260
    8020515e:	ec840593          	addi	a1,s0,-312
    80205162:	4501                	li	a0,0
    80205164:	ffffe097          	auipc	ra,0xffffe
    80205168:	e90080e7          	jalr	-368(ra) # 80202ff4 <argstr>
      return -1;
    8020516c:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    8020516e:	10054163          	bltz	a0,80205270 <sys_rename+0x124>
    80205172:	10400613          	li	a2,260
    80205176:	dc040593          	addi	a1,s0,-576
    8020517a:	4505                	li	a0,1
    8020517c:	ffffe097          	auipc	ra,0xffffe
    80205180:	e78080e7          	jalr	-392(ra) # 80202ff4 <argstr>
      return -1;
    80205184:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205186:	0e054563          	bltz	a0,80205270 <sys_rename+0x124>
    8020518a:	3a913423          	sd	s1,936(sp)
    8020518e:	3b213023          	sd	s2,928(sp)
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205192:	ec840513          	addi	a0,s0,-312
    80205196:	00002097          	auipc	ra,0x2
    8020519a:	dca080e7          	jalr	-566(ra) # 80206f60 <ename>
    8020519e:	84aa                	mv	s1,a0
    802051a0:	1e050f63          	beqz	a0,8020539e <sys_rename+0x252>
    802051a4:	ec840593          	addi	a1,s0,-312
    802051a8:	dc040513          	addi	a0,s0,-576
    802051ac:	00002097          	auipc	ra,0x2
    802051b0:	dd2080e7          	jalr	-558(ra) # 80206f7e <enameparent>
    802051b4:	892a                	mv	s2,a0
    802051b6:	c949                	beqz	a0,80205248 <sys_rename+0xfc>
    802051b8:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    802051bc:	ec840513          	addi	a0,s0,-312
    802051c0:	00001097          	auipc	ra,0x1
    802051c4:	e68080e7          	jalr	-408(ra) # 80206028 <formatname>
    802051c8:	89aa                	mv	s3,a0
    802051ca:	1c050463          	beqz	a0,80205392 <sys_rename+0x246>
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
    802051ce:	1d248563          	beq	s1,s2,80205398 <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    802051d2:	87ca                	mv	a5,s2
    802051d4:	1207b783          	ld	a5,288(a5)
    802051d8:	c791                	beqz	a5,802051e4 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    802051da:	fef49de3          	bne	s1,a5,802051d4 <sys_rename+0x88>
    802051de:	39813983          	ld	s3,920(sp)
    802051e2:	a09d                	j	80205248 <sys_rename+0xfc>
    802051e4:	39413823          	sd	s4,912(sp)
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    802051e8:	8526                	mv	a0,s1
    802051ea:	00001097          	auipc	ra,0x1
    802051ee:	536080e7          	jalr	1334(ra) # 80206720 <elock>
  srclock = 1;
  elock(pdst);
    802051f2:	854a                	mv	a0,s2
    802051f4:	00001097          	auipc	ra,0x1
    802051f8:	52c080e7          	jalr	1324(ra) # 80206720 <elock>
  dst = dirlookup(pdst, name, &off);
    802051fc:	dbc40613          	addi	a2,s0,-580
    80205200:	85ce                	mv	a1,s3
    80205202:	854a                	mv	a0,s2
    80205204:	00002097          	auipc	ra,0x2
    80205208:	8fe080e7          	jalr	-1794(ra) # 80206b02 <dirlookup>
    8020520c:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    8020520e:	cd4d                	beqz	a0,802052c8 <sys_rename+0x17c>
    eunlock(pdst);
    80205210:	854a                	mv	a0,s2
    80205212:	00001097          	auipc	ra,0x1
    80205216:	544080e7          	jalr	1348(ra) # 80206756 <eunlock>
    if (src == dst) {
    8020521a:	01448963          	beq	s1,s4,8020522c <sys_rename+0xe0>
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    8020521e:	1004c783          	lbu	a5,256(s1)
    80205222:	100a4703          	lbu	a4,256(s4)
    80205226:	8ff9                	and	a5,a5,a4
    80205228:	8bc1                	andi	a5,a5,16
    8020522a:	ebb9                	bnez	a5,80205280 <sys_rename+0x134>

  return 0;

fail:
  if (srclock)
    eunlock(src);
    8020522c:	8526                	mv	a0,s1
    8020522e:	00001097          	auipc	ra,0x1
    80205232:	528080e7          	jalr	1320(ra) # 80206756 <eunlock>
  if (dst)
    eput(dst);
    80205236:	8552                	mv	a0,s4
    80205238:	00001097          	auipc	ra,0x1
    8020523c:	56c080e7          	jalr	1388(ra) # 802067a4 <eput>
    80205240:	39813983          	ld	s3,920(sp)
    80205244:	39013a03          	ld	s4,912(sp)
  if (pdst)
    80205248:	00090763          	beqz	s2,80205256 <sys_rename+0x10a>
    eput(pdst);
    8020524c:	854a                	mv	a0,s2
    8020524e:	00001097          	auipc	ra,0x1
    80205252:	556080e7          	jalr	1366(ra) # 802067a4 <eput>
  if (src)
    eput(src);
  return -1;
    80205256:	57fd                	li	a5,-1
  if (src)
    80205258:	14048563          	beqz	s1,802053a2 <sys_rename+0x256>
    eput(src);
    8020525c:	8526                	mv	a0,s1
    8020525e:	00001097          	auipc	ra,0x1
    80205262:	546080e7          	jalr	1350(ra) # 802067a4 <eput>
  return -1;
    80205266:	57fd                	li	a5,-1
    80205268:	3a813483          	ld	s1,936(sp)
    8020526c:	3a013903          	ld	s2,928(sp)
}
    80205270:	853e                	mv	a0,a5
    80205272:	3b813083          	ld	ra,952(sp)
    80205276:	3b013403          	ld	s0,944(sp)
    8020527a:	3c010113          	addi	sp,sp,960
    8020527e:	8082                	ret
      elock(dst);
    80205280:	8552                	mv	a0,s4
    80205282:	00001097          	auipc	ra,0x1
    80205286:	49e080e7          	jalr	1182(ra) # 80206720 <elock>
  ep.valid = 0;
    8020528a:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    8020528e:	c4c40693          	addi	a3,s0,-948
    80205292:	04000613          	li	a2,64
    80205296:	c5040593          	addi	a1,s0,-944
    8020529a:	8552                	mv	a0,s4
    8020529c:	00001097          	auipc	ra,0x1
    802052a0:	68c080e7          	jalr	1676(ra) # 80206928 <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    802052a4:	57fd                	li	a5,-1
    802052a6:	0ef51063          	bne	a0,a5,80205386 <sys_rename+0x23a>
      elock(pdst);
    802052aa:	854a                	mv	a0,s2
    802052ac:	00001097          	auipc	ra,0x1
    802052b0:	474080e7          	jalr	1140(ra) # 80206720 <elock>
    eremove(dst);
    802052b4:	8552                	mv	a0,s4
    802052b6:	00001097          	auipc	ra,0x1
    802052ba:	336080e7          	jalr	822(ra) # 802065ec <eremove>
    eunlock(dst);
    802052be:	8552                	mv	a0,s4
    802052c0:	00001097          	auipc	ra,0x1
    802052c4:	496080e7          	jalr	1174(ra) # 80206756 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    802052c8:	0ff00613          	li	a2,255
    802052cc:	85ce                	mv	a1,s3
    802052ce:	8526                	mv	a0,s1
    802052d0:	ffffb097          	auipc	ra,0xffffb
    802052d4:	516080e7          	jalr	1302(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    802052d8:	dbc42603          	lw	a2,-580(s0)
    802052dc:	85a6                	mv	a1,s1
    802052de:	854a                	mv	a0,s2
    802052e0:	00001097          	auipc	ra,0x1
    802052e4:	e08080e7          	jalr	-504(ra) # 802060e8 <emake>
  if (src->parent != pdst) {
    802052e8:	1204b783          	ld	a5,288(s1)
    802052ec:	01278d63          	beq	a5,s2,80205306 <sys_rename+0x1ba>
    eunlock(pdst);
    802052f0:	854a                	mv	a0,s2
    802052f2:	00001097          	auipc	ra,0x1
    802052f6:	464080e7          	jalr	1124(ra) # 80206756 <eunlock>
    elock(src->parent);
    802052fa:	1204b503          	ld	a0,288(s1)
    802052fe:	00001097          	auipc	ra,0x1
    80205302:	422080e7          	jalr	1058(ra) # 80206720 <elock>
  eremove(src);
    80205306:	8526                	mv	a0,s1
    80205308:	00001097          	auipc	ra,0x1
    8020530c:	2e4080e7          	jalr	740(ra) # 802065ec <eremove>
  eunlock(src->parent);
    80205310:	1204b503          	ld	a0,288(s1)
    80205314:	00001097          	auipc	ra,0x1
    80205318:	442080e7          	jalr	1090(ra) # 80206756 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    8020531c:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205320:	854a                	mv	a0,s2
    80205322:	00001097          	auipc	ra,0x1
    80205326:	1a0080e7          	jalr	416(ra) # 802064c2 <edup>
    8020532a:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    8020532e:	dbc42783          	lw	a5,-580(s0)
    80205332:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205336:	4785                	li	a5,1
    80205338:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    8020533c:	8526                	mv	a0,s1
    8020533e:	00001097          	auipc	ra,0x1
    80205342:	418080e7          	jalr	1048(ra) # 80206756 <eunlock>
  eput(psrc);
    80205346:	854e                	mv	a0,s3
    80205348:	00001097          	auipc	ra,0x1
    8020534c:	45c080e7          	jalr	1116(ra) # 802067a4 <eput>
  if (dst) {
    80205350:	000a0763          	beqz	s4,8020535e <sys_rename+0x212>
    eput(dst);
    80205354:	8552                	mv	a0,s4
    80205356:	00001097          	auipc	ra,0x1
    8020535a:	44e080e7          	jalr	1102(ra) # 802067a4 <eput>
  eput(pdst);
    8020535e:	854a                	mv	a0,s2
    80205360:	00001097          	auipc	ra,0x1
    80205364:	444080e7          	jalr	1092(ra) # 802067a4 <eput>
  eput(src);
    80205368:	8526                	mv	a0,s1
    8020536a:	00001097          	auipc	ra,0x1
    8020536e:	43a080e7          	jalr	1082(ra) # 802067a4 <eput>
  return 0;
    80205372:	4781                	li	a5,0
    80205374:	3a813483          	ld	s1,936(sp)
    80205378:	3a013903          	ld	s2,928(sp)
    8020537c:	39813983          	ld	s3,920(sp)
    80205380:	39013a03          	ld	s4,912(sp)
    80205384:	b5f5                	j	80205270 <sys_rename+0x124>
        eunlock(dst);
    80205386:	8552                	mv	a0,s4
    80205388:	00001097          	auipc	ra,0x1
    8020538c:	3ce080e7          	jalr	974(ra) # 80206756 <eunlock>
        goto fail;
    80205390:	bd71                	j	8020522c <sys_rename+0xe0>
    80205392:	39813983          	ld	s3,920(sp)
    80205396:	bd4d                	j	80205248 <sys_rename+0xfc>
    80205398:	39813983          	ld	s3,920(sp)
    8020539c:	b575                	j	80205248 <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    8020539e:	892a                	mv	s2,a0
  if (dst)
    802053a0:	b565                	j	80205248 <sys_rename+0xfc>
    802053a2:	3a813483          	ld	s1,936(sp)
    802053a6:	3a013903          	ld	s2,928(sp)
    802053aa:	b5d9                	j	80205270 <sys_rename+0x124>

00000000802053ac <sys_shutdown>:

uint64 sys_shutdown() {
    802053ac:	1141                	addi	sp,sp,-16
    802053ae:	e422                	sd	s0,8(sp)
    802053b0:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    802053b2:	4501                	li	a0,0
    802053b4:	4581                	li	a1,0
    802053b6:	4601                	li	a2,0
    802053b8:	4681                	li	a3,0
    802053ba:	48a1                	li	a7,8
    802053bc:	00000073          	ecall
    sbi_shutdown();
    return 0;
    802053c0:	4501                	li	a0,0
    802053c2:	6422                	ld	s0,8(sp)
    802053c4:	0141                	addi	sp,sp,16
    802053c6:	8082                	ret
	...

00000000802053d0 <kernelvec>:
    802053d0:	7111                	addi	sp,sp,-256
    802053d2:	e006                	sd	ra,0(sp)
    802053d4:	e40a                	sd	sp,8(sp)
    802053d6:	e80e                	sd	gp,16(sp)
    802053d8:	ec12                	sd	tp,24(sp)
    802053da:	f016                	sd	t0,32(sp)
    802053dc:	f41a                	sd	t1,40(sp)
    802053de:	f81e                	sd	t2,48(sp)
    802053e0:	fc22                	sd	s0,56(sp)
    802053e2:	e0a6                	sd	s1,64(sp)
    802053e4:	e4aa                	sd	a0,72(sp)
    802053e6:	e8ae                	sd	a1,80(sp)
    802053e8:	ecb2                	sd	a2,88(sp)
    802053ea:	f0b6                	sd	a3,96(sp)
    802053ec:	f4ba                	sd	a4,104(sp)
    802053ee:	f8be                	sd	a5,112(sp)
    802053f0:	fcc2                	sd	a6,120(sp)
    802053f2:	e146                	sd	a7,128(sp)
    802053f4:	e54a                	sd	s2,136(sp)
    802053f6:	e94e                	sd	s3,144(sp)
    802053f8:	ed52                	sd	s4,152(sp)
    802053fa:	f156                	sd	s5,160(sp)
    802053fc:	f55a                	sd	s6,168(sp)
    802053fe:	f95e                	sd	s7,176(sp)
    80205400:	fd62                	sd	s8,184(sp)
    80205402:	e1e6                	sd	s9,192(sp)
    80205404:	e5ea                	sd	s10,200(sp)
    80205406:	e9ee                	sd	s11,208(sp)
    80205408:	edf2                	sd	t3,216(sp)
    8020540a:	f1f6                	sd	t4,224(sp)
    8020540c:	f5fa                	sd	t5,232(sp)
    8020540e:	f9fe                	sd	t6,240(sp)
    80205410:	ee2fd0ef          	jal	80202af2 <kerneltrap>
    80205414:	6082                	ld	ra,0(sp)
    80205416:	6122                	ld	sp,8(sp)
    80205418:	61c2                	ld	gp,16(sp)
    8020541a:	7282                	ld	t0,32(sp)
    8020541c:	7322                	ld	t1,40(sp)
    8020541e:	73c2                	ld	t2,48(sp)
    80205420:	7462                	ld	s0,56(sp)
    80205422:	6486                	ld	s1,64(sp)
    80205424:	6526                	ld	a0,72(sp)
    80205426:	65c6                	ld	a1,80(sp)
    80205428:	6666                	ld	a2,88(sp)
    8020542a:	7686                	ld	a3,96(sp)
    8020542c:	7726                	ld	a4,104(sp)
    8020542e:	77c6                	ld	a5,112(sp)
    80205430:	7866                	ld	a6,120(sp)
    80205432:	688a                	ld	a7,128(sp)
    80205434:	692a                	ld	s2,136(sp)
    80205436:	69ca                	ld	s3,144(sp)
    80205438:	6a6a                	ld	s4,152(sp)
    8020543a:	7a8a                	ld	s5,160(sp)
    8020543c:	7b2a                	ld	s6,168(sp)
    8020543e:	7bca                	ld	s7,176(sp)
    80205440:	7c6a                	ld	s8,184(sp)
    80205442:	6c8e                	ld	s9,192(sp)
    80205444:	6d2e                	ld	s10,200(sp)
    80205446:	6dce                	ld	s11,208(sp)
    80205448:	6e6e                	ld	t3,216(sp)
    8020544a:	7e8e                	ld	t4,224(sp)
    8020544c:	7f2e                	ld	t5,232(sp)
    8020544e:	7fce                	ld	t6,240(sp)
    80205450:	6111                	addi	sp,sp,256
    80205452:	10200073          	sret
	...

000000008020545e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020545e:	1141                	addi	sp,sp,-16
    80205460:	e406                	sd	ra,8(sp)
    80205462:	e022                	sd	s0,0(sp)
    80205464:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80205466:	00004597          	auipc	a1,0x4
    8020546a:	70258593          	addi	a1,a1,1794 # 80209b68 <etext+0xb68>
    8020546e:	0001c517          	auipc	a0,0x1c
    80205472:	f9a50513          	addi	a0,a0,-102 # 80221408 <tickslock>
    80205476:	ffffb097          	auipc	ra,0xffffb
    8020547a:	234080e7          	jalr	564(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020547e:	60a2                	ld	ra,8(sp)
    80205480:	6402                	ld	s0,0(sp)
    80205482:	0141                	addi	sp,sp,16
    80205484:	8082                	ret

0000000080205486 <set_next_timeout>:

void
set_next_timeout() {
    80205486:	1141                	addi	sp,sp,-16
    80205488:	e422                	sd	s0,8(sp)
    8020548a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020548c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80205490:	001dc7b7          	lui	a5,0x1dc
    80205494:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80205498:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020549a:	4581                	li	a1,0
    8020549c:	4601                	li	a2,0
    8020549e:	4681                	li	a3,0
    802054a0:	4881                	li	a7,0
    802054a2:	00000073          	ecall
}
    802054a6:	6422                	ld	s0,8(sp)
    802054a8:	0141                	addi	sp,sp,16
    802054aa:	8082                	ret

00000000802054ac <timer_tick>:

void timer_tick() {
    802054ac:	1101                	addi	sp,sp,-32
    802054ae:	ec06                	sd	ra,24(sp)
    802054b0:	e822                	sd	s0,16(sp)
    802054b2:	e426                	sd	s1,8(sp)
    802054b4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    802054b6:	0001c497          	auipc	s1,0x1c
    802054ba:	f5248493          	addi	s1,s1,-174 # 80221408 <tickslock>
    802054be:	8526                	mv	a0,s1
    802054c0:	ffffb097          	auipc	ra,0xffffb
    802054c4:	22e080e7          	jalr	558(ra) # 802006ee <acquire>
    ticks++;
    802054c8:	4c9c                	lw	a5,24(s1)
    802054ca:	2785                	addiw	a5,a5,1
    802054cc:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802054ce:	0001c517          	auipc	a0,0x1c
    802054d2:	f5250513          	addi	a0,a0,-174 # 80221420 <ticks>
    802054d6:	ffffd097          	auipc	ra,0xffffd
    802054da:	fd4080e7          	jalr	-44(ra) # 802024aa <wakeup>
    release(&tickslock);
    802054de:	8526                	mv	a0,s1
    802054e0:	ffffb097          	auipc	ra,0xffffb
    802054e4:	262080e7          	jalr	610(ra) # 80200742 <release>
    set_next_timeout();
    802054e8:	00000097          	auipc	ra,0x0
    802054ec:	f9e080e7          	jalr	-98(ra) # 80205486 <set_next_timeout>
}
    802054f0:	60e2                	ld	ra,24(sp)
    802054f2:	6442                	ld	s0,16(sp)
    802054f4:	64a2                	ld	s1,8(sp)
    802054f6:	6105                	addi	sp,sp,32
    802054f8:	8082                	ret

00000000802054fa <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    802054fa:	1141                	addi	sp,sp,-16
    802054fc:	e406                	sd	ra,8(sp)
    802054fe:	e022                	sd	s0,0(sp)
    80205500:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80205502:	00002097          	auipc	ra,0x2
    80205506:	fb4080e7          	jalr	-76(ra) # 802074b6 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020550a:	60a2                	ld	ra,8(sp)
    8020550c:	6402                	ld	s0,0(sp)
    8020550e:	0141                	addi	sp,sp,16
    80205510:	8082                	ret

0000000080205512 <disk_read>:

void disk_read(struct buf *b)
{
    80205512:	1141                	addi	sp,sp,-16
    80205514:	e406                	sd	ra,8(sp)
    80205516:	e022                	sd	s0,0(sp)
    80205518:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020551a:	4581                	li	a1,0
    8020551c:	00002097          	auipc	ra,0x2
    80205520:	128080e7          	jalr	296(ra) # 80207644 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205524:	60a2                	ld	ra,8(sp)
    80205526:	6402                	ld	s0,0(sp)
    80205528:	0141                	addi	sp,sp,16
    8020552a:	8082                	ret

000000008020552c <disk_write>:

void disk_write(struct buf *b)
{
    8020552c:	1141                	addi	sp,sp,-16
    8020552e:	e406                	sd	ra,8(sp)
    80205530:	e022                	sd	s0,0(sp)
    80205532:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80205534:	4585                	li	a1,1
    80205536:	00002097          	auipc	ra,0x2
    8020553a:	10e080e7          	jalr	270(ra) # 80207644 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020553e:	60a2                	ld	ra,8(sp)
    80205540:	6402                	ld	s0,0(sp)
    80205542:	0141                	addi	sp,sp,16
    80205544:	8082                	ret

0000000080205546 <disk_intr>:

void disk_intr(void)
{
    80205546:	1141                	addi	sp,sp,-16
    80205548:	e406                	sd	ra,8(sp)
    8020554a:	e022                	sd	s0,0(sp)
    8020554c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020554e:	00002097          	auipc	ra,0x2
    80205552:	380080e7          	jalr	896(ra) # 802078ce <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80205556:	60a2                	ld	ra,8(sp)
    80205558:	6402                	ld	s0,0(sp)
    8020555a:	0141                	addi	sp,sp,16
    8020555c:	8082                	ret

000000008020555e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020555e:	1101                	addi	sp,sp,-32
    80205560:	ec06                	sd	ra,24(sp)
    80205562:	e822                	sd	s0,16(sp)
    80205564:	e426                	sd	s1,8(sp)
    80205566:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80205568:	100007b7          	lui	a5,0x10000
    8020556c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    8020556e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80205570:	00a7ea63          	bltu	a5,a0,80205584 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205574:	0001c797          	auipc	a5,0x1c
    80205578:	ebc7a783          	lw	a5,-324(a5) # 80221430 <fat+0x8>
    8020557c:	2785                	addiw	a5,a5,1
        return 0;
    8020557e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205580:	00a7f863          	bgeu	a5,a0,80205590 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80205584:	8526                	mv	a0,s1
    80205586:	60e2                	ld	ra,24(sp)
    80205588:	6442                	ld	s0,16(sp)
    8020558a:	64a2                	ld	s1,8(sp)
    8020558c:	6105                	addi	sp,sp,32
    8020558e:	8082                	ret
    80205590:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205592:	0025149b          	slliw	s1,a0,0x2
    80205596:	0001c917          	auipc	s2,0x1c
    8020559a:	e9290913          	addi	s2,s2,-366 # 80221428 <fat>
    8020559e:	01095783          	lhu	a5,16(s2)
    802055a2:	02f4d7bb          	divuw	a5,s1,a5
    802055a6:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    802055aa:	9dbd                	addw	a1,a1,a5
    802055ac:	4501                	li	a0,0
    802055ae:	ffffe097          	auipc	ra,0xffffe
    802055b2:	1da080e7          	jalr	474(ra) # 80203788 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802055b6:	01095783          	lhu	a5,16(s2)
    802055ba:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    802055be:	1482                	slli	s1,s1,0x20
    802055c0:	9081                	srli	s1,s1,0x20
    802055c2:	009507b3          	add	a5,a0,s1
    802055c6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802055c8:	ffffe097          	auipc	ra,0xffffe
    802055cc:	2ec080e7          	jalr	748(ra) # 802038b4 <brelse>
    return next_clus;
    802055d0:	6902                	ld	s2,0(sp)
    802055d2:	bf4d                	j	80205584 <read_fat+0x26>

00000000802055d4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    802055d4:	711d                	addi	sp,sp,-96
    802055d6:	ec86                	sd	ra,88(sp)
    802055d8:	e8a2                	sd	s0,80(sp)
    802055da:	e4a6                	sd	s1,72(sp)
    802055dc:	e0ca                	sd	s2,64(sp)
    802055de:	fc4e                	sd	s3,56(sp)
    802055e0:	f852                	sd	s4,48(sp)
    802055e2:	f456                	sd	s5,40(sp)
    802055e4:	f05a                	sd	s6,32(sp)
    802055e6:	ec5e                	sd	s7,24(sp)
    802055e8:	e862                	sd	s8,16(sp)
    802055ea:	e466                	sd	s9,8(sp)
    802055ec:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    802055ee:	0001c797          	auipc	a5,0x1c
    802055f2:	e3a78793          	addi	a5,a5,-454 # 80221428 <fat>
    802055f6:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    802055fa:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802055fe:	539c                	lw	a5,32(a5)
    80205600:	10078263          	beqz	a5,80205704 <alloc_clus+0x130>
    80205604:	0029591b          	srliw	s2,s2,0x2
    80205608:	0009099b          	sext.w	s3,s2
    8020560c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020560e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80205612:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205614:	0001cc97          	auipc	s9,0x1c
    80205618:	e14c8c93          	addi	s9,s9,-492 # 80221428 <fat>
    8020561c:	a0c9                	j	802056de <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020561e:	10000737          	lui	a4,0x10000
    80205622:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80205624:	c398                	sw	a4,0(a5)
                bwrite(b);
    80205626:	8552                	mv	a0,s4
    80205628:	ffffe097          	auipc	ra,0xffffe
    8020562c:	250080e7          	jalr	592(ra) # 80203878 <bwrite>
                brelse(b);
    80205630:	8552                	mv	a0,s4
    80205632:	ffffe097          	auipc	ra,0xffffe
    80205636:	282080e7          	jalr	642(ra) # 802038b4 <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020563a:	0369093b          	mulw	s2,s2,s6
    8020563e:	0099093b          	addw	s2,s2,s1
    80205642:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80205646:	0001c717          	auipc	a4,0x1c
    8020564a:	de270713          	addi	a4,a4,-542 # 80221428 <fat>
    8020564e:	01274783          	lbu	a5,18(a4)
    80205652:	ffe9099b          	addiw	s3,s2,-2
    80205656:	02f989bb          	mulw	s3,s3,a5
    8020565a:	4318                	lw	a4,0(a4)
    8020565c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205660:	c7b1                	beqz	a5,802056ac <alloc_clus+0xd8>
    80205662:	4901                	li	s2,0
    80205664:	0001ca17          	auipc	s4,0x1c
    80205668:	dc4a0a13          	addi	s4,s4,-572 # 80221428 <fat>
        b = bread(0, sec++);
    8020566c:	013905bb          	addw	a1,s2,s3
    80205670:	4501                	li	a0,0
    80205672:	ffffe097          	auipc	ra,0xffffe
    80205676:	116080e7          	jalr	278(ra) # 80203788 <bread>
    8020567a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020567c:	20000613          	li	a2,512
    80205680:	4581                	li	a1,0
    80205682:	05850513          	addi	a0,a0,88
    80205686:	ffffb097          	auipc	ra,0xffffb
    8020568a:	104080e7          	jalr	260(ra) # 8020078a <memset>
        bwrite(b);
    8020568e:	8526                	mv	a0,s1
    80205690:	ffffe097          	auipc	ra,0xffffe
    80205694:	1e8080e7          	jalr	488(ra) # 80203878 <bwrite>
        brelse(b);
    80205698:	8526                	mv	a0,s1
    8020569a:	ffffe097          	auipc	ra,0xffffe
    8020569e:	21a080e7          	jalr	538(ra) # 802038b4 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802056a2:	2905                	addiw	s2,s2,1
    802056a4:	012a4783          	lbu	a5,18(s4)
    802056a8:	fcf942e3          	blt	s2,a5,8020566c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    802056ac:	8556                	mv	a0,s5
    802056ae:	60e6                	ld	ra,88(sp)
    802056b0:	6446                	ld	s0,80(sp)
    802056b2:	64a6                	ld	s1,72(sp)
    802056b4:	6906                	ld	s2,64(sp)
    802056b6:	79e2                	ld	s3,56(sp)
    802056b8:	7a42                	ld	s4,48(sp)
    802056ba:	7aa2                	ld	s5,40(sp)
    802056bc:	7b02                	ld	s6,32(sp)
    802056be:	6be2                	ld	s7,24(sp)
    802056c0:	6c42                	ld	s8,16(sp)
    802056c2:	6ca2                	ld	s9,8(sp)
    802056c4:	6125                	addi	sp,sp,96
    802056c6:	8082                	ret
        brelse(b);
    802056c8:	8552                	mv	a0,s4
    802056ca:	ffffe097          	auipc	ra,0xffffe
    802056ce:	1ea080e7          	jalr	490(ra) # 802038b4 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802056d2:	2b05                	addiw	s6,s6,1
    802056d4:	2b85                	addiw	s7,s7,1
    802056d6:	020ca783          	lw	a5,32(s9)
    802056da:	02fb7563          	bgeu	s6,a5,80205704 <alloc_clus+0x130>
        b = bread(dev, sec);
    802056de:	85de                	mv	a1,s7
    802056e0:	8556                	mv	a0,s5
    802056e2:	ffffe097          	auipc	ra,0xffffe
    802056e6:	0a6080e7          	jalr	166(ra) # 80203788 <bread>
    802056ea:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802056ec:	fc098ee3          	beqz	s3,802056c8 <alloc_clus+0xf4>
    802056f0:	05850793          	addi	a5,a0,88
    802056f4:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    802056f6:	4398                	lw	a4,0(a5)
    802056f8:	d31d                	beqz	a4,8020561e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802056fa:	2485                	addiw	s1,s1,1
    802056fc:	0791                	addi	a5,a5,4
    802056fe:	fe999ce3          	bne	s3,s1,802056f6 <alloc_clus+0x122>
    80205702:	b7d9                	j	802056c8 <alloc_clus+0xf4>
    panic("no clusters");
    80205704:	00004517          	auipc	a0,0x4
    80205708:	46c50513          	addi	a0,a0,1132 # 80209b70 <etext+0xb70>
    8020570c:	ffffb097          	auipc	ra,0xffffb
    80205710:	a38080e7          	jalr	-1480(ra) # 80200144 <panic>

0000000080205714 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80205714:	0001c797          	auipc	a5,0x1c
    80205718:	d1c7a783          	lw	a5,-740(a5) # 80221430 <fat+0x8>
    8020571c:	2785                	addiw	a5,a5,1
    8020571e:	06a7e963          	bltu	a5,a0,80205790 <write_fat+0x7c>
{
    80205722:	7179                	addi	sp,sp,-48
    80205724:	f406                	sd	ra,40(sp)
    80205726:	f022                	sd	s0,32(sp)
    80205728:	ec26                	sd	s1,24(sp)
    8020572a:	e84a                	sd	s2,16(sp)
    8020572c:	e44e                	sd	s3,8(sp)
    8020572e:	e052                	sd	s4,0(sp)
    80205730:	1800                	addi	s0,sp,48
    80205732:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205734:	0025149b          	slliw	s1,a0,0x2
    80205738:	0001ca17          	auipc	s4,0x1c
    8020573c:	cf0a0a13          	addi	s4,s4,-784 # 80221428 <fat>
    80205740:	010a5783          	lhu	a5,16(s4)
    80205744:	02f4d7bb          	divuw	a5,s1,a5
    80205748:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020574c:	9dbd                	addw	a1,a1,a5
    8020574e:	4501                	li	a0,0
    80205750:	ffffe097          	auipc	ra,0xffffe
    80205754:	038080e7          	jalr	56(ra) # 80203788 <bread>
    80205758:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020575a:	010a5783          	lhu	a5,16(s4)
    8020575e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80205762:	1482                	slli	s1,s1,0x20
    80205764:	9081                	srli	s1,s1,0x20
    80205766:	94aa                	add	s1,s1,a0
    80205768:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020576c:	ffffe097          	auipc	ra,0xffffe
    80205770:	10c080e7          	jalr	268(ra) # 80203878 <bwrite>
    brelse(b);
    80205774:	854a                	mv	a0,s2
    80205776:	ffffe097          	auipc	ra,0xffffe
    8020577a:	13e080e7          	jalr	318(ra) # 802038b4 <brelse>
    return 0;
    8020577e:	4501                	li	a0,0
}
    80205780:	70a2                	ld	ra,40(sp)
    80205782:	7402                	ld	s0,32(sp)
    80205784:	64e2                	ld	s1,24(sp)
    80205786:	6942                	ld	s2,16(sp)
    80205788:	69a2                	ld	s3,8(sp)
    8020578a:	6a02                	ld	s4,0(sp)
    8020578c:	6145                	addi	sp,sp,48
    8020578e:	8082                	ret
        return -1;
    80205790:	557d                	li	a0,-1
}
    80205792:	8082                	ret

0000000080205794 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80205794:	715d                	addi	sp,sp,-80
    80205796:	e486                	sd	ra,72(sp)
    80205798:	e0a2                	sd	s0,64(sp)
    8020579a:	fc26                	sd	s1,56(sp)
    8020579c:	f84a                	sd	s2,48(sp)
    8020579e:	f44e                	sd	s3,40(sp)
    802057a0:	f052                	sd	s4,32(sp)
    802057a2:	e45e                	sd	s7,8(sp)
    802057a4:	0880                	addi	s0,sp,80
    802057a6:	84aa                	mv	s1,a0
    802057a8:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    802057aa:	0001cb97          	auipc	s7,0x1c
    802057ae:	c8abab83          	lw	s7,-886(s7) # 80221434 <fat+0xc>
    802057b2:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802057b6:	11052703          	lw	a4,272(a0)
    802057ba:	07377b63          	bgeu	a4,s3,80205830 <reloc_clus+0x9c>
    802057be:	ec56                	sd	s5,24(sp)
    802057c0:	e85a                	sd	s6,16(sp)
    802057c2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802057c4:	10000ab7          	lui	s5,0x10000
    802057c8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802057ca:	a81d                	j	80205800 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802057cc:	1144c503          	lbu	a0,276(s1)
    802057d0:	00000097          	auipc	ra,0x0
    802057d4:	e04080e7          	jalr	-508(ra) # 802055d4 <alloc_clus>
    802057d8:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802057dc:	85ca                	mv	a1,s2
    802057de:	10c4a503          	lw	a0,268(s1)
    802057e2:	00000097          	auipc	ra,0x0
    802057e6:	f32080e7          	jalr	-206(ra) # 80205714 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    802057ea:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    802057ee:	1104a783          	lw	a5,272(s1)
    802057f2:	2785                	addiw	a5,a5,1
    802057f4:	0007871b          	sext.w	a4,a5
    802057f8:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    802057fc:	03377863          	bgeu	a4,s3,8020582c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80205800:	10c4a503          	lw	a0,268(s1)
    80205804:	00000097          	auipc	ra,0x0
    80205808:	d5a080e7          	jalr	-678(ra) # 8020555e <read_fat>
    8020580c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80205810:	fd2adde3          	bge	s5,s2,802057ea <reloc_clus+0x56>
            if (alloc) {
    80205814:	fa0b1ce3          	bnez	s6,802057cc <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80205818:	1044a783          	lw	a5,260(s1)
    8020581c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80205820:	1004a823          	sw	zero,272(s1)
                return -1;
    80205824:	557d                	li	a0,-1
    80205826:	6ae2                	ld	s5,24(sp)
    80205828:	6b42                	ld	s6,16(sp)
    8020582a:	a891                	j	8020587e <reloc_clus+0xea>
    8020582c:	6ae2                	ld	s5,24(sp)
    8020582e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80205830:	04e9f163          	bgeu	s3,a4,80205872 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80205834:	1044a783          	lw	a5,260(s1)
    80205838:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    8020583c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80205840:	037a6963          	bltu	s4,s7,80205872 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80205844:	10000937          	lui	s2,0x10000
    80205848:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    8020584a:	10c4a503          	lw	a0,268(s1)
    8020584e:	00000097          	auipc	ra,0x0
    80205852:	d10080e7          	jalr	-752(ra) # 8020555e <read_fat>
    80205856:	2501                	sext.w	a0,a0
    80205858:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    8020585c:	02a96a63          	bltu	s2,a0,80205890 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80205860:	1104a783          	lw	a5,272(s1)
    80205864:	2785                	addiw	a5,a5,1
    80205866:	0007871b          	sext.w	a4,a5
    8020586a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020586e:	fd376ee3          	bltu	a4,s3,8020584a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80205872:	0001c797          	auipc	a5,0x1c
    80205876:	bc27a783          	lw	a5,-1086(a5) # 80221434 <fat+0xc>
    8020587a:	02fa753b          	remuw	a0,s4,a5
}
    8020587e:	60a6                	ld	ra,72(sp)
    80205880:	6406                	ld	s0,64(sp)
    80205882:	74e2                	ld	s1,56(sp)
    80205884:	7942                	ld	s2,48(sp)
    80205886:	79a2                	ld	s3,40(sp)
    80205888:	7a02                	ld	s4,32(sp)
    8020588a:	6ba2                	ld	s7,8(sp)
    8020588c:	6161                	addi	sp,sp,80
    8020588e:	8082                	ret
    80205890:	ec56                	sd	s5,24(sp)
    80205892:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80205894:	00004517          	auipc	a0,0x4
    80205898:	2ec50513          	addi	a0,a0,748 # 80209b80 <etext+0xb80>
    8020589c:	ffffb097          	auipc	ra,0xffffb
    802058a0:	8a8080e7          	jalr	-1880(ra) # 80200144 <panic>

00000000802058a4 <rw_clus>:
{
    802058a4:	7119                	addi	sp,sp,-128
    802058a6:	fc86                	sd	ra,120(sp)
    802058a8:	f8a2                	sd	s0,112(sp)
    802058aa:	e0da                	sd	s6,64(sp)
    802058ac:	f862                	sd	s8,48(sp)
    802058ae:	0100                	addi	s0,sp,128
    802058b0:	f8c43423          	sd	a2,-120(s0)
    802058b4:	8b36                	mv	s6,a3
    802058b6:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    802058b8:	00f706bb          	addw	a3,a4,a5
    802058bc:	0001c797          	auipc	a5,0x1c
    802058c0:	b787a783          	lw	a5,-1160(a5) # 80221434 <fat+0xc>
    802058c4:	04d7ea63          	bltu	a5,a3,80205918 <rw_clus+0x74>
    802058c8:	ecce                	sd	s3,88(sp)
    802058ca:	e8d2                	sd	s4,80(sp)
    802058cc:	e4d6                	sd	s5,72(sp)
    802058ce:	f466                	sd	s9,40(sp)
    802058d0:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802058d2:	0001c797          	auipc	a5,0x1c
    802058d6:	b5678793          	addi	a5,a5,-1194 # 80221428 <fat>
    802058da:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802058de:	ffe5099b          	addiw	s3,a0,-2
    802058e2:	0127c603          	lbu	a2,18(a5)
    802058e6:	02c989bb          	mulw	s3,s3,a2
    802058ea:	439c                	lw	a5,0(a5)
    802058ec:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802058f0:	02d757bb          	divuw	a5,a4,a3
    802058f4:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    802058f8:	02d7773b          	remuw	a4,a4,a3
    802058fc:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205900:	100c0763          	beqz	s8,80205a0e <rw_clus+0x16a>
    80205904:	f4a6                	sd	s1,104(sp)
    80205906:	f0ca                	sd	s2,96(sp)
    80205908:	fc5e                	sd	s7,56(sp)
    8020590a:	f06a                	sd	s10,32(sp)
    8020590c:	ec6e                	sd	s11,24(sp)
    8020590e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80205910:	20000d93          	li	s11,512
        if (bad == -1) {
    80205914:	5d7d                	li	s10,-1
    80205916:	a89d                	j	8020598c <rw_clus+0xe8>
    80205918:	f4a6                	sd	s1,104(sp)
    8020591a:	f0ca                	sd	s2,96(sp)
    8020591c:	ecce                	sd	s3,88(sp)
    8020591e:	e8d2                	sd	s4,80(sp)
    80205920:	e4d6                	sd	s5,72(sp)
    80205922:	fc5e                	sd	s7,56(sp)
    80205924:	f466                	sd	s9,40(sp)
    80205926:	f06a                	sd	s10,32(sp)
    80205928:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020592a:	00004517          	auipc	a0,0x4
    8020592e:	26650513          	addi	a0,a0,614 # 80209b90 <etext+0xb90>
    80205932:	ffffb097          	auipc	ra,0xffffb
    80205936:	812080e7          	jalr	-2030(ra) # 80200144 <panic>
                bwrite(bp);
    8020593a:	854a                	mv	a0,s2
    8020593c:	ffffe097          	auipc	ra,0xffffe
    80205940:	f3c080e7          	jalr	-196(ra) # 80203878 <bwrite>
        brelse(bp);
    80205944:	854a                	mv	a0,s2
    80205946:	ffffe097          	auipc	ra,0xffffe
    8020594a:	f6e080e7          	jalr	-146(ra) # 802038b4 <brelse>
        if (bad == -1) {
    8020594e:	a02d                	j	80205978 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80205950:	05890613          	addi	a2,s2,88
    80205954:	1682                	slli	a3,a3,0x20
    80205956:	9281                	srli	a3,a3,0x20
    80205958:	963a                	add	a2,a2,a4
    8020595a:	85da                	mv	a1,s6
    8020595c:	f8843503          	ld	a0,-120(s0)
    80205960:	ffffd097          	auipc	ra,0xffffd
    80205964:	c24080e7          	jalr	-988(ra) # 80202584 <either_copyout>
    80205968:	8baa                	mv	s7,a0
        brelse(bp);
    8020596a:	854a                	mv	a0,s2
    8020596c:	ffffe097          	auipc	ra,0xffffe
    80205970:	f48080e7          	jalr	-184(ra) # 802038b4 <brelse>
        if (bad == -1) {
    80205974:	09ab8f63          	beq	s7,s10,80205a12 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205978:	01448a3b          	addw	s4,s1,s4
    8020597c:	01548abb          	addw	s5,s1,s5
    80205980:	1482                	slli	s1,s1,0x20
    80205982:	9081                	srli	s1,s1,0x20
    80205984:	9b26                	add	s6,s6,s1
    80205986:	2985                	addiw	s3,s3,1
    80205988:	078a7d63          	bgeu	s4,s8,80205a02 <rw_clus+0x15e>
        bp = bread(0, sec);
    8020598c:	85ce                	mv	a1,s3
    8020598e:	4501                	li	a0,0
    80205990:	ffffe097          	auipc	ra,0xffffe
    80205994:	df8080e7          	jalr	-520(ra) # 80203788 <bread>
    80205998:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020599a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    8020599e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    802059a2:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    802059a6:	86be                	mv	a3,a5
    802059a8:	2781                	sext.w	a5,a5
    802059aa:	0006059b          	sext.w	a1,a2
    802059ae:	00f5f363          	bgeu	a1,a5,802059b4 <rw_clus+0x110>
    802059b2:	86b2                	mv	a3,a2
    802059b4:	0006849b          	sext.w	s1,a3
        if (write) {
    802059b8:	f80c8ce3          	beqz	s9,80205950 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    802059bc:	05890513          	addi	a0,s2,88
    802059c0:	1682                	slli	a3,a3,0x20
    802059c2:	9281                	srli	a3,a3,0x20
    802059c4:	865a                	mv	a2,s6
    802059c6:	f8843583          	ld	a1,-120(s0)
    802059ca:	953a                	add	a0,a0,a4
    802059cc:	ffffd097          	auipc	ra,0xffffd
    802059d0:	bee080e7          	jalr	-1042(ra) # 802025ba <either_copyin>
    802059d4:	f7a513e3          	bne	a0,s10,8020593a <rw_clus+0x96>
        brelse(bp);
    802059d8:	854a                	mv	a0,s2
    802059da:	ffffe097          	auipc	ra,0xffffe
    802059de:	eda080e7          	jalr	-294(ra) # 802038b4 <brelse>
    802059e2:	74a6                	ld	s1,104(sp)
    802059e4:	7906                	ld	s2,96(sp)
    802059e6:	7be2                	ld	s7,56(sp)
    802059e8:	7d02                	ld	s10,32(sp)
    802059ea:	6de2                	ld	s11,24(sp)
}
    802059ec:	8552                	mv	a0,s4
    802059ee:	69e6                	ld	s3,88(sp)
    802059f0:	6a46                	ld	s4,80(sp)
    802059f2:	6aa6                	ld	s5,72(sp)
    802059f4:	7ca2                	ld	s9,40(sp)
    802059f6:	70e6                	ld	ra,120(sp)
    802059f8:	7446                	ld	s0,112(sp)
    802059fa:	6b06                	ld	s6,64(sp)
    802059fc:	7c42                	ld	s8,48(sp)
    802059fe:	6109                	addi	sp,sp,128
    80205a00:	8082                	ret
    80205a02:	74a6                	ld	s1,104(sp)
    80205a04:	7906                	ld	s2,96(sp)
    80205a06:	7be2                	ld	s7,56(sp)
    80205a08:	7d02                	ld	s10,32(sp)
    80205a0a:	6de2                	ld	s11,24(sp)
    80205a0c:	b7c5                	j	802059ec <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205a0e:	8a62                	mv	s4,s8
    80205a10:	bff1                	j	802059ec <rw_clus+0x148>
    80205a12:	74a6                	ld	s1,104(sp)
    80205a14:	7906                	ld	s2,96(sp)
    80205a16:	7be2                	ld	s7,56(sp)
    80205a18:	7d02                	ld	s10,32(sp)
    80205a1a:	6de2                	ld	s11,24(sp)
    80205a1c:	bfc1                	j	802059ec <rw_clus+0x148>

0000000080205a1e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    80205a1e:	7139                	addi	sp,sp,-64
    80205a20:	fc06                	sd	ra,56(sp)
    80205a22:	f822                	sd	s0,48(sp)
    80205a24:	f426                	sd	s1,40(sp)
    80205a26:	e852                	sd	s4,16(sp)
    80205a28:	e456                	sd	s5,8(sp)
    80205a2a:	0080                	addi	s0,sp,64
    80205a2c:	8a2a                	mv	s4,a0
    80205a2e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80205a30:	0001c517          	auipc	a0,0x1c
    80205a34:	b8850513          	addi	a0,a0,-1144 # 802215b8 <ecache>
    80205a38:	ffffb097          	auipc	ra,0xffffb
    80205a3c:	cb6080e7          	jalr	-842(ra) # 802006ee <acquire>
    if (name) {
    80205a40:	080a8163          	beqz	s5,80205ac2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205a44:	0001c497          	auipc	s1,0x1c
    80205a48:	b344b483          	ld	s1,-1228(s1) # 80221578 <root+0x128>
    80205a4c:	0001c797          	auipc	a5,0x1c
    80205a50:	a0478793          	addi	a5,a5,-1532 # 80221450 <root>
    80205a54:	06f48763          	beq	s1,a5,80205ac2 <eget+0xa4>
    80205a58:	f04a                	sd	s2,32(sp)
    80205a5a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    80205a5c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205a5e:	89be                	mv	s3,a5
    80205a60:	a029                	j	80205a6a <eget+0x4c>
    80205a62:	1284b483          	ld	s1,296(s1)
    80205a66:	05348c63          	beq	s1,s3,80205abe <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    80205a6a:	11649783          	lh	a5,278(s1)
    80205a6e:	ff279ae3          	bne	a5,s2,80205a62 <eget+0x44>
    80205a72:	1204b783          	ld	a5,288(s1)
    80205a76:	ff4796e3          	bne	a5,s4,80205a62 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80205a7a:	0ff00613          	li	a2,255
    80205a7e:	85d6                	mv	a1,s5
    80205a80:	8526                	mv	a0,s1
    80205a82:	ffffb097          	auipc	ra,0xffffb
    80205a86:	de0080e7          	jalr	-544(ra) # 80200862 <strncmp>
    80205a8a:	fd61                	bnez	a0,80205a62 <eget+0x44>
                if (ep->ref++ == 0) {
    80205a8c:	1184a783          	lw	a5,280(s1)
    80205a90:	0017871b          	addiw	a4,a5,1
    80205a94:	10e4ac23          	sw	a4,280(s1)
    80205a98:	eb81                	bnez	a5,80205aa8 <eget+0x8a>
                    ep->parent->ref++;
    80205a9a:	1204b703          	ld	a4,288(s1)
    80205a9e:	11872783          	lw	a5,280(a4)
    80205aa2:	2785                	addiw	a5,a5,1
    80205aa4:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80205aa8:	0001c517          	auipc	a0,0x1c
    80205aac:	b1050513          	addi	a0,a0,-1264 # 802215b8 <ecache>
    80205ab0:	ffffb097          	auipc	ra,0xffffb
    80205ab4:	c92080e7          	jalr	-878(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80205ab8:	7902                	ld	s2,32(sp)
    80205aba:	69e2                	ld	s3,24(sp)
    80205abc:	a0a5                	j	80205b24 <eget+0x106>
    80205abe:	7902                	ld	s2,32(sp)
    80205ac0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205ac2:	0001c497          	auipc	s1,0x1c
    80205ac6:	abe4b483          	ld	s1,-1346(s1) # 80221580 <root+0x130>
    80205aca:	0001c797          	auipc	a5,0x1c
    80205ace:	98678793          	addi	a5,a5,-1658 # 80221450 <root>
    80205ad2:	00f48a63          	beq	s1,a5,80205ae6 <eget+0xc8>
    80205ad6:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80205ad8:	1184a783          	lw	a5,280(s1)
    80205adc:	cf99                	beqz	a5,80205afa <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80205ade:	1304b483          	ld	s1,304(s1)
    80205ae2:	fee49be3          	bne	s1,a4,80205ad8 <eget+0xba>
    80205ae6:	f04a                	sd	s2,32(sp)
    80205ae8:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80205aea:	00004517          	auipc	a0,0x4
    80205aee:	0be50513          	addi	a0,a0,190 # 80209ba8 <etext+0xba8>
    80205af2:	ffffa097          	auipc	ra,0xffffa
    80205af6:	652080e7          	jalr	1618(ra) # 80200144 <panic>
            ep->ref = 1;
    80205afa:	4785                	li	a5,1
    80205afc:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80205b00:	114a4783          	lbu	a5,276(s4)
    80205b04:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80205b08:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80205b0c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80205b10:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80205b14:	0001c517          	auipc	a0,0x1c
    80205b18:	aa450513          	addi	a0,a0,-1372 # 802215b8 <ecache>
    80205b1c:	ffffb097          	auipc	ra,0xffffb
    80205b20:	c26080e7          	jalr	-986(ra) # 80200742 <release>
    return 0;
}
    80205b24:	8526                	mv	a0,s1
    80205b26:	70e2                	ld	ra,56(sp)
    80205b28:	7442                	ld	s0,48(sp)
    80205b2a:	74a2                	ld	s1,40(sp)
    80205b2c:	6a42                	ld	s4,16(sp)
    80205b2e:	6aa2                	ld	s5,8(sp)
    80205b30:	6121                	addi	sp,sp,64
    80205b32:	8082                	ret

0000000080205b34 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80205b34:	7139                	addi	sp,sp,-64
    80205b36:	fc06                	sd	ra,56(sp)
    80205b38:	f822                	sd	s0,48(sp)
    80205b3a:	f426                	sd	s1,40(sp)
    80205b3c:	f04a                	sd	s2,32(sp)
    80205b3e:	0080                	addi	s0,sp,64
    80205b40:	84aa                	mv	s1,a0
    80205b42:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80205b44:	00b5c703          	lbu	a4,11(a1)
    80205b48:	47bd                	li	a5,15
    80205b4a:	08f70463          	beq	a4,a5,80205bd2 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80205b4e:	4635                	li	a2,13
    80205b50:	4581                	li	a1,0
    80205b52:	ffffb097          	auipc	ra,0xffffb
    80205b56:	c38080e7          	jalr	-968(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205b5a:	00094703          	lbu	a4,0(s2)
    80205b5e:	02000793          	li	a5,32
    80205b62:	0af70d63          	beq	a4,a5,80205c1c <read_entry_name+0xe8>
    80205b66:	4785                	li	a5,1
    80205b68:	02000613          	li	a2,32
    80205b6c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80205b6e:	00f486b3          	add	a3,s1,a5
    80205b72:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205b76:	0007869b          	sext.w	a3,a5
    80205b7a:	00f90733          	add	a4,s2,a5
    80205b7e:	00074703          	lbu	a4,0(a4)
    80205b82:	00c70563          	beq	a4,a2,80205b8c <read_entry_name+0x58>
    80205b86:	0785                	addi	a5,a5,1
    80205b88:	feb793e3          	bne	a5,a1,80205b6e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    80205b8c:	00894703          	lbu	a4,8(s2)
    80205b90:	02000793          	li	a5,32
    80205b94:	00f70963          	beq	a4,a5,80205ba6 <read_entry_name+0x72>
            buffer[i++] = '.';
    80205b98:	00d487b3          	add	a5,s1,a3
    80205b9c:	02e00713          	li	a4,46
    80205ba0:	00e78023          	sb	a4,0(a5)
    80205ba4:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205ba6:	00890793          	addi	a5,s2,8
    80205baa:	94b6                	add	s1,s1,a3
    80205bac:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80205bae:	02000693          	li	a3,32
    80205bb2:	0007c703          	lbu	a4,0(a5)
    80205bb6:	00d70863          	beq	a4,a3,80205bc6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    80205bba:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80205bbe:	0785                	addi	a5,a5,1
    80205bc0:	0485                	addi	s1,s1,1
    80205bc2:	ff2798e3          	bne	a5,s2,80205bb2 <read_entry_name+0x7e>
        }
    }
}
    80205bc6:	70e2                	ld	ra,56(sp)
    80205bc8:	7442                	ld	s0,48(sp)
    80205bca:	74a2                	ld	s1,40(sp)
    80205bcc:	7902                	ld	s2,32(sp)
    80205bce:	6121                	addi	sp,sp,64
    80205bd0:	8082                	ret
    80205bd2:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80205bd4:	4629                	li	a2,10
    80205bd6:	0585                	addi	a1,a1,1
    80205bd8:	fc040993          	addi	s3,s0,-64
    80205bdc:	854e                	mv	a0,s3
    80205bde:	ffffb097          	auipc	ra,0xffffb
    80205be2:	c08080e7          	jalr	-1016(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80205be6:	4615                	li	a2,5
    80205be8:	85ce                	mv	a1,s3
    80205bea:	8526                	mv	a0,s1
    80205bec:	ffffb097          	auipc	ra,0xffffb
    80205bf0:	d76080e7          	jalr	-650(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80205bf4:	4619                	li	a2,6
    80205bf6:	00e90593          	addi	a1,s2,14
    80205bfa:	00548513          	addi	a0,s1,5
    80205bfe:	ffffb097          	auipc	ra,0xffffb
    80205c02:	d64080e7          	jalr	-668(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80205c06:	4609                	li	a2,2
    80205c08:	01c90593          	addi	a1,s2,28
    80205c0c:	00b48513          	addi	a0,s1,11
    80205c10:	ffffb097          	auipc	ra,0xffffb
    80205c14:	d52080e7          	jalr	-686(ra) # 80200962 <snstr>
    80205c18:	69e2                	ld	s3,24(sp)
    80205c1a:	b775                	j	80205bc6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205c1c:	4681                	li	a3,0
    80205c1e:	b7bd                	j	80205b8c <read_entry_name+0x58>

0000000080205c20 <fat32_init>:
{
    80205c20:	7139                	addi	sp,sp,-64
    80205c22:	fc06                	sd	ra,56(sp)
    80205c24:	f822                	sd	s0,48(sp)
    80205c26:	f426                	sd	s1,40(sp)
    80205c28:	f04a                	sd	s2,32(sp)
    80205c2a:	ec4e                	sd	s3,24(sp)
    80205c2c:	e852                	sd	s4,16(sp)
    80205c2e:	e456                	sd	s5,8(sp)
    80205c30:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80205c32:	4581                	li	a1,0
    80205c34:	4501                	li	a0,0
    80205c36:	ffffe097          	auipc	ra,0xffffe
    80205c3a:	b52080e7          	jalr	-1198(ra) # 80203788 <bread>
    80205c3e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80205c40:	4615                	li	a2,5
    80205c42:	00004597          	auipc	a1,0x4
    80205c46:	f8658593          	addi	a1,a1,-122 # 80209bc8 <etext+0xbc8>
    80205c4a:	0aa50513          	addi	a0,a0,170
    80205c4e:	ffffb097          	auipc	ra,0xffffb
    80205c52:	c14080e7          	jalr	-1004(ra) # 80200862 <strncmp>
    80205c56:	16051863          	bnez	a0,80205dc6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80205c5a:	0001b497          	auipc	s1,0x1b
    80205c5e:	7ce48493          	addi	s1,s1,1998 # 80221428 <fat>
    80205c62:	4609                	li	a2,2
    80205c64:	06390593          	addi	a1,s2,99
    80205c68:	0001b517          	auipc	a0,0x1b
    80205c6c:	7d050513          	addi	a0,a0,2000 # 80221438 <fat+0x10>
    80205c70:	ffffb097          	auipc	ra,0xffffb
    80205c74:	b76080e7          	jalr	-1162(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80205c78:	06594683          	lbu	a3,101(s2)
    80205c7c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80205c80:	06695603          	lhu	a2,102(s2)
    80205c84:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80205c88:	06894703          	lbu	a4,104(s2)
    80205c8c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80205c90:	07492783          	lw	a5,116(s2)
    80205c94:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80205c96:	07892783          	lw	a5,120(s2)
    80205c9a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80205c9c:	07c92583          	lw	a1,124(s2)
    80205ca0:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80205ca2:	08492503          	lw	a0,132(s2)
    80205ca6:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80205ca8:	02b7073b          	mulw	a4,a4,a1
    80205cac:	9f31                	addw	a4,a4,a2
    80205cae:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80205cb0:	9f99                	subw	a5,a5,a4
    80205cb2:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80205cb4:	02d7d7bb          	divuw	a5,a5,a3
    80205cb8:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80205cba:	0104d783          	lhu	a5,16(s1)
    80205cbe:	02d787bb          	mulw	a5,a5,a3
    80205cc2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80205cc4:	854a                	mv	a0,s2
    80205cc6:	ffffe097          	auipc	ra,0xffffe
    80205cca:	bee080e7          	jalr	-1042(ra) # 802038b4 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80205cce:	0104d703          	lhu	a4,16(s1)
    80205cd2:	20000793          	li	a5,512
    80205cd6:	10f71063          	bne	a4,a5,80205dd6 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80205cda:	00004597          	auipc	a1,0x4
    80205cde:	f2658593          	addi	a1,a1,-218 # 80209c00 <etext+0xc00>
    80205ce2:	0001c517          	auipc	a0,0x1c
    80205ce6:	8d650513          	addi	a0,a0,-1834 # 802215b8 <ecache>
    80205cea:	ffffb097          	auipc	ra,0xffffb
    80205cee:	9c0080e7          	jalr	-1600(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80205cf2:	0001b497          	auipc	s1,0x1b
    80205cf6:	73648493          	addi	s1,s1,1846 # 80221428 <fat>
    80205cfa:	0001b917          	auipc	s2,0x1b
    80205cfe:	75690913          	addi	s2,s2,1878 # 80221450 <root>
    80205d02:	16800613          	li	a2,360
    80205d06:	4581                	li	a1,0
    80205d08:	854a                	mv	a0,s2
    80205d0a:	ffffb097          	auipc	ra,0xffffb
    80205d0e:	a80080e7          	jalr	-1408(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80205d12:	00004597          	auipc	a1,0x4
    80205d16:	ef658593          	addi	a1,a1,-266 # 80209c08 <etext+0xc08>
    80205d1a:	0001c517          	auipc	a0,0x1c
    80205d1e:	86e50513          	addi	a0,a0,-1938 # 80221588 <root+0x138>
    80205d22:	ffffe097          	auipc	ra,0xffffe
    80205d26:	ca6080e7          	jalr	-858(ra) # 802039c8 <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80205d2a:	47d1                	li	a5,20
    80205d2c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80205d30:	50dc                	lw	a5,36(s1)
    80205d32:	12f4aa23          	sw	a5,308(s1)
    80205d36:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80205d3a:	4785                	li	a5,1
    80205d3c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80205d40:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80205d44:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d48:	0001c497          	auipc	s1,0x1c
    80205d4c:	88848493          	addi	s1,s1,-1912 # 802215d0 <ecache+0x18>
        de->next = root.next;
    80205d50:	0001b917          	auipc	s2,0x1b
    80205d54:	6d890913          	addi	s2,s2,1752 # 80221428 <fat>
        de->prev = &root;
    80205d58:	0001ba97          	auipc	s5,0x1b
    80205d5c:	6f8a8a93          	addi	s5,s5,1784 # 80221450 <root>
        initsleeplock(&de->lock, "entry");
    80205d60:	00004a17          	auipc	s4,0x4
    80205d64:	ea8a0a13          	addi	s4,s4,-344 # 80209c08 <etext+0xc08>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205d68:	00020997          	auipc	s3,0x20
    80205d6c:	eb898993          	addi	s3,s3,-328 # 80225c20 <cons>
        de->dev = 0;
    80205d70:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80205d74:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80205d78:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80205d7c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80205d80:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80205d84:	15093783          	ld	a5,336(s2)
    80205d88:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80205d8c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80205d90:	85d2                	mv	a1,s4
    80205d92:	13848513          	addi	a0,s1,312
    80205d96:	ffffe097          	auipc	ra,0xffffe
    80205d9a:	c32080e7          	jalr	-974(ra) # 802039c8 <initsleeplock>
        root.next->prev = de;
    80205d9e:	15093783          	ld	a5,336(s2)
    80205da2:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80205da6:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205daa:	16848493          	addi	s1,s1,360
    80205dae:	fd3491e3          	bne	s1,s3,80205d70 <fat32_init+0x150>
}
    80205db2:	4501                	li	a0,0
    80205db4:	70e2                	ld	ra,56(sp)
    80205db6:	7442                	ld	s0,48(sp)
    80205db8:	74a2                	ld	s1,40(sp)
    80205dba:	7902                	ld	s2,32(sp)
    80205dbc:	69e2                	ld	s3,24(sp)
    80205dbe:	6a42                	ld	s4,16(sp)
    80205dc0:	6aa2                	ld	s5,8(sp)
    80205dc2:	6121                	addi	sp,sp,64
    80205dc4:	8082                	ret
        panic("not FAT32 volume");
    80205dc6:	00004517          	auipc	a0,0x4
    80205dca:	e0a50513          	addi	a0,a0,-502 # 80209bd0 <etext+0xbd0>
    80205dce:	ffffa097          	auipc	ra,0xffffa
    80205dd2:	376080e7          	jalr	886(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80205dd6:	00004517          	auipc	a0,0x4
    80205dda:	e1250513          	addi	a0,a0,-494 # 80209be8 <etext+0xbe8>
    80205dde:	ffffa097          	auipc	ra,0xffffa
    80205de2:	366080e7          	jalr	870(ra) # 80200144 <panic>

0000000080205de6 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205de6:	10852783          	lw	a5,264(a0)
    80205dea:	10d7e363          	bltu	a5,a3,80205ef0 <eread+0x10a>
{
    80205dee:	711d                	addi	sp,sp,-96
    80205df0:	ec86                	sd	ra,88(sp)
    80205df2:	e8a2                	sd	s0,80(sp)
    80205df4:	e0ca                	sd	s2,64(sp)
    80205df6:	f852                	sd	s4,48(sp)
    80205df8:	f456                	sd	s5,40(sp)
    80205dfa:	f05a                	sd	s6,32(sp)
    80205dfc:	ec5e                	sd	s7,24(sp)
    80205dfe:	1080                	addi	s0,sp,96
    80205e00:	8a2a                	mv	s4,a0
    80205e02:	8bae                	mv	s7,a1
    80205e04:	8ab2                	mv	s5,a2
    80205e06:	8936                	mv	s2,a3
    80205e08:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205e0a:	9eb9                	addw	a3,a3,a4
        return 0;
    80205e0c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205e0e:	0d26e363          	bltu	a3,s2,80205ed4 <eread+0xee>
    80205e12:	100a4703          	lbu	a4,256(s4)
    80205e16:	8b41                	andi	a4,a4,16
    80205e18:	ef55                	bnez	a4,80205ed4 <eread+0xee>
    80205e1a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80205e1c:	00d7f463          	bgeu	a5,a3,80205e24 <eread+0x3e>
        n = entry->file_size - off;
    80205e20:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e24:	10ca2703          	lw	a4,268(s4)
    80205e28:	100007b7          	lui	a5,0x10000
    80205e2c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80205e2e:	08e7e863          	bltu	a5,a4,80205ebe <eread+0xd8>
    80205e32:	080b0863          	beqz	s6,80205ec2 <eread+0xdc>
    80205e36:	e4a6                	sd	s1,72(sp)
    80205e38:	e862                	sd	s8,16(sp)
    80205e3a:	e466                	sd	s9,8(sp)
    80205e3c:	e06a                	sd	s10,0(sp)
    80205e3e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e40:	0001bc97          	auipc	s9,0x1b
    80205e44:	5e8c8c93          	addi	s9,s9,1512 # 80221428 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e48:	8c3e                	mv	s8,a5
    80205e4a:	a82d                	j	80205e84 <eread+0x9e>
        if (n - tot < m) {
    80205e4c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80205e50:	87ea                	mv	a5,s10
    80205e52:	86d6                	mv	a3,s5
    80205e54:	865e                	mv	a2,s7
    80205e56:	4581                	li	a1,0
    80205e58:	10ca2503          	lw	a0,268(s4)
    80205e5c:	00000097          	auipc	ra,0x0
    80205e60:	a48080e7          	jalr	-1464(ra) # 802058a4 <rw_clus>
    80205e64:	2501                	sext.w	a0,a0
    80205e66:	06ad1063          	bne	s10,a0,80205ec6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205e6a:	013489bb          	addw	s3,s1,s3
    80205e6e:	0124893b          	addw	s2,s1,s2
    80205e72:	1482                	slli	s1,s1,0x20
    80205e74:	9081                	srli	s1,s1,0x20
    80205e76:	9aa6                	add	s5,s5,s1
    80205e78:	10ca2783          	lw	a5,268(s4)
    80205e7c:	06fc6563          	bltu	s8,a5,80205ee6 <eread+0x100>
    80205e80:	0369fa63          	bgeu	s3,s6,80205eb4 <eread+0xce>
        reloc_clus(entry, off, 0);
    80205e84:	4601                	li	a2,0
    80205e86:	85ca                	mv	a1,s2
    80205e88:	8552                	mv	a0,s4
    80205e8a:	00000097          	auipc	ra,0x0
    80205e8e:	90a080e7          	jalr	-1782(ra) # 80205794 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205e92:	00cca683          	lw	a3,12(s9)
    80205e96:	02d9763b          	remuw	a2,s2,a3
    80205e9a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205e9e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205ea2:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205ea4:	84be                	mv	s1,a5
    80205ea6:	2781                	sext.w	a5,a5
    80205ea8:	0006861b          	sext.w	a2,a3
    80205eac:	faf670e3          	bgeu	a2,a5,80205e4c <eread+0x66>
    80205eb0:	84b6                	mv	s1,a3
    80205eb2:	bf69                	j	80205e4c <eread+0x66>
    80205eb4:	64a6                	ld	s1,72(sp)
    80205eb6:	6c42                	ld	s8,16(sp)
    80205eb8:	6ca2                	ld	s9,8(sp)
    80205eba:	6d02                	ld	s10,0(sp)
    80205ebc:	a809                	j	80205ece <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205ebe:	4981                	li	s3,0
    80205ec0:	a039                	j	80205ece <eread+0xe8>
    80205ec2:	89da                	mv	s3,s6
    80205ec4:	a029                	j	80205ece <eread+0xe8>
    80205ec6:	64a6                	ld	s1,72(sp)
    80205ec8:	6c42                	ld	s8,16(sp)
    80205eca:	6ca2                	ld	s9,8(sp)
    80205ecc:	6d02                	ld	s10,0(sp)
    return tot;
    80205ece:	0009851b          	sext.w	a0,s3
    80205ed2:	79e2                	ld	s3,56(sp)
}
    80205ed4:	60e6                	ld	ra,88(sp)
    80205ed6:	6446                	ld	s0,80(sp)
    80205ed8:	6906                	ld	s2,64(sp)
    80205eda:	7a42                	ld	s4,48(sp)
    80205edc:	7aa2                	ld	s5,40(sp)
    80205ede:	7b02                	ld	s6,32(sp)
    80205ee0:	6be2                	ld	s7,24(sp)
    80205ee2:	6125                	addi	sp,sp,96
    80205ee4:	8082                	ret
    80205ee6:	64a6                	ld	s1,72(sp)
    80205ee8:	6c42                	ld	s8,16(sp)
    80205eea:	6ca2                	ld	s9,8(sp)
    80205eec:	6d02                	ld	s10,0(sp)
    80205eee:	b7c5                	j	80205ece <eread+0xe8>
        return 0;
    80205ef0:	4501                	li	a0,0
}
    80205ef2:	8082                	ret

0000000080205ef4 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205ef4:	10852783          	lw	a5,264(a0)
    80205ef8:	12d7e063          	bltu	a5,a3,80206018 <ewrite+0x124>
{
    80205efc:	711d                	addi	sp,sp,-96
    80205efe:	ec86                	sd	ra,88(sp)
    80205f00:	e8a2                	sd	s0,80(sp)
    80205f02:	e0ca                	sd	s2,64(sp)
    80205f04:	f852                	sd	s4,48(sp)
    80205f06:	f456                	sd	s5,40(sp)
    80205f08:	f05a                	sd	s6,32(sp)
    80205f0a:	ec5e                	sd	s7,24(sp)
    80205f0c:	1080                	addi	s0,sp,96
    80205f0e:	8aaa                	mv	s5,a0
    80205f10:	8bae                	mv	s7,a1
    80205f12:	8a32                	mv	s4,a2
    80205f14:	8936                	mv	s2,a3
    80205f16:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205f18:	00e687bb          	addw	a5,a3,a4
    80205f1c:	10d7e063          	bltu	a5,a3,8020601c <ewrite+0x128>
    80205f20:	02069793          	slli	a5,a3,0x20
    80205f24:	9381                	srli	a5,a5,0x20
    80205f26:	1702                	slli	a4,a4,0x20
    80205f28:	9301                	srli	a4,a4,0x20
    80205f2a:	97ba                	add	a5,a5,a4
    80205f2c:	577d                	li	a4,-1
    80205f2e:	9301                	srli	a4,a4,0x20
    80205f30:	0ef76863          	bltu	a4,a5,80206020 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80205f34:	10054783          	lbu	a5,256(a0)
    80205f38:	8b85                	andi	a5,a5,1
    80205f3a:	e7ed                	bnez	a5,80206024 <ewrite+0x130>
    80205f3c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80205f3e:	10452783          	lw	a5,260(a0)
    80205f42:	cf81                	beqz	a5,80205f5a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f44:	0a0b0963          	beqz	s6,80205ff6 <ewrite+0x102>
    80205f48:	e4a6                	sd	s1,72(sp)
    80205f4a:	e862                	sd	s8,16(sp)
    80205f4c:	e466                	sd	s9,8(sp)
    80205f4e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205f50:	0001bc17          	auipc	s8,0x1b
    80205f54:	4d8c0c13          	addi	s8,s8,1240 # 80221428 <fat>
    80205f58:	a891                	j	80205fac <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80205f5a:	11454503          	lbu	a0,276(a0)
    80205f5e:	fffff097          	auipc	ra,0xfffff
    80205f62:	676080e7          	jalr	1654(ra) # 802055d4 <alloc_clus>
    80205f66:	2501                	sext.w	a0,a0
    80205f68:	10aaa223          	sw	a0,260(s5)
    80205f6c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80205f70:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80205f74:	4785                	li	a5,1
    80205f76:	10fa8aa3          	sb	a5,277(s5)
    80205f7a:	b7e9                	j	80205f44 <ewrite+0x50>
        if (n - tot < m) {
    80205f7c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80205f80:	87e6                	mv	a5,s9
    80205f82:	86d2                	mv	a3,s4
    80205f84:	865e                	mv	a2,s7
    80205f86:	4585                	li	a1,1
    80205f88:	10caa503          	lw	a0,268(s5)
    80205f8c:	00000097          	auipc	ra,0x0
    80205f90:	918080e7          	jalr	-1768(ra) # 802058a4 <rw_clus>
    80205f94:	2501                	sext.w	a0,a0
    80205f96:	04ac9363          	bne	s9,a0,80205fdc <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205f9a:	013489bb          	addw	s3,s1,s3
    80205f9e:	0124893b          	addw	s2,s1,s2
    80205fa2:	1482                	slli	s1,s1,0x20
    80205fa4:	9081                	srli	s1,s1,0x20
    80205fa6:	9a26                	add	s4,s4,s1
    80205fa8:	0369fa63          	bgeu	s3,s6,80205fdc <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    80205fac:	4605                	li	a2,1
    80205fae:	85ca                	mv	a1,s2
    80205fb0:	8556                	mv	a0,s5
    80205fb2:	fffff097          	auipc	ra,0xfffff
    80205fb6:	7e2080e7          	jalr	2018(ra) # 80205794 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205fba:	00cc2683          	lw	a3,12(s8)
    80205fbe:	02d9763b          	remuw	a2,s2,a3
    80205fc2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205fc6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205fca:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205fcc:	84be                	mv	s1,a5
    80205fce:	2781                	sext.w	a5,a5
    80205fd0:	0006861b          	sext.w	a2,a3
    80205fd4:	faf674e3          	bgeu	a2,a5,80205f7c <ewrite+0x88>
    80205fd8:	84b6                	mv	s1,a3
    80205fda:	b74d                	j	80205f7c <ewrite+0x88>
        if(off > entry->file_size) {
    80205fdc:	108aa783          	lw	a5,264(s5)
    80205fe0:	0127fd63          	bgeu	a5,s2,80205ffa <ewrite+0x106>
            entry->file_size = off;
    80205fe4:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80205fe8:	4785                	li	a5,1
    80205fea:	10fa8aa3          	sb	a5,277(s5)
    80205fee:	64a6                	ld	s1,72(sp)
    80205ff0:	6c42                	ld	s8,16(sp)
    80205ff2:	6ca2                	ld	s9,8(sp)
    80205ff4:	a031                	j	80206000 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205ff6:	89da                	mv	s3,s6
    80205ff8:	a021                	j	80206000 <ewrite+0x10c>
    80205ffa:	64a6                	ld	s1,72(sp)
    80205ffc:	6c42                	ld	s8,16(sp)
    80205ffe:	6ca2                	ld	s9,8(sp)
    return tot;
    80206000:	0009851b          	sext.w	a0,s3
    80206004:	79e2                	ld	s3,56(sp)
}
    80206006:	60e6                	ld	ra,88(sp)
    80206008:	6446                	ld	s0,80(sp)
    8020600a:	6906                	ld	s2,64(sp)
    8020600c:	7a42                	ld	s4,48(sp)
    8020600e:	7aa2                	ld	s5,40(sp)
    80206010:	7b02                	ld	s6,32(sp)
    80206012:	6be2                	ld	s7,24(sp)
    80206014:	6125                	addi	sp,sp,96
    80206016:	8082                	ret
        return -1;
    80206018:	557d                	li	a0,-1
}
    8020601a:	8082                	ret
        return -1;
    8020601c:	557d                	li	a0,-1
    8020601e:	b7e5                	j	80206006 <ewrite+0x112>
    80206020:	557d                	li	a0,-1
    80206022:	b7d5                	j	80206006 <ewrite+0x112>
    80206024:	557d                	li	a0,-1
    80206026:	b7c5                	j	80206006 <ewrite+0x112>

0000000080206028 <formatname>:
{
    80206028:	7179                	addi	sp,sp,-48
    8020602a:	f406                	sd	ra,40(sp)
    8020602c:	f022                	sd	s0,32(sp)
    8020602e:	ec26                	sd	s1,24(sp)
    80206030:	e84a                	sd	s2,16(sp)
    80206032:	1800                	addi	s0,sp,48
    80206034:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80206036:	02000793          	li	a5,32
    8020603a:	02e00713          	li	a4,46
    8020603e:	a011                	j	80206042 <formatname+0x1a>
    80206040:	0485                	addi	s1,s1,1
    80206042:	0004c583          	lbu	a1,0(s1)
    80206046:	fef58de3          	beq	a1,a5,80206040 <formatname+0x18>
    8020604a:	fee58be3          	beq	a1,a4,80206040 <formatname+0x18>
    for (p = name; *p; p++) {
    8020604e:	c5a9                	beqz	a1,80206098 <formatname+0x70>
    80206050:	e44e                	sd	s3,8(sp)
    80206052:	e052                	sd	s4,0(sp)
    80206054:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80206056:	49fd                	li	s3,31
    80206058:	00009a17          	auipc	s4,0x9
    8020605c:	d88a0a13          	addi	s4,s4,-632 # 8020ede0 <illegal.1>
    80206060:	04b9f063          	bgeu	s3,a1,802060a0 <formatname+0x78>
    80206064:	8552                	mv	a0,s4
    80206066:	ffffb097          	auipc	ra,0xffffb
    8020606a:	97a080e7          	jalr	-1670(ra) # 802009e0 <strchr>
    8020606e:	e131                	bnez	a0,802060b2 <formatname+0x8a>
    for (p = name; *p; p++) {
    80206070:	0905                	addi	s2,s2,1
    80206072:	00094583          	lbu	a1,0(s2)
    80206076:	f5ed                	bnez	a1,80206060 <formatname+0x38>
    80206078:	69a2                	ld	s3,8(sp)
    8020607a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    8020607c:	02000713          	li	a4,32
    80206080:	86ca                	mv	a3,s2
    while (p-- > name) {
    80206082:	0124fd63          	bgeu	s1,s2,8020609c <formatname+0x74>
        if (*p != ' ') {
    80206086:	197d                	addi	s2,s2,-1
    80206088:	00094783          	lbu	a5,0(s2)
    8020608c:	fee78ae3          	beq	a5,a4,80206080 <formatname+0x58>
            p[1] = '\0';
    80206090:	00068023          	sb	zero,0(a3)
    return name;
    80206094:	8526                	mv	a0,s1
            break;
    80206096:	a801                	j	802060a6 <formatname+0x7e>
    for (p = name; *p; p++) {
    80206098:	8926                	mv	s2,s1
    8020609a:	b7cd                	j	8020607c <formatname+0x54>
    return name;
    8020609c:	8526                	mv	a0,s1
    8020609e:	a021                	j	802060a6 <formatname+0x7e>
            return 0;
    802060a0:	4501                	li	a0,0
    802060a2:	69a2                	ld	s3,8(sp)
    802060a4:	6a02                	ld	s4,0(sp)
}
    802060a6:	70a2                	ld	ra,40(sp)
    802060a8:	7402                	ld	s0,32(sp)
    802060aa:	64e2                	ld	s1,24(sp)
    802060ac:	6942                	ld	s2,16(sp)
    802060ae:	6145                	addi	sp,sp,48
    802060b0:	8082                	ret
            return 0;
    802060b2:	4501                	li	a0,0
    802060b4:	69a2                	ld	s3,8(sp)
    802060b6:	6a02                	ld	s4,0(sp)
    802060b8:	b7fd                	j	802060a6 <formatname+0x7e>

00000000802060ba <cal_checksum>:
{
    802060ba:	1141                	addi	sp,sp,-16
    802060bc:	e422                	sd	s0,8(sp)
    802060be:	0800                	addi	s0,sp,16
    802060c0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802060c2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    802060c6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    802060c8:	0015579b          	srliw	a5,a0,0x1
    802060cc:	0075151b          	slliw	a0,a0,0x7
    802060d0:	8fc9                	or	a5,a5,a0
    802060d2:	0705                	addi	a4,a4,1
    802060d4:	fff74683          	lbu	a3,-1(a4)
    802060d8:	97b6                	add	a5,a5,a3
    802060da:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802060de:	fee615e3          	bne	a2,a4,802060c8 <cal_checksum+0xe>
}
    802060e2:	6422                	ld	s0,8(sp)
    802060e4:	0141                	addi	sp,sp,16
    802060e6:	8082                	ret

00000000802060e8 <emake>:
{
    802060e8:	7131                	addi	sp,sp,-192
    802060ea:	fd06                	sd	ra,184(sp)
    802060ec:	f922                	sd	s0,176(sp)
    802060ee:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    802060f0:	10054783          	lbu	a5,256(a0)
    802060f4:	8bc1                	andi	a5,a5,16
    802060f6:	cfc9                	beqz	a5,80206190 <emake+0xa8>
    802060f8:	e952                	sd	s4,144(sp)
    802060fa:	f8e2                	sd	s8,112(sp)
    802060fc:	f4e6                	sd	s9,104(sp)
    802060fe:	8a2a                	mv	s4,a0
    80206100:	8cae                	mv	s9,a1
    80206102:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80206104:	01f67793          	andi	a5,a2,31
    80206108:	e7dd                	bnez	a5,802061b6 <emake+0xce>
    memset(&de, 0, sizeof(de));
    8020610a:	02000613          	li	a2,32
    8020610e:	4581                	li	a1,0
    80206110:	f7040513          	addi	a0,s0,-144
    80206114:	ffffa097          	auipc	ra,0xffffa
    80206118:	676080e7          	jalr	1654(ra) # 8020078a <memset>
    if (off <= 32) {
    8020611c:	02000793          	li	a5,32
    80206120:	0d87e763          	bltu	a5,s8,802061ee <emake+0x106>
        if (off == 0) {
    80206124:	0a0c1963          	bnez	s8,802061d6 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80206128:	462d                	li	a2,11
    8020612a:	00004597          	auipc	a1,0x4
    8020612e:	b0e58593          	addi	a1,a1,-1266 # 80209c38 <etext+0xc38>
    80206132:	f7040513          	addi	a0,s0,-144
    80206136:	ffffa097          	auipc	ra,0xffffa
    8020613a:	762080e7          	jalr	1890(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    8020613e:	47c1                	li	a5,16
    80206140:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80206144:	104ca783          	lw	a5,260(s9)
    80206148:	0107d71b          	srliw	a4,a5,0x10
    8020614c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80206150:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80206154:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206158:	4605                	li	a2,1
    8020615a:	85e2                	mv	a1,s8
    8020615c:	8552                	mv	a0,s4
    8020615e:	fffff097          	auipc	ra,0xfffff
    80206162:	636080e7          	jalr	1590(ra) # 80205794 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206166:	02000793          	li	a5,32
    8020616a:	0005071b          	sext.w	a4,a0
    8020616e:	f7040693          	addi	a3,s0,-144
    80206172:	4601                	li	a2,0
    80206174:	4585                	li	a1,1
    80206176:	10ca2503          	lw	a0,268(s4)
    8020617a:	fffff097          	auipc	ra,0xfffff
    8020617e:	72a080e7          	jalr	1834(ra) # 802058a4 <rw_clus>
    80206182:	6a4a                	ld	s4,144(sp)
    80206184:	7c46                	ld	s8,112(sp)
    80206186:	7ca6                	ld	s9,104(sp)
}
    80206188:	70ea                	ld	ra,184(sp)
    8020618a:	744a                	ld	s0,176(sp)
    8020618c:	6129                	addi	sp,sp,192
    8020618e:	8082                	ret
    80206190:	f526                	sd	s1,168(sp)
    80206192:	f14a                	sd	s2,160(sp)
    80206194:	ed4e                	sd	s3,152(sp)
    80206196:	e952                	sd	s4,144(sp)
    80206198:	e556                	sd	s5,136(sp)
    8020619a:	e15a                	sd	s6,128(sp)
    8020619c:	fcde                	sd	s7,120(sp)
    8020619e:	f8e2                	sd	s8,112(sp)
    802061a0:	f4e6                	sd	s9,104(sp)
    802061a2:	f0ea                	sd	s10,96(sp)
    802061a4:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    802061a6:	00004517          	auipc	a0,0x4
    802061aa:	a6a50513          	addi	a0,a0,-1430 # 80209c10 <etext+0xc10>
    802061ae:	ffffa097          	auipc	ra,0xffffa
    802061b2:	f96080e7          	jalr	-106(ra) # 80200144 <panic>
    802061b6:	f526                	sd	s1,168(sp)
    802061b8:	f14a                	sd	s2,160(sp)
    802061ba:	ed4e                	sd	s3,152(sp)
    802061bc:	e556                	sd	s5,136(sp)
    802061be:	e15a                	sd	s6,128(sp)
    802061c0:	fcde                	sd	s7,120(sp)
    802061c2:	f0ea                	sd	s10,96(sp)
    802061c4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    802061c6:	00004517          	auipc	a0,0x4
    802061ca:	a5a50513          	addi	a0,a0,-1446 # 80209c20 <etext+0xc20>
    802061ce:	ffffa097          	auipc	ra,0xffffa
    802061d2:	f76080e7          	jalr	-138(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    802061d6:	462d                	li	a2,11
    802061d8:	00004597          	auipc	a1,0x4
    802061dc:	a7058593          	addi	a1,a1,-1424 # 80209c48 <etext+0xc48>
    802061e0:	f7040513          	addi	a0,s0,-144
    802061e4:	ffffa097          	auipc	ra,0xffffa
    802061e8:	6b4080e7          	jalr	1716(ra) # 80200898 <strncpy>
    802061ec:	bf89                	j	8020613e <emake+0x56>
    802061ee:	f526                	sd	s1,168(sp)
    802061f0:	f14a                	sd	s2,160(sp)
    802061f2:	ed4e                	sd	s3,152(sp)
    802061f4:	e556                	sd	s5,136(sp)
    802061f6:	e15a                	sd	s6,128(sp)
    802061f8:	fcde                	sd	s7,120(sp)
    802061fa:	f0ea                	sd	s10,96(sp)
    802061fc:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    802061fe:	84e6                	mv	s1,s9
    80206200:	8566                	mv	a0,s9
    80206202:	ffffa097          	auipc	ra,0xffffa
    80206206:	704080e7          	jalr	1796(ra) # 80200906 <strlen>
    8020620a:	f4a43c23          	sd	a0,-168(s0)
    8020620e:	00c5071b          	addiw	a4,a0,12
    80206212:	47b5                	li	a5,13
    80206214:	02f747bb          	divw	a5,a4,a5
    80206218:	f4f42823          	sw	a5,-176(s0)
    8020621c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80206220:	4631                	li	a2,12
    80206222:	4581                	li	a1,0
    80206224:	f6040513          	addi	a0,s0,-160
    80206228:	ffffa097          	auipc	ra,0xffffa
    8020622c:	562080e7          	jalr	1378(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206230:	8566                	mv	a0,s9
    80206232:	ffffa097          	auipc	ra,0xffffa
    80206236:	6d4080e7          	jalr	1748(ra) # 80200906 <strlen>
    8020623a:	fff5079b          	addiw	a5,a0,-1
    8020623e:	0207cd63          	bltz	a5,80206278 <emake+0x190>
    80206242:	97e6                	add	a5,a5,s9
    80206244:	ffec8693          	addi	a3,s9,-2
    80206248:	96aa                	add	a3,a3,a0
    8020624a:	fff5071b          	addiw	a4,a0,-1
    8020624e:	1702                	slli	a4,a4,0x20
    80206250:	9301                	srli	a4,a4,0x20
    80206252:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80206254:	02e00613          	li	a2,46
    80206258:	89be                	mv	s3,a5
    8020625a:	0007c703          	lbu	a4,0(a5)
    8020625e:	00c70663          	beq	a4,a2,8020626a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206262:	17fd                	addi	a5,a5,-1
    80206264:	fed79ae3          	bne	a5,a3,80206258 <emake+0x170>
    char c, *p = name;
    80206268:	89e6                	mv	s3,s9
                c = '_';
    8020626a:	4901                	li	s2,0
        if (i == 8 && p) {
    8020626c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    8020626e:	02000b93          	li	s7,32
        if (c == '.') {
    80206272:	02e00d93          	li	s11,46
    80206276:	a8e5                	j	8020636e <emake+0x286>
    char c, *p = name;
    80206278:	89e6                	mv	s3,s9
    8020627a:	bfc5                	j	8020626a <emake+0x182>
        if (i == 8 && p) {
    8020627c:	10098063          	beqz	s3,8020637c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80206280:	0985                	addi	s3,s3,1
    80206282:	0959f763          	bgeu	s3,s5,80206310 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80206286:	f6040793          	addi	a5,s0,-160
    8020628a:	97ca                	add	a5,a5,s2
    8020628c:	f6140713          	addi	a4,s0,-159
    80206290:	974a                	add	a4,a4,s2
    80206292:	46a9                	li	a3,10
    80206294:	412686bb          	subw	a3,a3,s2
    80206298:	1682                	slli	a3,a3,0x20
    8020629a:	9281                	srli	a3,a3,0x20
    8020629c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    8020629e:	02000693          	li	a3,32
    802062a2:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    802062a6:	0785                	addi	a5,a5,1
    802062a8:	fee79de3          	bne	a5,a4,802062a2 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    802062ac:	f6040513          	addi	a0,s0,-160
    802062b0:	00000097          	auipc	ra,0x0
    802062b4:	e0a080e7          	jalr	-502(ra) # 802060ba <cal_checksum>
    802062b8:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    802062bc:	47bd                	li	a5,15
    802062be:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    802062c2:	f5843783          	ld	a5,-168(s0)
    802062c6:	14f05763          	blez	a5,80206414 <emake+0x32c>
    802062ca:	f5042783          	lw	a5,-176(s0)
    802062ce:	37fd                	addiw	a5,a5,-1
    802062d0:	f4f42223          	sw	a5,-188(s0)
    802062d4:	00179a9b          	slliw	s5,a5,0x1
    802062d8:	00fa8abb          	addw	s5,s5,a5
    802062dc:	002a9a9b          	slliw	s5,s5,0x2
    802062e0:	00fa8abb          	addw	s5,s5,a5
    802062e4:	9ae6                	add	s5,s5,s9
    802062e6:	89ea                	mv	s3,s10
    802062e8:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802062ea:	4b05                	li	s6,1
            int end = 0;
    802062ec:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    802062ee:	f7140793          	addi	a5,s0,-143
    802062f2:	f4f43423          	sd	a5,-184(s0)
    802062f6:	0ff00493          	li	s1,255
                switch (j) {
    802062fa:	f7e40793          	addi	a5,s0,-130
    802062fe:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206302:	f8c40793          	addi	a5,s0,-116
    80206306:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020630a:	f7040d93          	addi	s11,s0,-144
    8020630e:	a8d9                	j	802063e4 <emake+0x2fc>
                name = p + 1, p = 0;
    80206310:	8ace                	mv	s5,s3
    80206312:	4981                	li	s3,0
    80206314:	a019                	j	8020631a <emake+0x232>
            if (name > p) {                    // last '.'
    80206316:	0159e463          	bltu	s3,s5,8020631e <emake+0x236>
                c = '_';
    8020631a:	87ca                	mv	a5,s2
    8020631c:	a0b9                	j	8020636a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020631e:	4621                	li	a2,8
    80206320:	4126063b          	subw	a2,a2,s2
    80206324:	02000593          	li	a1,32
    80206328:	f6040513          	addi	a0,s0,-160
    8020632c:	954a                	add	a0,a0,s2
    8020632e:	ffffa097          	auipc	ra,0xffffa
    80206332:	45c080e7          	jalr	1116(ra) # 8020078a <memset>
                i = 8, p = 0;
    80206336:	4981                	li	s3,0
    80206338:	4921                	li	s2,8
    8020633a:	b7c5                	j	8020631a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    8020633c:	85a6                	mv	a1,s1
    8020633e:	00009517          	auipc	a0,0x9
    80206342:	ab250513          	addi	a0,a0,-1358 # 8020edf0 <illegal.0>
    80206346:	ffffa097          	auipc	ra,0xffffa
    8020634a:	69a080e7          	jalr	1690(ra) # 802009e0 <strchr>
    8020634e:	c119                	beqz	a0,80206354 <emake+0x26c>
                c = '_';
    80206350:	05f00493          	li	s1,95
        shortname[i++] = c;
    80206354:	0019079b          	addiw	a5,s2,1
    80206358:	f9090713          	addi	a4,s2,-112
    8020635c:	00870933          	add	s2,a4,s0
    80206360:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206364:	4729                	li	a4,10
    80206366:	f4f743e3          	blt	a4,a5,802062ac <emake+0x1c4>
                c = '_';
    8020636a:	84d6                	mv	s1,s5
    8020636c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    8020636e:	00148a93          	addi	s5,s1,1
    80206372:	0004c483          	lbu	s1,0(s1)
    80206376:	d881                	beqz	s1,80206286 <emake+0x19e>
        if (i == 8 && p) {
    80206378:	f16902e3          	beq	s2,s6,8020627c <emake+0x194>
        if (c == ' ') { continue; }
    8020637c:	f9748fe3          	beq	s1,s7,8020631a <emake+0x232>
        if (c == '.') {
    80206380:	f9b48be3          	beq	s1,s11,80206316 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80206384:	f9f4879b          	addiw	a5,s1,-97
    80206388:	0ff7f793          	zext.b	a5,a5
    8020638c:	4765                	li	a4,25
    8020638e:	faf767e3          	bltu	a4,a5,8020633c <emake+0x254>
            c += 'A' - 'a';
    80206392:	3481                	addiw	s1,s1,-32
    80206394:	0ff4f493          	zext.b	s1,s1
    80206398:	bf75                	j	80206354 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020639a:	0407e793          	ori	a5,a5,64
    8020639e:	a0b9                	j	802063ec <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    802063a0:	00054683          	lbu	a3,0(a0)
    802063a4:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    802063a8:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    802063ac:	0505                	addi	a0,a0,1
                    *w++ = 0;
    802063ae:	864a                	mv	a2,s2
    802063b0:	a8cd                	j	802064a2 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    802063b2:	865a                	mv	a2,s6
    802063b4:	85de                	mv	a1,s7
    802063b6:	8552                	mv	a0,s4
    802063b8:	fffff097          	auipc	ra,0xfffff
    802063bc:	3dc080e7          	jalr	988(ra) # 80205794 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802063c0:	02000793          	li	a5,32
    802063c4:	0005071b          	sext.w	a4,a0
    802063c8:	86ee                	mv	a3,s11
    802063ca:	864a                	mv	a2,s2
    802063cc:	85da                	mv	a1,s6
    802063ce:	10ca2503          	lw	a0,268(s4)
    802063d2:	fffff097          	auipc	ra,0xfffff
    802063d6:	4d2080e7          	jalr	1234(ra) # 802058a4 <rw_clus>
            off += sizeof(de);
    802063da:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    802063de:	1acd                	addi	s5,s5,-13
    802063e0:	02098263          	beqz	s3,80206404 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    802063e4:	0ff9f793          	zext.b	a5,s3
    802063e8:	fba789e3          	beq	a5,s10,8020639a <emake+0x2b2>
    802063ec:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    802063f0:	39fd                	addiw	s3,s3,-1
    802063f2:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802063f4:	87da                	mv	a5,s6
            int end = 0;
    802063f6:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    802063f8:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    802063fc:	4895                	li	a7,5
    802063fe:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206400:	4e39                	li	t3,14
    80206402:	a859                	j	80206498 <emake+0x3b0>
    80206404:	020c0c1b          	addiw	s8,s8,32
    80206408:	f4442783          	lw	a5,-188(s0)
    8020640c:	0057979b          	slliw	a5,a5,0x5
    80206410:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80206414:	02000613          	li	a2,32
    80206418:	4581                	li	a1,0
    8020641a:	f7040493          	addi	s1,s0,-144
    8020641e:	8526                	mv	a0,s1
    80206420:	ffffa097          	auipc	ra,0xffffa
    80206424:	36a080e7          	jalr	874(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206428:	462d                	li	a2,11
    8020642a:	f6040593          	addi	a1,s0,-160
    8020642e:	8526                	mv	a0,s1
    80206430:	ffffa097          	auipc	ra,0xffffa
    80206434:	468080e7          	jalr	1128(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80206438:	100cc783          	lbu	a5,256(s9)
    8020643c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80206440:	104ca783          	lw	a5,260(s9)
    80206444:	0107d71b          	srliw	a4,a5,0x10
    80206448:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    8020644c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80206450:	108ca783          	lw	a5,264(s9)
    80206454:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206458:	4605                	li	a2,1
    8020645a:	85e2                	mv	a1,s8
    8020645c:	8552                	mv	a0,s4
    8020645e:	fffff097          	auipc	ra,0xfffff
    80206462:	336080e7          	jalr	822(ra) # 80205794 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206466:	02000793          	li	a5,32
    8020646a:	0005071b          	sext.w	a4,a0
    8020646e:	86a6                	mv	a3,s1
    80206470:	4601                	li	a2,0
    80206472:	4585                	li	a1,1
    80206474:	10ca2503          	lw	a0,268(s4)
    80206478:	fffff097          	auipc	ra,0xfffff
    8020647c:	42c080e7          	jalr	1068(ra) # 802058a4 <rw_clus>
}
    80206480:	74aa                	ld	s1,168(sp)
    80206482:	790a                	ld	s2,160(sp)
    80206484:	69ea                	ld	s3,152(sp)
    80206486:	6aaa                	ld	s5,136(sp)
    80206488:	6b0a                	ld	s6,128(sp)
    8020648a:	7be6                	ld	s7,120(sp)
    8020648c:	7d06                	ld	s10,96(sp)
    8020648e:	6de6                	ld	s11,88(sp)
    80206490:	b9cd                	j	80206182 <emake+0x9a>
                switch (j) {
    80206492:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206496:	2785                	addiw	a5,a5,1
                if (end) {
    80206498:	d581                	beqz	a1,802063a0 <emake+0x2b8>
                    *w++ = 0xff;
    8020649a:	00270813          	addi	a6,a4,2
    8020649e:	86a6                	mv	a3,s1
    802064a0:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802064a2:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    802064a6:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    802064aa:	ff1784e3          	beq	a5,a7,80206492 <emake+0x3aa>
    802064ae:	00678763          	beq	a5,t1,802064bc <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802064b2:	2785                	addiw	a5,a5,1
    802064b4:	efc78fe3          	beq	a5,t3,802063b2 <emake+0x2ca>
    802064b8:	8742                	mv	a4,a6
    802064ba:	bff9                	j	80206498 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    802064bc:	f5043703          	ld	a4,-176(s0)
    802064c0:	bfd9                	j	80206496 <emake+0x3ae>

00000000802064c2 <edup>:
{
    802064c2:	1101                	addi	sp,sp,-32
    802064c4:	ec06                	sd	ra,24(sp)
    802064c6:	e822                	sd	s0,16(sp)
    802064c8:	e426                	sd	s1,8(sp)
    802064ca:	1000                	addi	s0,sp,32
    802064cc:	84aa                	mv	s1,a0
    if (entry != 0) {
    802064ce:	c515                	beqz	a0,802064fa <edup+0x38>
        acquire(&ecache.lock);
    802064d0:	0001b517          	auipc	a0,0x1b
    802064d4:	0e850513          	addi	a0,a0,232 # 802215b8 <ecache>
    802064d8:	ffffa097          	auipc	ra,0xffffa
    802064dc:	216080e7          	jalr	534(ra) # 802006ee <acquire>
        entry->ref++;
    802064e0:	1184a783          	lw	a5,280(s1)
    802064e4:	2785                	addiw	a5,a5,1
    802064e6:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802064ea:	0001b517          	auipc	a0,0x1b
    802064ee:	0ce50513          	addi	a0,a0,206 # 802215b8 <ecache>
    802064f2:	ffffa097          	auipc	ra,0xffffa
    802064f6:	250080e7          	jalr	592(ra) # 80200742 <release>
}
    802064fa:	8526                	mv	a0,s1
    802064fc:	60e2                	ld	ra,24(sp)
    802064fe:	6442                	ld	s0,16(sp)
    80206500:	64a2                	ld	s1,8(sp)
    80206502:	6105                	addi	sp,sp,32
    80206504:	8082                	ret

0000000080206506 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80206506:	11554783          	lbu	a5,277(a0)
    8020650a:	c3e5                	beqz	a5,802065ea <eupdate+0xe4>
{
    8020650c:	711d                	addi	sp,sp,-96
    8020650e:	ec86                	sd	ra,88(sp)
    80206510:	e8a2                	sd	s0,80(sp)
    80206512:	e4a6                	sd	s1,72(sp)
    80206514:	1080                	addi	s0,sp,96
    80206516:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80206518:	11651703          	lh	a4,278(a0)
    8020651c:	4785                	li	a5,1
    8020651e:	00f70763          	beq	a4,a5,8020652c <eupdate+0x26>
}
    80206522:	60e6                	ld	ra,88(sp)
    80206524:	6446                	ld	s0,80(sp)
    80206526:	64a6                	ld	s1,72(sp)
    80206528:	6125                	addi	sp,sp,96
    8020652a:	8082                	ret
    8020652c:	e0ca                	sd	s2,64(sp)
    8020652e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80206530:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80206534:	4601                	li	a2,0
    80206536:	11c52583          	lw	a1,284(a0)
    8020653a:	12053503          	ld	a0,288(a0)
    8020653e:	fffff097          	auipc	ra,0xfffff
    80206542:	256080e7          	jalr	598(ra) # 80205794 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80206546:	1204b803          	ld	a6,288(s1)
    8020654a:	4785                	li	a5,1
    8020654c:	0005071b          	sext.w	a4,a0
    80206550:	fcc40693          	addi	a3,s0,-52
    80206554:	4601                	li	a2,0
    80206556:	4581                	li	a1,0
    80206558:	10c82503          	lw	a0,268(a6)
    8020655c:	fffff097          	auipc	ra,0xfffff
    80206560:	348080e7          	jalr	840(ra) # 802058a4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206564:	fcc42583          	lw	a1,-52(s0)
    80206568:	fbf5f593          	andi	a1,a1,-65
    8020656c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80206570:	0055959b          	slliw	a1,a1,0x5
    80206574:	11c4a783          	lw	a5,284(s1)
    80206578:	4601                	li	a2,0
    8020657a:	9dbd                	addw	a1,a1,a5
    8020657c:	1204b503          	ld	a0,288(s1)
    80206580:	fffff097          	auipc	ra,0xfffff
    80206584:	214080e7          	jalr	532(ra) # 80205794 <reloc_clus>
    80206588:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020658c:	1204b503          	ld	a0,288(s1)
    80206590:	02000793          	li	a5,32
    80206594:	874e                	mv	a4,s3
    80206596:	fa840913          	addi	s2,s0,-88
    8020659a:	86ca                	mv	a3,s2
    8020659c:	4601                	li	a2,0
    8020659e:	4581                	li	a1,0
    802065a0:	10c52503          	lw	a0,268(a0)
    802065a4:	fffff097          	auipc	ra,0xfffff
    802065a8:	300080e7          	jalr	768(ra) # 802058a4 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802065ac:	1044a783          	lw	a5,260(s1)
    802065b0:	0107d71b          	srliw	a4,a5,0x10
    802065b4:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    802065b8:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    802065bc:	1084a783          	lw	a5,264(s1)
    802065c0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802065c4:	1204b503          	ld	a0,288(s1)
    802065c8:	02000793          	li	a5,32
    802065cc:	874e                	mv	a4,s3
    802065ce:	86ca                	mv	a3,s2
    802065d0:	4601                	li	a2,0
    802065d2:	4585                	li	a1,1
    802065d4:	10c52503          	lw	a0,268(a0)
    802065d8:	fffff097          	auipc	ra,0xfffff
    802065dc:	2cc080e7          	jalr	716(ra) # 802058a4 <rw_clus>
    entry->dirty = 0;
    802065e0:	10048aa3          	sb	zero,277(s1)
    802065e4:	6906                	ld	s2,64(sp)
    802065e6:	79e2                	ld	s3,56(sp)
    802065e8:	bf2d                	j	80206522 <eupdate+0x1c>
    802065ea:	8082                	ret

00000000802065ec <eremove>:
    if (entry->valid != 1) { return; }
    802065ec:	11651703          	lh	a4,278(a0)
    802065f0:	4785                	li	a5,1
    802065f2:	00f70363          	beq	a4,a5,802065f8 <eremove+0xc>
    802065f6:	8082                	ret
{
    802065f8:	715d                	addi	sp,sp,-80
    802065fa:	e486                	sd	ra,72(sp)
    802065fc:	e0a2                	sd	s0,64(sp)
    802065fe:	fc26                	sd	s1,56(sp)
    80206600:	f84a                	sd	s2,48(sp)
    80206602:	f44e                	sd	s3,40(sp)
    80206604:	f052                	sd	s4,32(sp)
    80206606:	ec56                	sd	s5,24(sp)
    80206608:	0880                	addi	s0,sp,80
    8020660a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020660c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80206610:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80206614:	4601                	li	a2,0
    80206616:	85d2                	mv	a1,s4
    80206618:	12053503          	ld	a0,288(a0)
    8020661c:	fffff097          	auipc	ra,0xfffff
    80206620:	178080e7          	jalr	376(ra) # 80205794 <reloc_clus>
    80206624:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80206628:	1209b503          	ld	a0,288(s3)
    8020662c:	4785                	li	a5,1
    8020662e:	8726                	mv	a4,s1
    80206630:	fbc40693          	addi	a3,s0,-68
    80206634:	4601                	li	a2,0
    80206636:	4581                	li	a1,0
    80206638:	10c52503          	lw	a0,268(a0)
    8020663c:	fffff097          	auipc	ra,0xfffff
    80206640:	268080e7          	jalr	616(ra) # 802058a4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206644:	fbc42783          	lw	a5,-68(s0)
    80206648:	fbf7f793          	andi	a5,a5,-65
    8020664c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80206650:	5795                	li	a5,-27
    80206652:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80206656:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80206658:	fbb40a93          	addi	s5,s0,-69
    8020665c:	1209b503          	ld	a0,288(s3)
    80206660:	4785                	li	a5,1
    80206662:	8726                	mv	a4,s1
    80206664:	86d6                	mv	a3,s5
    80206666:	4601                	li	a2,0
    80206668:	4585                	li	a1,1
    8020666a:	10c52503          	lw	a0,268(a0)
    8020666e:	fffff097          	auipc	ra,0xfffff
    80206672:	236080e7          	jalr	566(ra) # 802058a4 <rw_clus>
        off += 32;
    80206676:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    8020667a:	4601                	li	a2,0
    8020667c:	85d2                	mv	a1,s4
    8020667e:	1209b503          	ld	a0,288(s3)
    80206682:	fffff097          	auipc	ra,0xfffff
    80206686:	112080e7          	jalr	274(ra) # 80205794 <reloc_clus>
    8020668a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020668e:	0019079b          	addiw	a5,s2,1
    80206692:	0007891b          	sext.w	s2,a5
    80206696:	fbc42703          	lw	a4,-68(s0)
    8020669a:	fd2771e3          	bgeu	a4,s2,8020665c <eremove+0x70>
    entry->valid = -1;
    8020669e:	57fd                	li	a5,-1
    802066a0:	10f99b23          	sh	a5,278(s3)
}
    802066a4:	60a6                	ld	ra,72(sp)
    802066a6:	6406                	ld	s0,64(sp)
    802066a8:	74e2                	ld	s1,56(sp)
    802066aa:	7942                	ld	s2,48(sp)
    802066ac:	79a2                	ld	s3,40(sp)
    802066ae:	7a02                	ld	s4,32(sp)
    802066b0:	6ae2                	ld	s5,24(sp)
    802066b2:	6161                	addi	sp,sp,80
    802066b4:	8082                	ret

00000000802066b6 <etrunc>:
{
    802066b6:	7179                	addi	sp,sp,-48
    802066b8:	f406                	sd	ra,40(sp)
    802066ba:	f022                	sd	s0,32(sp)
    802066bc:	ec26                	sd	s1,24(sp)
    802066be:	e052                	sd	s4,0(sp)
    802066c0:	1800                	addi	s0,sp,48
    802066c2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802066c4:	10452483          	lw	s1,260(a0)
    802066c8:	ffe4871b          	addiw	a4,s1,-2
    802066cc:	100007b7          	lui	a5,0x10000
    802066d0:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802066d2:	02e7ea63          	bltu	a5,a4,80206706 <etrunc+0x50>
    802066d6:	e84a                	sd	s2,16(sp)
    802066d8:	e44e                	sd	s3,8(sp)
    802066da:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802066dc:	0004891b          	sext.w	s2,s1
    802066e0:	8526                	mv	a0,s1
    802066e2:	fffff097          	auipc	ra,0xfffff
    802066e6:	e7c080e7          	jalr	-388(ra) # 8020555e <read_fat>
    802066ea:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    802066ee:	4581                	li	a1,0
    802066f0:	854a                	mv	a0,s2
    802066f2:	fffff097          	auipc	ra,0xfffff
    802066f6:	022080e7          	jalr	34(ra) # 80205714 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802066fa:	ffe4879b          	addiw	a5,s1,-2
    802066fe:	fcf9ffe3          	bgeu	s3,a5,802066dc <etrunc+0x26>
    80206702:	6942                	ld	s2,16(sp)
    80206704:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80206706:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020670a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020670e:	4785                	li	a5,1
    80206710:	10fa0aa3          	sb	a5,277(s4)
}
    80206714:	70a2                	ld	ra,40(sp)
    80206716:	7402                	ld	s0,32(sp)
    80206718:	64e2                	ld	s1,24(sp)
    8020671a:	6a02                	ld	s4,0(sp)
    8020671c:	6145                	addi	sp,sp,48
    8020671e:	8082                	ret

0000000080206720 <elock>:
{
    80206720:	1141                	addi	sp,sp,-16
    80206722:	e406                	sd	ra,8(sp)
    80206724:	e022                	sd	s0,0(sp)
    80206726:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80206728:	cd19                	beqz	a0,80206746 <elock+0x26>
    8020672a:	11852783          	lw	a5,280(a0)
    8020672e:	00f05c63          	blez	a5,80206746 <elock+0x26>
    acquiresleep(&entry->lock);
    80206732:	13850513          	addi	a0,a0,312
    80206736:	ffffd097          	auipc	ra,0xffffd
    8020673a:	2cc080e7          	jalr	716(ra) # 80203a02 <acquiresleep>
}
    8020673e:	60a2                	ld	ra,8(sp)
    80206740:	6402                	ld	s0,0(sp)
    80206742:	0141                	addi	sp,sp,16
    80206744:	8082                	ret
        panic("elock");
    80206746:	00003517          	auipc	a0,0x3
    8020674a:	51250513          	addi	a0,a0,1298 # 80209c58 <etext+0xc58>
    8020674e:	ffffa097          	auipc	ra,0xffffa
    80206752:	9f6080e7          	jalr	-1546(ra) # 80200144 <panic>

0000000080206756 <eunlock>:
{
    80206756:	1101                	addi	sp,sp,-32
    80206758:	ec06                	sd	ra,24(sp)
    8020675a:	e822                	sd	s0,16(sp)
    8020675c:	e426                	sd	s1,8(sp)
    8020675e:	e04a                	sd	s2,0(sp)
    80206760:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80206762:	c90d                	beqz	a0,80206794 <eunlock+0x3e>
    80206764:	84aa                	mv	s1,a0
    80206766:	13850913          	addi	s2,a0,312
    8020676a:	854a                	mv	a0,s2
    8020676c:	ffffd097          	auipc	ra,0xffffd
    80206770:	330080e7          	jalr	816(ra) # 80203a9c <holdingsleep>
    80206774:	c105                	beqz	a0,80206794 <eunlock+0x3e>
    80206776:	1184a783          	lw	a5,280(s1)
    8020677a:	00f05d63          	blez	a5,80206794 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020677e:	854a                	mv	a0,s2
    80206780:	ffffd097          	auipc	ra,0xffffd
    80206784:	2d8080e7          	jalr	728(ra) # 80203a58 <releasesleep>
}
    80206788:	60e2                	ld	ra,24(sp)
    8020678a:	6442                	ld	s0,16(sp)
    8020678c:	64a2                	ld	s1,8(sp)
    8020678e:	6902                	ld	s2,0(sp)
    80206790:	6105                	addi	sp,sp,32
    80206792:	8082                	ret
        panic("eunlock");
    80206794:	00003517          	auipc	a0,0x3
    80206798:	4cc50513          	addi	a0,a0,1228 # 80209c60 <etext+0xc60>
    8020679c:	ffffa097          	auipc	ra,0xffffa
    802067a0:	9a8080e7          	jalr	-1624(ra) # 80200144 <panic>

00000000802067a4 <eput>:
{
    802067a4:	1101                	addi	sp,sp,-32
    802067a6:	ec06                	sd	ra,24(sp)
    802067a8:	e822                	sd	s0,16(sp)
    802067aa:	e426                	sd	s1,8(sp)
    802067ac:	1000                	addi	s0,sp,32
    802067ae:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802067b0:	0001b517          	auipc	a0,0x1b
    802067b4:	e0850513          	addi	a0,a0,-504 # 802215b8 <ecache>
    802067b8:	ffffa097          	auipc	ra,0xffffa
    802067bc:	f36080e7          	jalr	-202(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802067c0:	0001b797          	auipc	a5,0x1b
    802067c4:	c9078793          	addi	a5,a5,-880 # 80221450 <root>
    802067c8:	00f48a63          	beq	s1,a5,802067dc <eput+0x38>
    802067cc:	11649783          	lh	a5,278(s1)
    802067d0:	c791                	beqz	a5,802067dc <eput+0x38>
    802067d2:	1184a703          	lw	a4,280(s1)
    802067d6:	4785                	li	a5,1
    802067d8:	02f70463          	beq	a4,a5,80206800 <eput+0x5c>
    entry->ref--;
    802067dc:	1184a783          	lw	a5,280(s1)
    802067e0:	37fd                	addiw	a5,a5,-1
    802067e2:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    802067e6:	0001b517          	auipc	a0,0x1b
    802067ea:	dd250513          	addi	a0,a0,-558 # 802215b8 <ecache>
    802067ee:	ffffa097          	auipc	ra,0xffffa
    802067f2:	f54080e7          	jalr	-172(ra) # 80200742 <release>
}
    802067f6:	60e2                	ld	ra,24(sp)
    802067f8:	6442                	ld	s0,16(sp)
    802067fa:	64a2                	ld	s1,8(sp)
    802067fc:	6105                	addi	sp,sp,32
    802067fe:	8082                	ret
    80206800:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80206802:	13848913          	addi	s2,s1,312
    80206806:	854a                	mv	a0,s2
    80206808:	ffffd097          	auipc	ra,0xffffd
    8020680c:	1fa080e7          	jalr	506(ra) # 80203a02 <acquiresleep>
        entry->next->prev = entry->prev;
    80206810:	1284b703          	ld	a4,296(s1)
    80206814:	1304b783          	ld	a5,304(s1)
    80206818:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020681c:	1284b703          	ld	a4,296(s1)
    80206820:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80206824:	0001b797          	auipc	a5,0x1b
    80206828:	c0478793          	addi	a5,a5,-1020 # 80221428 <fat>
    8020682c:	1507b703          	ld	a4,336(a5)
    80206830:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80206834:	0001b697          	auipc	a3,0x1b
    80206838:	c1c68693          	addi	a3,a3,-996 # 80221450 <root>
    8020683c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80206840:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80206844:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80206848:	0001b517          	auipc	a0,0x1b
    8020684c:	d7050513          	addi	a0,a0,-656 # 802215b8 <ecache>
    80206850:	ffffa097          	auipc	ra,0xffffa
    80206854:	ef2080e7          	jalr	-270(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80206858:	11649703          	lh	a4,278(s1)
    8020685c:	57fd                	li	a5,-1
    8020685e:	06f70463          	beq	a4,a5,802068c6 <eput+0x122>
            elock(entry->parent);
    80206862:	1204b503          	ld	a0,288(s1)
    80206866:	00000097          	auipc	ra,0x0
    8020686a:	eba080e7          	jalr	-326(ra) # 80206720 <elock>
            eupdate(entry);
    8020686e:	8526                	mv	a0,s1
    80206870:	00000097          	auipc	ra,0x0
    80206874:	c96080e7          	jalr	-874(ra) # 80206506 <eupdate>
            eunlock(entry->parent);
    80206878:	1204b503          	ld	a0,288(s1)
    8020687c:	00000097          	auipc	ra,0x0
    80206880:	eda080e7          	jalr	-294(ra) # 80206756 <eunlock>
        releasesleep(&entry->lock);
    80206884:	854a                	mv	a0,s2
    80206886:	ffffd097          	auipc	ra,0xffffd
    8020688a:	1d2080e7          	jalr	466(ra) # 80203a58 <releasesleep>
        struct dirent *eparent = entry->parent;
    8020688e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80206892:	0001b517          	auipc	a0,0x1b
    80206896:	d2650513          	addi	a0,a0,-730 # 802215b8 <ecache>
    8020689a:	ffffa097          	auipc	ra,0xffffa
    8020689e:	e54080e7          	jalr	-428(ra) # 802006ee <acquire>
        entry->ref--;
    802068a2:	1184a783          	lw	a5,280(s1)
    802068a6:	37fd                	addiw	a5,a5,-1
    802068a8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802068ac:	0001b517          	auipc	a0,0x1b
    802068b0:	d0c50513          	addi	a0,a0,-756 # 802215b8 <ecache>
    802068b4:	ffffa097          	auipc	ra,0xffffa
    802068b8:	e8e080e7          	jalr	-370(ra) # 80200742 <release>
        if (entry->ref == 0) {
    802068bc:	1184a783          	lw	a5,280(s1)
    802068c0:	cb89                	beqz	a5,802068d2 <eput+0x12e>
    802068c2:	6902                	ld	s2,0(sp)
    802068c4:	bf0d                	j	802067f6 <eput+0x52>
            etrunc(entry);
    802068c6:	8526                	mv	a0,s1
    802068c8:	00000097          	auipc	ra,0x0
    802068cc:	dee080e7          	jalr	-530(ra) # 802066b6 <etrunc>
    802068d0:	bf55                	j	80206884 <eput+0xe0>
            eput(eparent);
    802068d2:	854a                	mv	a0,s2
    802068d4:	00000097          	auipc	ra,0x0
    802068d8:	ed0080e7          	jalr	-304(ra) # 802067a4 <eput>
    802068dc:	6902                	ld	s2,0(sp)
    802068de:	bf21                	j	802067f6 <eput+0x52>

00000000802068e0 <estat>:
{
    802068e0:	1101                	addi	sp,sp,-32
    802068e2:	ec06                	sd	ra,24(sp)
    802068e4:	e822                	sd	s0,16(sp)
    802068e6:	e426                	sd	s1,8(sp)
    802068e8:	e04a                	sd	s2,0(sp)
    802068ea:	1000                	addi	s0,sp,32
    802068ec:	892a                	mv	s2,a0
    802068ee:	84ae                	mv	s1,a1
    strncpy(st->name, de->filename, STAT_MAX_NAME);
    802068f0:	02000613          	li	a2,32
    802068f4:	85aa                	mv	a1,a0
    802068f6:	8526                	mv	a0,s1
    802068f8:	ffffa097          	auipc	ra,0xffffa
    802068fc:	fa0080e7          	jalr	-96(ra) # 80200898 <strncpy>
    st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80206900:	10094783          	lbu	a5,256(s2)
    80206904:	8bc1                	andi	a5,a5,16
    80206906:	0017b793          	seqz	a5,a5
    8020690a:	0785                	addi	a5,a5,1
    8020690c:	02f49423          	sh	a5,40(s1)
    st->dev = de->dev;
    80206910:	11494783          	lbu	a5,276(s2)
    80206914:	d0dc                	sw	a5,36(s1)
    st->size = de->file_size;
    80206916:	10896783          	lwu	a5,264(s2)
    8020691a:	f89c                	sd	a5,48(s1)
}
    8020691c:	60e2                	ld	ra,24(sp)
    8020691e:	6442                	ld	s0,16(sp)
    80206920:	64a2                	ld	s1,8(sp)
    80206922:	6902                	ld	s2,0(sp)
    80206924:	6105                	addi	sp,sp,32
    80206926:	8082                	ret

0000000080206928 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80206928:	7119                	addi	sp,sp,-128
    8020692a:	fc86                	sd	ra,120(sp)
    8020692c:	f8a2                	sd	s0,112(sp)
    8020692e:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206930:	10054783          	lbu	a5,256(a0)
    80206934:	8bc1                	andi	a5,a5,16
    80206936:	cf8d                	beqz	a5,80206970 <enext+0x48>
    80206938:	f4a6                	sd	s1,104(sp)
    8020693a:	f0ca                	sd	s2,96(sp)
    8020693c:	ecce                	sd	s3,88(sp)
    8020693e:	e4d6                	sd	s5,72(sp)
    80206940:	892a                	mv	s2,a0
    80206942:	89ae                	mv	s3,a1
    80206944:	84b2                	mv	s1,a2
    80206946:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80206948:	11659783          	lh	a5,278(a1)
    8020694c:	e3b9                	bnez	a5,80206992 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    8020694e:	01f67793          	andi	a5,a2,31
    80206952:	efa9                	bnez	a5,802069ac <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80206954:	11651703          	lh	a4,278(a0)
    80206958:	4785                	li	a5,1
    8020695a:	557d                	li	a0,-1
    8020695c:	06f70563          	beq	a4,a5,802069c6 <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80206960:	74a6                	ld	s1,104(sp)
    80206962:	7906                	ld	s2,96(sp)
    80206964:	69e6                	ld	s3,88(sp)
    80206966:	6aa6                	ld	s5,72(sp)
    80206968:	70e6                	ld	ra,120(sp)
    8020696a:	7446                	ld	s0,112(sp)
    8020696c:	6109                	addi	sp,sp,128
    8020696e:	8082                	ret
    80206970:	f4a6                	sd	s1,104(sp)
    80206972:	f0ca                	sd	s2,96(sp)
    80206974:	ecce                	sd	s3,88(sp)
    80206976:	e8d2                	sd	s4,80(sp)
    80206978:	e4d6                	sd	s5,72(sp)
    8020697a:	e0da                	sd	s6,64(sp)
    8020697c:	fc5e                	sd	s7,56(sp)
    8020697e:	f862                	sd	s8,48(sp)
    80206980:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80206982:	00003517          	auipc	a0,0x3
    80206986:	2e650513          	addi	a0,a0,742 # 80209c68 <etext+0xc68>
    8020698a:	ffff9097          	auipc	ra,0xffff9
    8020698e:	7ba080e7          	jalr	1978(ra) # 80200144 <panic>
    80206992:	e8d2                	sd	s4,80(sp)
    80206994:	e0da                	sd	s6,64(sp)
    80206996:	fc5e                	sd	s7,56(sp)
    80206998:	f862                	sd	s8,48(sp)
    8020699a:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    8020699c:	00003517          	auipc	a0,0x3
    802069a0:	2dc50513          	addi	a0,a0,732 # 80209c78 <etext+0xc78>
    802069a4:	ffff9097          	auipc	ra,0xffff9
    802069a8:	7a0080e7          	jalr	1952(ra) # 80200144 <panic>
    802069ac:	e8d2                	sd	s4,80(sp)
    802069ae:	e0da                	sd	s6,64(sp)
    802069b0:	fc5e                	sd	s7,56(sp)
    802069b2:	f862                	sd	s8,48(sp)
    802069b4:	f466                	sd	s9,40(sp)
        panic("enext not align");
    802069b6:	00003517          	auipc	a0,0x3
    802069ba:	2d250513          	addi	a0,a0,722 # 80209c88 <etext+0xc88>
    802069be:	ffff9097          	auipc	ra,0xffff9
    802069c2:	786080e7          	jalr	1926(ra) # 80200144 <panic>
    802069c6:	e8d2                	sd	s4,80(sp)
    802069c8:	e0da                	sd	s6,64(sp)
    802069ca:	fc5e                	sd	s7,56(sp)
    802069cc:	f862                	sd	s8,48(sp)
    802069ce:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802069d0:	10000613          	li	a2,256
    802069d4:	4581                	li	a1,0
    802069d6:	854e                	mv	a0,s3
    802069d8:	ffffa097          	auipc	ra,0xffffa
    802069dc:	db2080e7          	jalr	-590(ra) # 8020078a <memset>
    int cnt = 0;
    802069e0:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802069e2:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802069e4:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802069e8:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    802069ec:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802069ee:	a825                	j	80206a26 <enext+0xfe>
            cnt++;
    802069f0:	2b05                	addiw	s6,s6,1
            continue;
    802069f2:	a805                	j	80206a22 <enext+0xfa>
            *count = cnt;
    802069f4:	016aa023          	sw	s6,0(s5)
            return 0;
    802069f8:	4501                	li	a0,0
    802069fa:	6a46                	ld	s4,80(sp)
    802069fc:	6b06                	ld	s6,64(sp)
    802069fe:	7be2                	ld	s7,56(sp)
    80206a00:	7c42                	ld	s8,48(sp)
    80206a02:	7ca2                	ld	s9,40(sp)
    80206a04:	bfb1                	j	80206960 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80206a06:	fff7079b          	addiw	a5,a4,-1
    80206a0a:	0017951b          	slliw	a0,a5,0x1
    80206a0e:	9d3d                	addw	a0,a0,a5
    80206a10:	0025151b          	slliw	a0,a0,0x2
    80206a14:	9d3d                	addw	a0,a0,a5
    80206a16:	85d2                	mv	a1,s4
    80206a18:	954e                	add	a0,a0,s3
    80206a1a:	fffff097          	auipc	ra,0xfffff
    80206a1e:	11a080e7          	jalr	282(ra) # 80205b34 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206a22:	0204849b          	addiw	s1,s1,32
    80206a26:	4601                	li	a2,0
    80206a28:	85a6                	mv	a1,s1
    80206a2a:	854a                	mv	a0,s2
    80206a2c:	fffff097          	auipc	ra,0xfffff
    80206a30:	d68080e7          	jalr	-664(ra) # 80205794 <reloc_clus>
    80206a34:	0b750363          	beq	a0,s7,80206ada <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206a38:	02000793          	li	a5,32
    80206a3c:	0005071b          	sext.w	a4,a0
    80206a40:	86d2                	mv	a3,s4
    80206a42:	4601                	li	a2,0
    80206a44:	4581                	li	a1,0
    80206a46:	10c92503          	lw	a0,268(s2)
    80206a4a:	fffff097          	auipc	ra,0xfffff
    80206a4e:	e5a080e7          	jalr	-422(ra) # 802058a4 <rw_clus>
    80206a52:	2501                	sext.w	a0,a0
    80206a54:	02000793          	li	a5,32
    80206a58:	08f51763          	bne	a0,a5,80206ae6 <enext+0x1be>
    80206a5c:	f8044783          	lbu	a5,-128(s0)
    80206a60:	cbd1                	beqz	a5,80206af4 <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80206a62:	f98787e3          	beq	a5,s8,802069f0 <enext+0xc8>
        } else if (cnt) {
    80206a66:	f80b17e3          	bnez	s6,802069f4 <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80206a6a:	f8b44703          	lbu	a4,-117(s0)
    80206a6e:	01971d63          	bne	a4,s9,80206a88 <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80206a72:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80206a76:	0407f793          	andi	a5,a5,64
    80206a7a:	d7d1                	beqz	a5,80206a06 <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80206a7c:	0017079b          	addiw	a5,a4,1
    80206a80:	00faa023          	sw	a5,0(s5)
                count = 0;
    80206a84:	4a81                	li	s5,0
    80206a86:	b741                	j	80206a06 <enext+0xde>
            if (count) {
    80206a88:	000a8c63          	beqz	s5,80206aa0 <enext+0x178>
                *count = 1;
    80206a8c:	4785                	li	a5,1
    80206a8e:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80206a92:	f8040593          	addi	a1,s0,-128
    80206a96:	854e                	mv	a0,s3
    80206a98:	fffff097          	auipc	ra,0xfffff
    80206a9c:	09c080e7          	jalr	156(ra) # 80205b34 <read_entry_name>
    entry->attribute = d->sne.attr;
    80206aa0:	f8b44783          	lbu	a5,-117(s0)
    80206aa4:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80206aa8:	f9445783          	lhu	a5,-108(s0)
    80206aac:	0107979b          	slliw	a5,a5,0x10
    80206ab0:	f9a45703          	lhu	a4,-102(s0)
    80206ab4:	8fd9                	or	a5,a5,a4
    80206ab6:	2781                	sext.w	a5,a5
    80206ab8:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80206abc:	f9c42703          	lw	a4,-100(s0)
    80206ac0:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80206ac4:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80206ac8:	1009a823          	sw	zero,272(s3)
            return 1;
    80206acc:	4505                	li	a0,1
}
    80206ace:	6a46                	ld	s4,80(sp)
    80206ad0:	6b06                	ld	s6,64(sp)
    80206ad2:	7be2                	ld	s7,56(sp)
    80206ad4:	7c42                	ld	s8,48(sp)
    80206ad6:	7ca2                	ld	s9,40(sp)
    80206ad8:	b561                	j	80206960 <enext+0x38>
    80206ada:	6a46                	ld	s4,80(sp)
    80206adc:	6b06                	ld	s6,64(sp)
    80206ade:	7be2                	ld	s7,56(sp)
    80206ae0:	7c42                	ld	s8,48(sp)
    80206ae2:	7ca2                	ld	s9,40(sp)
    80206ae4:	bdb5                	j	80206960 <enext+0x38>
            return -1;
    80206ae6:	557d                	li	a0,-1
    80206ae8:	6a46                	ld	s4,80(sp)
    80206aea:	6b06                	ld	s6,64(sp)
    80206aec:	7be2                	ld	s7,56(sp)
    80206aee:	7c42                	ld	s8,48(sp)
    80206af0:	7ca2                	ld	s9,40(sp)
    80206af2:	b5bd                	j	80206960 <enext+0x38>
    80206af4:	557d                	li	a0,-1
    80206af6:	6a46                	ld	s4,80(sp)
    80206af8:	6b06                	ld	s6,64(sp)
    80206afa:	7be2                	ld	s7,56(sp)
    80206afc:	7c42                	ld	s8,48(sp)
    80206afe:	7ca2                	ld	s9,40(sp)
    80206b00:	b585                	j	80206960 <enext+0x38>

0000000080206b02 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80206b02:	711d                	addi	sp,sp,-96
    80206b04:	ec86                	sd	ra,88(sp)
    80206b06:	e8a2                	sd	s0,80(sp)
    80206b08:	e4a6                	sd	s1,72(sp)
    80206b0a:	e0ca                	sd	s2,64(sp)
    80206b0c:	fc4e                	sd	s3,56(sp)
    80206b0e:	f456                	sd	s5,40(sp)
    80206b10:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206b12:	10054783          	lbu	a5,256(a0)
    80206b16:	8bc1                	andi	a5,a5,16
    80206b18:	cbb1                	beqz	a5,80206b6c <dirlookup+0x6a>
    80206b1a:	84aa                	mv	s1,a0
    80206b1c:	89ae                	mv	s3,a1
    80206b1e:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80206b20:	0ff00613          	li	a2,255
    80206b24:	00003597          	auipc	a1,0x3
    80206b28:	18c58593          	addi	a1,a1,396 # 80209cb0 <etext+0xcb0>
    80206b2c:	854e                	mv	a0,s3
    80206b2e:	ffffa097          	auipc	ra,0xffffa
    80206b32:	d34080e7          	jalr	-716(ra) # 80200862 <strncmp>
    80206b36:	c531                	beqz	a0,80206b82 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80206b38:	0ff00613          	li	a2,255
    80206b3c:	00003597          	auipc	a1,0x3
    80206b40:	17c58593          	addi	a1,a1,380 # 80209cb8 <etext+0xcb8>
    80206b44:	854e                	mv	a0,s3
    80206b46:	ffffa097          	auipc	ra,0xffffa
    80206b4a:	d1c080e7          	jalr	-740(ra) # 80200862 <strncmp>
    80206b4e:	e125                	bnez	a0,80206bae <dirlookup+0xac>
        if (dp == &root) {
    80206b50:	0001b797          	auipc	a5,0x1b
    80206b54:	90078793          	addi	a5,a5,-1792 # 80221450 <root>
    80206b58:	04f48463          	beq	s1,a5,80206ba0 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80206b5c:	1204b503          	ld	a0,288(s1)
    80206b60:	00000097          	auipc	ra,0x0
    80206b64:	962080e7          	jalr	-1694(ra) # 802064c2 <edup>
    80206b68:	892a                	mv	s2,a0
    80206b6a:	a015                	j	80206b8e <dirlookup+0x8c>
    80206b6c:	f852                	sd	s4,48(sp)
    80206b6e:	f05a                	sd	s6,32(sp)
    80206b70:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80206b72:	00003517          	auipc	a0,0x3
    80206b76:	12650513          	addi	a0,a0,294 # 80209c98 <etext+0xc98>
    80206b7a:	ffff9097          	auipc	ra,0xffff9
    80206b7e:	5ca080e7          	jalr	1482(ra) # 80200144 <panic>
        return edup(dp);
    80206b82:	8526                	mv	a0,s1
    80206b84:	00000097          	auipc	ra,0x0
    80206b88:	93e080e7          	jalr	-1730(ra) # 802064c2 <edup>
    80206b8c:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80206b8e:	854a                	mv	a0,s2
    80206b90:	60e6                	ld	ra,88(sp)
    80206b92:	6446                	ld	s0,80(sp)
    80206b94:	64a6                	ld	s1,72(sp)
    80206b96:	6906                	ld	s2,64(sp)
    80206b98:	79e2                	ld	s3,56(sp)
    80206b9a:	7aa2                	ld	s5,40(sp)
    80206b9c:	6125                	addi	sp,sp,96
    80206b9e:	8082                	ret
            return edup(&root);
    80206ba0:	853e                	mv	a0,a5
    80206ba2:	00000097          	auipc	ra,0x0
    80206ba6:	920080e7          	jalr	-1760(ra) # 802064c2 <edup>
    80206baa:	892a                	mv	s2,a0
    80206bac:	b7cd                	j	80206b8e <dirlookup+0x8c>
    if (dp->valid != 1) {
    80206bae:	11649703          	lh	a4,278(s1)
    80206bb2:	4785                	li	a5,1
        return NULL;
    80206bb4:	4901                	li	s2,0
    if (dp->valid != 1) {
    80206bb6:	fcf71ce3          	bne	a4,a5,80206b8e <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80206bba:	85ce                	mv	a1,s3
    80206bbc:	8526                	mv	a0,s1
    80206bbe:	fffff097          	auipc	ra,0xfffff
    80206bc2:	e60080e7          	jalr	-416(ra) # 80205a1e <eget>
    80206bc6:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80206bc8:	11651703          	lh	a4,278(a0)
    80206bcc:	4785                	li	a5,1
    80206bce:	fcf700e3          	beq	a4,a5,80206b8e <dirlookup+0x8c>
    80206bd2:	f852                	sd	s4,48(sp)
    80206bd4:	f05a                	sd	s6,32(sp)
    80206bd6:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80206bd8:	854e                	mv	a0,s3
    80206bda:	ffffa097          	auipc	ra,0xffffa
    80206bde:	d2c080e7          	jalr	-724(ra) # 80200906 <strlen>
    int count = 0;
    80206be2:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80206be6:	4601                	li	a2,0
    80206be8:	4581                	li	a1,0
    80206bea:	8526                	mv	a0,s1
    80206bec:	fffff097          	auipc	ra,0xfffff
    80206bf0:	ba8080e7          	jalr	-1112(ra) # 80205794 <reloc_clus>
    uint off = 0;
    80206bf4:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80206bf6:	fac40b93          	addi	s7,s0,-84
    80206bfa:	5b7d                	li	s6,-1
    80206bfc:	86de                	mv	a3,s7
    80206bfe:	8652                	mv	a2,s4
    80206c00:	85ca                	mv	a1,s2
    80206c02:	8526                	mv	a0,s1
    80206c04:	00000097          	auipc	ra,0x0
    80206c08:	d24080e7          	jalr	-732(ra) # 80206928 <enext>
    80206c0c:	05650263          	beq	a0,s6,80206c50 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80206c10:	0ff00613          	li	a2,255
    80206c14:	85ca                	mv	a1,s2
    80206c16:	854e                	mv	a0,s3
    80206c18:	ffffa097          	auipc	ra,0xffffa
    80206c1c:	c4a080e7          	jalr	-950(ra) # 80200862 <strncmp>
    80206c20:	c901                	beqz	a0,80206c30 <dirlookup+0x12e>
        off += count << 5;
    80206c22:	fac42783          	lw	a5,-84(s0)
    80206c26:	0057979b          	slliw	a5,a5,0x5
    80206c2a:	01478a3b          	addw	s4,a5,s4
    80206c2e:	b7f9                	j	80206bfc <dirlookup+0xfa>
            ep->parent = edup(dp);
    80206c30:	8526                	mv	a0,s1
    80206c32:	00000097          	auipc	ra,0x0
    80206c36:	890080e7          	jalr	-1904(ra) # 802064c2 <edup>
    80206c3a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80206c3e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80206c42:	4785                	li	a5,1
    80206c44:	10f91b23          	sh	a5,278(s2)
            return ep;
    80206c48:	7a42                	ld	s4,48(sp)
    80206c4a:	7b02                	ld	s6,32(sp)
    80206c4c:	6be2                	ld	s7,24(sp)
    80206c4e:	b781                	j	80206b8e <dirlookup+0x8c>
    if (poff) {
    80206c50:	000a8463          	beqz	s5,80206c58 <dirlookup+0x156>
        *poff = off;
    80206c54:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80206c58:	854a                	mv	a0,s2
    80206c5a:	00000097          	auipc	ra,0x0
    80206c5e:	b4a080e7          	jalr	-1206(ra) # 802067a4 <eput>
    return NULL;
    80206c62:	4901                	li	s2,0
    80206c64:	7a42                	ld	s4,48(sp)
    80206c66:	7b02                	ld	s6,32(sp)
    80206c68:	6be2                	ld	s7,24(sp)
    80206c6a:	b715                	j	80206b8e <dirlookup+0x8c>

0000000080206c6c <ealloc>:
{
    80206c6c:	715d                	addi	sp,sp,-80
    80206c6e:	e486                	sd	ra,72(sp)
    80206c70:	e0a2                	sd	s0,64(sp)
    80206c72:	f84a                	sd	s2,48(sp)
    80206c74:	0880                	addi	s0,sp,80
    80206c76:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80206c78:	10054783          	lbu	a5,256(a0)
    80206c7c:	8bc1                	andi	a5,a5,16
    80206c7e:	cba1                	beqz	a5,80206cce <ealloc+0x62>
    80206c80:	fc26                	sd	s1,56(sp)
    80206c82:	f052                	sd	s4,32(sp)
    80206c84:	852e                	mv	a0,a1
    80206c86:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206c88:	11691703          	lh	a4,278(s2)
    80206c8c:	4785                	li	a5,1
        return NULL;
    80206c8e:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206c90:	02f71763          	bne	a4,a5,80206cbe <ealloc+0x52>
    80206c94:	f44e                	sd	s3,40(sp)
    80206c96:	fffff097          	auipc	ra,0xfffff
    80206c9a:	392080e7          	jalr	914(ra) # 80206028 <formatname>
    80206c9e:	89aa                	mv	s3,a0
    80206ca0:	10050c63          	beqz	a0,80206db8 <ealloc+0x14c>
    uint off = 0;
    80206ca4:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80206ca8:	fbc40613          	addi	a2,s0,-68
    80206cac:	85aa                	mv	a1,a0
    80206cae:	854a                	mv	a0,s2
    80206cb0:	00000097          	auipc	ra,0x0
    80206cb4:	e52080e7          	jalr	-430(ra) # 80206b02 <dirlookup>
    80206cb8:	84aa                	mv	s1,a0
    80206cba:	c515                	beqz	a0,80206ce6 <ealloc+0x7a>
    80206cbc:	79a2                	ld	s3,40(sp)
}
    80206cbe:	8526                	mv	a0,s1
    80206cc0:	74e2                	ld	s1,56(sp)
    80206cc2:	7a02                	ld	s4,32(sp)
    80206cc4:	60a6                	ld	ra,72(sp)
    80206cc6:	6406                	ld	s0,64(sp)
    80206cc8:	7942                	ld	s2,48(sp)
    80206cca:	6161                	addi	sp,sp,80
    80206ccc:	8082                	ret
    80206cce:	fc26                	sd	s1,56(sp)
    80206cd0:	f44e                	sd	s3,40(sp)
    80206cd2:	f052                	sd	s4,32(sp)
    80206cd4:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80206cd6:	00003517          	auipc	a0,0x3
    80206cda:	fea50513          	addi	a0,a0,-22 # 80209cc0 <etext+0xcc0>
    80206cde:	ffff9097          	auipc	ra,0xffff9
    80206ce2:	466080e7          	jalr	1126(ra) # 80200144 <panic>
    80206ce6:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80206ce8:	85ce                	mv	a1,s3
    80206cea:	854a                	mv	a0,s2
    80206cec:	fffff097          	auipc	ra,0xfffff
    80206cf0:	d32080e7          	jalr	-718(ra) # 80205a1e <eget>
    80206cf4:	84aa                	mv	s1,a0
    elock(ep);
    80206cf6:	00000097          	auipc	ra,0x0
    80206cfa:	a2a080e7          	jalr	-1494(ra) # 80206720 <elock>
    ep->attribute = attr;
    80206cfe:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80206d02:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80206d06:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80206d0a:	854a                	mv	a0,s2
    80206d0c:	fffff097          	auipc	ra,0xfffff
    80206d10:	7b6080e7          	jalr	1974(ra) # 802064c2 <edup>
    80206d14:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80206d18:	fbc42a83          	lw	s5,-68(s0)
    80206d1c:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80206d20:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80206d24:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80206d28:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80206d2c:	0ff00613          	li	a2,255
    80206d30:	85ce                	mv	a1,s3
    80206d32:	8526                	mv	a0,s1
    80206d34:	ffffa097          	auipc	ra,0xffffa
    80206d38:	b64080e7          	jalr	-1180(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80206d3c:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80206d40:	47c1                	li	a5,16
    80206d42:	02fa0a63          	beq	s4,a5,80206d76 <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80206d46:	1004c783          	lbu	a5,256(s1)
    80206d4a:	0207e793          	ori	a5,a5,32
    80206d4e:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80206d52:	8656                	mv	a2,s5
    80206d54:	85a6                	mv	a1,s1
    80206d56:	854a                	mv	a0,s2
    80206d58:	fffff097          	auipc	ra,0xfffff
    80206d5c:	390080e7          	jalr	912(ra) # 802060e8 <emake>
    ep->valid = 1;
    80206d60:	4785                	li	a5,1
    80206d62:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80206d66:	8526                	mv	a0,s1
    80206d68:	00000097          	auipc	ra,0x0
    80206d6c:	9ee080e7          	jalr	-1554(ra) # 80206756 <eunlock>
    return ep;
    80206d70:	79a2                	ld	s3,40(sp)
    80206d72:	6ae2                	ld	s5,24(sp)
    80206d74:	b7a9                	j	80206cbe <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80206d76:	1004c783          	lbu	a5,256(s1)
    80206d7a:	0107e793          	ori	a5,a5,16
    80206d7e:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80206d82:	11494503          	lbu	a0,276(s2)
    80206d86:	fffff097          	auipc	ra,0xfffff
    80206d8a:	84e080e7          	jalr	-1970(ra) # 802055d4 <alloc_clus>
    80206d8e:	2501                	sext.w	a0,a0
    80206d90:	10a4a223          	sw	a0,260(s1)
    80206d94:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80206d98:	4601                	li	a2,0
    80206d9a:	85a6                	mv	a1,s1
    80206d9c:	8526                	mv	a0,s1
    80206d9e:	fffff097          	auipc	ra,0xfffff
    80206da2:	34a080e7          	jalr	842(ra) # 802060e8 <emake>
        emake(ep, dp, 32);
    80206da6:	02000613          	li	a2,32
    80206daa:	85ca                	mv	a1,s2
    80206dac:	8526                	mv	a0,s1
    80206dae:	fffff097          	auipc	ra,0xfffff
    80206db2:	33a080e7          	jalr	826(ra) # 802060e8 <emake>
    80206db6:	bf71                	j	80206d52 <ealloc+0xe6>
        return NULL;
    80206db8:	84aa                	mv	s1,a0
    80206dba:	79a2                	ld	s3,40(sp)
    80206dbc:	b709                	j	80206cbe <ealloc+0x52>

0000000080206dbe <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80206dbe:	715d                	addi	sp,sp,-80
    80206dc0:	e486                	sd	ra,72(sp)
    80206dc2:	e0a2                	sd	s0,64(sp)
    80206dc4:	fc26                	sd	s1,56(sp)
    80206dc6:	f44e                	sd	s3,40(sp)
    80206dc8:	ec56                	sd	s5,24(sp)
    80206dca:	e85a                	sd	s6,16(sp)
    80206dcc:	0880                	addi	s0,sp,80
    80206dce:	84aa                	mv	s1,a0
    80206dd0:	8b2e                	mv	s6,a1
    80206dd2:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80206dd4:	00054783          	lbu	a5,0(a0)
    80206dd8:	02f00713          	li	a4,47
    80206ddc:	02e78a63          	beq	a5,a4,80206e10 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80206de0:	4981                	li	s3,0
    } else if (*path != '\0') {
    80206de2:	c7a5                	beqz	a5,80206e4a <lookup_path+0x8c>
    80206de4:	f84a                	sd	s2,48(sp)
    80206de6:	f052                	sd	s4,32(sp)
    80206de8:	e45e                	sd	s7,8(sp)
    80206dea:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80206dec:	ffffb097          	auipc	ra,0xffffb
    80206df0:	ca2080e7          	jalr	-862(ra) # 80201a8e <myproc>
    80206df4:	15853503          	ld	a0,344(a0)
    80206df8:	fffff097          	auipc	ra,0xfffff
    80206dfc:	6ca080e7          	jalr	1738(ra) # 802064c2 <edup>
    80206e00:	89aa                	mv	s3,a0
    while (*path == '/') {
    80206e02:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80206e06:	0ff00b93          	li	s7,255
    80206e0a:	0ff00c13          	li	s8,255
    80206e0e:	a8f5                	j	80206f0a <lookup_path+0x14c>
    80206e10:	f84a                	sd	s2,48(sp)
    80206e12:	f052                	sd	s4,32(sp)
    80206e14:	e45e                	sd	s7,8(sp)
    80206e16:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80206e18:	0001a517          	auipc	a0,0x1a
    80206e1c:	63850513          	addi	a0,a0,1592 # 80221450 <root>
    80206e20:	fffff097          	auipc	ra,0xfffff
    80206e24:	6a2080e7          	jalr	1698(ra) # 802064c2 <edup>
    80206e28:	89aa                	mv	s3,a0
    80206e2a:	bfe1                	j	80206e02 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80206e2c:	854e                	mv	a0,s3
    80206e2e:	00000097          	auipc	ra,0x0
    80206e32:	928080e7          	jalr	-1752(ra) # 80206756 <eunlock>
            eput(entry);
    80206e36:	854e                	mv	a0,s3
    80206e38:	00000097          	auipc	ra,0x0
    80206e3c:	96c080e7          	jalr	-1684(ra) # 802067a4 <eput>
            return NULL;
    80206e40:	4981                	li	s3,0
    80206e42:	7942                	ld	s2,48(sp)
    80206e44:	7a02                	ld	s4,32(sp)
    80206e46:	6ba2                	ld	s7,8(sp)
    80206e48:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80206e4a:	854e                	mv	a0,s3
    80206e4c:	60a6                	ld	ra,72(sp)
    80206e4e:	6406                	ld	s0,64(sp)
    80206e50:	74e2                	ld	s1,56(sp)
    80206e52:	79a2                	ld	s3,40(sp)
    80206e54:	6ae2                	ld	s5,24(sp)
    80206e56:	6b42                	ld	s6,16(sp)
    80206e58:	6161                	addi	sp,sp,80
    80206e5a:	8082                	ret
            eunlock(entry);
    80206e5c:	854e                	mv	a0,s3
    80206e5e:	00000097          	auipc	ra,0x0
    80206e62:	8f8080e7          	jalr	-1800(ra) # 80206756 <eunlock>
            return entry;
    80206e66:	7942                	ld	s2,48(sp)
    80206e68:	7a02                	ld	s4,32(sp)
    80206e6a:	6ba2                	ld	s7,8(sp)
    80206e6c:	6c02                	ld	s8,0(sp)
    80206e6e:	bff1                	j	80206e4a <lookup_path+0x8c>
            eunlock(entry);
    80206e70:	854e                	mv	a0,s3
    80206e72:	00000097          	auipc	ra,0x0
    80206e76:	8e4080e7          	jalr	-1820(ra) # 80206756 <eunlock>
            eput(entry);
    80206e7a:	854e                	mv	a0,s3
    80206e7c:	00000097          	auipc	ra,0x0
    80206e80:	928080e7          	jalr	-1752(ra) # 802067a4 <eput>
            return NULL;
    80206e84:	89d2                	mv	s3,s4
    80206e86:	7942                	ld	s2,48(sp)
    80206e88:	7a02                	ld	s4,32(sp)
    80206e8a:	6ba2                	ld	s7,8(sp)
    80206e8c:	6c02                	ld	s8,0(sp)
    80206e8e:	bf75                	j	80206e4a <lookup_path+0x8c>
    int len = path - s;
    80206e90:	40b487b3          	sub	a5,s1,a1
    80206e94:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80206e96:	2781                	sext.w	a5,a5
    80206e98:	00fbd363          	bge	s7,a5,80206e9e <lookup_path+0xe0>
    80206e9c:	8662                	mv	a2,s8
    80206e9e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80206ea2:	97d6                	add	a5,a5,s5
    80206ea4:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80206ea8:	2601                	sext.w	a2,a2
    80206eaa:	8556                	mv	a0,s5
    80206eac:	ffffa097          	auipc	ra,0xffffa
    80206eb0:	93a080e7          	jalr	-1734(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80206eb4:	0004c783          	lbu	a5,0(s1)
    80206eb8:	01279763          	bne	a5,s2,80206ec6 <lookup_path+0x108>
        path++;
    80206ebc:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206ebe:	0004c783          	lbu	a5,0(s1)
    80206ec2:	ff278de3          	beq	a5,s2,80206ebc <lookup_path+0xfe>
        elock(entry);
    80206ec6:	854e                	mv	a0,s3
    80206ec8:	00000097          	auipc	ra,0x0
    80206ecc:	858080e7          	jalr	-1960(ra) # 80206720 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80206ed0:	1009c783          	lbu	a5,256(s3)
    80206ed4:	8bc1                	andi	a5,a5,16
    80206ed6:	dbb9                	beqz	a5,80206e2c <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80206ed8:	000b0563          	beqz	s6,80206ee2 <lookup_path+0x124>
    80206edc:	0004c783          	lbu	a5,0(s1)
    80206ee0:	dfb5                	beqz	a5,80206e5c <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80206ee2:	4601                	li	a2,0
    80206ee4:	85d6                	mv	a1,s5
    80206ee6:	854e                	mv	a0,s3
    80206ee8:	00000097          	auipc	ra,0x0
    80206eec:	c1a080e7          	jalr	-998(ra) # 80206b02 <dirlookup>
    80206ef0:	8a2a                	mv	s4,a0
    80206ef2:	dd3d                	beqz	a0,80206e70 <lookup_path+0xb2>
        eunlock(entry);
    80206ef4:	854e                	mv	a0,s3
    80206ef6:	00000097          	auipc	ra,0x0
    80206efa:	860080e7          	jalr	-1952(ra) # 80206756 <eunlock>
        eput(entry);
    80206efe:	854e                	mv	a0,s3
    80206f00:	00000097          	auipc	ra,0x0
    80206f04:	8a4080e7          	jalr	-1884(ra) # 802067a4 <eput>
        entry = next;
    80206f08:	89d2                	mv	s3,s4
    while (*path == '/') {
    80206f0a:	0004c783          	lbu	a5,0(s1)
    80206f0e:	05279463          	bne	a5,s2,80206f56 <lookup_path+0x198>
        path++;
    80206f12:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206f14:	0004c783          	lbu	a5,0(s1)
    80206f18:	ff278de3          	beq	a5,s2,80206f12 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80206f1c:	cb99                	beqz	a5,80206f32 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206f1e:	85a6                	mv	a1,s1
    80206f20:	f72788e3          	beq	a5,s2,80206e90 <lookup_path+0xd2>
    80206f24:	d7b5                	beqz	a5,80206e90 <lookup_path+0xd2>
        path++;
    80206f26:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80206f28:	0004c783          	lbu	a5,0(s1)
    80206f2c:	ff279ce3          	bne	a5,s2,80206f24 <lookup_path+0x166>
    80206f30:	b785                	j	80206e90 <lookup_path+0xd2>
    if (parent) {
    80206f32:	000b1763          	bnez	s6,80206f40 <lookup_path+0x182>
    80206f36:	7942                	ld	s2,48(sp)
    80206f38:	7a02                	ld	s4,32(sp)
    80206f3a:	6ba2                	ld	s7,8(sp)
    80206f3c:	6c02                	ld	s8,0(sp)
    80206f3e:	b731                	j	80206e4a <lookup_path+0x8c>
        eput(entry);
    80206f40:	854e                	mv	a0,s3
    80206f42:	00000097          	auipc	ra,0x0
    80206f46:	862080e7          	jalr	-1950(ra) # 802067a4 <eput>
        return NULL;
    80206f4a:	4981                	li	s3,0
    80206f4c:	7942                	ld	s2,48(sp)
    80206f4e:	7a02                	ld	s4,32(sp)
    80206f50:	6ba2                	ld	s7,8(sp)
    80206f52:	6c02                	ld	s8,0(sp)
    80206f54:	bddd                	j	80206e4a <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80206f56:	dff1                	beqz	a5,80206f32 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206f58:	0004c783          	lbu	a5,0(s1)
    80206f5c:	85a6                	mv	a1,s1
    80206f5e:	b7d9                	j	80206f24 <lookup_path+0x166>

0000000080206f60 <ename>:

struct dirent *ename(char *path)
{
    80206f60:	716d                	addi	sp,sp,-272
    80206f62:	e606                	sd	ra,264(sp)
    80206f64:	e222                	sd	s0,256(sp)
    80206f66:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80206f68:	ef040613          	addi	a2,s0,-272
    80206f6c:	4581                	li	a1,0
    80206f6e:	00000097          	auipc	ra,0x0
    80206f72:	e50080e7          	jalr	-432(ra) # 80206dbe <lookup_path>
}
    80206f76:	60b2                	ld	ra,264(sp)
    80206f78:	6412                	ld	s0,256(sp)
    80206f7a:	6151                	addi	sp,sp,272
    80206f7c:	8082                	ret

0000000080206f7e <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80206f7e:	1141                	addi	sp,sp,-16
    80206f80:	e406                	sd	ra,8(sp)
    80206f82:	e022                	sd	s0,0(sp)
    80206f84:	0800                	addi	s0,sp,16
    80206f86:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80206f88:	4585                	li	a1,1
    80206f8a:	00000097          	auipc	ra,0x0
    80206f8e:	e34080e7          	jalr	-460(ra) # 80206dbe <lookup_path>
}
    80206f92:	60a2                	ld	ra,8(sp)
    80206f94:	6402                	ld	s0,0(sp)
    80206f96:	0141                	addi	sp,sp,16
    80206f98:	8082                	ret

0000000080206f9a <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80206f9a:	1141                	addi	sp,sp,-16
    80206f9c:	e422                	sd	s0,8(sp)
    80206f9e:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80206fa0:	00fc37b7          	lui	a5,0xfc3
    80206fa4:	07ba                	slli	a5,a5,0xe
    80206fa6:	4705                	li	a4,1
    80206fa8:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80206faa:	00fc37b7          	lui	a5,0xfc3
    80206fae:	07ba                	slli	a5,a5,0xe
    80206fb0:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80206fb2:	6422                	ld	s0,8(sp)
    80206fb4:	0141                	addi	sp,sp,16
    80206fb6:	8082                	ret

0000000080206fb8 <plicinithart>:

void
plicinithart(void)
{
    80206fb8:	1141                	addi	sp,sp,-16
    80206fba:	e406                	sd	ra,8(sp)
    80206fbc:	e022                	sd	s0,0(sp)
    80206fbe:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206fc0:	ffffb097          	auipc	ra,0xffffb
    80206fc4:	aa2080e7          	jalr	-1374(ra) # 80201a62 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80206fc8:	0085171b          	slliw	a4,a0,0x8
    80206fcc:	01f867b7          	lui	a5,0x1f86
    80206fd0:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80206fd2:	07b6                	slli	a5,a5,0xd
    80206fd4:	97ba                	add	a5,a5,a4
    80206fd6:	40200713          	li	a4,1026
    80206fda:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80206fde:	00d5151b          	slliw	a0,a0,0xd
    80206fe2:	03f0c7b7          	lui	a5,0x3f0c
    80206fe6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206fea:	07b2                	slli	a5,a5,0xc
    80206fec:	97aa                	add	a5,a5,a0
    80206fee:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80206ff2:	60a2                	ld	ra,8(sp)
    80206ff4:	6402                	ld	s0,0(sp)
    80206ff6:	0141                	addi	sp,sp,16
    80206ff8:	8082                	ret

0000000080206ffa <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80206ffa:	1141                	addi	sp,sp,-16
    80206ffc:	e406                	sd	ra,8(sp)
    80206ffe:	e022                	sd	s0,0(sp)
    80207000:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207002:	ffffb097          	auipc	ra,0xffffb
    80207006:	a60080e7          	jalr	-1440(ra) # 80201a62 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    8020700a:	00d5151b          	slliw	a0,a0,0xd
    8020700e:	03f0c7b7          	lui	a5,0x3f0c
    80207012:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207016:	07b2                	slli	a5,a5,0xc
    80207018:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    8020701a:	43c8                	lw	a0,4(a5)
    8020701c:	60a2                	ld	ra,8(sp)
    8020701e:	6402                	ld	s0,0(sp)
    80207020:	0141                	addi	sp,sp,16
    80207022:	8082                	ret

0000000080207024 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80207024:	1101                	addi	sp,sp,-32
    80207026:	ec06                	sd	ra,24(sp)
    80207028:	e822                	sd	s0,16(sp)
    8020702a:	e426                	sd	s1,8(sp)
    8020702c:	1000                	addi	s0,sp,32
    8020702e:	84aa                	mv	s1,a0
  int hart = cpuid();
    80207030:	ffffb097          	auipc	ra,0xffffb
    80207034:	a32080e7          	jalr	-1486(ra) # 80201a62 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80207038:	00d5151b          	slliw	a0,a0,0xd
    8020703c:	03f0c7b7          	lui	a5,0x3f0c
    80207040:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207044:	07b2                	slli	a5,a5,0xc
    80207046:	97aa                	add	a5,a5,a0
    80207048:	c3c4                	sw	s1,4(a5)
  #endif
}
    8020704a:	60e2                	ld	ra,24(sp)
    8020704c:	6442                	ld	s0,16(sp)
    8020704e:	64a2                	ld	s1,8(sp)
    80207050:	6105                	addi	sp,sp,32
    80207052:	8082                	ret

0000000080207054 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80207054:	715d                	addi	sp,sp,-80
    80207056:	e486                	sd	ra,72(sp)
    80207058:	e0a2                	sd	s0,64(sp)
    8020705a:	fc26                	sd	s1,56(sp)
    8020705c:	f84a                	sd	s2,48(sp)
    8020705e:	f44e                	sd	s3,40(sp)
    80207060:	f052                	sd	s4,32(sp)
    80207062:	0880                	addi	s0,sp,80
    80207064:	8a2a                	mv	s4,a0
    80207066:	84ae                	mv	s1,a1
    80207068:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    8020706a:	0001f517          	auipc	a0,0x1f
    8020706e:	bb650513          	addi	a0,a0,-1098 # 80225c20 <cons>
    80207072:	ffff9097          	auipc	ra,0xffff9
    80207076:	67c080e7          	jalr	1660(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    8020707a:	05305263          	blez	s3,802070be <consolewrite+0x6a>
    8020707e:	ec56                	sd	s5,24(sp)
    80207080:	e85a                	sd	s6,16(sp)
    80207082:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80207084:	fbf40b13          	addi	s6,s0,-65
    80207088:	5afd                	li	s5,-1
    8020708a:	4685                	li	a3,1
    8020708c:	8626                	mv	a2,s1
    8020708e:	85d2                	mv	a1,s4
    80207090:	855a                	mv	a0,s6
    80207092:	ffffb097          	auipc	ra,0xffffb
    80207096:	528080e7          	jalr	1320(ra) # 802025ba <either_copyin>
    8020709a:	03550463          	beq	a0,s5,802070c2 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    8020709e:	fbf44503          	lbu	a0,-65(s0)
    802070a2:	4581                	li	a1,0
    802070a4:	4601                	li	a2,0
    802070a6:	4681                	li	a3,0
    802070a8:	4885                	li	a7,1
    802070aa:	00000073          	ecall
  for(i = 0; i < n; i++){
    802070ae:	2905                	addiw	s2,s2,1
    802070b0:	0485                	addi	s1,s1,1
    802070b2:	fd299ce3          	bne	s3,s2,8020708a <consolewrite+0x36>
    802070b6:	894e                	mv	s2,s3
    802070b8:	6ae2                	ld	s5,24(sp)
    802070ba:	6b42                	ld	s6,16(sp)
    802070bc:	a029                	j	802070c6 <consolewrite+0x72>
    802070be:	4901                	li	s2,0
    802070c0:	a019                	j	802070c6 <consolewrite+0x72>
    802070c2:	6ae2                	ld	s5,24(sp)
    802070c4:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    802070c6:	0001f517          	auipc	a0,0x1f
    802070ca:	b5a50513          	addi	a0,a0,-1190 # 80225c20 <cons>
    802070ce:	ffff9097          	auipc	ra,0xffff9
    802070d2:	674080e7          	jalr	1652(ra) # 80200742 <release>

  return i;
}
    802070d6:	854a                	mv	a0,s2
    802070d8:	60a6                	ld	ra,72(sp)
    802070da:	6406                	ld	s0,64(sp)
    802070dc:	74e2                	ld	s1,56(sp)
    802070de:	7942                	ld	s2,48(sp)
    802070e0:	79a2                	ld	s3,40(sp)
    802070e2:	7a02                	ld	s4,32(sp)
    802070e4:	6161                	addi	sp,sp,80
    802070e6:	8082                	ret

00000000802070e8 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    802070e8:	711d                	addi	sp,sp,-96
    802070ea:	ec86                	sd	ra,88(sp)
    802070ec:	e8a2                	sd	s0,80(sp)
    802070ee:	e4a6                	sd	s1,72(sp)
    802070f0:	e0ca                	sd	s2,64(sp)
    802070f2:	fc4e                	sd	s3,56(sp)
    802070f4:	f852                	sd	s4,48(sp)
    802070f6:	f456                	sd	s5,40(sp)
    802070f8:	f05a                	sd	s6,32(sp)
    802070fa:	1080                	addi	s0,sp,96
    802070fc:	8aaa                	mv	s5,a0
    802070fe:	8a2e                	mv	s4,a1
    80207100:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80207102:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80207106:	0001f517          	auipc	a0,0x1f
    8020710a:	b1a50513          	addi	a0,a0,-1254 # 80225c20 <cons>
    8020710e:	ffff9097          	auipc	ra,0xffff9
    80207112:	5e0080e7          	jalr	1504(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80207116:	0001f497          	auipc	s1,0x1f
    8020711a:	b0a48493          	addi	s1,s1,-1270 # 80225c20 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    8020711e:	0001f917          	auipc	s2,0x1f
    80207122:	b9a90913          	addi	s2,s2,-1126 # 80225cb8 <cons+0x98>
  while(n > 0){
    80207126:	0d305463          	blez	s3,802071ee <consoleread+0x106>
    while(cons.r == cons.w){
    8020712a:	0984a783          	lw	a5,152(s1)
    8020712e:	09c4a703          	lw	a4,156(s1)
    80207132:	0af71963          	bne	a4,a5,802071e4 <consoleread+0xfc>
      if(myproc()->killed){
    80207136:	ffffb097          	auipc	ra,0xffffb
    8020713a:	958080e7          	jalr	-1704(ra) # 80201a8e <myproc>
    8020713e:	591c                	lw	a5,48(a0)
    80207140:	e7ad                	bnez	a5,802071aa <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80207142:	85a6                	mv	a1,s1
    80207144:	854a                	mv	a0,s2
    80207146:	ffffb097          	auipc	ra,0xffffb
    8020714a:	1e8080e7          	jalr	488(ra) # 8020232e <sleep>
    while(cons.r == cons.w){
    8020714e:	0984a783          	lw	a5,152(s1)
    80207152:	09c4a703          	lw	a4,156(s1)
    80207156:	fef700e3          	beq	a4,a5,80207136 <consoleread+0x4e>
    8020715a:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    8020715c:	0001f717          	auipc	a4,0x1f
    80207160:	ac470713          	addi	a4,a4,-1340 # 80225c20 <cons>
    80207164:	0017869b          	addiw	a3,a5,1
    80207168:	08d72c23          	sw	a3,152(a4)
    8020716c:	07f7f693          	andi	a3,a5,127
    80207170:	9736                	add	a4,a4,a3
    80207172:	01874703          	lbu	a4,24(a4)
    80207176:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    8020717a:	4691                	li	a3,4
    8020717c:	04db8a63          	beq	s7,a3,802071d0 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80207180:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207184:	4685                	li	a3,1
    80207186:	faf40613          	addi	a2,s0,-81
    8020718a:	85d2                	mv	a1,s4
    8020718c:	8556                	mv	a0,s5
    8020718e:	ffffb097          	auipc	ra,0xffffb
    80207192:	3f6080e7          	jalr	1014(ra) # 80202584 <either_copyout>
    80207196:	57fd                	li	a5,-1
    80207198:	04f50a63          	beq	a0,a5,802071ec <consoleread+0x104>
      break;

    dst++;
    8020719c:	0a05                	addi	s4,s4,1
    --n;
    8020719e:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    802071a0:	47a9                	li	a5,10
    802071a2:	06fb8163          	beq	s7,a5,80207204 <consoleread+0x11c>
    802071a6:	6be2                	ld	s7,24(sp)
    802071a8:	bfbd                	j	80207126 <consoleread+0x3e>
        release(&cons.lock);
    802071aa:	0001f517          	auipc	a0,0x1f
    802071ae:	a7650513          	addi	a0,a0,-1418 # 80225c20 <cons>
    802071b2:	ffff9097          	auipc	ra,0xffff9
    802071b6:	590080e7          	jalr	1424(ra) # 80200742 <release>
        return -1;
    802071ba:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    802071bc:	60e6                	ld	ra,88(sp)
    802071be:	6446                	ld	s0,80(sp)
    802071c0:	64a6                	ld	s1,72(sp)
    802071c2:	6906                	ld	s2,64(sp)
    802071c4:	79e2                	ld	s3,56(sp)
    802071c6:	7a42                	ld	s4,48(sp)
    802071c8:	7aa2                	ld	s5,40(sp)
    802071ca:	7b02                	ld	s6,32(sp)
    802071cc:	6125                	addi	sp,sp,96
    802071ce:	8082                	ret
      if(n < target){
    802071d0:	0009871b          	sext.w	a4,s3
    802071d4:	01677a63          	bgeu	a4,s6,802071e8 <consoleread+0x100>
        cons.r--;
    802071d8:	0001f717          	auipc	a4,0x1f
    802071dc:	aef72023          	sw	a5,-1312(a4) # 80225cb8 <cons+0x98>
    802071e0:	6be2                	ld	s7,24(sp)
    802071e2:	a031                	j	802071ee <consoleread+0x106>
    802071e4:	ec5e                	sd	s7,24(sp)
    802071e6:	bf9d                	j	8020715c <consoleread+0x74>
    802071e8:	6be2                	ld	s7,24(sp)
    802071ea:	a011                	j	802071ee <consoleread+0x106>
    802071ec:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    802071ee:	0001f517          	auipc	a0,0x1f
    802071f2:	a3250513          	addi	a0,a0,-1486 # 80225c20 <cons>
    802071f6:	ffff9097          	auipc	ra,0xffff9
    802071fa:	54c080e7          	jalr	1356(ra) # 80200742 <release>
  return target - n;
    802071fe:	413b053b          	subw	a0,s6,s3
    80207202:	bf6d                	j	802071bc <consoleread+0xd4>
    80207204:	6be2                	ld	s7,24(sp)
    80207206:	b7e5                	j	802071ee <consoleread+0x106>

0000000080207208 <consputc>:
void consputc(int c) {
    80207208:	1141                	addi	sp,sp,-16
    8020720a:	e422                	sd	s0,8(sp)
    8020720c:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    8020720e:	10000793          	li	a5,256
    80207212:	00f50b63          	beq	a0,a5,80207228 <consputc+0x20>
    80207216:	4581                	li	a1,0
    80207218:	4601                	li	a2,0
    8020721a:	4681                	li	a3,0
    8020721c:	4885                	li	a7,1
    8020721e:	00000073          	ecall
}
    80207222:	6422                	ld	s0,8(sp)
    80207224:	0141                	addi	sp,sp,16
    80207226:	8082                	ret
    80207228:	4521                	li	a0,8
    8020722a:	4581                	li	a1,0
    8020722c:	4601                	li	a2,0
    8020722e:	4681                	li	a3,0
    80207230:	4885                	li	a7,1
    80207232:	00000073          	ecall
    80207236:	02000513          	li	a0,32
    8020723a:	00000073          	ecall
    8020723e:	4521                	li	a0,8
    80207240:	00000073          	ecall
}
    80207244:	bff9                	j	80207222 <consputc+0x1a>

0000000080207246 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80207246:	1101                	addi	sp,sp,-32
    80207248:	ec06                	sd	ra,24(sp)
    8020724a:	e822                	sd	s0,16(sp)
    8020724c:	e426                	sd	s1,8(sp)
    8020724e:	1000                	addi	s0,sp,32
    80207250:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80207252:	0001f517          	auipc	a0,0x1f
    80207256:	9ce50513          	addi	a0,a0,-1586 # 80225c20 <cons>
    8020725a:	ffff9097          	auipc	ra,0xffff9
    8020725e:	494080e7          	jalr	1172(ra) # 802006ee <acquire>

  switch(c){
    80207262:	47d5                	li	a5,21
    80207264:	0af48563          	beq	s1,a5,8020730e <consoleintr+0xc8>
    80207268:	0297c963          	blt	a5,s1,8020729a <consoleintr+0x54>
    8020726c:	47a1                	li	a5,8
    8020726e:	0ef48c63          	beq	s1,a5,80207366 <consoleintr+0x120>
    80207272:	47c1                	li	a5,16
    80207274:	10f49f63          	bne	s1,a5,80207392 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    80207278:	ffffb097          	auipc	ra,0xffffb
    8020727c:	376080e7          	jalr	886(ra) # 802025ee <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80207280:	0001f517          	auipc	a0,0x1f
    80207284:	9a050513          	addi	a0,a0,-1632 # 80225c20 <cons>
    80207288:	ffff9097          	auipc	ra,0xffff9
    8020728c:	4ba080e7          	jalr	1210(ra) # 80200742 <release>
}
    80207290:	60e2                	ld	ra,24(sp)
    80207292:	6442                	ld	s0,16(sp)
    80207294:	64a2                	ld	s1,8(sp)
    80207296:	6105                	addi	sp,sp,32
    80207298:	8082                	ret
  switch(c){
    8020729a:	07f00793          	li	a5,127
    8020729e:	0cf48463          	beq	s1,a5,80207366 <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802072a2:	0001f717          	auipc	a4,0x1f
    802072a6:	97e70713          	addi	a4,a4,-1666 # 80225c20 <cons>
    802072aa:	0a072783          	lw	a5,160(a4)
    802072ae:	09872703          	lw	a4,152(a4)
    802072b2:	9f99                	subw	a5,a5,a4
    802072b4:	07f00713          	li	a4,127
    802072b8:	fcf764e3          	bltu	a4,a5,80207280 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    802072bc:	47b5                	li	a5,13
    802072be:	0cf48d63          	beq	s1,a5,80207398 <consoleintr+0x152>
      consputc(c);
    802072c2:	8526                	mv	a0,s1
    802072c4:	00000097          	auipc	ra,0x0
    802072c8:	f44080e7          	jalr	-188(ra) # 80207208 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802072cc:	0001f797          	auipc	a5,0x1f
    802072d0:	95478793          	addi	a5,a5,-1708 # 80225c20 <cons>
    802072d4:	0a07a703          	lw	a4,160(a5)
    802072d8:	0017069b          	addiw	a3,a4,1
    802072dc:	0006861b          	sext.w	a2,a3
    802072e0:	0ad7a023          	sw	a3,160(a5)
    802072e4:	07f77713          	andi	a4,a4,127
    802072e8:	97ba                	add	a5,a5,a4
    802072ea:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    802072ee:	47a9                	li	a5,10
    802072f0:	0cf48b63          	beq	s1,a5,802073c6 <consoleintr+0x180>
    802072f4:	4791                	li	a5,4
    802072f6:	0cf48863          	beq	s1,a5,802073c6 <consoleintr+0x180>
    802072fa:	0001f797          	auipc	a5,0x1f
    802072fe:	9be7a783          	lw	a5,-1602(a5) # 80225cb8 <cons+0x98>
    80207302:	0807879b          	addiw	a5,a5,128
    80207306:	f6f61de3          	bne	a2,a5,80207280 <consoleintr+0x3a>
    8020730a:	863e                	mv	a2,a5
    8020730c:	a86d                	j	802073c6 <consoleintr+0x180>
    8020730e:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80207310:	0001f717          	auipc	a4,0x1f
    80207314:	91070713          	addi	a4,a4,-1776 # 80225c20 <cons>
    80207318:	0a072783          	lw	a5,160(a4)
    8020731c:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207320:	0001f497          	auipc	s1,0x1f
    80207324:	90048493          	addi	s1,s1,-1792 # 80225c20 <cons>
    while(cons.e != cons.w &&
    80207328:	4929                	li	s2,10
    8020732a:	02f70a63          	beq	a4,a5,8020735e <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020732e:	37fd                	addiw	a5,a5,-1
    80207330:	07f7f713          	andi	a4,a5,127
    80207334:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80207336:	01874703          	lbu	a4,24(a4)
    8020733a:	03270463          	beq	a4,s2,80207362 <consoleintr+0x11c>
      cons.e--;
    8020733e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80207342:	10000513          	li	a0,256
    80207346:	00000097          	auipc	ra,0x0
    8020734a:	ec2080e7          	jalr	-318(ra) # 80207208 <consputc>
    while(cons.e != cons.w &&
    8020734e:	0a04a783          	lw	a5,160(s1)
    80207352:	09c4a703          	lw	a4,156(s1)
    80207356:	fcf71ce3          	bne	a4,a5,8020732e <consoleintr+0xe8>
    8020735a:	6902                	ld	s2,0(sp)
    8020735c:	b715                	j	80207280 <consoleintr+0x3a>
    8020735e:	6902                	ld	s2,0(sp)
    80207360:	b705                	j	80207280 <consoleintr+0x3a>
    80207362:	6902                	ld	s2,0(sp)
    80207364:	bf31                	j	80207280 <consoleintr+0x3a>
    if(cons.e != cons.w){
    80207366:	0001f717          	auipc	a4,0x1f
    8020736a:	8ba70713          	addi	a4,a4,-1862 # 80225c20 <cons>
    8020736e:	0a072783          	lw	a5,160(a4)
    80207372:	09c72703          	lw	a4,156(a4)
    80207376:	f0f705e3          	beq	a4,a5,80207280 <consoleintr+0x3a>
      cons.e--;
    8020737a:	37fd                	addiw	a5,a5,-1
    8020737c:	0001f717          	auipc	a4,0x1f
    80207380:	94f72223          	sw	a5,-1724(a4) # 80225cc0 <cons+0xa0>
      consputc(BACKSPACE);
    80207384:	10000513          	li	a0,256
    80207388:	00000097          	auipc	ra,0x0
    8020738c:	e80080e7          	jalr	-384(ra) # 80207208 <consputc>
    80207390:	bdc5                	j	80207280 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207392:	ee0487e3          	beqz	s1,80207280 <consoleintr+0x3a>
    80207396:	b731                	j	802072a2 <consoleintr+0x5c>
      consputc(c);
    80207398:	4529                	li	a0,10
    8020739a:	00000097          	auipc	ra,0x0
    8020739e:	e6e080e7          	jalr	-402(ra) # 80207208 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802073a2:	0001f797          	auipc	a5,0x1f
    802073a6:	87e78793          	addi	a5,a5,-1922 # 80225c20 <cons>
    802073aa:	0a07a703          	lw	a4,160(a5)
    802073ae:	0017069b          	addiw	a3,a4,1
    802073b2:	0006861b          	sext.w	a2,a3
    802073b6:	0ad7a023          	sw	a3,160(a5)
    802073ba:	07f77713          	andi	a4,a4,127
    802073be:	97ba                	add	a5,a5,a4
    802073c0:	4729                	li	a4,10
    802073c2:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802073c6:	0001f797          	auipc	a5,0x1f
    802073ca:	8ec7ab23          	sw	a2,-1802(a5) # 80225cbc <cons+0x9c>
        wakeup(&cons.r);
    802073ce:	0001f517          	auipc	a0,0x1f
    802073d2:	8ea50513          	addi	a0,a0,-1814 # 80225cb8 <cons+0x98>
    802073d6:	ffffb097          	auipc	ra,0xffffb
    802073da:	0d4080e7          	jalr	212(ra) # 802024aa <wakeup>
    802073de:	b54d                	j	80207280 <consoleintr+0x3a>

00000000802073e0 <consoleinit>:

void
consoleinit(void)
{
    802073e0:	1101                	addi	sp,sp,-32
    802073e2:	ec06                	sd	ra,24(sp)
    802073e4:	e822                	sd	s0,16(sp)
    802073e6:	e426                	sd	s1,8(sp)
    802073e8:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    802073ea:	0001f497          	auipc	s1,0x1f
    802073ee:	83648493          	addi	s1,s1,-1994 # 80225c20 <cons>
    802073f2:	00003597          	auipc	a1,0x3
    802073f6:	8de58593          	addi	a1,a1,-1826 # 80209cd0 <etext+0xcd0>
    802073fa:	8526                	mv	a0,s1
    802073fc:	ffff9097          	auipc	ra,0xffff9
    80207400:	2ae080e7          	jalr	686(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    80207404:	0804ac23          	sw	zero,152(s1)
    80207408:	0804ae23          	sw	zero,156(s1)
    8020740c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80207410:	00008797          	auipc	a5,0x8
    80207414:	a407b783          	ld	a5,-1472(a5) # 8020ee50 <_GLOBAL_OFFSET_TABLE_+0x58>
    80207418:	00000717          	auipc	a4,0x0
    8020741c:	cd070713          	addi	a4,a4,-816 # 802070e8 <consoleread>
    80207420:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207422:	00000717          	auipc	a4,0x0
    80207426:	c3270713          	addi	a4,a4,-974 # 80207054 <consolewrite>
    8020742a:	ef98                	sd	a4,24(a5)
}
    8020742c:	60e2                	ld	ra,24(sp)
    8020742e:	6442                	ld	s0,16(sp)
    80207430:	64a2                	ld	s1,8(sp)
    80207432:	6105                	addi	sp,sp,32
    80207434:	8082                	ret

0000000080207436 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80207436:	1141                	addi	sp,sp,-16
    80207438:	e406                	sd	ra,8(sp)
    8020743a:	e022                	sd	s0,0(sp)
    8020743c:	0800                	addi	s0,sp,16
  if(i >= NUM)
    8020743e:	479d                	li	a5,7
    80207440:	04a7cb63          	blt	a5,a0,80207496 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80207444:	0001f717          	auipc	a4,0x1f
    80207448:	bbc70713          	addi	a4,a4,-1092 # 80226000 <disk>
    8020744c:	972a                	add	a4,a4,a0
    8020744e:	6789                	lui	a5,0x2
    80207450:	97ba                	add	a5,a5,a4
    80207452:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80207456:	eba1                	bnez	a5,802074a6 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80207458:	00451713          	slli	a4,a0,0x4
    8020745c:	00021797          	auipc	a5,0x21
    80207460:	ba47b783          	ld	a5,-1116(a5) # 80228000 <disk+0x2000>
    80207464:	97ba                	add	a5,a5,a4
    80207466:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    8020746a:	0001f717          	auipc	a4,0x1f
    8020746e:	b9670713          	addi	a4,a4,-1130 # 80226000 <disk>
    80207472:	972a                	add	a4,a4,a0
    80207474:	6789                	lui	a5,0x2
    80207476:	97ba                	add	a5,a5,a4
    80207478:	4705                	li	a4,1
    8020747a:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    8020747e:	00021517          	auipc	a0,0x21
    80207482:	b9a50513          	addi	a0,a0,-1126 # 80228018 <disk+0x2018>
    80207486:	ffffb097          	auipc	ra,0xffffb
    8020748a:	024080e7          	jalr	36(ra) # 802024aa <wakeup>
}
    8020748e:	60a2                	ld	ra,8(sp)
    80207490:	6402                	ld	s0,0(sp)
    80207492:	0141                	addi	sp,sp,16
    80207494:	8082                	ret
    panic("virtio_disk_intr 1");
    80207496:	00003517          	auipc	a0,0x3
    8020749a:	84250513          	addi	a0,a0,-1982 # 80209cd8 <etext+0xcd8>
    8020749e:	ffff9097          	auipc	ra,0xffff9
    802074a2:	ca6080e7          	jalr	-858(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    802074a6:	00003517          	auipc	a0,0x3
    802074aa:	84a50513          	addi	a0,a0,-1974 # 80209cf0 <etext+0xcf0>
    802074ae:	ffff9097          	auipc	ra,0xffff9
    802074b2:	c96080e7          	jalr	-874(ra) # 80200144 <panic>

00000000802074b6 <virtio_disk_init>:
{
    802074b6:	1141                	addi	sp,sp,-16
    802074b8:	e406                	sd	ra,8(sp)
    802074ba:	e022                	sd	s0,0(sp)
    802074bc:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802074be:	00003597          	auipc	a1,0x3
    802074c2:	84a58593          	addi	a1,a1,-1974 # 80209d08 <etext+0xd08>
    802074c6:	00021517          	auipc	a0,0x21
    802074ca:	be250513          	addi	a0,a0,-1054 # 802280a8 <disk+0x20a8>
    802074ce:	ffff9097          	auipc	ra,0xffff9
    802074d2:	1dc080e7          	jalr	476(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802074d6:	03f107b7          	lui	a5,0x3f10
    802074da:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074dc:	07b2                	slli	a5,a5,0xc
    802074de:	4398                	lw	a4,0(a5)
    802074e0:	2701                	sext.w	a4,a4
    802074e2:	747277b7          	lui	a5,0x74727
    802074e6:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    802074ea:	12f71563          	bne	a4,a5,80207614 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802074ee:	03f107b7          	lui	a5,0x3f10
    802074f2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074f4:	07b2                	slli	a5,a5,0xc
    802074f6:	0791                	addi	a5,a5,4
    802074f8:	439c                	lw	a5,0(a5)
    802074fa:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802074fc:	4705                	li	a4,1
    802074fe:	10e79b63          	bne	a5,a4,80207614 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207502:	03f107b7          	lui	a5,0x3f10
    80207506:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207508:	07b2                	slli	a5,a5,0xc
    8020750a:	07a1                	addi	a5,a5,8
    8020750c:	439c                	lw	a5,0(a5)
    8020750e:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207510:	4709                	li	a4,2
    80207512:	10e79163          	bne	a5,a4,80207614 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80207516:	03f107b7          	lui	a5,0x3f10
    8020751a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020751c:	07b2                	slli	a5,a5,0xc
    8020751e:	47d8                	lw	a4,12(a5)
    80207520:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207522:	554d47b7          	lui	a5,0x554d4
    80207526:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020752a:	0ef71563          	bne	a4,a5,80207614 <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020752e:	03f107b7          	lui	a5,0x3f10
    80207532:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207534:	07b2                	slli	a5,a5,0xc
    80207536:	4705                	li	a4,1
    80207538:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020753a:	470d                	li	a4,3
    8020753c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8020753e:	03f10737          	lui	a4,0x3f10
    80207542:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207544:	0732                	slli	a4,a4,0xc
    80207546:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80207548:	c7ffe737          	lui	a4,0xc7ffe
    8020754c:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dd575f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80207550:	8ef9                	and	a3,a3,a4
    80207552:	03f10737          	lui	a4,0x3f10
    80207556:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207558:	0732                	slli	a4,a4,0xc
    8020755a:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020755c:	472d                	li	a4,11
    8020755e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207560:	473d                	li	a4,15
    80207562:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80207564:	03f107b7          	lui	a5,0x3f10
    80207568:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020756a:	07b2                	slli	a5,a5,0xc
    8020756c:	6705                	lui	a4,0x1
    8020756e:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80207570:	03f107b7          	lui	a5,0x3f10
    80207574:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207576:	07b2                	slli	a5,a5,0xc
    80207578:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    8020757c:	03f107b7          	lui	a5,0x3f10
    80207580:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207582:	07b2                	slli	a5,a5,0xc
    80207584:	03478793          	addi	a5,a5,52
    80207588:	439c                	lw	a5,0(a5)
    8020758a:	2781                	sext.w	a5,a5
  if(max == 0)
    8020758c:	cfc1                	beqz	a5,80207624 <virtio_disk_init+0x16e>
  if(max < NUM)
    8020758e:	471d                	li	a4,7
    80207590:	0af77263          	bgeu	a4,a5,80207634 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80207594:	03f107b7          	lui	a5,0x3f10
    80207598:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020759a:	07b2                	slli	a5,a5,0xc
    8020759c:	4721                	li	a4,8
    8020759e:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    802075a0:	6609                	lui	a2,0x2
    802075a2:	4581                	li	a1,0
    802075a4:	0001f517          	auipc	a0,0x1f
    802075a8:	a5c50513          	addi	a0,a0,-1444 # 80226000 <disk>
    802075ac:	ffff9097          	auipc	ra,0xffff9
    802075b0:	1de080e7          	jalr	478(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802075b4:	0001f697          	auipc	a3,0x1f
    802075b8:	a4c68693          	addi	a3,a3,-1460 # 80226000 <disk>
    802075bc:	00c6d713          	srli	a4,a3,0xc
    802075c0:	2701                	sext.w	a4,a4
    802075c2:	03f107b7          	lui	a5,0x3f10
    802075c6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802075c8:	07b2                	slli	a5,a5,0xc
    802075ca:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    802075cc:	00021797          	auipc	a5,0x21
    802075d0:	a3478793          	addi	a5,a5,-1484 # 80228000 <disk+0x2000>
    802075d4:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    802075d6:	0001f717          	auipc	a4,0x1f
    802075da:	aaa70713          	addi	a4,a4,-1366 # 80226080 <disk+0x80>
    802075de:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    802075e0:	00020717          	auipc	a4,0x20
    802075e4:	a2070713          	addi	a4,a4,-1504 # 80227000 <disk+0x1000>
    802075e8:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    802075ea:	4705                	li	a4,1
    802075ec:	00e78c23          	sb	a4,24(a5)
    802075f0:	00e78ca3          	sb	a4,25(a5)
    802075f4:	00e78d23          	sb	a4,26(a5)
    802075f8:	00e78da3          	sb	a4,27(a5)
    802075fc:	00e78e23          	sb	a4,28(a5)
    80207600:	00e78ea3          	sb	a4,29(a5)
    80207604:	00e78f23          	sb	a4,30(a5)
    80207608:	00e78fa3          	sb	a4,31(a5)
}
    8020760c:	60a2                	ld	ra,8(sp)
    8020760e:	6402                	ld	s0,0(sp)
    80207610:	0141                	addi	sp,sp,16
    80207612:	8082                	ret
    panic("could not find virtio disk");
    80207614:	00002517          	auipc	a0,0x2
    80207618:	70450513          	addi	a0,a0,1796 # 80209d18 <etext+0xd18>
    8020761c:	ffff9097          	auipc	ra,0xffff9
    80207620:	b28080e7          	jalr	-1240(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207624:	00002517          	auipc	a0,0x2
    80207628:	71450513          	addi	a0,a0,1812 # 80209d38 <etext+0xd38>
    8020762c:	ffff9097          	auipc	ra,0xffff9
    80207630:	b18080e7          	jalr	-1256(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80207634:	00002517          	auipc	a0,0x2
    80207638:	72450513          	addi	a0,a0,1828 # 80209d58 <etext+0xd58>
    8020763c:	ffff9097          	auipc	ra,0xffff9
    80207640:	b08080e7          	jalr	-1272(ra) # 80200144 <panic>

0000000080207644 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80207644:	7119                	addi	sp,sp,-128
    80207646:	fc86                	sd	ra,120(sp)
    80207648:	f8a2                	sd	s0,112(sp)
    8020764a:	f4a6                	sd	s1,104(sp)
    8020764c:	f0ca                	sd	s2,96(sp)
    8020764e:	ecce                	sd	s3,88(sp)
    80207650:	e8d2                	sd	s4,80(sp)
    80207652:	e4d6                	sd	s5,72(sp)
    80207654:	e0da                	sd	s6,64(sp)
    80207656:	fc5e                	sd	s7,56(sp)
    80207658:	f862                	sd	s8,48(sp)
    8020765a:	f466                	sd	s9,40(sp)
    8020765c:	0100                	addi	s0,sp,128
    8020765e:	8a2a                	mv	s4,a0
    80207660:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80207662:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    80207666:	00021517          	auipc	a0,0x21
    8020766a:	a4250513          	addi	a0,a0,-1470 # 802280a8 <disk+0x20a8>
    8020766e:	ffff9097          	auipc	ra,0xffff9
    80207672:	080080e7          	jalr	128(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    80207676:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    80207678:	44a1                	li	s1,8
      disk.free[i] = 0;
    8020767a:	0001fb97          	auipc	s7,0x1f
    8020767e:	986b8b93          	addi	s7,s7,-1658 # 80226000 <disk>
    80207682:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    80207684:	4a8d                	li	s5,3
    80207686:	a88d                	j	802076f8 <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    80207688:	00fb8733          	add	a4,s7,a5
    8020768c:	975a                	add	a4,a4,s6
    8020768e:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80207692:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80207694:	0207c563          	bltz	a5,802076be <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    80207698:	2905                	addiw	s2,s2,1
    8020769a:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    8020769c:	19590f63          	beq	s2,s5,8020783a <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    802076a0:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    802076a2:	00021717          	auipc	a4,0x21
    802076a6:	97670713          	addi	a4,a4,-1674 # 80228018 <disk+0x2018>
    802076aa:	87ce                	mv	a5,s3
    if(disk.free[i]){
    802076ac:	00074683          	lbu	a3,0(a4)
    802076b0:	fee1                	bnez	a3,80207688 <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    802076b2:	2785                	addiw	a5,a5,1
    802076b4:	0705                	addi	a4,a4,1
    802076b6:	fe979be3          	bne	a5,s1,802076ac <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    802076ba:	57fd                	li	a5,-1
    802076bc:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802076be:	03205163          	blez	s2,802076e0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802076c2:	f9042503          	lw	a0,-112(s0)
    802076c6:	00000097          	auipc	ra,0x0
    802076ca:	d70080e7          	jalr	-656(ra) # 80207436 <free_desc>
      for(int j = 0; j < i; j++)
    802076ce:	4785                	li	a5,1
    802076d0:	0127d863          	bge	a5,s2,802076e0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802076d4:	f9442503          	lw	a0,-108(s0)
    802076d8:	00000097          	auipc	ra,0x0
    802076dc:	d5e080e7          	jalr	-674(ra) # 80207436 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802076e0:	00021597          	auipc	a1,0x21
    802076e4:	9c858593          	addi	a1,a1,-1592 # 802280a8 <disk+0x20a8>
    802076e8:	00021517          	auipc	a0,0x21
    802076ec:	93050513          	addi	a0,a0,-1744 # 80228018 <disk+0x2018>
    802076f0:	ffffb097          	auipc	ra,0xffffb
    802076f4:	c3e080e7          	jalr	-962(ra) # 8020232e <sleep>
  for(int i = 0; i < 3; i++){
    802076f8:	f9040613          	addi	a2,s0,-112
    802076fc:	894e                	mv	s2,s3
    802076fe:	b74d                	j	802076a0 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80207700:	00021717          	auipc	a4,0x21
    80207704:	90073703          	ld	a4,-1792(a4) # 80228000 <disk+0x2000>
    80207708:	973e                	add	a4,a4,a5
    8020770a:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    8020770e:	0001f517          	auipc	a0,0x1f
    80207712:	8f250513          	addi	a0,a0,-1806 # 80226000 <disk>
    80207716:	00021717          	auipc	a4,0x21
    8020771a:	8ea70713          	addi	a4,a4,-1814 # 80228000 <disk+0x2000>
    8020771e:	6314                	ld	a3,0(a4)
    80207720:	96be                	add	a3,a3,a5
    80207722:	00c6d603          	lhu	a2,12(a3)
    80207726:	00166613          	ori	a2,a2,1
    8020772a:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020772e:	f9842683          	lw	a3,-104(s0)
    80207732:	6310                	ld	a2,0(a4)
    80207734:	97b2                	add	a5,a5,a2
    80207736:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    8020773a:	20048613          	addi	a2,s1,512
    8020773e:	0612                	slli	a2,a2,0x4
    80207740:	962a                	add	a2,a2,a0
    80207742:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80207746:	00469793          	slli	a5,a3,0x4
    8020774a:	630c                	ld	a1,0(a4)
    8020774c:	95be                	add	a1,a1,a5
    8020774e:	6689                	lui	a3,0x2
    80207750:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80207754:	96ce                	add	a3,a3,s3
    80207756:	96aa                	add	a3,a3,a0
    80207758:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    8020775a:	6314                	ld	a3,0(a4)
    8020775c:	96be                	add	a3,a3,a5
    8020775e:	4585                	li	a1,1
    80207760:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80207762:	6314                	ld	a3,0(a4)
    80207764:	96be                	add	a3,a3,a5
    80207766:	4509                	li	a0,2
    80207768:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    8020776c:	6314                	ld	a3,0(a4)
    8020776e:	97b6                	add	a5,a5,a3
    80207770:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80207774:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    80207778:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    8020777c:	6714                	ld	a3,8(a4)
    8020777e:	0026d783          	lhu	a5,2(a3)
    80207782:	8b9d                	andi	a5,a5,7
    80207784:	0789                	addi	a5,a5,2
    80207786:	0786                	slli	a5,a5,0x1
    80207788:	96be                	add	a3,a3,a5
    8020778a:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    8020778e:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80207792:	6718                	ld	a4,8(a4)
    80207794:	00275783          	lhu	a5,2(a4)
    80207798:	2785                	addiw	a5,a5,1
    8020779a:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    8020779e:	03f107b7          	lui	a5,0x3f10
    802077a2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802077a4:	07b2                	slli	a5,a5,0xc
    802077a6:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    802077aa:	004a2783          	lw	a5,4(s4)
    802077ae:	02b79163          	bne	a5,a1,802077d0 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    802077b2:	00021917          	auipc	s2,0x21
    802077b6:	8f690913          	addi	s2,s2,-1802 # 802280a8 <disk+0x20a8>
  while(b->disk == 1) {
    802077ba:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802077bc:	85ca                	mv	a1,s2
    802077be:	8552                	mv	a0,s4
    802077c0:	ffffb097          	auipc	ra,0xffffb
    802077c4:	b6e080e7          	jalr	-1170(ra) # 8020232e <sleep>
  while(b->disk == 1) {
    802077c8:	004a2783          	lw	a5,4(s4)
    802077cc:	fe9788e3          	beq	a5,s1,802077bc <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    802077d0:	f9042483          	lw	s1,-112(s0)
    802077d4:	20048713          	addi	a4,s1,512
    802077d8:	0712                	slli	a4,a4,0x4
    802077da:	0001f797          	auipc	a5,0x1f
    802077de:	82678793          	addi	a5,a5,-2010 # 80226000 <disk>
    802077e2:	97ba                	add	a5,a5,a4
    802077e4:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802077e8:	00021917          	auipc	s2,0x21
    802077ec:	81890913          	addi	s2,s2,-2024 # 80228000 <disk+0x2000>
    802077f0:	a019                	j	802077f6 <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    802077f2:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802077f6:	8526                	mv	a0,s1
    802077f8:	00000097          	auipc	ra,0x0
    802077fc:	c3e080e7          	jalr	-962(ra) # 80207436 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207800:	0492                	slli	s1,s1,0x4
    80207802:	00093783          	ld	a5,0(s2)
    80207806:	97a6                	add	a5,a5,s1
    80207808:	00c7d703          	lhu	a4,12(a5)
    8020780c:	8b05                	andi	a4,a4,1
    8020780e:	f375                	bnez	a4,802077f2 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80207810:	00021517          	auipc	a0,0x21
    80207814:	89850513          	addi	a0,a0,-1896 # 802280a8 <disk+0x20a8>
    80207818:	ffff9097          	auipc	ra,0xffff9
    8020781c:	f2a080e7          	jalr	-214(ra) # 80200742 <release>
}
    80207820:	70e6                	ld	ra,120(sp)
    80207822:	7446                	ld	s0,112(sp)
    80207824:	74a6                	ld	s1,104(sp)
    80207826:	7906                	ld	s2,96(sp)
    80207828:	69e6                	ld	s3,88(sp)
    8020782a:	6a46                	ld	s4,80(sp)
    8020782c:	6aa6                	ld	s5,72(sp)
    8020782e:	6b06                	ld	s6,64(sp)
    80207830:	7be2                	ld	s7,56(sp)
    80207832:	7c42                	ld	s8,48(sp)
    80207834:	7ca2                	ld	s9,40(sp)
    80207836:	6109                	addi	sp,sp,128
    80207838:	8082                	ret
  if(write)
    8020783a:	018037b3          	snez	a5,s8
    8020783e:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80207842:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80207846:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    8020784a:	ffffa097          	auipc	ra,0xffffa
    8020784e:	244080e7          	jalr	580(ra) # 80201a8e <myproc>
    80207852:	f9042483          	lw	s1,-112(s0)
    80207856:	00449993          	slli	s3,s1,0x4
    8020785a:	00020917          	auipc	s2,0x20
    8020785e:	7a690913          	addi	s2,s2,1958 # 80228000 <disk+0x2000>
    80207862:	00093a83          	ld	s5,0(s2)
    80207866:	9ace                	add	s5,s5,s3
    80207868:	f8040593          	addi	a1,s0,-128
    8020786c:	6d28                	ld	a0,88(a0)
    8020786e:	ffff9097          	auipc	ra,0xffff9
    80207872:	3a2080e7          	jalr	930(ra) # 80200c10 <kwalkaddr>
    80207876:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    8020787a:	00093783          	ld	a5,0(s2)
    8020787e:	97ce                	add	a5,a5,s3
    80207880:	4741                	li	a4,16
    80207882:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80207884:	00093783          	ld	a5,0(s2)
    80207888:	97ce                	add	a5,a5,s3
    8020788a:	4705                	li	a4,1
    8020788c:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80207890:	f9442783          	lw	a5,-108(s0)
    80207894:	00093703          	ld	a4,0(s2)
    80207898:	974e                	add	a4,a4,s3
    8020789a:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    8020789e:	0792                	slli	a5,a5,0x4
    802078a0:	00093703          	ld	a4,0(s2)
    802078a4:	973e                	add	a4,a4,a5
    802078a6:	058a0693          	addi	a3,s4,88
    802078aa:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    802078ac:	00093703          	ld	a4,0(s2)
    802078b0:	973e                	add	a4,a4,a5
    802078b2:	20000693          	li	a3,512
    802078b6:	c714                	sw	a3,8(a4)
  if(write)
    802078b8:	e40c14e3          	bnez	s8,80207700 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    802078bc:	00020717          	auipc	a4,0x20
    802078c0:	74473703          	ld	a4,1860(a4) # 80228000 <disk+0x2000>
    802078c4:	973e                	add	a4,a4,a5
    802078c6:	4689                	li	a3,2
    802078c8:	00d71623          	sh	a3,12(a4)
    802078cc:	b589                	j	8020770e <virtio_disk_rw+0xca>

00000000802078ce <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802078ce:	1101                	addi	sp,sp,-32
    802078d0:	ec06                	sd	ra,24(sp)
    802078d2:	e822                	sd	s0,16(sp)
    802078d4:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    802078d6:	00020517          	auipc	a0,0x20
    802078da:	7d250513          	addi	a0,a0,2002 # 802280a8 <disk+0x20a8>
    802078de:	ffff9097          	auipc	ra,0xffff9
    802078e2:	e10080e7          	jalr	-496(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802078e6:	00020717          	auipc	a4,0x20
    802078ea:	71a70713          	addi	a4,a4,1818 # 80228000 <disk+0x2000>
    802078ee:	02075783          	lhu	a5,32(a4)
    802078f2:	6b18                	ld	a4,16(a4)
    802078f4:	00275683          	lhu	a3,2(a4)
    802078f8:	8ebd                	xor	a3,a3,a5
    802078fa:	8a9d                	andi	a3,a3,7
    802078fc:	ceb9                	beqz	a3,8020795a <virtio_disk_intr+0x8c>
    802078fe:	e426                	sd	s1,8(sp)
    80207900:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80207902:	0001e917          	auipc	s2,0x1e
    80207906:	6fe90913          	addi	s2,s2,1790 # 80226000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020790a:	00020497          	auipc	s1,0x20
    8020790e:	6f648493          	addi	s1,s1,1782 # 80228000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80207912:	078e                	slli	a5,a5,0x3
    80207914:	973e                	add	a4,a4,a5
    80207916:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80207918:	20078713          	addi	a4,a5,512
    8020791c:	0712                	slli	a4,a4,0x4
    8020791e:	974a                	add	a4,a4,s2
    80207920:	03074703          	lbu	a4,48(a4)
    80207924:	e335                	bnez	a4,80207988 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80207926:	20078793          	addi	a5,a5,512
    8020792a:	0792                	slli	a5,a5,0x4
    8020792c:	97ca                	add	a5,a5,s2
    8020792e:	7798                	ld	a4,40(a5)
    80207930:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80207934:	7788                	ld	a0,40(a5)
    80207936:	ffffb097          	auipc	ra,0xffffb
    8020793a:	b74080e7          	jalr	-1164(ra) # 802024aa <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020793e:	0204d783          	lhu	a5,32(s1)
    80207942:	2785                	addiw	a5,a5,1
    80207944:	8b9d                	andi	a5,a5,7
    80207946:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    8020794a:	6898                	ld	a4,16(s1)
    8020794c:	00275683          	lhu	a3,2(a4)
    80207950:	8a9d                	andi	a3,a3,7
    80207952:	fcf690e3          	bne	a3,a5,80207912 <virtio_disk_intr+0x44>
    80207956:	64a2                	ld	s1,8(sp)
    80207958:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    8020795a:	03f107b7          	lui	a5,0x3f10
    8020795e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207960:	07b2                	slli	a5,a5,0xc
    80207962:	53b8                	lw	a4,96(a5)
    80207964:	8b0d                	andi	a4,a4,3
    80207966:	03f107b7          	lui	a5,0x3f10
    8020796a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020796c:	07b2                	slli	a5,a5,0xc
    8020796e:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80207970:	00020517          	auipc	a0,0x20
    80207974:	73850513          	addi	a0,a0,1848 # 802280a8 <disk+0x20a8>
    80207978:	ffff9097          	auipc	ra,0xffff9
    8020797c:	dca080e7          	jalr	-566(ra) # 80200742 <release>
}
    80207980:	60e2                	ld	ra,24(sp)
    80207982:	6442                	ld	s0,16(sp)
    80207984:	6105                	addi	sp,sp,32
    80207986:	8082                	ret
      panic("virtio_disk_intr status");
    80207988:	00002517          	auipc	a0,0x2
    8020798c:	3f050513          	addi	a0,a0,1008 # 80209d78 <etext+0xd78>
    80207990:	ffff8097          	auipc	ra,0xffff8
    80207994:	7b4080e7          	jalr	1972(ra) # 80200144 <panic>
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
